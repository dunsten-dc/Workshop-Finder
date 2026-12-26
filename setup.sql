-- Workshop finder: database setup for Supabase.
-- Paste all of this into Supabase > SQL Editor and press Run, once. It is safe to run again.

-- ---------- tables ----------
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 60)
);
create table if not exists public.admins (id uuid primary key references auth.users(id) on delete cascade);

-- things only their owner sees: follows, hidden posts, saved contacts, requests to workshops that are not on the site
create table if not exists public.private_items (
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null check (char_length(id) between 1 and 200),
  data jsonb not null check (octet_length(data::text) < 10000),
  primary key (owner, id)
);
create table if not exists public.posts (
  id text primary key check (id ~ '^p[a-z0-9]{6,40}$'),
  owner uuid not null default auth.uid() references public.profiles(id) on delete cascade,
  vis text not null default 'private' check (vis in ('private','public')),
  data jsonb not null check (octet_length(data::text) < 12000),
  created timestamptz not null default now()
);
create index if not exists posts_new on public.posts (created desc);
create index if not exists posts_owner on public.posts (owner);
create table if not exists public.comments (
  id text primary key check (id ~ '^c[a-z0-9]{6,40}$'),
  post text not null references public.posts(id) on delete cascade,
  owner uuid not null default auth.uid() references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 500),
  created timestamptz not null default now()
);
create index if not exists comments_post on public.comments (post);
create table if not exists public.likes (
  post text not null references public.posts(id) on delete cascade,
  owner uuid not null default auth.uid() references public.profiles(id) on delete cascade,
  created timestamptz not null default now(),
  primary key (post, owner)
);
create table if not exists public.reports (
  id bigint generated always as identity primary key,
  post text not null references public.posts(id) on delete cascade,
  reporter uuid not null default auth.uid() references auth.users(id) on delete cascade,
  created timestamptz not null default now(),
  unique (post, reporter)
);
-- workshops listed by the people who run them. Set "verified" yourself in Table Editor after checking one is real.
create table if not exists public.shops (
  id text primary key check (id ~ '^w[a-z0-9]{6,40}$'),
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null check (octet_length(data::text) < 6000),
  verified boolean not null default false,
  created timestamptz not null default now()
);
create table if not exists public.jobs (
  id text primary key check (id ~ '^r[a-z0-9]{6,40}$'),
  shop text not null,
  driver uuid not null references auth.users(id) on delete cascade,
  shop_owner uuid not null references auth.users(id) on delete cascade,
  base jsonb not null check (octet_length(base::text) < 6000),
  state jsonb not null default '{"step":0}' check (octet_length(state::text) < 6000),
  driver_hid boolean not null default false,
  shop_hid boolean not null default false,
  created timestamptz not null default now()
);
create index if not exists jobs_driver on public.jobs (driver);
create index if not exists jobs_shop on public.jobs (shop_owner);
create table if not exists public.job_msgs (
  id text primary key check (id ~ '^c[a-z0-9]{6,40}$'),
  job text not null references public.jobs(id) on delete cascade,
  author uuid not null default auth.uid() references auth.users(id) on delete cascade,
  side text not null check (side in ('driver','shop')),
  body text not null check (char_length(body) between 1 and 500),
  created timestamptz not null default now()
);
create index if not exists job_msgs_job on public.job_msgs (job);
create table if not exists public.live (
  owner uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null check (octet_length(data::text) < 6000),
  updated timestamptz not null default now()
);

-- ---------- functions ----------
create or replace function public.is_admin() returns boolean language sql stable security definer set search_path = '' as
$$ select exists (select 1 from public.admins where id = auth.uid()) $$;

-- a profile for every new account
create or replace function public.new_user() returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id, name)
  values (new.id, coalesce(nullif(left(btrim(new.raw_user_meta_data->>'name'), 60), ''), 'Someone')) on conflict do nothing;
  return new;
end $$;
drop trigger if exists wf_new_user on auth.users;
create trigger wf_new_user after insert on auth.users for each row execute function public.new_user();

