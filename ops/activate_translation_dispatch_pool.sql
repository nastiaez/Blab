-- Separate opt-in: run only with a compatible worker and approval. See docs/translation-dispatch-pool.md.
begin;
set local lock_timeout = '5s';
set local statement_timeout = '60s';
lock table public.message_preparation_jobs in access exclusive mode;
do $$
<<activate>>
declare
  old_dispatch oid;
  legacy_mode text;
  legacy_job cron.job%rowtype;
  pool_job_id bigint;
  old_job record;
  timer_owner name;
begin
  if exists (select from private.translation_dispatch_pool where enabled) then
    raise exception 'translation dispatch pool is already enabled';
  end if;
  select pg_get_userbyid(proowner) into strict timer_owner
    from pg_proc where oid = 'private.translation_deadline(uuid,boolean)'::regprocedure;
  if current_user <> timer_owner then raise exception 'run as legacy timer owner (%)', timer_owner; end if;
  if exists (select from cron.job where jobname = 'blab-translation-pool-recovery') then
    raise exception 'unexpected existing pool schedule';
  end if;
  select tgfoid into strict old_dispatch from pg_trigger
    where tgrelid = 'public.message_preparation_jobs'::regclass
      and tgname = 'dispatch_message_preparation_jobs' and tgenabled = 'O' and not tgisinternal;
  select * into legacy_job from cron.job where jobname = 'blab-message-preparation-recovery' and username = current_user;
  if old_dispatch = 'private.dispatch_message_preparation_jobs()'::regprocedure then
    legacy_mode := 'shared';
    if legacy_job.jobid is null or not legacy_job.active or legacy_job.database <> current_database()
       or exists (select from pg_trigger where tgrelid = 'public.message_preparation_jobs'::regclass
                    and tgname in ('update_message_preparation_deadlines','clear_message_preparation_deadlines'))
       or exists (select from cron.job where username = current_user and left(jobname, 8) = 'blab-tr-') then
      raise exception 'unexpected shared scheduler topology';
    end if;
  elsif old_dispatch = 'private.translation_job_changed()'::regprocedure then
    legacy_mode := 'targeted';
    if exists (select from cron.job where jobname = 'blab-message-preparation-recovery')
       or (select count(*) from pg_trigger where tgrelid = 'public.message_preparation_jobs'::regclass
           and tgfoid = old_dispatch and tgenabled = 'O'
           and tgname in ('update_message_preparation_deadlines','clear_message_preparation_deadlines')) <> 2 then
      raise exception 'unexpected targeted scheduler topology';
    end if;
  else
    raise exception 'unexpected translation dispatch trigger';
  end if;
  if exists (select from cron.job where (jobname = 'blab-message-preparation-recovery' or left(jobname, 8) = 'blab-tr-')
             and username <> current_user) then raise exception 'unexpected legacy scheduler owner'; end if;

  -- Do this before switching. Unsupported interval syntax fails the entire transaction.
  pool_job_id := cron.schedule('blab-translation-pool-recovery', '2 seconds',
    'select private.recover_translation_dispatch_pool()');
  if not exists (select from cron.job where jobid = pool_job_id and active and username = current_user
                 and database = current_database() and schedule = '2 seconds') then
    raise exception 'pool schedule did not install';
  end if;
  for old_job in select jobid from cron.job where username = current_user
    and (jobname = 'blab-message-preparation-recovery' or left(jobname, 8) = 'blab-tr-')
  loop
    if not cron.unschedule(old_job.jobid) then raise exception 'legacy schedule did not stop'; end if;
  end loop;
  if legacy_mode = 'shared' then
    drop trigger dispatch_message_preparation_jobs on public.message_preparation_jobs;
    create trigger dispatch_message_preparation_jobs after insert on public.message_preparation_jobs
      referencing new table as changed_jobs for each statement execute function private.translation_job_changed();
  end if;
  update private.translation_dispatch_pool
     set enabled = true, legacy_mode = activate.legacy_mode,
         legacy_schedule = legacy_job.schedule, legacy_command = legacy_job.command
   where singleton;
end $$;
select private.recover_translation_dispatch_pool();
commit;
