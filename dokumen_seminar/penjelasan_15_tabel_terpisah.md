# PENJELASAN STRUKTUR MASING-MASING 15 TABEL BASIS DATA (`percetakan_sablon`)

Berikut adalah penjelasan dan rincian struktur kolom untuk **masing-masing dari ke-15 tabel** pada database `percetakan_sablon` secara terpisah:

---

### 1. Tabel `categories` *(Inti Bisnis)*
Menyimpan daftar kategori layanan percetakan dan sablon (*Sablon Kaos, Banner & Spanduk, Brosur, Stiker, Buku*).

*Tabel 1. Struktur Tabel `categories`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `name` | `VARCHAR(255)` | *Unique Key*, nama kategori layanan |
| 3 | `created_at` | `TIMESTAMP` | Waktu pembuatan data (Nullable) |
| 4 | `updated_at` | `TIMESTAMP` | Waktu pembaruan data (Nullable) |

---

### 2. Tabel `products` *(Inti Bisnis)*
Menyimpan data master katalog produk, foto *mockup*, harga jual, stok, serta HPP modal bahan dan jasa desain.

*Tabel 2. Struktur Tabel `products`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `category_id` | `BIGINT UNSIGNED` | *Foreign Key* $\rightarrow$ `categories(id)` (`ON DELETE CASCADE`) |
| 3 | `name` | `VARCHAR(255)` | Nama produk percetakan atau sablon |
| 4 | `description` | `TEXT` | Deskripsi spesifikasi bahan (Nullable) |
| 5 | `image` | `VARCHAR(255)` | Path berkas foto *mockup* (Nullable) |
| 6 | `price` | `DECIMAL(12,2)` | Harga jual konsumen per unit |
| 7 | `material_cost` | `DECIMAL(12,2)` | HPP biaya bahan pokok (default `0.00`) |
| 8 | `design_fee` | `DECIMAL(12,2)` | HPP biaya jasa desain (default `0.00`) |
| 9 | `stock` | `INT` | Jumlah stok tersedia (default `0`) |
| 10 | `created_at` / `updated_at` | `TIMESTAMP` | Waktu buat dan ubah data (Nullable) |

---

### 3. Tabel `customers` *(Inti Bisnis)*
Menyimpan identitas pelanggan pemesan yang teridentifikasi unik melalui nomor WhatsApp (`628...`).

*Tabel 3. Struktur Tabel `customers`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `name` | `VARCHAR(255)` | Nama lengkap pelanggan |
| 3 | `whatsapp` | `VARCHAR(255)` | *Unique Key*, nomor WhatsApp format `628...` |
| 4 | `address` | `VARCHAR(255)` | Alamat pengiriman/pengambilan (Nullable) |
| 5 | `created_at` / `updated_at` | `TIMESTAMP` | Waktu buat dan ubah data (Nullable) |

---

### 4. Tabel `orders` *(Inti Bisnis)*
Tabel induk transaksi pesanan yang mencatat nomor resi unik, total tagihan, 6 fase produksi, skema bayar, bukti transfer, dan audit kasir.

*Tabel 4. Struktur Tabel `orders`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `order_number` | `VARCHAR(255)` | *Unique Key*, format `ORD-YYYYMMDD-XXX` |
| 3 | `customer_id` | `BIGINT UNSIGNED` | *Foreign Key* $\rightarrow$ `customers(id)` (`ON DELETE CASCADE`) |
| 4 | `total_amount` | `DECIMAL(12,2)` | Total nominal belanja (default `0.00`) |
| 5 | `status` | `VARCHAR(50)` | Fase produksi (default `'menunggu_desain'`) |
| 6 | `payment_status` | `VARCHAR(50)` | Status pelunasan (default `'belum'`) |
| 7 | `payment_method` | `VARCHAR(50)` | Metode bayar (`'transfer'` / `'cash'`) |
| 8 | `payment_type` | `VARCHAR(50)` | Skema bayar (`'dp_50'` / `'full_100'` / `'cash'`) |
| 9 | `dp_amount` | `DECIMAL(12,2)` | Nominal uang muka / terbayar (default `0.00`) |
| 10 | `remaining_amount` | `DECIMAL(12,2)` | Sisa tagihan pelunasan (default `0.00`) |
| 11 | `payment_proof` | `VARCHAR(255)` | Path berkas bukti transfer (Nullable) |
| 12 | `payment_confirmed_at` | `TIMESTAMP` | Waktu pengesahan kasir (Nullable) |
| 13 | `payment_confirmed_by` | `VARCHAR(100)` | Nama kasir pengonfirmasi (Nullable) |
| 14 | `created_at` / `updated_at` | `TIMESTAMP` | Waktu buat dan ubah data (Nullable) |

