# PANDUAN PERSIAPAN SEMINAR & SIDANG SKRIPSI
## Penerapan Nyata Metode Rapid Application Development (RAD) & Penjelasan 15 Tabel Basis Data

**Judul Skripsi:**  
**"Sistem Transaksi dan Pelacakan Status Pesanan Percetakan dan Sablon Berbasis WhatsApp API"**  
**Program Studi:** Sistem Informasi  
**Metode Pengembangan:** *Rapid Application Development* (RAD)  
**Studi Kasus:** Workshop Percetakan & Sablon CV Hari Dua Putra (Jombang)

---

## BAGIAN I: JAWABAN LENGKAP 12 FOKUS PERTANYAAN METODE RAD (BERDASARKAN PENERAPAN NYATA DI SISTEM ANDA)

---

### 1. Pengertian *Rapid Application Development* (RAD)
- **Secara Konsep:** RAD adalah model proses pengembangan perangkat lunak yang bersifat **inkremental (bertahap)** dan **iteratif (berulang cepat)** dengan penekanan pada siklus pembangunan yang singkat, keterlibatan langsung pengguna (*user*), serta penggunaan prototipe berulang agar sistem cepat digunakan dan langsung sesuai kebutuhan operasional.
- **Konteks di Skripsi Anda:** Dalam penelitian ini, RAD diterapkan untuk membangun sistem transaksi cetak/sablon, pelacakan pesanan mandiri, manajemen produksi kasir, analitik pemilik, serta integrasi WhatsApp API (Fonnte) menggunakan *framework* **Laravel 11** dalam waktu pengembangan yang efisien selama **± 3–4 minggu (November 2026)** melalui penyempurnaan bertahap bersama staf kasir dan pemilik **CV Hari Dua Putra**.

---

### 2. Alasan Memilih Metode RAD Dibandingkan Metode Waterfall

Jika dosen penguji bertanya: *"Kenapa pakai RAD, kenapa tidak pakai Waterfall saja?"*, berikut argumen terkuat berdasarkan kondisi nyata sistem Anda:

| Aspek Perbandingan | Metode *Waterfall* (Kurang Cocok) | Metode *RAD* (Tepat untuk Sistem Ini) |
| :--- | :--- | :--- |
| **Kebutuhan Fitur yang Dinamis** | Semua kebutuhan harus kaku dan final di awal; jika berubah harus mengulang dari analisis. | Di industri percetakan/sablon, aturan bisnis terus berkembang saat sistem diuji (misalnya tambahan fitur **DP 50% vs Lunas 100%**, **bantuan desain toko**, hingga **kalkulasi modal HPP bahan & desain**). RAD mengizinkan perubahan cepat antar iterasi. |
| **Integrasi Layanan Eksternal (WhatsApp API)** | Pengujian integrasi API baru dilakukan di fase paling akhir setelah seluruh kode selesai. | Dengan RAD, koneksi **WhatsApp API Fonnte** langsung diuji coba melalui prototipe sejak awal untuk memastikan format pesan nota digital dan *webhook auto-reply* terbaca jelas di HP pelanggan. |
| **Keterlibatan Pengguna (*Admin & Owner*)** | Pemilik dan admin kasir baru melihat sistem setelah 100% jadi (risiko revisi besar di akhir). | Admin kasir dan pemilik toko langsung mencoba prototipe per modul (katalog, kasir, dashboard owner) dan memberi masukan langsung sehingga hasilnya tepat guna. |
| **Waktu Pengembangan** | Proses linier memakan waktu lebih panjang dan kaku. | RAD memanfaatkan *framework* modern (**Laravel 11, Eloquent ORM, Bootstrap 5**) dan komponen siap pakai sehingga pembangunan sistem jauh lebih cepat (*rapid*). |

---

### 3. Tahapan RAD yang Digunakan dalam Penelitian

Metode RAD dalam penelitian ini mengacu pada **4 tahapan utama** (Kendall & Kendall / James Martin):

