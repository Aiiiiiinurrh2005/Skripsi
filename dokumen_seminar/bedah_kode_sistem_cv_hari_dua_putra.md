# 💻 Bedah Kodingan & Logika Teknis Sistem
## Sistem Informasi CV Hari Dua Putra (Laravel 11 & WhatsApp Gateway)
### Panduan Penjelasan Source Code untuk Seminar & Sidang Tugas Akhir

---

> [!NOTE]
> Dokumen ini dirancang sebagai pegangan teknis (*technical cheat-sheet*) agar Anda dapat menjelaskan baris-demi-baris kode sumber (*source code*) aplikasi dengan lancar, terstruktur, dan meyakinkan saat dosen penguji meminta: **"Coba buka kodingannya dan jelaskan bagaimana alur ini berjalan!"**

---

## 📌 DAFTAR ISI
1. [Peta Struktur Direktori & Arsitektur MVC](#1-peta-struktur-direktori--arsitektur-mvc)
2. [Lapisan 1: Routing & Middleware RBAC (`routes/web.php` & `CheckRole.php`)](#2-lapisan-1-routing--middleware-rbac)
3. [Lapisan 2: Model Eloquent & Relasi Database (`app/Models/`)](#3-lapisan-2-model-eloquent--relasi-database)
4. [Lapisan 3: Alur Transaksi & Checkout Atomik (`CheckoutController.php`)](#4-lapisan-3-alur-transaksi--checkout-atomik)
5. [Lapisan 4: Integrasi Event-Driven WhatsApp Gateway (`WhatsAppService.php`)](#5-lapisan-4-integrasi-event-driven-whatsapp-gateway)
6. [Lapisan 5: Logika Operasional & Aturan Bisnis Admin (`OrderController.php` & `CategoryController.php`)](#6-lapisan-5-logika-operasional--aturan-bisnis-admin)
7. [Lapisan 6: Agregasi Metrik Finansial Owner (`OwnerDashboardController.php`)](#7-lapisan-6-agregasi-metrik-finansial-owner)
8. [Lapisan 7: Front-End Interaktif Blade & JavaScript (`welcome.blade.php`)](#8-lapisan-7-front-end-interaktif-blade--javascript)
9. [Tabel Pintas: "Jika Dosen Bertanya X, Buka File Y"](#9-tabel-pintas-jika-dosen-bertanya-x-buka-file-y)

---

## 1. Peta Struktur Direktori & Arsitektur MVC

Aplikasi dibangun menggunakan pola arsitektur **Model-View-Controller (MVC)** standar industri dengan pemisahan peran yang tegas:

```
d:/new web/
├── app/
│   ├── Events/
│   │   └── OrderStatusUpdated.php         <-- Event saat status pesanan diubah
│   ├── Http/
│   │   ├── Controllers/
│   │   │   ├── Admin/                     <-- Kontroler khusus Admin Workshop
│   │   │   │   ├── CategoryController.php
│   │   │   │   ├── OrderController.php
│   │   │   │   ├── ProductController.php
│   │   │   │   ├── ProductCostController.php
│   │   │   │   └── ReportController.php
│   │   │   ├── Customer/                  <-- Kontroler sisi Pelanggan Publik
│   │   │   │   ├── CartController.php
│   │   │   │   ├── CatalogController.php
│   │   │   │   ├── CheckoutController.php
│   │   │   │   └── TrackingController.php
│   │   │   └── Owner/                     <-- Kontroler khusus Pemilik Toko
│   │   │       └── OwnerDashboardController.php
│   │   └── Middleware/
│   │       └── CheckRole.php              <-- Penjaga gerbang hak akses (RBAC)
│   ├── Listeners/
│   │   └── SendWhatsAppNotification.php   <-- Listener pengirim pesan WA otomatis
│   ├── Models/                            <-- Representasi tabel database (Eloquent)
│   │   ├── Category.php
│   │   ├── Customer.php
│   │   ├── Order.php
│   │   ├── OrderItem.php
│   │   ├── OrderStatusHistory.php
│   │   └── Product.php
│   └── Services/
│       └── WhatsAppService.php            <-- Driver integrasi API Gateway Fonnte
├── database/
│   ├── migrations/                        <-- Skema struktur tabel database
│   └── seeders/DatabaseSeeder.php         <-- Data awal (Dummy & Katalog Realistis)
├── resources/views/
│   ├── admin/                             <-- Tampilan antarmuka Admin
│   ├── customer/                          <-- Tampilan antarmuka Pelanggan
│   ├── owner/                             <-- Tampilan antarmuka Pemilik (Owner)
│   └── welcome.blade.php                  <-- Beranda publik & kalkulator simulasi
└── routes/
    └── web.php                            <-- Deklarasi seluruh endpoint URL sistem
```

---

## 2. Lapisan 1: Routing & Middleware RBAC

### A. Pengelompokan Rute di `routes/web.php`
Rute dipisahkan menjadi 3 zona: Publik, Admin Operasional, dan Pemilik Toko.

```php
// 1. ZONA PUBLIK (Pelanggan) - Tanpa Login
Route::get('/', ...)->name('home');
Route::get('/katalog', [CatalogController::class, 'index'])->name('catalog');
Route::get('/checkout', [CheckoutController::class, 'index'])->name('checkout.index');
Route::post('/checkout', [CheckoutController::class, 'store'])->name('checkout.store');
Route::get('/lacak/{orderNumber}', [TrackingController::class, 'show'])->name('tracking.show');

// 2. ZONA ADMIN & OWNER (Dilindungi Auth & Role 'admin,owner')
Route::middleware(['auth', 'role:admin,owner'])->prefix('admin')->name('admin.')->group(function () {
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');
    Route::resource('products', ProductController::class);
    Route::resource('categories', CategoryController::class);
    Route::resource('orders', OrderController::class);
    Route::get('/costs', [ProductCostController::class, 'index'])->name('costs.index');
});

// 3. ZONA KHUSUS PEMILIK TOKO (Dilindungi Role 'owner')
Route::middleware(['auth', 'role:owner'])->prefix('owner')->name('owner.')->group(function () {
    Route::get('/dashboard', [OwnerDashboardController::class, 'index'])->name('dashboard');
});
```

### B. Cara Kerja Middleware `app/Http/Middleware/CheckRole.php`
Dosen sering bertanya: *"Bagaimana kodingannya memastikan admin tidak bisa buka dashboard owner?"*

```php
public function handle(Request $request, Closure $next, ...$roles): Response
{
    // 1. Jika belum login, redirect ke halaman login
    if (! $request->user()) {
        return redirect()->route('login');
    }

    // 2. Kumpulkan role yang diizinkan (mendukung parameter koma: 'admin,owner')
    $allowedRoles = [];
    foreach ($roles as $role) {
        foreach (explode(',', $role) as $r) {
            $allowedRoles[] = trim($r);
        }
    }

    // 3. Cek apakah role akun saat ini terdaftar di array $allowedRoles
    if (empty($allowedRoles) || in_array($request->user()->role, $allowedRoles)) {
        return $next($request); // Lolos akses
    }

    // 4. Jika tidak berhak, tolak dengan HTTP 403 Forbidden
    abort(403, 'Akses Ditolak: Anda tidak memiliki izin untuk mengakses area khusus ini.');
}
```
> [!TIP]
> **Poin Penjelasan**: Sistem kami dinamis karena mendukung multi-role seperti `'role:admin,owner'`. Jika pengguna dengan role `admin` memaksa mengetik URL `/owner/dashboard`, sistem akan mengeksekusi `abort(403)` secara aman.

---

## 3. Lapisan 2: Model Eloquent & Relasi Database

### A. Model `app/Models/Product.php` & Fitur Accessor Cerdas
Di dalam model produk, kita tidak hanya menyimpan data, tetapi membuat fungsi hitung otomatis (Accessor):

```php
// Relasi: 1 Produk dimiliki oleh 1 Kategori
public function category(): BelongsTo
{
    return $this->belongsTo(Category::class);
}

// Accessor 1: Hitung Biaya Modal Pokok (HPP) = Bahan Baku + Jasa Desain
public function getTotalCostAttribute(): float
{
    return (float)(($this->material_cost ?? 0) + ($this->design_fee ?? 0));
}

// Accessor 2: Hitung Estimasi Keuntungan Bersih per Satuan
public function getProfitPerUnitAttribute(): float
{
    $cost = ($this->material_cost ?? 0) + ($this->design_fee ?? 0);
    return max(0, (float)$this->price - $cost);
}
```
> [!NOTE]
> **Poin Penjelasan**: Saat kita memanggil `$product->total_cost` di Blade atau Controller, Laravel secara otomatis menjalankan method `getTotalCostAttribute()`. Ini menjaga agar logika matematika tidak bertebaran di file view.

### B. Relasi Kunci pada Model `Order.php`
```php
// 1 Pesanan dimiliki oleh 1 Pelanggan
public function customer(): BelongsTo
{
    return $this->belongsTo(Customer::class);
}

// 1 Pesanan memiliki banyak Item Barang (Kaos, Spanduk, dll)
public function items(): HasMany
{
    return $this->hasMany(OrderItem::class);
}

// 1 Pesanan memiliki banyak Riwayat Log Status (Tracking Timeline)
public function statusHistories(): HasMany
{
    return $this->hasMany(OrderStatusHistory::class);
}
```

---

## 4. Lapisan 3: Alur Transaksi & Checkout Atomik

File: [CheckoutController.php](file:///d:/new%20web/app/Http/Controllers/Customer/CheckoutController.php)

Saat pelanggan mengklik tombol checkout, seluruh proses pembukuan database dibungkus ke dalam blok **Database Transaction** (`DB::transaction`).

### Mengapa Harus Menggunakan `DB::transaction`?
> *"Jika terjadi kegagalan sistem di tengah jalan (misal memori server habis saat menyimpan item kedua), maka data order utama dan data customer akan otomatis dibatalkan (**Rollback**). Sehingga tidak akan ada data pesanan 'setengah jadi' yang mengotori database."*

```php
$order = DB::transaction(function () use ($validated, $cleanWhatsapp, $cart, $paymentType, $paymentMethod, $paymentProofPath) {
    
    // 1. Simpan atau perbarui data pelanggan berdasarkan nomor WhatsApp
    $customer = Customer::updateOrCreate(
        ['whatsapp' => $cleanWhatsapp],
        [
            'name'    => $validated['name'],
            'address' => $validated['address'] ?? 'Ambil langsung di toko',
        ]
    );

    // 2. Generate Nomor Pesanan Unik berformat ORD-YYYYMMDD-XXX
    $today = now()->format('Ymd');
    $countToday = Order::where('order_number', 'like', "ORD-{$today}-%")->count();
    $sequence = $countToday + 1;
    $orderNumber = sprintf('ORD-%s-%03d', $today, $sequence);

    // 3. Hitung Kalkulasi Finansial (DP 50% vs Lunas 100%)
    $totalAmount = 0;
    foreach ($cart as $item) {
        $totalAmount += $item['price'] * $item['quantity'];
    }

    if ($paymentType === Order::PAYMENT_TYPE_DP_50) {
        $dpAmount = (float) ceil($totalAmount * 0.5); // DP 50%
        $remainingAmount = $totalAmount - $dpAmount;  // Sisa 50%
        $paymentStatus = Order::PAYMENT_MENUNGGU_KONFIRMASI;
    } elseif ($paymentType === Order::PAYMENT_TYPE_FULL_100) {
        $dpAmount = $totalAmount;
        $remainingAmount = 0;
        $paymentStatus = Order::PAYMENT_MENUNGGU_KONFIRMASI;
    }

    // 4. Insert data Pesanan Utama
    $order = Order::create([
        'order_number'     => $orderNumber,
        'customer_id'      => $customer->id,
        'total_amount'     => $totalAmount,
        'status'           => Order::STATUS_MENUNGGU_DESAIN,
        'payment_status'   => $paymentStatus,
        'payment_method'   => $paymentMethod,
        'payment_type'     => $paymentType,
        'dp_amount'        => $dpAmount,
        'remaining_amount' => $remainingAmount,
        'payment_proof'    => $paymentProofPath,
    ]);

    // 5. Insert rincian Item Pesanan
    foreach ($cart as $item) {
        OrderItem::create([
            'order_id'      => $order->id,
            'product_id'    => $item['product_id'],
            'quantity'      => $item['quantity'],
            'price'         => $item['price'],
            'specification' => $item['specification'] ?? null,
            'design_file'   => $item['design_file'] ?? null,
        ]);
    }

    // 6. Catat log timeline pertama kali
    OrderStatusHistory::create([
        'order_id' => $order->id,
        'status'   => Order::STATUS_MENUNGGU_DESAIN,
        'note'     => 'Pesanan baru dibuat via website.',
    ]);

    return $order;
});
```

---

## 5. Lapisan 4: Integrasi Event-Driven WhatsApp Gateway

Sistem mengadopsi pola **Event-Driven Architecture**:
1. Ketika status order berubah $\rightarrow$ Trigger Event `OrderStatusUpdated`.
2. Listener `SendWhatsAppNotification` menangkap event tersebut.
3. Service `WhatsAppService` mengirim HTTP POST ke server Fonnte.

### A. Pemanggilan Event di `OrderController.php`
```php
// Saat admin mengklik "Simpan Perubahan Status"
$order->update([...]);
OrderStatusHistory::create([...]);

// Trigger event Laravel
OrderStatusUpdated::dispatch($order);
```

### B. Servis Pengiriman di `app/Services/WhatsAppService.php`
```php
public function sendViaFonnte(string $to, string $text): ?array
{
    try {
        // Guzzle HTTP Client mengirim request ke Fonnte API
        $response = $this->client->post('https://api.fonnte.com/send', [
            'headers' => [
                'Authorization' => $this->token, // Token rahasia dari .env
            ],
            'form_params' => [
                'target'      => $to,           // Nomor HP tujuan (628...)
                'message'     => $text,         // Teks nota resmi
                'countryCode' => '62',
            ],
        ]);

        return json_decode($response->getBody()->getContents(), true);
    } catch (GuzzleException $e) {
        // Graceful error handling: Jangan biarkan website error 500
        Log::error('Gagal mengirim WhatsApp via Fonnte:', ['error' => $e->getMessage()]);
        return null;
    }
}
```

### C. Normalisasi Nomor HP Otomatis
Dosen sering bertanya: *"Bagaimana jika user mengetik `0812...` dan bukan `628...`?"*
```php
// Logika sanitasi di WhatsAppService.php
$cleanTo = preg_replace('/[^0-9]/', '', $to); // Buang karakter selain angka (+, -, spasi)
if (str_starts_with($cleanTo, '08')) {
    $cleanTo = '628' . substr($cleanTo, 2);   // Konversi otomatis 08... menjadi 628...
}
```

---

## 6. Lapisan 5: Logika Operasional & Aturan Bisnis Admin

### A. Validasi Aturan Bisnis Kasir ([OrderController.php](file:///d:/new%20web/app/Http/Controllers/Admin/OrderController.php#L282-L289))
> [!IMPORTANT]
> **Aturan Bisnis Nyata**: Pesanan dengan metode transfer **tidak boleh** langsung dikerjakan sablon jika pembayarannya belum diverifikasi kasir.

```php
// Jika metode transfer dan kasir belum mengesahkan bukti transfer
if ($order->payment_method === Order::PAYMENT_METHOD_TRANSFER && is_null($order->payment_confirmed_at)) {
    if (!$isConfirmingPayment && $validated['status'] !== Order::STATUS_MENUNGGU_DESAIN) {
        return back()->withErrors([
            'status' => 'Pembayaran transfer harus dikonfirmasi terlebih dahulu oleh kasir (pilih status DP atau Lunas) sebelum pesanan dapat di-update ke tahap proses pengerjaan.',
        ])->withInput();
    }
}
```

### B. Proteksi Integritas Data ([CategoryController.php](file:///d:/new%20web/app/Http/Controllers/Admin/CategoryController.php#L120-L127))
> [!CAUTION]
> Jangan sampai admin menghapus kategori yang masih digunakan oleh produk di katalog!

```php
public function destroy(Category $category)
{
    // Cek apakah ada produk yang terikat ke kategori ini
    $productsCount = $category->products()->count();
    
    if ($productsCount > 0) {
        return redirect()
            ->route('admin.categories.index')
            ->with('error', "Kategori '{$category->name}' tidak dapat dihapus karena masih digunakan oleh {$productsCount} produk di katalog.");
    }

    $category->delete();
    return redirect()->route('admin.categories.index')->with('success', 'Kategori berhasil dihapus.');
}
```

---

## 7. Lapisan 6: Agregasi Metrik Finansial Owner

File: [OwnerDashboardController.php](file:///d:/new%20web/app/Http/Controllers/Owner/OwnerDashboardController.php)

Pemilik toko (Owner) memerlukan kalkulasi finansial cepat menggunakan manipulasi waktu **Carbon**:

```php
$now = Carbon::now();
$startOfMonth = $now->copy()->startOfMonth();
$endOfMonth   = $now->copy()->endOfMonth();
$startOfLastMonth = $now->copy()->subMonth()->startOfMonth();
$endOfLastMonth   = $now->copy()->subMonth()->endOfMonth();

// 1. Omzet Bulan Ini vs Bulan Lalu
$thisMonthRevenue = (float) Order::whereBetween('created_at', [$startOfMonth, $endOfMonth])->sum('total_amount');
$lastMonthRevenue = (float) Order::whereBetween('created_at', [$startOfLastMonth, $endOfLastMonth])->sum('total_amount');

// 2. Persentase Pertumbuhan Bulanan (MoM Growth Rate)
$monthGrowthPercent = 0;
if ($lastMonthRevenue > 0) {
    $monthGrowthPercent = round((($thisMonthRevenue - $lastMonthRevenue) / $lastMonthRevenue) * 100, 1);
}

// 3. Average Order Value (AOV / Rata-rata Nilai Pesanan)
$totalOrders = Order::count();
$totalRevenue = (float) Order::sum('total_amount');
$averageOrderValue = $totalOrders > 0 ? round($totalRevenue / $totalOrders) : 0;

// 4. Arus Kas Berdasarkan Metode Bayar (Transfer vs Kasir Tunai)
$transferRevenue = (float) Order::where('payment_method', Order::PAYMENT_METHOD_TRANSFER)->sum('total_amount');
$cashRevenue     = (float) Order::where('payment_method', Order::PAYMENT_METHOD_CASH)->sum('total_amount');
```

---

## 8. Lapisan 7: Front-End Interaktif Blade & JavaScript

File: [welcome.blade.php](file:///d:/new%20web/resources/views/welcome.blade.php#L770-L830)

Pada halaman beranda, terdapat kalkulator simulasi harga cetak yang berjalan secara *client-side* (tanpa me-reload halaman) menggunakan JavaScript murni:

```javascript
function hitungSimulasi() {
    const selectProduk = document.getElementById('simulasi_produk');
    const unitPrice = parseFloat(selectProduk.value) || 0;
    let qty = parseInt(document.getElementById('simulasi_qty').value) || 1;

    let totalNormal = unitPrice * qty;
    let diskonPersen = 0;

    // Diskon kuantitas bertingkat:
    if (qty >= 100) {
        diskonPersen = 15; // 15% untuk >= 100 pcs
    } else if (qty >= 50) {
        diskonPersen = 10; // 10% untuk >= 50 pcs
    } else if (qty >= 24) {
        diskonPersen = 5;  // 5% untuk >= 24 pcs
    }

    let potongan = (totalNormal * diskonPersen) / 100;
    let grandTotal = totalNormal - potongan;

    // Tampilkan hasil ke DOM
    document.getElementById('simulasi_normal').innerText = 'Rp ' + totalNormal.toLocaleString('id-ID');
    document.getElementById('simulasi_total').innerText = 'Rp ' + grandTotal.toLocaleString('id-ID');
}
```

Dan fungsi konsultasi langsung ke WhatsApp dengan parameter terenkripsi URL:
```javascript
function pesanHasilSimulasi() {
    const text = `Halo Admin CV Hari Dua Putra,%0ASaya tertarik memesan:%0A- *Produk:* ${encodeURIComponent(namaProduk)}%0A- *Jumlah:* ${qty} pcs%0A- *Estimasi:* ${encodeURIComponent(total)}`;
    window.open(`https://wa.me/6288269026186?text=${text}`, '_blank');
}
```

---

## 9. Tabel Pintas: "Jika Dosen Bertanya X, Buka File Y"

| Topik Pertanyaan Dosen Penguji | Buka File Ini di VS Code | Bagian Kode yang Harus Ditunjuk |
| :--- | :--- | :--- |
| **"Bagaimana sistem memisahkan hak akses Admin & Owner?"** | `app/Http/Middleware/CheckRole.php` | Tunjukkan fungsi `handle()` dan pengecekan `in_array($user->role, $allowedRoles)`. |
| **"Coba tunjukkan kodingan saat pelanggan checkout!"** | `app/Http/Controllers/Customer/CheckoutController.php` | Tunjukkan baris `DB::transaction(...)` dan pembuatan nomor unik `#ORD-...`. |
| **"Di mana kodingan pengiriman WhatsApp Fonnte?"** | `app/Services/WhatsAppService.php` | Tunjukkan fungsi `sendViaFonnte()` dan normalisasi nomor `str_starts_with($cleanTo, '08')`. |
| **"Bagaimana sistem tahu status pengerjaan pesanan?"** | `app/Models/Order.php` & `OrderController.php` | Tunjukkan `statusList()`, relasi `statusHistories()`, dan `OrderStatusUpdated::dispatch($order)`. |
| **"Bagaimana cara sistem menghitung laba kotor produk?"** | `app/Models/Product.php` | Tunjukkan Accessor `getTotalCostAttribute()` dan `getProfitPerUnitAttribute()`. |
| **"Apakah ada proteksi jika kategori dihapus sembarangan?"** | `app/Http/Controllers/Admin/CategoryController.php` | Tunjukkan fungsi `destroy()` dan pengecekan `$category->products()->count() > 0`. |
| **"Bagaimana Owner bisa melihat omzet bulan ini?"** | `app/Http/Controllers/Owner/OwnerDashboardController.php` | Tunjukkan pemanfaatan `Carbon::now()->startOfMonth()` dan kalkulasi `sum('total_amount')`. |
| **"Bagaimana kalkulator diskon di beranda bekerja?"** | `resources/views/welcome.blade.php` | Scroll ke bagian paling bawah `@push('scripts')` pada fungsi `hitungSimulasi()`. |

---

> [!TIP]
> **Saran Saat Sidang**: Jangan terburu-buru membuka file. Dengarkan pertanyaan dosen sampai selesai, sebutkan nama filenya terlebih dahulu (contoh: *"Baik Bapak/Ibu, alur tersebut ditangani pada file `CheckoutController.php` di dalam fungsi `store()`..."*), baru kemudian arahkan kursor ke baris kode yang relevan. Hal ini akan menunjukkan bahwa Anda benar-benar menguasai arsitektur sistem secara mendalam! 🎯