---

### 5. Tabel `order_items` *(Inti Bisnis)*
Menyimpan rincian item produk dalam setiap pesanan beserta jumlah, spesifikasi, dan file desain *custom*.

*Tabel 5. Struktur Tabel `order_items`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `order_id` | `BIGINT UNSIGNED` | *Foreign Key* $\rightarrow$ `orders(id)` (`ON DELETE CASCADE`) |
| 3 | `product_id` | `BIGINT UNSIGNED` | *Foreign Key* $\rightarrow$ `products(id)` (`ON DELETE CASCADE`) |
| 4 | `quantity` | `INT` | Jumlah pesanan (default `1`) |
| 5 | `specification` | `TEXT` | Catatan ukuran/warna/konsep (Nullable) |
| 6 | `design_file` | `VARCHAR(255)` | Path file desain *custom* (Nullable) |
| 7 | `price` | `DECIMAL(12,2)` | Harga satuan saat transaksi |
| 8 | `created_at` / `updated_at` | `TIMESTAMP` | Waktu buat dan ubah data (Nullable) |

---

### 6. Tabel `order_status_histories` *(Inti Bisnis)*
Menyimpan riwayat kronologis perubahan status produksi untuk ditampilkan pada fitur **Lacak Pesanan (`/lacak`)**.

*Tabel 6. Struktur Tabel `order_status_histories`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `order_id` | `BIGINT UNSIGNED` | *Foreign Key* $\rightarrow$ `orders(id)` (`ON DELETE CASCADE`) |
| 3 | `status` | `VARCHAR(50)` | Status fase produksi yang dicatat |
| 4 | `note` | `VARCHAR(255)` | Catatan riwayat dari workshop (Nullable) |
| 5 | `created_at` | `TIMESTAMP` | Waktu perubahan (default `CURRENT_TIMESTAMP`) |

---

### 7. Tabel `users` *(Inti Bisnis)*
Menyimpan akun pengguna internal sistem (**Admin Toko** dan **Pemilik Toko / Owner**).

*Tabel 7. Struktur Tabel `users`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `name` | `VARCHAR(255)` | Nama lengkap pengguna |
| 3 | `email` | `VARCHAR(255)` | *Unique Key*, email login |
| 4 | `role` | `ENUM('admin','owner')` | Hak akses peran (default `'admin'`) |
| 5 | `email_verified_at` | `TIMESTAMP` | Waktu verifikasi email (Nullable) |
| 6 | `password` | `VARCHAR(255)` | Kata sandi terenkripsi *hash* |
| 7 | `remember_token` | `VARCHAR(100)` | Token sesi *remember me* (Nullable) |
| 8 | `created_at` / `updated_at` | `TIMESTAMP` | Waktu buat dan ubah data (Nullable) |

---

### 8. Tabel `sessions` *(Infrastruktur Laravel)*
Menyimpan sesi login admin/owner dan menampung data keranjang belanja sementara pelanggan.

*Tabel 8. Struktur Tabel `sessions`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `VARCHAR(255)` | *Primary Key* ID sesi peramban |
| 2 | `user_id` | `BIGINT UNSIGNED` | Indeks referensi ke `users(id)` (Nullable) |
| 3 | `ip_address` | `VARCHAR(45)` | Alamat IP pengguna (Nullable) |
| 4 | `user_agent` | `TEXT` | Informasi browser perangkat (Nullable) |
| 5 | `payload` | `LONGTEXT` | Data sesi login dan keranjang belanja |
| 6 | `last_activity` | `INT` | Indeks stempel waktu aktivitas terakhir |

---

### 9. Tabel `password_reset_tokens` *(Infrastruktur Laravel)*
Menyimpan kode token sementara apabila pengguna internal melakukan reset kata sandi.

