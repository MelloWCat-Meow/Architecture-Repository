# Dua Opsi Hosting beserta Biaya (Network)

Pada Sprint Akhir, MVP dijalankan di komputer lokal. Karena waktu pengerjaan hanya empat minggu (P13 sampai P16), hosting untuk MVP dibatasi pada kebutuhan demo dan pengujian (black box testing dan SUS). Tim memilih **Railway**, yaitu layanan PaaS (Platform as a Service) yang dapat mendeploy aplikasi Laravel langsung dari GitHub, menyediakan database, dan memberikan alamat HTTPS secara otomatis. Dua opsi yang dibandingkan adalah dua paket Railway, yaitu Opsi 1 paket Free Trial dan Opsi 2 paket Hobby.

### Estimasi Pemakaian Sumber Daya per Bulan
| Komponen | Asumsi Pemakaian | Tarif Railway | Biaya per Bulan (US$) |
| :--- | :--- | :--- | :--- |
| RAM layanan aplikasi | 0,25 GB, menyala terus | US$10 per GB | 2,50 |
| RAM layanan database | 0,3 GB, menyala terus | US$10 per GB | 3,00 |
| CPU kedua layanan | 0,04 vCPU (0,02 + 0,02) | US$20 per vCPU | 0,80 |
| Volume | 1 GB | US$0,15 per GB | 0,15 |
| Lalu lintas keluar | 2 GB | US$0,05 per GB | 0,10 |
| **Total (menyala terus)** | | | **6,55** |
| **Total (Serverless app 30%)** | App aktif ±30% waktu | 0,75 + 3,00 + 0,52 + 0,15 + 0,10 | **4,52** |

### Biaya Opsi 1 dan Opsi 2 selama Sprint Akhir (Kurs Rp18.200/US$)
| Unsur Biaya | Opsi 1: Free Trial | Opsi 2: Hobby |
| :--- | :--- | :--- |
| Biaya langganan | US$0 | US$5 per bulan |
| Kredit pemakaian | US$5 satu kali (30 hari) | US$5 per bulan |
| Perkiraan pemakaian | US$4,52 (Serverless) | US$4,52 sampai US$6,55 |
| Tagihan tambahan | Tidak ada. Layanan berhenti bila kredit habis. | Maksimal US$1,55 bila menyala terus |
| **Total biaya 4 minggu** | **Rp0** | **Rp91.000 s.d. Rp119.210** |

**Keputusan:** Tim memilih **Opsi 1 (Free Trial)** karena tanpa biaya dan cukup untuk MVP. Opsi 2 (Hobby) menjadi cadangan bila kredit habis sebelum P16. Network memeriksa sisa kredit di dashboard Railway setiap stand-up.
