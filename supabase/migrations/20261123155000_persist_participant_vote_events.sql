alter table public.event_log enable row level security;

drop policy if exists "Participants can log their own vote events"
  on public.event_log;

create policy "Participants can log their own vote events"
on public.event_log
for insert
to authenticated
with check (
  participant_id = (select auth.uid())
  and action in ('like', 'scroll', 'none')
);
