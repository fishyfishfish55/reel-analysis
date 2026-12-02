create table public.moderator_event_log (
  event_id uuid primary key default gen_random_uuid(),
  moderator_id uuid not null,
  event_type text not null check (event_type = 'reset'),
  created_at timestamptz not null default now()
);

alter table public.moderator_event_log enable row level security;

grant insert on table public.moderator_event_log to authenticated;

create policy "Authenticated users can log their own reset events"
on public.moderator_event_log
for insert
to authenticated
with check (
  moderator_id = (select auth.uid())
  and event_type = 'reset'
);
