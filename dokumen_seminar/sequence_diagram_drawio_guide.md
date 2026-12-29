# SEQUENCE DIAGRAM SISTEM CV HARI DUA PUTRA (UNTUK DRAW.IO)

Dokumen ini berisi **6 Sequence Diagram** yang disesuaikan langsung dengan *Controller*, *Model*, *Event/Listener*, *Service*, dan *View* aktual pada aplikasi Laravel **CV Hari Dua Putra**, siap digunakan untuk Bab III Skripsi maupun slide seminar terbuka.

Tersedia **2 format siap lempar ke draw.io**:
1. **File Native Draw.io Multi-Tab (`sequence_diagram_cv_hari_dua_putra.drawio`)**: Berisi **6 Tab Sequence Diagram lengkap** dengan garis *lifeline*, *activation bar*, dan bingkai kondisi `alt` yang 100% bisa diedit bebas (*drag & drop* atau `File -> Open from -> Device...`).
2. **Kode PlantUML (`@startuml ... @enduml`)**: Siap *copy-paste* langsung ke menu **Arrange $\rightarrow$ Insert $\rightarrow$ Advanced $\rightarrow$ PlantUML...** di draw.io.

---

## OPSI 1 (Paling Direkomendasikan & Bisa Diedit Bebas): Buka File `.drawio` 6 Halaman

1. Buka **https://app.diagrams.net/**.
2. Klik **File $\rightarrow$ Open from $\rightarrow$ Device...** lalu pilih:
   `D:\new web\dokumen_seminar\sequence_diagram_cv_hari_dua_putra.drawio`
3. Tersedia **6 Tab** di bagian bawah layar:
   - **`SD-1 Login & RBAC`**: Login multi-peran Admin & Owner + Logout.
   - **`SD-2 Katalog & Keranjang`**: Pencarian/filter katalog, kalkulator diskon grosir, upload desain 25 MB, & session keranjang.
   - **`SD-3 Checkout & WA Nota`**: `DB::transaction` checkout (DP 50% / Lunas / Tunai) & kirim nota WA via `WhatsAppService`.
   - **`SD-4 Verifikasi & Produksi Admin`**: Konfirmasi pembayaran kasir, aturan blokir sebelum bayar, update 6 fase, `OrderStatusUpdated`, & cetak nota.
   - **`SD-5 Pelacakan & Chatbot WA`**: Pelacakan web `/lacak` + upload bukti susulan & chatbot webhook `/fonnte/webhook`.
   - **`SD-6 Laporan & Dashboard Owner`**: Rekap laporan kasir `/admin/reports`, analitik omzet `/owner/dashboard`, & update HPP produk.

---

## OPSI 2: Kode PlantUML Sequence Diagram (Untuk `Arrange -> Insert -> Advanced -> PlantUML...`)

### 1. Kode PlantUML: SD-1 Login & Otentikasi Hak Akses (RBAC)

```plantuml
@startuml
autonumber
skinparam shadowing false
skinparam sequenceMessageAlign center

actor "Admin / Owner" as User
boundary "LoginView\n(/login)" as View
control "AuthController" as Ctrl
entity "Model User\n(MySQL)" as DB
boundary "DashboardView" as Dash

User -> View : Buka /login & pilih peran (Admin / Owner)
activate View
View --> User : Tampilkan form email & password
deactivate View

User -> Ctrl : POST /login (email, password)
activate Ctrl
Ctrl -> DB : Auth::attempt(credentials)
activate DB
DB --> Ctrl : Hasil kecocokan akun & role
deactivate DB

alt Kredensial Valid
    Ctrl --> Dash : Redirect /admin/dashboard atau /owner/dashboard
    activate Dash
    Dash --> User : Render halaman Dashboard sesuai hak akses
    deactivate Dash
else Kredensial Salah
    Ctrl --> View : Kembali ke /login dengan pesan error
end

User -> Ctrl : Klik Logout (POST /logout)
Ctrl -> Ctrl : Auth::logout() & invalidate session
Ctrl --> View : Redirect ke halaman /login
deactivate Ctrl
@enduml
```

---

### 2. Kode PlantUML: SD-2 Katalog, Simulasi Grosir & Unggah Desain Keranjang

