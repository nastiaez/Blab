-- Restore the scheduler active before cutover. Do not clear saved jobs or leases.
begin;
set local lock_timeout = '5s';
set local statement_timeout = '60s';
lock table public.message_preparation_jobs in access exclusive mode;
do $$
declare
  previous private.translation_dispatch_pool%rowtype;
  timer_owner name;
  pool_job_id bigint;
  restored_job_id bigint;
begin
  select * into strict previous from private.translation_dispatch_pool where singleton and enabled;
  select pg_get_userbyid(proowner) into strict timer_owner
    from pg_proc where oid = 'private.translation_deadline(uuid,boolean)'::regprocedure;
  if current_user <> timer_owner then raise exception 'run as legacy timer owner (%)', timer_owner; end if;
  select jobid into pool_job_id from cron.job where username = current_user and jobname = 'blab-translation-pool-recovery';
  if pool_job_id is not null and not cron.unschedule(pool_job_id) then raise exception 'pool schedule did not stop'; end if;
  if exists (select from cron.job where jobname = 'blab-translation-pool-recovery') then
    raise exception 'unexpected pool schedule owner';
  end if;
  if previous.legacy_mode = 'shared' then
    drop trigger dispatch_message_preparation_jobs on public.message_preparation_jobs;
    create trigger dispatch_message_preparation_jobs after insert on public.message_preparation_jobs
      for each statement execute function private.dispatch_message_preparation_jobs();
    restored_job_id := cron.schedule('blab-message-preparation-recovery', previous.legacy_schedule, previous.legacy_command);
    if not exists (select from cron.job where jobid = restored_job_id and active and username = current_user
                   and database = current_database()) then raise exception 'legacy schedule did not restore'; end if;
  end if;
  update private.translation_dispatch_pool
     set enabled = false, legacy_mode = null, legacy_schedule = null, legacy_command = null
   where singleton;
  if previous.legacy_mode = 'targeted' then
    -- Restore deadlines even for delayed and already in-flight messages. Avoid an HTTP storm.
    perform private.translation_deadline(message_id, false)
    from (select distinct message_id from public.message_preparation_jobs
          where status in ('queued','processing') order by message_id) pending;
  end if;
end $$;
commit;
