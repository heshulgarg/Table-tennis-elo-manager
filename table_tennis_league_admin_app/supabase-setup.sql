-- TABLE TENNIS LEAGUE: ADMIN-WRITE / PUBLIC-READ

create table if not exists public.league_state (
  league_code text primary key,
  payload jsonb not null default '{"players":[],"matches":[]}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.league_state enable row level security;

-- Remove all existing policies on this table
do $$
declare
  p record;
begin
  for p in
    select policyname
    from pg_policies
    where schemaname = 'public'
      and tablename = 'league_state'
  loop
    execute format(
      'drop policy if exists %I on public.league_state',
      p.policyname
    );
  end loop;
end $$;

-- Everyone can view league data
create policy "League viewers can read"
on public.league_state
for select
to anon, authenticated
using (true);

-- Only your administrator account can insert
create policy "Only admin can insert"
on public.league_state
for insert
to authenticated
with check (
  auth.uid() = 'ddd7b594-5a03-44e0-b26f-1d49770f21cf'::uuid
);

-- Only your administrator account can update
create policy "Only admin can update"
on public.league_state
for update
to authenticated
using (
  auth.uid() = 'ddd7b594-5a03-44e0-b26f-1d49770f21cf'::uuid
)
with check (
  auth.uid() = 'ddd7b594-5a03-44e0-b26f-1d49770f21cf'::uuid
);

-- Only your administrator account can delete
create policy "Only admin can delete"
on public.league_state
for delete
to authenticated
using (
  auth.uid() = 'ddd7b594-5a03-44e0-b26f-1d49770f21cf'::uuid
);

-- Database permissions
grant select on public.league_state to anon, authenticated;
grant insert, update, delete on public.league_state to authenticated;
