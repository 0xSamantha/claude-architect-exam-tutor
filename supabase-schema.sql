create table if not exists public.exam_sessions (
  id uuid primary key default gen_random_uuid(),
  client_ts bigint not null,
  mode text not null,
  correct integer not null,
  total integer not null,
  scaled integer,
  pct integer,
  duration_sec integer,
  answers jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);

alter table public.exam_sessions enable row level security;

drop policy if exists "exam_sessions_anon_select" on public.exam_sessions;
create policy "exam_sessions_anon_select" on public.exam_sessions
  for select to anon using (true);

drop policy if exists "exam_sessions_anon_insert" on public.exam_sessions;
create policy "exam_sessions_anon_insert" on public.exam_sessions
  for insert to anon with check (true);

drop policy if exists "exam_sessions_anon_update" on public.exam_sessions;
create policy "exam_sessions_anon_update" on public.exam_sessions
  for update to anon using (true) with check (true);

drop policy if exists "exam_sessions_anon_delete" on public.exam_sessions;
create policy "exam_sessions_anon_delete" on public.exam_sessions
  for delete to anon using (true);

grant select, insert, update, delete on public.exam_sessions to anon;
