-- Estrutura criada no projeto STREAMING MUACA Faturas. Não incluir chaves privadas.
create table public.sm_app_state (
  user_id uuid not null references auth.users(id) on delete cascade,
  state_key text not null,
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, state_key)
);
create table public.sm_invoices (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  invoice_number text not null,
  invoice_date date,
  client_name text,
  payload jsonb not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, invoice_number)
);
alter table public.sm_app_state enable row level security;
alter table public.sm_invoices enable row level security;
create policy sm_app_state_select_own on public.sm_app_state for select to authenticated using (auth.uid() = user_id);
create policy sm_app_state_insert_own on public.sm_app_state for insert to authenticated with check (auth.uid() = user_id);
create policy sm_app_state_update_own on public.sm_app_state for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy sm_app_state_delete_own on public.sm_app_state for delete to authenticated using (auth.uid() = user_id);
create policy sm_invoices_select_own on public.sm_invoices for select to authenticated using (auth.uid() = user_id);
create policy sm_invoices_insert_own on public.sm_invoices for insert to authenticated with check (auth.uid() = user_id);
create policy sm_invoices_update_own on public.sm_invoices for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy sm_invoices_delete_own on public.sm_invoices for delete to authenticated using (auth.uid() = user_id);
