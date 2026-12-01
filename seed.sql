-- Seed dari Log_Kerja_2026.xlsx. Jalankan SETELAH schema.sql dan setelah kamu membuat akun (Authentication > Users).

insert into opsi (user_id,jenis,nilai,warna,urutan) values
((select id from auth.users order by created_at limit 1),'kategori','Slide Market Update',null,0),
((select id from auth.users order by created_at limit 1),'kategori','Tarik Data (Request)',null,1),
((select id from auth.users order by created_at limit 1),'kategori','Slide dari Data Request',null,2),
((select id from auth.users order by created_at limit 1),'kategori','Nota Dinas / Undangan',null,3),
((select id from auth.users order by created_at limit 1),'kategori','Monthly Buletin',null,4),
((select id from auth.users order by created_at limit 1),'kategori','Kajian Request Pimpinan',null,5),
((select id from auth.users order by created_at limit 1),'kategori','Kajian Inisiatif Sendiri',null,6),
((select id from auth.users order by created_at limit 1),'kategori','Dashboard Data',null,7),
((select id from auth.users order by created_at limit 1),'kategori','Administrasi (Rekap Output & IKU)',null,8),
((select id from auth.users order by created_at limit 1),'kategori','Rapat/Diskusi',null,9),
((select id from auth.users order by created_at limit 1),'kategori','Ajuin CWS',null,10),
((select id from auth.users order by created_at limit 1),'kategori','Diklat/pelatihan',null,11),
((select id from auth.users order by created_at limit 1),'kategori','DL',null,12),
((select id from auth.users order by created_at limit 1),'kategori','Lainnya',null,13),
((select id from auth.users order by created_at limit 1),'status','Belum mulai',null,0),
((select id from auth.users order by created_at limit 1),'status','Berjalan',null,1),
((select id from auth.users order by created_at limit 1),'status','Tertunda',null,2),
((select id from auth.users order by created_at limit 1),'status','Selesai',null,3),
((select id from auth.users order by created_at limit 1),'format','Excel',null,0),
((select id from auth.users order by created_at limit 1),'format','PPT',null,1),
((select id from auth.users order by created_at limit 1),'format','Word/PDF',null,2),
((select id from auth.users order by created_at limit 1),'format','Dashboard',null,3),
((select id from auth.users order by created_at limit 1),'format','Lainnya',null,4);

insert into libur (user_id,tanggal,keterangan) values
((select id from auth.users order by created_at limit 1),'2026-01-23',null),
((select id from auth.users order by created_at limit 1),'2026-02-08',null),
((select id from auth.users order by created_at limit 1),'2026-03-03',null),
((select id from auth.users order by created_at limit 1),'2026-03-27',null),
((select id from auth.users order by created_at limit 1),'2026-04-06',null),
((select id from auth.users order by created_at limit 1),'2026-04-09',null),
((select id from auth.users order by created_at limit 1),'2026-06-15',null),
((select id from auth.users order by created_at limit 1),'2026-07-07',null),
((select id from auth.users order by created_at limit 1),'2026-07-27',null),
((select id from auth.users order by created_at limit 1),'2026-09-25',null),
((select id from auth.users order by created_at limit 1),'2026-10-29',null),
((select id from auth.users order by created_at limit 1),'2026-11-02',null);

