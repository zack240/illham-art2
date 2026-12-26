-- Nota rujukan jenama untuk tab "About illham" dalam admin.html.
-- Dalaman sahaja: kunci sama seperti tiktok_drafts (UID admin + aal2), tiada policy awam.
-- Kandungan diimport melalui admin, JANGAN seed di sini (repo public).

create table if not exists public.brand_notes (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 80),
  body text not null default '',
  highlight boolean not null default false,
  display_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.brand_notes enable row level security;

revoke all on public.brand_notes from anon;
grant select, insert, update, delete on public.brand_notes to authenticated;

drop policy if exists "admin manages brand notes" on public.brand_notes;
create policy "admin manages brand notes"
  on public.brand_notes
  for all
  to authenticated
  using (
    auth.uid() = '335d6341-a82d-4d51-bf8f-399dc9a0c3b5'::uuid
    and (auth.jwt()->>'aal') = 'aal2'
  )
  with check (
    auth.uid() = '335d6341-a82d-4d51-bf8f-399dc9a0c3b5'::uuid
    and (auth.jwt()->>'aal') = 'aal2'
  );

drop trigger if exists brand_notes_set_updated_at on public.brand_notes;
create trigger brand_notes_set_updated_at
  before update on public.brand_notes
  for each row execute function public.set_updated_at();
