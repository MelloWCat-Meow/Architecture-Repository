# Architecture Roadmap EduLink Tutor

> **Penyusun:** Indah Khoerunisa (CEO / PO)\
> **Tugas:** P15, Fase E–F TOGAF ADM\
> **Acuan:** Bagian 4.1 dan 4.2 Laporan Tugas Akhir TOGAF EduLink (Tabel 4.2 sampai 4.4), [gap analysis per domain](01_Gap_Analysis_per_Domain.md)

Architecture Roadmap (peta jalan arsitektur) menjelaskan **apa yang dibangun pada setiap fase** sampai arsitektur target EduLink Tutor beroperasi. Roadmap ini menyesuaikan lima tahap pada laporan TOGAF dengan kondisi setelah MVP dibangun: marketplace inti yang pada laporan berada di Tahap 3 sudah dipercepat menjadi MVP, sehingga sisa pekerjaan dibagi menjadi **fase 2** dan **fase 3**.

Jadwal rinci, langkah migrasi, risiko, dan rencana pemulihan ada pada [Rencana Implementasi dan Migrasi](04_Rencana_Implementasi_dan_Migrasi.md).

## Daftar isi

1. [Ringkasan roadmap](#1-ringkasan-roadmap)
2. [Dasar penyusunan](#2-dasar-penyusunan)
3. [Paket kerja](#3-paket-kerja)
4. [Rincian setiap fase](#4-rincian-setiap-fase)
5. [Kriteria penerimaan transition architecture](#5-kriteria-penerimaan-transition-architecture)
6. [Milestone](#6-milestone)
7. [WBS tiga tingkat](#7-wbs-tiga-tingkat)
8. [Linimasa](#8-linimasa)
9. [Penutupan gap](#9-penutupan-gap)

---

## 1. Ringkasan roadmap

| Fase | Periode | Fokus | Paket kerja | Transition architecture |
|---|---|---|---|---|
| **MVP (v1.0)** | Desember 2026 – Januari 2027 | Marketplace inti: registrasi, verifikasi tutor, pencarian, pemesanan, rating, keluhan; pembayaran simulasi tanpa uang asli; kode promo pesanan pertama (CR-001) | Sebagian WP5, WP7, WP2 | **TA-MVP:** alur T1, T2, T4, dan T5 berjalan di staging Railway tanpa pembayaran nyata |
| **Fase 2: Tata kelola, identitas, dan integrasi** | Februari – Mei 2027 | Kebijakan data, lingkungan Development/Staging dengan VPN, SSO, API Gateway dan adapter EduManage | WP1, WP2, WP3, WP4 | **TA2:** login SSO dan sinkronisasi data dari EduManage berjalan di Staging |
| **Fase 3: Transaksi nyata, pelaporan, dan peluncuran** | Juni – Desember 2027 | Penyesuaian MVP ke SSO dan API Gateway, payment gateway, video pembelajaran, notifikasi WhatsApp, dasbor terpadu, Production, UAT, pilot, peluncuran | Sisa WP5 dan WP7, WP6, WP8, WP9 | **TA3, TA4, lalu arsitektur target beroperasi** |

**Baseline (kondisi awal):** EduManage hanya dipakai internal bimbel; pemesanan tutor melalui admin; belum ada layanan publik.\
**Target:** EduLink Tutor melayani orang tua, siswa, dan tutor secara online, terhubung ke EduManage melalui API Gateway, dengan login terpusat, pembayaran digital, dan laporan terpadu.

## 2. Dasar penyusunan

Urutan fase mengikuti empat pertimbangan pada Bagian 4.2.1 laporan TOGAF.

1. **Kebijakan dan lingkungan lebih dulu.** S1 (kebijakan dan tata kelola) dan S2 (lingkungan Development dan Staging) adalah *quick win* berprioritas tinggi dan menjadi syarat tahap lain.
2. **Identitas dan integrasi sebelum aplikasi diperluas.** Semua aplikasi akan memakai SSO (S3) dan seluruh pertukaran data dengan EduManage melalui API Gateway (S4). S4 punya skor kemudahan terendah (2), sehingga diberi waktu terpanjang pada fase 2.
3. **Fitur inti sebelum pembayaran.** Pembayaran nyata (S7) bermanfaat tinggi tetapi menyangkut uang, sehingga baru dikerjakan setelah pemesanan stabil.
4. **Pelaporan dan Production paralel dengan pembayaran.** S11 dan lingkungan Production tidak bergantung pada pembayaran tetapi dibutuhkan sebelum UAT.

Perbedaan dengan laporan hanya pada urutan Tahap 3: marketplace inti (S5, S6, S8) sudah dibangun sebagai MVP agar mitra dapat menilai nilai bisnisnya lebih awal. Konsekuensinya, pada fase 3 MVP perlu **disesuaikan** agar memakai SSO dan API Gateway yang dibangun pada fase 2.

## 3. Paket kerja

Paket kerja mengikuti Tabel 4.3 laporan TOGAF. Kolom terakhir menunjukkan posisinya pada roadmap ini.

| WP | Paket kerja | Solusi | Gap | Cakupan utama | Fase |
|:-:|---|---|---|---|---|
| WP1 | Kebijakan dan tata kelola | S1 | G2, G4, G5, G7 | Data owner, kebijakan privasi, aturan sinkronisasi, SOP verifikasi tutor, skema komisi, kebijakan rating | Fase 2 |
| WP2 | Infrastruktur cloud: Development, Staging, VPN | S2 (awal) | G12, G13 | VPC terpisah dari EduManage, lingkungan Development dan Staging, VPN ke server on-premise | MVP (staging Railway), dilengkapi fase 2 |
| WP3 | Identity Provider dan SSO | S3 | G9 | A8 (OAuth 2.0/OIDC) untuk aplikasi orang tua, tutor, dan admin | Fase 2 |
| WP4 | API Gateway dan adapter EduManage | S4 | G8, G11 | A7, adapter EduManage (MD14), spesifikasi OpenAPI, uji integrasi di Staging | Fase 2 |
| WP5 | Layanan tutor, pencarian, dan pemesanan | S5, S6 | G1, G2, G10 | Aplikasi orang tua/siswa, tutor, portal admin, layanan inti A6 (MD02–MD06) | MVP, disesuaikan fase 3 |
| WP6 | Pembayaran, komisi, dan pencairan dana | S7 | G3 | Payment gateway A9, komisi, pencairan dana otomatis (MD07–MD09) | Fase 3 |
| WP7 | Pembelajaran online, rating, dan notifikasi | S8, S9, S10 | G4, G5, G10 | Rating, ulasan, keluhan (sudah di MVP); video pembelajaran A11 dan notifikasi WhatsApp A10 | MVP dan fase 3 |
| WP8 | Pelaporan dan lingkungan Production | S11, S2 (Production), S12 (opsional) | G6, G12, G13 | Data mart dan dasbor A12 (MD15), Production dengan backup dan monitoring, Load Balancer bila perlu | Fase 3 |
| WP9 | Pengujian, pelatihan, pilot, peluncuran | Semua | Semua | UAT, pelatihan, sinkronisasi final, pilot, peluncuran bertahap, evaluasi, serah terima | Fase 3 |

## 4. Rincian setiap fase

### 4.1 MVP (v1.0): Desember 2026 – Januari 2027

| Unsur | Isi |
|---|---|
| Tujuan | Membuktikan alur marketplace inti dan nilai bisnisnya kepada mitra |
| Lingkup yang selesai | Registrasi dan login per peran, pendaftaran dan verifikasi tutor, profil dan jadwal tutor, pencarian dengan filter, pemesanan dan persetujuan tutor, jadwal ulang, rating dan keluhan, komisi, pembayaran simulasi lewat halaman konfirmasi (webhook HMAC tersedia untuk gateway nyata), kode promo pesanan pertama (CR-001), pencairan dana yang dicatat manual oleh admin |
| Lingkungan | Satu aplikasi Laravel (monolit modular) dan MySQL di Railway; HTTPS; backup harian |
| Belum termasuk | SSO, integrasi EduManage, payment gateway nyata, pencairan otomatis, video pembelajaran, notifikasi WhatsApp, dasbor terpadu |
| Keputusan pendukung | [ADR-001](../06_Governance/ADR-001_Tech_Stack.md), [ADR-002](../06_Governance/ADR-002_Aturan_Data_di_Basis_Data.md) |
| Kegiatan Januari 2027 | Validasi rancangan bersama manajemen dan Divisi TI (saran 5.2 laporan TOGAF), pengesahan roadmap, penetapan tim proyek fase 2 |

### 4.2 Fase 2: Februari – Mei 2027 (16 minggu)

| Unsur | Isi |
|---|---|
| Tujuan | Menyiapkan fondasi agar EduLink Tutor dapat terhubung dengan EduManage secara aman |
| Kegiatan utama | Pengesahan kebijakan data, privasi, SOP verifikasi, komisi, dan rating (WP1); lingkungan Development dan Staging di cloud dengan VPN ke server on-premise (WP2); Identity Provider dan SSO (WP3); API Gateway, adapter EduManage, dan spesifikasi OpenAPI (WP4); pembersihan data master di EduManage |
| Hasil | TA2: login SSO dan sinkronisasi data tutor, mata pelajaran, dan jadwal dari EduManage berjalan di Staging menggunakan *stub* |
| Pihak mitra yang terlibat | Direksi (pengesahan kebijakan), Divisi TI (VPN, API), Divisi Operasional (data EduManage), Divisi Akademik dan Mutu (SOP verifikasi), Divisi Keuangan (skema komisi) |

### 4.3 Fase 3: Juni – Desember 2027 (sekitar 30 minggu)

| Unsur | Isi |
|---|---|
| Tujuan | Menjalankan transaksi nyata, melengkapi layanan, lalu meluncurkan ke publik secara bertahap |
| Kegiatan utama | Penyesuaian MVP agar memakai SSO dan API Gateway; sinkronisasi awal data anonim; video pembelajaran A11 dan notifikasi WhatsApp A10; payment gateway, komisi, dan pencairan dana otomatis (WP6); data mart dan dasbor terpadu serta lingkungan Production (WP8); UAT, pelatihan, pilot internal, pilot tutor eksternal, peluncuran bertahap dimulai dari Kota Jambi, evaluasi, dan serah terima (WP9) |
| Hasil | TA3 (marketplace terhubung SSO dan EduManage), TA4 (pembayaran dan pelaporan siap, Production siap), lalu arsitektur target beroperasi |
| Cadangan waktu | Desember 2027 disediakan sebagai cadangan, karena jalur kritis pada laporan TOGAF hampir tidak memiliki *float* |

## 5. Kriteria penerimaan transition architecture

| Transition architecture | Kriteria penerimaan | Diputuskan oleh |
|---|---|---|
| TA-MVP | Alur T1, T2, T4, T5 lolos pengujian black-box; skor SUS rata-rata minimal 68; restore backup terbukti; tidak ada cacat kritis terbuka | CEO / PO bersama mitra |
| TA1 (awal fase 2) | Kebijakan data, komisi, SOP verifikasi, dan kebijakan rating disahkan manajemen; Development dan Staging dapat diakses tim dan terhubung ke on-premise melalui VPN | Direksi |
| TA2 (akhir fase 2) | Login SSO berhasil dari aplikasi orang tua, tutor, dan admin; sinkronisasi data tutor, mata pelajaran, dan jadwal dari EduManage berjalan di Staging | Direksi dan Divisi TI |
| TA3 (fase 3) | Alur T1, T2, T4, T5 berjalan memakai SSO dan API Gateway di Staging; video pembelajaran dan notifikasi WhatsApp berfungsi | Divisi TI dan Divisi Operasional |
| TA4 (fase 3) | Pembayaran, komisi, dan pencairan lolos uji di sandbox; dasbor terpadu berjalan; Production siap dengan backup dan monitoring | Direksi, Divisi Keuangan, Divisi TI |
| Arsitektur target | UAT lolos; pilot dan peluncuran bertahap berjalan; hasil evaluasi KPI disetujui manajemen | Direksi |

## 6. Milestone

Milestone (titik pencapaian) adalah titik pemeriksaan pada roadmap. Setiap milestone punya kriteria yang harus terpenuhi sebelum pekerjaan berikutnya dimulai. Tanggal setelah MVP adalah rencana, dihitung dari Minggu 1 fase 2 pada **1 Februari 2027**.

| Kode | Milestone | Rencana tanggal | Kriteria tercapai | Kode WBS penutup | Disetujui oleh |
|:-:|---|---|---|:-:|---|
| M0 | Rilis v1.0 dan Demo Day | 15 Desember 2026 (P16) | Tag v1.0 dan changelog di repositori; demo langsung dari staging; Architecture Repository lengkap | 1.2.3 | Panel dosen dan CEO / PO |
| M1 | Roadmap disahkan | 29 Januari 2027 | Rancangan arsitektur divalidasi manajemen dan Divisi TI; tim proyek fase 2 ditetapkan | 1.3.2 | Direksi |
| M2 | TA1: kebijakan dan lingkungan siap | 26 Maret 2027 (Minggu 8) | Kebijakan data, komisi, SOP verifikasi, dan rating disahkan; Development dan Staging terhubung VPN | 2.3.3 | Direksi dan Divisi TI |
| M3 | TA2: identitas dan integrasi berjalan | 21 Mei 2027 (Minggu 16) | Login SSO dari tiga peran berhasil; sinkronisasi data master dari EduManage berjalan di Staging | 2.6.2 | Direksi dan Divisi TI |
| M4 | TA3: marketplace terhubung | 16 Juli 2027 (Minggu 24) | Alur T1, T2, T4, T5 berjalan memakai SSO dan API Gateway; video dan notifikasi WhatsApp berfungsi | 3.2.2 | Divisi TI dan Divisi Operasional |
| M5 | TA4: pembayaran dan pelaporan siap | 3 September 2027 (Minggu 31) | Pembayaran, komisi, pencairan lolos uji sandbox; dasbor berjalan; Production siap dengan backup dan monitoring | 3.3.2 | Direksi, Divisi Keuangan, Divisi TI |
| M6 | UAT lolos | 17 September 2027 (Minggu 33) | Skenario T1–T6 lolos; tidak ada cacat kritis terbuka; skor SUS minimal 68 | 3.5.3 | Seluruh divisi terkait |
| M7 | Keputusan go | 1 Oktober 2027 (Minggu 35) | Seluruh pemeriksaan go/no-go terpenuhi; data Production sama dengan EduManage | 3.6.1 | Direksi |
| M8 | Pilot selesai | 29 Oktober 2027 (Minggu 39) | Pilot internal dan pilot tutor eksternal berjalan tanpa cacat kritis; verifikasi dan pencairan berjalan | 3.6.3 | Divisi Akademik dan Operasional |
| M9 | Peluncuran publik dimulai | 1 November 2027 (Minggu 40) | Pencarian dan pemesanan dibuka untuk umum di Kota Jambi | 3.6.4 | Manajemen |
| M10 | Arsitektur target beroperasi | 3 Desember 2027 (Minggu 44) | Evaluasi KPI disetujui; sistem diserahterimakan kepada pengelola operasional | 3.6.6 | Direksi |

Bila sebuah milestone mundur, cadangan waktu Desember 2027 dipakai lebih dulu. Bila cadangan tidak cukup, CEO / PO membawa usulan perubahan jadwal ke Direksi melalui [Change Management](../06_Governance/Change_Management.md).

## 7. WBS tiga tingkat

WBS (*Work Breakdown Structure*, struktur rincian kerja) memecah roadmap menjadi tiga tingkat: **tingkat 1** adalah fase, **tingkat 2** adalah paket kerja, dan **tingkat 3** adalah aktivitas yang dapat ditugaskan dan diperiksa hasilnya. Jadwal rinci setiap aktivitas ada pada [Rencana Implementasi dan Migrasi](04_Rencana_Implementasi_dan_Migrasi.md), memakai kode WBS yang sama.

```mermaid
flowchart TD
    R[EduLink Tutor<br/>Arsitektur target] --> F1[1 MVP v1.0]
    R --> F2[2 Fase 2<br/>Tata kelola, identitas, integrasi]
    R --> F3[3 Fase 3<br/>Transaksi nyata, pelaporan, peluncuran]
    F1 --> A11[1.1 Penyelesaian MVP]
    F1 --> A12[1.2 Rilis dan Demo Day]
    F1 --> A13[1.3 Validasi dan pengesahan roadmap]
    F2 --> B21[2.1 Persiapan proyek]
    F2 --> B22[2.2 Kebijakan dan tata kelola WP1]
    F2 --> B23[2.3 Development, Staging, VPN WP2]
    F2 --> B24[2.4 Identity Provider dan SSO WP3]
    F2 --> B25[2.5 API Gateway dan adapter WP4]
    F2 --> B26[2.6 Persiapan data dan penerimaan TA2]
    F3 --> C31[3.1 Penyesuaian marketplace WP5]
    F3 --> C32[3.2 Layanan pendukung WP7]
    F3 --> C33[3.3 Pembayaran WP6]
    F3 --> C34[3.4 Pelaporan dan Production WP8]
    F3 --> C35[3.5 Pengujian dan pelatihan WP9]
    F3 --> C36[3.6 Migrasi, pilot, peluncuran WP9]
```

| Tingkat 1 (fase) | Tingkat 2 (paket kerja) | Tingkat 3 (aktivitas) | Hasil yang diperiksa | Milestone |
|---|---|---|---|:-:|
| **1 MVP v1.0** | 1.1 Penyelesaian MVP | 1.1.1 Menyelesaikan fitur Must dan memberlakukan feature freeze | Fitur Must berjalan di staging | |
| | | 1.1.2 Menjalankan uji black-box dan uji usability SUS | Lembar uji dan laporan SUS | |
| | | 1.1.3 Deploy staging, backup harian, dan simulasi pemulihan | Log deploy, laporan simulasi pemulihan | |
| | 1.2 Rilis dan Demo Day | 1.2.1 Menggabungkan `dev` ke `main`, memberi tag v1.0, menulis changelog | Tag v1.0 dan CHANGELOG | |
| | | 1.2.2 Menyusun panduan pengguna dan checklist kesiapan demo | Panduan pengguna, checklist | |
| | | 1.2.3 Presentasi dan demo langsung pada Demo Day | Lembar nilai P16 | M0 |
| | 1.3 Validasi dan pengesahan roadmap | 1.3.1 Memvalidasi rancangan arsitektur bersama manajemen dan Divisi TI | Catatan validasi | |
| | | 1.3.2 Mengesahkan roadmap dan menetapkan tim proyek fase 2 | Roadmap disahkan | M1 |
| **2 Fase 2** | 2.1 Persiapan proyek | 2.1.1 Menetapkan tujuan, lingkup, tim, dan jadwal fase 2 | Piagam fase 2 | |
| | | 2.1.2 Mengkaji kebutuhan integrasi dan menyusun dokumen kebutuhan | Dokumen kebutuhan | |
| | 2.2 Kebijakan dan tata kelola (WP1) | 2.2.1 Menyusun data owner, kebijakan privasi, aturan sinkronisasi, SOP verifikasi, skema komisi, kebijakan rating | Draf kebijakan | |
| | | 2.2.2 Mengesahkan kebijakan oleh manajemen | Kebijakan disahkan | |
| | 2.3 Development, Staging, VPN (WP2) | 2.3.1 Merancang infrastruktur cloud, keamanan, dan lingkungan | Rancangan infrastruktur | |
| | | 2.3.2 Menyiapkan lingkungan Development dan Staging di cloud | Lingkungan dapat diakses | |
| | | 2.3.3 Mengonfigurasi VPN cloud ke server EduManage | VPN terhubung | M2 |
| | 2.4 Identity Provider dan SSO (WP3) | 2.4.1 Membangun Identity Provider dan SSO (OAuth 2.0/OIDC) | Login SSO di Staging | |
| | 2.5 API Gateway dan adapter (WP4) | 2.5.1 Merancang integrasi EduLink Tutor dengan EduManage | Rancangan integrasi | |
| | | 2.5.2 Memfinalisasi spesifikasi API (OpenAPI) | Berkas OpenAPI | |
| | | 2.5.3 Membangun API Gateway | API Gateway di Staging | |
| | | 2.5.4 Membangun adapter EduManage (MD14) | Adapter di Staging | |
| | 2.6 Persiapan data dan penerimaan TA2 | 2.6.1 Membersihkan dan menstandarkan data master di EduManage | Data bebas duplikat | |
| | | 2.6.2 Uji integrasi SSO dan sinkronisasi; penerimaan TA2 | Berita acara TA2 | M3 |
| **3 Fase 3** | 3.1 Penyesuaian marketplace (WP5) | 3.1.1 Menyesuaikan MVP agar memakai SSO dan API Gateway | Aplikasi memakai SSO dan A7 | |
| | | 3.1.2 Sinkronisasi awal data anonim ke Staging | Laporan sinkronisasi | |
| | 3.2 Layanan pendukung (WP7) | 3.2.1 Integrasi video pembelajaran (A11) dan notifikasi WhatsApp (A10) | Video dan notifikasi berfungsi | |
| | | 3.2.2 Uji fitur dan integrasi alur T1, T2, T4, T5; penerimaan TA3 | Berita acara TA3 | M4 |
| | 3.3 Pembayaran (WP6) | 3.3.1 Integrasi payment gateway, komisi, dan pencairan dana otomatis | Pembayaran di sandbox | |
| | | 3.3.2 Uji pembayaran di sandbox; penerimaan TA4 | Berita acara TA4 | M5 |
| | 3.4 Pelaporan dan Production (WP8) | 3.4.1 Membangun data mart dan dasbor terpadu | Dasbor berjalan | |
| | | 3.4.2 Menyiapkan Production: server, basis data, jaringan, WAF, TLS | Production siap | |
| | | 3.4.3 Mengonfigurasi backup, pemulihan, dan monitoring Production | Uji restore Production | |
| | | 3.4.4 Load Balancer dan penskalaan otomatis (opsional) | Hasil uji performa | |
| | 3.5 Pengujian dan pelatihan (WP9) | 3.5.1 Uji keamanan dan performa | Laporan uji keamanan | |
| | | 3.5.2 Menyusun panduan pengguna | Panduan pengguna | |
| | | 3.5.3 UAT alur T1–T6 oleh divisi mitra | Laporan UAT | M6 |
| | | 3.5.4 Perbaikan hasil pengujian | Cacat kritis 0 | |
| | | 3.5.5 Pelatihan admin dan staf | Daftar hadir pelatihan | |
| | 3.6 Migrasi, pilot, peluncuran (WP9) | 3.6.1 Sinkronisasi final, konfigurasi akhir, keputusan go/no-go | Keputusan go | M7 |
| | | 3.6.2 Pilot internal | Laporan pilot internal | |
| | | 3.6.3 Pilot tutor eksternal terbatas | Laporan pilot eksternal | M8 |
| | | 3.6.4 Peluncuran publik bertahap mulai Kota Jambi | Layanan publik berjalan | M9 |
| | | 3.6.5 Evaluasi KPI dan perbaikan | Laporan evaluasi | |
| | | 3.6.6 Serah terima sistem dan penutupan proyek | Berita acara serah terima | M10 |

Rekap: 3 fase (tingkat 1), 15 paket kerja (tingkat 2), dan 43 aktivitas (tingkat 3).

## 8. Linimasa

```mermaid
gantt
    title Architecture Roadmap EduLink Tutor
    dateFormat YYYY-MM-DD
    axisFormat %b %Y
    section 1 MVP
    1.1 Penyelesaian MVP                :done, w11, 2026-11-24, 2026-12-08
    1.2 Rilis dan Demo Day              :w12, 2026-12-09, 2026-12-15
    M0 Demo Day                         :milestone, m0, 2026-12-15, 0d
    1.3 Validasi dan pengesahan         :w13, 2027-01-04, 2027-01-29
    M1 Roadmap disahkan                 :milestone, m1, 2027-01-29, 0d
    section 2 Fase 2
    2.1 Persiapan proyek                :w21, 2027-02-01, 4w
    2.2 Kebijakan dan tata kelola       :w22, 2027-02-22, 4w
    2.3 Development, Staging, VPN       :w23, 2027-03-01, 4w
    M2 TA1                              :milestone, m2, 2027-03-26, 0d
    2.5 API Gateway dan adapter         :w25, 2027-03-15, 10w
    2.6 Persiapan data dan TA2          :w26, 2027-03-22, 9w
    2.4 Identity Provider dan SSO       :w24, 2027-03-29, 5w
    M3 TA2                              :milestone, m3, 2027-05-21, 0d
    section 3 Fase 3
    3.1 Penyesuaian marketplace         :w31, 2027-05-31, 6w
    3.2 Layanan pendukung               :w32, 2027-06-14, 5w
    M4 TA3                              :milestone, m4, 2027-07-16, 0d
    3.3 Pembayaran                      :w33, 2027-07-19, 7w
    3.4 Pelaporan dan Production        :w34, 2027-07-19, 6w
    M5 TA4                              :milestone, m5, 2027-09-03, 0d
    3.5 Pengujian dan pelatihan         :w35, 2027-09-06, 4w
    M6 UAT lolos                        :milestone, m6, 2027-09-17, 0d
    M7 Keputusan go                     :milestone, m7, 2027-10-01, 0d
    3.6 Migrasi, pilot, peluncuran      :w36, 2027-09-27, 10w
    M8 Pilot selesai                    :milestone, m8, 2027-10-29, 0d
    M9 Peluncuran publik                :milestone, m9, 2027-11-01, 0d
    M10 Arsitektur target beroperasi    :milestone, m10, 2027-12-03, 0d
    Cadangan waktu                      :crit, buf, 2027-12-06, 4w
```

## 9. Penutupan gap

| Gap | Area | Status setelah MVP | Ditutup pada |
|:-:|---|---|---|
| G1 | Pencarian dan pemesanan tutor | Tertutup | MVP |
| G2 | Registrasi dan verifikasi tutor | Tertutup | MVP; SOP disahkan pada fase 2 |
| G3 | Pembayaran, komisi, pencairan | Sebagian (pembayaran simulasi, komisi, kode promo, pencairan dicatat manual) | Fase 3 (payment gateway dan pencairan otomatis) |
| G4 | Pelaksanaan pembelajaran | Sebagian (sesi dan konfirmasi) | Fase 3 (video dan SOP) |
| G5 | Penilaian mutu tutor | Tertutup | MVP; kebijakan rating disahkan fase 2 |
| G6 | Pelaporan | Sebagian (view laporan) | Fase 3 |
| G7 | Tata kelola data | Sebagian (kebijakan privasi dan persetujuan pengguna) | Fase 2 |
| G8 | Integrasi EduManage | Belum | Fase 2 |
| G9 | Autentikasi dan hak akses | Sebagian (login per peran) | Fase 2 |
| G10 | Modul aplikasi marketplace | Sebagian (11 dari 16 modul selesai) | Fase 3 |
| G11 | Kontrak API | Sebagian (daftar route) | Fase 2 |
| G12 | Infrastruktur aplikasi | Sebagian (Railway) | Fase 3 |
| G13 | Pemisahan lingkungan | Sebagian (lokal dan staging) | Fase 2 dan fase 3 |

---

## 10. Hubungan dengan WBS MPSI dan papan tugas Trello

Tim memakai dua WBS (Work Breakdown Structure, rincian pekerjaan) dengan tujuan berbeda.

| Aspek | WBS MPSI (Trello) | WBS ASP (dokumen ini) |
|---|---|---|
| Asal | Mata kuliah Manajemen Proyek Sistem Informasi (MPSI) | Mata kuliah Arsitektur Sistem Perusahaan (ASP), Fase E–F TOGAF |
| Tujuan | Mengatur pekerjaan tim selama satu bulan Sprint Akhir (P13–P16) | Rencana keberlanjutan setelah MVP selesai |
| Rentang waktu | 28 hari kerja | Desember 2026 – Desember 2027 (tiga fase) |
| Tempat | [Papan tugas Trello](https://trello.com/invite/b/6b091e0c4bc94b5be9121c2e/ATTI0203f979f24f77e3618d0247e0a687cbF7823B6B/project-edulink-tutor) | Bagian 7 dokumen ini dan Bab 6.6 laporan akhir |

Dengan pembagian ini, WBS MPSI menjawab "apa yang dikerjakan tim bulan ini", sedangkan WBS ASP menjawab "bagaimana sistem dikembangkan setelah proyek kuliah selesai". Karena itu WBS ASP tidak dimuat di Trello.
