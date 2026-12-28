-- O Clérigo — Gestão 3D · schema fase 1
-- Rode no Supabase: Dashboard > SQL Editor > cole tudo > Run.
-- Idempotente: pode rodar de novo sem apagar dado.
--
-- Desenho: cada tabela espelha o painel com id uuid, created_at/updated_at
-- e uma coluna jsonb `data` com o registro completo. Nenhum campo é
-- inventado aqui; a migração traz os campos reais do backup do painel.
-- Segurança: RLS ligada em tudo; só usuário autenticado lê/escreve.
-- Sem login, a chave publishable não devolve nada.


create table if not exists public.catalog_products (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.catalog_products enable row level security;

drop policy if exists "catalog_products_select_authenticated" on public.catalog_products;
create policy "catalog_products_select_authenticated" on public.catalog_products
  for select to authenticated using (true);

drop policy if exists "catalog_products_insert_authenticated" on public.catalog_products;
create policy "catalog_products_insert_authenticated" on public.catalog_products
  for insert to authenticated with check (true);

drop policy if exists "catalog_products_update_authenticated" on public.catalog_products;
create policy "catalog_products_update_authenticated" on public.catalog_products
  for update to authenticated using (true) with check (true);

drop policy if exists "catalog_products_delete_authenticated" on public.catalog_products;
create policy "catalog_products_delete_authenticated" on public.catalog_products
  for delete to authenticated using (true);

grant select, insert, update, delete on public.catalog_products to authenticated;


create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.orders enable row level security;

drop policy if exists "orders_select_authenticated" on public.orders;
create policy "orders_select_authenticated" on public.orders
  for select to authenticated using (true);

drop policy if exists "orders_insert_authenticated" on public.orders;
create policy "orders_insert_authenticated" on public.orders
  for insert to authenticated with check (true);

drop policy if exists "orders_update_authenticated" on public.orders;
create policy "orders_update_authenticated" on public.orders
  for update to authenticated using (true) with check (true);

drop policy if exists "orders_delete_authenticated" on public.orders;
create policy "orders_delete_authenticated" on public.orders
  for delete to authenticated using (true);

grant select, insert, update, delete on public.orders to authenticated;


create table if not exists public.filaments (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.filaments enable row level security;

drop policy if exists "filaments_select_authenticated" on public.filaments;
create policy "filaments_select_authenticated" on public.filaments
  for select to authenticated using (true);

drop policy if exists "filaments_insert_authenticated" on public.filaments;
create policy "filaments_insert_authenticated" on public.filaments
  for insert to authenticated with check (true);

drop policy if exists "filaments_update_authenticated" on public.filaments;
create policy "filaments_update_authenticated" on public.filaments
  for update to authenticated using (true) with check (true);

drop policy if exists "filaments_delete_authenticated" on public.filaments;
create policy "filaments_delete_authenticated" on public.filaments
  for delete to authenticated using (true);

grant select, insert, update, delete on public.filaments to authenticated;


create table if not exists public.materials (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.materials enable row level security;

drop policy if exists "materials_select_authenticated" on public.materials;
create policy "materials_select_authenticated" on public.materials
  for select to authenticated using (true);

drop policy if exists "materials_insert_authenticated" on public.materials;
create policy "materials_insert_authenticated" on public.materials
  for insert to authenticated with check (true);

drop policy if exists "materials_update_authenticated" on public.materials;
create policy "materials_update_authenticated" on public.materials
  for update to authenticated using (true) with check (true);

drop policy if exists "materials_delete_authenticated" on public.materials;
create policy "materials_delete_authenticated" on public.materials
  for delete to authenticated using (true);

grant select, insert, update, delete on public.materials to authenticated;


create table if not exists public.missions (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.missions enable row level security;

drop policy if exists "missions_select_authenticated" on public.missions;
create policy "missions_select_authenticated" on public.missions
  for select to authenticated using (true);

drop policy if exists "missions_insert_authenticated" on public.missions;
create policy "missions_insert_authenticated" on public.missions
  for insert to authenticated with check (true);

drop policy if exists "missions_update_authenticated" on public.missions;
create policy "missions_update_authenticated" on public.missions
  for update to authenticated using (true) with check (true);

drop policy if exists "missions_delete_authenticated" on public.missions;
create policy "missions_delete_authenticated" on public.missions
  for delete to authenticated using (true);

grant select, insert, update, delete on public.missions to authenticated;


create table if not exists public.finance_entries (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.finance_entries enable row level security;

drop policy if exists "finance_entries_select_authenticated" on public.finance_entries;
create policy "finance_entries_select_authenticated" on public.finance_entries
  for select to authenticated using (true);

drop policy if exists "finance_entries_insert_authenticated" on public.finance_entries;
create policy "finance_entries_insert_authenticated" on public.finance_entries
  for insert to authenticated with check (true);

drop policy if exists "finance_entries_update_authenticated" on public.finance_entries;
create policy "finance_entries_update_authenticated" on public.finance_entries
  for update to authenticated using (true) with check (true);

drop policy if exists "finance_entries_delete_authenticated" on public.finance_entries;
create policy "finance_entries_delete_authenticated" on public.finance_entries
  for delete to authenticated using (true);

grant select, insert, update, delete on public.finance_entries to authenticated;


create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.expenses enable row level security;

drop policy if exists "expenses_select_authenticated" on public.expenses;
create policy "expenses_select_authenticated" on public.expenses
  for select to authenticated using (true);

drop policy if exists "expenses_insert_authenticated" on public.expenses;
create policy "expenses_insert_authenticated" on public.expenses
  for insert to authenticated with check (true);

drop policy if exists "expenses_update_authenticated" on public.expenses;
create policy "expenses_update_authenticated" on public.expenses
  for update to authenticated using (true) with check (true);

drop policy if exists "expenses_delete_authenticated" on public.expenses;
create policy "expenses_delete_authenticated" on public.expenses
  for delete to authenticated using (true);

grant select, insert, update, delete on public.expenses to authenticated;


create table if not exists public.calc_params (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.calc_params enable row level security;

drop policy if exists "calc_params_select_authenticated" on public.calc_params;
create policy "calc_params_select_authenticated" on public.calc_params
  for select to authenticated using (true);

drop policy if exists "calc_params_insert_authenticated" on public.calc_params;
create policy "calc_params_insert_authenticated" on public.calc_params
  for insert to authenticated with check (true);

drop policy if exists "calc_params_update_authenticated" on public.calc_params;
create policy "calc_params_update_authenticated" on public.calc_params
  for update to authenticated using (true) with check (true);

drop policy if exists "calc_params_delete_authenticated" on public.calc_params;
create policy "calc_params_delete_authenticated" on public.calc_params
  for delete to authenticated using (true);

grant select, insert, update, delete on public.calc_params to authenticated;


create table if not exists public.finance_summary (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.finance_summary enable row level security;

drop policy if exists "finance_summary_select_authenticated" on public.finance_summary;
create policy "finance_summary_select_authenticated" on public.finance_summary
  for select to authenticated using (true);

drop policy if exists "finance_summary_insert_authenticated" on public.finance_summary;
create policy "finance_summary_insert_authenticated" on public.finance_summary
  for insert to authenticated with check (true);

drop policy if exists "finance_summary_update_authenticated" on public.finance_summary;
create policy "finance_summary_update_authenticated" on public.finance_summary
  for update to authenticated using (true) with check (true);

drop policy if exists "finance_summary_delete_authenticated" on public.finance_summary;
create policy "finance_summary_delete_authenticated" on public.finance_summary
  for delete to authenticated using (true);

grant select, insert, update, delete on public.finance_summary to authenticated;


create table if not exists public.investor_rule (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.investor_rule enable row level security;

drop policy if exists "investor_rule_select_authenticated" on public.investor_rule;
create policy "investor_rule_select_authenticated" on public.investor_rule
  for select to authenticated using (true);

drop policy if exists "investor_rule_insert_authenticated" on public.investor_rule;
create policy "investor_rule_insert_authenticated" on public.investor_rule
  for insert to authenticated with check (true);

drop policy if exists "investor_rule_update_authenticated" on public.investor_rule;
create policy "investor_rule_update_authenticated" on public.investor_rule
  for update to authenticated using (true) with check (true);

drop policy if exists "investor_rule_delete_authenticated" on public.investor_rule;
create policy "investor_rule_delete_authenticated" on public.investor_rule
  for delete to authenticated using (true);

grant select, insert, update, delete on public.investor_rule to authenticated;


create table if not exists public.investor_amortizations (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.investor_amortizations enable row level security;

drop policy if exists "investor_amortizations_select_authenticated" on public.investor_amortizations;
create policy "investor_amortizations_select_authenticated" on public.investor_amortizations
  for select to authenticated using (true);

drop policy if exists "investor_amortizations_insert_authenticated" on public.investor_amortizations;
create policy "investor_amortizations_insert_authenticated" on public.investor_amortizations
  for insert to authenticated with check (true);

drop policy if exists "investor_amortizations_update_authenticated" on public.investor_amortizations;
create policy "investor_amortizations_update_authenticated" on public.investor_amortizations
  for update to authenticated using (true) with check (true);

drop policy if exists "investor_amortizations_delete_authenticated" on public.investor_amortizations;
create policy "investor_amortizations_delete_authenticated" on public.investor_amortizations
  for delete to authenticated using (true);

grant select, insert, update, delete on public.investor_amortizations to authenticated;


create table if not exists public.live_consignments (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.live_consignments enable row level security;

drop policy if exists "live_consignments_select_authenticated" on public.live_consignments;
create policy "live_consignments_select_authenticated" on public.live_consignments
  for select to authenticated using (true);

drop policy if exists "live_consignments_insert_authenticated" on public.live_consignments;
create policy "live_consignments_insert_authenticated" on public.live_consignments
  for insert to authenticated with check (true);

drop policy if exists "live_consignments_update_authenticated" on public.live_consignments;
create policy "live_consignments_update_authenticated" on public.live_consignments
  for update to authenticated using (true) with check (true);

drop policy if exists "live_consignments_delete_authenticated" on public.live_consignments;
create policy "live_consignments_delete_authenticated" on public.live_consignments
  for delete to authenticated using (true);

grant select, insert, update, delete on public.live_consignments to authenticated;


create table if not exists public.live_consignment_movements (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.live_consignment_movements enable row level security;

drop policy if exists "live_consignment_movements_select_authenticated" on public.live_consignment_movements;
create policy "live_consignment_movements_select_authenticated" on public.live_consignment_movements
  for select to authenticated using (true);

drop policy if exists "live_consignment_movements_insert_authenticated" on public.live_consignment_movements;
create policy "live_consignment_movements_insert_authenticated" on public.live_consignment_movements
  for insert to authenticated with check (true);

drop policy if exists "live_consignment_movements_update_authenticated" on public.live_consignment_movements;
create policy "live_consignment_movements_update_authenticated" on public.live_consignment_movements
  for update to authenticated using (true) with check (true);

drop policy if exists "live_consignment_movements_delete_authenticated" on public.live_consignment_movements;
create policy "live_consignment_movements_delete_authenticated" on public.live_consignment_movements
  for delete to authenticated using (true);

grant select, insert, update, delete on public.live_consignment_movements to authenticated;


create table if not exists public.live_kits (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.live_kits enable row level security;

drop policy if exists "live_kits_select_authenticated" on public.live_kits;
create policy "live_kits_select_authenticated" on public.live_kits
  for select to authenticated using (true);

drop policy if exists "live_kits_insert_authenticated" on public.live_kits;
create policy "live_kits_insert_authenticated" on public.live_kits
  for insert to authenticated with check (true);

drop policy if exists "live_kits_update_authenticated" on public.live_kits;
create policy "live_kits_update_authenticated" on public.live_kits
  for update to authenticated using (true) with check (true);

drop policy if exists "live_kits_delete_authenticated" on public.live_kits;
create policy "live_kits_delete_authenticated" on public.live_kits
  for delete to authenticated using (true);

grant select, insert, update, delete on public.live_kits to authenticated;


create table if not exists public.live_kit_components (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.live_kit_components enable row level security;

drop policy if exists "live_kit_components_select_authenticated" on public.live_kit_components;
create policy "live_kit_components_select_authenticated" on public.live_kit_components
  for select to authenticated using (true);

drop policy if exists "live_kit_components_insert_authenticated" on public.live_kit_components;
create policy "live_kit_components_insert_authenticated" on public.live_kit_components
  for insert to authenticated with check (true);

drop policy if exists "live_kit_components_update_authenticated" on public.live_kit_components;
create policy "live_kit_components_update_authenticated" on public.live_kit_components
  for update to authenticated using (true) with check (true);

drop policy if exists "live_kit_components_delete_authenticated" on public.live_kit_components;
create policy "live_kit_components_delete_authenticated" on public.live_kit_components
  for delete to authenticated using (true);

grant select, insert, update, delete on public.live_kit_components to authenticated;


create table if not exists public.damage_records (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.damage_records enable row level security;

drop policy if exists "damage_records_select_authenticated" on public.damage_records;
create policy "damage_records_select_authenticated" on public.damage_records
  for select to authenticated using (true);

drop policy if exists "damage_records_insert_authenticated" on public.damage_records;
create policy "damage_records_insert_authenticated" on public.damage_records
  for insert to authenticated with check (true);

drop policy if exists "damage_records_update_authenticated" on public.damage_records;
create policy "damage_records_update_authenticated" on public.damage_records
  for update to authenticated using (true) with check (true);

drop policy if exists "damage_records_delete_authenticated" on public.damage_records;
create policy "damage_records_delete_authenticated" on public.damage_records
  for delete to authenticated using (true);

grant select, insert, update, delete on public.damage_records to authenticated;



-- Fase 2 (migração): tabela genérica para chaves do painel sem tabela
-- própria (estoque físico, notas, nichos, reservas, histórico legado etc.).
-- Cada linha guarda em data._source_key de qual chave do painel veio.
create table if not exists public.panel_records (
  id uuid primary key default gen_random_uuid(),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.panel_records enable row level security;
drop policy if exists "panel_records_select_authenticated" on public.panel_records;
create policy "panel_records_select_authenticated" on public.panel_records
  for select to authenticated using (true);
drop policy if exists "panel_records_insert_authenticated" on public.panel_records;
create policy "panel_records_insert_authenticated" on public.panel_records
  for insert to authenticated with check (true);
drop policy if exists "panel_records_update_authenticated" on public.panel_records;
create policy "panel_records_update_authenticated" on public.panel_records
  for update to authenticated using (true) with check (true);
drop policy if exists "panel_records_delete_authenticated" on public.panel_records;
create policy "panel_records_delete_authenticated" on public.panel_records
  for delete to authenticated using (true);
grant select, insert, update, delete on public.panel_records to authenticated;

-- Conferência rápida (opcional): lista as tabelas criadas.
-- select table_name from information_schema.tables
-- where table_schema = 'public' order by table_name;
