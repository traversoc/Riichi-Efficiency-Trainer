create table public.problems (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  hand text not null, answers text[] not null,
  explanation text not null default '', source text not null default '',
  seat text, round text, turn text, dora text, card jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.problems enable row level security;
create policy own_rows on public.problems for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
grant select, insert, update, delete on public.problems to authenticated;
