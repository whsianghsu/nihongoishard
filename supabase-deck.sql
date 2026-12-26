-- 私人牌組資料表：在 Supabase → SQL Editor 執行一次
create table if not exists public.user_decks (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.user_decks enable row level security;
drop policy if exists "Users manage own deck" on public.user_decks;
create policy "Users manage own deck" on public.user_decks
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.user_decks to authenticated;
