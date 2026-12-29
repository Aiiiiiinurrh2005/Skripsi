# 🎮 Panduan & Penjelasan Lengkap Controllers
## Arsitektur Controller Layer - Sistem Informasi CV Hari Dua Putra (Laravel 11)
### Materi Pendalaman Logika Bisnis untuk Seminar Proposal / Seminar Hasil / Sidang Tugas Akhir

---

> [!NOTE]
> Dalam arsitektur **Model-View-Controller (MVC)** Laravel, **Controller** bertindak sebagai *otak pengendali* lalu lintas data. Controller bertugas menerima request dari user (via Router), menerapkan validasi & logika bisnis, berinteraksi dengan database (via Eloquent Model), dan mengembalikan response (berupa View Blade atau JSON).

---

## 📌 DAFTAR ISI CONTROLLERS
Sistem memiliki **14 Controller** yang dibagi ke dalam 4 kelompok fungsional:

1. [Kelompok A: Otentikasi & Gateway](#kelompok-a-otentikasi--gateway)
   - [1. `AuthController.php`](#1-authcontrollerphp)
   - [2. `FonnteWebhookController.php` (Chatbot Dua Arah)](#2-fonntewebhookcontrollerphp)
2. [Kelompok B: Sisi Pelanggan (Customer / Publik)](#kelompok-b-sisi-pelanggan-customer--publik)
   - [3. `CatalogController.php`](#3-catalogcontrollerphp)
   - [4. `CartController.php`](#4-cartcontrollerphp)
   - [5. `CheckoutController.php`](#5-checkoutcontrollerphp)
   - [6. `TrackingController.php`](#6-trackingcontrollerphp)
   - [7. `ContactController.php`](#7-contactcontrollerphp)
3. [Kelompok C: Sisi Operasional Workshop (Admin)](#kelompok-c-sisi-operasional-workshop-admin)
   - [8. `DashboardController.php`](#8-admindashboardcontrollerphp)
   - [9. `CategoryController.php`](#9-admincategorycontrollerphp)
   - [10. `ProductController.php`](#10-adminproductcontrollerphp)
   - [11. `ProductCostController.php`](#11-adminproductcostcontrollerphp)
   - [12. `CustomerController.php`](#12-admincustomercontrollerphp)
   - [13. `OrderController.php`](#13-adminordercontrollerphp)
   - [14. `ReportController.php`](#14-adminreportcontrollerphp)
4. [Kelompok D: Sisi Eksekutif Pemilik Toko (Owner)](#kelompok-d-sisi-eksekutif-pemilik-toko-owner)
   - [15. `OwnerDashboardController.php`](#15-ownerdashboardcontrollerphp)
5. [Rangkuman Matriks Controller & Tanggung Jawab](#rangkuman-matriks-controller)

---

## KELOMPOK A: Otentikasi & Gateway

---

### 1. `AuthController.php`
- **Lokasi File**: [app/Http/Controllers/AuthController.php](file:///d:/new%20web/app/Http/Controllers/AuthController.php)
- **Tanggung Jawab**: Menangani proses otentikasi akun, validasi kredensial (email & password), proteksi session hijacking (`regenerate()`), pengalihan halaman (*role-based redirect*), dan pengakhiran sesi login (*logout*).

#### Daftar Method & Fungsinya:
1. `showLoginForm()`: Menampilkan view `auth.login`.
2. `login(Request $request)`:
   - Memvalidasi input email dan password.
   - Menggunakan `Auth::attempt($credentials, $remember)` untuk memverifikasi kecocokan password dengan hash Bcrypt di database.
   - Menjalankan `$request->session()->regenerate()` untuk mencegah serangan *Session Fixation*.
   - **Logika Redirection Berdasarkan Role**:
     ```php
     if (Auth::user()->role === 'owner') {
         return redirect()->intended('/owner/dashboard'); // Pemilik ke Analisis Omzet
     }
     if (Auth::user()->role === 'admin') {
         return redirect()->intended('/admin/dashboard'); // Kasir ke Operasional
     }
     return redirect()->intended('/');
     ```
3. `logout(Request $request)`: Menghapus autentikasi (`Auth::logout()`), membatalkan session (`session()->invalidate()`), serta me-refresh token CSRF (`session()->regenerateToken()`).

> [!TIP]
> **Pertanyaan Dosen**: *"Bagaimana sistem Anda mengamankan password user?"*  
> **Jawaban**: *"Password di database di-hash menggunakan algoritma **Bcrypt** melalui fungsi `Hash::make()`. Saat login, fungsi `Auth::attempt()` secara aman membandingkan plain-text input pengguna dengan hash di database tanpa pernah mendekripsi password aslinya."*

---

### 2. `FonnteWebhookController.php`
- **Lokasi File**: [app/Http/Controllers/FonnteWebhookController.php](file:///d:/new%20web/app/Http/Controllers/FonnteWebhookController.php)
- **Tanggung Jawab**: Sebagai pintu masuk (*webhook receiver*) komunikasi dua arah dari server Fonnte WhatsApp. Jika ada pelanggan yang membalas chat WA atau mengirim pesan teks ke nomor WhatsApp toko, controller ini bertindak sebagai **Chatbot Pintar Otomatis**.

#### Logika Kunci:
1. Menerima payload JSON/Form dari Fonnte (`sender`, `message`).
2. Mengekstrak apakah pesan berisi pola nomor pesanan (`ORD-YYYYMMDD-XXX` atau `#ORD-...`).
3. Jika pelanggan mengetik **"STATUS"** atau nomor pesanannya:
   - Sistem mencari order terkait di database.
   - Menyusun balasan resmi otomatis secara real-time yang memuat detail: Status Produksi, Status Pembayaran, Sisa Tagihan, Catatan Kasir, dan Tautan Cek Progres Live.
4. Mengembalikan respons JSON dengan format:
   ```json
   {
       "status": true,
       "reply": "Halo Kak... Status pesanan #ORD-xxx Anda saat ini adalah: PROSES SABLON..."
   }
   ```

---

## KELOMPOK B: Sisi Pelanggan (Customer / Publik)

---

### 3. `CatalogController.php`
- **Lokasi File**: [app/Http/Controllers/Customer/CatalogController.php](file:///d:/new%20web/app/Http/Controllers/Customer/CatalogController.php)
- **Tanggung Jawab**: Menyediakan etalase produk percetakan dan sablon bagi calon konsumen.

#### Daftar Method & Fungsinya:
1. `index(Request $request)`:
   - Menampilkan daftar produk dengan filter dinamis:
     - Filter berdasarkan Kategori (`category_id`).
     - Pencarian teks kata kunci pada nama produk atau deskripsi (`q`).
     - Pengurutan data (`sort`): harga termurah, harga termahal, terpopuler, atau produk terbaru.
   - Menggunakan pagination `paginate(12)` agar halaman web memuat cepat (*fast loading*).
2. `show(Product $product)`:
   - Menggunakan fitur **Route Model Binding** Laravel (`Product $product`), sehingga jika ID tidak ditemukan, Laravel otomatis menghasilkan respon 404 Not Found secara aman.
   - Menampilkan spesifikasi bahan, galeri foto produk katalog, kalkulator estimasi lokal, dan rekomendasi produk terkait (*related products*).

---

### 4. `CartController.php`
- **Lokasi File**: [app/Http/Controllers/Customer/CartController.php](file:///d:/new%20web/app/Http/Controllers/Customer/CartController.php)
- **Tanggung Jawab**: Mengelola penampungan pesanan sementara (Keranjang Belanja) menggunakan **Session HTTP**, sehingga pelanggan tamu (*guest*) tidak diwajibkan mendaftar akun terlebih dahulu untuk mulai memilih produk.

#### Daftar Method & Fungsinya:
1. `index()`: Mengambil data array keranjang dari `session()->get('cart', [])`, menghitung total akumulasi subtotal harga, dan merendernya ke view `customer.cart`.
2. `add(Request $request, Product $product)`:
   - Memvalidasi jumlah pesanan (`min:1`).
   - Menangani opsi desain kustom:
     - Jika pelanggan memilih **Upload File Sendiri**: Memvalidasi berkas file desain (JPG, PNG, PDF, AI, CDR, PSD, ZIP hingga 25 MB) dan menyimpannya ke `storage/app/public/designs/`.
     - Jika pelanggan memilih **Bantuan Desain Toko**: Menerima catatan deskripsi konsep layout dan file referensi.
   - Menghasilkan kunci unik keranjang:
     `$cartKey = $product->id . '_' . substr(md5($specText . time()), 0, 6);`
     Hal ini memungkinkan pelanggan memesan produk yang sama tetapi dengan spesifikasi ukuran atau file desain yang berbeda dalam satu keranjang belanja.
3. `update(Request $request, $key)`: Mengubah kuantitas item dalam session keranjang.
4. `remove($key)`: Menghapus salah satu item dari keranjang.
5. `clear()`: Mengosongkan seluruh isi keranjang belanja.

---

### 5. `CheckoutController.php`
- **Lokasi File**: [app/Http/Controllers/Customer/CheckoutController.php](file:///d:/new%20web/app/Http/Controllers/Customer/CheckoutController.php)
- **Tanggung Jawab**: Controller paling penting di sisi pelanggan. Bertanggung jawab memproses transaksi pemesanan, validasi data kontak, skema pembayaran, pengunggahan berkas bukti transfer, dan penerbitan nomor pesanan resmi.

#### Logika Kunci pada Method `store(Request $request)`:
```mermaid
flowchart TD
    A[Pelanggan Submit Form Checkout] --> B[Validasi Form: Nama, WA, Skema Bayar, File Bukti]
    B --> C[Normalisasi Format WA ke 628...]
    C --> D[Mulai Transaksi Database: DB::transaction]
    D --> E[Customer::updateOrCreate by Nomor WA]
    E --> F[Generate Unique Order Number: ORD-YYYYMMDD-XXX]
    F --> G[Kalkulasi Skema Bayar: DP 50% vs Lunas 100%]
    G --> H[Simpan ke Tabel Orders & OrderItems]
    H --> I[Simpan Log Pertama di OrderStatusHistories]
    I --> J[Komit Transaksi: DB::commit]
    J --> K[Kirim WhatsApp Konfirmasi Awal ke Pelanggan & Notif ke Admin]
    K --> L[Kosongkan Session Cart & Redirect ke Halaman Sukses]
```

> [!NOTE]
> **Poin Penjelasan**: Penggunaan `DB::transaction()` menjamin sifat **Atomisitas (ACID)**. Jika salah satu query gagal, database akan kembali ke keadaan semula (*Rollback*) tanpa ada data korup.

---

### 6. `TrackingController.php`
- **Lokasi File**: [app/Http/Controllers/Customer/TrackingController.php](file:///d:/new%20web/app/Http/Controllers/Customer/TrackingController.php)
- **Tanggung Jawab**: Memfasilitasi pelanggan untuk memantau status pengerjaan pesanan secara mandiri tanpa harus menelpon kasir toko.

#### Kemampuan Pencarian Cerdas (*Smart Search*):
1. **Pencarian via Nomor Pesanan**: Memahami input variatif seperti `ORD-20261125-001`, `#ORD-20261125-001`, atau hanya angka digitnya saja.
2. **Pencarian via Nomor WhatsApp**: Jika pelanggan lupa nomor pesanannya, mereka cukup memasukkan nomor HP / WhatsApp mereka. Sistem secara otomatis menelusuri seluruh riwayat pesanan milik pelanggan tersebut.
3. Method `show($orderNumber)`:
   - Mengambil data pesanan beserta relasi item dan riwayat status:
     `Order::with(['customer', 'orderItems.product', 'statusHistories'])->where(...)->firstOrFail();`
   - Menampilkan linimasa visual progres pengerjaan (fase Desain $\rightarrow$ Sablon $\rightarrow$ Finishing $\rightarrow$ Siap Diambil/Dikirim $\rightarrow$ Selesai).
4. Method `uploadProof(Request $request, $orderNumber)`:
   - Memfasilitasi pelanggan yang awalnya memilih skema bayar Tunai atau belum sempat mengunggah bukti transfer saat checkout, untuk mengunggah bukti transfer susulan langsung dari halaman tracking.

---

### 7. `ContactController.php`
- **Lokasi File**: [app/Http/Controllers/Customer/ContactController.php](file:///d:/new%20web/app/Http/Controllers/Customer/ContactController.php)
- **Tanggung Jawab**: Menampilkan profil kontak resmi CV Hari Dua Putra, jam kerja operasional workshop, integrasi peta Google Maps, dan tautan konsultasi WhatsApp instan.

---

## KELOMPOK C: Sisi Operasional Workshop (Admin)

---

### 8. `Admin/DashboardController.php`
- **Lokasi File**: [app/Http/Controllers/Admin/DashboardController.php](file:///d:/new%20web/app/Http/Controllers/Admin/DashboardController.php)
- **Tanggung Jawab**: Menyediakan ringkasan operasional harian bagi staf workshop dan kasir.

#### Indikator Kunci yang Dihitung:
- `pendingConfirmationCount`: Jumlah pesanan baru via transfer yang menunggu konfirmasi bukti bayar oleh kasir.
- `inProductionCount`: Jumlah pesanan yang sedang aktif dikerjakan di bagian sablon & finishing.
- `readyCount`: Jumlah pesanan yang telah selesai dikemas dan siap diambil atau dikirim.
- `lowStockProducts`: Peringatan produk dengan kapasitas bahan/stok menipis ($\le 10$ pcs).
- `recentOrders`: Daftar 5 transaksi terbaru untuk respon kilat kasir.

---

### 9. `Admin/CategoryController.php`
- **Lokasi File**: [app/Http/Controllers/Admin/CategoryController.php](file:///d:/new%20web/app/Http/Controllers/Admin/CategoryController.php)
- **Tanggung Jawab**: Mengelola Master Kategori Produk (Sablon Kaos, Banner/Spanduk Outdoor, Brosur/Flyer, Sticker Vinyl, Buku/Kalender).

#### Fitur & Keamanan Kodingan:
1. `index()`: Mengambil data kategori lengkap dengan penghitungan jumlah produk aktif:
   `Category::withCount('products')->get();`
2. `destroy(Category $category)` (**Proteksi Integritas Data**):
   ```php
   $productsCount = $category->products()->count();
   if ($productsCount > 0) {
       return redirect()->back()->with('error', "Kategori '{$category->name}' tidak dapat dihapus karena masih digunakan oleh {$productsCount} produk di katalog.");
   }
   $category->delete();
   ```
   *Mencegah error 'Foreign Key Constraint Violation' atau hilangnya kategori pada produk yang sedang aktif dijual.*

---

### 10. `Admin/ProductController.php`
- **Lokasi File**: [app/Http/Controllers/Admin/ProductController.php](file:///d:/new%20web/app/Http/Controllers/Admin/ProductController.php)
- **Tanggung Jawab**: Mengelola Master Produk untuk etalase publik (Posting Produk, Update Tarif Jual, dan Kapasitas Stok).

#### Logika Kunci:
1. Menampilkan tabel ringkas 6 kolom standar ERP (*Foto, Nama, Kategori, Tarif/Harga Jual, Stok, Aksi*).
2. Penanganan Berkas Gambar Produk (`store` & `update`):
   - Memvalidasi format gambar (`mimes:jpeg,png,jpg,webp` maks 2MB).
   - Mengunggah file ke `storage/app/public/products/`.
   - Menghapus berkas gambar lama dari disk jika admin mengganti gambar produk baru saat proses update:
     `Storage::disk('public')->delete($product->image);`

---

### 11. `Admin/ProductCostController.php`
- **Lokasi File**: [app/Http/Controllers/Admin/ProductCostController.php](file:///d:/new%20web/app/Http/Controllers/Admin/ProductCostController.php)
- **Tanggung Jawab**: Mengelola Master Bahan Pokok & Jasa Desain secara terpisah dari Master Produk publik.

#### Mengapa Harus Dipisahkan?
- **Master Produk (`/admin/products`)**: Fokus pada posting katalog, penentuan harga jual konsumen, dan stok.
- **Master Bahan & Desain (`/admin/costs`)**: Khusus informasi manajerial internal untuk mengawasi Harga Pokok Produksi (HPP) — yaitu modal kain/kertas/tinta (`material_cost`) serta tarif jasa layout desain grafis (`design_fee`).
- Halaman ini dilengkapi fitur sortir berdasarkan biaya desain tertinggi, biaya desain terendah, dan rata-rata modal pokok toko.

---

### 12. `Admin/CustomerController.php`
- **Lokasi File**: [app/Http/Controllers/Admin/CustomerController.php](file:///d:/new%20web/app/Http/Controllers/Admin/CustomerController.php)
- **Tanggung Jawab**: Mengelola basis data direktori pelanggan CV Hari Dua Putra.

#### Fitur:
- Menyimpan nama pelanggan, nomor WhatsApp terverifikasi, dan alamat pengiriman.
- Menampilkan metrik total frekuensi order dan total nominal uang yang telah dibelanjakan pelanggan (*Customer Lifetime Value*).
- Tombol tautan instan untuk menghubungi pelanggan via WhatsApp Web.

---

### 13. `Admin/OrderController.php`
- **Lokasi File**: [app/Http/Controllers/Admin/OrderController.php](file:///d:/new%20web/app/Http/Controllers/Admin/OrderController.php)
- **Tanggung Jawab**: **Controller Pusat Operasional Workshop**. Mengatur seluruh alur hidup pesanan dari konfirmasi pembayaran kasir hingga status pengerjaan cetak/sablon selesai.

#### Logika Bisnis Kritis:
1. **Validasi Status Pembayaran Sebelum Produksi** (Baris 282–289):
   - Kasir dilarang memindahkan status pesanan ke tahap produksi (*Proses Sablon / Finishing*) jika pesanan transfer belum disahkan (belum berstatus DP atau Lunas).
2. **Pencatatan Audit Trail Riwayat Status** (Baris 339–344):
   - Setiap kali status berubah, controller secara otomatis membuat baris baru di tabel `order_status_histories` lengkap dengan stempel waktu (`created_at`) dan catatan teknis pengerjaan.
3. **Pemicu Otomatis WhatsApp Gateway** (Baris 347):
   ```php
   // Dispatch event Laravel:
   OrderStatusUpdated::dispatch($order);
   ```
   *Baris ini yang secara otomatis mengirimkan nota WhatsApp real-time ke nomor HP pelanggan tanpa campur tangan manual.*
4. Method `confirmPayment(Request $request, Order $order)`:
   - Tombol cepat kasir untuk mengesahkan bukti transfer yang valid, mencatat nama kasir pemeriksa (`payment_confirmed_by`), dan mengupdate status bayar menjadi DP atau Lunas.

---

### 14. `Admin/ReportController.php`
- **Lokasi File**: [app/Http/Controllers/Admin/ReportController.php](file:///d:/new%20web/app/Http/Controllers/Admin/ReportController.php)
- **Tanggung Jawab**: Menyusun rekapitulasi data penjualan dan keuangan berkala untuk arsip kasir dan laporan pertanggungjawaban kepada pemilik toko.

#### Fitur:
- Filter periode fleksibel (Harian, Mingguan, Bulanan, Tahunan, atau Custom Date Range).
- Menghitung Total Omzet Kotor, Total Modal Pokok Bahan & Desain, serta Estimasi Laba Bersih Toko.
- Tombol **Cetak Laporan / Cetak Invoice**: Merender tampilan layout cetak bersih bebas elemen navigasi (*print-friendly view*) yang siap dicetak ke kertas atau disimpan sebagai PDF.

---

## KELOMPOK D: Sisi Eksekutif Pemilik Toko (Owner)

---

### 15. `Owner/OwnerDashboardController.php`
- **Lokasi File**: [app/Http/Controllers/Owner/OwnerDashboardController.php](file:///d:/new%20web/app/Http/Controllers/Owner/OwnerDashboardController.php)
- **Tanggung Jawab**: Menyajikan **Executive Intelligence Dashboard** khusus bagi Pimpinan/Owner CV Hari Dua Putra untuk monitoring kesehatan finansial usaha.

#### Kodingan Analisis Statistik & Algoritma Finansial:
1. **Perbandingan Omzet Periode Berjalan (Carbon Date Range)**:
   - Omzet Hari Ini vs Kemarin.
   - Omzet Bulan Ini vs Bulan Lalu.
   - Perhitungan laju pertumbuhan bulanan (*Month-over-Month Growth*):
     ```php
     if ($lastMonthRevenue > 0) {
         $monthGrowthPercent = round((($thisMonthRevenue - $lastMonthRevenue) / $lastMonthRevenue) * 100, 1);
     }
     ```
2. **Average Order Value (AOV)**:
   - Rata-rata nilai transaksi per pesanan:
     `$averageOrderValue = round($totalRevenue / $totalOrders);`
3. **Analisis Risiko Arus Kas (Metode Pembayaran)**:
   - Memisahkan uang yang masuk via **Transfer Bank/QRIS** dengan uang fisik di laci **Kasir Tunai** guna mencegah ketidaksesuaian saldo saat rekonsiliasi kas.
4. **Peringkat Produk Terlaris (*Top-Performing Catalog*)**:
   - Query agregasi produk dengan volume unit terjual terbanyak dan kontribusi omzet tertinggi.

---

## Rangkuman Matriks Controller

| No | Nama Controller | Aktor Utama | Model yang Terlibat | Fungsi Utama dalam Sistem |
| :---: | :--- | :--- | :--- | :--- |
| **1** | `AuthController` | Semua Aktor | `User` | Login, proteksi session, dan redirect hak akses role. |
| **2** | `FonnteWebhookController` | Sistem / Fonnte | `Order`, `Customer` | Chatbot auto-reply status pesanan via WhatsApp. |
| **3** | `CatalogController` | Pelanggan | `Product`, `Category` | Menampilkan etalase katalog, filter, dan detail bahan. |
| **4** | `CartController` | Pelanggan | `Product` | Keranjang belanja berbasis session & upload desain. |
| **5** | `CheckoutController` | Pelanggan | `Order`, `OrderItem`, `Customer` | Transaksi atomik checkout, skema DP/Lunas, kirim WA. |
| **6** | `TrackingController` | Pelanggan | `Order`, `Customer` | Lacak linimasa progres pesanan & upload bukti susulan. |
| **7** | `ContactController` | Pelanggan | - | Informasi kontak resmi workshop & peta Google Maps. |
| **8** | `DashboardController` | Admin Kasir | `Order`, `Product` | Ringkasan operasional workshop & alert stok menipis. |
| **9** | `CategoryController` | Admin Kasir | `Category`, `Product` | CRUD kategori & proteksi penghapusan data berelasi. |
| **10** | `ProductController` | Admin Kasir | `Product`, `Category` | CRUD produk katalog publik & upload foto mockup. |
| **11** | `ProductCostController` | Admin Kasir | `Product`, `Category` | Master informasi HPP Biaya Bahan Pokok & Jasa Desain. |
| **12** | `CustomerController` | Admin Kasir | `Customer`, `Order` | Direktori pelanggan & riwayat transaksi belanja. |
| **13** | `OrderController` | Admin Kasir | `Order`, `OrderStatusHistory` | Kelola produksi, konfirmasi bayar, trigger WA status. |
| **14** | `ReportController` | Admin Kasir | `Order` | Rekapitulasi laporan penjualan & cetak nota/invoice. |
| **15** | `OwnerDashboardController`| Pemilik (Owner) | `Order`, `Product` | Analisis finansial, pertumbuhan MoM, AOV, arus kas. |

---

> [!TIP]
> **Kunci Keberhasilan Menjelaskan Controller di Seminar**:
> - Tegaskan kepada dosen penguji bahwa Controller di sistem Anda dibangun dengan konsep **Single Responsibility** dan **Skinny Controller, Fat Model** — artinya controller tidak menumpuk kode mentah, melainkan mendelegasikan perhitungan otomatis ke Eloquent Model dan urusan pengiriman pesan ke dedicated Service Class (`WhatsAppService`). 🚀