*Tabel 9. Struktur Tabel `password_reset_tokens`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `email` | `VARCHAR(255)` | *Primary Key*, email pemohon reset |
| 2 | `token` | `VARCHAR(255)` | Kode token keamanan reset password |
| 3 | `created_at` | `TIMESTAMP` | Waktu pembuatan token (Nullable) |

---

### 10. Tabel `migrations` *(Infrastruktur Laravel)*
Mencatat riwayat eksekusi skrip migrasi basis data (17 langkah migrasi) agar skema lokal dan hosting konsisten.

*Tabel 10. Struktur Tabel `migrations`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `INT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `migration` | `VARCHAR(255)` | Nama file skrip migrasi |
| 3 | `batch` | `INT` | Nomor urut gelombang migrasi (Batch 1–8) |

---

### 11. Tabel `cache` *(Infrastruktur Laravel)*
Menyimpan salinan data *cache* sementara untuk mempercepat performa pembacaan aplikasi.

*Tabel 11. Struktur Tabel `cache`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `key` | `VARCHAR(255)` | *Primary Key*, kunci unik data *cache* |
| 2 | `value` | `MEDIUMTEXT` | Nilai data *cache* yang disimpan |
| 3 | `expiration` | `INT` / `BIGINT` | Indeks batas waktu kedaluwarsa *cache* |

---

### 12. Tabel `cache_locks` *(Infrastruktur Laravel)*
Mengunci proses penulisan *cache* secara atomik agar tidak terjadi bentrok akses bersamaan.

*Tabel 12. Struktur Tabel `cache_locks`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `key` | `VARCHAR(255)` | *Primary Key*, kunci penguncian proses |
| 2 | `owner` | `VARCHAR(255)` | Identitas proses pemilik kunci (*lock*) |
| 3 | `expiration` | `INT` / `BIGINT` | Indeks batas waktu penguncian |

---

### 13. Tabel `jobs` *(Infrastruktur Laravel)*
Menampung antrean tugas latar belakang (*background queue jobs*) agar proses web tetap cepat.

*Tabel 13. Struktur Tabel `jobs`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `queue` | `VARCHAR(255)` | Indeks nama jalur antrean |
| 3 | `payload` | `LONGTEXT` | Data tugas yang akan dieksekusi |
| 4 | `attempts` | `SMALLINT UNSIGNED` | Jumlah percobaan eksekusi tugas |
| 5 | `reserved_at` | `INT UNSIGNED` | Waktu tugas mulai diambil worker (Nullable) |
| 6 | `available_at` / `created_at` | `INT UNSIGNED` | Waktu tugas tersedia & dibuat |

---

### 14. Tabel `job_batches` *(Infrastruktur Laravel)*
Mengelompokkan beberapa tugas antrean massal beserta pelacakan status selesai atau gagalnya.

*Tabel 14. Struktur Tabel `job_batches`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `VARCHAR(255)` | *Primary Key* ID kelompok antrean |
| 2 | `name` | `VARCHAR(255)` | Nama kelompok antrean (*batch*) |
| 3 | `total_jobs` / `pending_jobs` | `INT` | Total tugas dan sisa tugas yang menunggu |
| 4 | `failed_jobs` / `failed_job_ids` | `INT` / `LONGTEXT` | Jumlah dan daftar ID tugas yang gagal |
| 5 | `options` | `MEDIUMTEXT` | Opsi konfigurasi *batch* (Nullable) |
| 6 | `cancelled_at` / `created_at` / `finished_at` | `INT` | Stempel waktu batal, buat, dan selesai |

---

### 15. Tabel `failed_jobs` *(Infrastruktur Laravel)*
Mencatat detail pesan galat apabila ada tugas antrean latar belakang yang gagal diproses server.

*Tabel 15. Struktur Tabel `failed_jobs`*

| **No** | **Nama Kolom** | **Tipe Data** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `uuid` | `VARCHAR(255)` | *Unique Key*, pengenal unik tugas gagal |
| 3 | `connection` | `VARCHAR(255)` | Nama koneksi antrean |
| 4 | `queue` | `VARCHAR(255)` | Nama jalur antrean |
| 5 | `payload` | `LONGTEXT` | Data tugas yang gagal dijalankan |
| 6 | `exception` | `LONGTEXT` | Detail pesan error (*stack trace*) |
| 7 | `failed_at` | `TIMESTAMP` | Waktu terjadinya kegagalan (default `CURRENT_TIMESTAMP`) |
