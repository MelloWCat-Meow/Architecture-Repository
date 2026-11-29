# Gap Analysis per Domain EduLink Tutor

> **Penyusun:** Indah Khoerunisa (CEO / PO) &nbsp;|&nbsp; **Tugas:** PR P14, sebelum P15 &nbsp;|&nbsp; **Acuan:** Tabel 3.9, 3.22, 3.26, dan 4.1 Laporan Tugas Akhir TOGAF EduLink; status modul di repositori aplikasi

Gap analysis (analisis kesenjangan) ini memperbarui konsolidasi gap G1 sampai G13 pada laporan TOGAF dengan **hasil pembangunan MVP**. Untuk setiap gap dicatat apa yang sudah ditutup oleh aplikasi EduLink Tutor v0.9 Beta, apa yang masih tersisa, dan ke mana sisa gap tersebut dibawa: perbaikan sebelum UAT, atau roadmap fase berikutnya.

## Daftar isi

1. [Ringkasan](#1-ringkasan)
2. [Domain bisnis](#2-domain-bisnis)
3. [Domain data](#3-domain-data)
4. [Domain aplikasi](#4-domain-aplikasi)
5. [Domain teknologi](#5-domain-teknologi)
6. [Tindak lanjut](#6-tindak-lanjut)

---

## 1. Ringkasan

Status yang dipakai:

| Status | Arti |
|---|---|
| **Tertutup** | Kebutuhan pada kondisi target sudah dipenuhi oleh MVP |
| **Sebagian** | Fitur utama sudah ada, tetapi masih ada bagian yang disimulasikan atau belum dikerjakan |
| **Belum** | Belum dikerjakan; sengaja ditunda sesuai MoSCoW (*Won't have this time*) |

| Domain | Gap | Tertutup | Sebagian | Belum |
|---|---|:-:|:-:|:-:|
| Bisnis | G1–G6 | 3 | 3 | 0 |
| Data | G7 | 0 | 1 | 0 |
| Aplikasi | G8–G11 | 0 | 3 | 1 |
| Teknologi | G12–G13 | 0 | 2 | 0 |
| **Jumlah** | **13** | **3** | **9** | **1** |

Dari 16 modul aplikasi pada laporan (MD01 sampai MD16), **11 modul selesai**, **4 modul sebagian** (MD07 Pembayaran, MD09 Pencairan Dana, MD10 Pelaksanaan Sesi, MD13 Notifikasi), dan **1 modul belum** (MD14 Integrasi EduManage).

## 2. Domain bisnis

| ID | Area | Kondisi target (laporan) | Hasil MVP | Status | Sisa gap |
|:-:|---|---|---|:-:|---|
| G1 | Pencarian dan pemesanan tutor | Orang tua mencari dan memesan tutor secara mandiri | Pencarian dengan filter mapel, jenjang, kecamatan, tarif, dan rating (MD05); pemesanan slot dengan penahanan 24 jam (MD06) | Tertutup | Diuji pada UAT skenario S05 (target kurang dari 3 menit) |
| G2 | Registrasi dan verifikasi tutor | Pendaftaran mandiri dan verifikasi terstandar | Pendaftaran tutor 5 langkah, unggah dokumen ke penyimpanan privat, verifikasi admin dengan riwayat (MD02) | Tertutup | SOP verifikasi tertulis perlu disahkan Divisi Akademik dan Mutu (S3) |
| G3 | Pembayaran, komisi, dan pencairan dana | Pembayaran digital, komisi, dan pencairan dana tutor | Alur pembayaran lengkap dengan webhook bertanda tangan (MD07), komisi diatur admin (MD08), saldo dan pengajuan pencairan (MD09) | Sebagian | Gateway pembayaran masih tiruan; transfer pencairan masih dicatat manual |
| G4 | Pelaksanaan pembelajaran | Pembelajaran online dan kunjungan ke rumah | Pilihan metode saat memesan, pencatatan dan konfirmasi sesi, jadwal ulang, tautan Meet/Zoom dari tutor (MD10) | Sebagian | SOP pembelajaran online dan keselamatan kunjungan rumah; layanan video belajar sendiri (A11) belum ada |
| G5 | Penilaian mutu tutor | Rating, ulasan, dan keluhan digital | Rating satu kali per pesanan, moderasi ulasan, penanganan keluhan (MD11, MD12) | Tertutup | Kebijakan evaluasi tutor berdasarkan rating perlu ditetapkan S3 |
| G6 | Pelaporan | Laporan terpadu bimbel dan marketplace | Dasbor ringkasan admin dengan ekspor CSV (MD15) dan tiga view laporan di basis data | Sebagian | Laporan belum menggabungkan data operasional bimbel dari EduManage |

## 3. Domain data

| ID | Area | Kondisi target (laporan) | Hasil MVP | Status | Sisa gap |
|:-:|---|---|---|:-:|---|
| G7 | Tata kelola data | Data owner, hak akses, dan kebijakan privasi jelas | Hak akses per peran; persetujuan kebijakan privasi saat mendaftar; dokumen verifikasi di penyimpanan privat; rekening pencairan dienkripsi; 8 check constraint dan aturan foreign key (ADR-002); seluruh data uji berupa data tiruan | Sebagian | Penetapan data owner lintas EduManage dan EduLink Tutor serta aturan sinkronisasi menunggu fase integrasi |

## 4. Domain aplikasi

| ID | Area | Kondisi target (laporan) | Hasil MVP | Status | Sisa gap |
|:-:|---|---|---|:-:|---|
| G8 | Integrasi EduManage | Pertukaran data melalui API Gateway dan adapter | Tidak dikerjakan; tutor internal diimpor melalui seeder dan mengaktifkan akun sendiri | Belum | Sesuai MoSCoW *Won't have this time*; masuk roadmap fase 2 |
| G9 | Autentikasi dan hak akses | SSO terpusat (OAuth 2.0/OIDC) | Login email dan kata sandi dengan pembatasan percobaan, middleware peran, dan policy (MD01) | Sebagian | SSO lintas aplikasi masuk roadmap bersama integrasi EduManage |
| G10 | Modul aplikasi marketplace | 16 modul MD01 sampai MD16 | 11 modul selesai, 4 sebagian, 1 belum | Sebagian | MD07 gateway nyata, MD09 transfer otomatis, MD10 video belajar, MD13 push notification dan WhatsApp, MD14 integrasi |
| G11 | Kontrak API | Katalog API marketplace, integrasi, webhook, dan event | Kontrak webhook pembayaran sudah tetap; daftar route aplikasi terdokumentasi | Sebagian | Spesifikasi OpenAPI untuk integrasi EduManage belum disusun |

## 5. Domain teknologi

| ID | Area | Kondisi target (laporan) | Hasil MVP | Status | Sisa gap |
|:-:|---|---|---|:-:|---|
| G12 | Infrastruktur aplikasi | Infrastruktur cloud terpisah dari EduManage | Railway dipilih untuk staging dan UAT (ADR-001); deployment diagram dan TCO 12 bulan tersedia di `04_Technology` | Sebagian | VPN ke kantor mitra dan WAF belum dipasang; menunggu fase integrasi |
| G13 | Pemisahan lingkungan | Development, staging, dan production terpisah | Development di komputer lokal dan staging di Railway; seluruh data di luar production berupa data tiruan | Sebagian | Lingkungan production dibuat setelah UAT disetujui mitra |

## 6. Tindak lanjut

| Waktu | Tindakan | Gap | Penanggung jawab |
|---|---|:-:|---|
| Sebelum UAT P15 | Deploy staging di Railway dan memastikan checklist keamanan terpenuhi | G12, G13 | Network |
| Sebelum UAT P15 | Menjalankan 18 test case black-box dan memperbaiki cacat kritis | G1, G2, G5 | QA, Programmer + Database |
| Saat UAT P15 | Membuktikan skenario S01 sampai S07 lulus dan target KPI tercapai | G1–G5 | CEO / PO, SA / UI-UX |
| P15 (Architecture Roadmap) | Memasukkan sisa gap ke roadmap fase 2: gateway pembayaran nyata, integrasi EduManage, SSO | G3, G8, G9, G11 | CEO / PO |
| P15 (Architecture Roadmap) | Memasukkan SOP pembelajaran dan kunjungan rumah, serta video belajar, ke roadmap fase 3 | G4 | CEO / PO bersama S3 |
| Fase integrasi | Menetapkan data owner lintas sistem dan aturan sinkronisasi | G7 | CEO / PO bersama Divisi TI (S2) |
