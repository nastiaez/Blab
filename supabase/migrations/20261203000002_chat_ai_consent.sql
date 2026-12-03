-- Separate decisions: the current combined provider only supports Practice processing.
create table private.chat_ai_consent (
  user_id uuid primary key references auth.users(id) on delete cascade,
  practice_epoch uuid,
  translation_allowed boolean not null default false
);
alter table private.chat_ai_consent enable row level security;
revoke all on private.chat_ai_consent from public, anon, authenticated, service_role;

create function public.get_chat_ai_consent() returns jsonb
language plpgsql stable security definer set search_path = pg_catalog as $$
declare
  v_user uuid := auth.uid();
  v_practice boolean;
  v_translation boolean;
begin
  if auth.role() is distinct from 'authenticated' or v_user is null
    or not public.is_account_active(v_user) then raise insufficient_privilege;
  end if;
  select practice_epoch is not null, translation_allowed
    into v_practice, v_translation from private.chat_ai_consent where user_id = v_user;
  return jsonb_build_object('practice', coalesce(v_practice, false),
                            'translation', coalesce(v_translation, false));
end $$;

create function public.set_chat_ai_consent(p_scope text, p_allowed boolean) returns jsonb
language plpgsql security definer set search_path = pg_catalog as $$
declare
  v_user uuid := auth.uid();
  v_decision private.chat_ai_consent%rowtype;
begin
  if auth.role() is distinct from 'authenticated' or v_user is null
    or not public.is_account_active(v_user) then raise insufficient_privilege;
  end if;
  if p_scope is null or p_scope not in ('practice', 'translation') or p_allowed is null then
    raise invalid_parameter_value using message = 'invalid_chat_ai_consent';
  end if;
  insert into private.chat_ai_consent as c (user_id, practice_epoch, translation_allowed)
    values (v_user, case when p_scope = 'practice' and p_allowed then gen_random_uuid() end,
                    p_scope = 'translation' and p_allowed)
  on conflict (user_id) do update set
    practice_epoch = case when p_scope <> 'practice' then c.practice_epoch
      when p_allowed then coalesce(c.practice_epoch, gen_random_uuid()) else null end,
    translation_allowed = case when p_scope = 'translation' then p_allowed else c.translation_allowed end
  returning c.* into v_decision;
  return jsonb_build_object('practice', v_decision.practice_epoch is not null,
                            'translation', v_decision.translation_allowed);
end $$;
revoke all on function public.get_chat_ai_consent(), public.set_chat_ai_consent(text, boolean)
  from public, anon, authenticated, service_role;
grant execute on function public.get_chat_ai_consent(), public.set_chat_ai_consent(text, boolean) to authenticated;

-- Insert intent flag (not a grant). A client cannot add eligibility to an already stored
-- message, and old clients and provider-imported rows leave it unset.
alter table public.messages add column ai_practice_requested boolean not null default false;
create table private.chat_ai_message_grants (
  message_id uuid primary key references public.messages(id) on delete cascade,
  author_id uuid not null references auth.users(id) on delete cascade,
  chat_id uuid not null,
  practice_epoch uuid not null,
  source_hash text not null
);
alter table private.chat_ai_message_grants enable row level security;
revoke all on private.chat_ai_message_grants from public, anon, authenticated, service_role;

create function private.capture_chat_ai_message_grant() returns trigger
language plpgsql security definer set search_path = pg_catalog as $$
begin
  if TG_OP = 'UPDATE' then
    if new.body is distinct from old.body or new.chat_id is distinct from old.chat_id
       or new.sender_id is distinct from old.sender_id or new.mentions is distinct from old.mentions
       or new.deleted_at is distinct from old.deleted_at
       or new.message_type is distinct from old.message_type then
      delete from private.chat_ai_message_grants where message_id = old.id;
    end if;
    return new;
  end if;
  if new.ai_practice_requested and auth.role() = 'authenticated' and auth.uid() = new.sender_id
    and new.message_type = 'text' and new.deleted_at is null and new.edited_at is null
    and char_length(btrim(new.body)) between 1 and 2000
    and public.is_account_active(new.sender_id) then
    insert into private.chat_ai_message_grants (message_id, author_id, chat_id, practice_epoch, source_hash)
    select new.id, new.sender_id, new.chat_id, c.practice_epoch,
      encode(extensions.digest(convert_to(btrim(new.body), 'UTF8'), 'sha256'), 'hex')
    from private.chat_ai_consent c
    join public.chat_members cm on cm.chat_id = new.chat_id and cm.user_id = c.user_id
    where c.user_id = new.sender_id and c.practice_epoch is not null
      and cm.mode = 'practice' and cm.chat_left_at is null;
  end if;
  return new;
