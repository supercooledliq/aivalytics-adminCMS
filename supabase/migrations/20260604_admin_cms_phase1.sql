create table if not exists public.programming_problems (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null unique references public.questions(id) on delete cascade,
  slug text not null unique,
  active boolean not null default true,
  starter_templates jsonb not null default '{}'::jsonb,
  constraints_text text,
  examples_json jsonb not null default '[]'::jsonb,
  tags text[] not null default '{}',
  expected_time text,
  expected_space text,
  acceptance_rate numeric(5,2),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_programming_problems_active
  on public.programming_problems(active);

alter table public.programming_problems enable row level security;

drop policy if exists public_read_programming_problems on public.programming_problems;
create policy public_read_programming_problems
on public.programming_problems
for select
using (active or is_admin());

drop policy if exists admin_manage_programming_problems on public.programming_problems;
create policy admin_manage_programming_problems
on public.programming_problems
for all
using (is_admin())
with check (is_admin());

alter table public.test_attempts
  add column if not exists correct_count integer not null default 0,
  add column if not exists incorrect_count integer not null default 0,
  add column if not exists skipped_count integer not null default 0,
  add column if not exists duration_seconds integer,
  add column if not exists result_summary jsonb not null default '{}'::jsonb;

create or replace view public.reporting_user_test_latest as
select distinct on (ta.user_id, ta.test_id)
  ta.user_id,
  ta.test_id,
  t.title,
  t.scope,
  ta.id as latest_attempt_id,
  ta.score,
  ta.percentage,
  ta.correct_count,
  ta.incorrect_count,
  ta.skipped_count,
  ta.duration_seconds,
  ta.submitted_at
from public.test_attempts ta
join public.tests t on t.id = ta.test_id
where ta.submitted_at is not null
order by ta.user_id, ta.test_id, ta.submitted_at desc nulls last;
