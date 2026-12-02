-- Standalone fixture bootstrap for in-memory PostgreSQL/PGlite only.
-- These extension substitutes never open a socket or deliver an HTTP request.
create role anon;
create role authenticated;
create role service_role;
create schema auth;
create schema private;
create schema extensions;
create schema cron;
create schema vault;
create schema net;
create schema fixture;
create function auth.role() returns text language sql stable as $$ select current_setting('request.jwt.claim.role',true) $$;
create table public.chats(id uuid primary key);
create table public.profiles(id uuid primary key);
create table public.messages(id uuid primary key, chat_id uuid not null references public.chats, created_at timestamptz not null,
  body text not null default 'synthetic', deleted_at timestamptz, mentions jsonb);
-- Only the early stale-source branch of the canonical prepare function is used.
create table public.message_translations(id uuid primary key);
create function extensions.digest(input bytea, algorithm text) returns bytea language sql immutable as $$
  select case algorithm when 'sha256' then sha256(input) end $$;
create table vault.decrypted_secrets(name text primary key, decrypted_secret text);
insert into vault.decrypted_secrets values
 ('blab_translation_worker_url','https://fixture.invalid/functions/v1/prepare-message-jobs'),
 ('blab_worker_service_role_key',repeat('x',32));
create table cron.job(jobid bigint generated always as identity primary key, jobname text, username name default current_user,
  database name default current_database(), schedule text not null, command text not null, active boolean not null default true,
  unique (jobname,username));
create function cron.schedule(job_name text, schedule text, command text) returns bigint language plpgsql as $$
declare new_job bigint;
begin
  if schedule like '% seconds' and current_setting('fixture.no_interval_cron',true) = 'on' then
    raise exception 'fixture interval scheduling unsupported';
  end if;
  insert into cron.job(jobname,schedule,command) values (job_name,schedule,command)
  on conflict (jobname,username) do update set schedule=excluded.schedule,command=excluded.command
  returning jobid into new_job;
  return new_job;
end $$;
create function cron.unschedule(id bigint) returns boolean language plpgsql as $$
begin delete from cron.job where jobid=id and username=current_user; return found; end $$;
create table fixture.http(body jsonb);
create function net.http_post(url text, body jsonb, headers jsonb, timeout_milliseconds int) returns bigint language plpgsql as $$
begin
  if current_setting('fixture.drop_http',true) = 'on' then raise exception 'fixture HTTP unavailable'; end if;
  insert into fixture.http values (body);
  return 1;
end $$;
create function fixture.id(prefix integer, n integer) returns uuid language sql immutable as $$
  select (lpad(to_hex(prefix),8,'0')||'-0000-0000-0000-'||lpad(to_hex(n),12,'0'))::uuid $$;
