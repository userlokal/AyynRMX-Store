-- Jalankan di Supabase SQL Editor.
-- Buat bucket bernama "music" melalui Storage, lalu set Public bucket = ON.
create table if not exists public.songs (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  artist text default 'AyynRMX',
  price text default '',
  cover_url text,
  audio_url text,
  created_at timestamptz not null default now()
);

alter table public.songs enable row level security;

drop policy if exists "Public can read songs" on public.songs;
create policy "Public can read songs"
on public.songs for select
to anon, authenticated
using (true);

drop policy if exists "Authenticated admins can insert songs" on public.songs;
create policy "Authenticated admins can insert songs"
on public.songs for insert
to authenticated
with check (true);

drop policy if exists "Authenticated admins can update songs" on public.songs;
create policy "Authenticated admins can update songs"
on public.songs for update
to authenticated
using (true)
with check (true);

drop policy if exists "Authenticated admins can delete songs" on public.songs;
create policy "Authenticated admins can delete songs"
on public.songs for delete
to authenticated
using (true);

-- Storage policies untuk bucket music.
drop policy if exists "Public can view music files" on storage.objects;
create policy "Public can view music files"
on storage.objects for select
to public
using (bucket_id = 'music');

drop policy if exists "Authenticated admins can upload music files" on storage.objects;
create policy "Authenticated admins can upload music files"
on storage.objects for insert
to authenticated
with check (bucket_id = 'music');

drop policy if exists "Authenticated admins can update music files" on storage.objects;
create policy "Authenticated admins can update music files"
on storage.objects for update
to authenticated
using (bucket_id = 'music')
with check (bucket_id = 'music');

drop policy if exists "Authenticated admins can delete music files" on storage.objects;
create policy "Authenticated admins can delete music files"
on storage.objects for delete
to authenticated
using (bucket_id = 'music');

-- Penting:
-- 1. Matikan public sign-up di Authentication > Settings.
-- 2. Buat akun admin sendiri dari Authentication > Users.
-- 3. Jangan pernah masukkan service_role key ke website.
