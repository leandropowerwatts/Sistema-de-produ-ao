-- Rode este SQL no Supabase: seu projeto > SQL Editor > New query > cole tudo > Run
-- Cria as 3 tabelas usadas pelo sistema e libera o acesso via chave pública (anon).
-- Seguro rodar mais de uma vez (nao duplica nada).

-- 1) Pecas salvas da calculadora TUBULAR
create table if not exists pecas_tubular (
  id bigint generated always as identity primary key,
  nome text not null unique,
  dados jsonb not null,
  updated_at timestamptz not null default now()
);

-- 2) Pecas salvas da calculadora COLEIRA
create table if not exists pecas_coleira (
  id bigint generated always as identity primary key,
  nome text not null unique,
  dados jsonb not null,
  updated_at timestamptz not null default now()
);

-- 3) Pecas salvas da calculadora CORTE DE CHAPA
create table if not exists pecas_corte_chapa (
  id bigint generated always as identity primary key,
  nome text not null unique,
  dados jsonb not null,
  updated_at timestamptz not null default now()
);

-- 4) Fios personalizados cadastrados na calculadora de coleira
create table if not exists coleira_fios_customizados (
  id bigint generated always as identity primary key,
  nome text,
  ohm numeric not null,
  a200 numeric default 0,
  a400 numeric default 0,
  a600 numeric default 0,
  a800 numeric default 0,
  a1000 numeric default 0,
  peso numeric default 0
);

-- 5) Fios personalizados cadastrados na calculadora tubular
create table if not exists tubular_fios_customizados (
  id bigint generated always as identity primary key,
  nome text,
  ohm numeric not null,
  coef_mola numeric not null,
  a200 numeric default 0,
  a400 numeric default 0,
  a600 numeric default 0,
  a800 numeric default 0,
  a1000 numeric default 0
);

-- Atualiza "updated_at" sozinho a cada alteracao
create or replace function set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

drop trigger if exists trg_pecas_tubular_updated on pecas_tubular;
create trigger trg_pecas_tubular_updated before update on pecas_tubular
  for each row execute procedure set_updated_at();

drop trigger if exists trg_pecas_coleira_updated on pecas_coleira;
create trigger trg_pecas_coleira_updated before update on pecas_coleira
  for each row execute procedure set_updated_at();

drop trigger if exists trg_pecas_corte_chapa_updated on pecas_corte_chapa;
create trigger trg_pecas_corte_chapa_updated before update on pecas_corte_chapa
  for each row execute procedure set_updated_at();

-- Libera leitura/escrita via chave publica (anon).
alter table pecas_tubular enable row level security;
alter table pecas_coleira enable row level security;
alter table pecas_corte_chapa enable row level security;
alter table coleira_fios_customizados enable row level security;
alter table tubular_fios_customizados enable row level security;

drop policy if exists "acesso total anon" on pecas_tubular;
drop policy if exists "acesso total anon" on pecas_coleira;
drop policy if exists "acesso total anon" on pecas_corte_chapa;
drop policy if exists "acesso total anon" on coleira_fios_customizados;
drop policy if exists "acesso total anon" on tubular_fios_customizados;

create policy "acesso total anon" on pecas_tubular for all using (true) with check (true);
create policy "acesso total anon" on pecas_coleira for all using (true) with check (true);
create policy "acesso total anon" on pecas_corte_chapa for all using (true) with check (true);
create policy "acesso total anon" on coleira_fios_customizados for all using (true) with check (true);
create policy "acesso total anon" on tubular_fios_customizados for all using (true) with check (true);
