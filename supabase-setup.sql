create table if not exists public.mybento_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.mybento_data enable row level security;
drop policy if exists "Users manage own MyBento data" on public.mybento_data;
create policy "Users manage own MyBento data"
on public.mybento_data for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
grant select, insert, update on public.mybento_data to authenticated;
