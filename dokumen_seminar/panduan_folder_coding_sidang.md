# PANDUAN PERSIAPAN MENJELASKAN FOLDER CODING SAAT SEMINAR / SIDANG

Dokumen ini adalah **peta navigasi cepat VS Code** agar Anda tidak bingung mencari folder dan file ketika dosen penguji meminta: *"Coba buka source code-nya dan tunjukkan di mana proses X terjadi!"*

---

## 1. Gambaran Besar Struktur Folder Project Laravel (`D:\new web`)

Jika penguji menanyakan *"Jelaskan struktur folder coding kamu!"*, jelaskan berdasarkan **pola arsitektur MVC (Model–View–Controller)** berikut:

| Nama Folder Utama | Peran dalam Arsitektur | Isi Penting di Sistem Anda (CV Hari Dua Putra) |
| :--- | :--- | :--- |
| **`app/`** | **Otak / Logika Utama Aplikasi** | Berisi **Models** (tabel DB), **Controllers** (pengatur alur), **Services** (integrasi Fonnte WA API), **Events & Listeners** (pemicu WA otomatis), dan **Middleware** (keamanan hak akses). |
| **`routes/`** | **Peta Alamat URL Sistem** | File utama `routes/web.php` yang mengatur seluruh alamat URL untuk Pelanggan, Admin, Owner, dan Webhook WA. |
| **`resources/views/`** | **Tampilan Antarmuka (View / UI)** | Berisi seluruh file desain halaman web (`.blade.php`) yang terbagi menjadi folder `customer/`, `admin/`, `owner/`, `auth/`, dan `layouts/`. |
| **`database/`** | **Cetak Biru Database & Data Awal** | Berisi `migrations/` (17 skrip pembentuk 15 tabel DB) dan `seeders/` (`DatabaseSeeder.php` pengisi akun & produk awal). |
| **`config/`** | **Konfigurasi Layanan Eksternal** | File penting: `config/services.php` untuk membaca token WhatsApp API Fonnte & data rekening toko dari `.env`. |
| **`bootstrap/`** | **Inisialisasi Awal Framework** | File `bootstrap/app.php` yang mendaftarkan alias middleware `role` dan mengecualikan CSRF untuk endpoint `fonnte/webhook`. |
| **`storage/`** | **Penyimpanan Berkas Upload** | Folder `storage/app/public/` berisi subfolder `designs/` (file desain custom pelanggan), `payment_proofs/` (bukti transfer), dan `products/` (foto katalog). |
| **`public/`** | **Gerbang Akses Publik Web Server** | Pintu masuk utama aplikasi (`index.php`), `.htaccess`, serta jembatan `storage/` agar foto produk bisa tampil di browser. |

> [!NOTE]
> Folder seperti **`vendor/`** (library bawaan Laravel/Guzzle) dan **`node_modules/`** **tidak perlu dibuka** saat sidang—cukup jelaskan bahwa itu adalah folder pustaka dependensi pihak ketiga dari Composer/NPM.

---

## 2. Daftar 7 Tab Coding yang WAJIB Anda Buka Siap di VS Code Sebelum Sidang

Agar saat ditanya penguji Anda tinggal klik tab (tidak mencari-cari folder dari awal), buka **7 file kunci** ini terlebih dahulu di editor VS Code Anda:

1. **`routes/web.php`** *(Peta seluruh URL & batas hak akses)*
2. **`app/Http/Middleware/CheckRole.php`** *(Bukti keamanan pemisahan akses Admin vs Owner)*
3. **`app/Http/Controllers/Customer/CheckoutController.php`** *(Bukti transaksi atomik `DB::transaction`, hitung DP 50%, normalisasi WA `628...`, & kirim nota WA)*
4. **`app/Http/Controllers/Admin/OrderController.php`** *(Bukti konfirmasi bukti bayar kasir, blokir produksi sebelum dikonfirmasi, & update 6 fase status)*
5. **`app/Http/Controllers/Customer/TrackingController.php`** *(Bukti pelacakan mandiri `/lacak` & upload bukti susulan)*
6. **`app/Services/WhatsAppService.php`** + **`app/Listeners/SendWhatsAppNotification.php`** *(Bukti inti judul skripsi: integrasi Fonnte WhatsApp API & pemicu otomatis)*
7. **`app/Models/Order.php`** + **`app/Models/Product.php`** *(Bukti relasi database Eloquent & rumus HPP profit)*

---

## 3. Contekan "Jika Penguji Bertanya, Buka File Ini!" (Lokasi Tepat)

