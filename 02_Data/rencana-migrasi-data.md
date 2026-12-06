# Rencana Migrasi Data EduLink Tutor

> **Penanggung jawab:** Programmer + Database (Muhamad Maulana Riski)\
> **Tugas:** P15, job Database\
> **Acuan:** Tabel 3.20 dan Bagian 4.2.3 Laporan Tugas Akhir TOGAF EduLink, [Rencana Implementasi dan Migrasi](../05_Opportunities/04_Rencana_Implementasi_dan_Migrasi.md), [backup dan restore](backup-dan-restore.md)

Rencana ini menjelaskan cara memindahkan data lama PT EduLink Teknologi Indonesia ke basis data EduLink Tutor. Data lama tersimpan di spreadsheet dan buku catatan bimbel serta di EduManage. Migrasi dilakukan dua kali: **impor awal** data yang dianonimkan untuk pengujian (sudah dilakukan pada MVP), dan **sinkronisasi** data nyata melalui API Gateway pada fase 3 roadmap.

## Daftar isi

1. [Prinsip migrasi](#1-prinsip-migrasi)
2. [Pemetaan data lama](#2-pemetaan-data-lama)
3. [Tahapan migrasi](#3-tahapan-migrasi)
4. [Aturan anonimisasi](#4-aturan-anonimisasi)
5. [Hasil impor data anonim pada MVP](#5-hasil-impor-data-anonim-pada-mvp)
6. [Sinkronisasi dengan EduManage pada fase 3](#6-sinkronisasi-dengan-edumanage-pada-fase-3)
7. [Pemeriksaan dan rollback](#7-pemeriksaan-dan-rollback)

---

## 1. Prinsip migrasi

| Prinsip | Penerapan |
|---|---|
| EduManage tetap sumber utama data bimbel (P2, P8) | Tutor internal, mata pelajaran, dan jadwal dasar ditarik dari EduManage, tidak diketik ulang |
| Satu data, satu pemilik (P3) | Setiap tabel tujuan punya pemilik data dari divisi mitra |
| Data pribadi dilindungi (P4, P9) | Data nyata hanya masuk Production setelah UAT; Development dan Staging memakai data anonim |
| Riwayat transaksi lama tidak dipindahkan | Transaksi baru dimulai di EduLink Tutor; buku kas lama disimpan sebagai arsip |

## 2. Pemetaan data lama

| Data lama | Sumber | Pemilik data | Tabel tujuan | Aturan transformasi |
|---|---|---|---|---|
| Daftar tutor internal | Spreadsheet Divisi Akademik dan Mutu, EduManage | Divisi Akademik dan Mutu | `akun_pengguna`, `tutor`, `profil_tutor`, `tutor_mata_pelajaran` | Status tutor diisi internal; status verifikasi terverifikasi bila dokumen lengkap; tarif kosong diisi tutor saat aktivasi akun |
| Data siswa dan wali | Buku pendaftaran, ekspor EduManage | Divisi Operasional | `akun_pengguna`, `siswa` | Satu akun orang tua untuk beberapa anak; nomor HP diseragamkan ke format 08xx; duplikat digabung berdasarkan nomor HP wali |
| Mata pelajaran | Spreadsheet program bimbel, EduManage | Divisi Akademik dan Mutu | `mata_pelajaran` | Kode dibuat dari singkatan dan jenjang, misalnya MTK-SMP |
| Jadwal mengajar | Spreadsheet jadwal bimbel, EduManage | Divisi Operasional | `jadwal_ketersediaan` | Hari dan jam dipetakan ke slot mingguan berstatus tersedia |
| Riwayat pembayaran | Buku kas Divisi Keuangan | Divisi Keuangan | Tidak dimigrasikan | Disimpan sebagai arsip |

## 3. Tahapan migrasi

| No | Tahap | Kegiatan | Pemeriksaan | Pelaksana |
|:-:|---|---|---|---|
| 1 | Inventarisasi | Mendata seluruh sumber data lama beserta pemiliknya | Daftar sumber disetujui CEO / PO | Programmer + Database |
| 2 | Ekstraksi | Mengubah spreadsheet dan ekspor EduManage menjadi CSV | Jumlah baris CSV sama dengan sumber | Divisi Operasional |
| 3 | Pembersihan | Menghapus duplikat, menyeragamkan nomor HP, kecamatan, dan jenjang | Tidak ada baris ganda | Divisi Operasional dan Programmer + Database |
| 4 | Anonimisasi | Mengganti data pribadi dengan data fiktif (hanya untuk Development dan Staging) | Tidak ada data pribadi asli di luar Production | Programmer + Database |
| 5 | Backup | Membuat backup basis data tujuan dengan `script/backup.sh` | Berkas backup dan checksum tersedia | Programmer + Database |
| 6 | Impor | Memuat data dengan seeder atau perintah Artisan di dalam transaksi | Check constraint dan foreign key tidak menolak data | Programmer + Database |
| 7 | Verifikasi | Membandingkan jumlah baris sumber dan tujuan; uji login dan pencarian tutor | Jumlah baris cocok, fitur berjalan | QA |

## 4. Aturan anonimisasi

| Kolom | Aturan |
|---|---|
| Nama siswa, wali, dan tutor | Diganti nama fiktif |
| Email | Diganti alamat dengan domain `@edulink.test` |
| Nomor HP | Diganti nomor fiktif berformat 08xx |
| Alamat | Hanya kecamatan yang dipertahankan; nama jalan dan nomor rumah dihapus |
| Nomor rekening tutor | Diganti nomor fiktif; kolom tetap tersimpan terenkripsi |
| Dokumen verifikasi (KTP, ijazah, sertifikat) | Diganti berkas contoh |

## 5. Hasil impor data anonim pada MVP

Impor data anonim dilakukan melalui `DataUjiTambahanSeeder`, yang dipanggil otomatis oleh `DatabaseSeeder` (pull request #17) dan dijalankan saat deploy (pull request #18).

| Tabel | Data awal | Hasil impor | Jumlah setelah impor |
|---|:-:|:-:|:-:|
| `mata_pelajaran` | 18 | 12 | 30 |
| `akun_pengguna` | 10 | 20 | 30 |
| `siswa` | 3 | 27 | 30 |
| `tutor` | 14 | 22 | 36 (30 terverifikasi) |

Setelah data demo ditambahkan, basis data staging berisi 35 akun, 38 tutor, 30 siswa, 30 pesanan, 60 sesi, dan 16 pembayaran (lihat [hasil uji restore](backup-dan-restore.md#hasil-uji)).

## 6. Sinkronisasi dengan EduManage pada fase 3

Pada arsitektur target, data master tidak lagi diimpor manual. EduLink Tutor menarik dan mengirim data melalui API Gateway sesuai Tabel 3.20 laporan TOGAF.

| No | Endpoint (gateway) | Arah | Data | Pemicu |
|:-:|---|---|---|---|
| 1 | `GET /integration/tutors?status=internal` | EduManage → EduLink Tutor | Tutor internal | Berkala atau saat data berubah |
| 2 | `GET /integration/subjects` | EduManage → EduLink Tutor | Mata pelajaran dan program | Berkala |
| 3 | `GET /integration/schedules?tutor_id=` | EduManage → EduLink Tutor | Jadwal dasar | Berkala atau saat data berubah |
| 4 | `POST /integration/tutors` | EduLink Tutor → EduManage | Tutor eksternal terverifikasi | Saat verifikasi lolos |
| 5 | `POST /integration/orders` | EduLink Tutor → EduManage | Pesanan terkonfirmasi | Saat pembayaran berhasil |
| 6 | `PUT /integration/schedules/{id}` | EduLink Tutor → EduManage | Jadwal terkonfirmasi | Saat pesanan terkonfirmasi |
| 7 | `POST /integration/payments` | EduLink Tutor → EduManage | Ringkasan pembayaran | Saat pembayaran berhasil |

Jadwal sinkronisasi: sinkronisasi awal data anonim ke Staging pada Juni 2027, lalu sinkronisasi final data nyata ke Production pada September 2027, sebelum pilot internal.

## 7. Pemeriksaan dan rollback

- Sebelum setiap impor atau sinkronisasi final, basis data dibackup dengan `script/backup.sh`.
- Bila jumlah baris tidak cocok atau constraint menolak data, impor dibatalkan (transaksi di-*rollback*) dan basis data dipulihkan dari backup dengan `script/restore.sh`.
- Hasil setiap migrasi dicatat: tanggal, jumlah baris sumber dan tujuan, dan pelaksana.
