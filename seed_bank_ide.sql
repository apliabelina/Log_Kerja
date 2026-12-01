-- Isi awal Bank Ide dari sheet Next Project. Jalankan setelah schema.sql terbaru.
insert into bank_ide (user_id,jenis,ide,manfaat,masalah,bahan,metodologi) values
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Evaluasi akurasi model/proyeksi (backtesting) periode 2026 vs realisasi','Menunjukkan kualitas model, dasar perbaikan metode',null,'Proyeksi historis & realisasi',null),
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Analisis skenario & sensitivitas (dasar, optimis, pesimis) untuk indikator utama','Memberi pimpinan rentang keputusan, bukan satu angka',null,'Asumsi indikator, model yang ada',null),
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Early warning / indeks tekanan dari gabungan indikator market','Sinyal dini yang bisa dipantau rutin di dashboard',null,'Seri harian/mingguan indikator pasar',null),
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Event study: dampak peristiwa/kebijakan besar terhadap indikator market','Pelajaran untuk respons kejadian serupa',null,'Data historis sekitar tanggal event',null),
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Benchmark dengan negara/entitas pembanding','Posisi relatif & ruang perbaikan',null,'Data publik pembanding',null),
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Analisis korelasi/lead-lag antar indikator yang sering dipakai di market update','Meningkatkan kualitas narasi market update',null,'Seri waktu indikator',null),
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Analisis pola request: topik/indikator apa yang paling sering diminta','Dasar prioritas dashboard & paket data standar',null,'Kolom Peminta & Pekerjaan di Log_Harian (data otomatis terkumpul)',null),
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Kajian kualitas data: konsistensi, keterlambatan, anomali antar sumber','Mengurangi koreksi ulang, memperkuat kredibilitas angka',null,'Data dari beberapa sumber yang sama-sama dipakai',null),
((select id from auth.users order by created_at limit 1),'Kajian inisiatif','Outlook tematik tahunan / tinjauan semesteran','Produk andalan tim; bisa jadi bahan buletin',null,'Rangkuman kajian & market update setahun',null),
((select id from auth.users order by created_at limit 1),'Dashboard','Market monitor: indikator inti, perubahan harian/mingguan, sparkline, alert ambang batas','Menggantikan sebagian besar slide market update manual',null,'5-10 indikator inti & sumber data harian',null),
((select id from auth.users order by created_at limit 1),'Dashboard','Pusat data self-service: pengguna memilih indikator dan periode lalu unduh','Mengurangi request tarik data berulang',null,'Katalog indikator & dataset bersih',null),
((select id from auth.users order by created_at limit 1),'Dashboard','Monitor model: akurasi proyeksi, drift, tanggal update terakhir','Menjaga kualitas model & transparansi',null,'Hasil model & realisasi',null),
((select id from auth.users order by created_at limit 1),'Dashboard','Pemantauan IKU: capaian vs target per kuartal','Pelaporan IKU instan',null,'Target IKU & log output',null),
((select id from auth.users order by created_at limit 1),'Dashboard','Pelacak request: jumlah, waktu penyelesaian, peminta, topik','Bukti beban kerja dan dasar penyederhanaan',null,'Log_Harian',null),
((select id from auth.users order by created_at limit 1),'Dashboard','Debt Portfolio Risk Dashboard dengan Forward-Looking Risk Indicator

Membangun Dashboard analisis Sensitivitas Debt Portofolio berdasarkan skenario:
- Rupiah melemah 5%, 10%, dan 15%.
- BI Rate meningkat 25–100 bps.
- Yield SBN meningkat 50–100 bps.
- Suku bunga pinjaman floating meningkat.
- Perubahan komposisi pembiayaan.',null,'Monitoring rasio utang dan risiko portofolio selama ini cenderung melihat kondisi aktual. Bagaimana jika kita bisa mengestimasi perubahan risiko portofolio akibat perubahan pasar?

Menghasilkan proyeksi kondisi risiko portofolio ke depan dan mengidentifikasi indikator yang paling sensitif terhadap shock.',null,'Metodologi:
- Stress Testing.
- Monte Carlo.
- Scenario Simulation.
- Sensitivity Analysis'),
((select id from auth.users order by created_at limit 1),'Kajian/Dashboard','SBN Market Stress Index dan Early Warning System
Tindak Lanjut dari Kajian Dekomposisi Yield (UI) atau analisis ulang variable yang mau dimasukin apa aja

Membangun composite index yang terdiri dari empat kelompok:
Global risk : 	VIX, DXY, UST volatility
Sovereign risk : 	CDS, EMBI spread
Domestic macro : 	USDIDR volatility, inflasi, BI Rate
SBN market :	Yield volatility, foreign outflow, auction BTC

Kemudian melakukan normalisasi dan pembobotan indikator.',null,'Bagaimana mengidentifikasi peningkatan tekanan pasar SBN sebelum tekanan tersebut berdampak signifikan terhadap biaya pembiayaan pemerintah?

Contoh output:',null,'Metodologi:
- Z-score Normalization.
- Principal Component Analysis (PCA).
- Logistic Regression.
- Regime Classification.
- Backtesting.'),
((select id from auth.users order by created_at limit 1),'Dashboard','Launchpad Bloomberg',null,null,null,null),
((select id from auth.users order by created_at limit 1),'Bank Data','List Ticker yang biasa di minta',null,null,null,null),
((select id from auth.users order by created_at limit 1),'Calculator Swap/Convertion','Template excel perhitungan (Cap & Potensi penghematan)',null,null,null,null),
((select id from auth.users order by created_at limit 1),null,'Kertas kerja Risiko AKN 2027',null,null,null,null),
((select id from auth.users order by created_at limit 1),null,'Rencana IKU 2027',null,null,null,null),
((select id from auth.users order by created_at limit 1),null,'Template Market Update 2027 (Excel & PPT)',null,null,null,null),
((select id from auth.users order by created_at limit 1),null,'List Data yang mau dikumpulin dan di maintance',null,null,null,null);
