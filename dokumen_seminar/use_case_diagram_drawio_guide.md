# USE CASE DIAGRAM, PENJELASAN AKTOR, DAN DESKRIPSI USE CASE
## Sistem Informasi Pemesanan & Manajemen Produksi Percetakan & Sablon
### CV Hari Dua Putra

Dokumen ini disusun sebagai bagian dokumentasi perancangan sistem (Bab III) dan panduan **Seminar Terbuka**, yang disesuaikan 100% dengan arsitektur *routing*, *controller*, dan fitur aktual aplikasi web **CV Hari Dua Putra**.

---

## 1. Penjelasan Aktor (*Actor Definition*)

Aktor merupakan entitas (pengguna manusia maupun sistem eksternal) yang berinteraksi langsung dengan sistem. Pada Sistem Informasi Pemesanan & Manajemen Produksi CV Hari Dua Putra terdapat **4 (empat) aktor**, yang terdiri atas 3 aktor manusia (*primary actors*) dan 1 aktor sistem eksternal (*secondary actor*):

**Tabel 3.1 Definisi dan Karakteristik Aktor Sistem**

| **No.** | **Nama Aktor** | **Jenis Aktor** | **Hak Akses & Deskripsi Peran** |
| :---: | :--- | :--- | :--- |
| 1 | **Pelanggan (*Customer*)** | Aktor Utama (*Public / Guest*) | Calon pembeli atau konsumen layanan percetakan dan sablon CV Hari Dua Putra. Pelanggan berinteraksi melalui portal publik tanpa perlu registrasi/login (*zero-friction*). Pelanggan dapat melihat katalog produk, menjalankan kalkulator simulasi harga grosir, mengelola keranjang belanja beserta unggah desain *custom*, melakukan transaksi *checkout* (DP 50%, Lunas 100%, atau Tunai), melacak progres pesanan secara *real-time*, serta berinteraksi dengan chatbot WhatsApp. |
| 2 | **Admin Toko (*Kasir / Operator*)** | Aktor Utama (*Internal Staff*) | Staf operasional harian workshop dan kasir toko yang memiliki hak akses ke panel `/admin/*`. Admin bertanggung jawab mengelola data master (kategori, produk, pelanggan, dan HPP modal bahan & jasa desain), memverifikasi foto bukti transfer pelanggan, mengonfirmasi pelunasan kasir, menggeser 6 tahapan status produksi sablon/cetak, mencetak nota fisik, serta melihat rekap penjualan kasir. |
| 3 | **Pemilik Toko (*Owner*)** | Aktor Utama (*Executive*) | Pimpinan sekaligus pemilik usaha CV Hari Dua Putra yang memiliki otoritas penuh (hak akses `/owner/*` maupun `/admin/*`). Pemilik bertugas memantau analitik finansial eksekutif secara *real-time* (omzet harian/bulanan/tahunan, persentase pertumbuhan, *Average Order Value*, dan rasio arus kas tunai vs transfer), menyesuaikan HPP produk, memantau produk terlaris, serta mencetak laporan keuangan formal. |
| 4 | **Gateway WhatsApp (*Fonnte API*)** | Aktor Pendukung (*External System*) | Sistem layanan pihak ketiga berbasis API yang terhubung dengan Laravel melalui HTTP Request dan *Webhook* (`/fonnte/webhook`). Aktor ini bertugas menerima pemicu (*trigger*) dari sistem untuk mengirimkan nota digital dan notifikasi perubahan progres pengerjaan ke WhatsApp pelanggan secara otomatis, serta meneruskan pesan masuk pelanggan ke *controller* chatbot untuk dibalas secara instan. |

---

## 2. Pratinjau Use Case Diagram

