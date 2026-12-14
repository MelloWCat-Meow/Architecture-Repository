# ADR-001 Pemilihan Tech Stack EduLink Tutor

> **Status:** Disetujui CEO / PO, 29 November 2026 &nbsp;|&nbsp; **Tanggal:** P14, Sprint Akhir &nbsp;|&nbsp; **Disusun oleh:** Muhamad Maulana Riski (Programmer + Database) dan Arron Willard Wijaya (Network) &nbsp;|&nbsp; **Direview oleh:** Indah Khoerunisa (CEO / PO)

ADR (Architecture Decision Record, yaitu catatan keputusan arsitektur beserta alasannya) ini mencatat pilihan teknologi untuk aplikasi EduLink Tutor. Keputusan ini termasuk fase **Technology Architecture (Phase D) TOGAF**, dengan rincian infrastruktur di folder [`04_Technology`](../04_Technology/) dan menjadi salah satu syarat Gate 2 Build Review.

## Daftar isi

1. [Konteks](#1-konteks)
2. [Keputusan](#2-keputusan)
3. [Alternatif yang dipertimbangkan](#3-alternatif-yang-dipertimbangkan)
4. [Alasan](#4-alasan)
5. [Konsekuensi](#5-konsekuensi)
6. [Keterkaitan dengan prinsip arsitektur dan kebutuhan non-fungsional](#6-keterkaitan-dengan-prinsip-arsitektur-dan-kebutuhan-non-fungsional)
7. [Persetujuan](#7-persetujuan)

---

## 1. Konteks

| Faktor | Keterangan |
|---|---|
| Waktu | Sekitar empat minggu (P13 sampai P16) untuk membangun MVP sampai siap diuji (black box testing dan SUS) |
| Sumber daya | Satu orang penanggung jawab kode dan basis data (Programmer + Database) |
| Prinsip arsitektur | Aplikasi modular, aturan bisnis tidak diulang di banyak tempat, akses berbasis peran, data transaksi konsisten |
| Syarat Gate 2 | Demo langsung dua fitur Must have dari basis data nyata; versi awal ter-deploy ke staging |
| Batasan biaya | Proyek mata kuliah, sehingga hosting dan layanan pihak ketiga diutamakan yang gratis atau berbiaya rendah |

## 2. Keputusan

| Lapisan | Teknologi yang dipilih |
|---|---|
| Framework aplikasi | Laravel 13 (PHP 8.4) dengan pola MVC dan lapisan service (`app/Services`) untuk aturan bisnis |
| Tampilan | Blade dan Tailwind CSS 4, dibangun dengan Vite |
| Basis data | MySQL 8 (atau MariaDB 10.6 ke atas); pengujian otomatis memakai SQLite in-memory |
| Session, cache, antrean | Disimpan di basis data (tanpa Redis) |
| Tugas terjadwal | Scheduler Laravel (`schedule:work`) untuk pelepasan slot, konfirmasi otomatis, dan pengingat sesi |
| Email | Mailer `log` pada MVP; diganti SMTP pada tahap produksi |
| Hosting staging | Railway (aplikasi dan MySQL dalam satu proyek); cadangan demo melalui komputer lokal dan ngrok |
| Pembayaran | Pembayaran simulasi lewat halaman konfirmasi di dalam aplikasi, aktif di semua lingkungan (tanpa uang asli); `POST /webhooks/payment` dengan tanda tangan HMAC tetap tersedia sebagai kontrak untuk gateway sungguhan |
| Repositori | GitHub dengan cabang `main`, `dev`, dan `feature/*`; penggabungan melalui pull request |

## 3. Alternatif yang dipertimbangkan

| Alternatif | Kelebihan | Alasan tidak dipilih |
|---|---|---|
| Node.js (Express) dengan React | Fleksibel, satu bahasa di frontend dan backend | Memerlukan dua proyek (API dan frontend) serta autentikasi buatan sendiri, sehingga tidak realistis untuk satu programmer dalam empat minggu |
| CodeIgniter 4 | Ringan dan sudah dikenal di perkuliahan | Fitur bawaan (antrean, scheduler, policy, pengujian) lebih sedikit, sehingga banyak yang harus dibuat sendiri |
| PostgreSQL | Fitur setara, dukungan CHECK dan view lengkap | Tim lebih terbiasa dengan MySQL, dan sesuai dengan kamus data P13 yang memakai tipe data MySQL |
| Payment gateway sungguhan (Midtrans/Xendit sandbox) | Alur pembayaran lebih realistis | Memerlukan akun merchant dan verifikasi usaha; ditunda ke roadmap karena kontrak webhook sudah disiapkan |
| Hosting VPS (misalnya DigitalOcean) | Kendali penuh atas server | Perlu konfigurasi server manual dan berbayar sejak awal; Railway lebih cepat untuk staging |

## 4. Alasan

1. Laravel menyediakan autentikasi, otorisasi per peran (middleware dan policy), migration, seeder, scheduler, notifikasi, dan pengujian dalam satu kerangka kerja, sehingga satu programmer dapat menyelesaikan seluruh fitur Must have tepat waktu.
2. Pola MVC dengan lapisan service sesuai prinsip arsitektur modular pada laporan: aturan bisnis seperti penahanan slot dan pemrosesan pembayaran hanya ditulis sekali di `app/Services`.
3. MySQL mendukung transaksi dan penguncian baris (`SELECT ... FOR UPDATE`) yang dibutuhkan agar satu slot jadwal tidak dapat dipesan dua orang pada waktu bersamaan.
4. Railway dapat menjalankan aplikasi Laravel dan MySQL dalam satu proyek dengan HTTPS otomatis, sehingga syarat deploy staging pada Gate 2 dapat dipenuhi tanpa mengelola server sendiri.

## 5. Konsekuensi

| Jenis | Konsekuensi |
|---|---|
| Positif | Pengembangan cepat; 401 test otomatis berjalan; aturan bisnis terpusat; demo dapat diulang dengan `php artisan edulink:siapkan-demo` |
| Positif | Gateway pembayaran dapat diganti tanpa mengubah alur pesanan karena kontrak webhook sudah dipisahkan |
| Negatif | Aplikasi berupa satu aplikasi monolit modular; penskalaan per modul belum dimungkinkan |
| Negatif | Integrasi EduManage dan SSO belum dikerjakan dan masuk roadmap |
| Risiko | Paket gratis Railway memiliki batas pemakaian; perlu dipantau menjelang pengujian P15 dan demo P16 |

## 6. Keterkaitan dengan prinsip arsitektur dan kebutuhan non-fungsional

| Kebutuhan (Tabel 3.20 notulensi P13) | Bagaimana tech stack menjawabnya |
|---|---|
| Keamanan | Kata sandi di-hash (bcrypt bawaan Laravel), middleware peran dan policy, pembatasan percobaan login, HTTPS di Railway |
| Perlindungan data pribadi | Dokumen verifikasi disimpan di disk privat; rekening pencairan dienkripsi |
| Keandalan data | Transaksi basis data, penguncian baris, unique key, dan check constraint (lihat [ADR-002](ADR-002_Aturan_Data_di_Basis_Data.md)) |
| Keterpeliharaan | Struktur MVC standar Laravel, README, dan test otomatis |
| Kompatibilitas | Tampilan Blade dan Tailwind berjalan di peramban umum |

## 7. Persetujuan

| Peran | Nama | Keputusan | Tanggal |
|---|---|---|---|
| CEO / PO | Indah Khoerunisa | Disetujui | 29 November 2026 |
| Programmer + Database | Muhamad Maulana Riski | Mengusulkan | 27 November 2026 |
| Network | Arron Willard Wijaya | Mengusulkan | 27 November 2026|
| QA | Nasywa Yafi Arsa | Meninjau | 28 November 2026|
