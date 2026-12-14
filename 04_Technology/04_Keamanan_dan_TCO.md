# Checklist Keamanan dan TCO 12 Bulan (Network)

## 1. Checklist Keamanan Deployment (Staging)
| No | Butir Pemeriksaan | Kondisi Aplikasi | Status |
| :--- | :--- | :--- | :--- |
| 1 | Akses hanya melalui HTTPS | Aplikasi mempercayai header proxy (`https`). | **Ya** |
| 2 | `APP_DEBUG=false` di publik | Halaman galat umum tersedia. | **Ya** |
| 3 | Variabel rahasia (`.env`) aman | `.env` diabaikan git. | **Ya** |
| 4 | Database tidak dapat diakses publik | Hanya via jaringan privat Railway. | **Ya** |
| 5 | Akses dibatasi per peran | Middleware peran pada setiap route. | **Ya** |
| 6 | Kata sandi di-hash & login dibatasi | Bawaan Laravel. | **Ya** |
| 7 | Dokumen verifikasi privat | Disimpan di disk privat. | **Ya** |
| 8 | Webhook pembayaran tervalidasi | Tanda tangan HMAC & idempoten. | **Ya** |
| 9 | Tautan reset password tidak di layar | `EDULINK_TAUTAN_DI_LAYAR=false`. | **Ya** |

## 2. Estimasi Biaya Infrastruktur 12 Bulan (TCO)
Perbandingan Total Cost of Ownership (TCO) antara Railway dan VPS lokal IDCloudHost selama 12 bulan (Kurs Rp18.300/USD):

| Komponen | Railway (Rp) | VPS Lokal (Rp) |
| :--- | :--- | :--- |
| Pemasangan awal | 600.000 | 1.800.000 |
| Server production | 4.578.660 | 4.595.400 |
| Server staging | 1.921.500 | 532.800 |
| Pengelolaan oleh staf TI | 1.800.000 | 7.200.000 |
| Domain | 300.000 | 300.000 |
| Cadangan risiko 10% | 920.016 | 1.442.820 |
| **Total TCO 12 Bulan** | **Rp10.120.176** | **Rp15.871.020** |

**Kesimpulan:** Biaya server hampir sama, tetapi Railway menghemat waktu pengelolaan staf TI, sehingga TCO-nya lebih murah sekitar **Rp5,75 juta**. Railway direkomendasikan untuk staging, pengujian, dan production tahun pertama. VPS lokal menjadi cadangan jika mitra mensyaratkan data pribadi disimpan di dalam negeri.
