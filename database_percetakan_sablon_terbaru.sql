-- Database Dump: percetakan_sablon (Terbaru)
-- Tanggal: 2026-11-28 11:05:23
-- Sistem Informasi CV Hari Dua Putra

SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET time_zone = '+07:00';

-- --------------------------------------------------------
-- Struktur dari tabel `cache`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur dari tabel `cache_locks`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur dari tabel `categories`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `categories`

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
('1', 'Sablon Kaos & Apparel', '2026-11-02 17:05:20', '2026-11-02 17:05:20'),
('2', 'Cetak Banner & Spanduk Outdoor', '2026-11-02 17:05:20', '2026-11-02 17:05:20'),
('3', 'Cetak Brosur & Flyer', '2026-11-02 17:05:20', '2026-11-02 17:05:20'),
('4', 'Sticker Vinyl & Label', '2026-11-02 17:05:20', '2026-11-02 17:05:20'),
('5', 'Buku, Kalender & Jilid', '2026-11-02 17:05:20', '2026-11-02 17:05:20'),
('6', 'Sablon Kaos', '2026-11-20 10:41:21', '2026-11-20 10:41:21');

-- --------------------------------------------------------
-- Struktur dari tabel `customers`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `whatsapp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customers_whatsapp_unique` (`whatsapp`)
) ENGINE=InnoDB AUTO_INCREMENT=507 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `customers`

