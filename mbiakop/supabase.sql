-- =====================================================================
--  EQUIPE MBIAKOP — table des réponses au formulaire (sans mot de passe).
--  La version complète, avec l'accès aux résultats, est dans
--  mbiakop/supabase-installation.sql (non publié).
-- =====================================================================

create table if not exists public.avis_mbiakop (
  id             uuid primary key default gen_random_uuid(),
  created_at     timestamptz not null default now(),
  nom            text not null,
  ville          text,
  apports        text,
  ameliorations  text,
  service        text,
  idees          text
);

alter table public.avis_mbiakop enable row level security;

-- Le site (clé "anon") peut UNIQUEMENT ajouter une réponse.
drop policy if exists "on peut repondre" on public.avis_mbiakop;
create policy "on peut repondre"
  on public.avis_mbiakop
  for insert
  to anon
  with check (
    char_length(coalesce(nom, ''))           between 1 and 120
    and char_length(coalesce(ville, ''))         <= 120
    and char_length(coalesce(apports, ''))       <= 3000
    and char_length(coalesce(ameliorations, '')) <= 3000
    and char_length(coalesce(service, ''))       <= 3000
    and char_length(coalesce(idees, ''))         <= 2000
  );

create index if not exists avis_mbiakop_created_at_idx
  on public.avis_mbiakop (created_at desc);
