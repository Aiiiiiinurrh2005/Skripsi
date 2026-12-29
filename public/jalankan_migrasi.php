<?php
/**
 * Skrip Helper: Menjalankan Database Migration di Hosting Tanpa Perlu Terminal SSH
 * 
 * Cara Penggunaan:
 * 1. Upload file ini ke folder public_html/ (atau public/) di hosting.
 * 2. Buka di browser: https://cvhariduaputra.my.id/jalankan_migrasi.php
 * 3. Hapus file ini setelah selesai.
 */

use Illuminate\Contracts\Console\Kernel;

require __DIR__ . '/../vendor/autoload.php';
$app = require_once __DIR__ . '/../bootstrap/app.php';

$kernel = $app->make(Kernel::class);
$kernel->bootstrap();

echo "<h2>Migrasi Database CV Hari Dua Putra</h2>";
echo "<pre style='background:#1e1e1e; color:#00ff00; padding:15px; border-radius:5px;'>";

try {
    Illuminate\Support\Facades\Artisan::call('migrate', ['--force' => true]);
    echo Illuminate\Support\Facades\Artisan::output();
    echo "\n\n✓ SUKSES! Seluruh kolom dan tabel database telah berhasil dimigrasi.\n";
    echo "Silakan refresh kembali halaman Dashboard Pemilik Toko Anda.";
} catch (\Exception $e) {
    echo "✗ ERROR: " . $e->getMessage();
}

echo "</pre>";
echo "<hr><p><em>Penting: Segera hapus file <code>jalankan_migrasi.php</code> ini setelah migrasi berhasil!</em></p>";
