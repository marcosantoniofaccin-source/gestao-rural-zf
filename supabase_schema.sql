-- Gestão Rural Z&F | Supabase
-- Execute este arquivo no SQL Editor do seu projeto Supabase.
create extension if not exists pgcrypto;

create table if not exists public.budgets (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 season text not null,
 amount numeric(14,2) not null default 0 check (amount >= 0),
 created_at timestamptz not null default now(),
 unique(user_id, season)
);
create table if not exists public.suppliers (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 name text not null,
 created_at timestamptz not null default now()
);
create table if not exists public.purchases (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 season text not null,
 supplier_id uuid references public.suppliers(id) on delete set null,
 company_name text not null default 'Não informado',
 category text not null,
 description text not null,
 quantity numeric(14,3) not null default 0,
 unit text not null default 'un',
 unit_price numeric(14,2) not null default 0,
 total numeric(14,2) not null check (total >= 0),
 purchase_date date,
 note text,
 created_at timestamptz not null default now()
);
create table if not exists public.payables (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 season text not null,
 purchase_id uuid references public.purchases(id) on delete cascade,
 company_name text not null,
 description text not null,
 amount numeric(14,2) not null check (amount >= 0),
 due_date date,
 paid boolean not null default false,
 paid_date date,
 created_at timestamptz not null default now()
);
create table if not exists public.revenues (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 season text not null,
 description text not null,
 buyer text,
 quantity numeric(14,3) not null default 0,
 unit_price numeric(14,2) not null default 0,
 total numeric(14,2) not null check (total >= 0),
 expected_date date,
 received_date date,
 created_at timestamptz not null default now()
);

alter table public.budgets enable row level security;
alter table public.suppliers enable row level security;
alter table public.purchases enable row level security;
alter table public.payables enable row level security;
alter table public.revenues enable row level security;

do $$ declare t text; begin
 foreach t in array array['budgets','suppliers','purchases','payables','revenues'] loop
  execute format('drop policy if exists "Users manage own %1$s" on public.%1$I',t);
  execute format('create policy "Users manage own %1$s" on public.%1$I for all using (auth.uid() = user_id) with check (auth.uid() = user_id)',t);
 end loop;
end $$;

create index if not exists purchases_user_season_idx on public.purchases(user_id,season);
create index if not exists payables_user_season_due_idx on public.payables(user_id,season,due_date);
create index if not exists revenues_user_season_idx on public.revenues(user_id,season);

-- Módulo independente de máquinas e manutenções
create table if not exists public.machines (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 name text not null,
 model text,
 year integer,
 current_hours numeric(12,1) not null default 0 check (current_hours >= 0),
 notes text,
 created_at timestamptz not null default now()
);
create table if not exists public.maintenances (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 machine_id uuid not null references public.machines(id) on delete cascade,
 service_date date not null,
 service_hours numeric(12,1) not null check (service_hours >= 0),
 service text not null,
 items text,
 cost numeric(14,2) not null default 0 check (cost >= 0),
 next_hours numeric(12,1),
 next_date date,
 created_at timestamptz not null default now()
);
alter table public.machines enable row level security;
alter table public.maintenances enable row level security;
drop policy if exists "Users manage own machines" on public.machines;
create policy "Users manage own machines" on public.machines for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users manage own maintenances" on public.maintenances;
create policy "Users manage own maintenances" on public.maintenances for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create index if not exists machines_user_idx on public.machines(user_id);
create index if not exists maintenances_user_machine_date_idx on public.maintenances(user_id,machine_id,service_date desc);
