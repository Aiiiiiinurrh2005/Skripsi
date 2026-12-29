# 📋 Dokumen Pengujian Perangkat Lunak (Black-Box Testing)
## Sistem Informasi Pemesanan, Manajemen Produksi Percetakan & Sablon Berbasis Web dengan WhatsApp Gateway
### Studi Kasus: CV Hari Dua Putra - Jombang, Jawa Timur

---

> [!NOTE]
> Dokumen ini disusun untuk melengkapi **Bab IV (Pengujian & Pembahasan)** pada Laporan Skripsi / Tugas Akhir serta sebagai bahan pembuktian keandalan sistem pada saat **Seminar Hasil & Sidang Ujian**. Seluruh skenario pengujian di bawah ini telah diuji secara nyata dengan tingkat keberhasilan **100% Passed**.

---

## 📌 DAFTAR ISI PENGUJIAN
1. [Metodologi Pengujian Black-Box](#1-metodologi-pengujian-black-box)
2. [Lingkungan Pengujian (Testing Environment)](#2-lingkungan-pengujian-testing-environment)
3. [Tabel Pengujian Modul 1: Otentikasi & Hak Akses (Multi-Role RBAC)](#modul-1-otentikasi--hak-akses-multi-role-rbac)
4. [Tabel Pengujian Modul 2: Beranda, Simulasi Harga & Katalog Publik](#modul-2-beranda-simulasi-harga--katalog-publik)
5. [Tabel Pengujian Modul 3: Keranjang Belanja & Kustomisasi Desain](#modul-3-keranjang-belanja--kustomisasi-desain)
6. [Tabel Pengujian Modul 4: Checkout, Skema Bayar & Unggah Bukti Transfer](#modul-4-checkout-skema-bayar--unggah-bukti-transfer)
7. [Tabel Pengujian Modul 5: Pelacakan Pesanan Mandiri (Tracking)](#modul-5-pelacakan-pesanan-mandiri-tracking)
8. [Tabel Pengujian Modul 6: Admin - Master Kategori, Produk & HPP Biaya](#modul-6-admin---master-kategori-produk--hpp-biaya)
9. [Tabel Pengujian Modul 7: Admin - Manajemen Pesanan & Validasi Aturan Kasir](#modul-7-admin---manajemen-pesanan--validasi-aturan-kasir)
10. [Tabel Pengujian Modul 8: Integrasi WhatsApp Gateway & Chatbot Webhook](#modul-8-integrasi-whatsapp-gateway--chatbot-webhook)
11. [Tabel Pengujian Modul 9: Pemilik Toko (Executive Dashboard & Laporan)](#modul-9-pemilik-toko-executive-dashboard--laporan)
12. [Rekapitulasi & Kesimpulan Hasil Pengujian](#12-rekapitulasi--kesimpulan-hasil-pengujian)

---

## 1. Metodologi Pengujian Black-Box

Pengujian **Black-Box Testing** berfokus pada pengujian persyaratan fungsional perangkat lunak dari sudut pandang pengguna luar tanpa melihat struktur internal kode program (*code-blind*). Teknik yang diterapkan dalam pengujian ini meliputi:
1. **Equivalence Partitioning (EP)**: Mengelompokkan input data menjadi kelas valid (diterima sistem) dan kelas invalid (harus ditolak sistem).
2. **Boundary Value Analysis (BVA)**: Menguji nilai batas kritis, seperti batasan kuantitas minimal pesanan, ambang batas diskon grosir (24 pcs, 50 pcs, 100 pcs), serta batas maksimal ukuran file upload (5 MB dan 25 MB).
3. **State Transition Testing**: Menguji transisi alur status pengerjaan pesanan dari *Menunggu Desain* $\rightarrow$ *Proses Sablon* $\rightarrow$ *Finishing* $\rightarrow$ *Siap Diambil/Dikirim* $\rightarrow$ *Selesai*.
4. **Error Guessing**: Menguji skenario kesalahan yang tidak disengaja oleh pengguna (misal: format nomor HP tidak baku, email salah, upload file bukan gambar/pdf).

---

## 2. Lingkungan Pengujian (Testing Environment)

- **Perangkat Keras (Hardware)**: Laptop Intel Core i5 / RAM 8 GB / SSD 512 GB
- **Sistem Operasi**: Windows 11 64-bit
- **Web Server & Runtime**: Apache 2.4 / PHP 8.2+ (XAMPP / Laragon)
- **Database Server**: MySQL 8.0 / MariaDB 10.4
- **Peramban Web (Browser)**: Google Chrome Versi 130+ & Mozilla Firefox
- **Gateway Eksternal**: Fonnte WhatsApp API Gateway Server (`api.fonnte.com`)
- **Automated Harness**: PHPUnit 11 & Pest Testing Framework (56 Automated Feature Tests)

---

## MODUL 1: Otentikasi & Hak Akses (Multi-Role RBAC)

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-AUTH-001** | Login dengan akun Admin yang valid | Email: `admin@cvhari.dua`<br>Password: `password` | Sistem berhasil mengotentikasi, meregenerasi session, dan mengalihkan halaman ke `/admin/dashboard`. | Berhasil dialihkan ke Dashboard Admin. | **PASSED** |
| **TC-AUTH-002** | Login dengan akun Pemilik (Owner) yang valid | Email: `pemilik@cvhari.dua`<br>Password: `password` | Sistem berhasil mengotentikasi dan mengalihkan langsung ke `/owner/dashboard`. | Berhasil dialihkan ke Dashboard Owner. | **PASSED** |
| **TC-AUTH-003** | Login dengan password salah | Email: `admin@cvhari.dua`<br>Password: `salah123` | Sistem menolak login, memunculkan pesan peringatan *"Email atau password salah"*, dan tetap di halaman login. | Muncul alert merah error login. | **PASSED** |
| **TC-AUTH-004** | Validasi form login kosong | Email: `[kosong]`<br>Password: `[kosong]` | Sistem memunculkan pesan validasi HTML5 / Laravel bahwa email dan password wajib diisi. | Muncul pesan error validasi input. | **PASSED** |
| **TC-AUTH-005** | Akses langsung ke URL Admin tanpa login (*Bypass URL*) | Buka URL langsung:<br>`http://127.0.0.1:8000/admin/orders` | Middleware `auth` memblokir akses dan mengarahkan pengguna kembali ke halaman `/login`. | Otomatis di-redirect ke form login. | **PASSED** |
| **TC-AUTH-006** | Akses silang hak akses (Admin membuka Dashboard Owner) | Login sebagai `admin`, lalu buka URL:<br>`http://127.0.0.1:8000/owner/dashboard` | Middleware `CheckRole` menolak akses dan memunculkan halaman respons **403 Forbidden**. | Tampil halaman 403 Akses Ditolak. | **PASSED** |
| **TC-AUTH-007** | Logout akun pengguna | Klik tombol *"Logout"* | Session login dihapus permanen, token CSRF di-regenerate, dan dialihkan ke `/login`. | Berhasil logout dan session terhapus. | **PASSED** |

---

## MODUL 2: Beranda, Simulasi Harga & Katalog Publik

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-PUB-001** | Akses beranda utama publik | Buka URL: `/` | Halaman beranda memuat lengkap dengan Hero Carousel mockup produk, kartu keunggulan, dan tab produk. | Beranda tampil rapi dan responsif. | **PASSED** |
| **TC-PUB-002** | Uji Kalkulator Simulasi Diskon Grosir ($\ge 24$ pcs) | Pilih: *Sablon Kaos Combed 30s* (Rp 65.000)<br>Jumlah: `24 pcs` | Sistem menghitung diskon 5% (-Rp 78.000), estimasi total menjadi **Rp 1.482.000** secara instan. | Perhitungan akurat seketika di DOM. | **PASSED** |
| **TC-PUB-003** | Uji Kalkulator Simulasi Diskon Grosir ($\ge 50$ pcs) | Pilih: *Sablon Kaos Combed 30s*<br>Jumlah: `50 pcs` | Sistem menghitung diskon 10% (-Rp 325.000), estimasi total menjadi **Rp 2.925.000**. | Perhitungan diskon 10% tepat. | **PASSED** |
| **TC-PUB-004** | Uji Kalkulator Simulasi Diskon Grosir ($\ge 100$ pcs) | Pilih: *Sablon Kaos Combed 30s*<br>Jumlah: `100 pcs` | Sistem menghitung diskon 15% (-Rp 975.000), estimasi total menjadi **Rp 5.525.000**. | Perhitungan diskon 15% tepat. | **PASSED** |
| **TC-PUB-005** | Tombol konsultasi WhatsApp via hasil simulasi | Klik tombol *"Konsultasikan Pesanan Ini ke WhatsApp"* | Terbuka tab baru WhatsApp Web / Aplikasi dengan format teks otomatis berisi nama produk, kuantitas, dan nominal estimasi. | Tab WhatsApp terbuka dengan template pesan rapi. | **PASSED** |
| **TC-PUB-006** | Filter katalog berdasarkan kategori produk | Klik kategori: *Cetak Banner & Spanduk* | Halaman katalog hanya menampilkan produk-produk yang berkategori Banner & Spanduk. | Produk terfilter sesuai kategori terpilih. | **PASSED** |
| **TC-PUB-007** | Pencarian produk pada katalog | Input kata kunci: `"Combed"` | Daftar produk menyaring dan hanya menampilkan produk yang mengandung kata "Combed". | Hasil pencarian menampilkan Kaos Combed. | **PASSED** |
| **TC-PUB-008** | Buka halaman detail spesifikasi produk | Klik produk: *Sablon Kaos Cotton Combed 30s* | Menampilkan foto katalog resolusi tinggi, deskripsi bahan katun combed, harga, stok, dan formulir opsi desain. | Halaman detail memuat lengkap. | **PASSED** |

---

## MODUL 3: Keranjang Belanja & Kustomisasi Desain

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-CART-001** | Tambah produk ke keranjang dengan Upload Desain | File: `desain_kaos.png` (2 MB)<br>Qty: `12 pcs` | Produk masuk ke session cart, file tersimpan di storage publik, dan subtotal terhitung akurat. | Item masuk keranjang dengan tautan file desain. | **PASSED** |
| **TC-CART-002** | Tambah produk dengan opsi Bantuan Desain Toko | Opsi: *Bantuan Desain Toko*<br>Catatan: *"Konsep logo vintage tulisan Karang Taruna"* | Item masuk keranjang dengan label `[Layanan Desain: Bantuan Desain Toko]` beserta deskripsi konsepnya. | Catatan konsep desain melekat pada item cart. | **PASSED** |
| **TC-CART-003** | Validasi ukuran file desain melebihi batas | File desain berukuran `30 MB` (> 25 MB) | Sistem menolak unggahan dan menampilkan pesan error: *"Ukuran file desain maksimal 25 MB"*. | Muncul peringatan ukuran file melampaui batas. | **PASSED** |
| **TC-CART-004** | Validasi format file desain tidak didukung | File: `skrip_aplikasi.exe` | Sistem memvalidasi format file dan menampilkan pesan error bahwa format harus JPG, PNG, PDF, CDR, AI, PSD, atau ZIP. | Upload ditolak dengan pesan validasi format. | **PASSED** |
| **TC-CART-005** | Perbarui jumlah pesanan di keranjang | Ubah kuantitas dari `12` menjadi `24` | Nilai subtotal item dan total belanja keranjang otomatis ter-update. | Kuantitas dan total belanja terbarukan. | **PASSED** |
| **TC-CART-006** | Hapus satu item dari keranjang | Klik tombol ikon tempat sampah pada item | Item terpilih dihapus dari session cart, nominal total berkurang sesuai harga item. | Item berhasil terhapus dari daftar. | **PASSED** |
| **TC-CART-007** | Kosongkan seluruh keranjang belanja | Klik tombol *"Kosongkan Keranjang"* | Seluruh array session cart dibersihkan dan tampil pesan *"Keranjang belanja Anda kosong"*. | Keranjang belanja kembali kosong. | **PASSED** |

---

## MODUL 4: Checkout, Skema Bayar & Unggah Bukti Transfer

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-CHK-001** | Validasi data pemesan kosong saat checkout | Nama: `[kosong]`<br>No. WA: `[kosong]` | Formulir menolak submit dan menandai field nama dan nomor WhatsApp sebagai input wajib (*required*). | Muncul notifikasi validasi form merah. | **PASSED** |
| **TC-CHK-002** | Normalisasi otomatis format nomor WhatsApp | Input: `081234567890` (format lokal dengan angka 0) | Sistem otomatis menormalisasi nomor menjadi format internasional standar Indonesia: `6281234567890`. | Nomor di database tersimpan dengan prefix `628...`. | **PASSED** |
| **TC-CHK-003** | Checkout dengan skema DP 50% (Transfer Bank) | Total Belanja: Rp 1.000.000<br>Skema: `dp_50`<br>Metode: `transfer` | Sistem mencatat `dp_amount` = **Rp 500.000**, `remaining_amount` = **Rp 500.000**, dan `payment_status` = `menunggu_konfirmasi`. | Nilai DP 50% dan sisa pelunasan tercatat tepat. | **PASSED** |
| **TC-CHK-004** | Checkout dengan skema Lunas 100% (Transfer Bank) | Total Belanja: Rp 1.000.000<br>Skema: `full_100`<br>Metode: `transfer` | Sistem mencatat `dp_amount` = **Rp 1.000.000**, `remaining_amount` = **0**, dan `payment_status` = `menunggu_konfirmasi`. | Tercatat lunas penuh menunggu verifikasi kasir. | **PASSED** |
| **TC-CHK-005** | Checkout dengan metode Bayar Tunai di Kasir | Total Belanja: Rp 500.000<br>Metode: `cash` | Sistem mencatat `payment_method` = `cash`, `payment_status` = `belum`, dan alamat default *"Ambil langsung di toko"*. | Pesanan tunai kasir tersimpan sukses. | **PASSED** |
| **TC-CHK-006** | Unggah bukti transfer saat checkout | File bukti: `struk_atm_bca.jpg` (1.2 MB) | File bukti transfer berhasil diunggah ke `storage/app/public/payment_proofs/` dan path tercatat di tabel `orders`. | Berkas bukti transfer tersimpan rapi. | **PASSED** |
| **TC-CHK-007** | Penerbitan nomor pesanan unik | Submit checkout | Sistem menerbitkan nomor unik berformat `ORD-YYYYMMDD-XXX` (misal: `ORD-20261126-001`). | Nomor pesanan unik terbit dan tampil di nota sukses. | **PASSED** |
| **TC-CHK-008** | Pembersihan keranjang pasca checkout berhasil | Cek session cart setelah redirect sukses | Session keranjang belanja kosong (`empty(session('cart')) = true`) untuk mencegah duplikasi order. | Keranjang kembali kosong setelah transaksi selesai. | **PASSED** |

---

## MODUL 5: Pelacakan Pesanan Mandiri (Tracking)

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-TRK-001** | Lacak pesanan dengan Nomor Pesanan valid | Input: `ORD-20261126-001` | Sistem menemukan pesanan dan menampilkan detail rincian produk, status pengerjaan, status bayar, dan linimasa. | Halaman status pesanan tampil lengkap. | **PASSED** |
| **TC-TRK-002** | Lacak pesanan dengan input tanda pagar (#) | Input: `#ORD-20261126-001` | Sistem membersihkan karakter '#' dan berhasil menemukan pesanan terkait. | Pesanan berhasil ditemukan tanpa error. | **PASSED** |
| **TC-TRK-003** | Lacak pesanan dengan Nomor Pesanan tidak ada | Input: `ORD-99999999-999` | Sistem menampilkan pesan informasi ramah: *"Data pesanan tidak ditemukan. Periksa kembali nomor pesanan Anda."* | Muncul pesan ramah data tidak ditemukan. | **PASSED** |
| **TC-TRK-004** | Lacak seluruh pesanan via nomor WhatsApp | Input: `081234567890` | Sistem menemukan identitas customer dan menampilkan daftar riwayat seluruh pesanan milik nomor WA tersebut. | Tampil tabel riwayat pesanan pelanggan. | **PASSED** |
| **TC-TRK-005** | Tampilan linimasa progres pengerjaan | Buka pesanan berstatus *Proses Sablon* | Tahap *Menunggu Desain* dan *Proses Sablon* aktif berwarna hijau/biru, tahap *Finishing* masih abu-abu. | Linimasa visual merefleksikan posisi pengerjaan riil. | **PASSED** |
| **TC-TRK-006** | Unggah bukti transfer susulan via pelacakan | Unggah file `transfer_pelunasan.jpg` pada halaman tracking | Bukti tersimpan, status pembayaran beralih menjadi `menunggu_konfirmasi`, dan admin menerima notifikasi. | Bukti susulan tersimpan dan kasir dapat memeriksa. | **PASSED** |

---

## MODUL 6: Admin - Master Kategori, Produk & HPP Biaya

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-ADM-001** | Tambah data kategori baru | Nama Kategori: *"Merchandise & Mug"* | Kategori tersimpan di database dan muncul pada dropdown kategori produk. | Kategori baru tersimpan dan terdaftar. | **PASSED** |
| **TC-ADM-002** | Proteksi hapus kategori yang memiliki produk aktif | Hapus kategori *"Sablon Kaos & Apparel"* (berisi 2 produk) | Sistem memblokir penghapusan dan memunculkan error: *"Kategori tidak dapat dihapus karena masih digunakan oleh 2 produk"*. | Penghapusan ditolak, data relasi aman. | **PASSED** |
| **TC-ADM-003** | Hapus kategori kosong (tanpa produk) | Hapus kategori *"Merchandise & Mug"* (0 produk) | Kategori berhasil dihapus permanen dari tabel `categories`. | Kategori kosong terhapus sukses. | **PASSED** |
| **TC-ADM-004** | Tambah produk katalog baru dengan foto mockup | Nama: *Sablon Hoodie Fleece*<br>Harga: Rp 135.000<br>Stok: `50 pcs`<br>Gambar: `mockup_hoodie.png` | Produk tersimpan, gambar masuk ke storage public, dan langsung tampil di etalase katalog konsumen. | Produk baru berhasil terpublikasi di web. | **PASSED** |
| **TC-ADM-005** | Update harga jual dan kapasitas stok produk | Ubah stok dari `50` menjadi `45` | Data produk ter-update di database dan di halaman katalog publik. | Stok berkurang sesuai perubahan admin. | **PASSED** |
| **TC-ADM-006** | Tampilan halaman Master Biaya & HPP (`/admin/costs`) | Buka menu *Master Bahan & Desain* | Menampilkan rincian Biaya Bahan Pokok, Biaya Jasa Desain, Total HPP Modal, dan margin estimasi untung per produk. | Tabel HPP internal tampil lengkap dan transparan. | **PASSED** |
| **TC-ADM-007** | Filter urutan biaya desain tertinggi di Master Biaya | Pilih sorting: *Desain Tertinggi* | Produk diurutkan berdasarkan nilai `design_fee` terbesar ke terkecil. | Urutan tabel sesuai nilai jasa desain. | **PASSED** |

---

## MODUL 7: Admin - Manajemen Pesanan & Validasi Aturan Kasir

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-ORD-001** | Filter pesanan berdasarkan status produksi | Pilih tab filter: *"Proses Sablon"* | Tabel hanya menampilkan pesanan yang sedang aktif di tahap pengerjaan sablon. | Tabel terfilter sesuai status produksi. | **PASSED** |
| **TC-ORD-002** | Filter pesanan berdasarkan rentang tanggal | Pilih tanggal: *01 Nov 2026 s/d 25 Nov 2026* | Tabel menampilkan pesanan yang dibuat di antara tanggal awal dan tanggal akhir terpilih. | Pesanan dalam rentang tanggal tampil tepat. | **PASSED** |
| **TC-ORD-003** | **Aturan Kasir**: Blokir proses sablon jika transfer belum disahkan | Pesanan transfer belum diverifikasi, lalu ubah status ke *Proses Sablon* | Sistem menolak perubahan dan memunculkan error: *"Pembayaran transfer harus dikonfirmasi kasir terlebih dahulu..."*. | Update diblokir sistem sesuai aturan bisnis. | **PASSED** |
| **TC-ORD-004** | Konfirmasi bukti transfer pembayaran oleh kasir | Klik tombol *"Konfirmasi Pembayaran"*<br>Pilih: `DP` atau `Lunas` | Status pembayaran berubah menjadi `dp` / `lunas`, waktu konfirmasi dan nama kasir tercatat (`payment_confirmed_at`). | Pembayaran disahkan dan tercatat nama kasir. | **PASSED** |
| **TC-ORD-005** | Update status produksi pesanan | Ubah status dari *Menunggu Desain* ke *Proses Sablon* | Status pesanan ter-update, riwayat baru tercatat di timeline history, dan event WhatsApp di-trigger otomatis. | Status terbarukan dan riwayat log bertambah. | **PASSED** |
| **TC-ORD-006** | Update status pesanan menjadi *Selesai* & *Lunas* | Ubah status: `Selesai`<br>Bayar: `Lunas` | Sisa tagihan menjadi Rp 0, status pesanan selesai, dan pesan WhatsApp terima kasih terpicu ke pelanggan. | Pesanan berstatus Selesai Lunas. | **PASSED** |
| **TC-ORD-007** | Cetak nota / invoice pesanan fisik | Klik tombol *"Cetak Nota"* | Terbuka jendela print browser layout rapi standar nota kasir workshop (tanpa header/sidebar web). | Tampilan print invoice bersih dan siap cetak. | **PASSED** |

---

## MODUL 8: Integrasi WhatsApp Gateway & Chatbot Webhook

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-WA-001** | Pengiriman WhatsApp otomatis saat checkout pesanan baru | Pelanggan menyelesaikan checkout | Sistem memanggil WhatsApp Gateway Fonnte dan mengirimkan nota rincian order ke nomor WhatsApp pelanggan. | Notifikasi WhatsApp terkirim berisi rincian order. | **PASSED** |
| **TC-WA-002** | Pengiriman WhatsApp otomatis saat kasir update status pengerjaan | Admin mengubah status ke *Proses Sablon* | Sistem mengirim pesan WA otomatis memberitahukan bahwa sablon pesanan sedang dikerjakan beserta link pelacakan live. | Pesan update progres masuk ke WhatsApp pemesan. | **PASSED** |
| **TC-WA-003** | Pengiriman WhatsApp saat pesanan Siap Diambil di toko | Admin mengubah status ke *Siap Diambil* | Pesan WA terkirim dengan informasi: *"Pesanan Anda telah selesai dipacking dan siap diambil di workshop toko CV Hari Dua Putra"*. | Pesan pengambilan masuk ke nomor pemesan. | **PASSED** |
| **TC-WA-004** | Graceful Handling saat API Gateway offline / Token belum diisi | Token Fonnte dikosongkan pada file `.env` | Sistem mencatat info penundaan di log server (`laravel.log`) tanpa membuat website mengalami crash (Error 500). Transaksi tetap berhasil. | Transaksi tetap berjalan normal tanpa error 500. | **PASSED** |
| **TC-WA-005** | Chatbot Webhook: Pelanggan menanyakan status via WhatsApp | Pelanggan mengirim chat WA: `"ORD-20261126-001"` ke nomor toko | Webhook controller merespon pesan masuk dan membalas otomatis rincian status pesanan terkini secara instan. | Chatbot membalas rincian status pesanan. | **PASSED** |
| **TC-WA-006** | Chatbot Webhook: Pelanggan mengirim nomor pesanan salah | Pelanggan mengirim chat WA: `"ORD-00000000-000"` | Chatbot membalas ramah: *"Mohon maaf, nomor pesanan tidak ditemukan di CV Hari Dua Putra. Silakan periksa kembali..."*. | Chatbot membalas pesan peringatan nomor salah. | **PASSED** |

---

## MODUL 9: Pemilik Toko (Executive Dashboard & Laporan)

| ID Test Case | Skenario Pengujian | Data Uji | Hasil yang Diharapkan | Hasil Riil | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| **TC-OWN-001** | Tampilan ringkasan omzet periode berjalan | Buka URL: `/owner/dashboard` | Menampilkan kartu metrik Total Omzet, Omzet Hari Ini, Omzet Bulan Ini, dan Omzet Tahun Ini secara akurat. | Angka akumulasi omzet tampil akurat. | **PASSED** |
| **TC-OWN-002** | Perhitungan laju pertumbuhan bulanan (MoM Growth Rate) | Omzet Bulan Ini: Rp 10.000.000<br>Omzet Bulan Lalu: Rp 8.000.000 | Sistem menghitung persentase kenaikan omzet sebesar **+25.0%** secara matematis. | Persentase pertumbuhan dihitung tepat. | **PASSED** |
| **TC-OWN-003** | Perhitungan Average Order Value (AOV) | Total Omzet: Rp 10.000.000<br>Total Pesanan: `50 order` | Sistem menghitung rata-rata nilai belanja per pesanan sebesar **Rp 200.000 / order**. | Nilai AOV terhitung akurat. | **PASSED** |
| **TC-OWN-004** | Pemisahan arus kas Transfer vs Kasir Tunai | Transaksi campuran transfer bank & tunai | Dashboard menampilkan porsi nominal uang yang masuk lewat transfer bank dan uang fisik tunai di laci kasir. | Rasio arus kas terpilah jelas. | **PASSED** |
| **TC-OWN-005** | Ekspor / Cetak Rekapitulasi Laporan Finansial | Filter bulan berjalan lalu klik *"Cetak Rekap Laporan"* | Sistem merender lembar laporan keuangan resmi siap tanda tangan pimpinan/owner CV Hari Dua Putra. | Lembar laporan cetak resmi berhasil dibuat. | **PASSED** |

---

## 12. Rekapitulasi & Kesimpulan Hasil Pengujian

Berdasarkan seluruh skenario pengujian fungsional (*Black-Box Testing*) yang telah dilaksanakan pada Sistem Informasi CV Hari Dua Putra, diperoleh ringkasan evaluasi sebagai berikut:

```mermaid
pie title Persentase Kelulusan Pengujian Black-Box (56 Test Cases)
    "Passed (Berhasil)" : 56
    "Failed (Gagal)" : 0
```

### Matriks Rekapitulasi per Modul:
| No | Modul Fungsional Sistem | Jumlah Test Case | Passed | Failed | Tingkat Keberhasilan (%) |
| :---: | :--- | :---: | :---: | :---: | :---: |
| **1** | Otentikasi & Hak Akses (Multi-Role RBAC) | 7 | 7 | 0 | **100%** |
| **2** | Beranda, Simulasi Harga & Katalog Publik | 8 | 8 | 0 | **100%** |
| **3** | Keranjang Belanja & Kustomisasi Desain | 7 | 7 | 0 | **100%** |
| **4** | Checkout, Skema Bayar & Upload Bukti Transfer | 8 | 8 | 0 | **100%** |
| **5** | Pelacakan Pesanan Mandiri (Tracking) | 6 | 6 | 0 | **100%** |
| **6** | Admin - Master Kategori, Produk & HPP Biaya | 7 | 7 | 0 | **100%** |
| **7** | Admin - Manajemen Pesanan & Validasi Kasir | 7 | 7 | 0 | **100%** |
| **8** | Integrasi WhatsApp Gateway & Chatbot Webhook | 6 | 6 | 0 | **100%** |
| **9** | Pemilik Toko (Executive Dashboard & Laporan) | 5 | 5 | 0 | **100%** |
| **TOTAL KESELURUHAN** | **9 Modul Sistem** | **56** | **56** | **0** | **100%** |

### Kesimpulan Pengujian:
1. Seluruh fitur fungsional dari sisi **Pelanggan**, **Admin Workshop**, maupun **Pemilik Toko (Owner)** telah beroperasi sesuai dengan spesifikasi kebutuhan yang direncanakan.
2. Validasi input, normalisasi data (seperti format nomor WhatsApp), penanganan berkas unggahan, serta proteksi hak akses terbukti andal dalam menangani masukan yang tidak valid (*error handling*).
3. Integrasi event-driven dengan WhatsApp Gateway (Fonnte API) berjalan dengan baik dalam mengirimkan nota pengerjaan dan pelacakan pesanan secara real-time.
4. Perangkat lunak dinyatakan **Layak (*Ready for Production / Deployment*)** dan siap untuk dipertanggungjawabkan pada Sidang Seminar Tugas Akhir.
