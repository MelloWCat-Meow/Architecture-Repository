# Topologi Jaringan As-Is dan To-Be (Network)

## 1. Topologi As-Is di Lokasi Mitra
Lokasi mitra adalah kantor dan bimbel PT EduLink Teknologi Indonesia di Kota Jambi. Kondisi saat ini (As-Is) digambarkan berdasarkan skenario pada laporan: EduManage berjalan di dalam perusahaan, staf mengelola data siswa, tutor, jadwal, dan pembayaran melalui EduManage, sedangkan komunikasi dengan orang tua dan tutor memakai WhatsApp Business atau kedatangan langsung.

![Topologi Jaringan As-Is](assets/topologi_as_is.png)

## 2. Topologi To-Be
Pada kondisi target (To-Be), EduLink Tutor ditempatkan pada lingkungan cloud (layanan komputasi berbasis internet) yang terpisah dari EduManage. Pemisahan ini dipilih agar lonjakan pengguna pada marketplace tidak mengganggu operasional bimbel yang sudah berjalan. Komunikasi antara cloud dan server EduManage hanya melalui API Gateway (pintu penghubung antar-sistem) dan jalur aman VPN (Virtual Private Network).

![Topologi Jaringan To-Be](assets/topologi_to_be.png)

### Komponen Jaringan dan Infrastruktur Target
| Komponen | Fungsi | Status |
| :--- | :--- | :--- |
| Server dan database EduManage | Menyimpan data operasional bimbel. | Sudah ada |
| Router/VPN kantor | Menghubungkan kantor ke cloud melalui jalur aman. | Perlu diatur |
| Firewall/WAF dan HTTPS/TLS | Menyaring serangan dan mengenkripsi komunikasi pengguna. | Baru |
| API Gateway dan Integration Adapter | Mengatur pertukaran data EduLink Tutor dan EduManage. | Baru |
| Aplikasi marketplace (VM/container) | Menjalankan layanan inti, login, dan notifikasi. | Baru |
| Database EduLink Tutor dan penyimpanan berkas | Menyimpan data marketplace dan dokumen verifikasi. | Baru |
| Backup, monitoring, dan logging | Mencadangkan data dan memantau layanan. | Baru |
| Lingkungan Development, Staging, Production | Memisahkan pengembangan, pengujian, dan layanan nyata. | Baru |
| Pembayaran, video belajar, WhatsApp, email/push | Layanan pendukung dari pihak ketiga. | Pihak ketiga |

## 3. Keterkaitan Komponen dengan Kebutuhan Non-Fungsional (NFR)
| NFR | Komponen yang menjawab | Cara Uji |
| :--- | :--- | :--- |
| Keamanan | Firewall/WAF, HTTPS/TLS, VPN kantor, API Gateway | Uji akses per peran; cek HTTPS; dokumen verifikasi hanya admin/pemilik |
| Perlindungan data pribadi | Database EduLink Tutor terpisah, penyimpanan berkas | Pemeriksaan isi data uji (hanya data tiruan) |
| Kinerja | VM/container aplikasi, database terpisah | Ukur waktu muat halaman utama/pencarian ≤3 detik |
| Ketersediaan | Pemisahan cloud dari EduManage, antrean data | Simulasi EduManage tidak tersedia |
| Keandalan data | Backup, monitoring, logging | Uji pemesanan berulang pada jadwal yang sama |
| Kemudahan penggunaan | HTTPS, akses publik marketplace | Uji di ponsel dan laptop |
