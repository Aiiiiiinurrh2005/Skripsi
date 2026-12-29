# DESAIN BASIS DATA SISTEM CV HARI DUA PUTRA

Dokumen ini disusun untuk kebutuhan **Bab III Perancangan Sistem (Desain Basis Data)** pada skripsi, mencakup rancangan *Entity Relationship Diagram* (ERD), *Logical Record Structure* (LRS), tahapan normalisasi (3NF), rincian struktur rancangan tabel sesuai skema migrasi Laravel, serta kode siap lempar ke **draw.io**.

---

## 1. Pratinjau Desain Basis Data (ERD)

```mermaid
erDiagram
    categories ||--o{ products : "1:N mengelompokkan"
    products ||--o{ order_items : "1:N dipesan_dalam"
    customers ||--o{ orders : "1:N melakukan"
    orders ||--|{ order_items : "1:N memuat"
    orders ||--|{ order_status_histories : "1:N merekam"
    users |o--o{ sessions : "0..1:N memiliki_sesi"
    users |o--o{ orders : "0..1:N mengonfirmasi"
```

---

## 2. Normalisasi dan Keterhubungan Entitas

Desain basis data pada Sistem Informasi Pemesanan & Manajemen Produksi Percetakan & Sablon **CV Hari Dua Putra** (`percetakan_sablon`) telah memenuhi kaidah **Bentuk Normal Ketiga (3NF)**:

1. **Bentuk Normal Pertama (1NF)**: Setiap atribut bernilai atomik (tunggal) dan setiap tabel memiliki *Primary Key* (`id`).
2. **Bentuk Normal Kedua (2NF)**: Atribut non-kunci bergantung penuh pada *Primary Key*. Rincian barang pesanan dipisahkan dari `orders` ke tabel detail `order_items`.
3. **Bentuk Normal Ketiga (3NF)**: Menghilangkan ketergantungan transitif; nama dan nomor WhatsApp pelanggan dipisah ke tabel `customers`, nama kategori ke `categories`, dan biaya modal HPP disimpan terpusat di tabel `products`.

---

## 3. Rancangan Struktur Tabel Basis Data

Berikut adalah rancangan struktur seluruh **8 (delapan) tabel utama dan pendukung** pada basis data sistem:

*Tabel 3.15 Rancangan Struktur Tabel `users`*

| **No** | **Nama Kolom** | **Tipe Data & Panjang** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `name` | `VARCHAR(255)` | Nama lengkap pengguna internal |
| 3 | `email` | `VARCHAR(255)` | *Unique Key*, alamat email untuk *login* |
| 4 | `role` | `ENUM('admin','owner')` | Hak akses peran (default `'admin'`) |
| 5 | `email_verified_at` | `TIMESTAMP` | Waktu verifikasi email (Nullable) |
| 6 | `password` | `VARCHAR(255)` | Kata sandi terenkripsi (*hash*) |
| 7 | `remember_token` | `VARCHAR(100)` | Token sesi *remember me* (Nullable) |
| 8 | `created_at` / `updated_at` | `TIMESTAMP` | Stempel waktu buat dan ubah data (Nullable) |

*Tabel 3.16 Rancangan Struktur Tabel `categories`*

| **No** | **Nama Kolom** | **Tipe Data & Panjang** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `name` | `VARCHAR(255)` | *Unique Key*, nama kategori layanan cetak/sablon |
| 3 | `created_at` / `updated_at` | `TIMESTAMP` | Stempel waktu buat dan ubah data (Nullable) |

*Tabel 3.17 Rancangan Struktur Tabel `customers`*

| **No** | **Nama Kolom** | **Tipe Data & Panjang** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `name` | `VARCHAR(255)` | Nama lengkap pelanggan |
| 3 | `whatsapp` | `VARCHAR(255)` | *Unique Key*, nomor WhatsApp standar `628...` |
| 4 | `address` | `VARCHAR(255)` | Alamat pengiriman atau keterangan toko (Nullable) |
| 5 | `created_at` / `updated_at` | `TIMESTAMP` | Stempel waktu buat dan ubah data (Nullable) |

*Tabel 3.18 Rancangan Struktur Tabel `products`*

