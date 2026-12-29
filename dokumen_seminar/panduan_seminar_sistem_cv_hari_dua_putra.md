# 🎓 Panduan & Materi Persiapan Seminar
## Sistem Informasi Pemesanan, Manajemen Produksi Percetakan & Sablon Berbasis Web dengan WhatsApp Gateway
### Studi Kasus: CV Hari Dua Putra - Jombang, Jawa Timur

---

> [!NOTE]
> Dokumen ini disusun secara terstruktur untuk membantu Anda mempresentasikan sistem web **CV Hari Dua Putra** secara profesional, meyakinkan, dan percaya diri di hadapan dosen pembimbing, penguji, maupun audiens seminar.

---

## 📌 DAFTAR ISI
1. [Profil Sistem & Ringkasan Eksekutif](#1-profil-sistem--ringkasan-eksekutif)
2. [Latar Belakang Masalah & Solusi yang Ditawarkan](#2-latar-belakang-masalah--solusi-yang-ditawarkan)
3. [Tujuan & Manfaat Sistem](#3-tujuan--manfaat-sistem)
4. [Arsitektur Sistem & Tech Stack](#4-arsitektur-sistem--tech-stack)
5. [Hak Akses Pengguna & Pembagian Peran (Multi-Actor RBAC)](#5-hak-akses-pengguna--pembagian-peran-multi-actor-rbac)
6. [Fitur-Fitur Utama Sistem](#6-fitur-fitur-utama-sistem)
7. [Diagram Alur Sistem (Flowchart, Sequence, ERD)](#7-diagram-alur-sistem)
8. [Panduan Susunan Slide Presentasi (10–15 Menit)](#8-panduan-susunan-slide-presentasi)
9. [Simulasi Pertanyaan Dosen Penguji & Kunci Jawabannya (Q&A)](#9-simulasi-pertanyaan-dosen-penguji--kunci-jawabannya)
10. [Checklist Teknis Sebelum Maju Seminar](#10-checklist-teknis-sebelum-maju-seminar)

---

## 1. Profil Sistem & Ringkasan Eksekutif

- **Nama Resmi Sistem**: Sistem Informasi Pemesanan, Manajemen Produksi Percetakan & Sablon Berbasis Web dengan Notifikasi WhatsApp Gateway.
- **Objek Instansi**: **CV Hari Dua Putra** (Workshop percetakan digital printing & konveksi sablon kaos komunitas di Kabupaten Jombang, Jawa Timur).
- **Domain Layanan**:
  1. *Konveksi & Sablon Apparel*: Sablon Kaos Cotton Combed 30s, Kaos Polo Lacoste, Seragam Komunitas.
  2. *Digital Printing Outdoor & Indoor*: Banner, Spanduk Flexi 280gr, Roll-Up Banner Alumunium.
  3. *Advertising & Promosi Bisnis*: Brosur Art Paper, Flyer, Stiker Vinyl Waterproof Die Cut, Buku & Kalender.
- **Inti Inovasi (Novelty)**:
  - Otomatisasi notifikasi resi & pembaruan status pengerjaan secara langsung ke ponsel pelanggan melalui **WhatsApp API Gateway (Fonnte)** tanpa perlu menyimpan nomor manual di kontak kasir.
  - Pemisahan arsitektur antara **Katalog Publik Pelanggan** (fokus kemudahan order dan simulasi harga) dengan **Master Bahan Pokok & Jasa Desain** (informasi biaya internal HPP untuk efisiensi workshop).
  - Dashboard analitik keuangan multi-level yang memfasilitasi **Admin Operasional** dan **Pemilik Toko (Owner)** dalam mengambil keputusan bisnis.

---

## 2. Latar Belakang Masalah & Solusi yang Ditawarkan

| No | Masalah pada Sistem Manual / Konvensional | Solusi yang Diterapkan pada Sistem Web Baru |
| :---: | :--- | :--- |
| **1** | **Pencatatan Pesanan Masih Kertas / Nota Fisik**<br>Nota rentan robek, hilang, atau terselip, menyulitkan pelacakan pesanan lama. | **Digitalisasi Database Terpusat (MySQL + Eloquent ORM)**<br>Setiap pesanan memiliki *Unique Order Number* (`#ORD-YYYYMMDD-XXXX`) dan riwayat tersimpan permanen. |
| **2** | **Pelanggan Terus Menerus Menanyakan Progres Cetak**<br>Pelanggan sering chat WhatsApp menanyakan: *"Kaos saya sudah jadi belum?"* sehingga admin kasir repot membalas satu per satu. | **Pelacakan Mandiri & Notifikasi Otomatis (Event-Driven WA)**<br>Pelanggan bisa cek langsung di menu `/lacak` serta menerima WA otomatis setiap kali status produksi diperbarui oleh admin. |
| **3** | **Kalkulasi Biaya Pokok Produksi (HPP) Tidak Transparan**<br>Pemilik toko kesulitan mengetahui rincian biaya bahan baku vs tarif jasa desain per produk. | **Modul Khusus Master Bahan & Desain (`/admin/costs`)**<br>Transparansi modal pokok terinci jelas untuk keperluan kalkulasi laba kotor toko. |
| **4** | **Ketidakpastian Skema Pembayaran (DP vs Lunas)**<br>Sering terjadi miskomunikasi antara pelanggan dan bagian pengambilan terkait sisa tagihan. | **Sistem Validasi Pembayaran Fleksibel (DP 50% / Lunas 100%)**<br>Verifikasi bukti transfer langsung di dashboard kasir dengan pencatatan sisa piutang otomatis. |
| **5** | **Laporan Keuangan Pemilik Toko Terlambat**<br>Rekapitulasi omzet dan laba memakan waktu berhari-hari pada akhir bulan. | **Executive Owner Dashboard Real-Time**<br>Pemilik dapat memantau omzet hari ini, bulan ini, performa AOV, hingga ekspor cetak laporan kapan saja. |

---

## 3. Tujuan & Manfaat Sistem

### A. Tujuan Penelitian & Pengembangan
1. Membangun sistem informasi berbasis web yang memfasilitasi transaksi pemesanan layanan cetak dan sablon secara daring (*online*).
2. Mengintegrasikan sistem pelacakan pesanan dengan *WhatsApp API Gateway* untuk transparansi pengerjaan pesanan secara *real-time*.
3. Merancang manajemen data master produk, biaya pokok, serta pelaporan keuangan yang sistematis guna mendukung efisiensi operasional CV Hari Dua Putra.

### B. Manfaat bagi Aktor Sistem
- **Bagi Pelanggan**:
  - Dapat memesan dari mana saja tanpa antre di toko.
  - Fitur simulasi harga interaktif memberikan kepastian estimasi biaya dan diskon grosir sebelum bertransaksi.
  - Mendapat kepastian waktu pengerjaan melalui notifikasi resmi WhatsApp.
- **Bagi Admin Toko (Kasir / Operator)**:
  - Mengelola pesanan, verifikasi bukti bayar, dan memperbarui status produksi dengan satu klik.
  - Menghemat waktu komunikasi layanan pelanggan karena sistem mengirim pesan otomatis.
- **Bagi Pimpinan / Pemilik (Owner)**:
  - Memperoleh visibilitas menyeluruh terhadap arus kas (tunai vs transfer), produk terlaris, dan margin pendapatan.
  - Mengurangi risiko kecurangan data transaksi kasir.

---

## 4. Arsitektur Sistem & Tech Stack

```mermaid
flowchart TD
    subgraph ClientLayer["1. Lapisan Antarmuka Pengguna (Client)"]
        BrowserPelanggan["📱 Browser Pelanggan (Mobile / Desktop)"]
        BrowserAdmin["💻 Browser Admin Workshop"]
        BrowserOwner["👔 Browser Pemilik Toko (Executive)"]
    end

    subgraph AppLayer["2. Lapisan Logika Aplikasi (Laravel 11 MVC)"]
        Router["Web Router & Auth Middleware (CheckRole)"]
        subgraph Controllers["Controller Logic"]
            CustCtrl["Catalog, Cart, Checkout, Tracking"]
            AdminCtrl["Category, Product, Cost, Order, Customer, Report"]
            OwnerCtrl["OwnerDashboardController"]
        end
        subgraph Services["Event & Gateway Services"]
            WAService["WhatsAppService (Guzzle HTTP)"]
            EventBus["Event: OrderStatusUpdated"]
            Listener["Listener: SendWhatsAppNotification"]
        end
    end

    subgraph DataLayer["3. Lapisan Data & Integrasi Eksternal"]
        DB[(MySQL Database)]
        Storage["Public Storage (Mockup Produk, Desain, Bukti Transfer)"]
        FonnteAPI["🌐 Fonnte WhatsApp API Gateway Server"]
        CustomerWA["📲 WhatsApp Aplikasi Pelanggan"]
    end

    ClientLayer --> Router
    Router --> Controllers
    Controllers --> DB
    Controllers --> Storage
    AdminCtrl --> EventBus
    EventBus --> Listener
    Listener --> WAService
    WAService -->|POST /send (JSON)| FonnteAPI
    FonnteAPI -->|Pesan Teks & Link Tracking| CustomerWA
```

### Spesifikasi Teknologi (Tech Stack):
- **Bahasa Pemrograman**: PHP 8.2+
- **Framework Utama**: Laravel 11.x
- **Database**: MySQL / MariaDB (Didukung Eloquent ORM & Migration Schemas)
- **Desain Front-End**: Blade Templating Engine, Bootstrap 5.3.3, Bootstrap Icons & Lucide Icons
- **Integrasi API Eksternal**: Fonnte WhatsApp Gateway API (`https://api.fonnte.com/send`)
- **HTTP Client**: GuzzleHTTP Client v7.x
- **Kualitas & Pengujian Kode**: PHPUnit / Pest Test Suite (**56 Test Cases / 292 Assertions - 100% Passed**)

---

## 5. Hak Akses Pengguna & Pembagian Peran (Multi-Actor RBAC)

Sistem menerapkan **Role-Based Access Control (RBAC)** dengan proteksi otentikasi ketat melalui Middleware `CheckRole`:

```mermaid
flowchart LR
    User([Pengguna Sistem]) --> AuthCheck{Otentikasi & Peran?}
    AuthCheck -->|Publik / Guest| RoleCust[1. Pelanggan]
    AuthCheck -->|Role: 'admin'| RoleAdm[2. Admin Toko]
    AuthCheck -->|Role: 'owner'| RoleOwn[3. Pemilik Toko]

    RoleCust --> Akses1["Katalog, Desain, Keranjang, Checkout, Tracking"]
    RoleAdm --> Akses2["Kelola Pesanan, Verifikasi Bayar, Master Produk & Kategori, Informasi Biaya"]
    RoleOwn --> Akses3["Dashboard Eksekutif, Analisis Omzet, AOV, Laporan Finansial"]
```

1. **Pelanggan (Customer / Publik)**:
   - Tidak wajib login untuk melihat katalog dan melakukan simulasi harga.
   - Mengisi identitas nama, alamat, nomor WhatsApp pada saat checkout.
   - Mengakses fitur lacak pesanan berbasis nomor pesanan publik.
2. **Admin Toko (Role: `admin`)**:
   - Memiliki otorisasi penuh operasional harian: penerimaan pesanan, verifikasi transfer uang, pengubahan status pengerjaan sablon/cetak, manajemen stok dan harga katalog, serta master kategori.
3. **Pemilik Toko (Role: `owner`)**:
   - Memiliki otorisasi monitoring eksekutif: melihat performa omzet harian/bulanan, tren pertumbuhan, rasio pembayaran, dan mencetak laporan resmi tanpa mengintervensi teknis produksi kasir.

---

## 6. Fitur-Fitur Utama Sistem

### A. Fitur Sisi Pelanggan (Customer-Facing Features)
1. **Hero Promo Showcase Dinamis**:
   - Banner carousel interaktif dengan visual mockup realistis (Kaos Cotton Combed 30s, Spanduk Flexi, Stiker Vinyl Waterproof).
2. **Kalkulator Simulasi Biaya & Diskon Grosir**:
   - Menghitung otomatis potongan harga bertingkat (Diskon 5% untuk $\ge 24$ pcs, 10% untuk $\ge 50$ pcs, 15% untuk $\ge 100$ pcs) dengan tombol konsultasi instan ke WhatsApp.
3. **Katalog Produk & Filter Kategori**:
   - Menampilkan detail bahan, harga satuan, dan ketersediaan stok produk.
4. **Custom Desain & Keranjang Belanja (Cart Session)**:
   - Pelanggan dapat mengunggah file desain (PDF, JPG, PNG) serta melampirkan catatan khusus ukuran atau posisi sablon.
5. **Checkout Mandiri & Fleksibilitas Pembayaran**:
   - Pilihan metode bayar: **Transfer Bank / QRIS** atau **Tunai di Kasir**.
   - Pilihan skema bayar: **Uang Muka (DP) 50%** atau **Pelunasan Penuh (100%)**.
   - Unggah foto bukti transfer langsung di halaman checkout.
6. **Pelacakan Mandiri Real-Time (`/lacak`)**:
   - Linimasa progres transparan (Menunggu Desain $\rightarrow$ Proses Sablon $\rightarrow$ Finishing $\rightarrow$ Siap Diambil / Dikirim $\rightarrow$ Selesai).

### B. Fitur Sisi Admin Toko (Operational Features)
1. **Manajemen Master Produk (`/admin/products`)**:
   - Tampilan ringkas 6 kolom standar ERP: Nomor, Foto & Nama Produk, Kategori, Tarif Jual, Kapasitas Stok, dan Aksi (Ubah & Hapus aman).
2. **Master Informasi Bahan & Jasa Desain (`/admin/costs`)**:
   - Halaman khusus read-only yang memisahkan transparansi Biaya Bahan Pokok dan Biaya Jasa Desain untuk analisis internal workshop.
3. **Master Kategori Modern (`/admin/categories`)**:
   - Dilengkapi 4 kartu indikator metrik, pencarian cerdas, filter urutan, ringkasan produk terdaftar, dan proteksi penghapusan berkas terkait.
4. **Manajemen Pemrosesan Pesanan (`/admin/orders`)**:
   - Verifikasi bukti transfer pembayaran pelanggan.
   - Mengubah status pengerjaan produksi yang secara otomatis mentrigger WhatsApp Gateway.
   - Cetak nota pemesanan fisik / PDF untuk arsip workshop.

### C. Fitur Sisi Pemilik Toko (Executive Features)
1. **Executive Financial Dashboard (`/owner/dashboard`)**:
   - Metrik total omzet, perbandingan pendapatan tunai vs transfer perbankan, dan rata-rata nilai transaksi (*Average Order Value*).
   - Analisis tren pertumbuhan omzet bulanan (*Month-over-Month Growth*).
2. **Laporan & Cetak Resmi (`/admin/reports`)**:
   - Filter rentang tanggal fleksibel (Harian, Bulanan, Tahunan) dengan format cetak siap tanda tangan pimpinan.

---

## 7. Diagram Alur Sistem

### A. Alur Pemesanan & Notifikasi WhatsApp (Sequence Diagram)

```mermaid
sequenceDiagram
    autonumber
    actor Pelanggan as 📱 Pelanggan
    participant Web as 🌐 Web Server (Laravel)
    participant DB as 🗄️ Database (MySQL)
    actor Admin as 💻 Admin Toko
    participant WA as 📲 WhatsApp Gateway (Fonnte)

    Pelanggan->>Web: Pilih Produk, Unggah Desain, Checkout (DP/Lunas)
    Web->>DB: Simpan Order & Bukti Transfer (Status: Menunggu Desain)
    Web-->>Pelanggan: Tampilkan Halaman Sukses (#ORD-XXXX)
    
    Admin->>Web: Periksa Bukti Bayar & Konfirmasi Pembayaran
    Admin->>Web: Update Status Produksi (misal: 'Proses Sablon')
    Web->>DB: Update Status & Simpan Log History
    Web->>WA: Trigger Event: Kirim Pesan Pembaruan Status
    WA-->>Pelanggan: Notifikasi WhatsApp Masuk + Tautan Cek Progres Live
    
    Pelanggan->>Web: Buka /lacak/ORD-XXXX untuk Memantau Linimasa
```

### B. Diagram Hubungan Entitas (Entity-Relationship Diagram / ERD)

```mermaid
erDiagram
    USERS ||--o{ ORDERS : confirms_payment
    CATEGORIES ||--o{ PRODUCTS : categorizes
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : ordered_as
    ORDERS ||--o{ ORDER_STATUS_HISTORIES : tracks

    USERS {
        bigint id PK
        string name
        string email UK
        string password
        enum role "admin, owner"
        timestamps created_at
    }

    CATEGORIES {
        bigint id PK
        string name
        timestamps created_at
    }

    PRODUCTS {
        bigint id PK
        bigint category_id FK
        string name
        text description
        string image
        decimal price
        decimal material_cost
        decimal design_fee
        int stock
        timestamps created_at
    }

    CUSTOMERS {
        bigint id PK
        string name
        string whatsapp
        text address
        timestamps created_at
    }

    ORDERS {
        bigint id PK
        string order_number UK
        bigint customer_id FK
        decimal total_amount
        enum status "menunggu_desain, proses_sablon, finishing, siap_diambil, dikirim, selesai"
        enum payment_status "belum, menunggu_konfirmasi, dp, lunas"
        enum payment_method "transfer, cash"
        decimal dp_amount
        decimal remaining_amount
        string payment_proof
        timestamps created_at
    }

    ORDER_ITEMS {
        bigint id PK
        bigint order_id FK
        bigint product_id FK
        int quantity
        decimal unit_price
        decimal subtotal
        string design_file
        text notes
    }

    ORDER_STATUS_HISTORIES {
        bigint id PK
        bigint order_id FK
        string status
        text note
        timestamps created_at
    }
```

---

## 8. Panduan Susunan Slide Presentasi (10–15 Menit)

Gunakan pembagian waktu berikut agar presentasi berjalan padat, lugas, dan teratur:

```
[Slide 1] Judul & Pembuka (1 Menit)
   │
[Slide 2 - 3] Latar Belakang & Rumusan Masalah (2 Menit)
   │
[Slide 4] Tujuan, Batasan Masalah & Manfaat (1.5 Menit)
   │
[Slide 5 - 6] Arsitektur Sistem, Tech Stack & RBAC (2.5 Menit)
   │
[Slide 7 - 9] Demo Fitur Utama Sistem (4 Menit)
   │   ├── Sisi Pelanggan (Simulasi Harga, Desain, Checkout, Lacak)
   │   ├── Sisi Admin (Master Produk/Kategori/Biaya, Update Status)
   │   └── Sisi Owner (Eksekutif Finansial & Laporan)
   │
[Slide 10] Integrasi WhatsApp Gateway & Hasil Pengujian (2 Menit)
   │
[Slide 11] Kesimpulan & Saran Pengembangan (1 Menit)
   │
[Slide 12] Penutup & Sesi Tanya Jawab (Q&A)
```

### Panduan Skrip Bicara untuk Setiap Slide:

#### Slide 1: Pembuka & Judul
> *"Selamat pagi/siang Bapak/Ibu Dosen Pembimbing dan Penguji. Terima kasih atas kesempatan yang diberikan. Hari ini saya akan mempresentasikan karya saya yang berjudul: **Sistem Informasi Pemesanan, Manajemen Produksi Percetakan & Sablon Berbasis Web dengan Notifikasi Real-Time WhatsApp Gateway pada CV Hari Dua Putra Jombang**."*

#### Slide 2–3: Latar Belakang & Masalah
> *"CV Hari Dua Putra merupakan workshop percetakan dan sablon yang menangani puluhan hingga ratusan pesanan setiap bulan. Permasalahan utama yang dihadapi meliputi: pertama, pencatatan pesanan yang masih konvensional dan rentan kehilangan arsip; kedua, admin sering kewalahan melayani pertanyaan pelanggan mengenai progres pesanan; serta ketiga, transparansi modal produksi dan rekapitulasi laba bagi pemilik yang sering mengalami keterlambatan."*

#### Slide 5–6: Arsitektur & Teknologi
> *"Sistem ini dibangun dengan arsitektur MVC berbasis Laravel 11 dan MySQL. Terdapat 3 level aktor: Pelanggan publik, Admin workshop, dan Pemilik toko (Owner). Keunggulan arsitektur kami adalah integrasi Event-Driven dengan WhatsApp Gateway Fonnte, di mana setiap perubahan status di sistem kasir akan langsung terkirim sebagai nota resmi ke ponsel pelanggan tanpa intervensi manual."*

#### Slide 7–9: Demo Fitur Utama
> *(Jelaskan secara ringkas fitur kalkulator diskon kuantitas, alur upload desain, bagaimana kasir memverifikasi bukti bayar DP/Lunas, serta bagaimana grafik omzet dianalisis oleh Owner).*

#### Slide 10: Hasil Pengujian
> *"Sistem telah diuji secara menyeluruh menggunakan Automated Feature & Unit Testing dengan 56 skenario pengujian dan 292 asersi yang semuanya berstatus 100% Passed, memastikan integritas data dan keamanan transaksi."*

---

## 9. Simulasi Pertanyaan Dosen Penguji & Kunci Jawabannya (Q&A)

Berikut adalah daftar pertanyaan favorit yang paling sering diajukan oleh dosen penguji beserta cara menjawabnya secara ilmiah dan teknis:

---

### ❓ Pertanyaan 1: Mengapa Anda memilih Framework Laravel ketimbang membuat dari PHP Native?
> **Jawaban yang Disarankan**:
> *"Pemilihan Laravel 11 didasarkan pada standar keamanan dan efisiensi pengembangan sistem enterprise:*
> 1. *Keamanan bawaan: Laravel sudah melindungi aplikasi dari kerentanan web standar seperti SQL Injection (melalui PDO binding di Eloquent ORM), CSRF (Cross-Site Request Forgery), dan XSS (Cross-Site Scripting).*
> 2. *Struktur MVC yang rapi memudahkan pemeliharaan kode dan pemisahan logika bisnis dari tampilan antarmuka.*
> 3. *Dukungan ekosistem modern seperti Event-Listener architecture yang sangat kami butuhkan untuk mengirim notifikasi WhatsApp di latar belakang tanpa menghambat respon halaman pengguna."*

---

### ❓ Pertanyaan 2: Bagaimana cara sistem Anda menangani nomor WhatsApp pelanggan yang salah atau jika layanan WhatsApp Gateway sedang gangguan (down)?
> **Jawaban yang Disarankan**:
> *"Kami menerapkan prinsip **Graceful Error Handling & Fallback Mechanism**:*
> 1. *Pada sisi input pelanggan, terdapat validasi otomatis: nomor telepon dibersihkan dari simbol dan dinormalisasi menjadi format internasional standar Indonesia (`628...`).*
> 2. *Pada lapisan servis (`WhatsAppService.php`), kami membungkus panggilan HTTP Fonnte ke dalam blok `try-catch`. Jika kuota token habis, jaringan internet down, atau nomor tidak terdaftar, sistem tidak akan mengalami crash (error 500). Sistem mencatat kegagalan tersebut ke dalam log error (`storage/logs/laravel.log`) dan status pesanan di database tetap berhasil disimpan.*
> 3. *Selain itu, pelanggan tetap memiliki alternatif pelacakan mandiri kapan saja melalui menu `/lacak` hanya dengan memasukkan Nomor Pesanan unik mereka."*

---

### ❓ Pertanyaan 3: Mengapa Master Bahan Pokok & Jasa Desain dipisahkan dari Master Produk? Mengapa tidak dijadikan satu tabel saja?
> **Jawaban yang Disarankan**:
> *"Pemisahan tersebut dirancang berdasarkan prinsip **Pemisahan Kepentingan (Separation of Concerns)** dan perlindungan kerahasiaan data:*
> 1. *Halaman **Master Produk** dikhususkan untuk operasional posting katalog publik (nama produk, foto mockup resolusi tinggi, tarif jual konsumen, dan kapasitas stok) agar kasir dapat bekerja cepat tanpa terganggu rincian teknis bahan.*
> 2. *Sedangkan **Master Bahan & Desain (`/admin/costs`)** merupakan informasi internal yang memuat Harga Pokok Produksi (HPP) — yaitu modal bahan baku dan ongkos jasa penataan desain. Informasi ini bersifat strategis bagi workshop untuk menghitung margin keuntungan kotor dan tidak boleh terekspos sembarangan ke publik."*

---

### ❓ Pertanyaan 4: Apa yang terjadi jika Admin menghapus kategori yang di dalamnya masih ada produk-produk aktif?
> **Jawaban yang Disarankan**:
> *"Kami menerapkan **Data Integrity Protection (Perlindungan Integritas Referensial)**:*
> *Pada `CategoryController.php`, sistem memeriksa relasi `products_count` terlebih dahulu sebelum eksekusi delete. Jika kategori masih memiliki keterkaitan dengan produk aktif di katalog, sistem akan memblokir penghapusan dan memberikan notifikasi peringatan kepada admin bahwa kategori tidak boleh dihapus demi menjaga integritas data katalog dan riwayat pesanan."*

---

### ❓ Pertanyaan 5: Bagaimana Anda memastikan keamanan data transaksi dan hak akses antar aktor?
> **Jawaban yang Disarankan**:
> *"Sistem kami mengamankan data transaksi melalui tiga lapis pengamanan:*
> 1. *Password pengguna di-hash menggunakan algoritma **Bcrypt** berstandar industri.*
> 2. *Middleware `CheckRole` membatasi rute URL. Pengguna biasa atau pelanggan tidak bisa mengakses URL `/admin/*` maupun `/owner/*` (sistem akan merespon dengan status HTTP 403 Forbidden).*
> 3. *Setiap pengunggahan berkas bukti transfer dan desain cetak divalidasi tipe MIME dan batas ukuran maksimalnya, serta disimpan di direktori privat yang dilindungi."*

---

### ❓ Pertanyaan 6: Apakah sistem ini sudah diuji? Metode pengujian apa yang Anda gunakan?
> **Jawaban yang Disarankan**:
> *"Sistem telah diuji menggunakan dua metode:*
> 1. ***Black-Box Testing (Pengujian Fungsional)***: Menguji setiap tombol, form input, dan skenario interaksi pengguna dari alur checkout hingga tracking.
> 2. ***Automated Testing (Feature & Unit Test via Pest/PHPUnit)***: Kami telah menulis skrip pengujian otomatis yang mencakup 56 test case dengan 292 assertions (meliputi pengujian otentikasi, CRUD produk, keamanan kategori, kalkulator order, dan alur status pesanan) dengan tingkat kelulusan **100% Passed**."*

---

## 10. Checklist Teknis Sebelum Maju Seminar

Lakukan pengecekan ini 30 menit sebelum presentasi dimulai:

- [ ] **Web Server Aktif**: Pastikan `php artisan serve` berjalan normal di terminal (`http://127.0.0.1:8000`).
- [ ] **Database Terkoneksi**: Pastikan MySQL (XAMPP / Laragon) dalam status *Running*.
- [ ] **Koneksi Internet**: Diperlukan jika ingin mendemonstrasikan pengiriman notifikasi WhatsApp asli ke nomor HP penguji via API Fonnte.
- [ ] **Akun Demo Siap**:
  - Akun Admin: `admin@cvhari.dua` / password: `password`
  - Akun Owner: `pemilik@cvhari.dua` / password: `password`
- [ ] **Browser Bersih**: Buka tab Chrome baru dengan bookmark yang sudah tertata rapi:
  1. Halaman Beranda / Katalog Pelanggan (`http://127.0.0.1:8000`)
  2. Halaman Lacak Pesanan (`http://127.0.0.1:8000/lacak`)
  3. Halaman Dashboard Admin (`http://127.0.0.1:8000/admin/orders`)
  4. Halaman Dashboard Owner (`http://127.0.0.1:8000/owner/dashboard`)

---

> [!TIP]
> **Kunci Sukses Seminar**: Tunjukkan rasa percaya diri, pahami alur bisnis CV Hari Dua Putra dari hulu ke hilir, dan tegaskan bahwa sistem Anda **bukan sekadar toko online biasa**, melainkan **Sistem Informasi Manajemen Produksi Terpadu dengan WhatsApp Real-Time Notification**. Sukses untuk seminarnya! 🚀
