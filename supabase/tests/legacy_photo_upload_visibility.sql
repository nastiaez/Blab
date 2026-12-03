-- Run on the disposable seeded backend only.
begin;
update public.app_distribution_policy set channel = 'public';
select set_config('request.jwt.claims', '{"role":"authenticated","sub":"00000000-0000-4000-8000-00000000000a"}', true);
set local role authenticated;
select set_config('test.group', (select chat_id::text from public.create_group('Legacy photo upload QA')), true);
select set_config('test.invite', (select token from public.create_group_invite(current_setting('test.group')::uuid)), true);
select set_config('test.original', current_setting('test.group') || '/' || auth.uid() || '/photo.png', true);
select set_config('test.preview', current_setting('test.group') || '/' || auth.uid() || '/photo.preview.png', true);
select set_config('storage.operation', 'storage.object.upload', true);
do $$declare changed integer;
begin
  -- Mirror Storage's upsert + RETURNING before any attachment exists.
  for attempt in 1..2 loop
    with uploaded as (
      insert into storage.objects (bucket_id, name, owner, owner_id)
      values ('message-media', current_setting('test.original'), auth.uid(), auth.uid()::text),
             ('message-media', current_setting('test.preview'), auth.uid(), auth.uid()::text)
      on conflict (bucket_id, name) do update set updated_at = clock_timestamp()
      returning id
    ) select count(*) into changed from uploaded;
    if changed <> 2 then raise exception 'legacy original/preview upload or retry failed'; end if;
  end loop;
end $$;

do $$declare op text;
begin
  foreach op in array array['', 'storage.object.list', 'storage.object.list_v2',
    'storage.object.get_authenticated', 'storage.object.sign', 'storage.object.sign_many'] loop
    perform set_config('storage.operation', op, true);
    if exists (select 1 from storage.objects where bucket_id = 'message-media'
               and name in (current_setting('test.original'), current_setting('test.preview'))) then
      raise exception 'unattached media visible outside upload: %', op;
    end if;
  end loop;
end $$;

select set_config('request.jwt.claims', '{"role":"authenticated","sub":"00000000-0000-4000-8000-00000000000b"}', true);
select set_config('storage.operation', '', true);
select public.join_group(current_setting('test.invite'));
select set_config('storage.operation', 'storage.object.upload', true);
do $$begin
  if exists (select 1 from storage.objects where bucket_id = 'message-media'
             and name in (current_setting('test.original'), current_setting('test.preview'))) then
    raise exception 'another member can see pending upload metadata';
  end if;
end $$;

select set_config('request.jwt.claims', '{"role":"authenticated","sub":"00000000-0000-4000-8000-00000000000a"}', true);
select set_config('storage.operation', '', true);
-- Use separate statements as the app does: the attachment's INSERT policy
-- must see the already-inserted message.
select set_config('test.message', gen_random_uuid()::text, true);
insert into public.messages(id, chat_id, sender_id, body, message_type)
values (current_setting('test.message')::uuid, current_setting('test.group')::uuid, auth.uid(), '', 'image');
insert into public.message_attachments(message_id, chat_id, storage_bucket, storage_path, mime_type, byte_size,
                                       preview_storage_path, preview_mime_type, preview_byte_size)
values (current_setting('test.message')::uuid, current_setting('test.group')::uuid,
        'message-media', current_setting('test.original'), 'image/png', 100,
        current_setting('test.preview'), 'image/png', 50);
select set_config('request.jwt.claims', '{"role":"authenticated","sub":"00000000-0000-4000-8000-00000000000b"}', true);
select set_config('storage.operation', 'storage.object.get_authenticated', true);
do $$begin
  if (select count(*) from storage.objects where bucket_id = 'message-media'
      and name in (current_setting('test.original'), current_setting('test.preview'))) <> 2 then
    raise exception 'recipient cannot read the linked original and preview';
  end if;
end $$;
rollback;
