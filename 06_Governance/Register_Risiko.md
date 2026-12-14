# Register Risiko EduLink Tutor

> **Pemilik dokumen:** CEO / PO (Indah Khoerunisa) | **Ditinjau:** setiap pertemuan Change Control Board | **Acuan:** Tabel 4.8 Laporan Tugas Akhir TOGAF, [Rencana implementasi dan migrasi](../05_Opportunities/04_Rencana_Implementasi_dan_Migrasi.md)

Skala kemungkinan dan dampak: Rendah, Sedang, Tinggi.

| No | Risiko | Kemungkinan | Dampak | Mitigasi | Pemilik | Status |
|:-:|---|:-:|:-:|---|---|---|
| R1 | Data tutor atau jadwal EduManage tidak konsisten saat integrasi | Sedang | Tinggi | Pembersihan data, penetapan data owner, aturan sinkronisasi (WP1) | CEO/PO, Database | Terbuka (fase 2) |
| R2 | EduManage tidak tersedia saat transaksi | Sedang | Sedang | Antrean dan pengiriman ulang di API Gateway | Network | Terbuka (fase 2) |
| R3 | Kebocoran data anak dan transaksi | Rendah | Tinggi | Data anonim di Dev/Staging, enkripsi rekening, akses per peran, HTTPS | Network, Database | Terkendali |
| R4 | Pembayaran gagal atau selisih rekonsiliasi | Sedang | Tinggi | Uji sandbox, tanda tangan webhook HMAC, rekonsiliasi Divisi Keuangan | Programmer | Terbuka (fase 3) |
| R5 | Pengguna belum siap (adopsi rendah) | Sedang | Sedang | Panduan pengguna, pelatihan, pilot terbatas, perbaikan dari temuan SUS | SA / UI-UX | Sebagian |
| R6 | Kinerja menurun saat trafik naik | Rendah | Sedang | Pemantauan, Load Balancer bila diperlukan, pemisahan dari on-premise | Network | Terbuka (fase 3) |
| R7 | Kehilangan data basis data | Rendah | Tinggi | Backup harian, salinan mingguan di luar Railway, RTO 15 menit teruji | Network, Database | Terkendali |
| R8 | Railway atau koneksi terganggu saat Demo Day | Sedang | Tinggi | ngrok dari komputer lokal, video demo, internet cadangan ([checklist](../04_Technology/09_Checklist_Kesiapan_Demo.md)) | Network | Terkendali |
| R9 | Akses payment gateway berizin terlambat | Sedang | Sedang | Pendaftaran akun merchant dimulai sejak fase 2 | CEO/PO | Terbuka |
| R10 | Perubahan lingkup tanpa kendali | Sedang | Sedang | Prosedur CR dan Change Control Board ([Change Management](Change_Management.md)) | CEO/PO | Terkendali |

**Risiko yang sudah terjadi selama Sprint Akhir:** gangguan deploy Railway (mixed content, APP_KEY, ekstensi bcmath) pada P14 ditangani melalui [log deploy](../04_Technology/06_Log_Deploy_Railway.md); anggota QA berhalangan hadir pada P15 ditangani dengan pembagian ulang pencatatan stand-up.
