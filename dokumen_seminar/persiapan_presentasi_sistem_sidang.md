# PANDUAN LENGKAP PERSIAPAN PRESENTASI & DEMO SISTEM SKRIPSI
**Judul Skripsi:** *"Sistem Transaksi dan Pelacakan Status Pesanan Percetakan dan Sablon Berbasis WhatsApp API"*  
**Studi Kasus:** CV Hari Dua Putra (Jombang)  
**Program Studi:** Sistem Informasi  
**Metode Pengembangan:** Rapid Application Development (RAD)

---

## 1. PITCH PEMBUKAAN (1–2 MENIT)
Gunakan naskah singkat ini saat membuka presentasi agar penguji langsung menangkap inti masalah, solusi, dan nilai tambah sistem:

> *"Assalamu'alaikum warahmatullahi wabarakatuh. Yang terhormat Bapak/Ibu Dosen Penguji. Perkenalkan, saya akan mempresentasikan sistem skripsi saya yang berjudul **Sistem Transaksi dan Pelacakan Status Pesanan Percetakan dan Sablon Berbasis WhatsApp API** pada studi kasus **CV Hari Dua Putra**.*
>
> *Selama ini, proses pemesanan di CV Hari Dua Putra masih dilakukan secara manual—pelanggan harus datang ke toko atau chat WhatsApp satu per satu, perhitungan harga grosir rawan salah, bukti pembayaran tercecer, dan pelanggan sering menanyakan progres pengerjaan karena tidak ada pelacakan status.*
>
> *Untuk mengatasi hal tersebut, saya membangun sistem informasi berbasis web menggunakan framework **Laravel** dan metode **Rapid Application Development (RAD)** yang terintegrasi langsung dengan **WhatsApp Gateway (Fonnte API)**. Sistem ini melayani tiga aktor utama: **Pelanggan** (tanpa perlu login/daftar akun agar praktis), **Admin Toko/Kasir** (mengelola pesanan & 6 fase produksi), dan **Pemilik Toko/Owner** (memantau omzet, HPP, dan laporan keuangan). Setiap perubahan status pesanan otomatis mengirimkan notifikasi WhatsApp ke pelanggan secara real-time."*

---

## 2. PENJELASAN METODE PENGEMBANGAN: RAD (4 TAHAPAN)
Jika ditanya *"Mengapa pakai RAD, bukan Waterfall?"* jawab dengan poin berikut:
- **Alasan Memilih RAD:** Kebutuhan di CV Hari Dua Putra sangat dinamis (aturan DP 50%, diskon grosir bertingkat, 6 fase produksi, format pesan WhatsApp). RAD memungkinkan pembuatan prototipe cepat yang langsung diuji coba oleh Admin dan Owner, sehingga revisi dilakukan saat pembangunan berlangsung, bukan menunggu sistem selesai total seperti Waterfall.
- **4 Tahapan RAD & Penerapan Nyatanya:**
  1. **Requirements Planning (Perencanaan Kebutuhan):** Observasi & wawancara langsung dengan Owner dan Admin CV Hari Dua Putra. Menghasilkan daftar kebutuhan: katalog dengan diskon grosir, upload desain custom (maks. 25 MB), pembayaran DP 50% / Lunas 100%, 6 fase produksi, dan integrasi WhatsApp API.
  2. **User Design (Desain Pengguna):** Merancang Use Case (12 UC), Activity Diagram, Sequence Diagram, Class Diagram, ERD/Basis Data (15 tabel), serta antarmuka (UI) yang langsung dikonfirmasi ke pihak toko.
  3. **Construction (Konstruksi):** Pengkodean menggunakan Laravel (MVC), MySQL, dan Fonnte API. Dilakukan iterasi cepat—misalnya penambahan fitur chatbot cek resi via WA (`/fonnte/webhook`) dan penyesuaian HPP oleh Owner.
  4. **Cutover (Implementasi):** Pengujian Black-Box (54 skenario uji, 100% Sesuai), migrasi data master (5 kategori, 7 produk, 11 pelanggan awal), dan pelatihan penggunaan sistem kepada Admin dan Owner.

