-- Atelier : scripts lancés dans Supabase (SQL Editor, menu « Database »), pour mémoire.
-- Ne pas relancer le script 1 : les tables existent déjà.

-- 1. Création des tables et de la sécurité (24/11/2026)
create table public.atelier_membres (
  user_id uuid primary key references auth.users on delete cascade
);
create table public.atelier_donnees (
  cle text primary key,
  valeur jsonb not null,
  version bigint not null default 1,
  modifie_le timestamptz not null default now(),
  modifie_par uuid default auth.uid()
);
alter table public.atelier_membres enable row level security;
alter table public.atelier_donnees enable row level security;
create policy "membre voit sa ligne" on public.atelier_membres
  for select to authenticated using (user_id = auth.uid());
create policy "membres seulement" on public.atelier_donnees
  for all to authenticated
  using (exists (select 1 from public.atelier_membres m where m.user_id = auth.uid()))
  with check (exists (select 1 from public.atelier_membres m where m.user_id = auth.uid()));
revoke all on public.atelier_membres, public.atelier_donnees from anon;
grant select on public.atelier_membres to authenticated;
grant select, insert, update, delete on public.atelier_donnees to authenticated;

-- 2. Autoriser un compte (créé avant dans Authentication › Users). Peut être relancé sans risque.
insert into public.atelier_membres (user_id)
select id from auth.users
where email = 'adresse@exemple.fr'
on conflict do nothing;

-- Vérifier les comptes autorisés
select u.email from public.atelier_membres m join auth.users u on u.id = m.user_id;

-- 3. Fonction de réveil appelée par GitHub deux fois par semaine
create or replace function public.reveil() returns int
language sql as 'select 1';
grant execute on function public.reveil() to anon;
