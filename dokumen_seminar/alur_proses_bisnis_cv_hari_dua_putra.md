# Panduan Alur Proses Bisnis Sistem Informasi Percetakan & Sablon
**CV Hari Dua Putra**

Dokumen ini menyajikan alur proses bisnis (*business process workflow*) sistem secara runtut, logis, dan profesional, disesuaikan untuk kebutuhan demonstrasi kepada dosen penguji/pembimbing.

---

## 1. Tiga Aktor Utama Sistem (*User Separation of Concerns*)

Sistem menerapkan arsitektur pemisahan peran yang tegas (*Role-Based Access Control*):

| Aktor | Area Akses | Karakteristik & Kewenangan |
| :--- | :--- | :--- |
| **1. Pelanggan (Customer)** | Portal Publik (Tanpa Login) | Akses cepat tanpa hambatan pendaftaran akun (*zero-friction*). Dapat memilih katalog, kalkulator sablon custom, checkout instan, dan melacak status pesanan secara mandiri (*self-service tracking*). |
| **2. Admin Toko & Kasir** | `/admin/dashboard` | Mengelola operasional harian toko sablon: memverifikasi pembayaran kasir (DP/Lunas), memvalidasi desain, menggeser 6 fase antrean pengerjaan produksi, serta mengelola data master katalog produk. |
| **3. Pemilik Toko (Executive Owner)** | `/owner/dashboard` | Mengakses laporan manajerial dan finansial strategis: pemantauan omset toko real-time, rasio saluran arus kas (*Transfer Bank vs Tunai di Kasir Toko*), analisis produk terlaris, dan cetak laporan PDF. Admin operasional dilarang masuk ke panel ini (*HTTP 403 Forbidden*). |

---

## 2. Diagram Alur Proses Bisnis (End-to-End Workflow)

```mermaid
flowchart TD
    subgraph S1["1. Alur Pelanggan (Public Portal)"]
        A["Pelanggan Buka Web"] --> B["Pilih Produk / Kalkulator Sablon"]
        B --> C["Unggah File Desain & Data WhatsApp"]
        C --> D["Pilih Pembayaran: Transfer Bank / Tunai di Kasir Toko"]
        D --> E["Checkout & Terima Nomor Pesanan (Invoice)"]
    end

    subgraph S2["2. Alur Operasional Toko (Admin & Kasir)"]
        E --> F["Admin Verifikasi Pesanan Masuk"]
        F --> G{"Cek Pembayaran"}
        G -- "Transfer Divalidasi / Kasir Terima Tunai" --> H["Update Status Bayar: DP / Lunas"]
        H --> I["Fase 1: Menunggu Desain & Kesiapan Film"]
        I --> J["Fase 2: Proses Cetak / Sablon"]
        J --> K["Fase 3: Finishing, Curing & QC"]
        K --> L["Fase 4: Siap Diambil / Sedang Dikirim"]
        L --> M["Fase 5: Selesai (Serah Terima Barang)"]
    end

    subgraph S3["3. Pelacakan Mandiri (Live Tracking)"]
        N["Pelanggan Cek No. Pesanan / Resi"] -.->|"Status Terkoneksi Real-Time"| L
    end

    subgraph S4["4. Pengawasan Manajerial (Pemilik Toko)"]
        O["Pemilik Toko Login Portal Eksekutif"] --> P["Monitoring Omset Real-Time (Hari/Bulan)"]
        P --> Q["Analisis Saluran Arus Kas (Transfer vs Tunai)"]
        Q --> R["Evaluasi Top 5 Produk Terlaris"]
        R --> S["Ekspor & Cetak Laporan Keuangan Formal"]
    end

    style S1 fill:#f0f9ff,stroke:#0284c7,stroke-width:2px
    style S2 fill:#f8fafc,stroke:#475569,stroke-width:2px
    style S3 fill:#fefce8,stroke:#ca8a04,stroke-width:2px
    style S4 fill:#fdf4ff,stroke:#c026d3,stroke-width:2px
```

---

## 3. Tahapan Rinci Alur Bisnis

