### 3.x Perancangan Sistem (*Use Case Diagram*)

*Use Case Diagram* dirancang untuk menggambarkan interaksi fungsional antara pengguna (aktor) dengan **Sistem Informasi Pemesanan dan Manajemen Produksi Percetakan & Sablon pada CV Hari Dua Putra**. Berdasarkan Gambar 3.x, sistem ini membagi hak akses layanan menjadi empat aktor yang saling terintegrasi guna mempermudah proses pemesanan daring, pengelolaan produksi *workshop*, hingga pelaporan keuangan secara *real-time*.

---

#### A. Deskripsi Aktor (*Actor Definition*)

Aktor yang terlibat dalam pengoperasian sistem ini dijelaskan secara ringkas pada Tabel 3.1 berikut:

**Tabel 3.1 Identifikasi dan Deskripsi Aktor Sistem**

| **No.** | **Nama Aktor** | **Jenis Aktor** | **Deskripsi Peran** |
| :---: | :--- | :--- | :--- |
| 1 | **Pelanggan (*Customer*)** | Aktor Utama | Pengguna umum yang mengakses website tanpa harus mendaftar akun (*login*). Pelanggan dapat melihat katalog produk, menghitung estimasi harga grosir, mengunggah file desain, melakukan pemesanan (*checkout*), serta memantau progres pengerjaan secara mandiri. |
| 2 | **Admin Toko (*Kasir / Operator*)** | Aktor Utama | Staf operasional toko yang bertugas mengelola data master (kategori, produk, pelanggan, dan biaya modal), memverifikasi bukti pembayaran, memperbarui tahapan status produksi, mencetak nota pesanan, serta merekap laporan penjualan harian kasir. |
| 3 | **Pemilik Toko (*Owner*)** | Aktor Utama | Pimpinan usaha yang memantau kinerja keuangan bisnis secara keseluruhan melalui *dashboard* eksekutif, meliputi total omzet, perbandingan arus kas tunai dan transfer, penyesuaian modal HPP produk, hingga pencetakan laporan keuangan resmi. |
| 4 | **Gateway WhatsApp (*Fonnte API*)** | Aktor Pendukung | Sistem eksternal berbasis API yang bertugas mengirimkan pesan notifikasi nota digital dan pembaruan progres produksi secara otomatis ke WhatsApp pelanggan, serta membalas pesan pengecekan status pesanan melalui fitur *chatbot*. |

---

#### B. Deskripsi *Use Case*

Penjabaran singkat mengenai fungsi dari masing-masing *use case* pada sistem disajikan pada Tabel 3.2 berikut:

**Tabel 3.2 Deskripsi Fungsional *Use Case* Sistem**

| **Kode** | **Nama Use Case** | **Aktor Terlibat** | **Deskripsi Singkat** |
| :---: | :--- | :--- | :--- |
| **UC-1** | **Login & Otentikasi Hak Akses (RBAC)** | Admin Toko, Pemilik Toko | Proses masuk ke sistem menggunakan email dan kata sandi untuk memisahkan halaman kerja Admin dan Pemilik Toko agar data operasional dan laporan keuangan tetap aman. |
| **UC-2** | **Menjelajahi Katalog & Detail Produk** | Pelanggan | Fitur bagi pelanggan untuk melihat daftar produk sablon dan percetakan, mencari produk, menyaring berdasarkan kategori, serta melihat deskripsi bahan dan ketersediaan stok. |
| **UC-3** | **Simulasi Harga & Diskon Grosir** *(Extend UC-2)* | Pelanggan | Fitur kalkulator harga otomatis pada halaman detail produk yang langsung menghitung total biaya dan potongan diskon grosir (5%, 10%, dan 15%) sesuai jumlah pesanan. |
| **UC-4** | **Kelola Keranjang & Unggah Desain Custom** | Pelanggan | Proses menyimpan sementara produk pilihan ke keranjang belanja, mengubah jumlah item, mengunggah file desain cetak milik pelanggan, atau meminta bantuan desain toko. |
| **UC-5** | **Transaksi Checkout & Pilih Skema Bayar** | Pelanggan | Proses pengisian identitas pemesan (nama, nomor WhatsApp, dan alamat) serta pemilihan metode pembayaran (*Transfer Bank* dengan opsi DP 50% atau Lunas 100%, maupun *Tunai di Kasir*) hingga terbit nomor pesanan unik. |
| **UC-6** | **Pelacakan Pesanan Real-Time** | Pelanggan | Fitur bagi pelanggan untuk memantau status pembayaran dan tahapan pengerjaan pesanan (mulai dari desain, proses sablon, *finishing*, hingga siap diambil) menggunakan nomor pesanan atau nomor WhatsApp. |
| **UC-7** | **Notifikasi Otomatis & Chatbot WhatsApp** | Pelanggan, Gateway WhatsApp | Fitur pengiriman nota dan pembaruan status pengerjaan secara otomatis ke WhatsApp pelanggan saat *checkout* (UC-5) atau saat status produksi diubah admin (UC-8B), serta balasan otomatis *chatbot* saat pelanggan menanyakan status via WhatsApp. |
| **UC-8A** | **Kelola Master Kategori, Produk, Pelanggan & HPP** | Admin Toko | Proses pengelolaan data induk sistem oleh admin, mencakup tambah, ubah, dan hapus data kategori, katalog produk beserta gambar, data pelanggan, serta catatan modal bahan dan jasa desain (HPP). |
| **UC-8B** | **Konfirmasi Bayar, Update 6 Fase & Cetak Nota** | Admin Toko | Proses kerja kasir untuk memeriksa bukti transfer pelanggan, mengonfirmasi pembayaran, memperbarui 6 tahapan status produksi *workshop*, serta mencetak lembar nota fisik pesanan. |
| **UC-9A** | **Rekap & Cetak Laporan Penjualan Kasir** | Admin Toko | Fitur bagi admin untuk melihat, menyaring berdasarkan periode tanggal atau metode pembayaran, dan mencetak laporan rekapitulasi penjualan harian kasir. |
| **UC-9B** | **Dashboard Analitik Omzet & Arus Kas Eksekutif** | Pemilik Toko | Halaman ringkasan keuangan bagi pemilik toko untuk memantau total pendapatan, pertumbuhan penjualan bulanan, rata-rata nilai transaksi, produk terlaris, dan rasio kas tunai dibanding transfer. |
| **UC-9C** | **Penyesuaian HPP & Cetak Rekap Owner** *(Extend UC-9B)* | Pemilik Toko | Fitur tambahan pada *dashboard* pemilik toko untuk memperbarui rincian modal biaya bahan atau jasa desain produk serta mencetak laporan keuangan resmi usaha. |