```mermaid
flowchart LR
    Cust((Pelanggan))
    WA((Gateway WhatsApp<br>Fonnte))
    Admin((Admin Toko<br>Kasir))
    Owner((Pemilik Toko<br>Owner))

    subgraph Sistem["Sistem Informasi Pemesanan & Manajemen Produksi CV Hari Dua Putra"]
        UC2(["UC-2: Menjelajahi Katalog & Detail Produk"])
        UC3(["UC-3: Simulasi Harga & Diskon Grosir"])
        UC4(["UC-4: Kelola Keranjang & Unggah Desain"])
        UC5(["UC-5: Transaksi Checkout & Skema Bayar"])
        UC6(["UC-6: Pelacakan Pesanan Real-Time"])
        UC7(["UC-7: Notifikasi Otomatis & Chatbot WA"])
        UC8A(["UC-8A: Kelola Master Data, Stok & HPP"])
        UC8B(["UC-8B: Konfirmasi Bayar, 6 Fase Produksi & Nota"])
        UC9A(["UC-9A: Rekap & Cetak Laporan Kasir"])
        UC1(["UC-1: Login & Otentikasi RBAC"])
        UC9B(["UC-9B: Dashboard Analitik Omzet & Arus Kas"])
        UC9C(["UC-9C: Penyesuaian HPP & Cetak Rekap Owner"])

        UC3 -. "&lt;&lt;extend&gt;&gt;" .-> UC2
        UC5 -. "&lt;&lt;include&gt;&gt;" .-> UC7
        UC8B -. "&lt;&lt;include&gt;&gt;" .-> UC7
        UC9C -. "&lt;&lt;extend&gt;&gt;" .-> UC9B
    end

    Cust --- UC2
    Cust --- UC4
    Cust --- UC5
    Cust --- UC6
    Cust --- UC7

    WA --- UC7

    Admin --- UC8A
    Admin --- UC8B
    Admin --- UC9A
    Admin --- UC1

    Owner --- UC1
    Owner --- UC9B
    Owner --- UC9C
```

---

## 3. Deskripsi Rinci Setiap Use Case (*Use Case Specification*)

Berikut adalah deskripsi lengkap untuk masing-masing *Use Case* yang tergambar pada diagram di atas:

**Tabel 3.2 Deskripsi Use Case Sistem Informasi CV Hari Dua Putra**

