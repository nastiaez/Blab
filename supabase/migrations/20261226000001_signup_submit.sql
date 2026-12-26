-- Only the signup handler may consume admission or classify an accepted signup.
create table public.signup_submit_budget (
  slot integer primary key, minute timestamptz not null, attempts integer not null
);
alter table public.signup_submit_budget enable row level security;
revoke all on public.signup_submit_budget from public, anon, authenticated;

create function public.admit_signup_submit(p_email text) returns boolean
language plpgsql security definer set search_path = '' as $$
declare
  bucket integer;
  n integer;
  ts timestamptz := date_trunc('minute', statement_timestamp());
begin
  -- Bounded storage; one global bucket and 4096 anonymous address buckets.
  foreach bucket in array array[-1, (pg_catalog.hashtext(lower(trim(p_email))) & 4095)] loop
    insert into public.signup_submit_budget as b values(bucket,ts,1)
    on conflict(slot) do update set minute=greatest(b.minute,excluded.minute),
      attempts=case when b.minute < excluded.minute then 1 else b.attempts+1 end
      where b.minute < excluded.minute or b.attempts < (case when bucket=-1 then 60 else 5 end)
    returning attempts into n;
    if n is null then return false; end if;
  end loop;
  return true;
end $$;

create function public.finish_signup_submit(p_email text, p_signup_id uuid) returns text
language sql stable security definer set search_path = '' as $$
  select case when u.email_confirmed_at is not null then 'existing'
              when u.id=p_signup_id and u.confirmation_sent_at is not null then 'pending'
              else 'unknown' end
  from auth.users u where lower(u.email)=lower(trim(p_email))
    and not u.is_sso_user and u.deleted_at is null
$$;
revoke all on function public.admit_signup_submit(text), public.finish_signup_submit(text,uuid) from public, anon, authenticated;
grant execute on function public.admit_signup_submit(text), public.finish_signup_submit(text,uuid) to service_role;