INSERT INTO `customers` (`id`, `name`, `whatsapp`, `address`, `created_at`, `updated_at`) VALUES
('4', 'Dewi Lestari', '087788990011', 'Jl. KH Wahid Hasyim No. 44, Jombang', '2026-11-02 17:05:20', '2026-11-02 17:05:20'),
('5', 'Tester Pelanggan Flowchart', '089988776655', 'Jl. Test Jombang', '2026-11-02 17:34:33', '2026-11-02 17:34:33'),
('6', 'ruli', '6281918344408', 'Ambil langsung di workshop CV Hari Dua Putra', '2026-11-02 18:08:31', '2026-11-02 18:08:31'),
('7', 'CETAK KARTU STOK', '628000000000', 'Ambil langsung di workshop CV Hari Dua Putra', '2026-11-04 08:02:41', '2026-11-18 06:20:19'),
('8', 'reza sanjaya', '62800000088888', 'Ambil langsung di  CV Hari Dua Putra', '2026-11-09 02:58:30', '2026-11-09 02:58:30'),
('9', 'guss bagus', '6281252756141', 'Ambil langsung di workshop CV Hari Dua Putra (Jl. KH. Wahid Hasyim No. 45 Jombang)', '2026-11-09 17:40:27', '2026-11-20 10:01:32'),
('11', 'aszdxfghjkl;\'', '6289522143431', 'Ambil langsung di toko CV Hari Dua Putra (Jl. KH. Wahid Hasyim No. 45 Jombang)', '2026-11-10 16:15:14', '2026-11-23 21:08:17'),
('14', 'Ahmad Dani', '6281234567891', 'Jl. Merdeka No. 5, Jombang', '2026-11-20 10:23:11', '2026-11-20 10:23:11'),
('15', 'Siti Nurhaliza', '6281234567892', 'Ambil langsung di workshop CV Hari Dua Putra', '2026-11-20 10:23:11', '2026-11-20 10:23:11'),
('16', 'Ahmad Dahlan', '088269026186', 'Jl. Patimura No. 45, Jombang', '2026-11-20 10:41:21', '2026-11-20 10:41:21'),
('17', 'Siti Nurhaliza', '081298765432', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 10:41:21', '2026-11-20 10:41:21'),
('18', 'Bambang Sudirman', '087711223344', 'Jombang', '2026-11-20 10:41:21', '2026-11-20 10:41:21'),
('22', 'Ahmad Dahlan', '088226692541', 'Jl. Patimura No. 45, Jombang', '2026-11-20 10:43:41', '2026-11-20 10:43:41'),
('23', 'Siti Nurhaliza', '081278974155', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 10:43:41', '2026-11-20 10:43:41'),
('24', 'Bambang Sudirman', '087774975193', 'Jombang', '2026-11-20 10:43:41', '2026-11-20 10:43:41'),
('25', 'Ahmad Dahlan', '088242435992', 'Jl. Patimura No. 45, Jombang', '2026-11-20 10:45:55', '2026-11-20 10:45:55'),
('26', 'Siti Nurhaliza', '081260686170', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 10:45:55', '2026-11-20 10:45:55'),
('27', 'Bambang Sudirman', '087765415302', 'Jombang', '2026-11-20 10:45:55', '2026-11-20 10:45:55'),
('28', 'Ahmad Dahlan', '088248380802', 'Jl. Patimura No. 45, Jombang', '2026-11-20 10:52:56', '2026-11-20 10:52:56'),
('29', 'Siti Nurhaliza', '081214183394', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 10:52:57', '2026-11-20 10:52:57'),
('30', 'Bambang Sudirman', '087739281860', 'Jombang', '2026-11-20 10:52:57', '2026-11-20 10:52:57'),
('31', 'Ahmad Dahlan', '088234369470', 'Jl. Patimura No. 45, Jombang', '2026-11-20 10:57:20', '2026-11-20 10:57:20'),
('32', 'Siti Nurhaliza', '081242290196', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 10:57:20', '2026-11-20 10:57:20'),
('33', 'Bambang Sudirman', '087712762162', 'Jombang', '2026-11-20 10:57:20', '2026-11-20 10:57:20'),
('34', 'Ahmad Dahlan', '088237744315', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:15:53', '2026-11-20 11:15:53'),
('35', 'Siti Nurhaliza', '081232851087', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:15:53', '2026-11-20 11:15:53'),
('36', 'Bambang Sudirman', '087763244100', 'Jombang', '2026-11-20 11:15:53', '2026-11-20 11:15:53'),
('37', 'Ahmad Dahlan', '088294826569', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:24:02', '2026-11-20 11:24:02'),
('38', 'Siti Nurhaliza', '081273764729', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:24:02', '2026-11-20 11:24:02'),
('39', 'Bambang Sudirman', '087782730379', 'Jombang', '2026-11-20 11:24:02', '2026-11-20 11:24:02'),
('40', 'Ahmad Dahlan', '088275763435', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:32:33', '2026-11-20 11:32:33'),
('41', 'Siti Nurhaliza', '081232606772', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:32:33', '2026-11-20 11:32:33'),
('42', 'Bambang Sudirman', '087726283848', 'Jombang', '2026-11-20 11:32:33', '2026-11-20 11:32:33'),
('43', 'Ahmad Dahlan', '088284535755', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:41:48', '2026-11-20 11:41:48'),
('44', 'Siti Nurhaliza', '081256806725', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:41:48', '2026-11-20 11:41:48'),
('45', 'Bambang Sudirman', '087734685396', 'Jombang', '2026-11-20 11:41:48', '2026-11-20 11:41:48'),
('46', 'Ahmad Dahlan', '088213107502', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:48:13', '2026-11-20 11:48:13'),
('47', 'Siti Nurhaliza', '081263049676', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:48:13', '2026-11-20 11:48:13'),
('48', 'Bambang Sudirman', '087778820890', 'Jombang', '2026-11-20 11:48:14', '2026-11-20 11:48:14'),
('49', 'Ahmad Dahlan', '088263043101', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:50:23', '2026-11-20 11:50:23'),
('50', 'Siti Nurhaliza', '081290445228', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:50:23', '2026-11-20 11:50:23'),
('51', 'Bambang Sudirman', '087795883904', 'Jombang', '2026-11-20 11:50:23', '2026-11-20 11:50:23'),
('52', 'Ahmad Dahlan', '088215490202', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:54:01', '2026-11-20 11:54:01'),
('53', 'Siti Nurhaliza', '081227974055', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:54:01', '2026-11-20 11:54:01'),
('54', 'Bambang Sudirman', '087755576505', 'Jombang', '2026-11-20 11:54:01', '2026-11-20 11:54:01'),
('55', 'Ahmad Dahlan', '088213659617', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:58:13', '2026-11-20 11:58:13'),
('56', 'Siti Nurhaliza', '081219474314', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:58:13', '2026-11-20 11:58:13'),
('57', 'Bambang Sudirman', '087758429869', 'Jombang', '2026-11-20 11:58:13', '2026-11-20 11:58:13'),
('58', 'Ahmad Dahlan', '088257548607', 'Jl. Patimura No. 45, Jombang', '2026-11-20 11:59:20', '2026-11-20 11:59:20'),
('59', 'Siti Nurhaliza', '081272422865', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 11:59:20', '2026-11-20 11:59:20');
INSERT INTO `customers` (`id`, `name`, `whatsapp`, `address`, `created_at`, `updated_at`) VALUES
('60', 'Bambang Sudirman', '087710572896', 'Jombang', '2026-11-20 11:59:20', '2026-11-20 11:59:20'),
('61', 'Ahmad Dahlan', '088225937206', 'Jl. Patimura No. 45, Jombang', '2026-11-20 12:01:10', '2026-11-20 12:01:10'),
('62', 'Siti Nurhaliza', '081265767858', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 12:01:10', '2026-11-20 12:01:10'),
('63', 'Bambang Sudirman', '087754019822', 'Jombang', '2026-11-20 12:01:10', '2026-11-20 12:01:10'),
('64', 'Ahmad Dahlan', '088296263677', 'Jl. Patimura No. 45, Jombang', '2026-11-20 12:16:52', '2026-11-20 12:16:52'),
('65', 'Siti Nurhaliza', '081246930495', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 12:16:52', '2026-11-20 12:16:52'),
('66', 'Bambang Sudirman', '087727382092', 'Jombang', '2026-11-20 12:16:52', '2026-11-20 12:16:52'),
('67', 'Ahmad Dahlan', '088249877046', 'Jl. Patimura No. 45, Jombang', '2026-11-20 12:20:09', '2026-11-20 12:20:09'),
('68', 'Siti Nurhaliza', '081295781348', 'Jl. Merdeka No. 8, Jombang', '2026-11-20 12:20:10', '2026-11-20 12:20:10'),
('69', 'Bambang Sudirman', '087735488000', 'Jombang', '2026-11-20 12:20:10', '2026-11-20 12:20:10'),
('100', 'bjnkm', '', 'Ambil langsung di toko CV Hari Dua Putra (Jl. KH. Wahid Hasyim No. 45 Jombang)', '2026-11-20 23:16:18', '2026-11-22 10:25:39');

-- --------------------------------------------------------
-- Struktur dari tabel `failed_jobs`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur dari tabel `job_batches`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur dari tabel `jobs`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint(5) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur dari tabel `migrations`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `migrations`

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
('1', '0001_01_01_000000_create_users_table', '1'),
('2', '0001_01_01_000001_create_cache_table', '1'),
('3', '0001_01_01_000002_create_jobs_table', '1'),
('4', '2026_11_02_000001_create_categories_table', '1'),
('5', '2026_11_02_000002_create_customers_table', '1'),
('6', '2026_11_02_000003_create_products_table', '1'),
('7', '2026_11_02_000004_create_orders_table', '1'),
('8', '2026_11_02_000005_create_order_items_table', '1'),
('9', '2026_11_02_000006_create_order_status_histories_table', '1'),
('10', '2026_11_02_000007_add_role_to_users_table', '1'),
('11', '2026_11_03_000001_add_specification_and_design_to_order_items_table', '2'),
('12', '2026_11_03_000002_add_image_to_products_table', '3'),
('13', '2026_11_20_153500_update_status_and_payment_status_in_orders_table', '4'),
('14', '2026_11_20_171000_add_payment_method_to_orders_table', '5'),
('15', '2026_11_22_103243_add_payment_type_and_proof_to_orders_table', '6'),
('16', '2026_11_23_060000_add_material_cost_and_design_fee_to_products_table', '7'),
('17', '2026_11_23_201600_add_payment_confirmation_fields_to_orders_table', '8');

-- --------------------------------------------------------
-- Struktur dari tabel `order_items`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE `order_items` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `specification` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `design_file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_product_id_foreign` (`product_id`),
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=406 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `order_items`

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `specification`, `design_file`, `price`, `created_at`, `updated_at`) VALUES
('5', '5', '1', '1', NULL, NULL, '65000.00', '2026-11-02 18:08:31', '2026-11-02 18:08:31'),
('6', '6', '3', '1', NULL, 'designs/1793779326_ChatGPTImage11Sep202600.28.00.png', '25000.00', '2026-11-04 08:02:41', '2026-11-04 08:02:41'),
('7', '7', '6', '5', 'ukuran 5cmx2cm', 'designs/1794193065_Gemini_Generated_Image_8mferb8mferb8mfe.jpg', '15000.00', '2026-11-09 02:58:30', '2026-11-09 02:58:30'),
('8', '8', '6', '1', NULL, 'designs/1794245965_CAKRAWALARESTORASI.png', '15000.00', '2026-11-09 17:40:27', '2026-11-09 17:40:27'),
('9', '9', '6', '1', NULL, 'designs/1794248198_CAKRAWALARESTORASI.png', '15000.00', '2026-11-09 18:17:14', '2026-11-09 18:17:14'),
('11', '11', '6', '1', NULL, 'designs/1794327182_ChatGPTImage19Agu202620.17.08.png', '15000.00', '2026-11-10 16:15:14', '2026-11-10 16:15:14'),
('12', '12', '6', '5', NULL, 'designs/1794469338_5.png', '15000.00', '2026-11-12 07:42:49', '2026-11-12 07:42:49'),
('13', '13', '6', '2', NULL, 'designs/1794640423_3.png', '15000.00', '2026-11-14 07:14:32', '2026-11-14 07:14:32'),
('14', '14', '1', '10', 'L5 XL5', 'designs/1794982234_CAKRAWALARESTORASI1.png', '65000.00', '2026-11-18 06:11:42', '2026-11-18 06:11:42'),
('15', '15', '1', '1', NULL, NULL, '65000.00', '2026-11-18 06:20:19', '2026-11-18 06:20:19'),
('16', '32', '6', '1', '[Layanan Desain: Bantuan Desain Workshop] Konsep: Tulisan carnival oiioioi | Spek: Stiker vinly glosy ukuran 5x3cm', 'designs/1795168788_ref_1.png', '15000.00', '2026-11-20 10:01:32', '2026-11-20 10:01:32'),
('103', '236', '6', '1', NULL, NULL, '15000.00', '2026-11-20 23:16:18', '2026-11-20 23:16:18'),
('113', '258', '6', '1', '[Layanan Desain: Bantuan Desain Toko] Konsep: pecel lelel', 'designs/1795237578_ref_KatalogKaosNavyHDPModern.png', '15000.00', '2026-11-21 05:08:58', '2026-11-21 05:08:58'),
('114', '259', '1', '24', '10 L', 'designs/1795238241_Gemini_Generated_Image_n3h77in3h77in3h7.jpg', '65000.00', '2026-11-21 05:18:18', '2026-11-21 05:18:18'),
('115', '260', '8', '50', '[Layanan Desain: Bantuan Desain Toko] Konsep: fst', 'designs/1795240197_ref_Gemini_Generated_Image_n3h77in3h77in3h7.jpg', '75000.00', '2026-11-21 05:51:04', '2026-11-21 05:51:04'),
('131', '296', '8', '1', NULL, NULL, '75000.00', '2026-11-22 10:25:39', '2026-11-22 10:25:39'),
('236', '488', '3', '1', NULL, 'designs/1795410991_ce213f0f5a3d7b4d18bd6552e76944b9.jpg', '25000.00', '2026-11-23 05:17:07', '2026-11-23 05:17:07'),
('237', '489', '8', '1', NULL, 'designs/1795414451_Gemini_Generated_Image_n3h77in3h77in3h7.jpg', '75000.00', '2026-11-23 06:14:57', '2026-11-23 06:14:57'),
('253', '529', '6', '1', NULL, 'designs/1795466021_ce213f0f5a3d7b4d18bd6552e76944b9.jpg', '15000.00', '2026-11-23 20:34:58', '2026-11-23 20:34:58'),
('280', '597', '7', '12', NULL, 'designs/1795468034_Gemini_Generated_Image_n3h77in3h77in3h7.jpg', '35000.00', '2026-11-23 21:08:17', '2026-11-23 21:08:17');

-- --------------------------------------------------------
-- Struktur dari tabel `order_status_histories`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `order_status_histories`;
CREATE TABLE `order_status_histories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `order_status_histories_order_id_foreign` (`order_id`),
  CONSTRAINT `order_status_histories_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=580 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `order_status_histories`

INSERT INTO `order_status_histories` (`id`, `order_id`, `status`, `note`, `created_at`) VALUES
('9', '5', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-02 18:08:31'),
('10', '5', 'proses_sablon', 'Status diperbarui ke Proses Sablon.', '2026-11-02 18:36:49'),
('11', '5', 'siap_diambil', 'Status diperbarui ke Siap Diambil.', '2026-11-02 18:45:37'),
('13', '6', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-04 08:02:41'),
('14', '6', 'siap_diambil', 'Status diperbarui ke Siap Diambil.', '2026-11-04 08:03:14'),
('16', '7', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-09 02:58:30'),
('17', '7', 'proses_sablon', 'Status diperbarui ke Proses Sablon.', '2026-11-09 03:01:48'),
('18', '7', 'finishing', 'Status diperbarui ke Finishing.', '2026-11-09 03:02:40'),
('19', '7', 'siap_diambil', 'Status diperbarui ke Siap Diambil.', '2026-11-09 16:08:07'),
('20', '8', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-09 17:40:27'),
('21', '9', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-09 18:17:14'),
('22', '9', 'siap_diambil', 'Status diperbarui ke Siap Diambil.', '2026-11-09 18:22:40'),
('23', '9', 'finishing', 'Status diperbarui ke Finishing.', '2026-11-09 18:23:46'),
('26', '11', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-10 16:15:14'),
('27', '11', 'proses_sablon', 'Status diperbarui ke Proses Sablon.', '2026-11-12 07:39:27'),
('28', '12', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-12 07:42:49'),
('29', '12', 'siap_diambil', 'dang cak wes mari', '2026-11-12 07:43:58'),
('30', '13', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-14 07:14:32'),
('31', '13', 'proses_sablon', 'Desain telah kami proses', '2026-11-14 07:16:07'),
('32', '13', 'finishing', 'pembayaran masih 20% yah kak', '2026-11-14 07:17:17'),
('33', '13', 'siap_diambil', 'silahkan diambil di toko cabang yah kak', '2026-11-14 07:20:02'),
('34', '14', 'menunggu_desain', 'Minta tolong segera mungkin ngehhh', '2026-11-18 06:11:42'),
('35', '15', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-18 06:20:19'),
('36', '14', 'siap_diambil', 'bisa diambil ditoko cv hari dua putra', '2026-11-18 06:34:45'),
('53', '32', 'menunggu_desain', 'secepatnya', '2026-11-20 10:01:32'),
('54', '32', 'siap_diambil', 'Status diperbarui ke Siap Diambil.', '2026-11-20 10:05:47'),
('55', '32', 'selesai', 'Status diperbarui ke Selesai.', '2026-11-20 10:06:20'),
('177', '236', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-20 23:16:18'),
('190', '258', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-21 05:08:58'),
('191', '258', 'finishing', 'Status diperbarui ke Finishing.', '2026-11-21 05:11:52'),
('192', '259', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-21 05:18:18'),
('193', '259', 'proses_sablon', 'Status diperbarui ke Proses Sablon.', '2026-11-21 05:20:44'),
('194', '260', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-21 05:51:04'),
('195', '260', 'siap_diambil', 'Status diperbarui ke Siap Diambil.', '2026-11-21 05:52:23'),
('216', '296', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain.', '2026-11-22 10:25:39'),
('341', '488', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain. (Pembayaran DP 50% Rp 12.500)', '2026-11-23 05:17:07'),
('342', '488', 'finishing', 'Status diperbarui ke Finishing.', '2026-11-23 05:18:56'),
('343', '489', 'menunggu_desain', 'Pesanan baru dibuat via website. Menunggu verifikasi admin & pemeriksaan desain. (Pembayaran Lunas Rp 75.000)', '2026-11-23 06:14:57'),
('344', '296', 'finishing', 'Status diperbarui ke Finishing.', '2026-11-23 06:23:02'),
('369', '529', 'menunggu_desain', 'Pesanan baru dibuat via website. (Transfer DP 50% - Menunggu Konfirmasi Kasir sebelum proses pengerjaan).', '2026-11-23 20:34:58'),
('412', '597', 'menunggu_desain', 'Pesanan baru dibuat via website. (Transfer DP 50% - Menunggu Konfirmasi Kasir sebelum proses pengerjaan).', '2026-11-23 21:08:17'),
('413', '597', 'menunggu_desain', 'Status pembayaran diperbarui ke DP (Uang Muka Terverifikasi) (Diverifikasi Kasir).', '2026-11-23 21:09:50'),
('437', '597', 'proses_sablon', 'Status diperbarui ke Proses Sablon.', '2026-11-23 21:26:21'),
('448', '597', 'proses_sablon', 'Kain kaos telah dipotong dan masuk ke meja sablon.', '2026-11-23 21:37:01'),
('449', '597', 'siap_diambil', 'Status diperbarui ke Siap Diambil.', '2026-11-23 21:39:30');

-- --------------------------------------------------------
-- Struktur dari tabel `orders`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint(20) unsigned NOT NULL,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu_desain',
  `payment_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'belum',
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'transfer',
  `payment_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'dp_50',
  `dp_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `remaining_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_proof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_confirmed_at` timestamp NULL DEFAULT NULL,
  `payment_confirmed_by` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_number_unique` (`order_number`),
  KEY `orders_customer_id_foreign` (`customer_id`),
  CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=889 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `orders`

INSERT INTO `orders` (`id`, `order_number`, `customer_id`, `total_amount`, `status`, `payment_status`, `payment_method`, `payment_type`, `dp_amount`, `remaining_amount`, `payment_proof`, `payment_confirmed_at`, `payment_confirmed_by`, `created_at`, `updated_at`) VALUES
('5', 'ORD-20261102-1000', '6', '65000.00', 'siap_diambil', 'lunas', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-02 18:08:31', 'Kasir Toko (Migrasi Awal)', '2026-11-02 18:08:31', '2026-11-02 18:45:37'),
('6', 'ORD-20261104-001', '7', '25000.00', 'siap_diambil', 'belum', 'transfer', 'dp_50', '0.00', '0.00', NULL, NULL, NULL, '2026-11-04 08:02:41', '2026-11-04 08:03:14'),
('7', 'ORD-20261109-001', '8', '75000.00', 'siap_diambil', 'lunas', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-09 02:58:30', 'Kasir Toko (Migrasi Awal)', '2026-11-09 02:58:30', '2026-11-09 16:09:12'),
('8', 'ORD-20261109-002', '9', '15000.00', 'menunggu_desain', 'belum', 'transfer', 'dp_50', '0.00', '0.00', NULL, NULL, NULL, '2026-11-09 17:40:27', '2026-11-09 17:40:27'),
('9', 'ORD-20261109-003', '9', '15000.00', 'finishing', 'lunas', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-09 18:17:14', 'Kasir Toko (Migrasi Awal)', '2026-11-09 18:17:14', '2026-11-09 18:23:46'),
('11', 'ORD-20261110-002', '11', '15000.00', 'proses_sablon', 'belum', 'transfer', 'dp_50', '0.00', '0.00', NULL, NULL, NULL, '2026-11-10 16:15:14', '2026-11-12 07:39:27'),
('12', 'ORD-20261112-001', '9', '75000.00', 'siap_diambil', 'lunas', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-12 07:42:49', 'Kasir Toko (Migrasi Awal)', '2026-11-12 07:42:49', '2026-11-12 07:43:58'),
('13', 'ORD-20261114-001', '11', '30000.00', 'siap_diambil', 'lunas', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-14 07:14:32', 'Kasir Toko (Migrasi Awal)', '2026-11-14 07:14:32', '2026-11-14 07:20:02'),
('14', 'ORD-20261118-001', '11', '650000.00', 'siap_diambil', 'lunas', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-18 06:11:42', 'Kasir Toko (Migrasi Awal)', '2026-11-18 06:11:42', '2026-11-18 06:34:45'),
('15', 'ORD-20261118-002', '7', '65000.00', 'menunggu_desain', 'belum', 'transfer', 'dp_50', '0.00', '0.00', NULL, NULL, NULL, '2026-11-18 06:20:19', '2026-11-18 06:20:19'),
('32', 'ORD-20261120-001', '9', '15000.00', 'selesai', 'lunas', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-20 10:01:32', 'Kasir Toko (Migrasi Awal)', '2026-11-20 10:01:32', '2026-11-20 10:06:20'),
('236', 'ORD-20261120-002', '100', '15000.00', 'menunggu_desain', 'belum', 'transfer', 'dp_50', '0.00', '0.00', NULL, NULL, NULL, '2026-11-20 23:16:18', '2026-11-20 23:16:18'),
('258', 'ORD-20261121-001', '11', '15000.00', 'finishing', 'dp', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-21 05:08:58', 'Kasir Toko (Migrasi Awal)', '2026-11-21 05:08:58', '2026-11-21 05:11:52'),
('259', 'ORD-20261121-002', '11', '1560000.00', 'proses_sablon', 'dp', 'cash', 'dp_50', '0.00', '0.00', NULL, '2026-11-21 05:18:18', 'Kasir Toko (Migrasi Awal)', '2026-11-21 05:18:18', '2026-11-21 05:20:44'),
('260', 'ORD-20261121-003', '11', '3750000.00', 'siap_diambil', 'dp', 'transfer', 'dp_50', '0.00', '0.00', NULL, '2026-11-21 05:51:04', 'Kasir Toko (Migrasi Awal)', '2026-11-21 05:51:04', '2026-11-21 05:52:23'),
('296', 'ORD-20261122-001', '100', '75000.00', 'finishing', 'belum', 'transfer', 'dp_50', '0.00', '0.00', NULL, NULL, NULL, '2026-11-22 10:25:39', '2026-11-23 06:23:02'),
('488', 'ORD-20261123-001', '11', '25000.00', 'finishing', 'dp', 'transfer', 'dp_50', '12500.00', '12500.00', 'payment_proofs/bROAvFT0oNIC5IjTGRyoB2hgtLMe7L5QnALI1WBZ.jpg', '2026-11-23 05:17:07', 'Kasir Toko (Migrasi Awal)', '2026-11-23 05:17:07', '2026-11-23 05:18:56'),
('489', 'ORD-20261123-002', '11', '75000.00', 'menunggu_desain', 'lunas', 'transfer', 'full_100', '75000.00', '0.00', 'payment_proofs/0xP07k28AjI4KmEX7XIe0csPowUb8U5mFsDPjbiD.jpg', '2026-11-23 06:14:57', 'Kasir Toko (Migrasi Awal)', '2026-11-23 06:14:57', '2026-11-23 06:14:57'),
('529', 'ORD-20261123-003', '11', '15000.00', 'menunggu_desain', 'dp', 'transfer', 'dp_50', '7500.00', '7500.00', 'payment_proofs/gT1HkuRdDftUr8Gdn2KTn9FmQkQg2wRc3nBE5iym.jpg', '2026-11-23 20:36:25', 'Admin CV Hari Dua Putra', '2026-11-23 20:34:58', '2026-11-23 20:36:25'),
('597', 'ORD-20261123-004', '11', '420000.00', 'siap_diambil', 'dp', 'transfer', 'dp_50', '210000.00', '210000.00', 'payment_proofs/q0HIy7BclTUHXApF5zCIi8VJjzzzLqnV3pDpsySm.png', '2026-11-23 21:09:50', 'Admin CV Hari Dua Putra', '2026-11-23 21:08:17', '2026-11-23 21:39:30');

-- --------------------------------------------------------
-- Struktur dari tabel `password_reset_tokens`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur dari tabel `products`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(12,2) NOT NULL,
  `material_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `design_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stock` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `products`

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `image`, `price`, `material_cost`, `design_fee`, `stock`, `created_at`, `updated_at`) VALUES
('1', '1', 'Sablon Kaos Cotton Combed 30s', 'Sablon DTF / Plastisol Full Color berkualitas tinggi dengan bahan kaos adem dan nyaman.', 'products/catalog_kaos_combed30s.png', '65000.00', '38000.00', '7000.00', '250', '2026-11-02 17:05:20', '2026-11-25 07:56:11'),
('2', '1', 'Sablon Kaos Polo', 'Kaos polo berkerah kombinasi bordir komputer atau sablon plastisol elegan.', 'products/catalog_kaos_polo.png', '85000.00', '50000.00', '10000.00', '100', '2026-11-02 17:05:20', '2026-11-25 07:56:11'),
('3', '2', 'Cetak Banner / Spanduk Flexi 280gr', 'Bahan flexi china 280gsm cetak high-resolution tahan cuaca hujan dan panas.', 'products/catalog_spanduk_flexi.png', '25000.00', '14000.00', '3000.00', '500', '2026-11-02 17:05:20', '2026-11-25 07:56:11'),
('4', '2', 'Roll Up Banner 60x160cm Alumunium', 'Standing banner alumunium praktis untuk display promosi event dan pameran.', 'products/catalog_rollup_banner.png', '185000.00', '110000.00', '20000.00', '45', '2026-11-02 17:05:20', '2026-11-25 07:56:11'),
('5', '3', 'Cetak Brosur / Flyer A4 Art Paper 150gr', 'Kertas art paper glossy 150gsm full color 2 sisi resolusi tajam (harga per rim).', 'products/catalog_brosur_flyer.png', '350000.00', '210000.00', '35000.00', '40', '2026-11-02 17:05:20', '2026-11-25 07:56:11'),
('6', '4', 'Sticker Vinyl / Bontax Die Cut', 'Stiker tahan air, anti sobek dengan potongan kiss-cut atau die-cut presisi.', 'products/catalog_sticker_vinyl.png', '15000.00', '8500.00', '2000.00', '800', '2026-11-02 17:05:20', '2026-11-25 07:56:11'),
('7', '5', 'Cetak Buku Softcover A5 Bookpaper', 'Jilid lem panas (perfect binding) cover laminasi doff / glossy.', 'products/catalog_buku_softcover.png', '35000.00', '20000.00', '4000.00', '150', '2026-11-02 17:05:20', '2026-11-25 07:56:11'),
('8', '6', 'Sablon Kaos Combed 30s', 'Sablon kaos kualitas premium', 'products/catalog_kaos_black30s.png', '75000.00', '45000.00', '8000.00', '99999', '2026-11-20 10:41:21', '2026-11-25 07:56:11');

-- --------------------------------------------------------
-- Struktur dari tabel `sessions`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `sessions`

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('2CCGkMx8aYlU5WF64JCG40hi3JwQEHmGUh5zFArZ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJyc3Q0Nmg0N1NUcGx5QUR3dmlGVk1nVlhBQjVZZzAwWk9LN1pidTBYIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', '1795688090'),
('5Vhol7i3yBPRtVl9EyHaab72laXcMzTymqlYJ6vS', '1', '127.0.0.1', 'Symfony', 'eyJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MSwiX3Rva2VuIjoiREt0Rlc2amM4ZkpJU0pJSlVKYkhiS1ZPTmxNemJBYW9POGFuRUVlciIsInBhc3N3b3JkX2hhc2hfd2ViIjoiNzgyM2RkODRmNmM2ZjhiNGNmNDI1ZmYzYTk2YjQzNmE2ZGI5YTFlNTM0ZTgxMzdlNjdmZGI1N2YxYjZmMWQyMyIsIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwOlwvXC9sb2NhbGhvc3RcL2FkbWluXC9wcm9kdWN0cyIsInJvdXRlIjoiYWRtaW4ucHJvZHVjdHMuaW5kZXgifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', '1795593500'),
('eFQnDyaygMNSvr7F2r02LYZZNRoESX45mNFPpxL0', '3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJwRjlMVFcxOFBDTENwRkZJSGRMZ2Q2T1d6U2o0SVg0dmRxQXZDWjl2IiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC9yZXBvcnRzP3ByZXNldD1idWxhbl9pbmkmcHJpbnQ9MSIsInJvdXRlIjoiYWRtaW4ucmVwb3J0cy5pbmRleCJ9LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MywicGFzc3dvcmRfaGFzaF93ZWIiOiI1MDk0NTcwMWJjYzIzYzVmNmMzOTZiMmE4MzUwODhkM2NjOTIzMWEzNzMyZTliMWYwNTU0Nzg3NTg0ZTUxMzNkIn0=', '1795702249'),
('O90ecwtONFSTYpHYFtWoq0v4mqbzejD9zSN8PEmQ', NULL, '127.0.0.1', 'Symfony', 'eyJfdG9rZW4iOiJkVlZOVGpiNkdLbDNTa3VybktlUUJUWnZSQ241bngwaE9DV1BlcVBxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdCIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', '1795594652'),
('PsCGEMzSyPxsKkXc4ZVCpFSGv80ZoQ3kwtATMOPi', NULL, '127.0.0.1', 'Symfony', 'eyJfdG9rZW4iOiIxeWdjbWg1bGUwclVDQnRjNTduajVESmZSSG4zdVljQmdrSDVwQnpVIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdCIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', '1795594596'),
('WeMCezfDnTf87dycc7mYq4wxhEDsknLlpue2yZ1x', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJEbkM1ZjVUbWZkQUsweGh1WHNzcGZ3NWczMDc0WVNRM3l1Znd6eG8wIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', '1795618492'),
('xUYKIq9qeafdm8TKkIPOMMqSP2A0HcJE9tu25b2Y', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJoUDdOTk14eGtZZTF6UG5WbzdpUXdtY2xwYVlUSzU1d0g0cG12UGlrIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2thdGFsb2ciLCJyb3V0ZSI6ImNhdGFsb2cifX0=', '1795594838');

-- --------------------------------------------------------
-- Struktur dari tabel `users`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','owner') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data untuk tabel `users`

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
('1', 'Test User', 'test@example.com', 'admin', '2026-11-02 16:20:01', '$2y$12$6M5KcXSTqypVxl3uLs4gOeNa0UpKm6rr1H1D34BFZzIe7WDAgRNqG', 'ZS1PWAdKsk', '2026-11-02 16:20:02', '2026-11-02 16:20:02'),
('2', 'Admin CV Hari Dua Putra', 'admin@cvhari.dua', 'admin', NULL, '$2y$12$LV7nTG4JYCi46KnWkgkJoeDm381d2eg9iUxw5jMIcA1shFjS1x6di', 'ehX52IFdQdEiY0abmccB4Rg4OTahgPKlxnohMCM6W1kJpZyYsbYOm21jHVEE', '2026-11-02 17:05:20', '2026-11-20 12:21:19'),
('3', 'Pimpinan CV Hari Dua Putra', 'pemilik@cvhari.dua', 'owner', NULL, '$2y$12$W.UTlpU3XFb94Ox2..f98OAaSu/hiwEUlvZzPQxr.jaAL//n2BBbK', NULL, '2026-11-02 17:05:20', '2026-11-20 12:20:46');

SET FOREIGN_KEY_CHECKS=1;