-- a request always starts at "sent" and goes to whoever really owns the workshop
create or replace function public.job_new() returns trigger language plpgsql security definer set search_path = '' as $$
begin
  new.driver := auth.uid();
  new.state := '{"step":0,"log":[]}';
  new.driver_hid := false; new.shop_hid := false; new.created := now();
  select owner into new.shop_owner from public.shops where id = new.shop;
  if new.driver is null or new.shop_owner is null then raise exception 'This workshop is no longer listed'; end if;
  if (select count(*) from public.jobs where driver = new.driver and created > now() - interval '1 hour') >= 20 then
    raise exception 'Too many requests in one hour'; end if;
  return new;
end $$;
drop trigger if exists wf_job_new on public.jobs;
create trigger wf_job_new before insert on public.jobs for each row execute function public.job_new();

-- the workshop moves a request forward or declines it; the driver can only cancel it; a closed request stays closed
create or replace function public.job_step() returns trigger language plpgsql security definer set search_path = '' as $$
declare was int := (old.state->>'step')::int; nxt int := (new.state->>'step')::int;
begin
  if new.state is not distinct from old.state then return new; end if;
  if was < 0 or was >= 4 then raise exception 'This request is already closed'; end if;
  if nxt = -1 and auth.uid() = old.driver then
    new.state := old.state || '{"step":-1}'; return new;
  end if;
  if auth.uid() = old.shop_owner and (nxt = -2 and was = 0 or nxt between greatest(was, 1) and 4) then return new; end if;
  raise exception 'Not allowed';
end $$;
drop trigger if exists wf_job_step on public.jobs;
create trigger wf_job_step before update of state on public.jobs for each row execute function public.job_step();

-- each side can clear a closed request from its own list
create or replace function public.hide_job(job_id text) returns void language sql security definer set search_path = '' as $$
  update public.jobs set driver_hid = driver_hid or driver = auth.uid(), shop_hid = shop_hid or shop_owner = auth.uid()
  where id = job_id and auth.uid() in (driver, shop_owner) and ((state->>'step')::int < 0 or (state->>'step')::int >= 4) $$;

-- a new name has to be checked again
create or replace function public.shop_edit() returns trigger language plpgsql set search_path = '' as $$
begin
  if new.data->>'name' is distinct from old.data->>'name' then new.verified := false; end if;
  return new;
end $$;
drop trigger if exists wf_shop_edit on public.shops;
create trigger wf_shop_edit before update of data on public.shops for each row execute function public.shop_edit();

create or replace function public.touch_live() returns trigger language plpgsql set search_path = '' as $$ begin new.updated := now(); return new; end $$;
drop trigger if exists wf_touch_live on public.live;
create trigger wf_touch_live before insert or update on public.live for each row execute function public.touch_live();

create or replace function public.delete_me() returns void language sql security definer set search_path = '' as
$$ delete from auth.users where id = auth.uid() $$;

-- ---------- who may do what ----------
alter table public.profiles enable row level security;
alter table public.admins enable row level security;
alter table public.private_items enable row level security;
alter table public.posts enable row level security;
alter table public.comments enable row level security;
alter table public.likes enable row level security;
alter table public.reports enable row level security;
alter table public.shops enable row level security;
alter table public.jobs enable row level security;
alter table public.job_msgs enable row level security;
alter table public.live enable row level security;

revoke all on public.profiles, public.admins, public.private_items, public.posts, public.comments, public.likes, public.reports,
  public.shops, public.jobs, public.job_msgs, public.live from anon, authenticated;
grant usage on schema public to authenticated;
grant select on public.profiles, public.private_items, public.posts, public.comments, public.likes, public.shops, public.jobs, public.job_msgs, public.live to authenticated;
grant update (name) on public.profiles to authenticated;
grant insert (id, data), update (id, data), delete on public.private_items to authenticated;
grant insert (id, vis, data), update (id, vis, data), delete on public.posts to authenticated;
grant insert (id, post, body), delete on public.comments to authenticated;
grant insert (post), delete on public.likes to authenticated;
grant insert (post) on public.reports to authenticated;
grant insert (id, data), update (id, data), delete on public.shops to authenticated;
grant insert (id, shop, base), update (state) on public.jobs to authenticated;
grant insert (id, job, side, body), delete on public.job_msgs to authenticated;
grant insert (owner, data), update (owner, data), delete on public.live to authenticated;
revoke execute on function public.is_admin(), public.hide_job(text), public.delete_me(), public.new_user(), public.job_new(), public.job_step() from public, anon;
grant execute on function public.is_admin(), public.hide_job(text), public.delete_me() to authenticated;

