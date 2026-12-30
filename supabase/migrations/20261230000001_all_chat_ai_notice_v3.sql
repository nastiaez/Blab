-- FR-13 / decision 28671. Deploy the v3-aware worker and this migration before the v3 client.
-- Never reinterpret an older notice or stamp history.

create or replace function public.get_chat_ai_consent() returns jsonb
language plpgsql stable security definer set search_path = pg_catalog as $$
declare
  v_user uuid := auth.uid();
  v_practice boolean;
  v_translation boolean;
  v_notice_version integer;
begin
  if auth.role() is distinct from 'authenticated' or v_user is null
    or not public.is_account_active(v_user) then raise insufficient_privilege;
  end if;
  select practice_epoch is not null and practice_notice_version in (1, 2, 3),
         translation_allowed, case when practice_epoch is not null then practice_notice_version end
    into v_practice, v_translation, v_notice_version from private.chat_ai_consent where user_id = v_user;
  return jsonb_build_object('practice', coalesce(v_practice, false),
                            'translation', coalesce(v_translation, false),
                            'notice_version', v_notice_version);
end $$;

-- Keeps revoking and translation choices. Practice opt-in moves to the two
-- versioned functions below.
revoke all on function public.get_chat_ai_consent(), public.set_chat_ai_consent(text, boolean)
  from public, anon, authenticated, service_role;
grant execute on function public.get_chat_ai_consent(), public.set_chat_ai_consent(text, boolean)
  to authenticated;

create or replace function public.set_chat_ai_consent(p_scope text, p_allowed boolean) returns jsonb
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
  if p_scope = 'practice' and p_allowed then
    raise invalid_parameter_value using message = 'practice_ai_notice_required';
  end if;
  insert into private.chat_ai_consent as c (user_id, translation_allowed)
    values (v_user, p_scope = 'translation' and p_allowed)
  on conflict (user_id) do update set
    practice_epoch = case when p_scope = 'translation' then c.practice_epoch end,
    practice_notice_version = case when p_scope = 'translation' then c.practice_notice_version end,
    practice_notice_accepted_at = case when p_scope = 'translation' then c.practice_notice_accepted_at end,
    translation_allowed = case when p_scope = 'translation' then p_allowed else c.translation_allowed end
  returning c.* into v_decision;
  return jsonb_build_object('practice', v_decision.practice_epoch is not null
                                        and v_decision.practice_notice_version in (1, 2, 3),
                            'translation', v_decision.translation_allowed);
end $$;

create or replace function public.set_practice_ai_consent(p_allowed boolean, p_notice_version integer) returns jsonb
language plpgsql security definer set search_path = pg_catalog as $$
declare
  v_user uuid := auth.uid();
  v_decision private.chat_ai_consent%rowtype;
begin
  if auth.role() is distinct from 'authenticated' or v_user is null
    or not public.is_account_active(v_user) then raise insufficient_privilege;
  end if;
  if p_allowed is null or p_notice_version is null or p_notice_version not in (1, 2, 3) then
    raise invalid_parameter_value using message = 'invalid_practice_ai_notice';
  end if;
  -- Notice v3 is the all-chat agreement: it authorizes Practice AND recipient
  -- translation in one write, because the client gate requires both and must
  -- not issue a second RPC that could fail after the agreement was recorded.
  -- Versions 1 and 2 keep their exact Practice-only behaviour.
  insert into private.chat_ai_consent as c
    (user_id, practice_epoch, practice_notice_version, practice_notice_accepted_at, translation_allowed)
    values (v_user, case when p_allowed then gen_random_uuid() end,
                    case when p_allowed then p_notice_version end,
                    case when p_allowed then clock_timestamp() end,
                    p_allowed and p_notice_version = 3)
  on conflict (user_id) do update set
    -- Keep idempotent accept on the same notice, but never reuse a legacy or revoked epoch.
    practice_epoch = case when not p_allowed then null
      when c.practice_notice_version = p_notice_version and c.practice_epoch is not null then c.practice_epoch
      else excluded.practice_epoch end,
    practice_notice_version = excluded.practice_notice_version,
    practice_notice_accepted_at = case when p_allowed and c.practice_notice_version = p_notice_version
      and c.practice_epoch is not null then c.practice_notice_accepted_at else excluded.practice_notice_accepted_at end,
    translation_allowed = case when p_notice_version = 3 then p_allowed else c.translation_allowed end
  returning c.* into v_decision;
  return jsonb_build_object('practice', v_decision.practice_epoch is not null
                                        and v_decision.practice_notice_version in (1, 2, 3),
                            'translation', v_decision.translation_allowed);
