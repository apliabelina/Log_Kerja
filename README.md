# Log Kerja

Aplikasi web (Netlify) dengan data di Supabase. Tahun tidak di-hardcode: pilih tahun di pojok kanan atas, tahun baru langsung bisa dipakai.

## Pasang (sekitar 10 menit)

1. **Supabase**: buat project baru. Di *SQL Editor* jalankan `schema.sql`.
2. **Akun**: *Authentication > Users > Add user* (isi email dan kata sandi). Setelah itu matikan pendaftaran publik: *Authentication > Sign In / Providers > Allow new users to sign up = off*.
3. **Data 2026**: di *SQL Editor* jalankan `seed.sql` (harus setelah akun dibuat). Ini memasukkan 35 catatan log, agenda, IKU, dropdown, dan hari libur dari Excel, termasuk link SharePoint apa adanya.
4. **config.js**: isi `url` dan `key` dari *Project Settings > API* (pakai anon public key, jangan service_role).
5. **Netlify**: *Add new site > Deploy manually*, seret folder `logkerja` ke sana. Atau hubungkan ke repo Git, tanpa build command.
6. Buka alamat Netlify, masuk dengan akun tadi.

## Ganti tahun
Tidak ada yang perlu diubah. Pilih tahun di dropdown. Untuk IKU tahun baru: Pengaturan > Salin IKU dari tahun sebelumnya.

## Update fitur Heatmap dan Bank Ide
Kalau `schema.sql` versi lama sudah pernah dijalankan: jalankan lagi `schema.sql` (aman, hanya menambah tabel `bank_ide`), lalu `seed_bank_ide.sql` untuk mengisi ide dari Excel. Setelah itu upload ulang folder ke Netlify.
