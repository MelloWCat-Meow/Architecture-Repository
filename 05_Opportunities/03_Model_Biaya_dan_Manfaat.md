# Model Biaya dan Manfaat EduLink Tutor bagi Mitra

> **Penyusun:** Indah Khoerunisa (CEO / PO)\
> **Tugas:** P15, Fase E–F TOGAF ADM\
> **Acuan:** [TCO 12 bulan](../04_Technology/04_Keamanan_dan_TCO.md) (Network), [Business Model Canvas](../01_Business/01_Business_Model_Canvas.md), persentase komisi pada aplikasi, [Architecture Roadmap](02_Architecture_Roadmap.md)

Model ini menghitung apakah pendapatan komisi EduLink Tutor dapat menutup biaya infrastruktur tahun pertama, lalu merangkum manfaat yang tidak berbentuk uang bagi PT EduLink Teknologi Indonesia. Biaya pengembangan fase 2 dan fase 3 tidak dihitung di sini karena ruang lingkup integrasinya baru disepakati bersama Divisi TI mitra pada Januari 2027.

## Daftar isi

1. [Asumsi](#1-asumsi)
2. [Biaya tahun pertama](#2-biaya-tahun-pertama)
3. [Proyeksi pendapatan](#3-proyeksi-pendapatan)
4. [Titik impas](#4-titik-impas)
5. [Manfaat non-finansial](#5-manfaat-non-finansial)
6. [Catatan dan risiko](#6-catatan-dan-risiko)

---

## 1. Asumsi

| Asumsi | Nilai | Dasar |
|---|---|---|
| Tarif rata-rata tutor | Rp85.000 per jam | Rentang tarif tutor pada data uji Rp60.000 sampai Rp110.000 per jam |
| Nilai rata-rata satu pesanan | Rp340.000 | Empat pertemuan satu jam per pesanan |
| Komisi platform | 15% atau Rp51.000 per pesanan | Persentase komisi yang diatur admin pada aplikasi |
| Biaya transaksi pembayaran | Rp4.000 per transaksi | Estimasi biaya payment gateway pada fase 3 |
| Komisi bersih per pesanan | Rp47.000 | Komisi dikurangi biaya transaksi |
| Biaya infrastruktur tahun pertama | Rp10.120.176 | TCO 12 bulan Railway |

## 2. Biaya tahun pertama

| Komponen | Per bulan (Rp) | Per tahun (Rp) | Keterangan |
|---|--:|--:|---|
| Infrastruktur (TCO Railway) | 843.348 | 10.120.176 | Hosting aplikasi, worker, MySQL, volume, dan waktu staf pengelola |
| Biaya transaksi pembayaran | Rp4.000 × jumlah pesanan | – | Dihitung langsung pada komisi bersih |
| Pengembangan fase 2 dan fase 3 | – | Dihitung terpisah | Bergantung pada ruang lingkup integrasi EduManage, SSO, dan payment gateway |

Sebagai pembanding, TCO 12 bulan bila memakai VPS lokal adalah Rp15.871.020, atau sekitar Rp5,75 juta lebih mahal karena memerlukan waktu staf untuk mengelola server.

## 3. Proyeksi pendapatan

| Skenario | Pesanan per bulan | Komisi bersih per tahun (Rp) | Selisih terhadap TCO (Rp) |
|---|:-:|--:|--:|
| Konservatif (target KPI 2) | 20 | 11.280.000 | +1.159.824 |
| Moderat | 50 | 28.200.000 | +18.079.824 |
| Optimis | 100 | 56.400.000 | +46.279.824 |

Rumus: komisi bersih per tahun = pesanan per bulan × Rp47.000 × 12.

## 4. Titik impas

Titik impas (*break-even*) dicapai bila komisi bersih per bulan sama dengan biaya infrastruktur per bulan:

```text
Rp843.348 ÷ Rp47.000 ≈ 17,9  →  18 pesanan per bulan
```

Target KPI 2 sebesar 20 pesanan per bulan sudah berada di atas titik impas. Pada data demo terbaru baru tercatat 14 pembayaran berhasil, sehingga KPI 2 diukur ulang selama pilot internal pada fase 3.

| Komisi platform | Komisi bersih per pesanan (Rp) | Titik impas (pesanan per bulan) |
|:-:|--:|:-:|
| 10% | 30.000 | 29 |
| 15% (berlaku) | 47.000 | 18 |
| 20% | 64.000 | 14 |

Tabel kepekaan ini dipakai Divisi Keuangan saat mengesahkan skema komisi pada fase 2 (WP1).

## 5. Manfaat non-finansial

| Manfaat | Penjelasan | Gap yang dijawab |
|---|---|---|
| Pasar lebih luas | Orang tua dapat mencari dan memesan tutor kapan saja, tidak terbatas lokasi dan jam kerja bimbel | G1 |
| Mutu tutor terjaga | Hanya tutor yang lolos verifikasi dokumen yang tampil di pencarian | G2, G5 |
| Data tercatat rapi | Pesanan, pembayaran, komisi, dan riwayat status tersimpan di basis data dengan aturan data yang dijaga constraint | G3, G7 |
| Dasar laporan terpadu | View laporan transaksi, rating, dan keberhasilan pembayaran menjadi bahan data mart pada fase 3 | G6 |
| Bimbel fisik tidak terganggu | EduLink Tutor berjalan di cloud terpisah dari EduManage | G12 |
| Kepercayaan orang tua | Rating, ulasan, keluhan, dan kebijakan privasi terlihat jelas | G5, G7 |

## 6. Catatan dan risiko

| Risiko | Dampak pada model | Penanganan |
|---|---|---|
| Jumlah pesanan di bawah 18 per bulan | Komisi belum menutup biaya infrastruktur | Promosi ke orang tua siswa bimbel yang sudah ada; evaluasi bulanan selama pilot |
| Biaya transaksi payment gateway lebih tinggi dari asumsi | Titik impas naik | Pilih metode pembayaran dengan biaya tetap rendah; hitung ulang saat kontrak payment gateway |
| Pemakaian Railway naik saat trafik tinggi | TCO naik | Pantau tagihan bulanan; pindah ke VPS lokal atau Load Balancer (S12) bila lebih hemat |
| Komisi dianggap terlalu tinggi oleh tutor | Tutor eksternal enggan bergabung | Tabel kepekaan pada Bagian 4 menjadi bahan keputusan Divisi Keuangan |