---

## 3. ARSITEKTUR SISTEM & 3 AKTOR UTAMA
| Aktor | Cara Akses | Hak Akses & Fitur Utama |
| :--- | :--- | :--- |
| **1. Pelanggan (Customer)** | Publik (Tanpa Login) | Menjelajahi katalog, simulasi harga & diskon grosir, keranjang & upload desain (`jpg/png/pdf/ai/cdr/psd/zip` maks. 25 MB), checkout (DP 50% / Lunas 100% / Cash), pelacakan real-time di `/lacak`, serta menerima notifikasi & cek status via WhatsApp. |
| **2. Admin Toko (Kasir/Operator)** | Login (`/login` -> `/admin/dashboard`) | Verifikasi pembayaran (DP/Lunas), mengelola 6 fase produksi (`Menunggu Pembayaran` -> `Menunggu Antrian` -> `Proses Desain` -> `Proses Cetak/Sablon` -> `Finishing` -> `Siap Diambil/Selesai`), kelola data master (kategori, produk, pelanggan), cetak nota, dan rekap laporan penjualan kasir. |
| **3. Pemilik Toko (Owner)** | Login (`/login` -> `/owner/dashboard`) | Dashboard eksekutif (omzet, pertumbuhan MoM, *Average Order Value*, perbandingan Transfer vs Cash, produk terlaris), penyesuaian HPP produk, dan cetak rekap laporan keuangan. |
| **4. Gateway WhatsApp (Fonnte API)** | Sistem Eksternal | Mengirim notifikasi otomatis saat checkout & setiap perubahan fase produksi, serta menerima webhook pesan masuk untuk fitur chatbot pelacakan pesanan. |

---

## 4. ALUR LIVE DEMO SAAT SEMINAR / SIDANG (STEP-BY-STEP)
Siapkan 2 tab browser (1 untuk Pelanggan, 1 untuk Admin/Owner) dan 1 HP/WhatsApp Web untuk menunjukkan notifikasi masuk secara langsung.

1. **Sisi Pelanggan (Zero-Friction):**
   - Buka halaman utama/katalog (`/katalog`) -> pilih produk sablon/cetak -> tunjukkan perhitungan **diskon grosir otomatis** saat jumlah ditambah.
   - Tambahkan ke keranjang -> **unggah file desain** (atau pilih opsi bantuan desain).
   - Masuk ke `/checkout` -> isi nama & nomor WA (sistem otomatis menormalkan ke format `628...`), pilih skema bayar **DP 50%**, lalu submit.
   - Tunjukkan sistem menghasilkan nomor pesanan `ORD-YYYYMMDD-XXX` dan **WhatsApp Invoice otomatis masuk** ke nomor pelanggan.
2. **Sisi Admin Toko:**
   - Login sebagai Admin -> masuk ke daftar pesanan -> **konfirmasi pembayaran DP** (sistem mewajibkan pembayaran terkonfirmasi sebelum masuk fase produksi).
   - Ubah fase produksi (misalnya ke *Proses Desain* atau *Proses Cetak/Sablon*) -> tunjukkan **notifikasi progres WhatsApp otomatis terkirim** ke pelanggan.
   - Tunjukkan fitur **Cetak Nota**.
3. **Pelacakan Pelanggan (`/lacak` & Chatbot WA):**
   - Buka `/lacak`, masukkan nomor pesanan `ORD-...` atau nomor WA -> tunjukkan status real-time dan timeline fase produksi.
4. **Sisi Pemilik Toko (Owner):**
   - Login sebagai Owner -> buka `/owner/dashboard` -> tunjukkan grafik/ringkasan omzet, AOV, metode bayar, dan fitur update HPP serta cetak laporan keuangan.

---

## 5. REFERENSI CEPAT: DATABASE (15 TABEL) & CODING (7 TAB VS CODE)

