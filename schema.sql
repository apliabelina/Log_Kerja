-- Log Kerja: skema Supabase. Jalankan sekali di SQL Editor.
-- Semua data diberi user_id dan dilindungi RLS, jadi hanya akunmu yang bisa baca/tulis.
-- Tidak ada kolom tahun yang di-hardcode: tahun/kuartal/bulan dihitung dari tanggal.

create table if not exists log_harian (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  tanggal date not null,
  kategori text,
  judul text,
  peminta text,
  format_output text,
  link_file text,            -- link SharePoint/Drive disimpan apa adanya; akses file kamu atur sendiri
  iku text,
  durasi_menit int,
  status text default 'Selesai',
  catatan text,
  tahun int generated always as (extract(year from tanggal)::int) stored,
  bulan int generated always as (extract(month from tanggal)::int) stored,
  kuartal int generated always as ((extract(month from tanggal)::int + 2) / 3) stored,
  created_at timestamptz default now()
);
create index if not exists log_harian_idx on log_harian (user_id, tahun, bulan);

create table if not exists agenda (        -- gabungan meeting dan deadline tugas
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  tipe text not null check (tipe in ('meeting','deadline')),
  tanggal date not null,
  jam time,
  no_undangan text,
  nama text not null,
  lokasi_link text,
  prioritas text,
  status text,
  catatan text,
  created_at timestamptz default now()
);
create index if not exists agenda_idx on agenda (user_id, tanggal);

create table if not exists master_iku (    -- IKU per tahun, karena daftar IKU bisa berubah tiap tahun
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  tahun int not null,
  nama text not null,
  deskripsi text,
  target numeric,
  satuan text,
  catatan text
);

create table if not exists opsi (          -- isi dropdown: kategori, status, format
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  jenis text not null check (jenis in ('kategori','status','format')),
  nilai text not null,
  warna text,
  urutan int default 0
);

create table if not exists libur (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  tanggal date not null,
  keterangan text
);

create table if not exists bank_ide (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  urutan bigint generated always as identity,
  jenis text,
  ide text not null,
  manfaat text,
  masalah text,
  bahan text,
  metodologi text,
  status text default 'Ide'
);

do $$
declare t text;
begin
  foreach t in array array['log_harian','agenda','master_iku','opsi','libur','bank_ide'] loop
    execute format('alter table %I enable row level security', t);
    execute format('drop policy if exists "milik sendiri" on %I', t);
    execute format('create policy "milik sendiri" on %I for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid())', t);
  end loop;
end $$;