### Tahap 1: Pemesanan & Pra-Cetak (Pelanggan)
1. **Eksplorasi Katalog & Simulasi**: Pelanggan memilih produk (misal: Kaos Sablon Cotton Combed, Banner Outdoor, dsb) atau memakai kalkulator sablon untuk menghitung estimasi biaya berdasarkan ukuran sablon (A3, A4, Logo) dan jumlah pesanan.
2. **Unggah Artwork**: Pelanggan mengunggah file desain grafis yang ingin dicetak dan mengisi identitas (Nama, No. WhatsApp, dan Alamat).
3. **Pilihan Metode Bayar**:
   - **Transfer Bank**: Pembayaran non-tunai langsung via rekening usaha (BCA / Mandiri).
   - **Tunai di Kasir Toko**: Pelanggan memilih melunasi saat mendatangi kasir toko fisik.
4. **Checkout Instan**: Sistem menerbitkan bukti pemesanan dengan **Nomor Pesanan Unik** (misal: `ORD-202611...`) tanpa mewajibkan pendaftaran akun yang rumit.

### Tahap 2: Verifikasi Kasir & Administrasi (Admin Toko)
1. **Notifikasi Pesanan Baru**: Pesanan otomatis muncul pada antrean kasir admin.
2. **Pengecekan Pembayaran**: Admin memeriksa mutasi transfer atau menerima uang kas di kasir toko, lalu memperbarui status menjadi **DP** atau **Lunas**.
3. **Validasi Desain**: Operator memastikan resolusi dan format file cetak pelanggan memenuhi standar cetak.

### Tahap 3: Pengerjaan Antrean Produksi (6 Fase Konveksi & Cetak)
Pengerjaan toko diatur melalui 6 tahapan terstandarisasi untuk menjamin kualitas:
1. **Menunggu Desain**: Pengecekan file grafis & pembuatan master film/plat cetak.
2. **Proses Sablon**: Pencetakan tinta plastisol/rubber di atas media kain atau mesin digital printing.
3. **Finishing**: Pemanasan (*curing* press), pelipatan rapi, dan kontrol mutu (*Quality Control*).
4. **Siap Diambil**: Produk selesai diproduksi dan disimpan pada rak etalase siap serah-terima di toko.
5. **Sedang Dikirim**: (Opsional) Jika pelanggan memesan via ekspedisi luar kota.
6. **Selesai**: Pesanan telah diambil/diterima pelanggan dan transaksi dinyatakan tuntas.

### Tahap 4: Pelacakan Mandiri Real-Time (Live Self-Service Tracking)
- Kapan saja pelanggan ingin mengetahui sampai mana proses sablon baju mereka, mereka cukup membuka menu **Lacak Pesanan** di web pelanggan.
- Dengan memasukkan Nomor Pesanan atau Nomor WhatsApp, sistem langsung menampilkan posisi fase produksi terkini beserta status pembayarannya secara transparan.

### Tahap 5: Pengawasan Finansial & Pengambilan Keputusan (Pemilik Toko)
- Pemilik toko (*Owner*) dapat mengakses sistem secara aman melalui portal eksekutif tersendiri.
- **Monitoring Omset**: Menampilkan total omset, omset bulan ini, omset hari ini, dan *Average Order Value* (AOV).
- **Arus Kas Masuk**: Memantau rasio pembayaran yang masuk melalui Transfer Bank digital vs penerimaan uang kas fisik di meja kasir toko.
- **Produk Kontributor Utama**: Mengetahui varian produk yang paling diminati pasar untuk menentukan persediaan bahan baku kain/tinta.
- **Pertanggungjawaban Finansial**: Pemilik toko dapat langsung mencetak laporan keuangan formal untuk keperluan arsip manajerial.

---

## 4. Keunggulan Arsitektur untuk Penilaian Akademik (Poin Plus Dosen)

> [!TIP]
> **Poin Utama yang Dapat Ditekankan Saat Menjawab Pertanyaan Dosen**:
> 1. **Zero-Friction User Experience**: Pelanggan tidak perlu mengingat username/password; pemesanan cepat dan pelacakan transparan berbasis Nomor Invoice/WhatsApp.
> 2. **Auditabilitas Finansial**: Membedakan perputaran kas bank (*Transfer*) dan laci kasir (*Cash*), mencegah selisih uang kas di toko.
> 3. **Prinsip Least Privilege**: Hak akses terisolasi secara aman. Admin toko hanya fokus pada operasional antrean produksi, sedangkan laporan keuangan toko dilindungi (*HTTP 403 Forbidden* bagi non-owner).
