# BAB IV: PENGUJIAN DAN PEMBAHASAN

## 4.3.18 Pengujian Use Case

Pengujian *black box* dilakukan untuk memastikan setiap *use case* berjalan sebagaimana mestinya tanpa meninjau struktur kode program. Pengujian mencakup sembilan *use case* (UC-1 sampai UC-9) dengan total 54 skenario uji: TC-01 sampai TC-46 untuk UC-1 sampai UC-8, dan TC-47 sampai TC-54 untuk UC-9 (Laporan Penjualan & Keuangan). Data yang dipakai pada pengujian adalah data operasional workshop CV Hari Dua Putra (periode 02 November–25 November 2026, 6 kategori layanan, 8 jenis produk cetak dan sablon, 61 data pelanggan, 20 baris transaksi pesanan, dan 45 riwayat log fase produksi).

Sistem Informasi Pemesanan dan Manajemen Produksi Percetakan & Sablon pada **CV Hari Dua Putra** melibatkan 3 (tiga) aktor utama pengguna sistem, yaitu:
1. **Pelanggan (*Customer / Public*)**: Meliputi aktivitas penelusuran katalog, simulasi biaya grosir, pemesanan, pengunggahan desain custom, serta pelacakan mandiri.
2. **Admin Toko (*Workshop Operator / Kasir*)**: Meliputi aktivitas verifikasi bukti bayar, pengolahan master data (kategori, produk, dan HPP biaya bahan & desain), pembaruan status pengerjaan produksi sablon/cetak, pemicuan notifikasi WhatsApp otomatis, dan pencetakan nota fisik.
3. **Pemilik Toko (*Owner / Pimpinan*)**: Meliputi pemantauan analitik finansial eksekutif (*omzet*, *growth rate*, AOV, rasio arus kas tunai vs transfer) serta pencetakan laporan pertanggungjawaban.

---

### A. Diagram Use Case Sistem

Sembilan *use case* utama yang diuji dalam sistem ini beserta hubungan interaksi fungsionalnya terhadap aktor pengguna disajikan melalui diagram *Use Case* berikut:

```mermaid
flowchart LR
    subgraph AktorPublik["Aktor Luar"]
        Cust((Pelanggan))
    end

    subgraph SistemCV["Sistem Informasi CV Hari Dua Putra"]
        UC1["UC-1: Otentikasi & Hak Akses Pengguna"]
        UC2["UC-2: Penelusuran Katalog & Detail Produk"]
        UC3["UC-3: Simulasi Harga & Diskon Grosir"]
        UC4["UC-4: Kelola Keranjang & Unggah Desain"]
        UC5["UC-5: Transaksi Checkout & Skema Bayar"]
        UC6["UC-6: Pelacakan Pesanan Real-Time"]
        UC7["UC-7: Integrasi WhatsApp & Chatbot"]
        UC8["UC-8: Operasional Workshop & Alur Kasir"]
        UC9["UC-9: Laporan Penjualan & Keuangan"]
    end

    subgraph AktorInternal["Aktor Internal & Gateway"]
        Adm((Admin Toko))
        Own((Pemilik Toko))
        WA((Gateway Fonnte))
    end

    Cust --> UC2
    Cust --> UC3
    Cust --> UC4
    Cust --> UC5
    Cust --> UC6
    Cust --> UC7

    Adm --> UC1
    Adm --> UC8
    Adm --> UC9

    Own --> UC1
    Own --> UC9

    UC7 -.-> WA
    UC8 -.-> WA
```

---

### B. Matriks Skenario dan Hasil Pengujian Use Case (TC-01 s/d TC-54)

Berikut adalah penjabaran hasil pengujian dari masing-masing *Use Case* (UC-1 sampai UC-9) yang disusun dengan format kolom baku: **No., Skenario Uji, Langkah Uji, Hasil yang Diharapkan, Hasil Aktual,** dan **Status**:

---

