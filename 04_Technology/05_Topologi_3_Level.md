# Topologi To-Be 3 Level (Network)

Berdasarkan arahan perbaikan, arsitektur Topologi To-Be disederhanakan menjadi 3 level utama untuk memudahkan pemahaman alur keamanan dan infrastruktur (khususnya dalam konteks presentasi investor). 

Tiga level tersebut meliputi **Edge & Security Layer**, **Application Layer**, dan **Data Layer**. Arsitektur lengkap dapat dilihat pada gambar di bawah ini:

![Topologi To-Be 3 Level](assets/Topologi_3_level_presen.png)

### Penjelasan 3 Level:
1. **Level 1 (Edge & Security Layer):** Gerbang terdepan aplikasi. Mencakup Internet, DNS, Firewall/WAF (anti-hacker), dan Load Balancer (pembagi trafik). Tujuannya melindungi aplikasi dari serangan luar.
2. **Level 2 (Application Layer):** Merupakan otak logika bisnis. Terdiri dari API Gateway, Marketplace Core (Laravel 13), SSO/Identity Provider, dan Integration Adapter. Komponen ini terisolasi dari database langsung.
3. **Level 3 (Data Layer):** Benteng data rahasia. Terdiri dari Database EduLink dan Object Storage. Database dikunci total dan **hanya** bisa diakses oleh aplikasi di Level 2 (tidak bisa diakses langsung dari internet).

**Integrasi Eksternal:** 
- Terdapat koneksi aman VPN menuju sistem lama (EduManage On-Premise).
- Terdapat koneksi API menuju layanan pihak ketiga (Payment Gateway).

*Pemisahan 3 level ini menjamin bahwa jika terjadi lonjakan trafik atau serangan di Level 1/2, data pada sistem lama (EduManage) dan database marketplace tetap aman.*
