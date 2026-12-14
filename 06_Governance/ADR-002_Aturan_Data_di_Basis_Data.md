# ADR-002 Aturan Data Dijaga di Basis Data

> **Status:** Disetujui CEO / PO, 29 November 2026 &nbsp;|&nbsp; **Tanggal:** P14, Sprint Akhir &nbsp;|&nbsp; **Disusun oleh:** Muhamad Maulana Riski (Programmer + Database) &nbsp;|&nbsp; **Direview oleh:** Indah Khoerunisa (CEO / PO)

ADR ini mencatat keputusan bahwa aturan data yang penting tidak hanya diperiksa oleh aplikasi, tetapi juga dijaga langsung oleh basis data melalui constraint (batasan) dan view laporan. Keputusan ini menjawab job Database pada P14: PK, FK, unique, check, indeks, dan view laporan.

## Daftar isi

1. [Konteks](#1-konteks)
2. [Keputusan](#2-keputusan)
3. [Check constraint](#3-check-constraint)
4. [View laporan](#4-view-laporan)
5. [Alternatif yang dipertimbangkan](#5-alternatif-yang-dipertimbangkan)
6. [Konsekuensi](#6-konsekuensi)
7. [Persetujuan](#7-persetujuan)

---

## 1. Konteks

Aplikasi sudah memvalidasi masukan pengguna melalui Form Request dan enum status di Laravel. Namun data juga dapat berubah dari jalur lain, misalnya seeder, perintah Artisan, atau perubahan langsung di basis data saat pemeliharaan. Kebutuhan non-fungsional **keandalan data** (Tabel 3.20 notulensi P13) menuntut agar data yang tidak sah tidak dapat tersimpan sama sekali.

## 2. Keputusan

| Komponen | Keputusan |
|---|---|
| Primary key | Setiap tabel memakai PK; tabel ERD memakai ID berprefiks sesuai laporan (misalnya `ORD-2026-000045`) |
| Foreign key | Data transaksi (pesanan, pembayaran) memakai `RESTRICT ON DELETE` agar riwayat tidak ikut terhapus; data turunan (jadwal, dokumen tutor) memakai `CASCADE` |
| Unique | Mencegah data ganda, misalnya satu slot per tutor per hari dan jam, satu ulasan per pesanan, satu komisi per pesanan |
| Check constraint | Ditambahkan untuk status dan nilai angka pada tabel transaksi (Bagian 3); diterapkan di MySQL |
| Indeks | Pada kolom yang sering difilter: status, lokasi, waktu, dan batas waktu penahanan |
| View laporan | Tiga view untuk laporan admin dan pengukuran KPI (Bagian 4) |
| Proses kritis | Pemesanan, penahanan slot, pembayaran, dan pencairan dijalankan di dalam transaksi dengan penguncian baris |

## 3. Check constraint

| Tabel | Constraint | Aturan |
|---|---|---|
| `rating_ulasan` | `chk_rating_nilai` | `nilai BETWEEN 1 AND 5` |
| `jadwal_ketersediaan` | `chk_jadwal_status` | `status IN ('tersedia','ditahan','terisi','nonaktif')` |
| `pesanan` | `chk_pesanan_status` | `status IN ('menunggu_konfirmasi_tutor','ditolak','menunggu_pembayaran','dibayar','selesai','batal')` |
| `pesanan` | `chk_pesanan_angka` | `durasi > 0 AND jumlah_pertemuan > 0 AND tarif_per_jam > 0 AND total_biaya > 0` |
| `pembayaran` | `chk_pembayaran_status` | `status IN ('pending','berhasil','gagal')` |
| `pembayaran` | `chk_pembayaran_jumlah` | `jumlah > 0` |
| `komisi_biaya_layanan` | `chk_komisi_angka` | `persentase BETWEEN 0 AND 100 AND nominal >= 0` |
| `profil_tutor` | `chk_profil_tarif` | `tarif IS NULL OR tarif > 0` |

Nilai status diambil dari enum di `app/Enums`. Bila enum bertambah, constraint diperbarui melalui migration baru. Constraint dipasang untuk MySQL 8 (Railway) dan MariaDB (lingkungan pengembangan lokal, versi 11.4); keduanya mendukung CHECK.

## 4. View laporan

| View | Isi | Dipakai untuk |
|---|---|---|
| `v_laporan_transaksi_harian` | Per tanggal pembayaran: jumlah pembayaran berhasil, total nominal, dan komisi yang ditetapkan saat pesanan dibayar | Ringkasan admin dan KPI 2 (pesanan dibayar) |
| `v_rating_tutor` | Per tutor: rata-rata rating dan jumlah ulasan yang ditampilkan | Pencarian tutor dan laporan mutu tutor |
| `v_tingkat_keberhasilan_pembayaran` | Jumlah percobaan, jumlah berhasil, dan persentase keberhasilan pembayaran | KPI 3 (target minimal 90% pada periode pengujian) |

Catatan komisi: halaman Ringkasan admin mengakui pendapatan komisi per sesi pada bulan sesi dikonfirmasi. View `v_laporan_transaksi_harian` mencatat komisi pada tanggal pembayaran, sebesar nominal yang ditetapkan saat pesanan dibayar. Karena itu angka komisi per bulan pada view dapat berbeda dari Ringkasan, tetapi totalnya sama setelah seluruh sesi pesanan dikonfirmasi. Jumlah dan total transaksi pada view sama persis dengan Ringkasan.

## 5. Alternatif yang dipertimbangkan

| Alternatif | Alasan tidak dipilih |
|---|---|
| Validasi hanya di aplikasi | Data dari seeder, perintah Artisan, atau perubahan manual tidak ikut diperiksa |
| Kolom `ENUM` MySQL untuk status | Mengubah daftar nilai memerlukan `ALTER COLUMN` yang mengunci tabel; CHECK lebih mudah diganti |
| Trigger basis data untuk semua aturan | Aturan bisnis menjadi tersebar di dua tempat dan sulit diuji; bertentangan dengan prinsip aturan bisnis tidak diulang |
| Laporan dihitung ulang di aplikasi saja | Tetap dipakai oleh aplikasi, tetapi view memudahkan pemeriksaan langsung di basis data saat pengujian dan audit |

## 6. Konsekuensi

| Jenis | Konsekuensi |
|---|---|
| Positif | Data status dan angka yang tidak sah ditolak oleh basis data, apa pun jalurnya |
| Positif | Angka KPI dapat dicek langsung dengan `SELECT * FROM v_tingkat_keberhasilan_pembayaran` |
| Negatif | Penambahan nilai status baru memerlukan migration untuk memperbarui constraint |
| Catatan | SQLite (dipakai pada test otomatis) tidak dapat menambah CHECK pada tabel yang sudah ada, sehingga constraint hanya dipasang di MySQL; test khusus memastikan constraint aktif di MySQL |

## 7. Persetujuan

| Peran | Nama | Keputusan | Tanggal |
|---|---|---|---|
| CEO / PO | Indah Khoerunisa | Disetujui  | 29 November 2026|
| Programmer + Database | Muhamad Maulana Riski | Mengusulkan | 28 November 2026 |
| QA | Nasywa Yafi Arsa | Meninjau | 29 November 2026|