#### 1. Pengujian UC-1: Otentikasi & Hak Akses Pengguna (Multi-Role RBAC)
- **Aktor Terlibat**: Admin Toko (*Admin*) & Pemilik Toko (*Owner*)
- **Deskripsi**: Menguji mekanisme autentikasi akun, validasi kredensial login, proteksi session, pembatasan hak akses antar peran, serta proses logout.

**Tabel 4.1 Skenario Pengujian UC-1: Otentikasi & Hak Akses Pengguna**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-01** | Login dengan akun Admin yang valid | Memasukkan email `admin@cvhari.dua` dan password `password`, lalu klik tombol login | Autentikasi berhasil, session di-regenerate, dan dialihkan ke `/admin/dashboard`. | Berhasil masuk ke Dashboard Admin. | **Sesuai** |
| **TC-02** | Login dengan akun Pemilik (Owner) yang valid | Memasukkan email `pemilik@cvhari.dua` dan password `password`, lalu klik tombol login | Autentikasi berhasil dan dialihkan langsung ke `/owner/dashboard`. | Berhasil masuk ke Dashboard Owner. | **Sesuai** |
| **TC-03** | Login dengan password salah | Memasukkan email valid tetapi password salah (`salah123`) | Sistem menolak login dan menampilkan pesan error: *"Email atau password salah"*. | Tampil notifikasi merah kredensial salah. | **Sesuai** |
| **TC-04** | Validasi form login kosong | Mengosongkan kolom email dan password lalu mengklik tombol login | Form menolak submit dan memunculkan peringatan bahwa email dan password wajib diisi. | Muncul pesan error validasi input wajib diisi. | **Sesuai** |
| **TC-05** | Akses langsung URL admin tanpa login (*Bypass URL*) | Membuka URL `http://127.0.0.1:8000/admin/orders` pada browser tanpa login terlebih dahulu | Middleware `auth` memblokir akses dan mengalihkan pengguna kembali ke `/login`. | Otomatis dialihkan ke halaman login. | **Sesuai** |
| **TC-06** | Akses silang hak akses role (*Cross-Role Access*) | Login sebagai `admin`, lalu membuka URL khusus owner `/owner/dashboard` | Middleware `CheckRole` memblokir akses dan menampilkan halaman status **403 Forbidden**. | Tampil respons 403 Akses Ditolak. | **Sesuai** |
| **TC-07** | Logout akun pengguna | Mengklik tombol *"Logout"* pada dropdown navigasi profil pengguna | Autentikasi dicabut, session di-invalidate, token CSRF di-regenerate, dan dialihkan ke `/login`. | Berhasil logout dan session terhapus. | **Sesuai** |

---

#### 2. Pengujian UC-2: Penelusuran Katalog, Filter Kategori & Detail Produk
- **Aktor Terlibat**: Pelanggan (*Customer*)
- **Deskripsi**: Menguji kemudahan calon konsumen dalam menjelajahi etalase katalog, menyaring kategori, melakukan pencarian teks, pengurutan tarif, dan melihat spesifikasi bahan.

**Tabel 4.2 Skenario Pengujian UC-2: Penelusuran Katalog, Filter Kategori & Detail Produk**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-08** | Menampilkan daftar seluruh katalog produk publik | Mengakses menu *Katalog* (`/katalog`) pada bilah navigasi atas | Halaman katalog memuat lengkap menampilkan daftar produk dalam kartu grid responsif. | Seluruh kartu produk katalog termuat rapi. | **Sesuai** |
| **TC-09** | Filter katalog berdasarkan kategori produk | Memilih filter kategori *"Cetak Banner & Spanduk Outdoor"* | Katalog hanya menampilkan produk-produk yang tergolong dalam kategori banner dan spanduk. | Produk tersaring tepat sesuai kategori. | **Sesuai** |
| **TC-10** | Pencarian produk via kata kunci (*Keyword Search*) | Memasukkan kata kunci `"Combed"` pada kolom pencarian produk | Sistem menyaring dan hanya menampilkan produk yang memuat kata "Combed" (*Kaos Cotton Combed 30s*). | Hasil pencarian menampilkan Kaos Combed. | **Sesuai** |
| **TC-11** | Pengurutan produk katalog (*Sorting*) | Memilih opsi pengurutan tarif *"Harga Termurah"* | Daftar produk katalog diurutkan dari tarif per unit terkecil hingga terbesar. | Urutan harga katalog tersortir akurat. | **Sesuai** |
| **TC-12** | Menampilkan rincian spesifikasi & foto produk | Mengklik salah satu kartu produk (*Sablon Kaos Cotton Combed 30s*) | Menampilkan foto mockup resolusi tinggi, deskripsi bahan katun, tarif harga, stok, dan form pemesanan. | Halaman detail spesifikasi terbuka lengkap. | **Sesuai** |

