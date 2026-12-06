# Log Deployment & Troubleshooting Railway (Network)

Dokumen ini mencatat proses deployment aplikasi EduLink Tutor ke lingkungan staging menggunakan layanan Platform as a Service (PaaS) **Railway** pada tanggal 6 Desember 2026.

## Informasi Deployment
- **URL Staging:** [https://edulink-production-5deb9567.up.railway.app/](https://edulink-production-5deb9567.up.railway.app/)
- **Status:** Berhasil (Live)

## Catatan Kendala dan Penyelesaian (Troubleshooting)

Selama proses deployment pertama hingga berhasil live, terdapat beberapa kendala teknis yang diselesaikan oleh tim Network dan Programmer:

1. **Error 500 (Server Error) saat pertama kali diakses**
   - **Penyebab:** Variabel lingkungan `APP_KEY` belum diset dan koneksi ke database belum dikonfigurasi dengan benar.
   - **Solusi:** Menambahkan `APP_KEY` di tab Variables Railway (hasil *generate* dari lokal) dan memastikan `DB_CONNECTION`, `DB_HOST`, serta kredensial database telah sesuai.

2. **Mixed Content Error (HTTP vs HTTPS)**
   - **Penyebab:** Aplikasi berada di balik *load balancer* Railway, sehingga Laravel mengira berjalan di HTTP, bukan HTTPS. Browser memblokir *favicon* dan aset yang dimuat lewat HTTP.
   - **Solusi:** Menambahkan variabel lingkungan `TRUSTED_PROXIES=*` dan mengubah `APP_URL` menjadi `https://...` di dashboard Railway. Hal ini memaksa Laravel menghasilkan tautan yang aman (HTTPS).

3. **Error `Call to undefined function App\Services\bcdiv()` saat Seeding**
   - **Penyebab:** Ekstensi PHP `bcmath` belum aktif di server Railway, padahal aplikasi menggunakan fungsi tersebut untuk perhitungan matematika presisi tinggi.
   - **Solusi:** Menambahkan `"ext-bcmath": "*"` ke dalam file `composer.json` pada bagian *require*, lalu melakukan *redeploy*. Ekstensi otomatis terpasang oleh Nixpacks.

4. **Database Kosong Setelah Deploy**
   - **Penyebab:** Railway tidak menjalankan perintah seeder secara otomatis saat proses deployment selesai.
   - **Solusi:** Masuk ke dalam *container* Railway menggunakan Railway CLI (`railway ssh --service EduLink`), kemudian menjalankan perintah `php artisan db:seed --force` secara manual untuk memasukkan data *dummy* ke database staging.