| **Kode** | **Nama Use Case** | **Aktor Terlibat** | **Deskripsi & Skenario Fungsional** |
| :---: | :--- | :--- | :--- |
| **UC-1** | **Login & Otentikasi Hak Akses Pengguna (RBAC)** | Admin Toko, Pemilik Toko | Proses verifikasi kredensial akun (`email` & `password`) pada rute `/login` menggunakan *middleware* `CheckRole`. Jika valid sebagai `admin`, pengguna diarahkan ke `/admin/dashboard`; jika `owner`, diarahkan ke `/owner/dashboard`. Akses lintas peran diblokir dengan status **403 Forbidden**, dan proses keluar sistem (`logout`) menghapus sesi aktif secara aman. |
| **UC-2** | **Menjelajahi Katalog & Detail Produk** | Pelanggan | Aktivitas pelanggan dalam menelusuri halaman beranda (`/`) dan etalase katalog (`/katalog`), menyaring produk berdasarkan kategori layanan, melakukan pencarian kata kunci (*keyword search*), mengurutkan tarif harga, serta membuka rincian spesifikasi bahan, foto mockup, dan stok produk pada `/katalog/{product}`. |
| **UC-3** | **Simulasi Harga & Diskon Grosir** *(Extend UC-2)* | Pelanggan | Fitur opsional perluasan dari halaman detail produk (`<<extend>>` UC-2) berupa kalkulator interaktif berbasis JavaScript. Ketika pelanggan memasukkan jumlah pesanan (*quantity*), sistem otomatis menghitung estimasi total biaya dan menerapkan aturan diskon grosir bertingkat (**5%** untuk $\ge 24$ pcs, **10%** untuk $\ge 50$ pcs, dan **15%** untuk $\ge 100$ pcs) secara instan tanpa *reload* halaman. |
| **UC-4** | **Kelola Keranjang & Unggah Desain Custom** | Pelanggan | Proses menampung item pesanan sementara ke dalam *session* keranjang belanja (`/keranjang`). Pelanggan dapat memilih opsi **Upload Desain Sendiri** (JPG, PNG, PDF, CDR, AI, PSD, ZIP maks 25 MB) atau memilih **Bantuan Desain Toko** disertai teks catatan konsep, serta mengubah kuantitas, menghapus baris item, atau mengosongkan keranjang. |
| **UC-5** | **Transaksi Checkout & Pilih Skema Bayar (DP/Lunas)** | Pelanggan, Gateway WA *(via include UC-7)* | Proses penyelesaian pesanan pada rute `/checkout` yang dibungkus dalam `DB::transaction`. Sistem menerima nama, menormalisasi nomor WhatsApp ke format `628...`, dan menyediakan pilihan metode **Transfer Bank** (skema **DP 50%** atau **Lunas 100%** dengan unggah bukti transfer) maupun **Tunai di Kasir Toko**. Setelah tersimpan, sistem menerbitkan nomor pesanan unik `#ORD-YYYYMMDD-XXX` dan memicu notifikasi nota via UC-7 (`<<include>>`). |
| **UC-6** | **Pelacakan Pesanan Real-Time (`/lacak`)** | Pelanggan | Layanan pelacakan mandiri (*self-service tracking*) pada rute `/lacak` dan `/riwayat-pesanan`. Pelanggan memasukkan Nomor Pesanan atau Nomor WhatsApp untuk melihat status pembayaran terkini, rincian item, serta linimasa visual 6 tahapan pengerjaan produksi secara *real-time*. Pada halaman ini, pelanggan juga dapat mengunggah bukti transfer susulan jika belum diunggah saat *checkout*. |
| **UC-7** | **Notifikasi Otomatis & Chatbot WhatsApp** | Pelanggan, Gateway WhatsApp Fonnte | Layanan komunikasi dua arah otomatis berbasis Fonnte API. Pertama (*outbound*), sistem mengirimkan nota pesanan dan pembaruan status pengerjaan setiap kali terjadi transaksi checkout (UC-5) atau perubahan fase produksi oleh admin (UC-8B). Kedua (*inbound webhook* `/fonnte/webhook`), chatbot otomatis membalas pesan WhatsApp pelanggan yang menanyakan status pesanan berdasarkan nomor resi atau kata kunci `STATUS`. |
| **UC-8A** | **Kelola Master Kategori, Produk, Pelanggan & HPP** | Admin Toko | Pengelolaan data master operasional pada panel admin, meliputi CRUD Kategori (`/admin/categories` dengan proteksi hapus bila masih berelasi produk), CRUD Produk & gambar mockup (`/admin/products`), pengelolaan data Pelanggan (`/admin/customers`), serta pemantauan tabel Harga Pokok Produksi (HPP: biaya bahan pokok dan biaya jasa desain) pada `/admin/costs`. |
| **UC-8B** | **Konfirmasi Bayar, Update 6 Fase Produksi & Cetak Nota** | Admin Toko, Gateway WA *(via include UC-7)* | Pengelolaan transaksi pesanan aktif pada `/admin/orders`. Admin memeriksa bukti transfer dan mengklik tombol konfirmasi pembayaran (mencatat stempel waktu & nama kasir). Sistem memberlakukan aturan bisnis yang memblokir proses produksi jika pembayaran transfer belum disahkan kasir. Admin kemudian memperbarui status 6 fase (*menunggu_desain $\rightarrow$ proses_sablon $\rightarrow$ finishing $\rightarrow$ siap_diambil $\rightarrow$ dikirim $\rightarrow$ selesai*), mencatat riwayat ke `order_status_histories`, memicu WA otomatis (`<<include>>` UC-7), serta mencetak nota/invoice fisik. |
| **UC-9A** | **Rekap & Cetak Laporan Penjualan Kasir** | Admin Toko | Fitur pelaporan operasional pada `/admin/reports` untuk menyaring riwayat transaksi penjualan berdasarkan rentang tanggal (*preset* harian/bulanan/tahunan), status pengerjaan, status pelunasan, maupun metode pembayaran, serta mencetak lembar rekapitulasi penjualan toko. |
| **UC-9B** | **Dashboard Analitik Omzet & Arus Kas Eksekutif** | Pemilik Toko | Panel pemantauan strategis khusus Pemilik Toko pada `/owner/dashboard`. Menyajikan kartu metrik *real-time* (Total Omzet, Omzet Hari Ini, Bulan Ini, Tahun Ini), persentase pertumbuhan bulanan (*MoM Growth Rate*), *Average Order Value* (AOV), grafik tren pendapatan 6 bulan terakhir, pemisahan rasio arus kas (**Transfer Bank vs Tunai Kasir**), serta peringkat produk terlaris. |
| **UC-9C** | **Penyesuaian HPP & Cetak Rekap Laporan Keuangan Owner** *(Extend UC-9B)* | Pemilik Toko | Fitur lanjutan pada panel eksekutif pemilik (`<<extend>>` UC-9B) untuk memperbarui komponen modal HPP (biaya bahan baku dan jasa desain) secara langsung dari dashboard melalui `/owner/products/{product}/cost`, serta mencetak dokumen rekapitulasi laporan keuangan resmi CV Hari Dua Putra. |

