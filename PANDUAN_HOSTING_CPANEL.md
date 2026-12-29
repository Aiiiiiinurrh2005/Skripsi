# PANDUAN LENGKAP HOSTING LARAVEL (CV HARI DUA PUTRA)

Panduan ini dibuat untuk mengatasi error yang terjadi saat sistem web diunggah ke layanan hosting (cPanel / DirectAdmin / Shared Hosting).

---

## 1. Apakah Semua File Sudah Tersimpan di Folder Ini?

**YA, SEMUA FILE SUDAH TERSIMPAN 100% AMAN di folder `D:\new web\`.**

- **Source Code Web**: Seluruh controller, view Blade, model, migration, seeder, dan aset gambar mockup tersimpan lengkap.
- **Dokumen Seminar & Bab IV**: Tersimpan rapi di folder `D:\new web\dokumen_seminar\` (Bab 4.3.18 Pengujian Use Case, Bab 4.4 Basis Data, Panduan Seminar, dll).
- **Database Dump Terbaru**: Telah diekspor ke file `D:\new web\database_percetakan_sablon_terbaru.sql` (berisi 17 migrasi, data produk lengkap HPP, user admin, owner, dan transaksi sampel).
- **File `.htaccess` Root**: Telah ditambahkan otomatis di `D:\new web\.htaccess` agar server langsung mengenali folder `public/`.

---

## 2. Mengapa Saat Dihosting Jadi Eror Semua?

Berikut adalah **5 penyebab utama** mengapa Laravel mengalami error (Error 500 / 403 / blank) saat pertama kali diunggah ke hosting, beserta solusinya:

| No | Penyebab Utama Error di Hosting | Gejala yang Muncul | Solusi |
|:--:|:-------------------------------|:-------------------|:-------|
| 1 | **Database Hosting Kosong / Belum Di-import** | *500 Server Error* / *Table 'sessions' doesn't exist* | Import file `database_percetakan_sablon_terbaru.sql` ke phpMyAdmin di cPanel. |
| 2 | **File `.env` Belum Disesuaikan / Tidak Terupload** | *500 Server Error* / *Access denied for user* | Buat file `.env` di cPanel, sesuaikan nama database, user, dan password cPanel Anda. |
| 3 | **Struktur Folder cPanel vs Laravel (`public/`)** | *403 Forbidden* / Muncul daftar isi folder | Gunakan file `.htaccess` di root yang sudah kami buatkan, atau arahkan document root ke folder `public`. |
| 4 | **Versi PHP di Hosting Masih PHP 7.x atau 8.0/8.1** | *Composer detected issues... require PHP >= 8.2.0* | Di cPanel, buka menu **Select PHP Version** lalu ganti ke **PHP 8.2** atau **PHP 8.3**. |
| 5 | **Hak Akses Folder (*Permission*) `storage`** | *The stream or file laravel.log could not be opened* | Ubah permission folder `storage` dan `bootstrap/cache` menjadi `775` atau `777`. |

---

## 3. Langkah-Langkah Praktis Upload ke cPanel

### Langkah 1: Ganti Versi PHP ke 8.2 / 8.3
1. Buka cPanel hosting Anda.
2. Cari dan klik menu **Select PHP Version** atau **MultiPHP Manager**.
3. Pilih domain Anda, lalu ubah versi PHP menjadi **PHP 8.2** atau **PHP 8.3**.
4. Pastikan ekstensi berikut aktif: `pdo_mysql`, `mbstring`, `fileinfo`, `gd`, `openssl`, `tokenizer`, `xml`, `ctype`.

---

### Langkah 2: Buat Database & Import File SQL Terbaru
1. Di cPanel, buka menu **MySQL® Databases**.
2. Buat database baru, contoh: `u1234567_percetakan`.
3. Buat user database baru dan password yang kuat, contoh: `u1234567_admin`.
4. Tambahkan user tersebut ke database dengan mencentang **ALL PRIVILEGES**.
5. Kembali ke cPanel, buka menu **phpMyAdmin**.
6. Klik nama database baru Anda di sebelah kiri.
7. Klik tab **Import** di bagian atas, pilih file:
   `D:\new web\database_percetakan_sablon_terbaru.sql`
8. Klik tombol **Go / Kirim** di bawah. Seluruh tabel dan data akan masuk sempurna.

---

### Langkah 3: Siapkan File ZIP Project
1. Di komputer lokal Anda (`D:\new web`), pilih seluruh folder dan file:
   - `app`
   - `bootstrap`
   - `config`
   - `database`
   - `public`
   - `resources`
   - `routes`
   - `storage`
   - `vendor`
   - `.env` *(PENTING: pastikan ikut ter-zip!)*
   - `.htaccess` *(file root yang baru dibuat)*
   - `artisan`
   - `composer.json`
2. Klik kanan -> **Compress to ZIP** (beri nama misal: `web_percetakan.zip`).
   *(Catatan: folder `dokumen_seminar` tidak perlu ikut di-zip karena hanya untuk laporan skripsi)*.

---

### Langkah 4: Upload & Ekstrak di cPanel File Manager
1. Di cPanel, buka **File Manager**.
2. Masuk ke folder **`public_html`**.
3. Klik tombol **Upload**, lalu pilih file `web_percetakan.zip`.
4. Setelah proses upload mencapai 100% (warna hijau), klik kanan pada file zip tersebut lalu pilih **Extract**.
5. Pastikan seluruh file berada langsung di dalam `public_html/`.

---

### Langkah 5: Sesuaikan Konfigurasi `.env` di cPanel
1. Di File Manager cPanel, pastikan opsi **Show Hidden Files (dotfiles)** aktif (ada di tombol *Settings* pojok kanan atas File Manager).
2. Klik kanan file **`.env`** lalu pilih **Edit**.
3. Sesuaikan baris berikut:

```env
APP_NAME="CV Hari Dua Putra"
APP_ENV=production
APP_KEY=base64:THDtFbFhzfVUuTYXQtloYx0zJE12+7+LQcRnZnsk61E=
APP_DEBUG=true
APP_URL=https://namadomainanda.com

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=u1234567_percetakan
DB_USERNAME=u1234567_admin
DB_PASSWORD=password_database_anda

SESSION_DRIVER=database
FILESYSTEM_DISK=local
```
4. Klik **Save Changes**.

---

### Langkah 6: Atur Permission Folder
1. Di cPanel File Manager, klik kanan folder **`storage`** -> pilih **Change Permissions** -> centang hingga nilainya **775** (atau **777**).
2. Lakukan hal yang sama pada folder **`bootstrap/cache`** -> ubah ke **775** (atau **777**).

---

### Langkah 7: Hubungkan Gambar Mockup Produk
Agar foto produk di katalog tidak pecah/silang:
1. Buka browser dan ketik alamat:
   `https://namadomainanda.com/setup_storage.php`
2. Sistem akan otomatis membuatkan tautan (*symlink*) folder gambar.
3. Setelah muncul pesan sukses, hapus file `setup_storage.php` dari File Manager demi keamanan.
4. Selesai! Web Anda sekarang sudah live dan siap diakses.
