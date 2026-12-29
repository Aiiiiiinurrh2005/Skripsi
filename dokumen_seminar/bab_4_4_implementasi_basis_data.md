# BAB IV: PENGUJIAN DAN PEMBAHASAN

## 4.4 Implementasi Basis Data

Implementasi basis data merupakan tahap penerjemahan rancangan konseptual (*Entity Relationship Diagram*) dan rancangan logis ke dalam skema fisik basis data (*Physical Data Model*) pada sistem manajemen basis data (*Database Management System / DBMS*). Basis data pada Sistem Informasi Pemesanan dan Manajemen Produksi Percetakan & Sablon **CV Hari Dua Putra** diimplementasikan menggunakan **MySQL / MariaDB** dengan *storage engine* **InnoDB** yang mendukung penuh transaksi atomik berstandar **ACID** (*Atomicity, Consistency, Isolation, Durability*) serta penegakan integritas referensial kunci asing (*Foreign Key Constraints*).

Pengelolaan struktur skema tabel dilakukan menggunakan fitur **Laravel Migration System**, yang memungkinkan pelacakan versi skema (*schema versioning*), otomatisasi pembuatan tabel, penambahan indeks (*indexing*), serta konsistensi tipe data secara terprogram tanpa manipulasi manual yang rentan kesalahan.

---

### 4.4.1 Diagram Relasi Antar Tabel (Physical Data Model)

Struktur relasi fisik antar tabel yang diimplementasikan pada database `percetakan_sablon` digambarkan melalui diagram *Physical Data Model* berikut:

```mermaid
erDiagram
    users ||--o{ orders : "confirms_payment (1:N)"
    categories ||--o{ products : "categorizes (1:N)"
    customers ||--o{ orders : "places (1:N)"
    orders ||--|{ order_items : "contains (1:N)"
    products ||--o{ order_items : "ordered_in (1:N)"
    orders ||--|{ order_status_histories : "tracks (1:N)"

    users {
        bigint id PK "Auto Increment"
        string name "Nama Pengguna"
        string email UK "Email Unik Login"
        enum role "admin, owner"
        timestamp email_verified_at "Verifikasi Email"
        string password "Bcrypt Hash"
        string remember_token "Remember Me"
        timestamp created_at "Waktu Buat"
        timestamp updated_at "Waktu Ubah"
    }

    categories {
        bigint id PK "Auto Increment"
        string name UK "Nama Kategori Unik"
        timestamp created_at "Waktu Buat"
        timestamp updated_at "Waktu Ubah"
    }

    customers {
        bigint id PK "Auto Increment"
        string name "Nama Pelanggan"
        string whatsapp UK "Nomor WhatsApp Unik (628...)"
        string address "Alamat Pelanggan"
        timestamp created_at "Waktu Buat"
        timestamp updated_at "Waktu Ubah"
    }

    products {
        bigint id PK "Auto Increment"
        bigint category_id FK "Relasi categories.id"
        string name "Nama Produk"
        text description "Deskripsi Spesifikasi"
        string image "Path Foto Mockup"
        decimal price "Tarif Harga Jual (12,2)"
        decimal material_cost "HPP Biaya Bahan Pokok (12,2)"
        decimal design_fee "HPP Biaya Jasa Desain (12,2)"
        int stock "Kapasitas Stok (Pcs)"
        timestamp created_at "Waktu Buat"
        timestamp updated_at "Waktu Ubah"
    }

    orders {
        bigint id PK "Auto Increment"
        string order_number UK "Nomor Pesanan Unik (ORD-YYYYMMDD-XXX)"
        bigint customer_id FK "Relasi customers.id"
        decimal total_amount "Total Nilai Transaksi (12,2)"
        string status "Fase Produksi (menunggu_desain, dll)"
        string payment_status "Status Bayar (belum, menunggu_konfirmasi, dp, lunas)"
        string payment_method "Metode Bayar (transfer, cash)"
        string payment_type "Skema Bayar (dp_50, full_100, cash)"
        decimal dp_amount "Nominal DP Masuk (12,2)"
        decimal remaining_amount "Sisa Tagihan Pelunasan (12,2)"
        string payment_proof "Path Berkas Bukti Transfer"
        timestamp payment_confirmed_at "Waktu Konfirmasi Kasir"
        string payment_confirmed_by "Nama Kasir Pemeriksa"
        timestamp created_at "Waktu Buat"
        timestamp updated_at "Waktu Ubah"
    }

    order_items {
        bigint id PK "Auto Increment"
        bigint order_id FK "Relasi orders.id (Cascade)"
        bigint product_id FK "Relasi products.id (Cascade)"
        int quantity "Jumlah Pesanan"
        text specification "Catatan Spek Ukuran/Warna"
        string design_file "Path Berkas Desain Custom"
        decimal price "Harga Satuan Saat Transaksi (12,2)"
        timestamp created_at "Waktu Buat"
        timestamp updated_at "Waktu Ubah"
    }

    order_status_histories {
        bigint id PK "Auto Increment"
        bigint order_id FK "Relasi orders.id (Cascade)"
        string status "Status Fase Pengerjaan"
        string note "Catatan Workshop / Tracking"
        timestamp created_at "Waktu Stempel Perubahan"
    }
```

