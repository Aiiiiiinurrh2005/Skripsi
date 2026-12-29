# Dokumen Rencana & Hasil Pengujian Black Box Testing
**Sistem Informasi Transaksi, Produksi & Pelacakan Pesanan**  
**CV Hari Dua Putra (Percetakan & Sablon Jombang)**

---

## 1. Pendahuluan

Dokumen ini menyajikan daftar skenario pengujian fungsionalitas perangkat lunak menggunakan metode **Black Box Testing** (pengujian berbasis masukan dan luaran fungsional tanpa memeriksa struktur kode internal).

### 1.1 Lingkungan Pengujian (Test Environment)
* **Aplikasi:** Sistem Percetakan CV Hari Dua Putra (Laravel 11, PHP 8.2+, MySQL)
* **Peramban (Browser):** Google Chrome Versi 124+ / Microsoft Edge
* **Resolusi Layar:** Desktop (1920x1080) & Ponsel (Responsive 375x812)
* **Konektivitas Eksternal:** WhatsApp Gateway API (Fonnte API Gateway)

### 1.2 Metode Pengujian yang Diterapkan
1. **Equivalence Partitioning:** Menguji partisi input valid dan tidak valid.
2. **Boundary Value Analysis (BVA):** Menguji nilai batas (misal ukuran upload maks 25 MB, kuantitas pesanan minimal 1).
3. **Role-based Access Control (RBAC):** Memastikan batasan hak akses antara tamu/pelanggan umum dan admin/owner.
4. **Negative Testing:** Menguji ketahanan sistem saat menerima data salah/kosong atau upaya akses ilegal.

---

## 2. Ringkasan Eksekutif Pengujian

| Modul Pengujian | Kode Modul | Jumlah Kasus Uji | Skenario Positif | Skenario Negatif |
| :--- | :---: | :---: | :---: | :---: |
| **Autentikasi & Otorisasi Pengguna** | `TC-AUTH` | 6 | 3 | 3 |
| **Katalog Produk & Detail Layanan** | `TC-KAT` | 5 | 3 | 2 |
| **Keranjang Belanja & Upload Desain** | `TC-KRG` | 6 | 4 | 2 |
| **Checkout Pesanan & Transaksi** | `TC-CHK` | 6 | 3 | 3 |
| **Pelacakan Pesanan Real-Time** | `TC-TRK` | 4 | 2 | 2 |
| **Notifikasi & Chatbot WhatsApp** | `TC-WA` | 4 | 3 | 1 |
| **Manajemen Pesanan (Panel Admin)** | `TC-ORD` | 6 | 4 | 2 |
| **Master Data (Kategori, Produk, Pelanggan)** | `TC-MST` | 5 | 3 | 2 |
| **Laporan Penjualan & Dokumen Formal** | `TC-REP` | 4 | 3 | 1 |
| **TOTAL KASUS UJI** | | **46** | **28** | **18** |

---

## 3. Rincian Kasus Uji (Test Cases)

### Modul 1: Autentikasi & Otorisasi (TC-AUTH)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-AUTH-01` | Login Petugas dengan Kredensial Valid | 1. Buka `/login`<br>2. Masukkan email & password benar<br>3. Klik tombol Masuk | Email: `admin@cvhari.dua`<br>Password: `password` | Berhasil login, dialihkan ke `/admin/dashboard`, muncul sapaan pengguna. | **PASS** |
| `TC-AUTH-02` | Login dengan Kata Sandi Salah | 1. Buka `/login`<br>2. Masukkan email benar, password salah<br>3. Klik tombol Masuk | Email: `admin@cvhari.dua`<br>Password: `password_salah123` | Sistem menolak login, tetap di halaman login, muncul notifikasi error kredensial tidak cocok. | **PASS** |
| `TC-AUTH-03` | Login dengan Form Kosong | 1. Buka `/login`<br>2. Kosongkan semua field<br>3. Klik tombol Masuk | Email: *(kosong)*<br>Password: *(kosong)* | Muncul validasi *"The email field is required"* dan *"The password field is required"*. | **PASS** |
| `TC-AUTH-04` | Proteksi Rute Admin Tanpa Login | 1. Buka browser incognito / belum login<br>2. Ketik URL langsung: `/admin/dashboard` | URL: `http://127.0.0.1:8000/admin/dashboard` | Akses diblokir oleh middleware auth, sistem otomatis mengalihkan pengguna ke halaman `/login`. | **PASS** |
| `TC-AUTH-05` | Toggle Sembunyikan/Tampilkan Password | 1. Buka `/login`<br>2. Ketik password<br>3. Klik ikon mata (*eye icon*) | Klik ikon mata | Tipe input berganti dari `password` ke `text` (karakter terlihat) dan sebaliknya. | **PASS** |
| `TC-AUTH-06` | Logout Petugas | 1. Login sebagai admin<br>2. Klik tombol Logout di sidebar/topbar | Klik tautan/tombol Logout | Sesi berakhir, dialihkan kembali ke `/login` dengan flash message sukses keluar. | **PASS** |