end $$;
-- AFTER INSERT, never BEFORE: a discarded/duplicate insert must not stamp an older row.
create trigger capture_chat_ai_message_grant after insert or update on public.messages
  for each row execute function private.capture_chat_ai_message_grant();
revoke all on function private.capture_chat_ai_message_grant() from public, anon, authenticated, service_role;

create function private.eligible_practice_ai_job(p_job uuid, p_lease uuid, p_message uuid, p_source text)
returns boolean language sql stable set search_path = pg_catalog as $$
  select exists (
    select from public.message_preparation_jobs j
    join public.messages m on m.id = j.message_id and m.chat_id = j.chat_id
    join private.chat_ai_message_grants g on g.message_id = m.id
      and g.author_id = m.sender_id and g.chat_id = m.chat_id and g.source_hash = p_source
    join private.chat_ai_consent c on c.user_id = m.sender_id and c.practice_epoch = g.practice_epoch
    join public.chat_members cm on cm.chat_id = m.chat_id and cm.user_id = m.sender_id
    where j.id = p_job and j.lease_token = p_lease and j.status = 'processing'
      and j.locked_at > statement_timestamp() - interval '45 seconds'
      and j.message_id = p_message and j.source_version = p_source
      -- No attendee can request generation of another person's messages.
      and j.viewer_id = m.sender_id and cm.mode = 'practice' and cm.chat_left_at is null
      and m.deleted_at is null and m.message_type = 'text' and m.edited_at is null
      and encode(extensions.digest(convert_to(btrim(m.body), 'UTF8'), 'sha256'), 'hex') = p_source
      and public.is_account_active(m.sender_id)
  );
$$;
revoke all on function private.eligible_practice_ai_job(uuid, uuid, uuid, text)
  from public, anon, authenticated, service_role;

-- Restrict new generation while leaving existing role-checked cache reads intact.
create or replace function public.prepare_translation_viewers(p_leases jsonb) returns jsonb
language plpgsql security definer set search_path = pg_catalog as $$
declare
  x jsonb;
  r jsonb;
  results jsonb := '[]'::jsonb;
begin
  if auth.role() is distinct from 'service_role' then raise insufficient_privilege; end if;
  if jsonb_typeof(p_leases) is distinct from 'array' or jsonb_array_length(p_leases) not between 1 and 100 then
    raise invalid_parameter_value using message = 'invalid_batch';
  end if;
  for x in select value from jsonb_array_elements(p_leases) loop
    r := public.leased_translation_action((x->>'id')::uuid, (x->>'lease')::uuid, 'prepare');
    if r->>'status' = 'ready' then
      if private.eligible_practice_ai_job((x->>'id')::uuid, (x->>'lease')::uuid,
                                         (r->>'messageId')::uuid, r->>'sourceHash') then
        -- No adjacent, quoted or other-author source in the provider request.
        r := (r - 'context') || jsonb_build_object('mentions', coalesce((select mentions from public.messages
                           where id = (r->>'messageId')::uuid), '[]'::jsonb));
      else
        r := jsonb_build_object('status', 'consent_required');
      end if;
    end if;
    results := results || jsonb_build_array(jsonb_build_object('id', x->>'id', 'prepared', r));
  end loop;
  return results;
end $$;

-- Old edge deployments have no source minimization. Deny their dispatch RPCs
-- regardless of account consent rather than letting an old worker send context.
revoke all on function public.qa_provider_dispatch(uuid, text, text, uuid, uuid, uuid),
  public.production_deep_dive_dispatch(uuid, uuid, text, text, text, text, bigint, text, text, uuid),
  public.staging_deep_dive_dispatch(uuid, uuid, text, text, text, text, bigint, text, text, uuid)
  from public, anon, authenticated, service_role;