---

#### 3. Pengujian UC-3: Simulasi Harga Interaktif & Diskon Grosir
- **Aktor Terlibat**: Pelanggan (*Customer*)
- **Deskripsi**: Menguji kalkulator estimasi biaya cetak interaktif secara *client-side* (JavaScript) dengan aturan diskon grosir bertingkat tanpa me-reload halaman.

**Tabel 4.3 Skenario Pengujian UC-3: Simulasi Harga Interaktif & Diskon Grosir**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-13** | Simulasi harga pesanan normal (< 24 pcs) | Memilih *Sablon Kaos Combed 30s* (Rp 65.000) dan memasukkan jumlah `12 pcs` | Total terhitung normal Rp 780.000 dengan keterangan belum memenuhi batas diskon grosir. | Total normal terhitung tepat. | **Sesuai** |
| **TC-14** | Simulasi diskon grosir kuantitas $\ge 24$ pcs | Memilih *Sablon Kaos Combed 30s* dan memasukkan jumlah `24 pcs` | JavaScript menghitung otomatis diskon 5% (-Rp 78.000), estimasi total menjadi **Rp 1.482.000**. | Nilai diskon 5% dan grand total tampil instan. | **Sesuai** |
| **TC-15** | Simulasi diskon grosir kuantitas $\ge 50$ pcs | Memilih *Sablon Kaos Combed 30s* dan memasukkan jumlah `50 pcs` | JavaScript menghitung otomatis diskon 10% (-Rp 325.000), estimasi total menjadi **Rp 2.925.000**. | Nilai diskon 10% dan grand total tampil instan. | **Sesuai** |
| **TC-16** | Simulasi diskon grosir kuantitas $\ge 100$ pcs | Memilih *Sablon Kaos Combed 30s* dan memasukkan jumlah `100 pcs` | JavaScript menghitung otomatis diskon mitra 15% (-Rp 975.000), estimasi total menjadi **Rp 5.525.000**. | Nilai diskon 15% dan grand total tampil instan. | **Sesuai** |
| **TC-17** | Konsultasi instan hasil simulasi ke WhatsApp | Mengklik tombol *"Konsultasikan Pesanan Ini ke WhatsApp"* | Membuka tab WhatsApp Web / App dengan draf pesan otomatis berisi nama produk, kuantitas, dan estimasi biaya. | Tab WhatsApp terbuka dengan template pesan rapi. | **Sesuai** |

---

#### 4. Pengujian UC-4: Pengelolaan Keranjang Belanja & Kustomisasi Unggah Desain
- **Aktor Terlibat**: Pelanggan (*Customer*)
- **Deskripsi**: Menguji penampungan item pesanan berbasis *session* keranjang, pengunggahan berkas desain custom (maks 25 MB), opsi bantuan desain toko, serta manajemen kuantitas item.

