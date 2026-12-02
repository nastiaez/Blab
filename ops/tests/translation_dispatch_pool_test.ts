// deno test --cached-only --allow-read ops/tests/translation_dispatch_pool_test.ts
import { PGlite } from "npm:@electric-sql/pglite@0.3.14";
const read = (file: string) =>
  Deno.readTextFile(new URL("../../" + file, import.meta.url));
const migration = (file: string) =>
  read("supabase/migrations/" + file + ".sql");
const block = (sql: string, from: string, until: string) => {
  const start = sql.indexOf(from);
  const end = until ? sql.indexOf(until, start + from.length) : sql.length;
  if (start < 0 || end < 0) throw new Error("Missing canonical SQL: " + from);
  return sql.slice(start, end);
};
const pool = () => migration("20261202000001_translation_dispatch_pool");
const activate = () => read("ops/activate_translation_dispatch_pool.sql");
const rollback = () => read("ops/rollback_translation_dispatch_pool.sql");
const targeted = () => read("ops/activate_message_retry.sql");

async function baseline(db: PGlite) {
  await db.exec(await read("ops/tests/translation_dispatch_pool_fixture.sql"));
  for (
    const [file, start, end] of [
      [
        "20260828000001_chat_history_readiness_storage",
        "create table if not exists public.message_preparation_jobs",
        "-- Delivery",
      ],
      [
        "20260828000005_prepared_package_variant_keys",
        "alter table public.message_preparation_jobs",
        "create or replace function public.enqueue_message_preparation_jobs",
      ],
      [
        "20260828000006_remove_legacy_preparation_job_key",
        "alter table public.message_preparation_jobs",
        "",
      ],
      [
        "20261014000020_translation_recovery_phases",
        "alter table public.message_preparation_jobs",
        "create or replace function public.yield_message_word_help",
      ],
      [
        "20261014000021_translation_lease_fencing",
        "alter table public.message_preparation_jobs",
        "create or replace function public.claim_message_preparation_jobs_for_worker",
      ],
      [
        "20260829000003_message_preparation_worker",
        "create or replace function private.request_message_preparation_worker",
        "do $$\ndeclare v_job_id",
      ],
      [
        "20261020000005_group_ai_batching",
        "create or replace function public.claim_message_preparation_jobs_for_worker",
        "-- Rebind legacy interactive",
      ],
      [
        "20261020000005_group_ai_batching",
        "create or replace function public.request_message_translation_job",
        "alter function public.request_message_translation_variant",
      ],
      [
        "20261029000001_message_mentions",
        "create or replace function public.prepare_translation_viewers",
        "",
      ],
      [
        "20261014000021_translation_lease_fencing",
        "create or replace function public.leased_translation_action",
        "select cron.unschedule",
      ],
      [
        "20261014000020_translation_recovery_phases",
        "create or replace function public.finish_message_preparation_job",
        "",
      ],
      [
        "20261014000023_translation_burst_capacity",
        "-- Avoid dispatching idle workers",
        "",
      ],
    ]
  ) {
    try {
      await db.exec(block(await migration(file), start, end));
    } catch (cause) {
      throw new Error(file + " / " + start + ": " + String(cause), { cause });
    }
  }
  await db.exec(
    "revoke all on function public.claim_message_preparation_jobs_for_worker(integer) from public,anon,authenticated; grant execute on function public.claim_message_preparation_jobs_for_worker(integer) to service_role;",
  );
  await db.exec(await migration("20261125000001_message_retry"));
  await db.exec(
    "select set_config('request.jwt.claim.role','service_role',false)",
  );
}
async function expect(db: PGlite, statement: string) {
  const { rows } = await db.query<{ ok: boolean }>(
    "select (" + statement + ") is true as ok",
  );
  if (!rows[0].ok) throw new Error("Assertion failed: " + statement);
}
async function rejects(db: PGlite, sql: string, reason: string) {
  try {
    await db.exec(sql);
  } catch (e) {
    await db.exec("rollback");
    if (String(e).includes(reason)) return;
    throw e;
  }
  throw new Error("Expected SQL to refuse: " + reason);
}
const seedOne = (n: number) =>
  ("insert into public.messages(id,chat_id,created_at) values(fixture.id(3,N),fixture.id(1,1),now());" +
    "insert into public.message_preparation_jobs(message_id,chat_id,viewer_id,learning_language,primary_known_language,language_revision,source_version) " +
    "values(fixture.id(3,N),fixture.id(1,1),fixture.id(2,1),'de','en',1,repeat('a',64));")
    .replaceAll("N", String(n));