```mermaid
flowchart LR
    T1["1. Requirements Planning<br>(Perencanaan Kebutuhan)"] --> T2["2. User Design<br>(Desain Pengguna & Prototipe)"]
    T2 -->|"Iterasi Umpan Balik<br>(Revisi Desain Cepat)"| T3["3. Construction<br>(Konstruksi & Pengkodean Laravel)"]
    T3 -->|"Uji Coba Pengguna<br>(Admin & Owner)"| T2
    T3 --> T4["4. Cutover<br>(Pengujian Black Box & Implementasi Live)"]
```

1. ***Requirements Planning* (Perencanaan Kebutuhan)**
2. ***User Design* (Desain Pengguna)**
3. ***Construction* (Konstruksi)**
4. ***Cutover* (Implementasi / Peluncuran)**

---

### 4. Tahap 1: *Requirements Planning* (Perencanaan Kebutuhan)
- **Definisi:** Tahap awal mempertemukan pengembang dengan pemilik usaha dan admin kasir untuk mengidentifikasi masalah operasional, tujuan bisnis, ruang lingkup sistem, dan kebutuhan fungsional serta non-fungsional.
- **Penerapan Nyata di Skripsi Anda:**
  1. **Identifikasi Masalah di CV Hari Dua Putra:**
     - Pencatatan pesanan masih manual (nota kertas rawan hilang dan chat WhatsApp menumpuk).
     - Admin kasir kewalahan membalas chat pelanggan yang menanyakan progres cetak (*"Pesanan saya sudah sampai mana?"*).
     - Tidak adanya transparansi rincian modal bahan baku vs ongkos desain bagi pemilik usaha.
  2. **Penetapan Kebutuhan Fungsional & Aktor:**
     - Menetapkan **3 aktor manusia** (**Pelanggan**, **Admin Toko/Kasir**, **Pemilik Toko/Owner**) dan **1 aktor sistem eksternal** (**Gateway WhatsApp Fonnte**).
     - Merumuskan fitur kunci: katalog & simulasi diskon grosir, unggah desain *custom* (maks 25 MB), *checkout* tanpa wajib login (*zero-friction*), pembayaran Transfer (DP 50% / Lunas) vs Tunai, pelacakan mandiri `/lacak`, notifikasi WhatsApp otomatis, manajemen 6 fase produksi, serta laporan analitik keuangan & HPP.

---

### 5. Tahap 2: *User Design* (Desain Pengguna)
- **Definisi:** Tahap perancangan sistem secara visual bersama pengguna menggunakan pemodelan UML dan pembuatan prototipe antarmuka agar alur kerja disepakati sebelum atau seiring proses koding.
- **Penerapan Nyata di Skripsi Anda:**
  1. **Perancangan Pemodelan UML:** Menyusun **Use Case Diagram** (9 Use Case inti: UC-1 s/d UC-9 / 12 skenario), **Activity Diagram** (*swimlane* 5 alur proses bisnis), **Sequence Diagram** (6 alur interaksi *controller-model-WhatsApp*), dan **Class Diagram**.
  2. **Desain Basis Data (ERD & LRS):** Merancang struktur tabel yang ternormalisasi hingga 3NF (tabel inti `users`, `categories`, `customers`, `products`, `orders`, `order_items`, `order_status_histories`).
  3. **Prototipe Antarmuka (*UI Prototyping*) & Umpan Balik Pengguna:**
     - Pelanggan dirancang tidak perlu membuat akun (*login*) saat checkout agar tidak ribet; cukup menggunakan nomor WhatsApp sebagai identitas unik (`628...`).
     - Admin meminta tampilan status pesanan dibagi menjadi **6 fase jelas** (*Menunggu Desain, Proses Sablon, Finishing, Siap Diambil, Dikirim, Selesai*) dan ada tombol cetak nota fisik.
     - Pemilik toko meminta grafik tren omzet, pemisahan arus kas (*Transfer Bank vs Tunai Kasir*), dan pengisian HPP terpisah (bahan pokok vs jasa desain).

---

