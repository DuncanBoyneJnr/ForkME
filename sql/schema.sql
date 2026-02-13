-- =============================================
-- Database Schema for Portfolio Site
-- Run this in the Supabase SQL Editor
-- =============================================

-- 1. POSTS TABLE
create table if not exists public.posts (
  id bigint generated always as identity primary key,
  title text not null,
  slug text not null unique,
  content text not null,
  excerpt text,
  published_at timestamptz,
  featured_image text,
  tags text[] default '{}',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table public.posts enable row level security;
create policy "Allow public read access on posts" on public.posts for select using (true);

-- 2. EVENTS TABLE
create table if not exists public.events (
  id bigint generated always as identity primary key,
  title text not null,
  description text,
  event_date timestamptz not null,
  location text,
  event_url text,
  event_type text,
  talk_slug text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table public.events enable row level security;
create policy "Allow public read access on events" on public.events for select using (true);

-- 3. TALKS TABLE
create table if not exists public.talks (
  id bigint generated always as identity primary key,
  title text not null,
  slug text not null unique,
  content text not null,
  excerpt text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table public.talks enable row level security;
create policy "Allow public read access on talks" on public.talks for select using (true);

-- 4. VIDEOS TABLE
create table if not exists public.videos (
  id bigint generated always as identity primary key,
  title text not null,
  youtube_id text not null,
  description text,
  published_at timestamptz,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table public.videos enable row level security;
create policy "Allow public read access on videos" on public.videos for select using (true);

-- 5. BOOKS TABLE
create table if not exists public.books (
  id bigint generated always as identity primary key,
  title text not null,
  slug text not null unique,
  author text not null,
  series text,
  status text not null default 'want_to_read' check (status in ('want_to_read', 'reading', 'completed')),
  rating smallint check (rating >= 1 and rating <= 10),
  tags text[] default '{}',
  started_at timestamptz,
  finished_at timestamptz,
  excerpt text,
  review text,
  image text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table public.books enable row level security;
create policy "Allow public read access on books" on public.books for select using (true);

-- 6. ANIME TABLE
create table if not exists public.anime (
  id bigint generated always as identity primary key,
  title text not null,
  slug text not null unique,
  seasons smallint,
  episodes smallint,
  year smallint,
  status text not null default 'plan_to_watch' check (status in ('watching', 'completed', 'on_hold', 'dropped', 'plan_to_watch')),
  rating smallint check (rating >= 1 and rating <= 10),
  tags text[] default '{}',
  started_at timestamptz,
  finished_at timestamptz,
  excerpt text,
  review text,
  image text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table public.anime enable row level security;
create policy "Allow public read access on anime" on public.anime for select using (true);

-- 7. GAMING ACHIEVEMENTS TABLE
create table if not exists public.gaming_achievements (
  id bigint generated always as identity primary key,
  title text not null,
  slug text not null unique,
  game text not null,
  achievement_type text not null,
  value text not null,
  season text,
  rating smallint check (rating >= 1 and rating <= 10),
  tags text[] default '{}',
  notes text,
  image text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table public.gaming_achievements enable row level security;
create policy "Allow public read access on gaming_achievements" on public.gaming_achievements for select using (true);