const oneChat =
  "insert into public.chats values(fixture.id(1,1)); insert into public.profiles values(fixture.id(2,1));";
const liveLease =
  "(select count(*)=1 from public.message_preparation_jobs j,wave where j.id=(wave.data->0->>'id')::uuid and j.lease_token=(wave.data->0->>'lease_token')::uuid and j.status='processing')";

Deno.test("inactive legacy shared, refused interval, atomic activation and shared rollback", async () => {
  const db = new PGlite();
  try {
    await baseline(db);
    await db.exec(await pool());
    await db.exec(oneChat + seedOne(1));
    await expect(
      db,
      "not exists (select from cron.job where jobname='blab-translation-pool-recovery')",
    );
    await expect(db, "public.claim_translation_dispatch_wave(4) = '[]'::jsonb");
    await expect(
      db,
      "(select body from fixture.http) = '{\"limit\":10}'::jsonb",
    );
    await expect(
      db,
      "not has_function_privilege('authenticated','public.claim_translation_dispatch_wave(integer)','execute') and has_function_privilege('service_role','public.claim_translation_dispatch_wave(integer)','execute')",
    );
    await db.exec(
      "select set_config('request.jwt.claim.role','authenticated',false)",
    );
    await rejects(
      db,
      "select public.claim_translation_dispatch_wave(4)",
      "insufficient_privilege",
    );
    await db.exec(
      "select set_config('request.jwt.claim.role','service_role',false)",
    );
    await db.exec("set fixture.no_interval_cron='on'");
    await rejects(db, await activate(), "interval scheduling unsupported");
    await expect(
      db,
      "not (select enabled from private.translation_dispatch_pool) and (select count(*)=1 from cron.job)",
    );
    await db.exec(
      "reset fixture.no_interval_cron; create temp table old_cron as select command,schedule from cron.job",
    );
    await db.exec(
      "create temp table old_lease as select * from public.claim_message_preparation_jobs_for_worker(10)",
    );
    await expect(db, "(select count(*) from old_lease) = 1");
    await db.exec(await activate());
    await expect(
      db,
      "(select enabled from private.translation_dispatch_pool) and (select jobname='blab-translation-pool-recovery' and schedule='2 seconds' from cron.job)",
    );
    await rejects(db, await targeted(), "roll back translation dispatch pool");
    await db.exec(
      "truncate fixture.http; begin;" + seedOne(2) + seedOne(3) + "commit;",
    );
    await expect(
      db,
      "(select count(*) = 1 and bool_and(body = '{\"dispatchPool\":true}'::jsonb) from fixture.http)",
    );
    await expect(
      db,
      "not exists (select from public.claim_message_preparation_jobs_for_worker(10)) and not exists (select from public.claim_translation_for_message(fixture.id(3,2)))",
    );
    await expect(
      db,
      "(select old_lease.lease_token=j.lease_token from old_lease join public.message_preparation_jobs j using(id))",
    );
    await db.exec(
      "create temp table wave as select public.claim_translation_dispatch_wave(1) data",
    );
    await expect(db, "(select jsonb_array_length(data)=1 from wave)");
    await db.exec(await rollback());
    await expect(
      db,
      "not (select enabled from private.translation_dispatch_pool) and (select count(*)=1 from cron.job join old_cron using(command,schedule) where jobname='blab-message-preparation-recovery')",
    );
    await expect(db, liveLease);
    await db.exec("truncate fixture.http;" + seedOne(4));
    await expect(
      db,
      "(select body from fixture.http) = '{\"limit\":10}'::jsonb",
    );
    await expect(
      db,
      "exists(select from public.claim_message_preparation_jobs_for_worker(10))",
    );
  } finally {
    await db.close();
  }
});