---

## 4. Penjelasan Relasi Antar Use Case (`<<include>>` dan `<<extend>>`)

1. **Relasi `<<include>>` (Ketergantungan Wajib)**:
   - **UC-5 (`Checkout`) $\xrightarrow{\text{<<include>>}}$ UC-7 (`Notifikasi WA`)**: Setiap kali transaksi *checkout* berhasil disimpan ke basis data, sistem secara otomatis memanggil layanan pengiriman nota digital ke WhatsApp pelanggan.
   - **UC-8B (`Update Fase Produksi`) $\xrightarrow{\text{<<include>>}}$ UC-7 (`Notifikasi WA`)**: Setiap pembaruan tahapan produksi oleh admin di workshop otomatis memicu pengiriman pesan progres ke WhatsApp pelanggan.
2. **Relasi `<<extend>>` (Perluasan Opsional)**:
   - **UC-3 (`Simulasi Harga & Diskon Grosir`) $\xrightarrow{\text{<<extend>>}}$ UC-2 (`Detail Produk`)**: Kalkulator simulasi diskon grosir bersifat opsional; pelanggan dapat menggunakannya atau langsung memesan sesuai harga dasar produk.
   - **UC-9C (`Penyesuaian HPP & Cetak Rekap Owner`) $\xrightarrow{\text{<<extend>>}}$ UC-9B (`Dashboard Analitik Owner`)**: Aksi penyesuaian modal HPP dan pencetakan laporan resmi merupakan perluasan opsional ketika pemilik toko sedang menganalisis dashboard eksekutif.

---

## 5. Kode untuk Dilempar ke Draw.io (Pilih Salah Satu Cara)

### OPSI 1 (Paling Direkomendasikan): Buka File `.drawio` Asli — 100% Bisa Diedit Bebas!
Kami telah membuatkan file native **draw.io** yang sudah rapi tata letaknya (tanpa garis bertabrakan):
- Lokasi file: `D:\new web\dokumen_seminar\use_case_diagram_cv_hari_dua_putra.drawio`
- **Cara pakai**:
  1. Buka website **https://app.diagrams.net/** (draw.io).
  2. Tarik (*drag & drop*) file `use_case_diagram_cv_hari_dua_putra.drawio` ke dalam kanvas draw.io (atau klik **File $\rightarrow$ Open from $\rightarrow$ Device**).
  3. Seluruh simbol aktor (*stickman*), oval use case, kotak *system boundary*, serta panah `<<include>>` dan `<<extend>>` langsung muncul sebagai bentuk vektor asli yang bisa Anda geser, ubah warna, atau ekspor ke PNG/PDF resolusi tinggi.

