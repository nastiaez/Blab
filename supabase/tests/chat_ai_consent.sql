-- Disposable offline PostgreSQL only. No account data, provider calls, or retained fixtures.
begin;
do $$ begin
  if current_setting('blab.allow_chat_ai_consent_fixture', true) is distinct from 'isolated-local-only' then
    raise exception 'isolated_local_backend_required';
  end if;
end $$;
alter table public.message_preparation_jobs disable trigger dispatch_message_preparation_jobs;
alter table public.push_notification_events disable trigger send_push_notification_event;
insert into public.app_distribution_policy(singleton, channel) values (true, 'public')
  on conflict (singleton) do update set channel = 'public';
insert into auth.users(id, email, raw_user_meta_data) values
 ('a1111111-1111-4111-8111-111111111111','practice-a@blab.test','{"name":"Synthetic A"}'),
 ('a2222222-2222-4222-8222-222222222222','practice-b@blab.test','{"name":"Synthetic B"}');
update public.profiles set primary_known_language = 'en'
  where id in ('a1111111-1111-4111-8111-111111111111', 'a2222222-2222-4222-8222-222222222222');
insert into public.chats(id, member_low_id, member_high_id)
 values ('a3333333-3333-4333-8333-333333333333', 'a1111111-1111-4111-8111-111111111111', 'a2222222-2222-4222-8222-222222222222');
insert into public.chat_members(chat_id, user_id, learning_language, mode) values
 ('a3333333-3333-4333-8333-333333333333', 'a1111111-1111-4111-8111-111111111111', 'de', 'practice'),
 ('a3333333-3333-4333-8333-333333333333', 'a2222222-2222-4222-8222-222222222222', 'es', 'practice');

create function pg_temp.decision(p_practice boolean, p_translation boolean) returns void language plpgsql as $$
begin
  if public.get_chat_ai_consent() is distinct from jsonb_build_object('practice', p_practice, 'translation', p_translation) then
    raise exception 'unexpected_decision';
  end if;
end $$;

do $$ begin
  if has_function_privilege('anon', 'public.get_chat_ai_consent()', 'execute')
     or has_function_privilege('anon', 'public.set_chat_ai_consent(text, boolean)', 'execute')
     or has_function_privilege('service_role', 'public.set_chat_ai_consent(text, boolean)', 'execute')
     or has_function_privilege('authenticated','public.dispatch_practice_chat_ai(uuid,text,jsonb,uuid)','execute')
     or has_function_privilege('authenticated','public.read_hosted_deep_dive_cache(uuid,uuid,text,text,text,text,bigint,text,text,boolean)','execute')
     or has_function_privilege('service_role','public.qa_provider_dispatch(uuid,text,text,uuid,uuid,uuid)','execute')
     or has_function_privilege('service_role','public.production_deep_dive_dispatch(uuid,uuid,text,text,text,text,bigint,text,text,uuid)','execute')
     or has_function_privilege('service_role','public.staging_deep_dive_dispatch(uuid,uuid,text,text,text,text,bigint,text,text,uuid)','execute')
     or has_table_privilege('authenticated', 'private.chat_ai_consent', 'select, insert, update')
     or has_table_privilege('authenticated', 'private.chat_ai_message_grants', 'select, insert, update') then
    raise exception 'consent_or_dispatch_privilege_leak';
  end if;
end $$;

set local role authenticated;
set local request.jwt.claims to '{"role":"authenticated","sub":"a1111111-1111-4111-8111-111111111111"}';
select pg_temp.decision(false, false);
select public.set_chat_ai_consent('practice', false);
select pg_temp.decision(false, false);
select public.set_chat_ai_consent('translation', true);
select pg_temp.decision(false, true);
do $$ begin
  begin
    perform public.set_chat_ai_consent('both', true);
    raise exception 'unknown scope accepted';
  exception when invalid_parameter_value then null;
  end;
  begin
    perform public.set_chat_ai_consent('practice', null);
    raise exception 'null decision accepted';
  exception when invalid_parameter_value then null;
  end;
end $$;
insert into public.messages(id,chat_id,sender_id,body,ai_practice_requested) values
 ('a4444444-4444-4444-8444-444444444441','a3333333-3333-4333-8333-333333333333',auth.uid(),'Only translation at send',true);
select public.set_chat_ai_consent('practice', true);
select pg_temp.decision(true, true);
select public.set_chat_ai_consent('translation', false);
select pg_temp.decision(true, false);

insert into public.messages(id,chat_id,sender_id,body,ai_practice_requested) values
 ('a4444444-4444-4444-8444-444444444442','a3333333-3333-4333-8333-333333333333',auth.uid(),'New Practice source',true),
 ('a4444444-4444-4444-8444-444444444443','a3333333-3333-4333-8333-333333333333',auth.uid(),'Legacy sender under current grant',default),
 ('a4444444-4444-4444-8444-444444444445','a3333333-3333-4333-8333-333333333333',auth.uid(),'Original before edit',true);
insert into public.messages(id,chat_id,sender_id,body,ai_practice_requested) values
 ('a4444444-4444-4444-8444-444444444443','a3333333-3333-4333-8333-333333333333',auth.uid(),'Legacy sender under current grant',true)
 on conflict (id) do nothing;
do $$ begin
  begin
    update public.messages set ai_practice_requested = true where id = 'a4444444-4444-4444-8444-444444444443';
    raise exception 'old marker update permitted';
  exception when insufficient_privilege then null;
  end;
