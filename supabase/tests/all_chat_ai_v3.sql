-- Disposable PostgreSQL only. No external calls. Every fixture is rolled back.
begin;
do $$ begin
  if current_setting('blab.allow_all_chat_ai_v3_fixture', true) is distinct from 'isolated-local-only' then
    raise exception 'isolated_local_backend_required';
  end if;
end $$;
alter table public.message_preparation_jobs disable trigger dispatch_message_preparation_jobs;
alter table public.push_notification_events disable trigger send_push_notification_event;
insert into public.app_distribution_policy(singleton, channel) values (true, 'public')
  on conflict (singleton) do update set channel = 'public';

create function pg_temp.uid(i int) returns uuid language sql immutable as $$
  select ('b1000000-0000-4000-8000-' || lpad(i::text, 12, '0'))::uuid;
$$;
create function pg_temp.mid(i int) returns uuid language sql immutable as $$
  select ('b2000000-0000-4000-8000-' || lpad(i::text, 12, '0'))::uuid;
$$;
create function pg_temp.check_case(label text, ok boolean) returns text language plpgsql as $$
begin
  if ok is distinct from true then raise exception 'v3 assertion failed: %', label; end if;
  return 'PASS: ' || label;
end $$;
insert into auth.users(id, email, raw_user_meta_data)
  select pg_temp.uid(i), 'all-chat-ai-' || i || '@blab.test', '{"name":"Synthetic member"}'::jsonb
  from generate_series(1, 4) i;
update public.profiles set primary_known_language = 'en' where id in (pg_temp.uid(1), pg_temp.uid(2), pg_temp.uid(3), pg_temp.uid(4));
insert into public.chats(id, member_low_id, member_high_id) values (pg_temp.uid(10), pg_temp.uid(1), pg_temp.uid(2));
insert into public.chat_members(chat_id, user_id, learning_language, mode) values
 (pg_temp.uid(10), pg_temp.uid(1), 'de', 'practice'),
 (pg_temp.uid(10), pg_temp.uid(2), 'es', 'normal');

set local role authenticated;
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(1))::text, true);
select pg_temp.check_case('no consent returns a null notice', public.get_chat_ai_consent() =
  '{"practice":false,"translation":false,"notice_version":null}');
insert into public.messages(id,chat_id,sender_id,body) values (pg_temp.mid(1),pg_temp.uid(10),auth.uid(),'Before acceptance');
select public.set_practice_ai_consent(true, 2);
select pg_temp.check_case('v2 accepted, old keys preserved', public.get_chat_ai_consent() =
  '{"practice":true,"translation":false,"notice_version":2}');
insert into public.messages(id,chat_id,sender_id,body,ai_practice_requested) values
 (pg_temp.mid(2),pg_temp.uid(10),auth.uid(),'V2 practice with intent',true),
 (pg_temp.mid(3),pg_temp.uid(10),auth.uid(),'V2 practice old client',false);
update public.chat_members set mode = 'normal' where chat_id = pg_temp.uid(10) and user_id = auth.uid();
insert into public.messages(id,chat_id,sender_id,body,ai_practice_requested) values
 (pg_temp.mid(4),pg_temp.uid(10),auth.uid(),'V2 normal even with intent',true);
reset role;
create temp table old_v2_epoch as select practice_epoch from private.chat_ai_consent where user_id = pg_temp.uid(1);
select pg_temp.check_case('only v2 Practice with intent has a v2 stamp',
  (select array_agg(message_id) from private.chat_ai_message_grants where author_id = pg_temp.uid(1)) = array[pg_temp.mid(2)]);

-- Do not put an exact target cache in the durable worker's path. This row
-- represents existing source-language evidence for presentation to a Normal viewer.
insert into public.message_translations(message_id,target_lang,interface_lang,translation_text,interface_text,source_lang,aid_mode,source_hash,cache_contract_version)
  values (pg_temp.mid(4),'fr','en','Bonjour','V2 normal even with intent','en','translation',encode(extensions.digest('V2 normal even with intent','sha256'),'hex'),'minimal-source-anchor-v11');
set local role authenticated;
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(2))::text, true);
select pg_temp.check_case('v2 Normal displays known source without asking for more work',
  public.request_message_translation_variant(pg_temp.mid(4), 'en', false)->>'status' = 'no_aid_needed');