---

### 4.4.2 Kamus Data Struktur Tabel Fisik (*Data Dictionary*)

Berikut adalah perincian kamus data (*data dictionary*) untuk masing-masing tabel fisik yang diimplementasikan pada sistem:

---

#### 1. Kamus Data Tabel `users`
Tabel `users` berfungsi untuk menyimpan data pengguna internal sistem yang memiliki hak akses (*Role-Based Access Control / RBAC*) sebagai Admin Workshop maupun Pemilik Toko (*Owner*).
- **Primary Key**: `id`
- **Unique Key**: `email`

**Tabel 4.10 Struktur Tabel Fisik users**

| **No.** | **Nama Field** | **Tipe Data** | **Null** | **Default** | **Keterangan** |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | `id` | BIGINT(20) UNSIGNED | NO | Auto Increment | Kunci primer (*Primary Key*) akun pengguna |
| 2 | `name` | VARCHAR(255) | NO | None | Nama lengkap pengguna sistem |
| 3 | `email` | VARCHAR(255) | NO | None | Alamat email unik untuk kredensial login |
| 4 | `role` | ENUM('admin', 'owner') | NO | 'admin' | Peran hak akses otorisasi sistem |
| 5 | `email_verified_at` | TIMESTAMP | YES | NULL | Waktu verifikasi email akun |
| 6 | `password` | VARCHAR(255) | NO | None | Kata sandi terenkripsi hash *Bcrypt* |
| 7 | `remember_token` | VARCHAR(100) | YES | NULL | Token sesi *remember me* peramban |
| 8 | `created_at` | TIMESTAMP | YES | NULL | Waktu pembuatan data akun pengguna |
| 9 | `updated_at` | TIMESTAMP | YES | NULL | Waktu pembaruan data akun pengguna |

---

#### 2. Kamus Data Tabel `categories`
Tabel `categories` berfungsi untuk mengelompokkan produk percetakan dan sablon ke dalam kategori layanan resmi (*Sablon Kaos & Apparel, Cetak Banner & Spanduk Outdoor, Cetak Brosur & Flyer, Sticker Vinyl & Label, Buku Kalender & Jilid*).
- **Primary Key**: `id`
- **Unique Key**: `name`

**Tabel 4.11 Struktur Tabel Fisik categories**

| **No.** | **Nama Field** | **Tipe Data** | **Null** | **Default** | **Keterangan** |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | `id` | BIGINT(20) UNSIGNED | NO | Auto Increment | Kunci primer (*Primary Key*) kategori |
| 2 | `name` | VARCHAR(255) | NO | None | Nama kategori produk percetakan (Unik) |
| 3 | `created_at` | TIMESTAMP | YES | NULL | Waktu pembuatan data kategori |
| 4 | `updated_at` | TIMESTAMP | YES | NULL | Waktu pembaruan data kategori |

---

#### 3. Kamus Data Tabel `customers`
Tabel `customers` berfungsi untuk mencatat identitas pelanggan yang melakukan transaksi pemesanan melalui website atau kasir toko.
- **Primary Key**: `id`
- **Unique Key**: `whatsapp`

**Tabel 4.12 Struktur Tabel Fisik customers**

| **No.** | **Nama Field** | **Tipe Data** | **Null** | **Default** | **Keterangan** |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | `id` | BIGINT(20) UNSIGNED | NO | Auto Increment | Kunci primer (*Primary Key*) pelanggan |
| 2 | `name` | VARCHAR(255) | NO | None | Nama pemesan / konsumen |
| 3 | `whatsapp` | VARCHAR(255) | NO | None | Nomor WhatsApp unik (format standar `628...`) |
| 4 | `address` | VARCHAR(255) | YES | NULL | Alamat pengiriman atau keterangan pengambilan |
| 5 | `created_at` | TIMESTAMP | YES | NULL | Waktu pendaftaran pertama pelanggan |
| 6 | `updated_at` | TIMESTAMP | YES | NULL | Waktu pembaruan data pelanggan |

---