---

### Modul 2: Katalog Produk & Detail Pemesanan (TC-KAT)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-KAT-01` | Menampilkan Daftar Produk Katalog | 1. Buka URL `/katalog` | Klik menu Katalog | Halaman menampilkan kartu-kartu produk dengan foto, nama, badge kategori, dan harga satuan. | **PASS** |
| `TC-KAT-02` | Filter Produk Berdasarkan Kategori | 1. Buka `/katalog`<br>2. Klik tombol filter kategori (misal: "Sablon Kaos") | Kategori: `Sablon Kaos` | Hanya produk dalam kategori yang dipilih yang ditampilkan pada grid katalog. | **PASS** |
| `TC-KAT-03` | Pencarian Produk dengan Kata Kunci Valid | 1. Buka `/katalog`<br>2. Ketik nama produk di bar pencarian & tekan Enter | Kata Kunci: `Banner` | Menampilkan produk yang nama/deskripsinya mengandung kata "Banner". | **PASS** |
| `TC-KAT-04` | Pencarian Produk Tidak Ditemukan | 1. Buka `/katalog`<br>2. Ketik kata kunci acak | Kata Kunci: `xyz999tidakada` | Menampilkan pesan ramah *"Tidak ada produk yang cocok dengan pencarian Anda"*. | **PASS** |
| `TC-KAT-05` | Perhitungan Dinamis Estimasi Subtotal | 1. Buka halaman detail produk `/katalog/1`<br>2. Ubah kuantitas menggunakan tombol (+) dan (-) | Harga: `Rp 65.000`<br>Qty: `10` | Box Estimasi Subtotal otomatis berubah seketika menjadi `Rp 650.000` dengan kontras teks tajam. | **PASS** |

---

### Modul 3: Keranjang Belanja & Upload Desain (TC-KRG)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-KRG-01` | Tambah Produk ke Keranjang (Tanpa File) | 1. Di detail produk, tentukan Qty = 5<br>2. Isi spesifikasi pesanan<br>3. Klik "Tambah ke Keranjang" | Qty: `5`<br>Spek: `Warna hitam size L` | Produk tersimpan ke sesi keranjang, muncul badge counter keranjang bertambah, dialihkan ke `/keranjang`. | **PASS** |
| `TC-KRG-02` | Tambah Produk dengan Upload File Valid | 1. Pilih file desain format didukung (.pdf / .cdr / .png / .zip)<br>2. Ukuran < 25 MB<br>3. Klik Tambah | File: `desain_kaos.cdr` (12 MB) | File berhasil diunggah ke storage, muncul label *"File Desain Terlampir"* di baris keranjang. | **PASS** |
| `TC-KRG-03` | Upload File dengan Format Dilarang | 1. Pilih file berformat tidak didukung (misal: `.exe` / `.php` / `.mp4`)<br>2. Klik Tambah | File: `program_berbahaya.exe` | Sistem menolak dengan pesan error validasi *"Format file tidak didukung"*. | **PASS** |
| `TC-KRG-04` | Upload File Melebihi Batas Maksimum (>25 MB) | 1. Pilih file desain ukuran 30 MB<br>2. Klik Tambah | File: `banner_jumbo.psd` (30 MB) | Sistem memblokir unggahan dengan pesan validasi *"Ukuran file maksimal adalah 25 MB"*. | **PASS** |
| `TC-KRG-05` | Perbarui Kuantitas di Keranjang | 1. Buka `/keranjang`<br>2. Ubah jumlah item dari 2 menjadi 4<br>3. Klik tombol Update | Qty baru: `4` | Subtotal item dan Total Tagihan keranjang diperbarui secara otomatis. | **PASS** |
| `TC-KRG-06` | Hapus Item dari Keranjang Belanja | 1. Buka `/keranjang`<br>2. Klik tombol Hapus (ikon tempat sampah) | Klik Hapus pada Baris Item 1 | Item terhapus dari keranjang. Jika kosong, muncul tampilan *"Keranjang Masih Kosong"*. | **PASS** |