reset role;

create function pg_temp.path(i int, viewer int, expected text, allowed boolean,
    capability boolean default true, lease_valid boolean default true, source_valid boolean default true)
returns text language plpgsql as $$
declare j public.message_preparation_jobs%rowtype; args jsonb; prepared jsonb;
begin
  select * into strict j from public.message_preparation_jobs where message_id = pg_temp.mid(i) and viewer_id = pg_temp.uid(viewer);
  args := jsonb_build_array(jsonb_build_object('id', j.id, 'lease', case when lease_valid then j.lease_token else gen_random_uuid() end)
    || case when capability then '{"noticeVersion":3}'::jsonb else '{}'::jsonb end);
  prepared := public.prepare_translation_viewers(args)->0->'prepared';
  if prepared->>'status' is distinct from expected or prepared ? 'context'
    or (expected <> 'ready' and prepared ? 'text')
    or (expected = 'ready' and i > 4 and prepared->'noticeVersion' is distinct from '3'::jsonb)
    or public.dispatch_practice_chat_ai(j.message_id, case when source_valid then j.source_version
        else repeat('0',64) end, args, null) is distinct from allowed then
    raise exception 'unexpected preparation/dispatch for message %, viewer %: status %', i, viewer, prepared->>'status';
  end if;
  return format('PASS: message %s viewer %s -> %s, dispatch=%s', i, viewer, expected, allowed);
end $$;
update public.chat_members set mode = 'practice' where chat_id = pg_temp.uid(10) and user_id = pg_temp.uid(1);
select set_config('request.jwt.claims','{"role":"service_role"}',true);
update public.message_preparation_jobs set status = 'processing', lease_token = gen_random_uuid(), locked_at = clock_timestamp()
  where message_id in (pg_temp.mid(1),pg_temp.mid(2),pg_temp.mid(3),pg_temp.mid(4));
select pg_temp.path(2, 1, 'ready', true, false);
select pg_temp.path(2, 2, 'consent_required', false);
select pg_temp.path(4, 2, 'consent_required', false);

set local role authenticated;
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(1))::text, true);
select public.set_practice_ai_consent(true, 3);
-- Regression (parent review): the client gate requires notice_version=3 AND
-- practice AND translation, and issues a single RPC for v3. A v3 accept that
-- left translation false trapped every new signup on the agreement screen.
select pg_temp.check_case('v3 accept grants both scopes in one write', public.get_chat_ai_consent() =
  '{"practice":true,"translation":true,"notice_version":3}');
-- The private schema stays unreadable to authenticated users; inspect the
-- stored decision as the migration owner, then return to the authenticated role.
reset role;
create temp table v3_receipt as
  select practice_epoch, practice_notice_accepted_at, translation_allowed
    from private.chat_ai_consent where user_id = pg_temp.uid(1);
select pg_temp.check_case('v3 accept records a dated epoch and translation grant',
  exists (select from v3_receipt
          where practice_epoch is not null and practice_notice_accepted_at is not null
            and translation_allowed));
set local role authenticated;
select public.set_practice_ai_consent(true, 3);
reset role;
select pg_temp.check_case('repeat v3 accept is idempotent and keeps both scopes',
  (select c.practice_epoch = r.practice_epoch
        and c.practice_notice_accepted_at = r.practice_notice_accepted_at
        and c.translation_allowed and r.translation_allowed
     from private.chat_ai_consent c cross join v3_receipt r
     where c.user_id = pg_temp.uid(1)));
set local role authenticated;
select 'PASS: repeat v3 accept is idempotent and keeps both scopes';
insert into public.messages(id,chat_id,sender_id,body,created_at) values
 (pg_temp.mid(5),pg_temp.uid(10),auth.uid(),'V3 Practice flag absent',clock_timestamp()),
 (pg_temp.mid(6),pg_temp.uid(10),auth.uid(),'V3 to edit',clock_timestamp()),
 (pg_temp.mid(7),pg_temp.uid(10),auth.uid(),'V3 to delete',clock_timestamp()),
 (pg_temp.mid(8),pg_temp.uid(10),auth.uid(),'Backdated import',statement_timestamp() - interval '1 minute');
