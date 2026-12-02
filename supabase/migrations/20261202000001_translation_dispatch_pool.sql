-- Install inactive. Enable only after deploying the compatible worker and
-- validating provider, database and Edge Function limits for this environment.
create table private.translation_dispatch_pool (
  singleton boolean primary key default true check (singleton),
  enabled boolean not null default false,
  message_slots integer not null default 4 check (message_slots between 4 and 32),
  legacy_mode text check (legacy_mode in ('shared', 'targeted')),
  legacy_schedule text,
  legacy_command text,
  check (enabled = (legacy_mode is not null)),
  check ((legacy_mode is not distinct from 'shared') = (legacy_schedule is not null and legacy_command is not null))
);
insert into private.translation_dispatch_pool default values;
revoke all on private.translation_dispatch_pool from public, anon, authenticated;

create index message_preparation_pool_due_idx
  on public.message_preparation_jobs (available_at, message_id)
  where status = 'queued';
create index message_preparation_pool_processing_msg_idx
  on public.message_preparation_jobs (message_id) where status = 'processing';
create index message_preparation_pool_processing_expiry_idx
  on public.message_preparation_jobs (locked_at) where status = 'processing';

-- A coalesced, best effort kick. The jobs, not the HTTP request, own durability.
-- pg_net sends only after commit; a skipped or failed kick is safe to recover.
create function private.kick_translation_dispatch_pool()
returns void language plpgsql security definer set search_path = pg_catalog as $$
declare
  v_url text;
  v_key text;
begin
  if not exists (select from private.translation_dispatch_pool where enabled) then return; end if;
  if not pg_try_advisory_xact_lock(hashtext('blab_translation_dispatch_kick')) then return; end if;
  if nullif(current_setting('blab.translation_dispatch_kicked', true), '') = 'yes' then return; end if;
  perform set_config('blab.translation_dispatch_kicked', 'yes', true);

  select decrypted_secret into v_url from vault.decrypted_secrets
  where name = 'blab_translation_worker_url';
  select decrypted_secret into v_key from vault.decrypted_secrets
  where name = 'blab_worker_service_role_key';
  if v_url is null or v_url !~ '^https?://[^/]+/functions/v1/prepare-message-jobs$'
     or v_key is null or length(v_key) < 24 then return; end if;
  perform net.http_post(
    url := v_url,
    body := '{"dispatchPool":true}'::jsonb,
    headers := jsonb_build_object('Content-Type', 'application/json', 'Authorization', 'Bearer ' || v_key),
    timeout_milliseconds := 5000
  );
exception when others then
  raise warning 'Blab translation pool wake failed: %', sqlstate;
end $$;
revoke all on function private.kick_translation_dispatch_pool() from public, anon, authenticated;

create function private.recover_translation_dispatch_pool()
returns void language plpgsql security definer set search_path = pg_catalog as $$
declare v_slots integer;
begin
  select message_slots into v_slots from private.translation_dispatch_pool where enabled;
  if not found then return; end if;
  if exists (select from public.message_preparation_jobs
      where status = 'processing' and locked_at < now() - interval '45 seconds')
     or (exists (select from public.message_preparation_jobs where status = 'queued' and available_at <= now())
         and (select count(distinct message_id) from public.message_preparation_jobs where status = 'processing') < v_slots)
  then perform private.kick_translation_dispatch_pool(); end if;
end $$;
revoke all on function private.recover_translation_dispatch_pool() from public, anon, authenticated;
-- Ops installs the recovery schedule only when it atomically switches owners.

