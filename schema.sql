-- Supabase: SQL Editor -> New query -> paste -> Run
create table if not exists public.parts(
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null, j text not null, u bigint not null,
  primary key(user_id,name));
alter table public.parts enable row level security;
drop policy if exists "own rows" on public.parts;
create policy "own rows" on public.parts for all using (user_id=auth.uid()) with check (user_id=auth.uid());

insert into storage.buckets(id,name,public) values('photos','photos',false) on conflict (id) do nothing;
drop policy if exists "photos read" on storage.objects;
drop policy if exists "photos insert" on storage.objects;
drop policy if exists "photos update" on storage.objects;
create policy "photos read" on storage.objects for select using (bucket_id='photos' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "photos insert" on storage.objects for insert with check (bucket_id='photos' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "photos update" on storage.objects for update using (bucket_id='photos' and (storage.foldername(name))[1]=auth.uid()::text);
