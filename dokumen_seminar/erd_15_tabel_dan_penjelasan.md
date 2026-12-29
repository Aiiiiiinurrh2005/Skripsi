# DIAGRAM ERD & PENJELASAN LENGKAP 15 TABEL DATABASE
## Sistem Transaksi dan Pelacakan Status Pesanan Percetakan & Sablon Berbasis WhatsApp API

Dokumen ini menjelaskan **keseluruhan 15 tabel** (*yang tampak seperti 15 ikon/folder di bilah kiri phpMyAdmin*) pada database **`percetakan_sablon`**, lengkap dengan Diagram ERD siap pakai di **draw.io** dan tabel penjelasannya untuk naskah skripsi.

---

## 1. Penjelasan Lengkap 15 Tabel ("Folder") di Database Sistem (Bentuk Tabel)

Secara arsitektur fisik di MySQL / phpMyAdmin, **15 tabel** tersebut terbagi menjadi **7 tabel inti entitas bisnis percetakan** *(Kelompok A)* dan **8 tabel infrastruktur bawaan framework Laravel 11** *(Kelompok B)*:

*Tabel 1. Rincian Keseluruhan 15 Tabel pada Basis Data `percetakan_sablon`*

| **No** | **Nama Tabel (di phpMyAdmin)** | **Kelompok** | **Kunci Utama (PK / FK / UK)** | **Penjelasan Fungsi & Perannya dalam Sistem** |
| :---: | :--- | :---: | :--- | :--- |
| **1** | **`categories`** | Inti Bisnis | `PK`: `id`<br>`UK`: `name` | Menyimpan kategori layanan percetakan dan sablon (*Sablon Kaos & Apparel, Banner & Spanduk Outdoor, Brosur, Sticker Vinyl, Buku & Jilid*) untuk pengelompokan katalog. |
| **2** | **`products`** | Inti Bisnis | `PK`: `id`<br>`FK`: `category_id` $\rightarrow$ `categories(id)` | Menyimpan katalog produk, deskripsi, foto *mockup*, harga jual konsumen (`price`), stok, serta **Harga Pokok Produksi (HPP)** berupa biaya bahan pokok (`material_cost`) dan jasa desain (`design_fee`). |
| **3** | **`customers`** | Inti Bisnis | `PK`: `id`<br>`UK`: `whatsapp` | Menyimpan identitas pelanggan pemesan (nama, alamat, dan nomor WhatsApp unik format `628...`) sehingga pelanggan dapat bertransaksi & melacak pesanan tanpa harus login. |
| **4** | **`orders`** | Inti Bisnis | `PK`: `id`<br>`UK`: `order_number`<br>`FK`: `customer_id` $\rightarrow$ `customers(id)` | Tabel induk transaksi pemesanan: menyimpan nomor resi unik (`ORD-YYYYMMDD-XXX`), total belanja, status fase pengerjaan (`status`), status bayar (`payment_status`), metode (`transfer`/`cash`), tipe (`dp_50`/`full_100`), nominal DP, sisa tagihan, bukti bayar, serta stempel waktu & nama kasir pengonfirmasi. |
| **5** | **`order_items`** | Inti Bisnis | `PK`: `id`<br>`FK`: `order_id` $\rightarrow$ `orders(id)`<br>`FK`: `product_id` $\rightarrow$ `products(id)` | Menyimpan rincian produk yang dibeli dalam setiap nomor order, meliputi jumlah (`quantity`), harga satuan, catatan spesifikasi ukuran/warna/konsep (`specification`), serta path file desain *custom* (`design_file`). |
| **6** | **`order_status_histories`** | Inti Bisnis | `PK`: `id`<br>`FK`: `order_id` $\rightarrow$ `orders(id)` | Menyimpan catatan riwayat (*audit trail*) perubahan status fase produksi dari waktu ke waktu beserta catatan admin workshop untuk ditampilkan pada halaman **Lacak Pesanan (`/lacak`)**. |
| **7** | **`users`** | Inti Bisnis | `PK`: `id`<br>`UK`: `email` | Menyimpan akun pengguna internal yang memiliki otorisasi login ke sistem melalui peran (`role`): **Admin Toko (`admin`)** dan **Pemilik Toko (`owner`)**. |
| **8** | **`sessions`** | Infrastruktur Laravel | `PK`: `id`<br>`IDX`: `user_id`, `last_activity` | Menyimpan data sesi login admin/owner dan **menampung keranjang belanja sementara pelanggan** karena aplikasi memakai driver sesi basis data (`SESSION_DRIVER=database`). |
| **9** | **`password_reset_tokens`** | Infrastruktur Laravel | `PK`: `email` | Menyimpan kode token keamanan sementara apabila pengguna internal melakukan proses permintaan atur ulang kata sandi (*reset password*). |
| **10** | **`migrations`** | Infrastruktur Laravel | `PK`: `id` | Mencatat riwayat versi skrip migrasi basis data (tercatat **17 langkah migrasi dalam 8 batch**) agar struktur database lokal dan server hosting selalu sinkron. |
| **11** | **`cache`** | Infrastruktur Laravel | `PK`: `key`<br>`IDX`: `expiration` | Menyimpan salinan data *cache* sementara agar aplikasi merespons permintaan pengguna dengan lebih cepat tanpa membebani kueri berulang. |
| **12** | **`cache_locks`** | Infrastruktur Laravel | `PK`: `key`<br>`IDX`: `expiration` | Menyimpan penanda kunci proses (*atomic lock*) yang mencegah terjadinya bentrok penulisan cache pada saat bersamaan. |
| **13** | **`jobs`** | Infrastruktur Laravel | `PK`: `id`<br>`IDX`: `queue` | Menampung daftar antrean tugas latar belakang (*background queue jobs*) agar proses sistem tetap ringan dan responsif. |
| **14** | **`job_batches`** | Infrastruktur Laravel | `PK`: `id` | Mengelompokkan beberapa tugas antrean (`jobs`) ke dalam satu grup proses massal beserta pelacakan status selesai atau gagalnya. |
| **15** | **`failed_jobs`** | Infrastruktur Laravel | `PK`: `id`<br>`UK`: `uuid` | Mencatat detail informasi galat (*exception*) apabila terdapat tugas antrean latar belakang yang gagal dijalankan server untuk keperluan *debugging*. |