create or replace function private.translation_job_changed() returns trigger
language plpgsql security definer set search_path = pg_catalog as $$
declare mid uuid;
begin
  if exists (select from private.translation_dispatch_pool where enabled) then
    -- Full invocations refill after every completed message. A new job can
    -- also use idle capacity immediately. No per-message cron writes here.
    if tg_op = 'INSERT' then
      if exists (select from changed_jobs where status = 'queued' and available_at <= now()) then
        perform private.kick_translation_dispatch_pool();
      end if;
    end if;
    return null;
  end if;
  if tg_op = 'DELETE' then
    for mid in select distinct message_id from removed_jobs order by message_id loop
      perform private.translation_deadline(mid, false);
    end loop;
  else
    for mid in select distinct message_id from changed_jobs order by message_id loop
      perform private.translation_deadline(mid, exists (
        select from changed_jobs where message_id = mid and status = 'queued'));
    end loop;
  end if;
  return null;
end $$;

create function public.claim_translation_dispatch_wave(p_limit integer)
-- Scalar array: PostgREST must not silently truncate one claimed message's viewers.
returns jsonb
language plpgsql security definer set search_path = pg_catalog as $$
declare v_slots integer; v_capacity integer; v_claimed jsonb; v_now timestamptz;
begin
  if auth.role() is distinct from 'service_role' then raise insufficient_privilege; end if;
  if not pg_try_advisory_xact_lock(hashtext('blab_message_preparation_claim')) then return '[]'::jsonb; end if;
  -- Serialize the flag read with activation/rollback, retaining existing leases.
  lock table public.message_preparation_jobs in row exclusive mode;
  select message_slots into v_slots from private.translation_dispatch_pool where enabled;
  if not found then return '[]'::jsonb; end if;
  v_now := clock_timestamp();
  update public.message_preparation_jobs
  set status = case when attempts >= 4 then 'failed' else 'queued' end,
      locked_at = null, lease_token = null, available_at = v_now, last_error = 'lease_expired'
  where status = 'processing' and locked_at < v_now - interval '45 seconds';

  select least(greatest(0, v_slots - count(distinct message_id)),
               greatest(1, least(coalesce(p_limit, 4), 16)))::integer into v_capacity
  from public.message_preparation_jobs where status = 'processing';
  if v_capacity = 0 then return '[]'::jsonb; end if;

  with busy as materialized (
    select distinct message_id from public.message_preparation_jobs where status = 'processing'
  ), due as (
    -- Collapse viewers before joining/sorting by chat and message age.
    select distinct j.message_id from public.message_preparation_jobs j
    where j.status = 'queued' and j.available_at <= v_now
      and not exists (select from busy where busy.message_id = j.message_id)
  ), active as (
    select m.chat_id, count(*) as n
    from busy join public.messages m on m.id = busy.message_id group by m.chat_id
  ), ranked as (
    select m.id as message_id, m.created_at,
      row_number() over (partition by m.chat_id order by m.created_at, m.id)
      + coalesce(a.n, 0) as turn
    from due join public.messages m on m.id = due.message_id left join active a using (chat_id)
  ), picked as (
    select message_id from ranked order by turn, created_at, message_id limit v_capacity
  ), claimed as (
    update public.message_preparation_jobs j
    set status = 'processing', locked_at = clock_timestamp(),
        lease_token = gen_random_uuid(), attempts = j.attempts + 1
    from picked p
    where j.message_id = p.message_id and j.status = 'queued' and j.available_at <= v_now
    returning j.*
  )
  select coalesce(jsonb_agg(to_jsonb(claimed)), '[]'::jsonb) into v_claimed from claimed;
  return v_claimed;
end $$;
revoke all on function public.claim_translation_dispatch_wave(integer) from public, anon, authenticated;
grant execute on function public.claim_translation_dispatch_wave(integer) to service_role;