end $$;
revoke all on function public.set_practice_ai_consent(boolean, integer) from public, anon, authenticated, service_role;
grant execute on function public.set_practice_ai_consent(boolean, integer) to authenticated;

-- Message-level grants must follow whichever notice version the author accepted.
create or replace function private.capture_chat_ai_message_grant() returns trigger
language plpgsql security definer set search_path = pg_catalog as $$
begin
  if TG_OP = 'UPDATE' then
    if new.body is distinct from old.body or new.chat_id is distinct from old.chat_id
       or new.sender_id is distinct from old.sender_id or new.mentions is distinct from old.mentions
       or new.deleted_at is distinct from old.deleted_at or new.edited_at is distinct from old.edited_at
       or new.message_type is distinct from old.message_type then
      delete from private.chat_ai_message_grants where message_id = old.id;
    end if;
    return new;
  end if;
  if new.message_type = 'text' and new.deleted_at is null and new.edited_at is null
    and char_length(btrim(new.body)) between 1 and 2000
    and public.is_account_active(new.sender_id) then
    insert into private.chat_ai_message_grants
      (message_id, author_id, chat_id, practice_epoch, practice_notice_version, source_hash)
    select new.id, new.sender_id, new.chat_id, c.practice_epoch, c.practice_notice_version,
      encode(extensions.digest(convert_to(btrim(new.body), 'UTF8'), 'sha256'), 'hex')
    from private.chat_ai_consent c
    join public.chat_members cm on cm.chat_id = new.chat_id and cm.user_id = c.user_id
    where c.user_id = new.sender_id and c.practice_epoch is not null
      and cm.chat_left_at is null
      and (
        (c.practice_notice_version in (1, 2) and new.ai_practice_requested
          and auth.role() = 'authenticated' and auth.uid() = new.sender_id and cm.mode = 'practice')
        or (c.practice_notice_version = 3 and new.created_at >= c.practice_notice_accepted_at
          and (
            (auth.role() = 'authenticated' and auth.uid() = new.sender_id)
            or (auth.role() = 'service_role' and exists (
              -- Stream projects a canonical message as service_role. Only a fresh,
              -- author-authorized, exact send command may mint a grant on that path.
              select from public.stream_message_commands sc
              join public.chat_message_transports st on st.chat_id = sc.chat_id
                and st.provider = 'stream' and st.migration_state = 'active'
              where sc.chat_id = new.chat_id and sc.actor_id = new.sender_id
                and sc.message_id = new.id and sc.action = 'send'
                and sc.status in ('processing', 'done')
                and sc.created_at >= c.practice_notice_accepted_at and sc.created_at <= new.created_at
                and sc.payload_hash = encode(extensions.digest(convert_to(jsonb_build_object(
                  'chat', new.chat_id, 'message', new.id, 'action', 'send', 'body', new.body,
                  'reply', new.reply_to)::text || case when new.mentions = '[]'::jsonb then ''
                  else new.mentions::text end, 'UTF8'), 'sha256'), 'hex')
            ))
          )
        )
      );
  end if;
  return new;
end $$;
revoke all on function private.capture_chat_ai_message_grant() from public, anon, authenticated, service_role;

