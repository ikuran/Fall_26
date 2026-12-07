-- Run once in Supabase SQL Editor. Replace the email with your actual admin account email.
-- First create that account via Authentication > Users. Do not enable public admin signups.
create table if not exists public.xr_catalog (
 id text primary key check (id = 'main'),
 projects jsonb not null default '[]'::jsonb check (jsonb_typeof(projects) = 'array' and jsonb_array_length(projects) <= 500),
 updated_at timestamptz not null default now()
);
insert into public.xr_catalog (id,projects) values ('main', '[]'::jsonb) on conflict (id) do nothing;
alter table public.xr_catalog enable row level security;
revoke all on public.xr_catalog from anon, authenticated;
grant select on public.xr_catalog to anon,authenticated;
grant update (projects,updated_at) on public.xr_catalog to authenticated;
drop policy if exists "catalog read" on public.xr_catalog;
create policy "catalog read" on public.xr_catalog for select to anon,authenticated using (id='main');
drop policy if exists "catalog admin write" on public.xr_catalog;
-- IMPORTANT: replace this placeholder email on BOTH lines below before running.
create policy "catalog admin write" on public.xr_catalog for update to authenticated
using (id='main' and (auth.jwt()->>'email')='ADMIN_EMAIL@example.com')
with check (id='main' and (auth.jwt()->>'email')='ADMIN_EMAIL@example.com');