| **No** | **Nama Kolom** | **Tipe Data & Panjang** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `category_id` | `BIGINT UNSIGNED` | *Foreign Key* -> `categories.id` (`ON DELETE CASCADE`) |
| 3 | `name` | `VARCHAR(255)` | Nama produk percetakan atau sablon |
| 4 | `description` | `TEXT` | Deskripsi spesifikasi bahan dan produk (Nullable) |
| 5 | `image` | `VARCHAR(255)` | Path berkas foto *mockup* produk (Nullable) |
| 6 | `price` | `DECIMAL(12,2)` | Harga jual produk per unit (Rp) |
| 7 | `material_cost` | `DECIMAL(12,2)` | HPP biaya bahan pokok per unit (default `0.00`) |
| 8 | `design_fee` | `DECIMAL(12,2)` | HPP biaya jasa desain per unit (default `0.00`) |
| 9 | `stock` | `INT` | Jumlah stok bahan tersedia (default `0`) |
| 10 | `created_at` / `updated_at` | `TIMESTAMP` | Stempel waktu buat dan ubah data (Nullable) |

*Tabel 3.19 Rancangan Struktur Tabel `orders`*

| **No** | **Nama Kolom** | **Tipe Data & Panjang** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `order_number` | `VARCHAR(255)` | *Unique Key*, format resi `ORD-YYYYMMDD-XXX` |
| 3 | `customer_id` | `BIGINT UNSIGNED` | *Foreign Key* -> `customers.id` (`ON DELETE CASCADE`) |
| 4 | `total_amount` | `DECIMAL(12,2)` | Total nominal belanja pesanan (default `0.00`) |
| 5 | `status` | `VARCHAR(50)` | Fase produksi (default `'menunggu_desain'`) |
| 6 | `payment_status` | `VARCHAR(50)` | Status pelunasan (default `'belum'`) |
| 7 | `payment_method` | `VARCHAR(50)` | Metode pembayaran (`'transfer'` / `'cash'`) |
| 8 | `payment_type` | `VARCHAR(50)` | Skema bayar (`'dp_50'` / `'full_100'` / `'cash'`) |
| 9 | `dp_amount` | `DECIMAL(12,2)` | Nominal uang muka / terbayar (default `0.00`) |
| 10 | `remaining_amount` | `DECIMAL(12,2)` | Sisa tagihan pelunasan (default `0.00`) |
| 11 | `payment_proof` | `VARCHAR(255)` | Path foto/PDF bukti transfer (Nullable) |
| 12 | `payment_confirmed_at` | `TIMESTAMP` | Waktu konfirmasi pembayaran oleh kasir (Nullable) |
| 13 | `payment_confirmed_by` | `VARCHAR(100)` | Nama staf kasir yang mengonfirmasi (Nullable) |
| 14 | `created_at` / `updated_at` | `TIMESTAMP` | Stempel waktu buat dan ubah data (Nullable) |

*Tabel 3.20 Rancangan Struktur Tabel `order_items`*

| **No** | **Nama Kolom** | **Tipe Data & Panjang** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `order_id` | `BIGINT UNSIGNED` | *Foreign Key* -> `orders.id` (`ON DELETE CASCADE`) |
| 3 | `product_id` | `BIGINT UNSIGNED` | *Foreign Key* -> `products.id` (`ON DELETE CASCADE`) |
| 4 | `quantity` | `INT` | Jumlah kuantitas item dipesan (default `1`) |
| 5 | `specification` | `TEXT` | Catatan spesifikasi ukuran/warna/konsep (Nullable) |
| 6 | `design_file` | `VARCHAR(255)` | Path berkas desain *custom* pelanggan (Nullable) |
| 7 | `price` | `DECIMAL(12,2)` | Harga satuan saat transaksi dibuat |
| 8 | `created_at` / `updated_at` | `TIMESTAMP` | Stempel waktu buat dan ubah data (Nullable) |

*Tabel 3.21 Rancangan Struktur Tabel `order_status_histories`*

| **No** | **Nama Kolom** | **Tipe Data & Panjang** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `BIGINT UNSIGNED` | *Primary Key* (Auto Increment) |
| 2 | `order_id` | `BIGINT UNSIGNED` | *Foreign Key* -> `orders.id` (`ON DELETE CASCADE`) |
| 3 | `status` | `VARCHAR(50)` | Status fase produksi yang dicatat |
| 4 | `note` | `VARCHAR(255)` | Catatan riwayat perubahan status (Nullable) |
| 5 | `created_at` | `TIMESTAMP` | Stempel waktu perubahan (default `CURRENT_TIMESTAMP`) |

*Tabel 3.22 Rancangan Struktur Tabel Pendukung `sessions`*