#### 4. Kamus Data Tabel `products`
Tabel `products` menyimpan katalog produk cetak dan sablon yang ditawarkan kepada konsumen, lengkap dengan tarif harga jual, kapasitas stok, serta data Harga Pokok Produksi (HPP) internal yang terdiri dari Biaya Bahan Pokok dan Biaya Jasa Desain.
- **Primary Key**: `id`
- **Foreign Key**: `category_id` mereferensi ke `categories(id)` ON DELETE CASCADE

**Tabel 4.13 Struktur Tabel Fisik products**

| **No.** | **Nama Field** | **Tipe Data** | **Null** | **Default** | **Keterangan** |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | `id` | BIGINT(20) UNSIGNED | NO | Auto Increment | Kunci primer (*Primary Key*) produk |
| 2 | `category_id` | BIGINT(20) UNSIGNED | NO | None | Kunci asing (*Foreign Key*) ke tabel `categories` |
| 3 | `name` | VARCHAR(255) | NO | None | Nama produk percetakan dan sablon |
| 4 | `description` | TEXT | YES | NULL | Uraian spesifikasi bahan dan keunggulan cetak |
| 5 | `image` | VARCHAR(255) | YES | NULL | Path relatif berkas gambar mockup katalog |
| 6 | `price` | DECIMAL(12,2) | NO | None | Tarif harga jual konsumen per satuan (Rp) |
| 7 | `material_cost` | DECIMAL(12,2) | NO | 0.00 | HPP internal: Biaya modal bahan pokok per pcs |
| 8 | `design_fee` | DECIMAL(12,2) | NO | 0.00 | HPP internal: Biaya ongkos jasa desain per pcs |
| 9 | `stock` | INT(11) | NO | 0 | Kapasitas stok bahan baku siap cetak (pcs) |
| 10 | `created_at` | TIMESTAMP | YES | NULL | Waktu penambahan produk ke katalog |
| 11 | `updated_at` | TIMESTAMP | YES | NULL | Waktu pembaruan data produk |

---

#### 5. Kamus Data Tabel `orders`
Tabel `orders` merupakan tabel transaksi utama (*master transaction*) yang mencatat setiap berkas pesanan, nomor resi unik, total nilai transaksi, skema pembayaran (DP 50% vs Lunas), metode pembayaran (Transfer vs Tunai Kasir), lampiran bukti transfer, nama kasir pemverifikasi, serta fase status pengerjaan pengerjaan sablon.
- **Primary Key**: `id`
- **Unique Key**: `order_number`
- **Foreign Key**: `customer_id` mereferensi ke `customers(id)` ON DELETE CASCADE

**Tabel 4.14 Struktur Tabel Fisik orders**

| **No.** | **Nama Field** | **Tipe Data** | **Null** | **Default** | **Keterangan** |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | `id` | BIGINT(20) UNSIGNED | NO | Auto Increment | Kunci primer (*Primary Key*) pesanan |
| 2 | `order_number` | VARCHAR(255) | NO | None | Nomor unik pesanan (`ORD-YYYYMMDD-XXX`) |
| 3 | `customer_id` | BIGINT(20) UNSIGNED | NO | None | Kunci asing (*Foreign Key*) ke tabel `customers` |
| 4 | `total_amount` | DECIMAL(12,2) | NO | 0.00 | Total nominal belanja pesanan (Rp) |
| 5 | `status` | VARCHAR(50) | NO | 'menunggu_desain' | Fase pengerjaan (*menunggu_desain, proses_sablon, finishing, siap_diambil, dikirim, selesai*) |
| 6 | `payment_status` | VARCHAR(50) | NO | 'belum' | Status pelunasan (*belum, menunggu_konfirmasi, dp, lunas*) |
| 7 | `payment_method` | VARCHAR(50) | NO | 'transfer' | Metode pembayaran (*transfer, cash*) |
| 8 | `payment_type` | VARCHAR(50) | NO | 'dp_50' | Skema pembayaran (*dp_50, full_100, cash*) |
| 9 | `dp_amount` | DECIMAL(12,2) | NO | 0.00 | Nominal uang muka (DP) yang dibayarkan |
| 10 | `remaining_amount`| DECIMAL(12,2) | NO | 0.00 | Sisa piutang tagihan yang wajib dilunasi |
| 11 | `payment_proof` | VARCHAR(255) | YES | NULL | Path berkas foto bukti transfer di storage |
| 12 | `payment_confirmed_at` | TIMESTAMP | YES | NULL | Stempel waktu pengesahan bukti transfer oleh kasir |
| 13 | `payment_confirmed_by` | VARCHAR(100) | YES | NULL | Nama staf kasir yang memverifikasi pembayaran |
| 14 | `created_at` | TIMESTAMP | YES | NULL | Waktu pesanan pertama kali dibuat |
| 15 | `updated_at` | TIMESTAMP | YES | NULL | Waktu pembaruan status transaksi pesanan |

