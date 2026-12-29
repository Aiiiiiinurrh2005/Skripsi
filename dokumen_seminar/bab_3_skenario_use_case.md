1.) **UC-1 Login dan Otentikasi Hak Akses (RBAC)**

Use case Login dan Otentikasi digunakan oleh Admin Toko dan Pemilik Toko (*Owner*) untuk masuk dan keluar dari sistem sesuai hak akses masing-masing. Kondisi awal: Aktor membuka halaman *login* sistem (`/login`) dan belum masuk ke dalam sistem. Skenarionya ditunjukkan pada Tabel 3.3, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.3 Skenario Use Case Login dan Otentikasi Hak Akses*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Membuka halaman *login* dan memilih peran (Admin Toko atau Pemilik Toko) | Menampilkan formulir *email* dan kata sandi (*password*) sesuai peran yang dipilih |
| 2 | Mengisi *email* dan kata sandi, lalu menekan tombol **Masuk** | Memeriksa kecocokan data kredensial akun pada basis data |
| 3 | | Jika benar, mengarahkan ke *dashboard* sesuai hak akses (*Admin* atau *Owner*); jika salah, menampilkan pesan kesalahan |
| 4 | Menekan tombol **Logout / Keluar** | Mengakhiri sesi, menghapus token sesi aktif, dan menampilkan kembali halaman *login* |

---

2.) **UC-2 Menjelajahi Katalog dan Detail Produk**

Use case Menjelajahi Katalog dan Detail Produk digunakan oleh Pelanggan untuk melihat daftar layanan percetakan dan sablon beserta rincian spesifikasinya. Kondisi awal: Pelanggan membuka halaman beranda atau menu Katalog pada sistem. Skenarionya ditunjukkan pada Tabel 3.4, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.4 Skenario Use Case Menjelajahi Katalog dan Detail Produk*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Membuka halaman katalog produk | Mengambil dan menampilkan daftar produk beserta foto, kategori, dan tarif harga |
| 2 | Memilih filter kategori, mengetik kata kunci pencarian, atau mengurutkan harga | Menyaring dan menampilkan daftar produk yang sesuai dengan kriteria pencarian |
| 3 | Mengklik salah satu kartu produk yang diinginkan | Menampilkan halaman detail produk berisi foto *mockup*, deskripsi bahan, harga, ketersediaan stok, dan formulir pemesanan |

---

3.) **UC-3 Simulasi Harga dan Diskon Grosir** *(Extend UC-2)*

Use case Simulasi Harga dan Diskon Grosir digunakan oleh Pelanggan untuk menghitung perkiraan biaya cetak secara langsung sebelum memesan dalam jumlah banyak. Kondisi awal: Pelanggan sudah berada pada halaman detail produk. Skenarionya ditunjukkan pada Tabel 3.5, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.5 Skenario Use Case Simulasi Harga dan Diskon Grosir*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Memasukkan jumlah pesanan (*quantity*) pada formulir detail produk | Menghitung estimasi subtotal harga secara otomatis |
| 2 | | Jika jumlah memenuhi syarat grosir ($\ge 24$, $\ge 50$, atau $\ge 100$ pcs), menampilkan potongan diskon otomatis (5%, 10%, atau 15%); jika di bawah batas grosir, menampilkan harga normal |
| 3 | Menekan tombol konsultasi WhatsApp *(opsional)* | Membuka WhatsApp dengan draf pesan otomatis berisi nama produk, jumlah, dan estimasi biaya |

---

4.) **UC-4 Kelola Keranjang dan Unggah Desain Custom**

Use case Kelola Keranjang dan Unggah Desain Custom digunakan oleh Pelanggan untuk menampung produk yang akan dipesan beserta file desainnya. Kondisi awal: Pelanggan berada di halaman detail produk atau halaman keranjang belanja. Skenarionya ditunjukkan pada Tabel 3.6, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.6 Skenario Use Case Kelola Keranjang dan Unggah Desain Custom*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Memilih opsi *Upload Desain Sendiri* dan melampirkan file desain (maks 25 MB), atau memilih *Bantuan Desain Toko* disertai catatan konsep | Memvalidasi format ekstensi dan ukuran file desain yang dipilih pelanggan |
| 2 | Menekan tombol **Tambah Keranjang** | Jika file valid, menyimpan produk, jumlah, spesifikasi, dan file desain ke sesi keranjang lalu menampilkan halaman keranjang; jika tidak valid, menampilkan pesan peringatan |
| 3 | Mengubah jumlah pesanan, menghapus item tertentu, atau menekan tombol **Kosongkan Keranjang** | Menghitung ulang subtotal tagihan atau menghapus item yang dipilih dari keranjang belanja |

---

5.) **UC-5 Transaksi Checkout dan Pilih Skema Pembayaran**

