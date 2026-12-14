-- Таблица прогресса: одна строка на человека. Каждый видит и меняет только свою строку.
create table if not exists public.progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.progress enable row level security;

create policy "Свой прогресс: чтение" on public.progress
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "Свой прогресс: создание" on public.progress
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Свой прогресс: изменение" on public.progress
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