---

#### 6. Kamus Data Tabel `order_items`
Tabel `order_items` merupakan tabel rincian transaksi (*detail transaction*) yang menyimpan item produk yang dipesan dalam satu nomor order, lengkap dengan jumlah pesanan, spesifikasi ukuran/kain, dan file desain custom.
- **Primary Key**: `id`
- **Foreign Key 1**: `order_id` mereferensi ke `orders(id)` ON DELETE CASCADE
- **Foreign Key 2**: `product_id` mereferensi ke `products(id)` ON DELETE CASCADE

**Tabel 4.15 Struktur Tabel Fisik order_items**

| **No.** | **Nama Field** | **Tipe Data** | **Null** | **Default** | **Keterangan** |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | `id` | BIGINT(20) UNSIGNED | NO | Auto Increment | Kunci primer (*Primary Key*) item pesanan |
| 2 | `order_id` | BIGINT(20) UNSIGNED | NO | None | Kunci asing (*Foreign Key*) ke tabel `orders` |
| 3 | `product_id` | BIGINT(20) UNSIGNED | NO | None | Kunci asing (*Foreign Key*) ke tabel `products` |
| 4 | `quantity` | INT(11) | NO | 1 | Jumlah kuantitas barang yang dipesan (pcs) |
| 5 | `specification` | TEXT | YES | NULL | Catatan spesifikasi teknis (ukuran, warna, konsep) |
| 6 | `design_file` | VARCHAR(255) | YES | NULL | Path berkas desain custom yang diunggah pemesan |
| 7 | `price` | DECIMAL(12,2) | NO | None | Harga per satuan saat pesanan disepakati (Rp) |
| 8 | `created_at` | TIMESTAMP | YES | NULL | Waktu pencatatan item pesanan |
| 9 | `updated_at` | TIMESTAMP | YES | NULL | Waktu pembaruan data item pesanan |

---

#### 7. Kamus Data Tabel `order_status_histories`
Tabel `order_status_histories` berfungsi sebagai catatan audit (*audit trail / status timeline*) yang merekam jejak rekam perubahan tahapan produksi dari awal masuk hingga selesai diterima pelanggan.
- **Primary Key**: `id`
- **Foreign Key**: `order_id` mereferensi ke `orders(id)` ON DELETE CASCADE

**Tabel 4.16 Struktur Tabel Fisik order_status_histories**