do $$ declare p record; begin
  for p in select policyname, tablename from pg_policies where schemaname = 'public' and policyname like 'wf %' loop
    execute format('drop policy %I on public.%I', p.policyname, p.tablename);
  end loop;
end $$;
create policy "wf read" on public.profiles for select to authenticated using (true);
create policy "wf edit" on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());
create policy "wf own" on public.private_items for all to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
create policy "wf read" on public.posts for select to authenticated using (vis = 'public' or owner = auth.uid());
create policy "wf add" on public.posts for insert to authenticated with check (owner = auth.uid());
create policy "wf edit" on public.posts for update to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
create policy "wf del" on public.posts for delete to authenticated using (owner = auth.uid() or (vis = 'public' and public.is_admin()));
create policy "wf read" on public.comments for select to authenticated using (exists (select 1 from public.posts p where p.id = post));
create policy "wf add" on public.comments for insert to authenticated with check (owner = auth.uid() and exists (select 1 from public.posts p where p.id = post));
create policy "wf del" on public.comments for delete to authenticated using (owner = auth.uid() or public.is_admin() or exists (select 1 from public.posts p where p.id = post and p.owner = auth.uid()));
create policy "wf read" on public.likes for select to authenticated using (exists (select 1 from public.posts p where p.id = post));
create policy "wf add" on public.likes for insert to authenticated with check (owner = auth.uid() and exists (select 1 from public.posts p where p.id = post));
create policy "wf del" on public.likes for delete to authenticated using (owner = auth.uid());
create policy "wf add" on public.reports for insert to authenticated with check (reporter = auth.uid() and exists (select 1 from public.posts p where p.id = post and p.vis = 'public'));
create policy "wf read" on public.shops for select to authenticated using (true);
create policy "wf add" on public.shops for insert to authenticated with check (owner = auth.uid());
create policy "wf edit" on public.shops for update to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
create policy "wf del" on public.shops for delete to authenticated using (owner = auth.uid() or public.is_admin());
create policy "wf read" on public.jobs for select to authenticated using ((driver = auth.uid() and not driver_hid) or (shop_owner = auth.uid() and not shop_hid));
create policy "wf add" on public.jobs for insert to authenticated with check (driver = auth.uid());
create policy "wf edit" on public.jobs for update to authenticated using (auth.uid() in (driver, shop_owner)) with check (auth.uid() in (driver, shop_owner));
create policy "wf read" on public.job_msgs for select to authenticated using (exists (select 1 from public.jobs j where j.id = job));
create policy "wf add" on public.job_msgs for insert to authenticated with check (author = auth.uid() and exists (select 1 from public.jobs j where j.id = job and case side when 'shop' then j.shop_owner else j.driver end = auth.uid()));
create policy "wf del" on public.job_msgs for delete to authenticated using (author = auth.uid());
create policy "wf read" on public.live for select to authenticated using (true);
create policy "wf own" on public.live for all to authenticated using (owner = auth.uid()) with check (owner = auth.uid());

-- ---------- photos and videos ----------
-- Files open by a long random address, so a private post's file can be seen by anyone who is given its exact link.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('media', 'media', true, 52428800, array['image/jpeg','image/png','image/webp','image/gif','video/mp4','video/webm'])
on conflict (id) do update set public = excluded.public, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;
drop policy if exists "wf media add" on storage.objects;
drop policy if exists "wf media see" on storage.objects;
drop policy if exists "wf media del" on storage.objects;
create policy "wf media add" on storage.objects for insert to authenticated with check (bucket_id = 'media' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "wf media see" on storage.objects for select to authenticated using (bucket_id = 'media' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "wf media del" on storage.objects for delete to authenticated using (bucket_id = 'media' and (storage.foldername(name))[1] = (select auth.uid())::text);

-- ---------- instant updates ----------
do $$ declare t text; begin
  foreach t in array array['posts','comments','likes','shops','jobs','job_msgs','live'] loop
    if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = t) then
      execute format('alter publication supabase_realtime add table public.%I', t);
    end if;
  end loop;
end $$;
notify pgrst, 'reload schema';
