-- ============================================================
--  KARDEX DE DOTACIÓN · Instalación de base de datos
--  Pégalo en Supabase → SQL Editor → RUN  (una sola vez)
--  Proyecto: ggacycayvjatfotyiekq  (el mismo de tus otras apps)
-- ============================================================

create table if not exists public.kardex_items (
  id          bigint generated always as identity primary key,
  descripcion text not null,
  proveedor   text not null,
  categoria   text not null,
  tset        text not null default 'ROPA',   -- ROPA | CALZADO | UNICA
  minimo      int  not null default 0,
  stock       jsonb not null default '{}'::jsonb,
  created_at  timestamptz default now()
);

create table if not exists public.kardex_mov (
  id          bigint generated always as identity primary key,
  item_id     bigint references public.kardex_items(id) on delete cascade,
  descripcion text,
  tipo        text not null,                  -- ENTRADA | SALIDA
  talla       text,
  cant        int  not null,
  saldo       int,
  responsable text,
  nota        text,
  created_at  timestamptz default now()
);

create index if not exists kardex_mov_item_idx on public.kardex_mov(item_id);
create index if not exists kardex_mov_fecha_idx on public.kardex_mov(created_at desc);

-- Seguridad (RLS) + permisos para la app
alter table public.kardex_items enable row level security;
alter table public.kardex_mov   enable row level security;

drop policy if exists k_items_all on public.kardex_items;
drop policy if exists k_mov_all   on public.kardex_mov;
create policy k_items_all on public.kardex_items for all to anon, authenticated using (true) with check (true);
create policy k_mov_all   on public.kardex_mov   for all to anon, authenticated using (true) with check (true);

grant usage on schema public to anon, authenticated;
grant all on public.kardex_items to anon, authenticated;
grant all on public.kardex_mov   to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