| **No** | **Nama Kolom** | **Tipe Data & Panjang** | **Keterangan / Kunci** |
| :---: | :--- | :--- | :--- |
| 1 | `id` | `VARCHAR(255)` | *Primary Key* ID sesi peramban |
| 2 | `user_id` | `BIGINT UNSIGNED` | Indeks referensi ke `users.id` (Nullable) |
| 3 | `ip_address` | `VARCHAR(45)` | Alamat IP pengguna (Nullable) |
| 4 | `user_agent` | `TEXT` | Identitas peramban perangkat pengguna (Nullable) |
| 5 | `payload` | `LONGTEXT` | Data sesi autentikasi dan keranjang belanja |
| 6 | `last_activity` | `INT` | Indeks stempel waktu aktivitas terakhir |

---

## 4. Cara Memasukkan Diagram ke Draw.io

### OPSI 1 (Paling Direkomendasikan & Bisa Diedit Bebas 2 Tab): File `.drawio` Asli
Kami telah membuatkan file native draw.io berisi **Tab 1: ERD (Notasi Crow's Foot)** dan **Tab 2: Skema Relasi Tabel Fisik (LRS)**:
- Lokasi: `D:\new web\dokumen_seminar\desain_basis_data_cv_hari_dua_putra.drawio`
- Cara pakai: Buka **https://app.diagrams.net/** $\rightarrow$ **File $\rightarrow$ Open from $\rightarrow$ Device...** $\rightarrow$ pilih file di atas.

---

### OPSI 2: Kode PlantUML ERD (`Arrange -> Insert -> Advanced -> PlantUML...`)

```plantuml
@startuml
top to bottom direction
skinparam shadowing false
skinparam linetype ortho
skinparam nodesep 40
skinparam ranksep 50

entity "users" as users #F1F5F9 {
  * **id** : BIGINT <<PK>>
  --
  * name : VARCHAR(255)
  * email : VARCHAR(255) <<UK>>
  * role : ENUM('admin','owner')
  email_verified_at : TIMESTAMP
  * password : VARCHAR(255)
  remember_token : VARCHAR(100)
}

entity "sessions" as sessions #F1F5F9 {
  * **id** : VARCHAR(255) <<PK>>
  --
  user_id : BIGINT <<FK>>
  ip_address : VARCHAR(45)
  user_agent : TEXT
  * payload : LONGTEXT
  * last_activity : INT
}

entity "categories" as categories #EFF6FF {
  * **id** : BIGINT <<PK>>
  --
  * name : VARCHAR(255) <<UK>>
  created_at / updated_at : TIMESTAMP
}

entity "products" as products #EFF6FF {
  * **id** : BIGINT <<PK>>
  * category_id : BIGINT <<FK>>
  --
  * name : VARCHAR(255)
  description : TEXT
  image : VARCHAR(255)
  * price : DECIMAL(12,2)
  * material_cost : DECIMAL(12,2)
  * design_fee : DECIMAL(12,2)
  * stock : INT
}

entity "customers" as customers #EFF6FF {
  * **id** : BIGINT <<PK>>
  --
  * name : VARCHAR(255)
  * whatsapp : VARCHAR(255) <<UK>>
  address : VARCHAR(255)
}

entity "orders" as orders #FEF3C7 {
  * **id** : BIGINT <<PK>>
  * customer_id : BIGINT <<FK>>
  --
  * order_number : VARCHAR(255) <<UK>>
  * total_amount : DECIMAL(12,2)
  * status : VARCHAR(50)
  * payment_status : VARCHAR(50)
  * payment_method : VARCHAR(50)
  * payment_type : VARCHAR(50)
  * dp_amount : DECIMAL(12,2)
  * remaining_amount : DECIMAL(12,2)
  payment_proof : VARCHAR(255)
  payment_confirmed_at : TIMESTAMP
  payment_confirmed_by : VARCHAR(100)
}

entity "order_items" as order_items #FEF3C7 {
  * **id** : BIGINT <<PK>>
  * order_id : BIGINT <<FK>>
  * product_id : BIGINT <<FK>>
  --
  * quantity : INT
  specification : TEXT
  design_file : VARCHAR(255)
  * price : DECIMAL(12,2)
}

entity "order_status_histories" as histories #F0FDF4 {
  * **id** : BIGINT <<PK>>
  * order_id : BIGINT <<FK>>
  --
  * status : VARCHAR(50)
  note : VARCHAR(255)
  * created_at : TIMESTAMP
}

categories ||--o{ products : "memiliki"
products ||--o{ order_items : "dipesan"
customers ||--o{ orders : "melakukan"
orders ||--|{ order_items : "memuat"
orders ||--|{ histories : "merekam"
users |o..o{ sessions : "sesi"
users |o..o{ orders : "audit kasir"
@enduml
```