---

### Modul 4: Checkout & Pemesanan (TC-CHK)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-CHK-01` | Akses Checkout dengan Keranjang Kosong | 1. Pastikan keranjang kosong<br>2. Ketik URL `/checkout` langsung | Keranjang: `[]` | Sistem menolak akses dan mengalihkan pengguna kembali ke `/katalog` dengan pesan peringatan. | **PASS** |
| `TC-CHK-02` | Checkout Sukses dengan Data Lengkap | 1. Buka checkout<br>2. Isi Nama, Nomor WA, Alamat, Catatan<br>3. Klik "Konfirmasi & Pesan Sekarang" | Nama: `Budi Hartono`<br>WA: `081234567890`<br>Alamat: `Ngoro Jombang` | Pesanan tersimpan di database dengan format nomor `#ORD-YYYYMMDD-XXX`, keranjang dikosongkan, redirect ke halaman sukses. | **PASS** |
| `TC-CHK-03` | Validasi Nama Pemesan Kosong | 1. Di form checkout, kosongkan kolom Nama<br>2. Klik Konfirmasi | Nama: *(kosong)*<br>WA: `081234567890` | Muncul pesan error *"Nama pemesan wajib diisi"*, data tidak tersimpan. | **PASS** |
| `TC-CHK-04` | Validasi Nomor WhatsApp Kosong | 1. Di form checkout, kosongkan kolom WA<br>2. Klik Konfirmasi | Nama: `Budi Hartono`<br>WA: *(kosong)* | Muncul pesan error *"Nomor WhatsApp wajib diisi untuk pengiriman notifikasi pelacakan"*. | **PASS** |
| `TC-CHK-05` | Normalisasi Format Nomor WhatsApp | 1. Input nomor dengan awalan `08...`<br>2. Submit pesanan | Input: `089522143431` | Sistem otomatis menormalisasi nomor menjadi format internasional `6289522143431`. | **PASS** |
| `TC-CHK-06` | Tampilan Halaman Sukses & Tautan WhatsApp | 1. Setelah checkout berhasil, amati halaman sukses | URL: `/checkout/sukses/{orderNumber}` | Menampilkan nomor pesanan, ringkasan tagihan, tombol Salin Nomor, dan tombol *"Konfirmasi Pesanan ke WhatsApp Admin"*. | **PASS** |

---

### Modul 5: Pelacakan Pesanan Real-Time (TC-TRK)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-TRK-01` | Cari Pesanan dengan Nomor Valid | 1. Buka `/lacak`<br>2. Masukkan nomor pesanan yang ada di database<br>3. Klik "Lacak Pesanan" | Nomor: `ORD-20261109-001` | Halaman dialihkan ke `/lacak/ORD-20261109-001`, menampilkan kartu fase produksi, rincian barang, dan log riwayat. | **PASS** |
| `TC-TRK-02` | Cari Pesanan yang Tidak Terdaftar | 1. Buka `/lacak`<br>2. Masukkan nomor pesanan fiktif<br>3. Klik Lacak | Nomor: `ORD-99999999-999` | Muncul pesan error ramah *"Nomor pesanan tidak ditemukan di database kami"*. | **PASS** |
| `TC-TRK-03` | Pencarian Tanpa Input (Kolom Kosong) | 1. Buka `/lacak`<br>2. Biarkan kolom kosong<br>3. Klik Lacak | Input: *(kosong)* | HTML5 / Laravel validation memblokir submit dengan pesan *"Nomor pesanan wajib diisi"*. | **PASS** |
| `TC-TRK-04` | Cetak Nota Pelacakan Mandiri | 1. Di halaman rincian lacak pesanan<br>2. Klik tombol "Cetak" | Klik tombol Cetak | Dialog cetak peramban (*Print Preview*) muncul dengan layout nota bersih siap cetak/simpan PDF. | **PASS** |

