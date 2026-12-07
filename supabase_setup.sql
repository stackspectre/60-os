-- Run this once in your Supabase project's SQL Editor.
-- The table stores one private JSON payload per authenticated user.
create table if not exists public.tracker_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.tracker_data enable row level security;

drop policy if exists "Users can read their own tracker" on public.tracker_data;
create policy "Users can read their own tracker"
on public.tracker_data for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert their own tracker" on public.tracker_data;
create policy "Users can insert their own tracker"
on public.tracker_data for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own tracker" on public.tracker_data;
create policy "Users can update their own tracker"
on public.tracker_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- No public/anonymous access policy is created.