create or replace function private.eligible_practice_ai_job(p_job uuid, p_lease uuid, p_message uuid, p_source text)
returns boolean language sql security definer set search_path = pg_catalog as $$
  select exists (
    select from public.message_preparation_jobs j
    join public.messages m on m.id = j.message_id and m.chat_id = j.chat_id
    join private.chat_ai_message_grants g on g.message_id = m.id
      and g.author_id = m.sender_id and g.chat_id = m.chat_id and g.source_hash = p_source
    join private.chat_ai_consent c on c.user_id = m.sender_id and c.practice_epoch = g.practice_epoch
    join public.chat_members cm on cm.chat_id = m.chat_id and cm.user_id = m.sender_id
    join public.chat_members viewer on viewer.chat_id = m.chat_id and viewer.user_id = j.viewer_id
    where j.id = p_job and j.lease_token = p_lease and j.status = 'processing'
      and j.locked_at > clock_timestamp() - interval '45 seconds'
      and j.message_id = p_message and j.source_version = p_source
      and cm.chat_left_at is null and viewer.chat_left_at is null
      and (
        (g.practice_notice_version in (1, 2) and j.viewer_id = m.sender_id and cm.mode = 'practice')
        or (g.practice_notice_version = 3 and m.created_at >= c.practice_notice_accepted_at
          and public.is_account_active(j.viewer_id)
          and public.group_ai_eligible(m.id, j.viewer_id)
          and (j.viewer_id = m.sender_id or not exists (
            select from public.blocks b where
              (b.blocker_id = j.viewer_id and b.blocked_id = m.sender_id)
              or (b.blocker_id = m.sender_id and b.blocked_id = j.viewer_id)
          )))
      )
      and m.deleted_at is null and m.message_type = 'text' and m.edited_at is null
      and encode(extensions.digest(convert_to(btrim(m.body), 'UTF8'), 'sha256'), 'hex') = p_source
      and public.is_account_active(m.sender_id)
      and c.practice_notice_version = g.practice_notice_version
  );
$$;
revoke all on function private.eligible_practice_ai_job(uuid, uuid, uuid, text)
  from public, anon, authenticated, service_role;

create or replace function public.prepare_translation_viewers(p_leases jsonb) returns jsonb
language plpgsql security definer set search_path = pg_catalog as $$
declare
  x jsonb;
  r jsonb;
  v_notice_version integer;
  results jsonb := '[]'::jsonb;
begin
  if auth.role() is distinct from 'service_role' then raise insufficient_privilege; end if;
  if jsonb_typeof(p_leases) is distinct from 'array' or jsonb_array_length(p_leases) not between 1 and 100 then
    raise invalid_parameter_value using message = 'invalid_batch';
  end if;
  for x in select value from jsonb_array_elements(p_leases) loop
    r := public.leased_translation_action((x->>'id')::uuid, (x->>'lease')::uuid, 'prepare');
    if r->>'status' = 'ready' then
      select g.practice_notice_version into v_notice_version
        from private.chat_ai_message_grants g where g.message_id = (r->>'messageId')::uuid;
      if private.eligible_practice_ai_job((x->>'id')::uuid, (x->>'lease')::uuid,
                                         (r->>'messageId')::uuid, r->>'sourceHash')
          and (v_notice_version <> 3 or x->'noticeVersion' = '3'::jsonb) then
        -- No adjacent, quoted or other-author source in the provider request.
        r := (r - 'context') || jsonb_build_object('mentions', coalesce((select mentions from public.messages
                           where id = (r->>'messageId')::uuid), '[]'::jsonb), 'noticeVersion', v_notice_version);
      else
        r := jsonb_build_object('status', 'consent_required');
      end if;
    end if;
    results := results || jsonb_build_array(jsonb_build_object('id', x->>'id', 'prepared', r));
  end loop;
  return results;
end $$;

revoke all on function public.prepare_translation_viewers(jsonb) from public, anon, authenticated, service_role;
grant execute on function public.prepare_translation_viewers(jsonb) to service_role;

create or replace function public.dispatch_practice_chat_ai(p_message uuid, p_source text, p_leases jsonb, p_nonce uuid)
returns boolean language plpgsql security definer set search_path = pg_catalog as $$
declare
  x jsonb;
  v_job uuid;
  v_lease uuid;
  v_notice_version integer;
