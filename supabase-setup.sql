-- Выполните в SQL Editor нового проекта Supabase.
create table if not exists public.projects (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 title text not null, type text not null default 'Фильм' check(type in ('Фильм','Сериал')),
 year text default '', description text default '', poster text default '',
 video text default '', original text default '', trailer text default '', download text default ''
);
-- Администраторы назначаются вручную через SQL Editor, не через публичную форму.
create table if not exists public.studio_admins (user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.studio_admins enable row level security;
revoke all on public.studio_admins from anon, authenticated;
create or replace function public.is_studio_admin() returns boolean language sql stable security definer set search_path = '' as $$
 select exists(select 1 from public.studio_admins where user_id = (select auth.uid()));
$$;
revoke all on function public.is_studio_admin() from public;
grant execute on function public.is_studio_admin() to authenticated;
alter table public.projects enable row level security;
grant select on public.projects to anon, authenticated;
grant insert, update, delete on public.projects to authenticated;
create policy "public catalog" on public.projects for select using (true);
create policy "admin insert" on public.projects for insert to authenticated with check (public.is_studio_admin());
create policy "admin update" on public.projects for update to authenticated using (public.is_studio_admin()) with check (public.is_studio_admin());
create policy "admin delete" on public.projects for delete to authenticated using (public.is_studio_admin());
-- После создания пользователя в Authentication > Users выполните отдельно:
-- insert into public.studio_admins(user_id) values ('UUID-ПОЛЬЗОВАТЕЛЯ');
