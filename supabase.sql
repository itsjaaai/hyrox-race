-- HYROX RACE starter schema
-- Run in Supabase Dashboard > SQL Editor.
-- This starter is a prototype. Before public competitive launch, validate results server-side.

create table if not exists public.race_rooms (
  code text primary key check (code ~ '^[A-Z0-9]{4,8}$'),
  host_id uuid not null references auth.users(id) on delete cascade,
  mode text not null check (mode in ('arcade','realistic')),
  created_at timestamptz not null default now()
);

create table if not exists public.race_results (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  player_name text not null check (char_length(player_name) between 1 and 20),
  mode text not null check (mode in ('arcade','realistic')),
  division text not null default 'open' check (division = 'open'),
  finish_seconds integer not null check (finish_seconds > 0 and finish_seconds < 86400),
  room_code text references public.race_rooms(code) on delete set null,
  created_at timestamptz not null default now()
);

alter table public.race_rooms enable row level security;
alter table public.race_results enable row level security;

create policy "rooms are readable" on public.race_rooms
  for select to anon, authenticated using (true);
create policy "authenticated users create own rooms" on public.race_rooms
  for insert to authenticated with check (auth.uid() = host_id);

create policy "leaderboard is readable" on public.race_results
  for select to anon, authenticated using (true);
create policy "players submit own results" on public.race_results
  for insert to authenticated with check (auth.uid() = user_id);

create index if not exists race_results_leaderboard_idx
  on public.race_results (division, finish_seconds asc);
create index if not exists race_results_created_idx
  on public.race_results (created_at desc);
