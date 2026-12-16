-- ============================================
-- TABLE pa_feedback : avis après une masterclass vendue en Pastry Academy
-- ============================================
-- À lancer UNE fois dans Supabase > SQL Editor > New query, AVANT d'envoyer le lien.
-- Le formulaire (questionnaire-pastry-academy.html) écrit ici à chaque réponse.
-- La page de résultats (questionnaire-pastry-academy-resultats.html) lit ici.
--
-- Même sécurité que atelier_feedback (questionnaire de la Méthode) : INSERT + SELECT
-- + DELETE par la clé publishable. Le DELETE sert au bouton « Supprimer » de la page
-- de résultats. Pas de policy UPDATE : personne ne peut modifier une réponse.
-- ============================================

create table if not exists public.pa_feedback (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz default now(),

  live                text,    -- date du live, ex. 2026-12-13 (la table resservira aux lives suivants)
  origine             text,    -- utm_source du lien (mail, whatsapp…)

  note                int,     -- note de la masterclass (0-10)
  prefere             text,    -- ce qu'il a préféré
  amelioration        text,    -- ce qui rendrait la prochaine encore meilleure
  present_pitch       text,    -- encore là quand la Pastry Academy a été présentée ?
  a_rejoint           text,    -- a rejoint la Pastry Academy ? (Oui / Non)
  raisons_oui         text[],  -- (si Oui) ce qui l'a fait dire oui, plusieurs cases
  raisons_non         text[],  -- (si Non) ce qui l'a empêché, plusieurs cases
  raison_pas_rejoint  text,    -- (si Non) « Dis-m'en plus »
  oui_tout_de_suite   text,    -- (si Non) « Si le budget n'était pas un problème, qu'est-ce qui t'aurait fait rejoindre ? »
  blocage_patisserie  text,    -- ce qui le bloque le plus en pâtisserie

  prenom              text,    -- obligatoires côté formulaire : le cadeau part par WhatsApp
  telephone           text
);

create index if not exists idx_pa_feedback_created_at on public.pa_feedback(created_at desc);

-- ===== Row Level Security =====
alter table public.pa_feedback enable row level security;

drop policy if exists "pa_feedback_insert" on public.pa_feedback;
create policy "pa_feedback_insert" on public.pa_feedback
  for insert with check (true);

drop policy if exists "pa_feedback_select" on public.pa_feedback;
create policy "pa_feedback_select" on public.pa_feedback
  for select using (true);

drop policy if exists "pa_feedback_delete" on public.pa_feedback;
create policy "pa_feedback_delete" on public.pa_feedback
  for delete using (true);

-- ============================================
-- FAIT : la table pa_feedback apparaît dans Table Editor.
-- ============================================
