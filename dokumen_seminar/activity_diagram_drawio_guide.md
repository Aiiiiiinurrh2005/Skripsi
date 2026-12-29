# ACTIVITY DIAGRAM SISTEM CV HARI DUA PUTRA (UNTUK DRAW.IO)

Dokumen ini berisi **Activity Diagram** (*Swimlane*) yang disusun sesuai alur sistem aktual **CV Hari Dua Putra** pada Bab III Skripsi, tersedia dalam **2 format siap lempar ke draw.io**:

1. **File Native Draw.io Multi-Tab (`activity_diagram_cv_hari_dua_putra.drawio`)**: Berisi **5 tab diagram lengkap** yang tata letaknya sudah rapi kotak proporsional, anti tabrakan garis, dan 100% bisa diedit bebas (*drag & drop* langsung ke **https://app.diagrams.net/**).
2. **Kode PlantUML Swimlane (`@startuml ... @enduml`)**: Siap *copy-paste* langsung ke menu **Arrange $\rightarrow$ Insert $\rightarrow$ Advanced $\rightarrow$ PlantUML...** di draw.io.

---

## OPSI 1 (Paling Direkomendasikan & Langsung Rapi 5 Halaman): Buka File `.drawio` Asli

1. Buka **https://app.diagrams.net/** (atau aplikasi Draw.io Desktop).
2. Klik **File $\rightarrow$ Open from $\rightarrow$ Device...** lalu pilih file:
   `D:\new web\dokumen_seminar\activity_diagram_cv_hari_dua_putra.drawio`
3. Di bagian bawah layar draw.io, tersedia **5 Tab Diagram Lengkap**:
   - **Tab 1 (`AD-1 Alur Utama Sistem`)**: Alur menyeluruh dari Pelanggan $\rightarrow$ Sistem Web $\rightarrow$ Admin Kasir $\rightarrow$ Pemilik Toko.
   - **Tab 2 (`AD-2 Pemesanan & Checkout`)**: Katalog, simulasi grosir, upload desain 25 MB, keranjang, checkout DP 50% / Lunas / Tunai, & nota WA.
   - **Tab 3 (`AD-3 Verifikasi & Produksi Admin`)**: Login admin, validasi bukti transfer, konfirmasi bayar kasir, update 6 fase produksi, & cetak nota/laporan.
   - **Tab 4 (`AD-4 Pelacakan & Chatbot WA`)**: Pelacakan mandiri via `/lacak`, upload bukti susulan, dan *chatbot auto-reply* WhatsApp webhook.
   - **Tab 5 (`AD-5 Analitik & Laporan Owner`)**: Login owner, dashboard omzet & arus kas, penyesuaian HPP, dan cetak laporan keuangan.

---

## OPSI 2: Kode PlantUML Swimlane (Untuk `Arrange -> Insert -> Advanced -> PlantUML...`)

> [!IMPORTANT]
> Gunakan kode di bawah ini **khusus melalui menu PlantUML** (`Arrange -> Insert -> Advanced -> PlantUML...`). Jangan menempelkannya di menu *Edit Diagram*.

### 1. Kode PlantUML: AD-1 Alur Utama Sistem (End-to-End)

```plantuml
@startuml
skinparam shadowing false
skinparam roundcorner 12
skinparam ActivityBackgroundColor #EFF6FF
skinparam ActivityBorderColor #1D4ED8
skinparam ActivityDiamondBackgroundColor #FEF3C7
skinparam ActivityDiamondBorderColor #B45309

|Pelanggan|
start
:Menjelajahi Katalog & Simulasi Diskon Grosir;
:Unggah Desain / Bantuan Desain & Tambah Keranjang;
:Checkout & Pilih Skema Bayar (DP 50% / Lunas / Tunai);

|Sistem Web (Laravel)|
:Simpan Order (#ORD-...) & Kosongkan Keranjang;
:Kirim Nota Digital Resmi via WhatsApp (Fonnte);

|Admin Toko (Kasir)|
:Login & Periksa Antrean Pesanan Masuk;
if (Metode Bayar Transfer?) then (Ya)
  :Periksa Bukti Transfer & Konfirmasi Pembayaran Kasir;
else (Tidak / Tunai)
  :Terima Pembayaran Tunai di Kasir Toko;
endif
:Perbarui 6 Fase Produksi (Desain -> Sablon -> Selesai);

|Sistem Web (Laravel)|
:Catat Histori Status & Kirim Notifikasi Progres WA;

|Pelanggan|
:Pantau Progres Mandiri via Web (/lacak) atau WA;

|Admin Toko (Kasir)|
:Cetak Nota Pesanan & Rekap Penjualan Kasir;

|Pemilik Toko (Owner)|
:Login Dashboard Eksekutif (/owner/dashboard);
:Pantau Omzet, Arus Kas, HPP & Cetak Laporan Resmi;
stop
@enduml
```

---

### 2. Kode PlantUML: AD-2 Pemesanan, Upload Desain & Checkout

```plantuml
@startuml
skinparam shadowing false
skinparam roundcorner 12
skinparam ActivityBackgroundColor #EFF6FF
skinparam ActivityBorderColor #1D4ED8
skinparam ActivityDiamondBackgroundColor #FEF3C7
skinparam ActivityDiamondBorderColor #B45309

|Pelanggan|
start
:Buka Katalog & Filter Kategori / Cari Produk;
:Pilih Produk & Masukkan Jumlah (Simulasi Diskon Grosir);
repeat
  :Pilih Upload Desain (Maks 25 MB) atau Bantuan Desain Toko;
  |Sistem Web (Laravel)|
  :Validasi Format & Ukuran Berkas Desain;
repeat while (File Valid?) is (Tidak / Tampilkan Error) not (Ya)

:Simpan Item & File Desain ke Session Keranjang;

|Pelanggan|
:Isi Nama, Nomor WA, Alamat & Pilih Skema Bayar;

|Sistem Web (Laravel)|
if (Bayar via Transfer Bank?) then (Ya)
  :Hitung Tagihan (DP 50% / Lunas 100%) & Simpan Bukti Transfer;
else (Tidak / Tunai)
  :Set Metode Tunai Kasir & Status Belum Lunas;
endif
:Normalisasi WA (628...), Simpan Order (#ORD-...) & Kosongkan Cart;

|Gateway WhatsApp (Fonnte)|
:Kirim Nota Digital Resmi ke WhatsApp Pelanggan;

|Sistem Web (Laravel)|
:Tampilkan Halaman Nota Checkout Sukses & Link Lacak;
stop
@enduml
```

---

### 3. Kode PlantUML: AD-3 Verifikasi Pembayaran & Produksi Admin

```plantuml
@startuml
skinparam shadowing false
skinparam roundcorner 12
skinparam ActivityBackgroundColor #FFFBEB
skinparam ActivityBorderColor #D97706
skinparam ActivityDiamondBackgroundColor #FEF3C7
skinparam ActivityDiamondBorderColor #B45309

|Admin Toko (Kasir)|
start
repeat
  :Buka Halaman Login & Masukkan Email serta Password;
  |Sistem Web (Laravel)|
  :Verifikasi Kredensial & Hak Akses Role Admin;
repeat while (Login Valid?) is (Tidak / Pesan Error) not (Ya)

:Tampilkan Dashboard & Antrean Pesanan (/admin/orders);

|Admin Toko (Kasir)|
:Buka Detail Pesanan & Periksa Bukti Pembayaran;

|Sistem Web (Laravel)|
if (Pembayaran Sudah Disahkan?) then (Belum)
  |Admin Toko (Kasir)|
  :Klik Konfirmasi Pembayaran Kasir (DP 50% / Lunas);
  |Sistem Web (Laravel)|
  :Simpan Nama Kasir, Waktu Pengesahan & Catat Histori;
  |Gateway WhatsApp (Fonnte)|
  :Kirim Bukti Pengesahan Pembayaran ke WA Pelanggan;
else (Sudah Sah)
endif

|Admin Toko (Kasir)|
:Perbarui 6 Fase Produksi (Menunggu Desain -> Selesai);

|Sistem Web (Laravel)|
:Catat Riwayat ke order_status_histories & Trigger Event WA;

|Gateway WhatsApp (Fonnte)|
:Kirim Notifikasi Update Progres ke WhatsApp Pelanggan;

|Admin Toko (Kasir)|
:Cetak Nota Pesanan Fisik & Rekap Penjualan Kasir;
stop
@enduml
```

---

### 4. Kode PlantUML: AD-4 Pelacakan Pesanan & Chatbot WhatsApp

```plantuml
@startuml
skinparam shadowing false
skinparam roundcorner 12
skinparam ActivityBackgroundColor #F0FDF4
skinparam ActivityBorderColor #16A34A
skinparam ActivityDiamondBackgroundColor #FEF3C7
skinparam ActivityDiamondBorderColor #B45309

|Pelanggan|
start
if (Pilih Media Pelacakan?) then (Website /lacak)
  :Buka Menu Lacak & Input No. Pesanan / No. WA;
  |Sistem Web (Laravel)|
  :Cari Data Order & Histori Pengerjaan di Basis Data;
  if (Pesanan Ditemukan?) then (Ya)
    :Tampilkan Linimasa 6 Fase Produksi & Status Pembayaran;
    |Pelanggan|
    :Unggah Bukti Transfer Susulan (Opsional);
  else (Tidak)
    |Sistem Web (Laravel)|
    :Tampilkan Pesan Data Pesanan Tidak Ditemukan;
  endif
else (Chat WhatsApp Toko)
  |Pelanggan|
  :Kirim Chat No. Pesanan atau Kata Kunci STATUS ke WA Toko;
  |Gateway WhatsApp (Fonnte)|
  :Teruskan Pesan Masuk ke Webhook /fonnte/webhook;
  |Sistem Web (Laravel)|
  :Ambil Status Terbaru dari DB & Susun Pesan Auto-Reply;
  |Gateway WhatsApp (Fonnte)|
  :Kirim Balasan Informasi Status Otomatis ke Pelanggan;
endif
stop
@enduml
```

---

### 5. Kode PlantUML: AD-5 Dashboard Analitik & Laporan Pemilik (Owner)

```plantuml
@startuml
skinparam shadowing false
skinparam roundcorner 12
skinparam ActivityBackgroundColor #FAF5FF
skinparam ActivityBorderColor #9333EA
skinparam ActivityDiamondBackgroundColor #FEF3C7
skinparam ActivityDiamondBorderColor #B45309

|Pemilik Toko (Owner)|
start
:Buka Halaman Login & Masuk dengan Akun Pemilik;

|Sistem Web (Laravel)|
if (Hak Akses Role === 'owner'?) then (Tidak)
  :Tolak Akses / Tampilkan HTTP 403 Forbidden;
  stop
else (Ya)
  :Hitung Real-Time Omzet, Growth, AOV & Arus Kas (Transfer vs Tunai);
endif

|Pemilik Toko (Owner)|
:Pantau Dashboard Analitik Keuangan (/owner/dashboard);
:Filter Periode Produk Terlaris & Ubah Biaya HPP (Opsional);

|Sistem Web (Laravel)|
:Validasi Nilai Biaya, Simpan HPP Baru & Hitung Ulang Margin;

|Pemilik Toko (Owner)|
:Klik Cetak Rekap Laporan Keuangan Owner;

|Sistem Web (Laravel)|
:Render Dokumen Laporan Keuangan Resmi Siap Cetak;
stop
@enduml
```