Deno.test("targeted topology survives inactive install and rollback; original retry fixture passes", async () => {
  const db = new PGlite();
  try {
    await baseline(db);
    await db.exec(oneChat + seedOne(1));
    await db.exec(await targeted());
    await db.exec(await pool());
    await expect(
      db,
      "(select jobname='blab-tr-'||fixture.id(3,1) from cron.job)",
    );
    await db.exec(
      "begin;\n" + await read("ops/tests/message_retry_fixture.sql") +
        "\nrollback;",
    );
    await db.exec(await activate());
    await expect(
      db,
      "(select jobname='blab-translation-pool-recovery' from cron.job)",
    );
    await db.exec("select private.translation_deadline(fixture.id(3,1),true)");
    await expect(
      db,
      "not exists(select from cron.job where left(jobname,8)='blab-tr-')",
    );
    await db.exec(seedOne(2));
    await db.exec(
      "update public.message_preparation_jobs set available_at=now()+interval '1 minute' where message_id=fixture.id(3,2)",
    );
    await db.exec(
      "create temp table wave as select public.claim_translation_dispatch_wave(4) data",
    );
    await expect(db, "(select jsonb_array_length(data) = 1 from wave)");
    await db.exec(await rollback());
    await expect(
      db,
      "(select count(*)=2 and bool_and(left(jobname,8)='blab-tr-') from cron.job)",
    );
    await expect(db, liveLease);
    await expect(
      db,
      "not exists(select from public.claim_translation_for_message(fixture.id(3,2)))",
    );
    await db.exec(
      "update public.message_preparation_jobs set available_at=now() where message_id=fixture.id(3,2)",
    );
    await expect(
      db,
      "exists(select from public.claim_translation_for_message(fixture.id(3,2)))",
    );
    await db.exec("delete from public.messages where id=fixture.id(3,2)");
    await expect(
      db,
      "not exists(select from cron.job where jobname='blab-tr-'||fixture.id(3,2))",
    );
  } finally {
    await db.close();
  }
});

Deno.test("100-viewer group with a 2,100-job backlog, 50 DM chats and scalar batches above 1,000", async () => {
  const db = new PGlite();
  try {
    await baseline(db);
    await db.exec(await pool());
    await db.exec(await activate());
    await db.exec(
      "update private.translation_dispatch_pool set message_slots=16",
    );
    await db.exec([
      "insert into public.chats select fixture.id(1,n) from generate_series(1,51) n",
      "insert into public.profiles select fixture.id(2,n) from generate_series(1,100) n",
      "insert into public.messages(id,chat_id,created_at) select fixture.id(3,n),fixture.id(1,1),now()-interval '10 minutes'+n*interval '1 second' from generate_series(1,20) n",
      "insert into public.messages(id,chat_id,created_at) select fixture.id(3,n+20),fixture.id(1,n+1),now()+n*interval '1 second' from generate_series(1,50) n",
      "insert into public.message_preparation_jobs(message_id,chat_id,viewer_id,learning_language,primary_known_language,language_revision,source_version) select m.id,m.chat_id,fixture.id(2,v),'de','en',1,repeat('a',64) from public.messages m cross join lateral generate_series(1,case when m.chat_id=fixture.id(1,1) then 100 else 2 end) v",
      "analyze public.message_preparation_jobs",
      "create temp table waves(wave int, data jsonb)",
      "insert into waves values(1,public.claim_translation_dispatch_wave(8))",
      "insert into waves values(2,public.claim_translation_dispatch_wave(8))",
      "create temp view claimed as select wave, x.* from waves cross join lateral jsonb_to_recordset(data) as x(id uuid,message_id uuid,chat_id uuid,lease_token uuid,attempts int)",
    ].join(";"));
    await expect(
      db,
      "(select count(*)=2100 from public.message_preparation_jobs)",
    );
    await expect(
      db,
      "(select count(*)=114 and count(distinct message_id)=8 and count(distinct lease_token)=114 from claimed where wave=1)",
    );
    await expect(
      db,
      "(select count(*)=100 and bool_and(message_id=fixture.id(3,1)) from claimed where wave=1 and chat_id=fixture.id(1,1))",
    );
    await expect(
      db,
      "(select count(*)=16 and count(distinct chat_id)=8 and bool_and(chat_id<>fixture.id(1,1)) from claimed where wave=2)",
    );
    await expect(db, "public.claim_translation_dispatch_wave(8)='[]'::jsonb");
    for (let wave = 3; wave <= 7; wave++) {
      await db.exec(
        "update public.message_preparation_jobs set status='ready' where status='processing' and chat_id<>fixture.id(1,1); insert into waves values(" +
          wave + ",public.claim_translation_dispatch_wave(8));",
      );
    }
    await expect(
      db,
      "(select count(distinct chat_id)=50 and count(*)=100 from claimed where chat_id<>fixture.id(1,1))",
    );
    await expect(
      db,
      "(select count(*)=0 from claimed where wave between 2 and 6 and chat_id=fixture.id(1,1))",
    );
    await expect(
      db,
      "(select count(*)=100 and bool_and(attempts=1) from public.message_preparation_jobs where message_id=fixture.id(3,1) and status='processing')",
    );
    await db.exec(
      "update public.message_preparation_jobs set status='ready' where status='processing'; insert into waves values(8,public.claim_translation_dispatch_wave(16));",
    );
    await expect(
      db,
      "(select count(*)=1400 and count(distinct message_id)=14 and count(distinct lease_token)=count(*) from claimed where wave=8)",
    );
    await expect(
      db,
      "not exists (select from claimed where wave=8 group by message_id having count(*)<>100)",
    );
    await expect(
      db,
      "(select count(j.id) = (select count(*) from claimed where wave=8) from public.message_preparation_jobs j join claimed c using(id,lease_token) where c.wave=8 and j.status='processing')",
    );
  } finally {
    await db.close();
  }
});