update public.chat_members set mode = 'normal' where chat_id = pg_temp.uid(10) and user_id = auth.uid();
insert into public.messages(id,chat_id,sender_id,body,created_at) values
 (pg_temp.mid(9),pg_temp.uid(10),auth.uid(),'V3 Normal known English',clock_timestamp());
insert into public.messages(id,chat_id,sender_id,body,created_at,message_type) values
 (pg_temp.mid(10),pg_temp.uid(10),auth.uid(),'V3 image caption',clock_timestamp(),'image');
select set_config('fixture.group',(select chat_id::text from public.create_group('V3 synthetic group')),true);
select public.set_learning_language(current_setting('fixture.group')::uuid,'de');
reset role;
select pg_temp.check_case('new epoch is not v2 epoch',
  (select practice_epoch from private.chat_ai_consent where user_id = pg_temp.uid(1)) <>
  (select practice_epoch from old_v2_epoch));
insert into public.chat_members(chat_id,user_id,learning_language,mode) values
 (current_setting('fixture.group')::uuid,pg_temp.uid(2),'es','normal'),
 (current_setting('fixture.group')::uuid,pg_temp.uid(3),'de','practice');
update public.chat_members set practice_language_selected_at = null where chat_id = current_setting('fixture.group')::uuid and user_id = pg_temp.uid(2);
set local role authenticated;
insert into public.messages(id,chat_id,sender_id,body,created_at) values
 (pg_temp.mid(11),current_setting('fixture.group')::uuid,auth.uid(),'V3 group before late join',clock_timestamp());
reset role;
insert into public.chat_members(chat_id,user_id,learning_language,mode) values
 (current_setting('fixture.group')::uuid,pg_temp.uid(4),'es','normal');
set local role authenticated;
update public.chat_members set mode = 'normal' where chat_id = current_setting('fixture.group')::uuid and user_id = auth.uid();
insert into public.messages(id,chat_id,sender_id,body,created_at) values
 (pg_temp.mid(12),current_setting('fixture.group')::uuid,auth.uid(),'V3 group Normal author',clock_timestamp());
reset role;
insert into public.message_translations(message_id,target_lang,interface_lang,translation_text,interface_text,source_lang,aid_mode,source_hash,cache_contract_version)
  values (pg_temp.mid(9),'fr','en','Bonjour','V3 Normal known English','en','translation',encode(extensions.digest('V3 Normal known English','sha256'),'hex'),'minimal-source-anchor-v11');

select pg_temp.check_case('no backfill or attachments stamped', not exists (
  select from private.chat_ai_message_grants where message_id in (pg_temp.mid(1),pg_temp.mid(3),pg_temp.mid(4),pg_temp.mid(8),pg_temp.mid(10))));
select pg_temp.check_case('new group member has no earlier job', not exists (
  select from public.message_preparation_jobs where message_id = pg_temp.mid(11) and viewer_id = pg_temp.uid(4)));
select pg_temp.check_case('Normal member without Practice setup has known-language job', exists (
  select from public.message_preparation_jobs where message_id = pg_temp.mid(11) and viewer_id = pg_temp.uid(2)
    and learning_language = 'en' and primary_known_language = 'en'));

select set_config('request.jwt.claims','{"role":"service_role"}',true);
update public.message_preparation_jobs set status = 'processing', lease_token = gen_random_uuid(), locked_at = clock_timestamp()
  where message_id in (select pg_temp.mid(i) from generate_series(5,12) i);