begin
  if auth.role() is distinct from 'service_role' then raise insufficient_privilege; end if;
  if jsonb_typeof(p_leases) is distinct from 'array' or jsonb_array_length(p_leases) not between 1 and 4 then
    return false;
  end if;
  select g.practice_notice_version into v_notice_version
    from private.chat_ai_message_grants g where g.message_id = p_message;
  for x in select value from jsonb_array_elements(p_leases) loop
    -- An older worker may still be configured for a legacy provider. This
    -- capability marker is not authority; the grant is always server-owned.
    if v_notice_version = 3 and x->'noticeVersion' is distinct from '3'::jsonb then return false; end if;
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
-- A Normal viewer can have no Practice language yet. Prepare the viewer's
-- Primary Known Language without changing their saved Practice preference.
create or replace function public.resolve_message_learning_era(p_message_id uuid,p_viewer_id uuid)
returns table(learning_language text,language_revision bigint,started_at timestamptz)
language sql stable security definer set search_path=pg_catalog as $$
 select era.* from public.resolve_message_learning_era_before_group_epoch(p_message_id,p_viewer_id) era
 where public.group_ai_eligible(p_message_id,p_viewer_id)
 union all
 select coalesce(p.primary_known_language, p.interface_language, 'en'),
   cm.learning_language_revision, null::timestamptz
 from public.messages m
 join private.chat_ai_message_grants g on g.message_id = m.id and g.practice_notice_version = 3
 join public.chat_members cm on cm.chat_id = m.chat_id and cm.user_id = p_viewer_id
 join public.profiles p on p.id = cm.user_id
 where m.id = p_message_id and cm.practice_language_selected_at is null
   and cm.chat_left_at is null and public.group_ai_eligible(m.id, p_viewer_id)
   and (p_viewer_id = auth.uid() or auth.role() = 'service_role');
$$;
revoke all on function public.resolve_message_learning_era(uuid,uuid) from public, anon, authenticated, service_role;
grant execute on function public.resolve_message_learning_era(uuid,uuid) to authenticated,service_role;

create or replace function public.enqueue_message_preparation_jobs(
  p_message_id uuid
) returns void
language plpgsql
security definer
set search_path = pg_catalog
as $$
declare
  v_message public.messages%rowtype;
  v_source_version text;
  v_all_chat boolean;
begin
  select * into v_message
  from public.messages
  where id = p_message_id and deleted_at is null;
  if not found then return; end if;
  if coalesce(v_message.message_type, 'text') = 'image'
      and btrim(coalesce(v_message.body, '')) = '' then
    return;
  end if;

  select exists (select from private.chat_ai_message_grants g
    where g.message_id = p_message_id and g.practice_notice_version = 3) into v_all_chat;

  v_source_version := encode(
    extensions.digest(convert_to(btrim(v_message.body), 'UTF8'), 'sha256'),
    'hex'
  );

  insert into public.message_preparation_jobs (
    message_id, chat_id, viewer_id, learning_language,
    primary_known_language, language_revision, source_version
  )
  select
    v_message.id,
    cm.chat_id,
    cm.user_id,
    case when v_all_chat and cm.practice_language_selected_at is null
      then coalesce(p.primary_known_language, p.interface_language, 'en')
      else cm.learning_language end,
    coalesce(p.primary_known_language, p.interface_language, 'en'),
    cm.learning_language_revision,
    v_source_version
  from public.chat_members cm
  join public.profiles p on p.id = cm.user_id
  where cm.chat_id = v_message.chat_id
    and (cm.practice_language_selected_at is not null or v_all_chat)
    and (not v_all_chat or (cm.chat_left_at is null and public.is_account_active(cm.user_id)))
  on conflict (
    message_id, viewer_id, learning_language, primary_known_language,
    language_revision, source_version
  ) do nothing;
end;
$$;

revoke all on function public.enqueue_message_preparation_jobs(uuid)
  from public, anon, authenticated, service_role;

-- Hard Auth erasure already cascades to both grant and consent tables. Remove
-- outstanding work on the retained shared messages in the same transaction.
create or replace function public.complete_account_deletion_receipts()
returns trigger language plpgsql security definer set search_path = pg_catalog as $$
begin
  update public.account_deletion_receipts set completed = true, user_id = null where user_id = old.id;
  delete from public.message_preparation_jobs j using public.messages m
    where j.message_id = m.id and m.sender_id = old.id and j.status in ('queued', 'processing');
  return old;
end $$;
revoke all on function public.complete_account_deletion_receipts() from public, anon, authenticated, service_role;