Use case Transaksi Checkout dan Pilih Skema Pembayaran digunakan oleh Pelanggan untuk menyelesaikan pemesanan serta memilih metode pembayaran. Kondisi awal: Terdapat minimal satu item produk pada keranjang belanja dan pelanggan membuka halaman *checkout*. Skenarionya ditunjukkan pada Tabel 3.7, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.7 Skenario Use Case Transaksi Checkout dan Pilih Skema Pembayaran*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Membuka halaman *checkout* | Menampilkan ringkasan pesanan dan formulir data pemesan serta pilihan metode bayar |
| 2 | Mengisi nama, nomor WhatsApp, dan alamat, lalu memilih skema pembayaran (*Transfer Bank* DP 50% / Lunas 100% disertai upload bukti transfer, atau *Tunai di Kasir*) | Memvalidasi kelengkapan input dan menormalisasi nomor WhatsApp ke format standar (`628...`) |
| 3 | Menekan tombol kirim pesanan / **Checkout** | Jika valid, menyimpan pesanan ke basis data, menerbitkan nomor pesanan unik (`#ORD-...`), memicu notifikasi nota ke WhatsApp pelanggan (UC-7), serta menampilkan halaman sukses; jika kurang lengkap, menampilkan pesan kesalahan |

---

6.) **UC-6 Pelacakan Pesanan Real-Time**

Use case Pelacakan Pesanan Real-Time digunakan oleh Pelanggan untuk memantau status pembayaran serta tahapan pengerjaan pesanan secara mandiri. Kondisi awal: Pelanggan membuka halaman Lacak Pesanan dan telah memiliki nomor pesanan atau nomor WhatsApp terdaftar. Skenarionya ditunjukkan pada Tabel 3.8, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.8 Skenario Use Case Pelacakan Pesanan Real-Time*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Membuka halaman Lacak Pesanan | Menampilkan kolom pencarian nomor pesanan atau nomor WhatsApp |
| 2 | Memasukkan nomor pesanan atau nomor WhatsApp, lalu menekan tombol **Lacak / Cari** | Mencari data transaksi dan riwayat tahapan pengerjaan pada basis data |
| 3 | | Jika ditemukan, menampilkan rincian barang, status pembayaran, serta linimasa fase produksi terkini; jika tidak ditemukan, menampilkan pesan bahwa data tidak ditemukan |
| 4 | Mengunggah bukti transfer susulan *(jika pembayaran belum dilakukan)* | Memvalidasi dan menyimpan berkas bukti transfer serta mengubah status bayar menjadi menunggu konfirmasi kasir |

---

7.) **UC-7 Notifikasi Otomatis dan Chatbot WhatsApp**

Use case Notifikasi Otomatis dan Chatbot WhatsApp digunakan bersama Pelanggan dan Gateway WhatsApp (*Fonnte API*) untuk mengirimkan pemberitahuan resmi dan membalas cek status otomatis via WhatsApp. Kondisi awal: Terjadi *checkout* / pembaruan status pesanan di sistem atau pelanggan mengirim pesan ke WhatsApp toko. Skenarionya ditunjukkan pada Tabel 3.9, sedangkan rancangan alurnya ditunjukkan pada Gambar 3.x.

*Tabel 3.9 Skenario Use Case Notifikasi Otomatis dan Chatbot WhatsApp*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Pelanggan menyelesaikan *checkout* (UC-5) atau Admin memperbarui fase produksi (UC-8B) | Sistem menyusun pesan nota / pembaruan status beserta tautan pelacakan dan mengirimkannya ke API Gateway WhatsApp |
| 2 | Gateway WhatsApp memproses pengiriman pesan | Mengirimkan pesan notifikasi WhatsApp resmi secara langsung ke nomor ponsel pelanggan |
| 3 | Pelanggan mengirim pesan WhatsApp berisi nomor pesanan atau kata kunci status ke nomor toko | *Webhook* sistem membaca isi pesan, mencari data pesanan terbaru di basis data, dan mengirimkan balasan informasi status otomatis |

---

8.) **UC-8A Kelola Master Kategori, Produk, Pelanggan, dan HPP**

Use case Kelola Master Kategori, Produk, Pelanggan, dan HPP digunakan oleh Admin Toko untuk mengelola data induk operasional sistem. Kondisi awal: Admin telah berhasil *login* ke sistem dan berada pada halaman *dashboard* admin. Skenarionya ditunjukkan pada Tabel 3.10, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.10 Skenario Use Case Kelola Master Kategori, Produk, Pelanggan, dan HPP*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Memilih menu Kategori, Produk, Pelanggan, atau Master Biaya (HPP) | Menampilkan daftar tabel data sesuai menu yang dipilih beserta tombol tambah, ubah, dan hapus |
| 2 | Mengisi formulir tambah atau ubah data (termasuk gambar produk serta rincian biaya bahan dan jasa desain), lalu menekan tombol **Simpan** | Memvalidasi data masukan dan menyimpan data baru atau pembaruan data ke basis data |
| 3 | Menekan tombol **Hapus** pada salah satu baris data | Memeriksa relasi data; jika tidak berelasi akan menghapus data dari basis data, namun jika kategori masih digunakan oleh produk maka sistem menolak penghapusan |

---

9.) **UC-8B Konfirmasi Bayar, Update 6 Fase Produksi, dan Cetak Nota**

