# Matriks Keterlacakan (Traceability)

> **Pemilik dokumen:** CEO / PO (Indah Khoerunisa), disusun bersama SA / UI-UX, Programmer + Database, dan QA

Matriks ini menelusuri setiap fitur dari masalah nyata mitra sampai bukti uji dan tabel data, sesuai rantai ketelusuran pada slide Sprint Akhir: masalah → KPI → proses → use case → user story → test case → data.

| Masalah | KPI | Proses | Use case | User story | Test case | Tabel utama | Status |
|---|---|:-:|---|:-:|---|---|---|
| M1, M2, M3 | KPI 2 | T2 | UC01 Registrasi dan login | US01 | TC01–TC04 | akun_pengguna, siswa | Lolos |
| M5 | KPI 1 | T1 | UC02 Pendaftaran tutor | US02 | TC05–TC06 | tutor, dokumen_verifikasi | Lolos |
| M5 | KPI 1 | T1 | UC03 Verifikasi tutor | US03 | TC07–TC08 | tutor, riwayat_verifikasi_tutor | Lolos |
| M2, M4 | KPI 1 | T1 | UC04 Profil dan jadwal | US04 | TC09–TC10 | profil_tutor, jadwal_ketersediaan | Lolos |
| M2, M3 | KPI 2 | T2 | UC05 Pencarian | US05 | TC11–TC12 | tutor, v_rating_tutor | Lolos |
| M2, M3 | KPI 2 | T2 | UC06, UC07 Pemesanan dan tanggapan | US06 | TC13–TC15 | pesanan, jadwal_ketersediaan | Lolos |
| M6 | KPI 2, KPI 3 | T2 | UC08 Pembayaran | US07 | TC16–TC17 | pembayaran, komisi_biaya_layanan | Lolos |
| M5, M7 | – | T2 | UC09 Rating dan ulasan | US08 | TC18 | rating_ulasan | Lolos |
| M7 | KPI 2, KPI 3 | – | UC10 Pemantauan dan keluhan | – | SUS admin | keluhan, 3 view laporan | SUS admin 77,5 |
| M2 (CR-001) | KPI 2 | T2 | UC06, UC08 dengan kode promo | – | Uji CR-001 | kode_promo, pesanan.potongan | Rilis v1.0 |

**Kode masalah:** M1 layanan berpusat di bimbel fisik; M2 belum ada marketplace; M3 EduManage hanya internal; M4 risiko data ganda; M5 tutor eksternal belum punya jalur verifikasi; M6 pembayaran digital dan komisi belum didukung; M7 pelaporan belum mencakup marketplace.

**Sumber bukti:** [Hasil uji black-box](../07_Evidence/Hasil_Uji_Black_Box.md), [Pengujian SUS](../07_Evidence/Pengujian_Usability_SUS_EduLink_Tutor.md), [User Story](../03_Application/User%20Story.md), [daftar tabel](../02_Data/daftar-tabel.md).

---

## Matriks keterlacakan versi laporan akhir (BR → FR/NFR → ENT → APP → TC)

Tabel ini sama dengan Tabel 6.3 laporan akhir. Kode BR adalah kebutuhan bisnis, FR/NFR kebutuhan fungsional dan non-fungsional, ENT entitas data, APP komponen aplikasi, dan TC kasus uji black box.

| BR | FR / NFR | Entitas (ENT) | Komponen (APP) | Teknologi | Kasus uji (TC) | Status |
|---|---|---|---|---|---|---|
| BR-01 Cari dan bandingkan tutor | FR-04, FR-05, NFR-03, NFR-06 | ENT-03, ENT-05, ENT-06, ENT-11 | APP-01, APP-02, APP-04 | edulink-web, MySQL | TC-09–TC-12, SUS | Terpenuhi |
| BR-02 Pesan jadwal online | FR-06, FR-07, FR-12, NFR-05 | ENT-06, ENT-07, ENT-13 | APP-01, APP-02, APP-04 | edulink-web, MySQL | TC-13–TC-15 | Terpenuhi |
| BR-03 Pendaftaran dan verifikasi tutor | FR-02, FR-03 | ENT-03, ENT-04 | APP-02, APP-03, APP-07 | edulink-web, volume privat | TC-05–TC-08 | Terpenuhi |
| BR-04 Pembayaran dan komisi | FR-08, FR-11, NFR-05, NFR-07 | ENT-08, ENT-09, ENT-10 | APP-04, APP-06 | Webhook HMAC, backup harian | TC-16, TC-17 | Terpenuhi (simulasi) |
| BR-05 Akses per peran | FR-01, NFR-01, NFR-02 | ENT-01 | APP-05 | HTTPS Railway Edge | TC-01–TC-04 | Terpenuhi |
| BR-06 Rating, ulasan, keluhan | FR-09, FR-10 | ENT-11, ENT-12 | APP-01, APP-03 | edulink-web, worker | TC-18 | Terpenuhi |
| BR-07 Laporan transaksi | FR-10, NFR-08 | ENT-07, ENT-08, ENT-09 | APP-03, APP-11 | View laporan MySQL | SUS admin | Sebagian |
| BR-08 Integrasi EduManage | NFR-04 | ENT-03, ENT-05 | APP-08 | API Gateway, VPN | – (fase 2) | Ditunda |
