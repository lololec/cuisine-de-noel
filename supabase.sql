-- Cuisine de Noël : table de données partagée
-- À coller dans Supabase > SQL Editor > New query, puis "Run".

create table if not exists public.kv (
  path       text primary key,            -- ex. "config/main", "slots/2026-12-20_midi", "ings/abc123"
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.kv enable row level security;

-- Droits d'accès pour le rôle public (les projets récents ne les donnent plus automatiquement)
grant select, insert, update, delete on public.kv to anon, authenticated;

-- Toute personne qui a le lien de la page peut lire et modifier (appli entre amis / en famille).
drop policy if exists "kv lecture" on public.kv;
drop policy if exists "kv ajout" on public.kv;
drop policy if exists "kv modification" on public.kv;
drop policy if exists "kv suppression" on public.kv;
create policy "kv lecture"      on public.kv for select to anon, authenticated using (true);
create policy "kv ajout"        on public.kv for insert to anon, authenticated with check (true);
create policy "kv modification" on public.kv for update to anon, authenticated using (true) with check (true);
create policy "kv suppression"  on public.kv for delete to anon, authenticated using (true);

-- Mises à jour en temps réel entre les téléphones
alter table public.kv replica identity full;
do $$
begin
  if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and tablename = 'kv') then
    alter publication supabase_realtime add table public.kv;
  end if;
end $$;
