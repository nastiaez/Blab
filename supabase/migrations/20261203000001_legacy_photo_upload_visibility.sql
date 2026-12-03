-- Legacy uploads upsert both objects before inserting the attachment. Storage
-- needs SELECT for that upsert; ordinary media reads still require an attachment.
create function public.can_return_pending_message_media_upload(p_name text)
returns boolean language sql stable security definer set search_path = '' as $$
  select case when storage.allow_only_operation('storage.object.upload')
    and p_name ~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/[^/]+/[^/]+$'
    and split_part(p_name, '/', 2) = auth.uid()::text
    then public.is_account_active(auth.uid())
      and exists (
        select 1 from public.chat_members cm join public.chats c on c.id = cm.chat_id
        where cm.chat_id = split_part(p_name, '/', 1)::uuid
          and cm.user_id = auth.uid() and cm.chat_left_at is null and c.left_at is null
      )
      and public.direct_chat_accepts_writes(split_part(p_name, '/', 1)::uuid)
      and not exists (
        select 1 from public.message_attachments a
        where a.storage_bucket = 'message-media'
          and (a.storage_path = p_name or a.preview_storage_path = p_name)
      )
    else false end;
$$;
revoke all on function public.can_return_pending_message_media_upload(text) from public, anon;
grant execute on function public.can_return_pending_message_media_upload(text) to authenticated;

create policy message_media_select_pending_upload on storage.objects
  for select to authenticated using (
    bucket_id = 'message-media'
    and owner = (select auth.uid())
    and public.can_return_pending_message_media_upload(name)
  );
