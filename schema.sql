-- Oefenapp: tabellen en beveiliging. Plak dit in Supabase -> SQL Editor -> Run.
create table if not exists public.progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.reports (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  vak text, pct int, goed int, totaal int, minuten int, xp int,
  detail jsonb
);
alter table public.progress enable row level security;
alter table public.reports enable row level security;
drop policy if exists "eigen voortgang" on public.progress;
create policy "eigen voortgang" on public.progress for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.progress, public.reports to authenticated;
revoke all on public.progress, public.reports from anon;
drop policy if exists "eigen rapporten" on public.reports;
create policy "eigen rapporten" on public.reports for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
