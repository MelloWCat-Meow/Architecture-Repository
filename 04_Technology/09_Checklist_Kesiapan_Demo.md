# Checklist Kesiapan Demo Day (P16)

> **Pemilik dokumen:** Network (Arron Willard Wijaya) | **Dipakai bersama:** Programmer + Database dan SA / UI-UX (pembawa demo live)

Checklist ini diperiksa H-1 dan 30 menit sebelum Demo Day. Setiap butir diberi tanda centang oleh penanggung jawabnya.

## 1. Aplikasi dan data

| No | Butir | Penanggung jawab | H-1 | H-30 menit |
|:-:|---|---|:-:|:-:|
| 1 | Staging dapat dibuka: https://edulink-production-5deb9567.up.railway.app | Network | [ ] | [ ] |
| 2 | Versi yang berjalan adalah v1.0 (commit `874e744`) | Programmer + Database | [ ] | [ ] |
| 3 | Data demo dikembalikan ke kondisi awal dengan `php artisan edulink:atur-ulang-data --force` | Programmer + Database | [ ] | |
| 4 | Akun demo dapat login: admin@edulink.test, siti.aminah@edulink.test, rina.marlina@edulink.test | QA | [ ] | [ ] |
| 5 | Kode promo BIMBEL10 aktif untuk demo CR-001 | Programmer + Database | [ ] | |
| 6 | Pesanan contoh berstatus Selesai tersedia untuk demo rating (TC18) | QA | [ ] | |
| 7 | Backup terakhir berhasil dan berkas checksum ada | Network | [ ] | |

## 2. Alur demo live (sesuai slide 7)

1. Orang tua mencari tutor dengan filter, membuka profil, dan memesan slot (skenario kunci: kurang dari 3 menit).
2. Tutor menerima pesanan.
3. Orang tua membayar melalui halaman Konfirmasi pembayaran dan memakai kode promo.
4. Admin melihat ringkasan, verifikasi tutor, dan laporan komisi.

## 3. Rencana cadangan

| Gangguan | Cadangan | Penanggung jawab |
|---|---|---|
| Wi-Fi kampus terputus | Tethering ponsel (kuota minimal 2 GB) | Network |
| Railway tidak dapat diakses | Aplikasi lokal di laptop programmer melalui ngrok | Programmer + Database |
| Laptop atau aplikasi bermasalah | Video demo cadangan per peran (maksimal 3 menit) | Network, SA / UI-UX |
| Data demo berubah saat latihan | Atur ulang data dengan perintah pada butir 3 | Programmer + Database |

## 4. Perangkat

- Laptop presentasi terisi daya dan membawa pengisi daya.
- Adaptor HDMI atau USB-C.
- Pitch deck tersimpan di laptop dan di Google Drive.
