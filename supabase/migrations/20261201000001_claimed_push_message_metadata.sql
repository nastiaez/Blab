-- Push workers need metadata for the claimed event, not SELECT on chat tables.
create or replace function public.get_claimed_push_message_metadata(p_event_id uuid)
returns table (message_id uuid, message_type text, group_title text)
language sql
stable
security definer
set search_path = ''
as $$
  select m.id, m.message_type,
         case when pg_catalog.to_jsonb(c)->>'chat_kind' = 'group'
              then pg_catalog.to_jsonb(c)->>'title' end
  from public.push_notification_events e
  join public.messages m on m.id = case
    when e.source_key ~* '^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$'
      then e.source_key::uuid end
    and m.chat_id = e.chat_id and m.sender_id = e.actor_id
  join public.chats c on c.id = e.chat_id
  where e.id = p_event_id
    and e.event_type = 'chat_message'
    and e.status = 'processing'
    and m.deleted_at is null;
$$;

revoke all on function public.get_claimed_push_message_metadata(uuid)
  from public, anon, authenticated;
grant execute on function public.get_claimed_push_message_metadata(uuid)
  to service_role;
