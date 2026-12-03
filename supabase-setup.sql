-- Run this in your Supabase Dashboard -> SQL Editor

create table if not exists public.notes (
  id text primary key,
  user_id uuid references auth.users(id) on delete cascade not null default auth.uid(),
  text text not null default '',
  tag text not null default 'Quick Thoughts',
  color text not null default 'default',
  pinned boolean not null default false,
  is_check boolean not null default false,
  items jsonb not null default '[]'::jsonb,
  created_at bigint not null,
  updated_at bigint not null
);

alter table public.notes enable row level security;

drop policy if exists "Users manage own notes" on public.notes;
create policy "Users manage own notes"
  on public.notes
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