### 6. Tahap 3: *Construction* (Konstruksi)
- **Definisi:** Tahap inti pengembangan sistem menggunakan bahasa pemrograman, *framework*, basis data, dan integrasi API secara **iteratif (bertahap)** di mana setiap umpan balik dari admin/owner langsung diimplementasikan ke dalam kode program.
- **Penerapan Nyata (Bukti Iterasi Nyata di Kode & Migrasi Sistem Anda!):**  
  Jika penguji menanyakan bukti iterasi RAD pada sistem Anda, Anda bisa menunjukkan riwayat perkembangan struktur database (`database/migrations`) dan *controller* berikut:
  1. **Iterasi 1 — Fondasi Sistem & Katalog Dasar (Awal November 2026):**
     - Membangun arsitektur Laravel 11 MVC, autentikasi peran ganda (`admin` dan `owner` via *middleware* `CheckRole`), halaman katalog produk (`CatalogController`), keranjang (`CartController`), dan manajemen data dasar (`DashboardController`, `CategoryController`, `ProductController`).
  2. **Iterasi 2 — Penambahan Kustomisasi Desain Percetakan (3 November 2026):**
     - Karena order percetakan/sablon membutuhkan berkas cetak dari konsumen, ditambahkan kolom `specification` dan `design_file` di tabel `order_items` (maksimal unggah 25 MB untuk JPG, PNG, PDF, CDR, AI, PSD, ZIP), opsi *"Bantuan Desain Toko"*, serta kolom foto *mockup* (`image`) di `products`.
  3. **Iterasi 3 — Penyempurnaan Fase Pengiriman, Skema Pembayaran & DP (20–22 November 2026):**
     - Setelah uji coba prototipe bersama kasir, status pesanan yang awalnya hanya 4 tahap diperluas ke `VARCHAR(50)` agar mendukung status *Sedang Dikirim* dan *Selesai*.
     - Ditambahkan dukungan metode pembayaran **Transfer Bank** (opsi **DP 50%** dan **Lunas 100%** + unggah `payment_proof`) vs **Tunai di Kasir** (`payment_method = 'cash'`).
  4. **Iterasi 4 — Modul HPP, Audit Pengesahan Kasir & Integrasi Penuh WhatsApp API (23 November 2026):**
     - Atas permintaan pemilik toko, ditambahkan kolom `material_cost` dan `design_fee` pada tabel `products` (`ProductCostController` & `OwnerDashboardController`) untuk memantau margin keuntungan riil.
     - Ditambahkan kolom `payment_confirmed_at` dan `payment_confirmed_by` pada tabel `orders` beserta aturan bisnis yang **memblokir pengerjaan sablon jika bukti transfer belum dikonfirmasi oleh kasir**.
     - Menghubungkan **Event `OrderStatusUpdated` $\rightarrow$ Listener `SendWhatsAppNotification` $\rightarrow$ `WhatsAppService` (Fonnte API)** untuk notifikasi otomatis saat checkout maupun pergantian status, ditambah `FonnteWebhookController` untuk *chatbot auto-reply* cek resi via WhatsApp.

---

### 7. Tahap 4: *Cutover* (Implementasi)
- **Definisi:** Tahap pengujian menyeluruh (*testing*), konversi data, pelatihan pengguna (*admin & owner*), hingga pengoperasian sistem ke lingkungan *live* (*hosting/production*).
- **Penerapan Nyata di Skripsi Anda:**
  1. **Pengujian Fungsional (*Black Box Testing*):** Melakukan pengujian sistem tanpa melihat kode pada seluruh **9 Use Case (UC-1 s/d UC-9)** dengan **54 skenario uji (TC-01 s/d TC-54)** mencakup login, simulasi diskon grosir, upload file desain 25 MB, transaksi checkout DP/Lunas, pelacakan `/lacak`, notifikasi WhatsApp Fonnte, aturan blokir kasir, hingga dashboard analitik owner — seluruhnya memperoleh status **100% Sesuai**.
  2. **Inisialisasi Data & Konversi Sistem (*Database Seeding*):** Mengisi akun resmi (`admin@cvhari.dua` dan `pemilik@cvhari.dua`), 5–6 kategori layanan, 8 produk katalog percetakan beserta tarif HPP riil melalui `DatabaseSeeder.php`.
  3. **Pelatihan Pengguna & Peluncuran Online (*Deployment*):** Membimbing staf admin kasir (cara verifikasi bukti bayar, update 6 fase produksi, cetak nota) dan pemilik toko (cara membaca grafik omzet & menyesuaikan HPP), serta mengunggah sistem secara online ke domain **cvhariduaputra.my.id** agar dapat digunakan langsung oleh pelanggan.