Deno.test("lost insert wake, Retry-After, heartbeat, exhausted lease and edit/delete fencing", async () => {
  const db = new PGlite();
  try {
    await baseline(db);
    await db.exec(await pool());
    await db.exec(await activate());
    await db.exec("set fixture.drop_http = 'on';" + oneChat + seedOne(1));
    await expect(
      db,
      "(select count(*)=0 from fixture.http) and (select status='queued' from public.message_preparation_jobs)",
    );
    await db.exec(
      "reset fixture.drop_http; select private.recover_translation_dispatch_pool()",
    );
    await expect(
      db,
      "(select count(*)=1 and bool_and(body='{\"dispatchPool\":true}'::jsonb) from fixture.http)",
    );
    await db.exec(
      "create temp table wave as select public.claim_translation_dispatch_wave(4) data",
    );
    await expect(db, liveLease);
    await expect(
      db,
      "(select public.leased_translation_action((data->0->>'id')::uuid,(data->0->>'lease_token')::uuid,'finish','{\"outcome\":\"retry\",\"delaySeconds\":420,\"reason\":\"provider_429\"}')='true'::jsonb from wave)",
    );
    await db.exec(
      "truncate fixture.http; select private.recover_translation_dispatch_pool()",
    );
    await expect(
      db,
      "(select count(*)=0 from fixture.http) and (select status='queued' and last_error='provider_429' and available_at > now()+interval '6 minutes' from public.message_preparation_jobs)",
    );
    await expect(db, "public.claim_translation_dispatch_wave(4) = '[]'::jsonb");
    await db.exec(
      "update public.message_preparation_jobs set available_at=now()-interval '1 second'; select private.recover_translation_dispatch_pool(); create temp table fresh as select public.claim_translation_dispatch_wave(4) data",
    );
    await expect(
      db,
      "(select count(*)=1 from fixture.http) and (select (fresh.data->0->>'attempts')::int=2 and fresh.data->0->>'lease_token' <> wave.data->0->>'lease_token' from fresh,wave)",
    );
    await expect(
      db,
      "(select public.renew_message_preparation_leases(jsonb_build_array(jsonb_build_object('id',data->0->>'id','lease',data->0->>'lease_token'))) from fresh)",
    );
    await expect(
      db,
      "(select not public.renew_message_preparation_leases(jsonb_build_array(jsonb_build_object('id',data->0->>'id','lease',data->0->>'lease_token'))) from wave)",
    );
    await expect(
      db,
      "(select public.leased_translation_action((data->0->>'id')::uuid,(data->0->>'lease_token')::uuid,'finish','{\"outcome\":\"ready\"}')='false'::jsonb from wave)",
    );
    await db.exec(
      "update public.message_preparation_jobs set locked_at=now()-interval '1 minute'; truncate fixture.http; select private.recover_translation_dispatch_pool(); create temp table reclaimed as select public.claim_translation_dispatch_wave(4) data",
    );
    await expect(
      db,
      "(select count(*)=1 from fixture.http) and (select (reclaimed.data->0->>'attempts')::int=3 and reclaimed.data->0->>'lease_token'<>fresh.data->0->>'lease_token' from reclaimed,fresh)",
    );
    await expect(
      db,
      "(select public.leased_translation_action((data->0->>'id')::uuid,(data->0->>'lease_token')::uuid,'prepare')='{\"status\":\"stale\"}'::jsonb from fresh)",
    );
    await db.exec(
      "update public.message_preparation_jobs set locked_at=now()-interval '1 minute',attempts=4",
    );
    await expect(db, "public.claim_translation_dispatch_wave(4) = '[]'::jsonb");
    await expect(
      db,
      "(select status='failed' and lease_token is null and locked_at is null and attempts=4 and last_error='lease_expired' from public.message_preparation_jobs)",
    );

    // Model edit invalidation at the queue boundary; this fixture does not install Stream mirroring.
    await db.exec(
      seedOne(2) +
        "update public.message_preparation_jobs set source_version=encode(sha256(convert_to('synthetic','UTF8')),'hex') where message_id=fixture.id(3,2);" +
        "create temp table before_edit as select public.claim_translation_dispatch_wave(4) data;" +
        "update public.messages set body='edited synthetic text' where id=fixture.id(3,2);" +
        "insert into public.message_preparation_jobs(message_id,chat_id,viewer_id,learning_language,primary_known_language,language_revision,source_version) values(fixture.id(3,2),fixture.id(1,1),fixture.id(2,1),'de','en',1,encode(sha256(convert_to('edited synthetic text','UTF8')),'hex'));",
    );
    await expect(db, "public.claim_translation_dispatch_wave(4)='[]'::jsonb");
    await expect(
      db,
      "(select public.prepare_translation_viewers(jsonb_build_array(jsonb_build_object('id',data->0->>'id','lease',data->0->>'lease_token')))->0->'prepared'->>'status'='stale' from before_edit)",
    );
    await expect(
      db,
      "(select public.leased_translation_action((data->0->>'id')::uuid,(data->0->>'lease_token')::uuid,'finish','{\"outcome\":\"stale\"}')='true'::jsonb from before_edit)",
    );
    await db.exec(
      "create temp table after_edit as select public.claim_translation_dispatch_wave(4) data",
    );
    await expect(
      db,
      "(select jsonb_array_length(data)=1 and data->0->>'source_version'=encode(sha256(convert_to('edited synthetic text','UTF8')),'hex') from after_edit)",
    );
    await db.exec(
      "update public.messages set deleted_at=now() where id=fixture.id(3,2)",
    );
    await expect(
      db,
      "(select public.prepare_translation_viewers(jsonb_build_array(jsonb_build_object('id',data->0->>'id','lease',data->0->>'lease_token')))->0->'prepared'->>'status'='stale' from after_edit)",
    );
    await db.exec("delete from public.messages where id=fixture.id(3,2)");
    await expect(
      db,
      "not exists(select from public.message_preparation_jobs where message_id=fixture.id(3,2)) and (select public.leased_translation_action((data->0->>'id')::uuid,(data->0->>'lease_token')::uuid,'prepare')='{\"status\":\"stale\"}'::jsonb from after_edit)",
    );
  } finally {
    await db.close();
  }
});