insert into master_iku (user_id,tahun,nama,deskripsi) values
((select id from auth.users order by created_at limit 1),2026,'1a-N - 
Tingkat efektivitas pengendalian risiko keuangan negara',null),
((select id from auth.users order by created_at limit 1),2026,'2a-N - 
Indeks kualitas penyelesaian kajian/rekomendasi insidentil dan permintaan tanggapan/rekomendasi atas permasalahan tertentu terkait pengelolaan data dan kebijakan pembiayaan',null),
((select id from auth.users order by created_at limit 1),2026,'2b-N - 
Indeks dukungan penyusunan bahan publikasi terkait pengelolaan dan monitoring pembiayaan dan risiko','MDB'),
((select id from auth.users order by created_at limit 1),2026,'2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan','Keterangan :
Layanan sesuai standar =
•	Lengkap, sesuai permintaan; dan tepat waktu (sesuai target hari dari pengguna data)

Layanan proaktif =
•	Update berkala tanpa diminta; Visualisasi; dan Analisis Tambahan'),
((select id from auth.users order by created_at limit 1),2026,'3a-N - 
Indeks kualitas penyelesaian dan tindak lanjut kajian pengembangan pengelolaan pembiayaan',null),
((select id from auth.users order by created_at limit 1),2026,'3b-N -
Indeks ketepatan waktu penyelesaian dokumen terkait monitoring dan evaluasi perencanaan dan strategi pembiayaan utang','DPR');

insert into log_harian (user_id,tanggal,kategori,judul,peminta,format_output,link_file,iku,durasi_menit,status,catatan) values
((select id from auth.users order by created_at limit 1),'2026-11-11','Rapat/Diskusi','Rapat Berkala Tim Pengembangan Tools DSC','Tim DSC',null,null,null,null,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-12','DL','Lokakarya Validasi Kajian Strategi Pembiayaan Tematik Melalui SBN dan SBSN','Tim Strategi',null,null,null,null,'Selesai','Pelaksanaan Kegiatan'),
((select id from auth.users order by created_at limit 1),'2026-11-12','Tarik Data (Request)','Update Data Mas Adi','Mas Adi','Excel','https://kemenkeu-my.sharepoint.com/:x:/g/personal/aplia_belina_kemenkeu_go_id/IQD59rTVipFOToBZkUmcKQ9UAXTsfprYnPGZSbsbP7piF8Q?e=94QLiO','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-13','Tarik Data (Request)','Update Data Mas Adi','Mas Adi','Excel','https://kemenkeu-my.sharepoint.com/:x:/g/personal/aplia_belina_kemenkeu_go_id/IQD59rTVipFOToBZkUmcKQ9UAXTsfprYnPGZSbsbP7piF8Q?e=94QLiO','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-13','Monthly Buletin','Update MDB : Input Eksum, dan perbaikan lainnya','-','Word/PDF','https://kemenkeu.sharepoint.com/:b:/r/sites/DSPPTeams/Shared%20Documents/Pokja%20Analisis%20Data%20dan%20Pengembangan%20Model/MDB/November%202026/MDB%20November%202026.pdf?d=w9006fbca3bef431bb824552b9dfcf34a&csf=1&web=1&e=dNnTk2','2b-N - 
Indeks dukungan penyusunan bahan publikasi terkait pengelolaan dan monitoring pembiayaan dan risiko',30,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-13','DL','Lokakarya Validasi Kajian Strategi Pembiayaan Tematik Melalui SBN dan SBSN','Tim Strategi',null,null,null,null,'Selesai','Perjalanan Pulang'),
((select id from auth.users order by created_at limit 1),'2026-11-16','Slide Market Update','Update Slide Katalis (periode 9 - 13 Nov)','PMP','PPT','https://kemenkeu.sharepoint.com/:p:/r/sites/PMP-Dit.SPP/Shared%20Documents/Manajemen%20Pengetahuan/1.%20Sistem%20MP/3.%20Knowledge%20Capture/Binder%20Issues/Folder%20per%20Tim/6.%20Data/11.%20November/Binder%20Data%20-%20update%209%20s.d.%2013%20Nov%202026.pptx?d=w6aeecba60f9248d9b381375a654de7f6&csf=1&web=1&e=94GaPe','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-16','Slide Market Update','Update Slide Market (As of 13 Nov)','-','PPT','https://kemenkeu.sharepoint.com/:p:/r/sites/DSPPTeams/Shared%20Documents/General/Data%20Market/2026/11.%20Nov%20-%2026/Market%20Update%20%5B13%20Nov%2026%5D%20-%20Draft.pptx?d=w138f46601cfd476db59c268d3a3b8a25&csf=1&web=1&e=kW2eyT','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Proaktif'),
((select id from auth.users order by created_at limit 1),'2026-11-16','Tarik Data (Request)','Update Data Mas Adi','Mas Adi','Excel','https://kemenkeu-my.sharepoint.com/:x:/g/personal/aplia_belina_kemenkeu_go_id/IQD59rTVipFOToBZkUmcKQ9UAXTsfprYnPGZSbsbP7piF8Q?e=94QLiO','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-16','Monthly Buletin','Update MDB : ada Perubahan Revisi Target JT, Parikan Pinjaman, Penerbitan SBN','-','Word/PDF','https://kemenkeu.sharepoint.com/:b:/r/sites/DSPPTeams/Shared%20Documents/Pokja%20Analisis%20Data%20dan%20Pengembangan%20Model/MDB/November%202026/MDB%20November%202026.pdf?d=w9006fbca3bef431bb824552b9dfcf34a&csf=1&web=1&e=dNnTk2','2b-N - 
Indeks dukungan penyusunan bahan publikasi terkait pengelolaan dan monitoring pembiayaan dan risiko',30,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-16','Rapat/Diskusi','Rapat Pembahasan Draft Kepdirjen PPR terkait Strategi Pembiayaan Utang (SPU) Tahun 2027','Tim Strategi','Lainnya','https://kemenkeu-my.sharepoint.com/:w:/r/personal/aplia_belina_kemenkeu_go_id/Documents/2026%20-%20DJPPR/Rapat%2016%20Nov%202026.docx?d=w7ed4dcdf2a714a98b3dedd63b5eb8fb6&csf=1&web=1&e=6eCtWa',null,240,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-16','Slide dari Data Request','Bahan Pegangan Diskusi CSIS','Mas Ardhit','PPT','https://kemenkeu-my.sharepoint.com/:p:/g/personal/agustinus_adhityak_kemenkeu_go_id/IQDdAB5aiff4RZTSSuJQinfRAdI9tnpDs28jxD4OqWKRKTg?email=aplia.belina%40kemenkeu.go.id&e=diGUvn','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-16','Lainnya','Input Claim Transport DL 12-13 Nov','Tim Strategi','Lainnya','s.kemenkeu.go.id/TransportBDG1213Nov',null,10,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-16','Lainnya','Isi Form Konfirmasi Kehadiran Acara Alco','Ita','Lainnya','https://forms.cloud.microsoft/r/HK8Vsu9Lqb',null,5,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-17','Tarik Data (Request)','Update Data Mas Adi','Mas Adi','Excel','https://kemenkeu-my.sharepoint.com/:x:/g/personal/aplia_belina_kemenkeu_go_id/IQD59rTVipFOToBZkUmcKQ9UAXTsfprYnPGZSbsbP7piF8Q?e=94QLiO','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-17','Rapat/Diskusi','Market Watch: Menakar Risiko Standalone Market, Efektivitas Reformasi, dan Ketahanan Sektor Keuangan Domestik','DJSPSK',null,null,null,120,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-17','Tarik Data (Request)','Tarik data : ICVS per 20 Oct','Mba Dini','Excel','sent by WA','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',30,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-17','Lainnya','Isi Perjadin DL 12-13 di Satkem',null,null,null,null,5,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-18','Tarik Data (Request)','Update Data Mas Adi','Mas Adi','Excel','https://kemenkeu-my.sharepoint.com/:x:/g/personal/aplia_belina_kemenkeu_go_id/IQD59rTVipFOToBZkUmcKQ9UAXTsfprYnPGZSbsbP7piF8Q?e=94QLiO','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-18','Rapat/Diskusi','Rapat Pembahasan Draft Kepdirjen PPR terkait Strategi Pembiayaan Utang (SPU) Tahun 2027 - Lanjutan','Tim Strategi','Lainnya',null,null,180,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-19','DL',null,'Tim Alco',null,null,null,480,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-20','DL',null,'Tim Alco',null,null,null,480,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-23','Diklat/pelatihan','Training Strategy, Loan Conversion & Hedging',null,null,null,null,480,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-24','Diklat/pelatihan','Training Strategy, Loan Conversion & Hedging',null,null,null,null,480,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-25','Slide Market Update','As of 24 Nov 26',null,'PPT','https://kemenkeu.sharepoint.com/:p:/r/sites/DSPPTeams/Shared%20Documents/General/Data%20Market/2026/11.%20Nov%20-%2026/Market%20Update%20%5B24%20Nov%2026%5D.pptx?d=w74e9294cdae74fb4b12c3e1b6142893a&csf=1&web=1&e=HcRvVY','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Proaktif'),
((select id from auth.users order by created_at limit 1),'2026-11-25','Tarik Data (Request)','Update Data Mas Adi','Mas Adi','Excel','https://kemenkeu-my.sharepoint.com/:x:/g/personal/aplia_belina_kemenkeu_go_id/IQD59rTVipFOToBZkUmcKQ9UAXTsfprYnPGZSbsbP7piF8Q?e=94QLiO','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-25','Diklat/pelatihan','Training Strategy, Loan Conversion & Hedging',null,null,null,null,480,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-26','Diklat/pelatihan','Training Strategy, Loan Conversion & Hedging',null,null,null,null,480,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-27','Diklat/pelatihan','Training Strategy, Loan Conversion & Hedging',null,null,null,null,480,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-27','Rapat/Diskusi','Rapat Pembahasan Asesmen Daya Serap SBN dalam Rangka Pembiayaan APBN Tahun Anggaran 2027','Tim Pendalaman Pasar',null,null,null,120,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-30','Slide Market Update','As of 27 Nov 26',null,'PPT','https://kemenkeu.sharepoint.com/:p:/r/sites/DSPPTeams/Shared%20Documents/General/Data%20Market/2026/11.%20Nov%20-%2026/Market%20Update%20%5B27%20Nov%2026%5D.pptx?d=wed39a21a289448258fb310601573a617&csf=1&web=1&e=4ng07k','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Proaktif'),
((select id from auth.users order by created_at limit 1),'2026-11-30','Slide Market Update','Update Slide Katalis (periode 23- 27 Nov)','PMP','PPT','https://kemenkeu.sharepoint.com/:p:/r/sites/PMP-Dit.SPP/Shared%20Documents/Manajemen%20Pengetahuan/1.%20Sistem%20MP/3.%20Knowledge%20Capture/Binder%20Issues/Folder%20per%20Tim/6.%20Data/11.%20November/Binder%20Data%20-%20update%2023%20s.d.%2027%20Nov%202026.pptx?d=w48b728e80c47484b9e12a2cf5c43e939&csf=1&web=1&e=e4pPpq','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-30','Tarik Data (Request)','Update Data Mas Adi','Mas Adi','Excel','https://kemenkeu-my.sharepoint.com/:x:/g/personal/aplia_belina_kemenkeu_go_id/IQD59rTVipFOToBZkUmcKQ9UAXTsfprYnPGZSbsbP7piF8Q?e=94QLiO','2c-N -
Persentase kualitas layanan pengelolaan dan penyajian data portofolio pembiayaan',15,'Selesai','Layanan Standar'),
((select id from auth.users order by created_at limit 1),'2026-11-30','Rapat/Diskusi','Loan Convertion - WB','Tim Intrument',null,null,null,60,'Selesai',null),
((select id from auth.users order by created_at limit 1),'2026-11-30','Rapat/Diskusi','Diskusi sama Mba Dini - Calculator Loan Convertion','Tim Intrument',null,null,null,60,'Selesai',null);

insert into agenda (user_id,tipe,tanggal,jam,no_undangan,nama,lokasi_link,catatan) values
((select id from auth.users order by created_at limit 1),'meeting','2026-12-02','08:30','UND-238/PR.7/2026','Pertemuan dengan World Bank terkait Local Currency Conversion dan Produk Pinjaman Baru IBRD','Ruang Rapat Portofolio, Gedung Frans Seda Lt. 8','IBRD local currency conversions

Dua produk pinjaman baru IBRD yang berpotensi  melengkapi kebutuhan pembiayaan dan mendukung pengelolaan utang'),
((select id from auth.users order by created_at limit 1),'meeting','2026-12-09','08:00',null,'Workshop Tim Data',null,null);