---

## 2. Pratinjau Diagram ERD Lengkap 15 Tabel

```mermaid
erDiagram
    categories ||--o{ products : "memiliki (1:N)"
    products ||--o{ order_items : "dipesan_dalam (1:N)"
    customers ||--o{ orders : "melakukan (1:N)"
    orders ||--|{ order_items : "memuat (1:N)"
    orders ||--|{ order_status_histories : "merekam (1:N)"
    users |o--o{ orders : "audit_kasir (0..1:N)"
    users |o--o{ sessions : "memiliki_sesi (0..1:N)"
    users ||--o| password_reset_tokens : "reset_sandi (1:0..1)"
    cache ||--o| cache_locks : "mengunci (1:0..1)"
    job_batches |o--o{ jobs : "kelompok_antrean (0..1:N)"
    jobs ||--o{ failed_jobs : "log_gagal (1:N)"
    migrations {
        int id PK
        string migration
        int batch
    }
```

---

## 3. Cara Memasukkan Diagram ERD 15 Tabel ke Draw.io

### OPSI 1 (Paling Direkomendasikan, Rapi Kotak Persegi, & Bisa Diedit Bebas): Buka File `.drawio` Asli
Kami sudah membuatkan file native **draw.io** dengan seluruh **15 tabel lengkap** yang terpisah rapi ke dalam **Kelompok A (7 Tabel Inti)** dan **Kelompok B (8 Tabel Infrastruktur Laravel)** beserta garis *Crow's Foot* (`1`, `0..*`, `1..*`) tanpa saling bertabrakan:
- Lokasi file: `D:\new web\dokumen_seminar\erd_15_tabel_cv_hari_dua_putra.drawio`
- **Cara pakai:**
  1. Buka **https://app.diagrams.net/**.
  2. Klik **File $\rightarrow$ Open from $\rightarrow$ Device...** (atau tarik langsung file ke kanvas).
  3. Pilih file `erd_15_tabel_cv_hari_dua_putra.drawio`.

