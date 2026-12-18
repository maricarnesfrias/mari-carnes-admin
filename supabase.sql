-- Ejecutar una vez en SQL Editor. Una cuenta = una base administrativa privada.
create table if not exists public.mari_data (
  owner uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null check (jsonb_typeof(data) = 'object'),
  revision integer not null default 1 check (revision > 0)
);
alter table public.mari_data enable row level security;
revoke all on public.mari_data from anon, authenticated;
grant select, insert, update on public.mari_data to authenticated;
create policy "mari_read_own" on public.mari_data for select to authenticated using ((select auth.uid()) = owner);
create policy "mari_insert_own" on public.mari_data for insert to authenticated with check ((select auth.uid()) = owner);
create policy "mari_update_own" on public.mari_data for update to authenticated using ((select auth.uid()) = owner) with check ((select auth.uid()) = owner);
