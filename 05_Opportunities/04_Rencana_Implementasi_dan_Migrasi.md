# Rencana Implementasi dan Migrasi EduLink Tutor

> **Penyusun:** Indah Khoerunisa (CEO / PO), bersama Muhamad Maulana Riski (Programmer + Database) dan Arron Willard Wijaya (Network)\
> **Tugas:** P15, Fase F TOGAF ADM\
> **Acuan:** Bagian 4.2.2 dan 4.2.3 Laporan Tugas Akhir TOGAF EduLink (Tabel 4.5 sampai 4.8), [Architecture Roadmap](02_Architecture_Roadmap.md), [rencana migrasi data](../02_Data/rencana-migrasi-data.md)

Dokumen ini adalah **rencana** pelaksanaan fase 2 dan fase 3 setelah MVP v1.0. Isinya menjelaskan **kapan** setiap kegiatan dikerjakan, **siapa** yang bertanggung jawab, dan **bagaimana** sistem diterapkan tanpa mengganggu bimbel yang berjalan. Seluruh kegiatan pada dokumen ini belum dilaksanakan dan dimulai setelah roadmap disahkan manajemen pada Januari 2027 (milestone M1).

## Daftar isi

1. [Strategi penerapan](#1-strategi-penerapan)
2. [Asumsi perencanaan](#2-asumsi-perencanaan)
3. [Jadwal kegiatan fase 2](#3-jadwal-kegiatan-fase-2)
4. [Jadwal kegiatan fase 3](#4-jadwal-kegiatan-fase-3)
5. [Tahapan migrasi dan penerapan](#5-tahapan-migrasi-dan-penerapan)
6. [Keputusan go/no-go](#6-keputusan-gono-go)
7. [Risiko dan mitigasi](#7-risiko-dan-mitigasi)
8. [Rencana pemulihan (rollback)](#8-rencana-pemulihan-rollback)
9. [Indikator keberhasilan](#9-indikator-keberhasilan)
10. [Pembagian tanggung jawab](#10-pembagian-tanggung-jawab)

---

## 1. Strategi penerapan

Penerapan memakai pendekatan **bertahap dan hidup berdampingan** (*coexistence*), bukan penggantian sekaligus (*big bang*), dengan empat alasan dari laporan TOGAF:

1. EduManage tidak diganti (prinsip P8), sehingga tidak ada pemindahan sistem lama ke sistem baru.
2. Data yang dipindahkan hanya data master yang dipakai bersama, yaitu tutor, mata pelajaran, dan jadwal dasar, melalui sinkronisasi API.
3. EduLink Tutor melayani publik, sehingga peluncurannya dapat dibatasi lalu diperluas bertahap (prinsip P10).
4. Data nyata baru masuk Production setelah UAT lolos. Sebelumnya, semua pengujian memakai data anonim di Staging (prinsip P4 dan P9).

## 2. Asumsi perencanaan

- Minggu 1 dimulai **1 Februari 2027**. Satu bulan dihitung 4 minggu kerja.
- Pekerjaan dilakukan tim proyek gabungan Divisi TI, Divisi Akademik dan Mutu, Divisi Operasional, dan Divisi Keuangan, didampingi tim pengembang EduLink Tutor.
- Akses uji (*sandbox*) payment gateway, layanan video, dan WhatsApp Business diajukan sejak fase 2 agar siap saat integrasi.
- Kegiatan yang tidak saling bergantung dapat berjalan paralel.

## 3. Jadwal kegiatan fase 2

Fase 2 berlangsung Minggu 1–16 (Februari – Mei 2027) dan menyelesaikan TA1 dan TA2. Kode mengikuti [WBS tiga tingkat](02_Architecture_Roadmap.md#7-wbs-tiga-tingkat) pada roadmap; milestone M2 tercapai saat 2.3.3 selesai dan M3 saat 2.6.2 selesai.

| Kode WBS | Kegiatan | Durasi | Pendahulu | Minggu | Penanggung jawab |
|---|---|:-:|---|:-:|---|
| 2.1.1 | Menetapkan tujuan, lingkup, tim, dan jadwal fase 2 | 2 minggu | Roadmap disahkan | 1–2 | CEO / PO dan Direksi |
| 2.1.2 | Mengkaji kebutuhan integrasi dan menyusun dokumen kebutuhan | 2 minggu | 2.1.1 | 3–4 | SA |
| 2.2.1 | Menyusun data owner, kebijakan privasi, aturan sinkronisasi, SOP verifikasi, skema komisi, kebijakan rating (WP1) | 3 minggu | 2.1.2 | 4–6 | CEO / PO dengan divisi terkait |
| 2.2.2 | Mengesahkan kebijakan oleh manajemen | 1 minggu | 2.2.1 | 7 | Direksi |
| 2.3.1 | Merancang infrastruktur cloud, keamanan, dan lingkungan (WP2) | 1 minggu | 2.1.2 | 5 | Network |
| 2.3.2 | Menyiapkan Development dan Staging di cloud | 2 minggu | 2.3.1 | 6–7 | Network |
| 2.3.3 | Mengonfigurasi VPN cloud ke server EduManage | 1 minggu | 2.3.2 | 8 | Network dan Divisi TI |
| 2.4.1 | Membangun Identity Provider dan SSO (WP3) | 5 minggu | 2.3.2, 2.5.1 | 9–13 | Programmer + Database dan Network |
| 2.5.1 | Merancang integrasi EduLink Tutor dengan EduManage | 2 minggu | 2.1.2 | 7–8 | SA dan Programmer + Database |
| 2.5.2 | Memfinalisasi spesifikasi API (OpenAPI) | 2 minggu | 2.5.1 | 9–10 | Programmer + Database |
| 2.5.3 | Membangun API Gateway (WP4) | 3 minggu | 2.5.2 | 11–13 | Programmer + Database |
| 2.5.4 | Membangun adapter EduManage (MD14) | 3 minggu | 2.5.3, 2.3.3, 2.2.2 | 14–16 | Programmer + Database dan Divisi TI |
| 2.6.1 | Membersihkan dan menstandarkan data master di EduManage | 4 minggu | 2.2.2 | 8–11 | Divisi Operasional |
| 2.6.2 | Uji integrasi SSO dan sinkronisasi di Staging (*stub*), penerimaan TA2 | 1 minggu | 2.4.1, 2.5.4 | 16 | QA dan Divisi TI |

Jalur kritis fase 2: 2.1.1 → 2.1.2 → 2.5.1 → 2.5.2 → 2.5.3 → 2.5.4 → 2.6.2.

## 4. Jadwal kegiatan fase 3

Fase 3 berlangsung Minggu 18–44 (Juni – awal Desember 2027), dengan sisa Desember 2027 sebagai cadangan waktu. Milestone M4 sampai M10 ditandai pada aktivitas 3.2.2, 3.3.2, 3.5.3, 3.6.1, 3.6.3, 3.6.4, dan 3.6.6.

| Kode WBS | Kegiatan | Durasi | Pendahulu | Minggu | Penanggung jawab |
|---|---|:-:|---|:-:|---|
| 3.1.1 | Menyesuaikan MVP agar memakai SSO dan API Gateway | 6 minggu | TA2 | 18–23 | Programmer + Database |
| 3.1.2 | Sinkronisasi awal data anonim ke Staging | 2 minggu | TA2 | 18–19 | Programmer + Database |
| 3.2.1 | Integrasi video pembelajaran (A11) dan notifikasi WhatsApp (A10) | 4 minggu | TA2 | 20–23 | Programmer + Database |
| 3.2.2 | Uji fitur dan integrasi alur T1, T2, T4, T5; penerimaan TA3 | 1 minggu | 3.1.1, 3.2.1 | 24 | QA |
| 3.3.1 | Integrasi payment gateway, komisi, dan pencairan dana otomatis (WP6) | 5 minggu | 3.2.2 | 25–29 | Programmer + Database |
| 3.3.2 | Uji pembayaran di sandbox; penerimaan TA4 | 2 minggu | 3.3.1 | 30–31 | QA dan Divisi Keuangan |
| 3.4.1 | Membangun data mart dan dasbor terpadu (WP8) | 5 minggu | 3.2.2 | 25–29 | Programmer + Database |
| 3.4.2 | Menyiapkan Production: server, basis data, jaringan, WAF, TLS | 4 minggu | 3.2.2 | 25–28 | Network |
| 3.4.3 | Mengonfigurasi backup, pemulihan, dan monitoring Production | 2 minggu | 3.4.2 | 29–30 | Network |
| 3.4.4 | Load Balancer dan penskalaan otomatis (opsional, bila uji performa menunjukkan perlu) | 2 minggu | 3.5.1 | 34–35 | Network |
| 3.5.1 | Uji keamanan dan performa | 2 minggu | 3.4.3, 3.3.2 | 32–33 | Network dan QA |
| 3.5.2 | Menyusun panduan pengguna | 2 minggu | 3.3.2 | 32–33 | SA |
| 3.5.3 | User Acceptance Testing alur T1–T6 oleh divisi mitra | 2 minggu | 3.3.2, 3.4.1 | 32–33 | SA dan seluruh divisi |
| 3.5.4 | Perbaikan hasil pengujian | 1 minggu | 3.5.1, 3.5.3 | 34 | Programmer + Database |
| 3.5.5 | Pelatihan admin dan staf | 2 minggu | 3.5.2, 3.5.3 | 34–35 | SA dan CEO / PO |
| 3.6.1 | Sinkronisasi final data dan konfigurasi akhir Production; keputusan go/no-go | 1 minggu | 3.5.4, 3.4.3 | 35 | Divisi TI dan Divisi Operasional |
| 3.6.2 | Pilot internal: tutor internal dan kelompok kecil orang tua | 2 minggu | 3.6.1, 3.5.5 | 36–37 | Divisi Akademik dan Operasional |
| 3.6.3 | Pilot tutor eksternal terbatas | 2 minggu | 3.6.2 | 38–39 | Divisi Akademik dan Mutu |
| 3.6.4 | Peluncuran publik bertahap, dimulai dari Kota Jambi | 2 minggu | 3.6.3 | 40–41 | Manajemen, Pemasaran dan CS |
| 3.6.5 | Evaluasi KPI dan perbaikan | 2 minggu | 3.6.4 | 42–43 | CEO / PO dan Direksi |
| 3.6.6 | Serah terima sistem dan penutupan proyek | 1 minggu | 3.6.5 | 44 | CEO / PO |

Jalur kritis fase 3: 3.1.1 → 3.2.2 → 3.3.1 → 3.3.2 → 3.5.3 → 3.5.4 → 3.6.1 → 3.6.2 → 3.6.3 → 3.6.4 → 3.6.5 → 3.6.6.

## 5. Tahapan migrasi dan penerapan

| Langkah | Kegiatan | Kode WBS dan waktu | Penanggung jawab | Syarat lanjut |
|:-:|---|---|---|---|
| 1 | Persiapan data: membersihkan data tutor, mata pelajaran, dan jadwal di EduManage | 2.6.1 · Mar–Apr 2027 | Divisi Operasional dan Divisi TI | Data bebas duplikat, pemilik data jelas |
| 2 | Sinkronisasi awal data anonim ke Staging | 3.1.2 · Jun 2027 | Programmer + Database | Jumlah baris sesuai sumber |
| 3 | UAT dan perbaikan hasil uji | 3.5.3, 3.5.4 · Sep 2027 | Semua divisi terkait | Skenario uji lolos, tidak ada cacat kritis |
| 4 | Sinkronisasi final dan konfigurasi akhir Production | 3.6.1 · Sep–Okt 2027 | Divisi TI dan Divisi Operasional | Data Production sama dengan EduManage; keputusan go disetujui |
| 5 | Pilot internal | 3.6.2 · Okt 2027 | Divisi Akademik dan Operasional | Pesanan, pembayaran, dan sinkronisasi berjalan benar |
| 6 | Pilot tutor eksternal | 3.6.3 · Okt 2027 | Divisi Akademik dan Mutu | Verifikasi dan pencairan dana berjalan |
| 7 | Peluncuran publik bertahap mulai Kota Jambi | 3.6.4 · Nov 2027 | Manajemen, Pemasaran dan CS | Indikator kinerja tercapai |
| 8 | Evaluasi dan serah terima | 3.6.5, 3.6.6 · Nov–Des 2027 | Manajemen dan Divisi TI | Hasil evaluasi disetujui manajemen |

Pilot dan peluncuran masing-masing hanya dua minggu, sehingga syarat lanjut diperiksa setiap minggu. Bila syarat belum terpenuhi, langkah diperpanjang dan cadangan waktu Desember 2027 dipakai.

Rincian pemetaan data lama ke tabel EduLink Tutor ada pada [rencana migrasi data](../02_Data/rencana-migrasi-data.md).

## 6. Keputusan go/no-go

Keputusan diambil Direksi pada langkah 4, sebelum data nyata masuk Production.

| No | Pemeriksaan | Bukti |
|:-:|---|---|
| 1 | UAT lolos dan tidak ada cacat kritis terbuka | Laporan UAT |
| 2 | Pembayaran, komisi, dan pencairan lolos uji sandbox | Laporan uji TA4 |
| 3 | Backup dan restore Production sudah diuji | Laporan simulasi pemulihan |
| 4 | Data Production sama dengan EduManage | Laporan sinkronisasi final |
| 5 | Admin dan staf sudah dilatih; panduan pengguna tersedia | Daftar hadir pelatihan, panduan |
| 6 | Kebijakan privasi, syarat dan ketentuan, dan SOP verifikasi sudah disahkan | Dokumen kebijakan |

## 7. Risiko dan mitigasi

| Risiko | Dampak | Mitigasi |
|---|---|---|
| Data tutor atau jadwal di EduManage tidak konsisten | Data ganda atau salah tampil | Pembersihan data (langkah 1), data owner dan aturan sinkronisasi (WP1) |
| EduManage tidak tersedia saat transaksi | Transaksi tertunda | Antrean dan pengiriman ulang di API Gateway |
| Penyesuaian MVP ke SSO dan API Gateway lebih lama dari rencana | TA3 dan seluruh jalur kritis mundur | Pisahkan layanan inti A6 secara bertahap per modul; uji otomatis tetap dijalankan setiap perubahan |
| Kebocoran data anak dan transaksi | Pelanggaran perlindungan data pribadi | Data anonim di Development dan Staging, enkripsi, hak akses per peran |
| Pembayaran gagal atau selisih rekonsiliasi | Kerugian keuangan | Uji sandbox, verifikasi tanda tangan webhook, rekonsiliasi oleh Divisi Keuangan |
| Tutor atau pengguna belum siap | Adopsi rendah | Pelatihan, panduan, dan pilot terbatas |
| Kinerja menurun saat trafik naik | Layanan lambat | Uji performa, monitoring, Load Balancer bila perlu |
| Akses pihak ketiga terlambat | Integrasi pembayaran tertunda | Pengajuan sandbox sejak fase 2 |

## 8. Rencana pemulihan (rollback)

- Setiap rilis dipromosikan berurutan Development → Staging → Production dan diberi tag versi.
- Sebelum setiap rilis ke Production, basis data dibackup. Bila muncul masalah kritis, versi sebelumnya dipulihkan dari tag terakhir dan basis data dari backup sebelum rilis.
- Pendaftaran dan pemesanan publik dapat dijeda tanpa memengaruhi bimbel fisik, karena EduManage tetap berjalan mandiri.
- Prosedur backup dan restore yang sudah diuji pada MVP ([backup dan restore](../02_Data/backup-dan-restore.md)) dipakai ulang dan diuji kembali di Production sebelum pilot.

## 9. Indikator keberhasilan

| Indikator | Target awal | Mulai diukur |
|---|---|---|
| Tutor terverifikasi | Minimal 30 | Pilot internal |
| Pesanan dibayar per bulan | Minimal 20 | Pilot internal |
| Pembayaran digital berhasil | Minimal 90% | Pilot internal |
| Selisih rekonsiliasi pembayaran | 0 | Pilot internal |
| Waktu sinkronisasi data ke EduManage | Maksimal 5 menit | Sinkronisasi final |
| Skor SUS | Minimal 68 | UAT |

Target ini usulan dan disahkan manajemen pada aktivitas WBS 2.2.2. Setelah peluncuran, pemantauan berlanjut melalui [pengelolaan perubahan](../06_Governance/Change_Management.md).

## 10. Pembagian tanggung jawab

| Pihak | Tanggung jawab utama |
|---|---|
| Direksi / Manajemen | Mengesahkan roadmap, kebijakan, dan keputusan go/no-go |
| CEO / PO tim | Memimpin proyek, mengelola CR, melaporkan kemajuan setiap transition architecture |
| SA / UI-UX | Kebutuhan integrasi, panduan pengguna, UAT, pelatihan |
| Programmer + Database | SSO, API Gateway, adapter, penyesuaian MVP, pembayaran, data mart, migrasi data |
| Network | Lingkungan cloud, VPN, Production, keamanan, backup, monitoring |
| QA | Uji integrasi, uji sandbox, uji keamanan, penerimaan TA |
| Divisi TI mitra | Akses EduManage, VPN, pengelolaan Production setelah serah terima |
| Divisi Operasional | Kebersihan data EduManage, pilot internal |
| Divisi Akademik dan Mutu | SOP verifikasi, pilot tutor eksternal |
| Divisi Keuangan | Skema komisi, rekonsiliasi pembayaran |
| Divisi Pemasaran dan CS | Peluncuran publik, penanganan keluhan |
