create table if not exists public.batches (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create unique index if not exists idx_batches_name_unique
  on public.batches (lower(name));

create table if not exists public.batch_users (
  batch_id uuid not null references public.batches(id) on delete cascade,
  profile_id uuid not null references public.profiles(id) on delete cascade,
  roll_number text,
  status text not null default 'active' check (status in ('active', 'inactive')),
  joined_at timestamptz not null default now(),
  primary key (batch_id, profile_id)
);

create index if not exists idx_batch_users_profile_id
  on public.batch_users(profile_id);

alter table public.batches enable row level security;
alter table public.batch_users enable row level security;

drop policy if exists admin_manage_batches on public.batches;
create policy admin_manage_batches
on public.batches
for all
using (is_admin())
with check (is_admin());

drop policy if exists admin_manage_batch_users on public.batch_users;
create policy admin_manage_batch_users
on public.batch_users
for all
using (is_admin())
with check (is_admin());
