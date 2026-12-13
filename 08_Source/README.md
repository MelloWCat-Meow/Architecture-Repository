# **08_Source**  
Folder ini berisi rujukan kode sumber **EduLink Tutor** beserta dokumentasi teknis aplikasi.  
**Penanggung jawab:** Programmer + Database (Muhamad Maulana Riski)  |  **Repositori aplikasi:** [github.com/MelloWCat-Meow/EduLink](https://github.com/MelloWCat-Meow/EduLink "https://github.com/MelloWCat-Meow/EduLink")  
## **Repositori aplikasi**  
  
|  |  |  
| - | - |  
| **Keterangan** |  **Isi** |  
| Alamat |  [https://github.com/MelloWCat-Meow/EduLink](https://github.com/MelloWCat-Meow/EduLink "https://github.com/MelloWCat-Meow/EduLink") |  
| Tech stack |  Laravel 13 (PHP 8.4), Blade, Tailwind CSS 4, Vite, MySQL 8 / MariaDB (lihat ADR-001) |  
| Aturan cabang |  main (versi stabil), dev (fitur yang siap diuji bersama), feature/\* (satu cabang per fitur) |  
| Penggabungan kode |  Melalui pull request ke dev yang ditinjau minimal satu anggota lain |  
| Cara menjalankan |  Lihat [README repositori aplikasi](https://github.com/MelloWCat-Meow/EduLink#readme "https://github.com/MelloWCat-Meow/EduLink#readme") |  
| Versi saat ini |  v1.0 (branch main, commit 874e744, 7 Desember 2026), termasuk CR-001 kode promo; riwayat perubahan ada di CHANGELOG |
| Deployment |  Railway, dari branch main (lihat 04_Technology/06_Log_Deploy_Railway.md) |
| Lingkungan uji QA |  Branch feature/QA-Test, dijalankan lokal dan dibagikan lewat ngrok; tidak digabung ke main |  
  
## **Dokumentasi teknis**  
  
|  |  |  |  
| - | - | - |  
| **No** |  **Dokumen** |  **Isi singkat** |  
| 1 |  [Arsitektur aplikasi](arsitektur.md) |  Struktur data, alur status, komponen, dan perbedaannya dengan arsitektur target |  
| 2 |  [Daftar layar](daftar-layar.md) |  Seluruh layar aplikasi per peran dan kaitannya dengan prototipe Figma |  
| 3 |  [Status proyek](status-proyek.md) |  Pemetaan modul ke rancangan sistem, hasil pengujian, dan keterbatasan Beta |  
| 4 |  [Daftar route](daftar-route.md) |  121 route aplikasi per peran: metode, URL, controller, middleware, otorisasi, dan fungsi |
| 5 |  [Alur program](alur-program.md) |  Alur dari registrasi sampai pesanan selesai, per peran, dengan logika aplikasi di tiap langkah |
| 6 |  [CHANGELOG](CHANGELOG.md) |  Riwayat versi dan perubahan aplikasi per pull request |  
  
## **Sumber dokumen**  
Dokumen 1 sampai 3 adalah salinan folder docs repositori aplikasi per commit 874e744. Dokumen 4 sampai 6 disusun dari kode yang sama. Kamus data ada di folder 02_Data.  