---

### 8. Ringkasan Matriks Penerapan Setiap Tahapan RAD

| Tahap RAD | Aktivitas Nyata pada Skripsi Anda | Hasil / Luaran (*Deliverable*) di Sistem |
| :--- | :--- | :--- |
| **1. *Requirements Planning*** | Wawancara pemilik & admin kasir CV Hari Dua Putra; identifikasi masalah nota kertas, pertanyaan progres via chat manual, dan kurangnya laporan HPP. | Daftar kebutuhan 3 aktor (Pelanggan, Admin, Owner) + WhatsApp API; batasan 6 fase produksi & skema DP 50% / Lunas. |
| **2. *User Design*** | Pemodelan UML, desain ERD 3NF, dan perancangan UI interaktif yang langsung direview oleh kasir dan pemilik toko. | Use Case Diagram, 5 Activity Diagram, 6 Sequence Diagram, Class Diagram, Desain Basis Data, & Prototipe Antarmuka Web. |
| **3. *Construction*** | Pengkodean iteratif Laravel 11 + Blade + MySQL + JavaScript kalkulator grosir + integrasi WhatsApp Fonnte API & Webhook. | 17 skrip migrasi DB, seluruh Controller (`Customer`, `Admin`, `Owner`, `FonnteWebhook`), `WhatsAppService`, Event/Listener, & tampilan web responsif. |
| **4. *Cutover*** | Pengujian *Black Box* (54 Test Case TC-01 s/d TC-54), pengisian data master (`DatabaseSeeder`), *deployment* hosting, dan serah terima ke CV Hari Dua Putra. | Hasil pengujian **100% Sesuai**, website live (`cvhariduaputra.my.id`), akun admin & owner aktif, serta sistem siap operasional. |

---

### 9. Keterlibatan Pengguna dalam Proses Pengembangan
Keberhasilan RAD sangat bergantung pada peran aktif *user*:
1. **Pemilik Toko (*Owner*):** Terlibat pada tahap *Requirements Planning* dalam menentukan pemisahan laporan kas tunai vs transfer, struktur modal HPP (bahan & jasa desain), serta memvalidasi tampilan Dashboard Eksekutif pada tahap *User Design* & *Cutover*.
2. **Admin Toko (*Kasir & Operator*):** Terlibat aktif menguji prototipe halaman pesanan, memberikan masukan penting agar pesanan **transfer tidak boleh masuk tahap produksi sebelum dikonfirmasi kasir**, menetapkan 6 status fase produksi yang sesuai kondisi lapangan workshop, serta mengecek format cetak nota kasir.
3. **Simulasi Peran Pelanggan:** Diuji untuk memastikan alur pemesanan tanpa login (*zero-friction*), kejelasan simulasi diskon grosir, kemudahan upload file desain 25 MB, serta keterbacaan pesan nota WhatsApp di ponsel.

---

### 10. Kelebihan dan Kekurangan Metode RAD