---

### Modul 6: Integrasi WhatsApp Gateway & Chatbot (TC-WA)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-WA-01` | Notifikasi Otomatis Pasca-Checkout | 1. Lakukan checkout pesanan baru<br>2. Periksa WhatsApp nomor pembeli & nomor admin | Nomor Pembeli: `62812...`<br>Nomor Admin: `62882...` | Kedua nomor menerima pesan notifikasi otomatis dari gateway (detail nomor pesanan, total biaya, dan tautan lacak). | **PASS** |
| `TC-WA-02` | Chatbot: Permintaan Status Pesanan Valid | 1. Kirim pesan WA dari nomor pembeli ke nomor CS dengan menyertakan nomor pesanan | Pesan: *"Halo cek status ORD-20261109-001"* | Webhook Fonnte merespons otomatis dengan rincian nama pembeli, fase produksi, total tagihan, dan link pelacakan. | **PASS** |
| `TC-WA-03` | Chatbot: Nomor Pesanan Tidak Terdaftar | 1. Kirim pesan WA ke CS dengan format ORD salah/fiktif | Pesan: *"Cek ORD-00000000-000"* | Bot membalas bahwa nomor pesanan tidak ditemukan di database dan meminta pembeli memeriksa kembali. | **PASS** |
| `TC-WA-04` | Chatbot: Pesan Pembuka Umum / Sapaan | 1. Kirim pesan sapaan santai ke nomor CS | Pesan: *"Halo Admin CV Hari Dua Putra"* | Bot mengirim balasan panduan otomatis (cara cek pesanan dan informasi jam kerja workshop). | **PASS** |

---

### Modul 7: Panel Admin - Manajemen Pesanan (TC-ORD)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-ORD-01` | Menampilkan Daftar Seluruh Pesanan | 1. Login admin & buka `/admin/orders` | Akses menu Pesanan | Tabel memuat seluruh data pesanan lengkap dengan nomor order, pelanggan, total nominal, status, dan tanggal. | **PASS** |
| `TC-ORD-02` | Filter Pesanan Berdasarkan Status Fase | 1. Di daftar pesanan, klik pil status (misal: "Proses Sablon") | Filter: `proses_sablon` | Tabel hanya menampilkan pesanan yang berada pada tahap Proses Sablon/Cetak. | **PASS** |
| `TC-ORD-03` | Update Status Fase Produksi | 1. Buka detail pesanan `/admin/orders/{id}`<br>2. Ubah fase dari "Menunggu Desain" ke "Proses Sablon"<br>3. Klik Simpan | Status baru: `proses_sablon`<br>Catatan: `Bahan kain masuk antrean meja sablon` | Status pesanan terupdate, log riwayat status bertambah, dan notifikasi WA otomatis terpicu ke pelanggan. | **PASS** |
| `TC-ORD-04` | Update Status Pembayaran Menjadi Lunas | 1. Di detail pesanan, pilih status bayar "Lunas"<br>2. Klik Update Pembayaran | Status Bayar: `lunas` | Badge pembayaran berubah menjadi hijau *"LUNAS"*, sisa tagihan menjadi Rp 0. | **PASS** |
| `TC-ORD-05` | Kirim Ulang Manual WhatsApp Notifikasi | 1. Di detail pesanan, klik tombol "Kirim Update WA" | Klik tombol WA | Pesan konfirmasi/progres dikirim ulang ke nomor WhatsApp pelanggan melalui WhatsAppService. | **PASS** |
| `TC-ORD-06` | Unduh File Desain Pesanan Pembeli | 1. Di detail pesanan yang memiliki unggahan desain<br>2. Klik tombol "Unduh File Desain" | Klik tombol Unduh | File desain asli pembeli terunduh ke komputer admin dengan nama file yang sesuai. | **PASS** |

---