| Pertanyaan Penguji yang Sering Muncul | File yang Langsung Anda Buka di VS Code | Bagian / Baris Penting yang Ditunjukkan |
| :--- | :--- | :--- |
| **"Mana bukti kodingan integrasi WhatsApp API?"** | `app/Services/WhatsAppService.php` | Method `sendViaFonnte()` (baris 80–116) yang mengirim HTTP POST ke `https://api.fonnte.com/send` menggunakan token API dari `config/services.php`. |
| **"Bagaimana sistem kirim WA otomatis saat status pesanan diubah admin?"** | 1. `app/Http/Controllers/Admin/OrderController.php`<br>2. `app/Providers/AppServiceProvider.php`<br>3. `app/Listeners/SendWhatsAppNotification.php` | Tunjukkan alur **Event-Driven**: `OrderController` memanggil `OrderStatusUpdated::dispatch($order)` (baris 347) $\rightarrow$ didaftarkan di `AppServiceProvider` (baris 28–32) $\rightarrow$ ditangani oleh `SendWhatsAppNotification::handle()` yang mengirim rincian status & link `/lacak`. |
| **"Bagaimana cara kerja Chatbot auto-reply WhatsApp?"** | 1. `app/Http/Controllers/FonnteWebhookController.php`<br>2. `bootstrap/app.php` | Method `handle()` membaca nomor order dari pesan masuk pelanggan dan membalas JSON otomatis. Di `bootstrap/app.php` (baris 17–19), rute `fonnte/webhook` dikecualikan dari CSRF token agar server Fonnte bisa mengirim pesan masuk. |
| **"Mana proses penyimpanan transaksi Checkout & hitung DP 50%?"** | `app/Http/Controllers/Customer/CheckoutController.php` | Method `store()`:<br>- Baris 70–73: Normalisasi nomor `08...` menjadi `628...`.<br>- Baris 90–179: Pembungkus `DB::transaction()` agar simpan customer, order, item, dan histori status bersifat atomik.<br>- Baris 117–134: Perhitungan DP 50% (`ceil($totalAmount * 0.5)`) vs Lunas 100% vs Tunai. |
| **"Bagaimana validasi keamanan file desain yang diupload pelanggan?"** | `app/Http/Controllers/Customer/CartController.php` | Method `add()` (baris 32–60): aturan validasi hanya ekstensi `jpg,jpeg,png,pdf,ai,cdr,psd,zip` dengan ukuran maksimal `25600` KB (25 MB), disimpan ke `storage/app/public/designs/`. |
| **"Mana fitur pelacakan status pesanan oleh pelanggan?"** | `app/Http/Controllers/Customer/TrackingController.php` | Method `index()` (memungkinkan cari pakai nomor order dengan/tanpa simbol `#`, atau via nomor WhatsApp), `show()` (ambil status & linimasa), dan `uploadProof()` (upload bukti transfer susulan). |
| **"Bagaimana aturan agar admin tidak sembarangan ubah ke Proses Sablon sebelum bayar?"** | `app/Http/Controllers/Admin/OrderController.php` & `app/Models/Order.php` | Di `OrderController::update()` (baris 280–287) sistem menolak perubahan status selain *Menunggu Desain* jika pesanan transfer belum disahkan kasir (`payment_confirmed_at` masih kosong). Di `confirmPayment()` (baris 361–450) kasir mengesahkan bukti bayar dan mencatat nama kasir ke `payment_confirmed_by`. |
| **"Mana proteksi agar Admin tidak bisa membuka halaman Pemilik Toko (Owner)?"** | 1. `routes/web.php`<br>2. `app/Http/Middleware/CheckRole.php` | Di `routes/web.php` (baris 101) grup rute `/owner/*` memakai middleware `role:owner`, dan di `CheckRole.php` (baris 33–37) jika role bukan `owner`, sistem memblokir dengan `abort(403)`. |
| **"Mana perhitungan omzet, arus kas Transfer vs Tunai, dan HPP?"** | 1. `app/Http/Controllers/Owner/OwnerDashboardController.php`<br>2. `app/Models/Product.php` | Di `OwnerDashboardController::index()` ada agregasi `transferRevenue`, `cashRevenue`, AOV, MoM Growth, dan Top Products. Di `Product.php` (baris 58–83) ada rumus `getTotalCostAttribute()` & `getProfitPerUnitAttribute()`. |
| **"Mana kode tampilan halaman (Frontend) untuk pelanggan & admin?"** | Folder `resources/views/` | - Pelanggan: `resources/views/welcome.blade.php`, `customer/catalog.blade.php`, `customer/product-detail.blade.php`, `customer/cart.blade.php`, `customer/checkout.blade.php`, `customer/tracking.blade.php`<br>- Admin: `resources/views/admin/orders/show.blade.php`, `admin/reports/index.blade.php`<br>- Owner: `resources/views/owner/dashboard.blade.php` |

---

## 4. Tips Singkat Saat Diminta Menjelaskan Kode di Depan Penguji

1. **Mulai dari Peta Besar (`routes/web.php`), Baru Masuk ke Detail:** Saat disuruh membuka kode, jangan langsung membuka file panjang. Mulai dari `routes/web.php` (tunjukkan *"Ini rute alamat webnya Bu/Pak, ketika `/checkout` diakses, Laravel memanggil `CheckoutController`"*) lalu `Ctrl + Klik` nama controllernya di VS Code untuk langsung melompat ke file tersebut! Terlihat sangat profesional!
2. **Jangan Hafalkan Semua Kode Baris demi Baris:** Penguji Sistem Informasi tidak menilai hafalan sintaks titik koma, melainkan apakah Anda **paham alur logikanya** (*Request masuk di Route $\rightarrow$ divalidasi di Middleware/Controller $\rightarrow$ disimpan di Model/Database $\rightarrow$ dikirim notifikasi via Service/Event $\rightarrow$ ditampilkan di View*).
3. **Kaitkan dengan Judul Skripsi:** Selalu arahkan penjelasan coding Anda ke 2 kata kunci judul: **Transaksi** (`CartController` + `CheckoutController` + `OrderController`) dan **Pelacakan Berbasis WhatsApp API** (`TrackingController` + `OrderStatusUpdated` + `SendWhatsAppNotification` + `WhatsAppService` + `FonnteWebhookController`).
