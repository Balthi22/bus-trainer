-- Einmal im Supabase-Projekt ausführen (SQL Editor → New query → einfügen → Run).
-- Legt die Tabelle für den BuS-Trainer an.
create table if not exists public.bus_profiles (
  key      text primary key,
  name     text not null,
  updated  bigint not null default 0,
  deleted  boolean not null default false,
  data     jsonb
);
alter table public.bus_profiles enable row level security;
grant select, insert, update on public.bus_profiles to anon;
drop policy if exists "bus lesen" on public.bus_profiles;
drop policy if exists "bus anlegen" on public.bus_profiles;
drop policy if exists "bus aendern" on public.bus_profiles;
create policy "bus lesen"   on public.bus_profiles for select to anon using (true);
create policy "bus anlegen" on public.bus_profiles for insert to anon with check (true);
create policy "bus aendern" on public.bus_profiles for update to anon using (true) with check (true);
