-- SimGlide: Datenbank für Konten, Flüge und Gefährten (Supabase / Postgres)
-- Im Supabase-Dashboard unter "SQL Editor" komplett einfügen und "Run" klicken.
-- Das Skript kann gefahrlos mehrfach ausgeführt werden.

-- Profile: eines pro Konto
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text not null check (username ~ '^[A-Za-z0-9_.-]{3,24}$'),
  display_name text not null default '' check (length(display_name) <= 60),
  created_at timestamptz not null default now()
);
create unique index if not exists profiles_username_lower on public.profiles (lower(username));

-- Flüge: IGC-Datei plus berechnete Kennzahlen für Listen
create table if not exists public.flights (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  hash text not null,
  file_name text not null default '',
  igc text not null check (length(igc) <= 5000000),
  visibility text not null default 'public' check (visibility in ('public','friends','private')),
  pilot text not null default '',
  glider text not null default '',
  reg text not null default '',
  cid text not null default '',
  flight_date date,
  duration_s integer,
  km real,
  score_type text,
  points real,
  speed real,
  glider_index integer,
  radius real,
  task_speed real,
  thumb text,
  created_at timestamptz not null default now(),
  unique (user_id, hash)
);
create index if not exists flights_created on public.flights (created_at desc);
create index if not exists flights_user on public.flights (user_id, created_at desc);

-- Gefährten: Anfrage (pending) und bestätigte Verbindung (accepted)
create table if not exists public.friendships (
  requester uuid not null references public.profiles(id) on delete cascade,
  addressee uuid not null references public.profiles(id) on delete cascade,
  status text not null default 'pending' check (status in ('pending','accepted')),
  created_at timestamptz not null default now(),
  primary key (requester, addressee),
  check (requester <> addressee)
);
create index if not exists friendships_addressee on public.friendships (addressee);

create or replace function public.are_friends(a uuid, b uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.friendships
    where status = 'accepted'
      and ((requester = a and addressee = b) or (requester = b and addressee = a)));
$$;

-- Neues Konto -> Profil anlegen (Benutzername aus der Registrierung)
create or replace function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  u text := regexp_replace(coalesce(new.raw_user_meta_data->>'username', ''), '[^A-Za-z0-9_.-]', '', 'g');
  d text := left(coalesce(nullif(new.raw_user_meta_data->>'display_name', ''), u), 60);
begin
  if length(u) < 3 then u := 'pilot_' || substr(new.id::text, 1, 8); end if;
  u := left(u, 19);
  if exists (select 1 from public.profiles where lower(username) = lower(u)) then
    u := u || '_' || substr(new.id::text, 1, 4);
  end if;
  insert into public.profiles (id, username, display_name) values (new.id, u, coalesce(nullif(d, ''), u));
  return new;
end $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();

-- Zugriffsregeln (Row Level Security)
alter table public.profiles enable row level security;
alter table public.flights enable row level security;
alter table public.friendships enable row level security;

drop policy if exists profiles_read on public.profiles;
create policy profiles_read on public.profiles for select using (true);
drop policy if exists profiles_update on public.profiles;
create policy profiles_update on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);

drop policy if exists flights_read on public.flights;
create policy flights_read on public.flights for select using (
  visibility = 'public' or user_id = auth.uid()
  or (visibility = 'friends' and public.are_friends(auth.uid(), user_id)));
drop policy if exists flights_insert on public.flights;
create policy flights_insert on public.flights for insert with check (user_id = auth.uid());
drop policy if exists flights_update on public.flights;
create policy flights_update on public.flights for update using (user_id = auth.uid()) with check (user_id = auth.uid());
drop policy if exists flights_delete on public.flights;
create policy flights_delete on public.flights for delete using (user_id = auth.uid());

drop policy if exists friends_read on public.friendships;
create policy friends_read on public.friendships for select using (auth.uid() in (requester, addressee));
drop policy if exists friends_request on public.friendships;
create policy friends_request on public.friendships for insert with check (requester = auth.uid() and status = 'pending');
drop policy if exists friends_accept on public.friendships;
create policy friends_accept on public.friendships for update using (addressee = auth.uid()) with check (addressee = auth.uid() and status = 'accepted');
drop policy if exists friends_remove on public.friendships;
create policy friends_remove on public.friendships for delete using (auth.uid() in (requester, addressee));

grant select on public.profiles, public.flights to anon;
grant select, update on public.profiles to authenticated;
grant select, insert, update, delete on public.flights, public.friendships to authenticated;
grant execute on function public.are_friends(uuid, uuid) to anon, authenticated;
