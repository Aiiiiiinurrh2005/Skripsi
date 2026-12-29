<?php
/**
 * Helper Skrip: Membuat Symlink / Menghubungkan Storage Gambar Produk di Hosting
 * 
 * Jalankan file ini sekali di browser setelah upload ke hosting:
 * Contoh: https://namadomainanda.com/setup_storage.php
 * Setelah berhasil, hapus file ini demi keamanan.
 */

$target = dirname(__DIR__) . '/storage/app/public';
$shortcut = __DIR__ . '/storage';

echo "<h2>Setup Storage Link CV Hari Dua Putra</h2>";

if (file_exists($shortcut) && is_link($shortcut)) {
    echo "<p style='color:green;'>✓ Link storage sudah ada dan aktif!</p>";
} else {
    if (file_exists($shortcut) && !is_link($shortcut)) {
        // Jika folder storage biasa (bukan symlink)
        echo "<p style='color:orange;'>Folder storage biasa terdeteksi di public/.</p>";
    } else {
        if (@symlink($target, $shortcut)) {
            echo "<p style='color:green;'>✓ Berhasil membuat symlink: <code>$shortcut</code> -> <code>$target</code></p>";
        } else {
            echo "<p style='color:red;'>✗ Gagal membuat symlink otomatis (fungsi symlink mungkin dinonaktifkan hosting).</p>";
            echo "<p>Solusi: Salin isi folder <code>storage/app/public/products</code> langsung ke dalam folder <code>public/storage/products</code> melalui cPanel File Manager.</p>";
        }
    }
}

echo "<hr><p><em>Catatan: Jika sudah selesai dan gambar produk muncul normal di katalog, segera hapus file <code>setup_storage.php</code> ini.</em></p>";