| **No.** | **Nama Field** | **Tipe Data** | **Null** | **Default** | **Keterangan** |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | `id` | BIGINT(20) UNSIGNED | NO | Auto Increment | Kunci primer (*Primary Key*) riwayat log |
| 2 | `order_id` | BIGINT(20) UNSIGNED | NO | None | Kunci asing (*Foreign Key*) ke tabel `orders` |
| 3 | `status` | VARCHAR(50) | NO | None | Status fase pengerjaan yang dicatat |
| 4 | `note` | VARCHAR(255) | YES | NULL | Catatan teknis operasional dari staf workshop |
| 5 | `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | Stempel waktu riwayat status diperbarui |

---

#### 8. Kamus Data Tabel Pendukung `sessions`
Tabel `sessions` digunakan oleh sistem untuk menyimpan sesi login pengguna internal serta keranjang belanja sementara (*shopping cart*) pelanggan publik secara aman di basis data (*database session driver*).
- **Primary Key**: `id`

**Tabel 4.17 Struktur Tabel Fisik sessions**

| **No.** | **Nama Field** | **Tipe Data** | **Null** | **Default** | **Keterangan** |
| :---: | :--- | :--- | :---: | :---: | :--- |
| 1 | `id` | VARCHAR(255) | NO | None | Kunci primer unik ID sesi peramban |
| 2 | `user_id` | BIGINT(20) UNSIGNED | YES | NULL | ID user yang login (NULL jika tamu/pelanggan) |
| 3 | `ip_address` | VARCHAR(45) | YES | NULL | Alamat IP perangkat pengguna |
| 4 | `user_agent` | TEXT | YES | NULL | Informasi aplikasi browser perangkat pengguna |
| 5 | `payload` | LONGTEXT | NO | None | Data terenkripsi keranjang belanja dan sesi auth |
| 6 | `last_activity`| INT(11) | NO | None | Stempel waktu aktivitas terakhir pengguna |

---

### 4.4.3 Implementasi Integritas Data & Indeks Referensial

Untuk menjaga konsistensi dan kecepatan akses data, implementasi basis data pada sistem ini dilengkapi dengan aturan integritas referensial dan pengindeksan (*indexing*) sebagai berikut:

1. **Integritas Relasional Berjenjang (*Cascade Deletion*)**:
   - Penghapusan sebuah data pada tabel `orders` secara otomatis akan menghapus seluruh data anak (*child records*) pada tabel `order_items` dan tabel `order_status_histories` melalui aturan `ON DELETE CASCADE`. Hal ini mencegah munculnya data *orphan* (rekaman tanpa induk) yang dapat merusak validitas pelaporan finansial.
2. **Proteksi Integritas Tingkat Aplikasi (*Application-Level Referential Protection*)**:
   - Pada tabel `categories`, sistem mencegah penghapusan kategori jika masih terdapat produk aktif yang bernaung di bawah kategori tersebut (`CategoryController::destroy`).
3. **Pengindeksan Unik (*Unique Indexing*)**:
   - `orders.order_number`: Diindeks secara unik untuk mempercepat pencarian data status pada halaman pelacakan mandiri (`/lacak/{orderNumber}`).
   - `customers.whatsapp`: Diindeks unik agar riwayat belanja pelanggan dengan nomor telepon yang sama terakumulasi secara otomatis tanpa membuat duplikasi data pelanggan baru.
   - `users.email`: Diindeks unik untuk mencegah duplikasi akun pengguna sistem.

---

### 4.4.4 Implementasi Inisialisasi Data Awal (*Database Seeding*)

Inisialisasi data awal dilakukan melalui skrip seeder `DatabaseSeeder.php` yang mengisi data master awal yang diperlukan agar sistem dapat langsung dioperasikan saat pertama kali diinstal:

1. **Akun Pengguna Default**:
   - Akun Admin Workshop: `admin@cvhari.dua` (Password terenkripsi: `password`, Role: `admin`).
   - Akun Pimpinan / Owner: `pemilik@cvhari.dua` (Password terenkripsi: `password`, Role: `owner`).
2. **Master Kategori Layanan**:
   - Menginisialisasi 6 kategori resmi: *Sablon Kaos & Apparel, Cetak Banner & Spanduk Outdoor, Cetak Brosur & Flyer, Sticker Vinyl & Label, Buku Kalender & Jilid,* dan *Sablon Kaos*.
3. **Master Produk Katalog & Struktur HPP**:
   - Memasukkan 8 produk katalog unggulan dengan foto mockup realistis di direktori `storage/products/` serta penetapan HPP modal pokok yang realistis:
     - *Sablon Kaos Cotton Combed 30s* (Harga Jual: Rp 65.000, Modal Bahan: Rp 38.000, Jasa Desain: Rp 7.000).
     - *Sablon Kaos Polo Lacoste Pique* (Harga Jual: Rp 85.000, Modal Bahan: Rp 50.000, Jasa Desain: Rp 10.000).
     - *Cetak Banner / Spanduk Flexi 280gr* (Harga Jual: Rp 25.000, Modal Bahan: Rp 14.000, Jasa Desain: Rp 3.000).
     - *Roll Up Banner 60x160cm Alumunium* (Harga Jual: Rp 185.000, Modal Bahan: Rp 110.000, Jasa Desain: Rp 20.000).
     - *Cetak Brosur / Flyer A4 Art Paper* (Harga Jual: Rp 350.000, Modal Bahan: Rp 210.000, Jasa Desain: Rp 35.000).
     - *Sticker Vinyl / Bontax Die Cut* (Harga Jual: Rp 15.000, Modal Bahan: Rp 8.500, Jasa Desain: Rp 2.000).
     - *Cetak Buku Softcover A5 Bookpaper* (Harga Jual: Rp 35.000, Modal Bahan: Rp 20.000, Jasa Desain: Rp 4.000).
     - *Sablon Kaos Combed 30s Black Edition* (Harga Jual: Rp 75.000, Modal Bahan: Rp 45.000, Jasa Desain: Rp 8.000).

---

### 4.4.5 Kesimpulan Implementasi Basis Data

Implementasi basis data pada sistem informasi **CV Hari Dua Putra** telah berhasil dibangun secara solid dan memenuhi kaidah normalisasi basis data (hingga bentuk normal ketiga / **3NF**). Penggunaan DBMS MySQL dengan engine InnoDB, Laravel Migration, dan Eloquent ORM menjamin efisiensi pengolahan data, konsistensi data transaksi finansial kasir, serta skalabilitas sistem dalam menangani pertumbuhan data pesanan workshop di masa mendatang.