**Kelebihan Metode RAD (yang dirasakan dalam penelitian ini):**
1. **Waktu Pengembangan Lebih Cepat:** Dengan memanfaatkan *framework* Laravel 11 dan iterasi cepat, sistem transaksi kompleks + WhatsApp API selesai tepat waktu.
2. **Akurasi Kebutuhan Tinggi:** Revisi seperti penambahan DP 50%, blokir status kasir, dan biaya HPP langsung ditemukan saat prototipe diuji kasir/owner, bukan setelah proyek berakhir.
3. **Meminimalkan Risiko Kesalahan Sistem:** Integrasi pihak ketiga seperti **Fonnte WhatsApp API** langsung teruji sejak awal pengkodean.
4. **Pengguna Cepat Beradaptasi:** Admin dan owner sudah terbiasa melihat sistem sejak tahap prototipe sehingga saat tahap *Cutover* tidak canggung lagi.

**Kekurangan Metode RAD (yang perlu diantisipasi):**
1. **Ketergantungan pada Ketersediaan Pengguna:** Jika pemilik/admin toko sibuk di workshop, jadwal diskusi evaluasi prototipe bisa tertunda.
2. **Risiko Perubahan Lingkup (*Scope Creep*):** Karena mudah menambah fitur antar iterasi, batasan masalah harus dijaga agar fitur tidak melebar ke luar topik (misal belum mengintegrasikan API ongkir logistik atau payment gateway otomatis).
3. **Kurang Cocok untuk Sistem Skala Sangat Besar (Enterprise Kompleks):** RAD lebih optimal untuk sistem informasi UMKM/menengah dengan tim kecil dan target waktu yang jelas.

---

### 11. Alasan RAD Sesuai dengan Kebutuhan Penelitian Ini
RAD sangat sesuai dengan penelitian ini karena:
1. **Objek Penelitian adalah UMKM Percetakan (CV Hari Dua Putra)** yang membutuhkan solusi cepat untuk mendigitalkan pencatatan transaksi dan mengurangi keluhan pelanggan tanpa mengganggu pekerjaan cetak harian terlalu lama.
2. **Sistem Memiliki Proses Bisnis Spesifik Percetakan** (kustomisasi ukuran/warna, upload file desain grafis besar, pilihan bantuan desain, skema DP 50% vs Lunas) yang perlu divalidasi langsung lewat prototipe bersama admin toko.
3. **Membutuhkan Pengujian Nyata Integrasi Eksternal (WhatsApp API Gateway)** secara iteratif agar pesan notifikasi nota dan *chatbot* pelacakan benar-benar berjalan mulus di perangkat nyata.

---

### 12. Hubungan Metode RAD dengan Pengembangan Sistem Transaksi dan Pelacakan Pesanan
Secara langsung, metode RAD memengaruhi kualitas dua fitur utama judul skripsi Anda:
- **Pada Sistem Transaksi Percetakan:** Iterasi pada tahap *User Design* dan *Construction* melahirkan fitur **kalkulator diskon grosir real-time**, **unggah file desain custom**, serta **skema pembayaran Transfer (DP 50% / Lunas) dan Tunai** dengan validasi keamanan `DB::transaction` dan audit konfirmasi kasir — semuanya lahir dari kebutuhan riil workshop saat mengevaluasi prototipe.
- **Pada Sistem Pelacakan Status Berbasis WhatsApp API:** Pendekatan *rapid prototyping* memungkinkan alur **Event-Driven (`OrderStatusUpdated` $\rightarrow$ `SendWhatsAppNotification`)** terintegrasi cepat ke halaman publik `/lacak` maupun *chatbot webhook* `/fonnte/webhook`, sehingga setiap kali kasir menggeser salah satu dari **6 fase produksi**, pelanggan otomatis mendapat kabar secara *real-time* di WhatsApp tanpa membebani admin kasir.

---
---

## BAGIAN II: PENJELASAN LENGKAP MENGENAI DATABASE DI SISTEM INI (KENAPA ADA "15 FOLDER / TABEL"?)

Banyak mahasiswa bingung saat membuka **phpMyAdmin** (atau melihat isi database hosting/lokal) karena melihat ada **15 daftar item/tabel** di bawah database `percetakan_sablon` (padahal saat merancang ERD di skripsi tabel yang kita bahas biasanya hanya 6–7 tabel utama).