select pg_temp.path(1, 1, 'consent_required', false);
select pg_temp.path(2, 1, 'consent_required', false);
select pg_temp.path(5, 1, 'ready', true);
select pg_temp.path(5, 2, 'ready', true);
select pg_temp.path(5, 2, 'consent_required', false, false);
select pg_temp.path(5, 2, 'stale', false, true, false);
select pg_temp.path(5, 2, 'ready', false, true, true, false);
select pg_temp.path(8, 2, 'consent_required', false);
select pg_temp.path(9, 2, 'ready', true);
select pg_temp.path(10, 2, 'consent_required', false);
select pg_temp.path(11, 1, 'ready', true);
select pg_temp.path(11, 2, 'ready', true);
select pg_temp.path(11, 3, 'ready', true);
select pg_temp.path(12, 4, 'ready', true);
-- Publish synthetic provider output through the unchanged, recipient-scoped API.
select pg_temp.check_case('eligible group recipient output commits',
  public.complete_group_translation_viewers(jsonb_build_array(jsonb_build_object(
    'jobId',j.id,'lease',j.lease_token,'result',jsonb_build_object(
      'mode','translation','sourceLang','en','translation','Hola','interfaceText','V3 group Normal author',
      'tokens','[]'::jsonb,'formAlternatives',null,'contractVersion','minimal-source-anchor-v11'
    ))))->0->>'error' is null)
  from public.message_preparation_jobs j where j.message_id = pg_temp.mid(12) and j.viewer_id = pg_temp.uid(4);
set local role authenticated;
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(4))::text, true);
select pg_temp.check_case('recipient can read their prepared result', exists (
  select from public.message_prepared_packages where message_id = pg_temp.mid(12)
    and viewer_id = auth.uid() and status = 'ready' and translation_text = 'Hola'));
reset role;
set local role authenticated;
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(2))::text, true);
select pg_temp.check_case('v3 Normal still displays known source',
  public.request_message_translation_variant(pg_temp.mid(9), 'en', false)->>'status' = 'no_aid_needed');
reset role;
select set_config('request.jwt.claims','{"role":"service_role"}',true);

-- Even a forged leased job for a nonmember cannot dispatch.
insert into public.message_preparation_jobs(message_id,chat_id,viewer_id,learning_language,primary_known_language,language_revision,source_version,status,lease_token,locked_at)
  select message_id,chat_id,pg_temp.uid(3),learning_language,primary_known_language,language_revision,source_version,'processing',gen_random_uuid(),clock_timestamp()
  from public.message_preparation_jobs where message_id = pg_temp.mid(9) and viewer_id = pg_temp.uid(2);
select pg_temp.path(9, 3, 'stale', false);

create temp table invalidated_jobs as select * from public.message_preparation_jobs where viewer_id = pg_temp.uid(2)
  and message_id in (pg_temp.mid(6),pg_temp.mid(7),pg_temp.mid(9));
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(1))::text, true);
set local role authenticated;
update public.messages set body = 'Edited text' where id = pg_temp.mid(6);
update public.messages set deleted_at = clock_timestamp() where id = pg_temp.mid(7);
reset role;
select pg_temp.check_case('edit and deletion remove the grant', not exists (
  select from private.chat_ai_message_grants where message_id in (pg_temp.mid(6),pg_temp.mid(7))));
select set_config('request.jwt.claims','{"role":"service_role"}',true);
select pg_temp.check_case('retained old edit/delete leases cannot dispatch', bool_and(not public.dispatch_practice_chat_ai(
  j.message_id,j.source_version,jsonb_build_array(jsonb_build_object('id',j.id,'lease',j.lease_token,'noticeVersion',3)),null)))
  from invalidated_jobs j where j.message_id in (pg_temp.mid(6),pg_temp.mid(7));

-- Reacceptance cannot replay a previously stamped v3 message.
set local role authenticated;
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(1))::text, true);
select public.set_practice_ai_consent(false, 3);
select pg_temp.check_case('v3 revoke clears both scopes',
  public.get_chat_ai_consent() = '{"practice":false,"translation":false,"notice_version":null}');
select public.set_practice_ai_consent(true, 3);
select pg_temp.check_case('v3 reaccept restores both scopes',
  public.get_chat_ai_consent() = '{"practice":true,"translation":true,"notice_version":3}');
reset role;
select set_config('request.jwt.claims','{"role":"service_role"}',true);
select pg_temp.path(5, 2, 'consent_required', false);

-- Stream service projection alone is not consent. Prove the same SQL path used
-- by the Stream edge webhook with a genuine author command and a fresh snapshot.
insert into public.chat_message_transports(chat_id, provider, migration_state)
  values (pg_temp.uid(10), 'stream', 'active');
set local role authenticated;
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(1))::text, true);
select pg_temp.check_case('authenticated Stream send authorized', public.authorize_stream_message_command(
  pg_temp.uid(20),pg_temp.uid(10),pg_temp.mid(14),'send','V3 canonical text',null,'[]')->>'status' = 'authorized');