end $$;
update public.messages set body = 'An edit' where id = 'a4444444-4444-4444-8444-444444444445';
update public.messages set body = 'Original before edit' where id = 'a4444444-4444-4444-8444-444444444445';
update public.chat_members set mode = 'normal' where user_id = auth.uid();
insert into public.messages(id,chat_id,sender_id,body,ai_practice_requested) values
 ('a4444444-4444-4444-8444-444444444444','a3333333-3333-4333-8333-333333333333',auth.uid(),'Authored in Normal',true);
update public.chat_members set mode = 'practice' where user_id = auth.uid();

set local request.jwt.claims to '{"role":"authenticated","sub":"a2222222-2222-4222-8222-222222222222"}';
select pg_temp.decision(false, false);
select public.set_chat_ai_consent('practice', true);
select pg_temp.decision(true, false);
-- Recipient still sees authored text; sharing controls do not replace RLS chat visibility.
do $$ begin
  if (select body from public.messages where id = 'a4444444-4444-4444-8444-444444444443')
      is distinct from 'Legacy sender under current grant' then raise exception 'original lost'; end if;
end $$;
reset role;
set local request.jwt.claims to '{"role":"service_role"}';
insert into public.messages(id,chat_id,sender_id,body,ai_practice_requested) values
 ('a4444444-4444-4444-8444-444444444446','a3333333-3333-4333-8333-333333333333',
  'a1111111-1111-4111-8111-111111111111','Service import cannot grant',true);
-- Simulate jobs already leased by a send kick, drain or explicit retry. The
-- dispatch function must authorize the current durable source, not a caller flag.
update public.message_preparation_jobs set status = 'processing', lease_token = gen_random_uuid(), locked_at = clock_timestamp()
  where chat_id = 'a3333333-3333-4333-8333-333333333333';
create temp table consent_jobs as
  select j.id, j.lease_token, j.message_id, j.source_version, j.viewer_id
    from public.message_preparation_jobs j where j.chat_id = 'a3333333-3333-4333-8333-333333333333';
grant select on consent_jobs to service_role;
create function pg_temp.fixture_prepare(p_viewer uuid, p_expect text)
returns void language plpgsql as $$
declare j record; value jsonb;
begin
  select * into strict j from pg_temp.consent_jobs
    where message_id = 'a4444444-4444-4444-8444-444444444442' and viewer_id = p_viewer;
  value := public.prepare_translation_viewers(jsonb_build_array(jsonb_build_object('id', j.id, 'lease', j.lease_token)))->0->'prepared';
  if value->>'status' is distinct from p_expect or value ? 'context'
    or (p_expect = 'consent_required' and value ? 'text') then
    raise exception 'unexpected consent preparation status: %', value->>'status';
  end if;
end $$;
create function pg_temp.fixture_dispatch(p_suffix text, p_viewer uuid, p_expect boolean, p_valid_lease boolean default true)
returns void language plpgsql as $$
declare j record; value boolean;
begin
  select * into strict j from pg_temp.consent_jobs
    where message_id = ('a4444444-4444-4444-8444-44444444444' || p_suffix)::uuid and viewer_id = p_viewer;
  value := public.dispatch_practice_chat_ai(j.message_id, j.source_version,
    jsonb_build_array(jsonb_build_object('id', j.id, 'lease', case when p_valid_lease then j.lease_token else gen_random_uuid() end)), null);
  if value is distinct from p_expect then raise exception 'unexpected fixture dispatch: %', p_suffix; end if;
end $$;
set local role service_role;
select pg_temp.fixture_prepare('a1111111-1111-4111-8111-111111111111', 'ready');
select pg_temp.fixture_prepare('a2222222-2222-4222-8222-222222222222', 'consent_required');
select pg_temp.fixture_dispatch('1', 'a1111111-1111-4111-8111-111111111111', false);
select pg_temp.fixture_dispatch('2', 'a1111111-1111-4111-8111-111111111111', true);
select pg_temp.fixture_dispatch('2', 'a1111111-1111-4111-8111-111111111111', false, false);
select pg_temp.fixture_dispatch('2', 'a2222222-2222-4222-8222-222222222222', false);
select pg_temp.fixture_dispatch('3', 'a1111111-1111-4111-8111-111111111111', false);
select pg_temp.fixture_dispatch('4', 'a1111111-1111-4111-8111-111111111111', false);
select pg_temp.fixture_dispatch('5', 'a1111111-1111-4111-8111-111111111111', false);
select pg_temp.fixture_dispatch('6', 'a1111111-1111-4111-8111-111111111111', false);
reset role;
set local role authenticated;
set local request.jwt.claims to '{"role":"authenticated","sub":"a1111111-1111-4111-8111-111111111111"}';
select public.set_chat_ai_consent('practice', false);
select pg_temp.decision(false, false);
reset role;
set local role service_role;
set local request.jwt.claims to '{"role":"service_role"}';
select pg_temp.fixture_dispatch('2', 'a1111111-1111-4111-8111-111111111111', false);
reset role;
set local role authenticated;
set local request.jwt.claims to '{"role":"authenticated","sub":"a1111111-1111-4111-8111-111111111111"}';
select public.set_chat_ai_consent('practice', true);
select pg_temp.decision(true, false);
reset role;
set local role service_role;
set local request.jwt.claims to '{"role":"service_role"}';
select pg_temp.fixture_dispatch('2', 'a1111111-1111-4111-8111-111111111111', false);
rollback;