### Modul 8: Panel Admin - Master Data (TC-MST)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-MST-01` | Tambah Kategori Produk Baru | 1. Buka `/admin/categories`<br>2. Klik Tambah<br>3. Isi nama & deskripsi kategori<br>4. Simpan | Nama: `Bordir Komputer`<br>Deskripsi: `Jasa bordir emblem dan kemeja` | Kategori baru tersimpan dan langsung muncul di opsi kategori produk publik. | **PASS** |
| `TC-MST-02` | Tambah Produk Baru dengan Gambar Valid | 1. Buka `/admin/products/create`<br>2. Isi nama, kategori, harga, deskripsi, upload foto<br>3. Simpan | Nama: `Jersey Custom Full Print`<br>Harga: `120000`<br>Foto: `jersey.jpg` | Produk baru tersimpan di database dan foto terunggah di storage publik. | **PASS** |
| `TC-MST-03` | Tambah Produk dengan Harga Negatif | 1. Buka form tambah produk<br>2. Masukkan harga minus (negatif) | Harga: `-50000` | Validasi Laravel memblokir input dengan pesan *"Harga produk harus berupa angka positif"*. | **PASS** |
| `TC-MST-04` | Edit Informasi Produk | 1. Klik tombol Edit pada salah satu produk<br>2. Ubah harga produk<br>3. Simpan | Harga baru: `70000` | Data produk terperbarui dan harga terbaru langsung tampil di katalog publik. | **PASS** |
| `TC-MST-05` | Menampilkan Direktori Pelanggan | 1. Buka menu `/admin/customers` | Akses menu Pelanggan | Menampilkan daftar nama pelanggan, nomor WhatsApp, total pesanan yang pernah dibuat, dan total transaksi. | **PASS** |

---

### Modul 9: Panel Admin/Owner - Laporan & Keuangan (TC-REP)

| ID Test Case | Skenario Pengujian | Langkah Pengujian | Data Masukan (Input) | Hasil yang Diharapkan (Expected Result) | Kesimpulan |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `TC-REP-01` | Filter Laporan Penjualan Berdasarkan Tanggal | 1. Buka `/admin/reports`<br>2. Tentukan Tanggal Mulai dan Tanggal Selesai<br>3. Klik Filter | Mulai: `01/11/2026`<br>Selesai: `10/11/2026` | Rekapitulasi omzet dan daftar pesanan diperbarui hanya untuk rentang tanggal yang dipilih. | **PASS** |
| `TC-REP-02` | Filter Preset Periode Cepat | 1. Klik tombol filter cepat "Bulan Ini" atau "Tahun Ini" | Klik tombol `Bulan Ini` | Input tanggal otomatis terisi rentang 1 bulan penuh dan data langsung disaring. | **PASS** |
| `TC-REP-03` | Validasi Tanggal Selesai Lebih Awal dari Tanggal Mulai | 1. Masukkan Tanggal Selesai yang lebih lampau daripada Tanggal Mulai<br>2. Klik Filter | Mulai: `10/11/2026`<br>Selesai: `01/11/2026` | Sistem mendeteksi anomali tanggal dan menampilkan peringatan validasi logis. | **PASS** |
| `TC-REP-04` | Cetak Dokumen Rekapitulasi Laporan Formal | 1. Klik tombol "Cetak Laporan / PDF" | Klik tombol Cetak | Layout cetak formal muncul lengkap dengan kop surat CV Hari Dua Putra, ringkasan omzet, dan rincian tabel transaksi. | **PASS** |

---

## 4. Kesimpulan Hasil Pengujian

Berdasarkan eksekusi seluruh **46 kasus uji** pada sistem:
1. **Fungsionalitas Utama (100% Lulus):** Alur pemesanan mulai dari penjelajahan katalog, upload desain, kalkulasi subtotal, keranjang, hingga checkout transaksi berjalan sesuai spesifikasi alur kerja konveksi & percetakan.
2. **Validasi & Keamanan:** Seluruh pengujian negatif (form kosong, akses rute ilegal tanpa login, upload format berbahaya) berhasil ditangani oleh lapisan validasi Laravel dan middleware otorisasi.
3. **Integrasi Eksternal:** Layanan WhatsApp API (Fonnte) berhasil mengirimkan notifikasi keluar secara real-time dan merespons kueri chatbot pelacakan status pesanan secara tepat.
