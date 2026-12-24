# AyynRMX Store

Website katalog musik minimalis (putih/hitam) dengan preview audio dan pemesanan manual via WhatsApp.

## Isi folder
- `index.html` — website + admin dashboard
- `config.js` — tempat URL dan anon/public key Supabase
- `supabase-setup.sql` — tabel, RLS, dan policy Storage
- `logo-ayynrmx.webp` — logo dari pemilik

## Setup Supabase
1. Buat project Supabase.
2. Buka SQL Editor, jalankan isi `supabase-setup.sql`.
3. Buka Storage, buat bucket bernama `music`, lalu aktifkan Public bucket.
4. Buka Authentication > Settings, matikan public sign-up.
5. Buka Authentication > Users, buat user admin secara manual.
6. Buka Project Settings > API, salin Project URL dan anon/public key.
7. Tempel keduanya ke `config.js`. Jangan gunakan `service_role` key.

## Deploy GitHub Pages
1. Upload semua file ke repository GitHub.
2. Pastikan `index.html`, `config.js`, dan logo ada di root repository.
3. Settings > Pages > Deploy from branch > pilih `main` dan `/root`.
4. Buka URL GitHub Pages.

## Catatan
- Tombol order sudah diarahkan ke WhatsApp AyynRMX: 6283137089651.
- Website tidak memiliki payment gateway; transaksi dilakukan manual melalui WhatsApp.
- Audio dan cover yang diunggah admin disimpan di bucket `music`.
- Policy SQL menganggap setiap akun authenticated adalah admin. Karena itu public sign-up wajib dimatikan dan hanya akun pemilik yang dibuat.
- Paket gratis Supabase memiliki batas kapasitas dan trafik; pantau pemakaian Storage.
