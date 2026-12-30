-- Notice v2 compatibility for the mandatory sign-up checkbox.
-- Do not apply to a hosted backend as part of source integration. Coordinate
-- production deployment with privacy approval, notice publication, and the
-- verified app rollout; the backend must accept v2 before a v2 build is distributed.

-- Version 2 is the required sign-up AI permission. Version 1 is the older
-- in-app Practice AI notice that promised an off switch in Settings, which no
-- longer exists once the permission is required, so it is not reused.
--
-- Acceptance of version 2 is a new decision and starts a new practice epoch.
-- Accounts that accepted version 1 keep their existing epoch and are not asked
-- again; only accounts with no accepted notice are prompted.

create or replace function public.get_chat_ai_consent() returns jsonb
language plpgsql stable security definer set search_path = pg_catalog as $$
declare
  v_user uuid := auth.uid();
  v_practice boolean;
  v_translation boolean;
begin
  if auth.role() is distinct from 'authenticated' or v_user is null
    or not public.is_account_active(v_user) then raise insufficient_privilege;
  end if;
  select practice_epoch is not null and practice_notice_version in (1, 2),
         translation_allowed
    into v_practice, v_translation from private.chat_ai_consent where user_id = v_user;
  return jsonb_build_object('practice', coalesce(v_practice, false),
                            'translation', coalesce(v_translation, false));
end $$;

-- Keeps revoking and translation choices. Practice opt-in moves to the two
-- versioned functions below.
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
                                        and v_decision.practice_notice_version in (1, 2),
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
  if p_allowed is null or p_notice_version is null or p_notice_version not in (1, 2) then
    raise invalid_parameter_value using message = 'invalid_practice_ai_notice';
  end if;
  insert into private.chat_ai_consent as c
    (user_id, practice_epoch, practice_notice_version, practice_notice_accepted_at)
    values (v_user, case when p_allowed then gen_random_uuid() end,
                    case when p_allowed then p_notice_version end,
                    case when p_allowed then clock_timestamp() end)
  on conflict (user_id) do update set
    -- Keep idempotent accept on the same notice, but never reuse a legacy or revoked epoch.
    practice_epoch = case when not p_allowed then null
      when c.practice_notice_version = p_notice_version and c.practice_epoch is not null then c.practice_epoch
      else excluded.practice_epoch end,
    practice_notice_version = excluded.practice_notice_version,
    practice_notice_accepted_at = case when p_allowed and c.practice_notice_version = p_notice_version
      and c.practice_epoch is not null then c.practice_notice_accepted_at else excluded.practice_notice_accepted_at end
  returning c.* into v_decision;
  return jsonb_build_object('practice', v_decision.practice_epoch is not null
                                        and v_decision.practice_notice_version in (1, 2),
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
    insert into private.chat_ai_message_grants
      (message_id, author_id, chat_id, practice_epoch, practice_notice_version, source_hash)
    select new.id, new.sender_id, new.chat_id, c.practice_epoch, c.practice_notice_version,
      encode(extensions.digest(convert_to(btrim(new.body), 'UTF8'), 'sha256'), 'hex')
    from private.chat_ai_consent c
    join public.chat_members cm on cm.chat_id = new.chat_id and cm.user_id = c.user_id
    where c.user_id = new.sender_id and c.practice_epoch is not null
      and c.practice_notice_version in (1, 2)
      and cm.mode = 'practice' and cm.chat_left_at is null;
  end if;
  return new;
end $$;
revoke all on function private.capture_chat_ai_message_grant() from public, anon, authenticated, service_role;

create or replace function private.eligible_practice_ai_job(p_job uuid, p_lease uuid, p_message uuid, p_source text)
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
      and c.practice_notice_version = g.practice_notice_version
      and c.practice_notice_version in (1, 2)
  );
$$;
revoke all on function private.eligible_practice_ai_job(uuid, uuid, uuid, text)
  from public, anon, authenticated, service_role;