**Tabel 4.4 Skenario Pengujian UC-4: Pengelolaan Keranjang Belanja & Kustomisasi Unggah Desain**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-18** | Tambah produk dengan Upload Desain custom | Memilih opsi *"Upload Desain"*, melampirkan file `desain.png` (2 MB), jumlah `12`, lalu klik tambah | File desain tersimpan di `storage/designs/`, item masuk ke keranjang belanja, dan muncul notifikasi sukses. | Item berhasil masuk keranjang belanja dengan lampiran file. | **Sesuai** |
| **TC-19** | Tambah produk dengan opsi Bantuan Desain Toko | Memilih opsi *"Bantuan Desain Toko"*, mengisi konsep desain, lalu submit form | Item masuk ke keranjang dengan keterangan *[Layanan Desain: Bantuan Desain Toko]* beserta teks konsepnya. | Catatan konsep desain melekat pada item keranjang. | **Sesuai** |
| **TC-20** | Validasi ukuran file desain melebihi batas 25 MB | Melampirkan file desain berukuran `30 MB` (> 25 MB) | Sistem menolak berkas dan menampilkan pesan error: *"Ukuran file desain maksimal 25 MB"*. | Muncul peringatan ukuran file melampaui batas. | **Sesuai** |
| **TC-21** | Validasi format ekstensi file desain tidak didukung | Melampirkan berkas format eksekusi program: `aplikasi.exe` | Sistem memvalidasi ekstensi dan memunculkan error bahwa format file harus JPG, PNG, PDF, CDR, AI, PSD, atau ZIP. | Upload ditolak dengan pesan validasi format. | **Sesuai** |
| **TC-22** | Perbarui kuantitas pesanan pada keranjang | Mengubah kuantitas dari `12` menjadi `24` pada halaman keranjang belanja | Nilai subtotal item dan grand total belanja keranjang otomatis terhitung ulang secara akurat. | Subtotal dan grand total ter-update. | **Sesuai** |
| **TC-23** | Hapus salah satu item dari keranjang | Mengklik tombol ikon tempat sampah pada salah satu baris item | Item terpilih dihapus dari session keranjang belanja dan total nominal tagihan berkurang. | Item berhasil terhapus dari daftar keranjang. | **Sesuai** |
| **TC-24** | Kosongkan seluruh isi keranjang belanja | Mengklik tombol *"Kosongkan Keranjang"* | Seluruh array session cart dibersihkan dan tampil pesan *"Keranjang belanja Anda kosong"*. | Keranjang belanja kembali kosong. | **Sesuai** |

---

#### 5. Pengujian UC-5: Transaksi Checkout Pesanan & Pemilihan Skema Pembayaran
- **Aktor Terlibat**: Pelanggan (*Customer*)
- **Deskripsi**: Menguji pemrosesan transaksi checkout menggunakan `DB::transaction`, normalisasi format nomor WhatsApp, kalkulasi DP 50% vs Lunas, upload bukti transfer, dan penerbitan nomor pesanan unik.

**Tabel 4.5 Skenario Pengujian UC-5: Transaksi Checkout Pesanan & Pemilihan Skema Pembayaran**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-25** | Validasi data pemesan kosong saat checkout | Mengosongkan kolom nama dan nomor WhatsApp lalu mengklik tombol checkout | Sistem memblokir submit dan menandai field nama dan nomor WhatsApp sebagai input wajib (*required*). | Muncul notifikasi validasi form merah. | **Sesuai** |
| **TC-26** | Normalisasi otomatis format nomor WhatsApp | Memasukkan nomor WhatsApp berawalan lokal: `081234567890` | Sistem otomatis menormalisasi nomor menjadi format internasional standar Indonesia: `6281234567890`. | Nomor di database tersimpan berawalan `628...`. | **Sesuai** |
| **TC-27** | Checkout dengan skema DP 50% (Transfer Bank) | Total Belanja: Rp 1.000.000, memilih skema `dp_50` dan metode `transfer` | Sistem mencatat tagihan DP 50% (**Rp 500.000**), sisa pelunasan (**Rp 500.000**), dan status `menunggu_konfirmasi`. | Nilai DP 50% dan sisa pelunasan tercatat tepat. | **Sesuai** |
| **TC-28** | Checkout dengan skema Lunas 100% (Transfer Bank) | Total Belanja: Rp 1.000.000, memilih skema `full_100` dan metode `transfer` | Sistem mencatat `dp_amount` = **Rp 1.000.000**, sisa pelunasan = **Rp 0**, dan status `menunggu_konfirmasi`. | Tercatat lunas penuh menunggu verifikasi kasir. | **Sesuai** |
| **TC-29** | Checkout dengan metode Bayar Tunai di Kasir | Total Belanja: Rp 500.000, memilih metode `cash` | Sistem mencatat metode `cash`, status pembayaran `belum`, dan alamat default *"Ambil langsung di toko"*. | Pesanan tunai kasir tersimpan sukses. | **Sesuai** |
| **TC-30** | Unggah bukti transfer saat proses checkout | Melampirkan file `struk_bca.jpg` (1.2 MB) pada input bukti transfer | Berkas bukti transfer tersimpan di `storage/payment_proofs/` dan path tercatat di kolom `payment_proof`. | Berkas bukti transfer tersimpan rapi. | **Sesuai** |
| **TC-31** | Penerbitan nomor pesanan unik otomatis | Menyelesaikan proses submit checkout | Sistem menerbitkan nomor pesanan unik berformat `ORD-YYYYMMDD-XXX` (misal: `ORD-20261125-001`) dan mengosongkan cart. | Nomor pesanan unik terbit dan tampil di nota sukses. | **Sesuai** |

