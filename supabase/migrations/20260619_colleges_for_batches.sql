create table if not exists public.colleges (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  info text,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create unique index if not exists idx_colleges_name_unique
  on public.colleges (lower(name));

alter table public.batches
  add column if not exists college_id uuid references public.colleges(id) on delete set null;

create index if not exists idx_batches_college_id
  on public.batches(college_id);

drop index if exists public.idx_batches_name_unique;
create unique index if not exists idx_batches_college_name_unique
  on public.batches (college_id, lower(name));

alter table public.colleges enable row level security;

drop policy if exists admin_manage_colleges on public.colleges;
create policy admin_manage_colleges
on public.colleges
for all
using (is_admin())
with check (is_admin());