### A. Penjelasan 15 Tabel Database
Jika penguji bertanya *"Kenapa ada 15 tabel?"*, jelaskan pembagiannya:
- **7 Tabel Bisnis Utama (Inti Skripsi):**
  1. `users` (akun Admin & Owner)
  2. `categories` (kategori layanan cetak & sablon)
  3. `products` (data produk, harga, HPP, estimasi)
  4. `customers` (data pelanggan & nomor WA ternormalisasi)
  5. `orders` (transaksi pesanan, skema DP/Lunas, status bayar & fase produksi)
  6. `order_items` (detail item produk, qty, ukuran, file desain per pesanan)
  7. `order_status_logs` (riwayat perubahan 6 fase produksi & timestamp)
- **8 Tabel Infrastruktur Bawaan Laravel:**
  `migrations`, `sessions`, `cache`, `cache_locks`, `jobs`, `job_batches`, `failed_jobs`, `password_reset_tokens` (digunakan framework untuk keamanan sesi, antrean proses, dan migrasi skema).

### B. 7 Tab Penting di VS Code (Jika Diminta Menunjukkan Coding)
1. `routes/web.php` — Peta seluruh 64 rute URL (Publik, Admin, Owner, Webhook Fonnte).
2. `app/Http/Middleware/CheckRole.php` — Penjaga hak akses berbasis peran (`admin` vs `owner`, `abort(403)` jika tidak berhak).
3. `app/Http/Controllers/Customer/CheckoutController.php` — Logika `DB::transaction`, normalisasi WA `628...`, hitung DP 50%, generate `ORD-YYYYMMDD-XXX`.
4. `app/Http/Controllers/Admin/OrderController.php` — Validasi konfirmasi bayar, update 6 fase produksi, dan memicu event `OrderStatusUpdated::dispatch($order)`.
5. `app/Events/OrderStatusUpdated.php` & `app/Listeners/SendWhatsAppNotification.php` — Arsitektur *Event-Driven* yang otomatis mengirim WA saat status berubah.
6. `app/Services/WhatsAppService.php` — Koneksi HTTP ke Fonnte API (`sendText`, `sendViaFonnte`, `getDeviceStatus`).
7. `app/Http/Controllers/Owner/OwnerDashboardController.php` — Agregasi omzet, MoM growth, AOV, dan update HPP.

---

## 6. TOP PERTANYAAN PENGUJI & JAWABAN SINGKAT
1. **Kenapa pelanggan tidak perlu login?**  
   *Jawaban:* Untuk menerapkan konsep *zero-friction* agar pelanggan baru tidak malas memesan hanya karena harus registrasi. Identitas pelanggan tetap tercatat rapi melalui nomor WhatsApp yang dinormalisasi (`628...`) dan dapat melacak pesanan lewat `/lacak`.
2. **Bagaimana jika pelanggan memesan tapi belum bayar, apakah langsung diproduksi?**  
   *Jawaban:* Tidak. Di `OrderController`, sistem memvalidasi bahwa pembayaran (minimal DP 50%) harus dikonfirmasi terlebih dahulu oleh Admin sebelum pesanan bisa digeser ke fase produksi.
3. **Bagaimana cara kerja notifikasi WhatsApp otomatisnya?**  
   *Jawaban:* Menggunakan pola *Event-Listener* di Laravel. Saat Admin mengubah status di `OrderController`, sistem memanggil `OrderStatusUpdated::dispatch($order)`, lalu `SendWhatsAppNotification` menangkapnya dan memanggil `WhatsAppService::sendText()` menuju Fonnte API.
4. **Bagaimana keamanan hak akses antara Admin dan Owner?**  
   *Jawaban:* Menggunakan middleware `CheckRole`. Setiap route `/admin/*` dan `/owner/*` dilindungi oleh pengecekan role pengguna; jika Admin mencoba mengakses URL Owner, sistem langsung menolak dengan `abort(403)`.
5. **Bagaimana pengujian sistem ini dilakukan?**  
   *Jawaban:* Menggunakan metode **Black-Box Testing** terhadap 9 Use Case utama dengan total **54 skenario uji (TC-01 s.d. TC-54)** menggunakan data operasional CV Hari Dua Putra, dan seluruhnya (100%) berstatus **Sesuai**.