---

### OPSI 2: Kode PlantUML (Copy-Paste Langsung ke Menu Insert Draw.io)
Jika Anda ingin langsung melempar kode teks di dalam editor draw.io:
1. Buka draw.io $\rightarrow$ klik menu **Arrange $\rightarrow$ Insert $\rightarrow$ Advanced $\rightarrow$ PlantUML...**
2. Hapus contoh yang ada, lalu **tempel (paste)** kode berikut dan klik **Insert**:

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle
skinparam shadowing false
skinparam roundcorner 12
skinparam nodesep 25
skinparam ranksep 80

actor "Pelanggan\n(Customer)" as Cust #DBEAFE
actor "Gateway WhatsApp\n(Fonnte API)" as WA #DCFCE7

rectangle "Sistem Informasi Pemesanan & Manajemen Produksi Percetakan & Sablon (CV Hari Dua Putra)" {
    usecase "UC-2: Menjelajahi Katalog\n& Detail Produk" as UC2
    usecase "UC-4: Kelola Keranjang\n& Unggah Desain Custom" as UC4
    usecase "UC-5: Transaksi Checkout\n& Pilih Skema Bayar (DP/Lunas)" as UC5
    usecase "UC-6: Pelacakan Pesanan\nReal-Time (/lacak)" as UC6
    usecase "UC-7: Notifikasi Otomatis\n& Chatbot WhatsApp" as UC7

    usecase "UC-3: Simulasi Harga\n& Diskon Grosir" as UC3
    usecase "UC-8A: Kelola Master Kategori,\nProduk, Pelanggan & HPP" as UC8A
    usecase "UC-8B: Konfirmasi Bayar, Update\n6 Fase Produksi & Cetak Nota" as UC8B
    usecase "UC-9A: Rekap & Cetak Laporan\nPenjualan Kasir" as UC9A
    usecase "UC-1: Login & Otentikasi\nHak Akses Pengguna (RBAC)" as UC1
    usecase "UC-9B: Dashboard Analitik Omzet\n& Arus Kas Eksekutif" as UC9B
    usecase "UC-9C: Penyesuaian HPP & Cetak\nRekap Laporan Keuangan Owner" as UC9C

    ' Menjaga urutan vertikal Kolom Kiri (Pelanggan)
    UC2 -[hidden]down- UC4
    UC4 -[hidden]down- UC5
    UC5 -[hidden]down- UC6
    UC6 -[hidden]down- UC7

    ' Menjaga agar Kolom Kanan (Admin & Owner) tetap berada di sebelah kanan DALAM kotak sistem
    UC2 -[hidden]right- UC3
    UC4 -[hidden]right- UC8A
    UC5 -[hidden]right- UC8B
    UC6 -[hidden]right- UC9A
    UC7 -[hidden]right- UC1
    UC1 -[hidden]down- UC9B
    UC9B -[hidden]down- UC9C

    ' Relasi Include & Extend
    UC2 <.. UC3 : <<extend>>
    UC5 ..> UC7 : <<include>>
    UC7 <.. UC8B : <<include>>
    UC9B <.down. UC9C : <<extend>>
}

actor "Admin Toko\n(Kasir / Operator)" as Admin #FEF3C7
actor "Pemilik Toko\n(Owner)" as Owner #F3E8FF

Cust -- UC2
Cust -- UC4
Cust -- UC5
Cust -- UC6
Cust -- UC7

WA -- UC7

UC8A -- Admin
UC8B -- Admin
UC9A -- Admin
UC1 -- Admin

UC1 -- Owner
UC9B -- Owner
UC9C -- Owner
@enduml
```

