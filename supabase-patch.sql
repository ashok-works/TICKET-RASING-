-- Run ONCE after supabase-setup.sql (SQL Editor > New query > paste > Run)
alter table public.tickets add column if not exists assignee_name text;

create or replace function public.manager_ids() returns setof uuid
language sql stable security definer set search_path = public as
$$ select id from public.profiles where role = 'manager' and active $$;
grant execute on function public.manager_ids() to authenticated;

-- IT team and managers can read every profile; staff read their own only (already set).
-- Staff can read the manager/administrator names shown on their own tickets via the tickets table (assignee_name).
