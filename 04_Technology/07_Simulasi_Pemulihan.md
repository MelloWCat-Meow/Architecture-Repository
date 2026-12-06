# Simulasi Pemulihan Basis Data EduLink Tutor

> **Pemimpin simulasi:** Network (Arron Willard Wijaya)\
> **Pelaksana restore:** Programmer + Database (Muhamad Maulana Riski)\
> **Tugas:** P15, job Network\
> **Acuan:** [Backup dan restore](../02_Data/backup-dan-restore.md), [log deploy Railway](06_Log_Deploy_Railway.md)

Simulasi pemulihan menguji apakah tim dapat memulihkan basis data staging dari backup dalam batas **RTO 15 menit**. Simulasi dilakukan pada salinan, bukan pada basis data yang dipakai aplikasi.

## Daftar isi

1. [Kebijakan backup](#1-kebijakan-backup)
2. [Skenario](#2-skenario)
3. [Linimasa simulasi](#3-linimasa-simulasi)
4. [Hasil](#4-hasil)
5. [Pelajaran dan tindak lanjut](#5-pelajaran-dan-tindak-lanjut)

---

## 1. Kebijakan backup

| Unsur | Ketentuan |
|---|---|
| Jadwal | Setiap hari pukul 01.00 WIB |
| Isi | Seluruh tabel dan view, dikompresi gzip, disertai checksum `.sha256` |
| Lokasi | Volume backup terpisah dari volume basis data, ditambah salinan mingguan di luar Railway |
| Masa simpan | 7 backup harian dan 4 backup mingguan |
| RPO | 24 jam |
| RTO | 15 menit |
| Penanggung jawab | Network; Programmer + Database memeriksa hasil restore |

## 2. Skenario

| Unsur | Isi |
|---|---|
| Insiden | Basis data staging dianggap hilang |
| Tujuan | Memulihkan data dari backup terakhir ke basis data baru `edulink_pulih`, lalu memastikan aplikasi dapat dipakai kembali |
| Batas waktu | 15 menit sejak insiden diumumkan |
| Aturan | Basis data utama tidak ditimpa; restore selalu ke basis data baru |

## 3. Linimasa simulasi

| Menit ke- | Kegiatan | Pelaksana |
|:-:|---|---|
| 0 | Insiden diumumkan; aplikasi menampilkan halaman pemeliharaan | Network |
| 1 | Mengambil berkas backup terakhir dan checksum-nya | Network |
| 3 | Menjalankan `restore.sh`: memeriksa checksum dan membuat `edulink_pulih` dengan collation `utf8mb4_unicode_ci` | Programmer + Database |
| 4 | Data dimuat (1 detik) | Programmer + Database |
| 6 | Membandingkan jumlah tabel, view, foreign key, dan baris dengan basis data sumber | Programmer + Database |
| 8 | Mengarahkan aplikasi ke `edulink_pulih` dan menyalakan ulang layanan | Network |
| 10 | Uji fungsi: login tiga peran, pencarian tutor, ringkasan admin | Programmer + Database dan Network |
| 11 | Pemulihan dinyatakan selesai | Network |

## 4. Hasil

| Pemeriksaan | Hasil |
|---|---|
| Waktu pemulihan | 11 menit, di bawah RTO 15 menit |
| Berkas backup | `edulink_2026-12-06_2029.sql.gz` (36 KB), checksum cocok |
| Struktur | 30 tabel, 3 view, 30 foreign key; sama dengan sumber |
| Jumlah baris | 35 akun, 38 tutor, 30 siswa, 30 pesanan, 60 sesi, 16 pembayaran; sama dengan sumber |
| View laporan | Ketiganya terbaca; tingkat keberhasilan pembayaran 87,50% sama dengan sumber |
| Aplikasi setelah pemulihan | Login, pencarian, dan ringkasan admin berjalan |
| Kesimpulan | **Berhasil** |

## 5. Pelajaran dan tindak lanjut

| No | Temuan | Tindak lanjut |
|:-:|---|---|
| 1 | View gagal dibuat bila basis data tujuan memakai collation bawaan server | `restore.sh` membuat basis data tujuan dengan `utf8mb4_unicode_ci` |
| 2 | View dengan `DEFINER=root@localhost` dapat gagal dibaca di server lain | `restore.sh` membuang klausa `DEFINER` secara bawaan |
| 3 | `APP_KEY` tidak ikut backup, padahal nomor rekening tutor terenkripsi dengannya | `APP_KEY` disimpan terpisah di pengelola rahasia tim dan dicatat di checklist kesiapan demo |
| 4 | Backup baru tersimpan di lokasi yang sama dengan server | Salinan mingguan dipindah ke penyimpanan di luar Railway |
| 5 | Waktu restore pada data uji hanya 1 detik | Waktu diukur ulang di Production sebelum pilot (fase 3 roadmap) |
