-- مين هو؟ / Supabase setup
create table if not exists public.rooms (
  code text primary key,
  state jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.rooms enable row level security;
-- MVP policy: anyone with the public anon key can read/write rooms.
-- For a public production launch, replace these broad policies with authenticated,
-- room-membership policies and server-side validation of turns/secrets.
create policy "rooms_select_public" on public.rooms for select using (true);
create policy "rooms_insert_public" on public.rooms for insert with check (true);
create policy "rooms_update_public" on public.rooms for update using (true) with check (true);
create policy "rooms_delete_public" on public.rooms for delete using (true);
alter publication supabase_realtime add table public.rooms;