```plantuml
@startuml
autonumber
skinparam shadowing false
skinparam sequenceMessageAlign center

actor "Pelanggan" as Cust
boundary "KatalogView\n(/katalog)" as View
control "CatalogController" as CatCtrl
control "CartController" as CartCtrl
entity "Product & Session" as DB

Cust -> CatCtrl : GET /katalog (filter kategori / search)
activate CatCtrl
CatCtrl -> DB : Product::with('category')->paginate()
activate DB
DB --> CatCtrl : Daftar produk katalog
deactivate DB
CatCtrl --> View : Render etalase & detail produk
deactivate CatCtrl

Cust -> View : Input quantity (Kalkulator Diskon 5% / 10% / 15%)
activate View
View --> Cust : Tampilkan estimasi subtotal diskon instan (JS)
deactivate View

Cust -> CartCtrl : POST /keranjang/tambah (Upload Desain / Bantuan Desain)
activate CartCtrl
CartCtrl -> CartCtrl : Validasi ekstensi & ukuran file (maks 25 MB)

alt File Desain Valid
    CartCtrl -> DB : Simpan ke storage/designs & Session('cart')
    activate DB
    DB --> CartCtrl : Item keranjang tersimpan
    deactivate DB
    CartCtrl --> Cust : Redirect /keranjang & tampil subtotal
else Format Tidak Sesuai / > 25 MB
    CartCtrl --> Cust : Tampilkan pesan error validasi berkas
end
deactivate CartCtrl
@enduml
```

---

### 3. Kode PlantUML: SD-3 Transaksi Checkout & Notifikasi WhatsApp Otomatis

```plantuml
@startuml
autonumber
skinparam shadowing false
skinparam sequenceMessageAlign center

actor "Pelanggan" as Cust
boundary "CheckoutView\n(/checkout)" as View
control "CheckoutController" as Ctrl
entity "Customer & Order DB" as DB
boundary "WhatsAppService\n(Fonnte API)" as WA

Cust -> View : Buka halaman /checkout
activate View
View --> Cust : Tampilkan ringkasan & opsi bayar (DP 50% / Lunas / Tunai)
deactivate View

Cust -> Ctrl : POST /checkout (Nama, WA, Alamat, Skema Bayar, Bukti)
activate Ctrl
Ctrl -> Ctrl : Normalisasi No. WA (628...) & hitung DP 50% / Lunas

Ctrl -> DB : DB::transaction: Customer::updateOrCreate()
activate DB
Ctrl -> DB : Order::create (#ORD-YYYYMMDD-XXX)
Ctrl -> DB : OrderItem::create() & OrderStatusHistory::create()
DB --> Ctrl : Commit transaksi sukses
Ctrl -> DB : session()->forget('cart')
deactivate DB

Ctrl -> WA : sendText() Nota Digital Resmi + Info Transfer/Kasir
activate WA
WA --> Cust : Kirim pesan nota resmi ke WhatsApp Pelanggan
deactivate WA

Ctrl --> Cust : Redirect /checkout/sukses/{orderNumber}
deactivate Ctrl
@enduml
```

---

### 4. Kode PlantUML: SD-4 Verifikasi Pembayaran & Update 6 Fase Produksi Admin

```plantuml
@startuml
autonumber
skinparam shadowing false
skinparam sequenceMessageAlign center

actor "Admin Toko\n(Kasir)" as Adm
boundary "AdminOrderView" as View
control "OrderController" as Ctrl
entity "Order & History DB" as DB
boundary "OrderStatusUpdated\n(Fonnte WA)" as WA

Adm -> View : Buka detail order & periksa bukti transfer
activate View
View --> Adm : Tampilkan foto bukti bayar & status pesanan
deactivate View

Adm -> Ctrl : POST /admin/orders/{id}/confirm-payment (DP / Lunas)
activate Ctrl
Ctrl -> DB : Update payment_status, confirmed_by & timestamp
activate DB
DB --> Ctrl : Catat OrderStatusHistory pengesahan kasir
deactivate DB
Ctrl -> WA : Kirim WA Bukti Pengesahan Pembayaran Kasir
activate WA
WA --> Ctrl : Status pengiriman tercatat
deactivate WA

Adm -> Ctrl : PUT /admin/orders/{id} (Pilih 6 Fase Produksi)
alt Pembayaran Transfer Belum Disahkan Kasir
    Ctrl --> Adm : Tolak update & tampilkan peringatan aturan bisnis
else Sudah Disahkan / Tunai
    Ctrl -> DB : Update status fase baru & catat order_status_histories
    activate DB
    DB --> Ctrl : Simpan berhasil
    deactivate DB
    Ctrl -> WA : Dispatch OrderStatusUpdated -> Kirim WA Progres ke Pelanggan
    Ctrl --> Adm : Redirect sukses + siap Cetak Nota Fisik
end
deactivate Ctrl
@enduml
```

