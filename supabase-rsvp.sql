-- Risposte degli invitati per la pagina del matrimonio.
-- Da eseguire una volta in Supabase: SQL Editor > New query > incolla > Run.
-- PRIMA di eseguire: sostituisci CAMBIA-QUESTO-CODICE con un codice tuo, lungo e non banale.
-- Quel codice serve nella dashboard per leggere le risposte. Non scriverlo nella pagina né nel repository.

create table if not exists public.rsvp (
  id bigint generated always as identity primary key,
  guest text not null check (char_length(guest) between 3 and 80),
  status smallint not null check (status in (0, 1, 2)),   -- 0 confermato, 1 in attesa, 2 assente
  menu text check (char_length(menu) <= 40),
  bus text check (char_length(bus) <= 40),
  allergies text check (char_length(allergies) <= 300),
  message text check (char_length(message) <= 500),
  created_at timestamptz not null default now()
);

alter table public.rsvp enable row level security;

-- Chiunque abbia il link può inviare una risposta, ma nessuno può leggere, modificare o cancellare la tabella.
drop policy if exists "invitati inviano la risposta" on public.rsvp;
create policy "invitati inviano la risposta" on public.rsvp
  for insert to anon with check (true);

-- La lettura passa solo da questa funzione, che controlla il codice lato server.
create or replace function public.rsvp_list(p_code text)
returns setof public.rsvp
language sql
security definer
set search_path = public
as $$
  select * from public.rsvp
  where p_code = 'CAMBIA-QUESTO-CODICE'
  order by created_at;
$$;

revoke all on function public.rsvp_list(text) from public;
grant execute on function public.rsvp_list(text) to anon;