---

#### 6. Pengujian UC-6: Pelacakan Progres Pesanan Real-Time (Tracking) Mandiri
- **Aktor Terlibat**: Pelanggan (*Customer*)
- **Deskripsi**: Menguji fitur pelacakan transparan linimasa produksi (*Menunggu Desain* $\rightarrow$ *Proses Sablon* $\rightarrow$ *Finishing* $\rightarrow$ *Siap Diambil/Dikirim* $\rightarrow$ *Selesai*) via nomor pesanan atau nomor WhatsApp.

**Tabel 4.6 Skenario Pengujian UC-6: Pelacakan Status Pengerjaan Pesanan (Order Tracking)**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-32** | Lacak pesanan menggunakan Nomor Pesanan valid | Memasukkan nomor pesanan: `ORD-20261125-001` pada kolom input pelacakan | Sistem menemukan data pesanan dan menampilkan rincian produk, status pengerjaan, status bayar, dan linimasa. | Halaman status pesanan tampil lengkap. | **Sesuai** |
| **TC-33** | Lacak pesanan dengan input simbol tanda pagar (#) | Memasukkan nomor pesanan berawalan pagar: `#ORD-20261125-001` | Sistem membersihkan karakter '#' dan berhasil menemukan pesanan terkait tanpa error. | Pesanan berhasil ditemukan normal. | **Sesuai** |
| **TC-34** | Lacak pesanan dengan nomor yang tidak terdaftar | Memasukkan nomor acak: `ORD-99999999-999` | Sistem menampilkan pesan informasi ramah: *"Data pesanan tidak ditemukan. Periksa kembali nomor pesanan Anda"*. | Muncul notifikasi ramah data tidak ditemukan. | **Sesuai** |
| **TC-35** | Lacak riwayat seluruh pesanan via nomor WhatsApp | Memasukkan nomor WhatsApp: `081234567890` pada kolom pencarian | Sistem menemukan identitas customer dan menampilkan daftar riwayat seluruh pesanan milik nomor WA tersebut. | Tampil tabel riwayat seluruh transaksi pemesan. | **Sesuai** |
| **TC-36** | Tampilan linimasa visual tahapan pengerjaan | Membuka pesanan yang sedang berstatus *Proses Sablon* | Tahap *Menunggu Desain* dan *Proses Sablon* aktif berwarna hijau/biru, tahap *Finishing* dan *Selesai* abu-abu. | Linimasa visual merefleksikan fase produksi riil. | **Sesuai** |

---

#### 7. Pengujian UC-7: Integrasi WhatsApp Gateway & Chatbot Webhook
- **Aktor Terlibat**: Pelanggan (*Customer*) & Gateway WhatsApp Fonnte
- **Deskripsi**: Menguji pengiriman nota digital otomatis ke WhatsApp pemesan saat transaksi/update status, serta pengujian chatbot webhook auto-reply dua arah.

**Tabel 4.7 Skenario Pengujian UC-7: Integrasi WhatsApp Gateway & Pemicuan Pesan Otomatis**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-37** | Pengiriman WhatsApp otomatis saat checkout sukses | Pelanggan menyelesaikan proses checkout pesanan | Sistem memanggil WhatsApp Gateway Fonnte dan mengirimkan nota rincian order resmi ke ponsel pelanggan. | Notifikasi WhatsApp terkirim berisi rincian order. | **Sesuai** |
| **TC-38** | Pengiriman WhatsApp otomatis saat status produksi diubah | Admin mengubah status pesanan ke *Proses Sablon* | Sistem mengirim pesan WA otomatis memberitahukan bahwa sablon pesanan sedang dikerjakan beserta link pelacakan live. | Pesan update progres masuk ke WhatsApp pemesan. | **Sesuai** |
| **TC-39** | Pengiriman WhatsApp saat pesanan siap diambil di toko | Admin mengubah status pesanan ke *Siap Diambil* | Pesan WA terkirim dengan informasi: *"Pesanan Anda telah selesai dipacking dan siap diambil di workshop CV Hari Dua Putra"*. | Pesan pengambilan masuk ke nomor pemesan. | **Sesuai** |
| **TC-40** | Chatbot Webhook: Pelanggan menanyakan status via WA | Pelanggan mengirim chat WA: `"ORD-20261125-001"` ke nomor WhatsApp toko | Webhook controller merespon pesan masuk dan membalas otomatis rincian status pengerjaan terkini secara instan. | Chatbot membalas rincian status pesanan. | **Sesuai** |

---

#### 8. Pengujian UC-8: Pengelolaan Operasional Workshop & Alur Kasir
- **Aktor Terlibat**: Admin Toko (*Admin / Kasir*)
- **Deskripsi**: Menguji pengelolaan master data (kategori, produk katalog, master biaya HPP), verifikasi bukti transfer kasir, penegakan aturan bisnis pengerjaan, dan cetak nota fisik.

**Tabel 4.8 Skenario Pengujian UC-8: Operasional Kasir & Pembaruan Status Produksi**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-41** | Proteksi penghapusan kategori berelasi produk aktif | Menghapus kategori *"Sablon Kaos & Apparel"* (masih terikat 2 produk di katalog) | Sistem memblokir penghapusan dan memunculkan error: *"Kategori tidak dapat dihapus karena masih digunakan oleh produk"*. | Penghapusan ditolak, data relasi katalog aman. | **Sesuai** |
| **TC-42** | Manajemen Master Produk katalog publik | Menambah produk baru dengan tarif jual, stok, dan upload mockup foto | Produk baru tersimpan di database dan langsung terpublikasi di etalase web katalog publik. | Produk baru berhasil terpublikasi. | **Sesuai** |
| **TC-43** | Pemantauan Master Biaya & HPP Internal (`/admin/costs`) | Mengakses menu *Master Bahan & Desain* | Menampilkan tabel transparansi HPP: Biaya Bahan Pokok, Biaya Jasa Desain, Total Modal, dan estimasi margin untung. | Tabel rincian HPP internal tampil lengkap. | **Sesuai** |
| **TC-44** | Konfirmasi bukti transfer pembayaran oleh kasir | Memeriksa bukti transfer lalu klik *"Konfirmasi Pembayaran"* (status `DP` / `Lunas`) | Status pembayaran disahkan kasir, nama kasir dan waktu konfirmasi tercatat di kolom `payment_confirmed_at`. | Pembayaran disahkan dan nama kasir tercatat. | **Sesuai** |
| **TC-45** | **Aturan Bisnis Kasir**: Blokir proses pengerjaan jika transfer belum disahkan | Pesanan transfer belum dikonfirmasi kasir, lalu mencoba ubah status ke *Proses Sablon* | Sistem menolak perubahan dan memunculkan error: *"Pembayaran transfer harus dikonfirmasi kasir terlebih dahulu..."*. | Update diblokir sistem sesuai aturan bisnis. | **Sesuai** |
| **TC-46** | Mencetak lembar nota / invoice fisik pemesanan | Mengklik tombol *"Cetak Nota / Invoice"* pada detail pesanan | Terbuka jendela cetak browser layout rapi standar nota kasir workshop (tanpa header/sidebar web). | Tampilan print invoice bersih dan siap cetak. | **Sesuai** |

---

> [!NOTE]
> **Subtotal Skenario Uji UC-1 sampai UC-8**: 46 Skenario Uji (**TC-01 sampai TC-46**) berhasil diuji dengan status **100% Sesuai**.

---

#### 9. Pengujian UC-9: Laporan Penjualan & Keuangan
- **Aktor Terlibat**: Admin Toko (*Kasir*) & Pemilik Toko (*Owner / Pimpinan*)
- **Deskripsi**: Menguji rekapitulasi laporan transaksi penjualan kasir, analitik metrik eksekutif finansial pimpinan (*Carbon aggregation*), perbandingan arus kas, dan ekspor lembar pertanggungjawaban resmi.

**Tabel 4.9 Skenario Pengujian UC-9: Laporan Penjualan & Analitik Finansial Eksekutif**

| **No.** | **Skenario Uji** | **Langkah Uji** | **Hasil yang Diharapkan** | **Hasil Aktual** | **Status** |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **TC-47** | Filter rekapitulasi penjualan kasir berdasarkan tanggal | Memilih rentang tanggal: *01 Nov 2026 s/d 25 Nov 2026* pada menu `/admin/reports` | Tabel menyaring seluruh transaksi penjualan yang terjadi pada periode tanggal tersebut beserta total omzetnya. | Transaksi dalam rentang tanggal tampil akurat. | **Sesuai** |
| **TC-48** | Cetak rekapitulasi laporan penjualan kasir | Mengklik tombol *"Cetak Laporan"* pada menu laporan kasir | Sistem menghasilkan dokumen cetak rekapitulasi transaksi penjualan bersih siap arsip. | Lembar rekapitulasi kasir terbuat rapi. | **Sesuai** |
| **TC-49** | Monitoring metrik omzet berjalan di Dashboard Owner | Membuka menu `/owner/dashboard` | Menampilkan kartu metrik Total Omzet, Omzet Hari Ini, Omzet Bulan Ini, dan Omzet Tahun Ini secara real-time. | Angka akumulasi omzet tampil akurat. | **Sesuai** |
| **TC-50** | Perhitungan laju pertumbuhan bulanan (*MoM Growth Rate*) | Omzet Bulan Ini Rp 10.000.000 vs Bulan Lalu Rp 8.000.000 | Sistem menghitung persentase kenaikan omzet secara matematis sebesar **+25.0%**. | Persentase pertumbuhan dihitung tepat. | **Sesuai** |
| **TC-51** | Perhitungan nilai rata-rata pesanan (*Average Order Value*) | Total Omzet Rp 10.000.000 dari total 50 pesanan | Sistem menghitung rata-rata nilai belanja per pesanan sebesar **Rp 200.000 / order**. | Nilai AOV terhitung akurat. | **Sesuai** |
| **TC-52** | Pemisahan arus kas metode pembayaran (Transfer vs Tunai) | Mengamati kartu metrik *Arus Kas Berdasarkan Metode Bayar* | Dashboard memisahkan porsi nominal pendapatan transfer bank dengan kas fisik di laci kasir. | Rasio arus kas terpilah jelas. | **Sesuai** |
| **TC-53** | Pemantauan peringkat produk terlaris (*Top Selling Catalog*) | Meninjau tabel peringkat produk terlaris | Menampilkan urutan produk dengan volume unit pcs terjual terbanyak dan kontribusi omzet terbesar. | Peringkat produk terlaris terurut akurat. | **Sesuai** |
| **TC-54** | Ekspor / Cetak Rekapitulasi Laporan Finansial Resmi Owner | Mengklik tombol *"Cetak Rekap Finansial"* pada Dashboard Owner | Sistem merender dokumen laporan keuangan resmi berkop CV Hari Dua Putra lengkap dengan lembar pengesahan pimpinan. | Lembar laporan eksekutif resmi berhasil dicetak. | **Sesuai** |

---

> [!NOTE]
> **Subtotal Skenario Uji UC-9**: 8 Skenario Uji (**TC-47 sampai TC-54**) berhasil diuji dengan status **100% Sesuai**.

---

### C. Rekapitulasi Akhir Pengujian Use Case

Rangkuman keseluruhan hasil pengujian fungsional pada ke-9 *Use Case* (UC-1 sampai UC-9) yang terdiri dari **54 Skenario Uji (TC-01 sampai TC-54)** disajikan pada tabel rekapitulasi evaluasi berikut:

| No. | Kode Use Case | Nama Use Case | Rentang Kode Uji | Jumlah Skenario | Hasil Aktual | Status |
| :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| 1 | **UC-1** | Otentikasi & Hak Akses Pengguna (RBAC) | TC-01 s/d TC-07 | 7 Skenario | Sesuai Spesifikasi | **Sesuai** |
| 2 | **UC-2** | Penelusuran Katalog & Detail Produk | TC-08 s/d TC-12 | 5 Skenario | Sesuai Spesifikasi | **Sesuai** |
| 3 | **UC-3** | Simulasi Harga & Diskon Grosir | TC-13 s/d TC-17 | 5 Skenario | Sesuai Spesifikasi | **Sesuai** |
| 4 | **UC-4** | Kelola Keranjang & Unggah Desain | TC-18 s/d TC-24 | 7 Skenario | Sesuai Spesifikasi | **Sesuai** |
| 5 | **UC-5** | Transaksi Checkout & Skema Bayar | TC-25 s/d TC-31 | 7 Skenario | Sesuai Spesifikasi | **Sesuai** |
| 6 | **UC-6** | Pelacakan Pesanan Real-Time (Tracking) | TC-32 s/d TC-36 | 5 Skenario | Sesuai Spesifikasi | **Sesuai** |
| 7 | **UC-7** | Integrasi WhatsApp Gateway & Chatbot | TC-37 s/d TC-40 | 4 Skenario | Sesuai Spesifikasi | **Sesuai** |
| 8 | **UC-8** | Operasional Workshop & Alur Kasir | TC-41 s/d TC-46 | 6 Skenario | Sesuai Spesifikasi | **Sesuai** |
| **-** | **UC-1 s/d UC-8** | **Subtotal Fungsionalitas Operasional** | **TC-01 s/d TC-46** | **46 Skenario** | **Seluruhnya Sesuai** | **Sesuai** |
| 9 | **UC-9** | Laporan Penjualan & Keuangan | TC-47 s/d TC-54 | 8 Skenario | Sesuai Spesifikasi | **Sesuai** |
| **TOTAL** | **9 USE CASE** | **SELURUH SISTEM CV HARI DUA PUTRA** | **TC-01 s/d TC-54** | **54 SKENARIO** | **SEMUA TERPENUHI** | **100% SESUAI** |

---

### D. Kesimpulan Pengujian Use Case

Dari pelaksanaan pengujian pada sub-bab **4.3.18 Pengujian Use Case**, dapat disimpulkan bahwa:
1. Seluruh 54 skenario pengujian (**TC-01 sampai TC-54**) yang mencakup 9 *Use Case* (UC-1 sampai UC-9) berhasil dijalankan dengan status **100% Sesuai**.
2. Mekanisme keamanan sistem (otentikasi Bcrypt, otorisasi multi-role middleware, proteksi integritas relasi kategori, dan transaksi database atomik pada saat checkout) terbukti berjalan kokoh tanpa menimbulkan anomali data.
3. Alur integrasi pesan WhatsApp otomatis via Fonnte Gateway dan chatbot pelacakan pesanan dua arah mampu merespons masukan pelanggan secara real-time.
4. Dengan demikian, sistem informasi ini dinyatakan **memenuhi seluruh kebutuhan fungsional perangkat lunak** dan siap digunakan untuk operasional harian CV Hari Dua Putra serta dipertanggungjawabkan dalam Sidang Tugas Akhir.
