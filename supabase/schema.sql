create table public.children(
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null default auth.uid() references auth.users on delete cascade,
  nickname text not null check(char_length(nickname) between 1 and 20),
  online_allowed boolean not null default false,
  progress jsonb not null default '{"xp":0,"wins":0,"done":{}}');
create table public.rooms(
  id uuid primary key default gen_random_uuid(),
  white uuid not null references auth.users on delete cascade,
  black uuid references auth.users on delete cascade,
  wname text not null, bname text,
  pgn text not null default '' check(char_length(pgn)<20000),
  ply int not null default 0,
  created_at timestamptz not null default now());
alter table public.children enable row level security;
alter table public.rooms enable row level security;
grant select,insert,update,delete on public.children to authenticated;
grant select,delete on public.rooms to authenticated;
create policy own on public.children to authenticated
  using(parent_id=auth.uid()) with check(parent_id=auth.uid());
create policy see on public.rooms for select to authenticated using(
  auth.uid() in(white,black) or (black is null and created_at>now()-interval '30 minutes'));
create policy drop_waiting on public.rooms for delete to authenticated using(white=auth.uid() and black is null);

create function public.child_name(c uuid) returns text language plpgsql security definer set search_path='' as $$
declare n text; begin
  select nickname into n from public.children where id=c and parent_id=auth.uid() and online_allowed;
  if n is null then raise exception 'Phụ huynh chưa cho phép chơi online'; end if; return n; end $$;
create function public.create_room(c uuid) returns uuid language sql security definer set search_path='' as $$
  insert into public.rooms(white,wname) values(auth.uid(),public.child_name(c)) returning id $$;
create function public.join_room(r uuid,c uuid) returns void language plpgsql security definer set search_path='' as $$
begin
  update public.rooms set black=auth.uid(), bname=public.child_name(c) where id=r and black is null and white<>auth.uid();
  if not found then raise exception 'Phòng đã đủ người'; end if; end $$;
create function public.make_move(r uuid,n int,p text) returns void language plpgsql security definer set search_path='' as $$
begin
  update public.rooms set pgn=p, ply=ply+1 where id=r and ply=n and black is not null
    and auth.uid()=case when n%2=0 then white else black end;
  if not found then raise exception 'Chưa đến lượt'; end if; end $$;
revoke execute on function public.child_name,public.create_room,public.join_room,public.make_move from public,anon;
grant execute on function public.create_room,public.join_room,public.make_move to authenticated;
alter publication supabase_realtime add table public.rooms;