---

### 5. Kode PlantUML: SD-5 Pelacakan Mandiri Web & Chatbot WhatsApp Webhook

```plantuml
@startuml
autonumber
skinparam shadowing false
skinparam sequenceMessageAlign center

actor "Pelanggan" as Cust
boundary "TrackingView / WA" as View
control "TrackingController /\nFonnteWebhookController" as Ctrl
entity "Order & Customer DB" as DB

alt Pelacakan via Website (/lacak)
    Cust -> View : Input No. Pesanan (#ORD-...) atau No. WA
    activate View
    View -> Ctrl : GET /lacak (TrackingController::index / show)
    activate Ctrl
    Ctrl -> DB : Query Order::with(items, statusHistories, customer)
    activate DB
    DB --> Ctrl : Data pesanan & riwayat fase
    deactivate DB
    Ctrl --> View : Render linimasa 6 fase produksi & status bayar
    deactivate Ctrl
    View --> Cust : Tampilkan progres real-time
    deactivate View

    opt Upload Bukti Transfer Susulan
        Cust -> Ctrl : POST /lacak/{orderNumber}/upload-bukti
        activate Ctrl
        Ctrl -> DB : Simpan payment_proof & ubah status Menunggu Konfirmasi
        Ctrl --> Cust : Tampilkan notifikasi bukti berhasil diunggah
        deactivate Ctrl
    end
else Pelacakan via Chatbot WhatsApp (/fonnte/webhook)
    Cust -> View : Kirim chat WA berisi No. Order atau "STATUS"
    activate View
    View -> Ctrl : POST /fonnte/webhook (FonnteWebhookController::handle)
    activate Ctrl
    Ctrl -> DB : Cari pesanan berdasarkan No. Order atau No. WA pengirim
    activate DB
    DB --> Ctrl : Detail & status produksi terkini
    deactivate DB
    Ctrl --> View : Return JSON balasan terformat
    deactivate Ctrl
    View --> Cust : Kirim balasan status otomatis ke WhatsApp Pelanggan
    deactivate View
end
@enduml
```

---

### 6. Kode PlantUML: SD-6 Laporan Kasir & Dashboard Analitik Finansial Owner

```plantuml
@startuml
autonumber
skinparam shadowing false
skinparam sequenceMessageAlign center

actor "Admin / Owner" as User
boundary "ReportView &\nOwnerDashboardView" as View
control "ReportController /\nOwnerDashboardController" as Ctrl
entity "Order & Product DB" as DB

alt Admin Toko: Rekap Laporan Penjualan (/admin/reports)
    User -> View : Pilih filter tanggal, status & metode pembayaran
    activate View
    View -> Ctrl : GET /admin/reports (ReportController::index)
    activate Ctrl
    Ctrl -> DB : Query transaksi Orders sesuai filter & hitung total omzet
    activate DB
    DB --> Ctrl : Data transaksi & akumulasi pendapatan
    deactivate DB
    Ctrl --> View : Render tabel laporan siap cetak
    deactivate Ctrl
    View --> User : Tampilkan laporan & tombol Cetak Laporan
    deactivate View
else Pemilik Toko (Owner): Dashboard Analitik & HPP (/owner/dashboard)
    User -> Ctrl : GET /owner/dashboard (OwnerDashboardController::index)
    activate Ctrl
    Ctrl -> DB : Agregasi Omzet, MoM Growth, AOV & Arus Kas (Transfer vs Tunai)
    activate DB
    Ctrl -> DB : Query Top Products & hitung margin profit berdasarkan HPP
    DB --> Ctrl : Data metrik eksekutif & tren 6 bulan
    deactivate DB
    Ctrl --> View : Render grafik & kartu KPI finansial
    deactivate Ctrl
    View --> User : Tampilkan Dashboard Analitik & Cetak Laporan Resmi

    opt Penyesuaian Biaya HPP Produk
        User -> Ctrl : POST /owner/products/{product}/cost (material_cost, design_fee)
        activate Ctrl
        Ctrl -> DB : Update HPP pada tabel products
        Ctrl --> User : Refresh dashboard dengan margin laba terbaru
        deactivate Ctrl
    end
end
@enduml
```