create function public.dispatch_practice_chat_ai(p_message uuid, p_source text, p_leases jsonb, p_nonce uuid)
returns boolean language plpgsql security definer set search_path = pg_catalog as $$
declare
  x jsonb;
  v_job uuid;
  v_lease uuid;
begin
  if auth.role() is distinct from 'service_role' then raise insufficient_privilege; end if;
  if jsonb_typeof(p_leases) is distinct from 'array' or jsonb_array_length(p_leases) not between 1 and 4 then
    return false;
  end if;
  for x in select value from jsonb_array_elements(p_leases) loop
    v_job := (x->>'id')::uuid;
    v_lease := (x->>'lease')::uuid;
    if not private.eligible_practice_ai_job(v_job, v_lease, p_message, p_source) then return false; end if;
  end loop;
  if public.qa_translation_scope(p_message) and jsonb_array_length(p_leases) <> 1 then return false; end if;
  if not public.qa_provider_dispatch(p_message, p_source, 'base', p_nonce, v_job, v_lease) then return false; end if;
  -- The QA quota RPC can wait for a lock. Read the current grant again after that wait.
  for x in select value from jsonb_array_elements(p_leases) loop
    if not private.eligible_practice_ai_job((x->>'id')::uuid, (x->>'lease')::uuid, p_message, p_source) then
      return false;
    end if;
  end loop;
  return true;
end $$;
revoke all on function public.dispatch_practice_chat_ai(uuid, text, jsonb, uuid)
  from public, anon, authenticated, service_role;
grant execute on function public.dispatch_practice_chat_ai(uuid, text, jsonb, uuid) to service_role;
-- Hosted caches retain the existing deployment and viewer authorization, but a
-- miss must not reserve enrichment quota or open a generation lease.
create function public.read_hosted_deep_dive_cache(
  p_viewer uuid, p_message uuid, p_context text, p_source text, p_known text,
  p_target text, p_revision bigint, p_kind text, p_release text, p_production boolean
) returns jsonb language plpgsql stable security definer set search_path = pg_catalog as $$
declare
  v_class text := 'tester';
  v_analysis jsonb;
begin
  if auth.role() is distinct from 'service_role' then raise insufficient_privilege; end if;
  if p_production is true then
    if not blab_production.nonqa(p_viewer, p_message) or not blab_production.eligible(p_viewer)
       or not exists (select from blab_production.rollouts where project = 'lwsscssuktjlmiqryfnq'
                      and revision = p_release and p_viewer = any(viewers) and deactivated_at is null) then
      return jsonb_build_object('status', 'forbidden');
    end if;
  elsif p_production is false then
    if not blab_staging.nonqa(p_viewer, p_message) then
      v_class := 'qa';
      if not exists (select from blab_qa.subjects s join blab_qa.runs r on r.id = s.run_id
          where s.actor = p_viewer and s.base_viewer and s.message_id = p_message
            and s.source_hash = p_source and r.state = 'open'
            and case p_kind when 'vocabulary' then s.vocabulary_key = p_context
                when 'correction' then s.correction_key = p_context else false end) then
        return jsonb_build_object('status', 'forbidden');
      end if;
    elsif not blab_staging.eligible(p_viewer)
       or not exists (select from blab_staging.rollouts where project = 'tpfksdljkfnenjfdbane'
                      and revision = p_release and deactivated_at is null) then
      return jsonb_build_object('status', 'forbidden');
    end if;
  else
    return jsonb_build_object('status', 'forbidden');
  end if;
  if not public.deep_dive_context_allowed(p_viewer, p_message, p_source, p_known, p_target, p_revision, p_kind) then
    return jsonb_build_object('status', 'forbidden');
  end if;
  select payload into v_analysis from public.message_learning_enrichments
    where viewer_id = p_viewer and context_key = p_context and message_id = p_message
      and source_hash = p_source and known_lang = p_known and target_lang = p_target
      and language_revision = p_revision and kind = p_kind
      and status = 'ready' and expires_at > statement_timestamp();
  if not found then return jsonb_build_object('status', 'miss'); end if;
  return jsonb_build_object('status', 'cached', 'analysis', v_analysis, 'admissionClass', v_class);
end $$;
revoke all on function public.read_hosted_deep_dive_cache(uuid, uuid, text, text, text, text, bigint, text, text, boolean)
  from public, anon, authenticated, service_role;