Di phpMyAdmin, ikon di sebelah kiri yang bertumpuk terlihat seperti **"15 folder/ikon tabel"**. Itu BUKAN error dan BUKAN folder yang berantakan — melainkan **15 Tabel Resmi Database** yang terbagi menjadi **2 kelompok**:
- **6 Tabel Inti Penelitian / Bisnis Percetakan** *(Tabel buatan kita sendiri untuk transaksi, produk, & pelacakan)*.
- **9 Tabel Sistem Bawaan Framework Laravel** *(Tabel otomatis bawaan Laravel 11 agar login, session keranjang belanja, cache, dan antrean sistem berjalan aman)*.

Berikut penjelasan fungsi lengkap ke-15 tabel tersebut satu per satu:

---

### Kelompok A: 6 Tabel Inti Bisnis Percetakan & Pelacakan (Skripsi Anda)

Ini adalah tabel utama yang menyimpan data usaha **CV Hari Dua Putra** dan menjadi fokus desain basis data di Bab III & Bab IV skripsi Anda:

| No | Nama Tabel di Database | Fungsi & Kegunaan Nyata dalam Sistem |
| :---: | :--- | :--- |
| **1** | **`categories`** | Menyimpan daftar **kategori layanan cetak & sablon** (contoh: *Sablon Kaos & Apparel, Cetak Banner & Spanduk Outdoor, Sticker Vinyl*, dll) agar produk katalog tersusun rapi. |
| **2** | **`products`** | Menyimpan **data master produk katalog**, meliputi nama produk, deskripsi bahan, gambar *mockup*, harga jual konsumen (`price`), stok, serta **Harga Pokok Produksi (HPP)** berupa biaya bahan pokok (`material_cost`) dan jasa desain (`design_fee`). |
| **3** | **`customers`** | Menyimpan **identitas pelanggan pemesan** (nama, nomor WhatsApp yang dinormalisasi menjadi format unik `628...`, dan alamat). Karena nomor WA diset unik, sistem otomatis mengenali pelanggan lama tanpa mewajibkan login. |
| **4** | **`orders`** | Tabel **induk transaksi pesanan**. Menyimpan nomor pesanan unik (`ORD-YYYYMMDD-XXX`), relasi ke `customers`, total nominal belanja, status fase pengerjaan (`status`), status bayar (`payment_status`), metode bayar (`transfer` vs `cash`), skema bayar (`dp_50` / `full_100`), nominal DP, sisa pelunasan, foto bukti transfer (`payment_proof`), serta **stempel waktu & nama kasir yang mengonfirmasi**. |
| **5** | **`order_items`** | Tabel **rincian item per pesanan**. Karena 1 nomor pesanan (`orders`) bisa berisi lebih dari 1 produk, tabel ini menyimpan tiap produk yang dibeli, jumlah (`quantity`), catatan spesifikasi ukuran/warna (`specification`), lokasi file desain *custom* (`design_file`), dan harga saat dibeli. |
| **6** | **`order_status_histories`** | Tabel **catatan riwayat (*audit trail*) pelacakan status**. Setiap kali admin mengubah status pengerjaan (misal dari *Menunggu Desain* $\rightarrow$ *Proses Sablon* $\rightarrow$ *Finishing* $\rightarrow$ *Siap Diambil*), waktu dan catatan perubahannya direkam kronologis di tabel ini untuk ditampilkan pada halaman **Lacak Pesanan (`/lacak`)**. |

---

### Kelompok B: 9 Tabel Pendukung Bawaan Framework Laravel (Sistem & Keamanan)

Saat kita menginstal Laravel 11 dan menjalankan perintah `php artisan migrate`, Laravel otomatis membuatkan 9 tabel sistem berikut agar website berjalan cepat, aman, dan stabil:

| No | Nama Tabel di Database | Fungsi & Mengapa Tabel Ini Ada |
| :---: | :--- | :--- |
| **7** | **`users`** | Menyimpan **akun pengguna internal sistem** yang bisa *login* (yaitu akun **Admin Toko** dan akun **Pemilik Toko / Owner**), lengkap dengan email, password terenkripsi *Bcrypt*, dan kolom `role` (`admin` atau `owner`). |
| **8** | **`sessions`** | Sangat penting! Karena di file `.env` diatur `SESSION_DRIVER=database`, tabel ini menyimpan **status sesi login Admin/Owner** serta **data keranjang belanja sementara pelanggan** sebelum mereka menekan tombol *checkout*. |
| **9** | **`migrations`** | Tabel **catatan riwayat perubahan struktur database**. Di dalam tabel ini tercatat **17 baris riwayat migrasi** (Batch 1 sampai Batch 8) yang menjadi bukti evolusi pembuatan tabel sistem dari tanggal 2 Nov sampai 23 Nov 2026. |
| **10** | **`password_reset_tokens`** | Tabel keamanan bawaan Laravel untuk menampung kode token sementara apabila suatu saat pengguna internal menggunakan fitur lupa/reset kata sandi. |
| **11** | **`cache`** | Menyimpan data *cache* (salinan cepat sementara) di database untuk mempercepat performa pembacaan aplikasi tanpa membebani query berulang. |
| **12** | **`cache_locks`** | Berpasangan dengan tabel `cache` untuk melakukan penguncian proses (*atomic lock*) agar tidak terjadi bentrok penulisan data pada waktu bersamaan. |
| **13** | **`jobs`** | Menampung daftar **antrean pekerjaan latar belakang (*queue jobs*)** jika sistem menjalankan proses berat di belakang layar agar halaman web tidak lemot saat diakses user. |
| **14** | **`job_batches`** | Mengelompokkan beberapa antrean pekerjaan (`jobs`) yang dijalankan dalam satu paket proses massal. |
| **15** | **`failed_jobs`** | Mencatat detail log apabila ada pekerjaan antrean latar belakang (`jobs`) yang gagal dieksekusi oleh server, guna memudahkan teknisi melacak penyebab eror. |

---

### Cara Menjawab dengan Cerdas Jika Dosen Bertanya Soal "Kenapa Tabel di Database Ada 15, Padahal di ERD Hanya 7–8?"

Gunakan kalimat ini saat seminar/sidang agar terdengar sangat menguasai materi teknis:

> *"Benar Bapak/Ibu, pada implementasi fisik DBMS MySQL / phpMyAdmin terdapat total **15 tabel**.*
>
> *Dari 15 tabel tersebut, **7 tabel utama** (`users`, `categories`, `customers`, `products`, `orders`, `order_items`, dan `order_status_histories`) adalah entitas inti yang kami rancang khusus untuk menjalankan proses transaksi percetakan, penyimpanan desain, perhitungan HPP, dan pelacakan status berbasis WhatsApp API.*
>
> *Sedangkan **8 tabel lainnya** (`sessions`, `migrations`, `cache`, `cache_locks`, `jobs`, `job_batches`, `failed_jobs`, dan `password_reset_tokens`) merupakan tabel infrastruktur standar bawaan framework **Laravel 11** yang digunakan oleh framework untuk mengelola sesi keranjang belanja pelanggan (`sessions`), pelacakan versi skema (`migrations`), kinerja cache, serta antrean sistem (*queue*). Pada diagram ERD konseptual skripsi, fokus utama yang digambarkan adalah entitas bisnisnya agar alur relasi data lebih jelas dan mudah dipahami."*

> [!NOTE]
> **Catatan Tambahan Mengenai Folder `D:\new web\database\` di Laptop:**
> Jika yang Anda maksud adalah isi di dalam folder kode **`D:\new web\database\`** pada VS Code:
> - Folder `database/migrations/` berisi **17 file skrip PHP** (pencipta & pengubah ke-15 tabel di atas secara bertahap sesuai iterasi RAD).
> - Folder `database/seeders/` berisi `DatabaseSeeder.php` untuk mengisi data awal akun admin, owner, 5 kategori, dan 7 produk awal secara otomatis.
> - Folder `database/factories/` berisi *blueprint* pembuat data uji (*dummy data generator*).