Deno.test("inspect claim plan with 30,000 terminal jobs and 100 due viewer jobs", async () => {
  const db = new PGlite();
  try {
    await baseline(db);
    await db.exec(await pool());
    await db.exec(await activate());
    await db.exec([
      oneChat +
      "insert into public.profiles select fixture.id(2,n) from generate_series(2,100) n",
      "insert into public.messages(id,chat_id,created_at) values(fixture.id(3,1),fixture.id(1,1),now())",
      "insert into public.message_preparation_jobs(message_id,chat_id,viewer_id,learning_language,primary_known_language,language_revision,source_version,status) select fixture.id(3,1),fixture.id(1,1),fixture.id(2,1),'de','en',1,lpad(to_hex(n),64,'0'),'ready' from generate_series(1,30000) n",
      "insert into public.message_preparation_jobs(message_id,chat_id,viewer_id,learning_language,primary_known_language,language_revision,source_version) select fixture.id(3,1),fixture.id(1,1),fixture.id(2,n),'de','en',1,repeat('a',64) from generate_series(1,100) n",
      "analyze public.message_preparation_jobs",
    ].join(";"));
    const claimSql = block(
      await pool(),
      "with busy as materialized",
      "return v_claimed",
    )
      .replace(" into v_claimed", "")
      .replaceAll("v_capacity", "8")
      .replaceAll("v_now", "now()");
    await db.exec("begin");
    const plan = await db.query<{ "QUERY PLAN": string }>(
      "explain (analyze, buffers, timing off) " + claimSql,
    );
    await db.exec("rollback");
    await expect(
      db,
      "(select count(*)=100 from public.message_preparation_jobs where status='queued')",
    );
    const scans = plan.rows.map((row) => row["QUERY PLAN"].trim()).filter((
      line,
    ) => /(?:Scan|Rows Removed)\b/.test(line));
    console.log(
      "Fixture-only plan (warm, single session; not a capacity measurement):\n" +
        scans.join("\n"),
    );
  } finally {
    await db.close();
  }
});