grant execute on function public.read_hosted_deep_dive_cache(uuid, uuid, text, text, text, text, bigint, text, text, boolean)
  to service_role;

-- Push cannot reuse a recipient preference as authority to disclose the author's text.
revoke all on function public.claim_unmuted_push_notification_event(uuid)
  from public, anon, authenticated, service_role;
create or replace function public.claim_push_notification_event(p_event_id uuid)
returns table(event_id uuid,event_type text,recipient_id uuid,actor_name text,
  interface_language text,chat_id uuid,original_body text)
language plpgsql security definer set search_path=public,pg_temp as $$
declare e public.push_notification_events%rowtype;
begin
  select * into e from public.push_notification_events where id=p_event_id for update;
  if not found then return; end if;
  if e.event_type='chat_message' and exists(select 1 from public.chats c
    where c.id=e.chat_id and c.chat_kind='group') and not exists(
      select 1 from public.chat_members cm join public.chats c on c.id=cm.chat_id
      where cm.chat_id=e.chat_id and cm.user_id=e.recipient_id
        and cm.notifications_enabled and cm.chat_left_at is null and c.left_at is null and exists(
          select 1 from public.messages m where m.id::text=e.source_key
            and m.chat_id=cm.chat_id and m.created_at>=cm.joined_at
            and m.message_type<>'group_joined')
  ) then
    update public.push_notification_events set status='completed',completed_at=now(),
      last_error='group_notifications_disabled' where id=p_event_id;
    return;
  end if;
  return query select n.event_id, n.event_type, n.recipient_id, n.actor_name,
    n.interface_language, n.chat_id, null::text
    from public.claim_unmuted_push_notification_event(p_event_id) n;
end; $$;

create or replace function public.validate_communication_ios_push_dispatch(p_event_id uuid,p_token text,p_account_epoch text)
returns jsonb language plpgsql security definer set search_path=public,pg_temp as $$
declare e public.push_notification_events%rowtype; d public.push_device_tokens%rowtype; c jsonb; m jsonb; member jsonb; actor jsonb; v_group boolean; v_count integer;
begin
 select * into e from public.push_notification_events where id=p_event_id and status='processing';
 if not found or e.event_type<>'chat_message' then return null; end if;
 select * into d from public.push_device_tokens where token=p_token and user_id=e.recipient_id and platform='ios' and ios_presentation='blab_communication_v1' and ios_capability_version=1 and account_epoch=p_account_epoch;
 if not found or not public.is_account_active(e.recipient_id) or not public.is_account_active(e.actor_id) then return null; end if;
 select to_jsonb(x) into c from public.chats x where id=e.chat_id;
 select to_jsonb(x) into m from public.messages x where id::text=e.source_key and chat_id=e.chat_id and sender_id=e.actor_id;
 select to_jsonb(x) into member from public.chat_members x where chat_id=e.chat_id and user_id=e.recipient_id;
 select to_jsonb(x) into actor from public.chat_members x where chat_id=e.chat_id and user_id=e.actor_id;
 if c is null or m is null or m->>'deleted_at' is not null or member is null or actor is null or c->>'left_at' is not null or member->>'chat_left_at' is not null or actor->>'chat_left_at' is not null then return null; end if;
 v_group := coalesce(c->>'chat_kind','direct')='group';
 if v_group then
 execute 'select count(*) from public.chat_members where chat_id=$1 and chat_left_at is null and user_id<>$2' into v_count using e.chat_id,e.actor_id;
 if not coalesce((member->>'notifications_enabled')::boolean,false) or (m->>'created_at')::timestamptz < (member->>'joined_at')::timestamptz or m->>'message_type'='group_joined' then return null; end if;
 else
 if exists(select 1 from public.blocks b where (b.blocker_id=e.actor_id and b.blocked_id=e.recipient_id) or (b.blocker_id=e.recipient_id and b.blocked_id=e.actor_id)) then return null; end if;
 end if;
 return jsonb_build_object('previews_enabled',d.previews_enabled,'original_body',null::text,'message_type',m->>'message_type','group_title',case when v_group and d.previews_enabled then c->>'title' end,'recipient_count',case when d.previews_enabled then v_count end);
end; $$;