Use case Konfirmasi Bayar, Update 6 Fase Produksi, dan Cetak Nota digunakan oleh Admin Toko untuk memverifikasi pembayaran kasir, memperbarui progres *workshop*, dan mencetak nota fisik. Kondisi awal: Admin telah *login* ke sistem dan membuka menu Daftar Pesanan. Skenarionya ditunjukkan pada Tabel 3.11, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.11 Skenario Use Case Konfirmasi Bayar, Update 6 Fase Produksi, dan Cetak Nota*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Memilih salah satu pesanan pada halaman Daftar Pesanan | Menampilkan detail pesanan meliputi item barang, file desain, foto bukti transfer, dan riwayat status |
| 2 | Memeriksa bukti transfer lalu menekan tombol **Konfirmasi Pembayaran** (DP 50% atau Lunas) | Menyimpan status pengesahan bayar beserta nama kasir dan waktu konfirmasi, serta mengirim nota pengesahan via WhatsApp ke pelanggan |
| 3 | Memilih status fase produksi (*Menunggu Desain*, *Proses Sablon*, *Finishing*, *Siap Diambil*, *Dikirim*, atau *Selesai*) dan menekan tombol simpan pembaruan | Jika pembayaran transfer belum disahkan kasir maka pembaruan ditolak; jika sudah valid, menyimpan riwayat fase baru dan mengirim notifikasi progres ke WhatsApp pelanggan (UC-7) |
| 4 | Menekan tombol **Cetak Nota** | Menampilkan halaman nota resmi siap cetak untuk diberikan kepada pelanggan atau disimpan sebagai arsip toko |

---

10.) **UC-9A Rekap dan Cetak Laporan Penjualan Kasir**

Use case Rekap dan Cetak Laporan Penjualan Kasir digunakan oleh Admin Toko untuk memantau serta mencetak daftar riwayat transaksi penjualan. Kondisi awal: Admin sudah *login* dan mengakses menu Laporan pada panel admin. Skenarionya ditunjukkan pada Tabel 3.12, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.12 Skenario Use Case Rekap dan Cetak Laporan Penjualan Kasir*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Membuka halaman Laporan Penjualan | Menampilkan daftar seluruh transaksi penjualan beserta total omzet keseluruhan |
| 2 | Mengatur filter tanggal (*preset* atau rentang tanggal), status pengerjaan, status bayar, atau metode pembayaran | Menyaring data transaksi dan menghitung ulang total pendapatan sesuai filter yang dipilih |
| 3 | Menekan tombol **Cetak Laporan** | Menyiapkan tampilan dokumen cetak rekapitulasi penjualan toko yang bersih dan rapi |

---

11.) **UC-9B Dashboard Analitik Omzet dan Arus Kas Eksekutif**

Use case Dashboard Analitik Omzet dan Arus Kas Eksekutif digunakan oleh Pemilik Toko (*Owner*) untuk memantau kinerja keuangan bisnis secara *real-time*. Kondisi awal: Pemilik Toko telah *login* menggunakan akun berhak akses *owner*. Skenarionya ditunjukkan pada Tabel 3.13, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.13 Skenario Use Case Dashboard Analitik Omzet dan Arus Kas Eksekutif*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Membuka halaman *Dashboard* Pemilik Toko | Mengambil data transaksi dan menghitung total omzet, omzet hari ini, bulan ini, tahun ini, pertumbuhan bulanan, dan rata-rata nilai pesanan |
| 2 | | Menampilkan grafik tren omzet 6 bulan terakhir, perbandingan arus kas (*Transfer Bank* vs *Tunai Kasir*), peringkat produk terlaris, dan daftar transaksi terkini |
| 3 | Memilih filter bulan atau tahun pada tabel produk terlaris | Memperbarui data peringkat produk terlaris dan akumulasi estimasi keuntungan sesuai periode yang dipilih |

---

12.) **UC-9C Penyesuaian HPP dan Cetak Rekap Laporan Keuangan Owner** *(Extend UC-9B)*

Use case Penyesuaian HPP dan Cetak Rekap Laporan Keuangan Owner digunakan oleh Pemilik Toko untuk memperbarui modal biaya produksi secara langsung serta mencetak laporan keuangan resmi usaha. Kondisi awal: Pemilik Toko berada pada halaman *Dashboard* Pemilik Toko. Skenarionya ditunjukkan pada Tabel 3.14, sedangkan rancangan antarmukanya ditunjukkan pada Gambar 3.x.

*Tabel 3.14 Skenario Use Case Penyesuaian HPP dan Cetak Rekap Laporan Keuangan Owner*

| **No** | **Aksi Aktor** | **Reaksi Sistem** |
| :---: | :--- | :--- |
| 1 | Mengubah nilai **Biaya Bahan Pokok** atau **Biaya Jasa Desain** pada produk yang dipilih lalu menekan tombol **Simpan** | Memvalidasi nilai biaya agar tidak negatif, memperbarui data HPP produk pada basis data, dan menghitung ulang persentase margin keuntungan |
| 2 | Menekan tombol cetak laporan keuangan | Menampilkan dokumen laporan keuangan resmi berkop usaha yang siap dicetak sebagai laporan pertanggungjawaban |
