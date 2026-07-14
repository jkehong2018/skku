create table if not exists public.lotto_draws (
  id uuid primary key default gen_random_uuid(),
  numbers jsonb not null,
  created_at timestamptz not null default now()
);

alter table public.lotto_draws enable row level security;

drop policy if exists "Public read lotto draws" on public.lotto_draws;
create policy "Public read lotto draws"
on public.lotto_draws
for select
using (true);

drop policy if exists "Public insert lotto draws" on public.lotto_draws;
create policy "Public insert lotto draws"
on public.lotto_draws
for insert
with check (true);
