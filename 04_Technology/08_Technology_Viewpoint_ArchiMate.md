# Technology Viewpoint ArchiMate EduLink Tutor

> **Pemilik dokumen:** Network (Arron Willard Wijaya) | **Notasi:** ArchiMate 3.2 | **Acuan:** [ADR-001](../06_Governance/ADR-001_Tech_Stack.md), [Deployment diagram](03_Deployment_Diagram.md), [Log deploy Railway](06_Log_Deploy_Railway.md)

Technology Viewpoint (sudut pandang teknologi) menunjukkan perangkat keras, perangkat lunak sistem, jaringan, dan artefak yang menjalankan aplikasi EduLink Tutor pada rilis v1.0, serta hubungannya dengan lapisan aplikasi. Diagram disusun dalam notasi ArchiMate 3.2 agar konsisten dengan pemodelan arsitektur pada Laporan Tugas Akhir TOGAF.

![Technology Viewpoint ArchiMate EduLink Tutor](assets/technology_viewpoint_archimate.png)

## 1. Elemen

| Elemen ArchiMate | Nama | Keterangan |
|---|---|---|
| Application Component | EduLink Tutor (A3–A6) | Aplikasi orang tua, tutor, portal admin, dan layanan inti dalam satu monolit modular |
| Device | Perangkat klien | Laptop atau ponsel pengguna dengan peramban web |
| Communication Network | Internet | Akses publik melalui HTTPS port 443 |
| Node + Technology Service | Railway Edge, layanan HTTPS/TLS | Pintu masuk publik `*.up.railway.app`, terminasi TLS |
| Node | Proyek Railway `edulink-production` | Wadah tiga layanan dan jaringan privat |
| Node + System Software + Artifact | edulink-web | PHP 8.4 dan Laravel 13; artefak kode v1.0 dari cabang `main`; volume storage untuk dokumen privat |
| Node + System Software + Technology Service | edulink-worker | Queue worker dan scheduler; menjalankan notifikasi, tugas terjadwal, dan backup harian 01.00 WIB |
| Node + System Software + Artifact | MySQL | MySQL 8; artefak basis data `edulink` (31 tabel, 3 view) dan berkas backup `.sql.gz` beserta checksum |
| Communication Network | Jaringan privat Railway | Menghubungkan ketiga layanan; basis data tidak terbuka ke internet |
| Node + Artifact | GitHub | Repositori EduLink cabang `main` yang memicu deploy otomatis |
| Device + System Software | Komputer pengembang | MariaDB lokal untuk development dan ngrok sebagai cadangan demo |

## 2. Hubungan

| Dari | Ke | Jenis | Arti |
|---|---|---|---|
| Peramban web | Internet | Association | Pengguna mengakses melalui HTTPS 443 |
| Internet | Railway Edge | Association | Lalu lintas publik masuk lewat Edge |
| Layanan HTTPS/TLS | EduLink Tutor | Serving | Layanan teknologi melayani komponen aplikasi |
| Kode EduLink v1.0 | EduLink Tutor | Realization | Artefak kode mewujudkan komponen aplikasi |
| Railway Edge | edulink-web | Flow | Permintaan diteruskan sebagai HTTP internal |
| edulink-web, edulink-worker, MySQL | Jaringan privat Railway | Association | Komunikasi antarlayanan hanya lewat jaringan privat |
| Repositori EduLink | edulink-web | Flow | Push ke `main` memicu build dan deploy |

## 3. Keterkaitan dengan kebutuhan non-fungsional

| Kebutuhan | Elemen yang menjawab |
|---|---|
| Keamanan | Layanan HTTPS/TLS, jaringan privat Railway, volume storage privat |
| Ketersediaan | Pemisahan dari EduManage, cadangan ngrok |
| Keandalan data | Backup harian, berkas checksum, simulasi pemulihan 11 menit |
| Keterpeliharaan | Deploy otomatis dari `main`, migrasi dan seeding pre-deploy |

## 4. Berkas model

- Gambar: [`assets/technology_viewpoint_archimate.png`](assets/technology_viewpoint_archimate.png) dan versi vektor [`assets/technology_viewpoint_archimate.svg`](assets/technology_viewpoint_archimate.svg).
- Model: [`EduLink_Technology_Viewpoint.xml`](EduLink_Technology_Viewpoint.xml) dalam format ArchiMate Open Exchange. Buka di Archi melalui **File > Import > Open Exchange XML Model** untuk mengubah diagram.
