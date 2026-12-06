# Draf Deployment Diagram MVP (Network)

Draf deployment diagram menunjukkan penempatan komponen MVP EduLink Tutor pada Railway. Susunannya terdiri atas tiga zona: zona klien, zona Railway (layanan aplikasi dan database), serta zona luar (GitHub dan pembayaran sandbox). 

Aplikasi telah berhasil dideploy dan dapat diakses secara publik melalui tautan berikut:
**URL Staging:** [https://edulink-production-5deb9567.up.railway.app/](https://edulink-production-5deb9567.up.railway.app/)

![Draf Deployment Diagram](assets/deployment_diagram.png)

### Node dan Komponen yang Dideploy
| Node | Komponen | Keterangan |
| :--- | :--- | :--- |
| Perangkat klien | Halaman orang tua, tutor, portal admin | Dibuka via browser di laptop/ponsel. |
| Railway Edge | Domain *.up.railway.app | Pintu masuk HTTPS/TLS dari internet. |
| Layanan aplikasi | Aplikasi Laravel (MVC, Service, Middleware) | Dideploy otomatis dari cabang `main`. Fitur Serverless aktif. |
| Volume aplikasi | Folder `storage` | Menyimpan dokumen verifikasi & foto tutor (0.5 GB). |
| Layanan database | MySQL/PostgreSQL | Tidak terbuka ke internet, hanya via jaringan privat Railway. |
| Repositori GitHub | Kode sumber `main` | Memicu build & deploy otomatis. |
| Layanan pembayaran | Sandbox | Simulasi pembayaran tanpa uang sungguhan. |

### Jalur Komunikasi Antarnode
| No | Dari | Ke | Protokol |
| :--- | :--- | :--- | :--- |
| 1 | Klien | Railway Edge | HTTPS (port 443). |
| 2 | Railway Edge | Layanan aplikasi | HTTP internal ke port `PORT`. |
| 3 | Layanan aplikasi | Layanan database | Jaringan privat (`*.railway.internal`), port 3306/5432. |
| 4 | Layanan aplikasi | Volume aplikasi | Mount folder `storage`. |
| 5 | GitHub | Layanan aplikasi | Build otomatis & migrasi DB. |
| 6 | Layanan aplikasi | Pembayaran sandbox | REST API HTTPS / Webhook. |
| 7 | Tim (Programmer/Network)| Dasbor Railway | Pemantauan log & kredit. |
