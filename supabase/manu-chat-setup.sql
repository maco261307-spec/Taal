-- Run this once in Supabase Dashboard > SQL Editor.
create table if not exists public.manu_chat_moderation (
  user_id uuid primary key references auth.users(id) on delete cascade,
  blocked_until timestamptz,
  updated_at timestamptz not null default now()
);

alter table public.manu_chat_moderation enable row level security;

-- Only the Edge Function service role may read or change moderation records.
revoke all on table public.manu_chat_moderation from anon, authenticated;