---

### OPSI 2: Kode PlantUML 15 Tabel (`Arrange -> Insert -> Advanced -> PlantUML...`)

```plantuml
@startuml
top to bottom direction
skinparam shadowing false
skinparam linetype ortho
skinparam nodesep 25
skinparam ranksep 35

package "Kelompok A: 7 Tabel Inti Bisnis Percetakan & Pelacakan" #EFF6FF {
  entity "categories" as categories #DBEAFE {
    * **id** : BIGINT <<PK>>
    --
    * name : VARCHAR(255) <<UK>>
    created_at / updated_at
  }

  entity "products" as products #DBEAFE {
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

  entity "customers" as customers #DBEAFE {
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
    * dp_amount / remaining_amount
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

  entity "order_status_histories" as histories #DCFCE7 {
    * **id** : BIGINT <<PK>>
    * order_id : BIGINT <<FK>>
    --
    * status : VARCHAR(50)
    note : VARCHAR(255)
    * created_at : TIMESTAMP
  }

  entity "users" as users #F3E8FF {
    * **id** : BIGINT <<PK>>
    --
    * name : VARCHAR(255)
    * email : VARCHAR(255) <<UK>>
    * role : ENUM('admin','owner')
    * password : VARCHAR(255)
    remember_token : VARCHAR(100)
  }

  categories ||--o{ products : "memiliki"
  products ||--o{ order_items : "dipesan"
  customers ||--o{ orders : "melakukan"
  orders ||--|{ order_items : "memuat"
  orders ||--|{ histories : "merekam"
  users |o..o{ orders : "audit kasir"
}

package "Kelompok B: 8 Tabel Infrastruktur Laravel 11" #F8FAFC {
  entity "sessions" as sessions #E2E8F0 {
    * **id** : VARCHAR(255) <<PK>>
    user_id : BIGINT <<IDX>>
    --
    ip_address : VARCHAR(45)
    user_agent : TEXT
    * payload : LONGTEXT
    * last_activity : INT
  }

  entity "password_reset_tokens" as pw_reset #E2E8F0 {
    * **email** : VARCHAR(255) <<PK>>
    --
    * token : VARCHAR(255)
    created_at : TIMESTAMP
  }

  entity "migrations" as migrations #E2E8F0 {
    * **id** : INT <<PK>>
    --
    * migration : VARCHAR(255)
    * batch : INT
  }

  entity "cache" as cache #E2E8F0 {
    * **key** : VARCHAR(255) <<PK>>
    --
    * value : MEDIUMTEXT
    * expiration : BIGINT
  }

  entity "cache_locks" as cache_locks #E2E8F0 {
    * **key** : VARCHAR(255) <<PK>>
    --
    * owner : VARCHAR(255)
    * expiration : BIGINT
  }

  entity "jobs" as jobs #E2E8F0 {
    * **id** : BIGINT <<PK>>
    --
    * queue : VARCHAR(255)
    * payload : LONGTEXT
    * attempts : SMALLINT
  }

  entity "job_batches" as job_batches #E2E8F0 {
    * **id** : VARCHAR(255) <<PK>>
    --
    * name : VARCHAR(255)
    * total_jobs / pending_jobs
    * failed_jobs / failed_job_ids
  }

  entity "failed_jobs" as failed_jobs #FEE2E2 {
    * **id** : BIGINT <<PK>>
    --
    * uuid : VARCHAR(255) <<UK>>
    * connection / queue
    * exception : LONGTEXT
    * failed_at : TIMESTAMP
  }

  cache ||..o| cache_locks : "mengunci"
  job_batches |o..o{ jobs : "kelompok"
  jobs ||..o{ failed_jobs : "gagal"
  migrations -[hidden]right- cache
}

users |o..o{ sessions : "sesi login & cart"
users ||..o| pw_reset : "reset sandi"
@enduml
```
