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
6. [Linimasa](#6-linimasa)
7. [Penutupan gap](#7-penutupan-gap)

---

## 1. Ringkasan roadmap

| Fase | Periode | Fokus | Paket kerja | Transition architecture |
|---|---|---|---|---|
| **MVP (v1.0)** | Desember 2026 – Januari 2027 | Marketplace inti: registrasi, verifikasi tutor, pencarian, pemesanan, rating, keluhan; pembayaran mode demo | Sebagian WP5, WP7, WP2 | **TA-MVP:** alur T1, T2, T4, dan T5 berjalan di staging Railway tanpa pembayaran nyata |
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
| Lingkup yang selesai | Registrasi dan login per peran, pendaftaran dan verifikasi tutor, profil dan jadwal tutor, pencarian dengan filter, pemesanan dan persetujuan tutor, jadwal ulang, rating dan keluhan, komisi, pembayaran mode demo dengan webhook HMAC |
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

## 6. Linimasa

```mermaid
gantt
    title Architecture Roadmap EduLink Tutor
    dateFormat YYYY-MM-DD
    axisFormat %b %Y
    section MVP
    Rilis v1.0 dan Demo Day             :done, mvp1, 2026-12-01, 2026-12-15
    Validasi rancangan dengan manajemen :mvp2, 2027-01-04, 2027-01-29
    section Fase 2
    Kebijakan dan tata kelola (WP1)     :f2a, 2027-02-22, 4w
    Development, Staging, VPN (WP2)     :f2b, 2027-03-01, 4w
    Persiapan data EduManage            :f2e, 2027-03-22, 4w
    Identity Provider dan SSO (WP3)     :f2d, 2027-03-29, 5w
    API Gateway dan adapter (WP4)       :f2c, 2027-03-29, 8w
    TA2                                 :milestone, ta2, 2027-05-24, 0d
    section Fase 3
    Penyesuaian MVP ke SSO dan API      :f3a, 2027-05-31, 6w
    Video dan notifikasi WhatsApp       :f3b, 2027-06-14, 4w
    TA3                                 :milestone, ta3, 2027-07-19, 0d
    Pembayaran dan pencairan (WP6)      :f3c, 2027-07-19, 7w
    Dasbor dan Production (WP8)         :f3d, 2027-07-19, 6w
    TA4                                 :milestone, ta4, 2027-09-06, 0d
    UAT dan perbaikan                   :f3e, 2027-09-06, 3w
    Pelatihan dan sinkronisasi final    :f3i, 2027-09-20, 2w
    Pilot internal dan tutor eksternal  :f3j, 2027-10-04, 4w
    Peluncuran bertahap Kota Jambi      :f3f, 2027-11-01, 2w
    Evaluasi dan serah terima           :f3g, 2027-11-15, 3w
    Cadangan waktu                      :f3h, 2027-12-06, 4w
```

## 7. Penutupan gap

| Gap | Area | Status setelah MVP | Ditutup pada |
|:-:|---|---|---|
| G1 | Pencarian dan pemesanan tutor | Tertutup | MVP |
| G2 | Registrasi dan verifikasi tutor | Tertutup | MVP; SOP disahkan pada fase 2 |
| G3 | Pembayaran, komisi, pencairan | Sebagian (mode demo) | Fase 3 |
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