reset role;
-- In real traffic the command is in a separate transaction from acceptance.
update public.stream_message_commands set created_at = clock_timestamp() where request_id = pg_temp.uid(20);
select set_config('request.jwt.claims','{"role":"service_role"}',true);
create function pg_temp.project_text(i int, body text) returns text language sql as $$
  select public.apply_stream_message_snapshot(pg_temp.uid(10), jsonb_build_object(
    'id',pg_temp.mid(i),'user',jsonb_build_object('id',pg_temp.uid(1)),
    'cid','blab:' || pg_temp.uid(10)::text,'type','regular','text',body,
    'created_at',clock_timestamp(),'updated_at',clock_timestamp()));
$$;
select pg_temp.check_case('canonical text projected', pg_temp.project_text(14,'V3 canonical text') = 'applied');
select pg_temp.check_case('import is still delivered', pg_temp.project_text(15,'No author command') = 'applied');
select pg_temp.check_case('only exact fresh authenticated Stream send gets a grant',
  exists (select from private.chat_ai_message_grants where message_id = pg_temp.mid(14) and practice_notice_version = 3)
  and not exists (select from private.chat_ai_message_grants where message_id = pg_temp.mid(15)));
update public.message_preparation_jobs set status = 'processing', lease_token = gen_random_uuid(), locked_at = clock_timestamp()
  where message_id in (pg_temp.mid(14),pg_temp.mid(15));
select pg_temp.path(14, 2, 'ready', true);
select pg_temp.path(15, 2, 'consent_required', false);

insert into invalidated_jobs select * from public.message_preparation_jobs
  where viewer_id = pg_temp.uid(2) and message_id = pg_temp.mid(14);

-- Confirmed Auth erasure runs the same triggers as delete-account's hard delete.
select public.begin_account_deletion(pg_temp.uid(1), repeat('a',64));
delete from auth.users where id = pg_temp.uid(1);
select pg_temp.check_case('hard deletion confirms receipt and clears v3 consent and grants',
  public.account_deletion_completed(repeat('a',64)) and not exists (
    select from private.chat_ai_consent where user_id = pg_temp.uid(1)) and not exists (
    select from private.chat_ai_message_grants where author_id = pg_temp.uid(1)));
select pg_temp.check_case('erasure removes outstanding jobs and blocks stale dispatch',
  not exists (select from public.message_preparation_jobs j join public.messages m on m.id = j.message_id
    where m.sender_id = pg_temp.uid(1) and j.status in ('queued','processing')) and
  not public.dispatch_practice_chat_ai(j.message_id,j.source_version,
    jsonb_build_array(jsonb_build_object('id',j.id,'lease',j.lease_token,'noticeVersion',3)),null))
  from invalidated_jobs j where j.message_id = pg_temp.mid(14);
select pg_temp.check_case('recipient history and minimized placeholder survive',
  exists (select from public.profiles where id = pg_temp.uid(1) and account_deleted_at is not null and display_name = 'Deleted account')
  and exists (select from public.messages where id = pg_temp.mid(9) and body = 'V3 Normal known English'));
set local role authenticated;
select set_config('request.jwt.claims', jsonb_build_object('role','authenticated','sub',pg_temp.uid(1))::text, true);
do $$ begin
  begin
    perform public.set_practice_ai_consent(true, 3);
    raise exception 'deleted account reauthorized via stale JWT';
  exception when insufficient_privilege then null; end;
  begin
    insert into public.messages(id,chat_id,sender_id,body,created_at)
      values (pg_temp.mid(13),current_setting('fixture.group')::uuid,auth.uid(),'Deleted account write',clock_timestamp());
    raise exception 'deleted account can write via stale JWT';
  exception when insufficient_privilege then null; end;
end $$;
do $$ begin
  begin
    perform public.authorize_stream_message_command(pg_temp.uid(21),pg_temp.uid(10),pg_temp.mid(16),'send','Deleted author Stream write',null,'[]');
    raise exception 'deleted account can authorize a Stream send via stale JWT';
  exception when insufficient_privilege then null; end;
end $$;
select 'PASS: deleted-account JWT cannot opt in or send via either transport';
rollback;