-- Keep both legacy RPCs while disabled. Late requests cannot bypass pool fairness.
create or replace function public.claim_translation_for_message(p_message_id uuid)
returns setof public.message_preparation_jobs
language plpgsql security definer set search_path=pg_catalog as $$
begin
  if auth.role() is distinct from 'service_role' then raise insufficient_privilege; end if;
  if not pg_try_advisory_xact_lock(hashtext('blab_message_preparation_claim')) then return; end if;
  lock table public.message_preparation_jobs in row exclusive mode;
  if exists (select from private.translation_dispatch_pool where enabled) then return; end if;

  update public.message_preparation_jobs
  set status=case when attempts>=4 then 'failed' else 'queued' end,
      locked_at=null, lease_token=null, available_at=clock_timestamp(), last_error='lease_expired'
  where message_id=p_message_id and status='processing'
    and locked_at < clock_timestamp()-interval '45 seconds';

  if exists (select from public.message_preparation_jobs where message_id=p_message_id and status='processing')
     or (select count(distinct message_id) from public.message_preparation_jobs where status='processing') >= 4
  then return; end if;

  return query update public.message_preparation_jobs
  set status='processing', locked_at=clock_timestamp(), lease_token=gen_random_uuid(), attempts=attempts+1
  where message_id=p_message_id and status='queued' and available_at<=clock_timestamp()
  returning *;
end $$;

create or replace function public.claim_message_preparation_jobs_for_worker(p_limit integer default 10)
returns setof public.message_preparation_jobs
language plpgsql security definer set search_path=public,extensions as $$
declare capacity integer; chosen uuid;
begin
 if auth.role() is distinct from 'service_role' then raise insufficient_privilege; end if;
 if not pg_try_advisory_xact_lock(hashtext('blab_message_preparation_claim')) then return; end if;
  lock table public.message_preparation_jobs in row exclusive mode;
  if exists (select from private.translation_dispatch_pool where enabled) then return; end if;
 update public.message_preparation_jobs set status=case when attempts>=4 then 'failed' else 'queued' end,
  locked_at=null,lease_token=null,available_at=clock_timestamp(),last_error='lease_expired'
  where status='processing' and locked_at<clock_timestamp()-interval '45 seconds';
 select greatest(0,4-count(distinct message_id))::integer into capacity
  from public.message_preparation_jobs where status='processing';
 if capacity=0 then return; end if;
 select j.message_id into chosen from public.message_preparation_jobs j join public.messages m on m.id=j.message_id
  where j.status='queued' and j.available_at<=clock_timestamp()
   and not exists(select 1 from public.message_preparation_jobs busy where busy.message_id=j.message_id and busy.status='processing')
  order by m.created_at,m.id,j.id limit 1;
 if chosen is null then return; end if;
 return query update public.message_preparation_jobs set status='processing',locked_at=clock_timestamp(),
  lease_token=gen_random_uuid(),attempts=attempts+1 where message_id=chosen and status='queued' and available_at<=clock_timestamp() returning *;
end; $$;

-- An already-dequeued legacy cron run must not recreate timers after cutover.
create or replace function private.translation_deadline(mid uuid, wake boolean)
returns void language plpgsql security definer set search_path=pg_catalog as $$
declare
  timer_name text := 'blab-tr-' || mid::text;
  next_due timestamptz;
  current_timer cron.job%rowtype;
begin
  lock table public.message_preparation_jobs in row exclusive mode;
  if exists (select from private.translation_dispatch_pool where enabled) then return; end if;
  perform pg_advisory_xact_lock(hashtextextended(timer_name,0));
  select min(case when status='processing' then locked_at+interval '45 seconds' else available_at end)
    into next_due from public.message_preparation_jobs
    where message_id=mid and status in ('queued','processing');
  select * into current_timer from cron.job where jobname=timer_name and username=current_user;
  if next_due is null then
    if current_timer.jobid is not null then perform cron.unschedule(current_timer.jobid); end if;
    return;
  end if;
  if wake and next_due<=clock_timestamp() then perform private.dispatch_translation(mid); end if;
  -- Only unfinished messages have a timer. A missed minute during downtime
  -- must not defer recovery until the next day or year.
  if current_timer.jobid is null then
    perform cron.schedule(timer_name,'* * * * *',
      format('select private.translation_deadline(%L::uuid,true)',mid));
  end if;
end $$;
