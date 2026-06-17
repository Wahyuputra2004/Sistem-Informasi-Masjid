/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE DATABASE IF NOT EXISTS `masjid_albakrie` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `masjid_albakrie`;

CREATE TABLE IF NOT EXISTS `booking_aulas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_type` enum('pernikahan','seminar','rapat','lainnya') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `booking_aulas_user_id_foreign` (`user_id`),
  CONSTRAINT `booking_aulas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `booking_aulas`;
INSERT INTO `booking_aulas` (`id`, `name`, `phone`, `event_type`, `event_date`, `start_time`, `end_time`, `notes`, `status`, `created_at`, `updated_at`, `user_id`) VALUES
	(1, 'Bapak Ahmad', '081234567890', 'pernikahan', '2026-08-10', '09:00:00', '12:00:00', 'Acara pernikahan keluarga kecil.', 'approved', '2026-06-08 08:28:42', '2026-06-12 06:38:10', NULL),
	(2, 'Ibu Siti', '082345678901', 'seminar', '2026-08-15', '13:00:00', '16:00:00', 'Seminar dakwah remaja.', 'approved', '2026-06-08 08:28:42', '2026-06-08 08:28:42', NULL),
	(3, 'Rudi', '08128888999977', 'rapat', '2026-09-30', '07:00:00', '12:00:00', NULL, 'rejected', '2026-06-12 06:36:54', '2026-06-12 08:08:54', NULL);

CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `cache`;

CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `cache_locks`;

CREATE TABLE IF NOT EXISTS `dokumentasis` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('image','video') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'image',
  `event_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `dokumentasis`;
INSERT INTO `dokumentasis` (`id`, `title`, `description`, `file_path`, `type`, `event_date`, `created_at`, `updated_at`) VALUES
	(1, 'Keindahan Arsitektur Dalam Masjid Al-Bakrie', 'Potret keindahan arsitektur interior Masjid Raya Al-Bakrie dengan pencahayaan alami yang memukau.', 'images/dokumentasi/mosque_interior.png', 'image', '2026-06-06', '2026-06-08 08:47:56', '2026-06-08 08:47:56'),
	(2, 'Kegiatan Bantuan Sosial Jumat Berkah', 'Kegiatan rutin pembagian sembako dan makanan gratis untuk masyarakat sekitar masjid.', 'images/dokumentasi/charity_event.png', 'image', '2026-06-07', '2026-06-08 08:47:56', '2026-06-08 08:47:56'),
	(3, 'Kampus Bersabda', 'Dihadiri oleh Bapak Prabowo', 'dokumentasi/RlctRKaamueQT2C9ULoRiU8j7SIstwJzjBt0q7Bp.jpg', 'image', '2026-02-22', '2026-06-12 06:39:36', '2026-06-12 06:39:36');

CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `failed_jobs`;

CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `jobs`;

CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `job_batches`;

CREATE TABLE IF NOT EXISTS `kegiatans` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category` enum('kajian','ibadah','sosial') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `speaker` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `kegiatans`;
INSERT INTO `kegiatans` (`id`, `title`, `description`, `category`, `event_date`, `start_time`, `end_time`, `location`, `speaker`, `image_path`, `created_at`, `updated_at`) VALUES
	(1, 'Kajian Fiqih Kontemporer Bulanan', 'Pembahasan hukum fiqh dalam kehidupan modern.', 'kajian', '2026-07-15', '09:00:00', '11:30:00', 'Aula Utama Masjid', 'Dr. KH. Ahmad Syarifuddin', NULL, '2026-06-08 08:28:42', '2026-06-08 08:28:42'),
	(2, 'Majelis Dzikir Jumat', 'Shalawat bersama setelah Maghrib.', 'ibadah', '2026-07-22', '18:15:00', '20:00:00', 'Ruang Shalat Utama', 'Habib Umar Al‑Haddad', NULL, '2026-06-08 08:28:42', '2026-06-08 08:28:42'),
	(3, 'Kunjungan Bapak Gubernur', 'Salah satu kunjungan pemerintah ke masyarakat', 'sosial', '2026-09-13', '08:00:00', '12:00:00', 'Aula Masjid Al-Bakrie', 'Sdr. Wahyu Putra Wijaya', 'kegiatan/XbMqW8hc3umTM3zUkT8JA4i5v6L7iGIyM8aF3PSn.png', '2026-06-12 07:21:01', '2026-06-12 07:21:01');

CREATE TABLE IF NOT EXISTS `kepengurusans` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `kepengurusans`;
INSERT INTO `kepengurusans` (`id`, `name`, `position`, `department`, `image_path`, `phone`, `created_at`, `updated_at`) VALUES
	(1, 'K.H. Ahmad Syukri, M.Ag.', 'Imam Besar', 'Dewan Syariah & Imam', 'images/kepengurusan/imam_portrait.png', '081234567890', '2026-06-08 08:47:56', '2026-06-08 08:47:56');

CREATE TABLE IF NOT EXISTS `lost_founds` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_reported` date NOT NULL,
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('lost','found') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_person` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `resolution_status` enum('open','resolved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lost_founds_user_id_foreign` (`user_id`),
  CONSTRAINT `lost_founds_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `lost_founds`;
INSERT INTO `lost_founds` (`id`, `item_name`, `description`, `image_path`, `date_reported`, `location`, `type`, `contact_person`, `phone`, `status`, `resolution_status`, `created_at`, `updated_at`, `user_id`) VALUES
	(1, 'Dompet', 'warna hijau, bahan kulit', NULL, '2026-06-11', 'Area wudhu', 'lost', 'Adit', '081288885555', 'approved', 'open', '2026-06-11 08:01:12', '2026-06-11 09:21:14', NULL),
	(2, 'Dompet', 'Warna hitam', NULL, '2026-06-11', 'Teras', 'lost', 'Budi', '081877776666', 'approved', 'open', '2026-06-11 08:56:28', '2026-06-11 09:23:29', NULL),
	(3, 'Jam Tangan', 'Rolex warna silver', NULL, '2026-06-11', 'Teras', 'found', 'Ridho', '081377778889', 'approved', 'resolved', '2026-06-11 09:20:10', '2026-06-11 09:25:04', NULL);

CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_06_08_112346_create_kegiatans_table', 1),
	(5, '2026_06_08_112347_create_dokumentasis_table', 1),
	(6, '2026_06_08_112348_create_kepengurusans_table', 1),
	(7, '2026_06_08_112348_create_sahabat_doas_table', 1),
	(8, '2026_06_08_112349_create_lost_founds_table', 1),
	(9, '2026_06_08_112350_create_booking_aulas_table', 1),
	(10, '2026_06_08_112350_create_ziswafs_table', 1),
	(11, '2026_06_09_000001_add_is_admin_to_users_table', 2),
	(12, '2026_06_11_134641_add_user_id_to_transaction_tables', 2),
	(13, '2026_06_11_145111_add_phone_to_lost_founds_table', 3),
	(14, '2026_06_11_210000_update_lost_found_status_for_admin_verification', 4),
	(15, '2026_06_11_213000_add_resolution_status_to_lost_founds_table', 5),
	(16, '2026_06_12_210000_add_image_path_to_kegiatans_table', 6),
	(17, '2026_06_12_220000_create_public_page_settings_table', 7),
	(18, '2026_06_12_230000_add_card_image_path_to_public_page_settings_table', 8);

CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `password_reset_tokens`;

CREATE TABLE IF NOT EXISTS `public_page_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `page_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `eyebrow` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `theme` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'primary',
  `background_image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `card_image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `public_page_settings_page_key_unique` (`page_key`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `public_page_settings`;
INSERT INTO `public_page_settings` (`id`, `page_key`, `label`, `eyebrow`, `title`, `description`, `theme`, `background_image_path`, `card_image_path`, `created_at`, `updated_at`) VALUES
	(1, 'beranda', 'Beranda', 'Selamat Datang di Portal Resmi', 'Pusat Peradaban & Pelayanan Ibadah Lampung', 'Masjid Raya Al-Bakrie hadir sebagai wadah ibadah, kajian keislaman, sosial keumatan, dan pemberdayaan umat.', 'slate', 'page-backgrounds/kdrtPCf7LlPc902LL3LYVhL6B4tjk7mtg38tKyEd.webp', 'page-cards/D74828EAswbmvm4h6A7QjGfErX64uzk4vh83x3nu.webp', '2026-06-12 07:35:01', '2026-06-12 07:57:52'),
	(2, 'kegiatan', 'Jadwal & Agenda', 'Agenda Masjid', 'Jadwal & Agenda Masjid', 'Agenda terbaru langsung dari portal admin Masjid Raya Al-Bakrie.', 'amber', 'page-backgrounds/BCRZ4rQczvrN8gq2u6QumqiLGJUenJ5764VlIexB.png', NULL, '2026-06-12 07:35:01', '2026-06-12 07:41:18'),
	(3, 'dokumentasi', 'Galeri Dokumentasi', 'Dokumentasi Masjid', 'Galeri Dokumentasi', 'Foto dan video yang dikelola langsung dari portal admin.', 'blue', NULL, NULL, '2026-06-12 07:35:01', '2026-06-12 07:35:01'),
	(4, 'kepengurusan', 'Kepengurusan', 'Struktur Organisasi', 'Kepengurusan Masjid', 'Data pengurus aktif yang dikelola langsung dari portal admin.', 'slate', NULL, NULL, '2026-06-12 07:35:01', '2026-06-12 07:35:01'),
	(5, 'sahabat-doa', 'Sahabat Doa', 'Layanan Jamaah', 'Sahabat Doa Digital', 'Wadah bagi para jamaah untuk saling mendoakan dan menguatkan.', 'emerald', NULL, NULL, '2026-06-12 07:35:01', '2026-06-12 07:35:01'),
	(6, 'lost-found', 'Lost & Found', 'Layanan Jamaah', 'Lost & Found Digital', 'Layanan pelaporan dan pencarian barang hilang atau tercecer di area masjid.', 'amber', NULL, NULL, '2026-06-12 07:35:01', '2026-06-12 07:35:01'),
	(7, 'booking-aula', 'Booking Aula', 'Layanan Jamaah', 'Booking Aula Masjid', 'Fasilitas aula serbaguna untuk kegiatan pernikahan, seminar, dan acara sosial kemasyarakatan.', 'primary', NULL, NULL, '2026-06-12 07:35:01', '2026-06-12 07:35:01'),
	(8, 'ziswaf', 'ZISWAF', 'Ekosistem Keuangan Umat', 'Layanan ZISWAF', 'Penyaluran Zakat, Infaq, Sedekah, dan Wakaf secara amanah, transparan, dan profesional.', 'emerald', NULL, NULL, '2026-06-12 07:35:01', '2026-06-12 07:35:01');

CREATE TABLE IF NOT EXISTS `sahabat_doas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `prayer_request` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sahabat_doas_user_id_foreign` (`user_id`),
  CONSTRAINT `sahabat_doas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `sahabat_doas`;
INSERT INTO `sahabat_doas` (`id`, `name`, `prayer_request`, `status`, `created_at`, `updated_at`, `user_id`) VALUES
	(2, 'Budi', 'Mau ke makkah', 'approved', '2026-06-11 08:55:48', '2026-06-11 08:58:08', NULL),
	(3, 'Rudi', 'Mau beli truck', 'approved', '2026-06-11 09:18:29', '2026-06-11 09:20:59', NULL);

CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `sessions`;
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('7kQ5MBCdFcXj9WcamABx3YBfTogaDRB2EKV232Ss', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', 'eyJfdG9rZW4iOiJXb2N1SG9ET00zSEpFY2pBcjJCTTc2YU1CR2FIQlR2a2RzMDRNemlEIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9rZWdpYXRhbiIsInJvdXRlIjoicHVibGljLmtlZ2lhdGFuIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1781270069),
	('aB1nY53sZKiYZJzuboVBYFz5KultPkcsukoWnRbt', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; id-ID) WindowsPowerShell/5.1.26100.8115', 'eyJfdG9rZW4iOiI2RVNpWVZFY283Z1psWXQ2a2NlR0pJeW03VUhCT2E2RDhFQ3ZkNVl4IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9kb2t1bWVudGFzaSIsInJvdXRlIjoicHVibGljLmRva3VtZW50YXNpIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1781272189),
	('eofJrmkR801X1wuM4SA8t0obPbXr1JUFjzOkViBL', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; id-ID) WindowsPowerShell/5.1.26100.8115', 'eyJfdG9rZW4iOiJSYlF3TXoyNDhtdlZydkJZWEFHQ09JekpHaXl6TWx5TlBuNmlXc1RjIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC96aXN3YWYifSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvemlzd2FmIiwicm91dGUiOiJhZG1pbi56aXN3YWYuaW5kZXgifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1781272188),
	('MUW3qWUBlLXzSMr4y5VaT2fE7Dlf31wtm8fFnSv3', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.124.2 Chrome/148.0.7778.97 Electron/42.2.0 Safari/537.36', 'eyJfdG9rZW4iOiJqa3d1RW90ZnpUcHM0ZEdzM0lsNTB6bnk5NENodnhhVkVKbnJZMGRiIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJwdWJsaWMuYmVyYW5kYSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1781270465),
	('wQVSG2X4t75MapsYthHoiUv1byCe27sNSU5VC2Rc', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; id-ID) WindowsPowerShell/5.1.26100.8115', 'eyJfdG9rZW4iOiJReTNpMkE2UTF4N1lod1B0b0dpQnNXMlQwSTIxaGtXTmlvWXNYeDl6IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9kb2t1bWVudGFzaSIsInJvdXRlIjoicHVibGljLmRva3VtZW50YXNpIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1781272188),
	('zuUnF47x4Lm435ZlJ5GUMJVxd9fLs8RmFgVf9uB6', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0', 'eyJfdG9rZW4iOiJiUzVmNTRLdXFJMzhEcUJCb0xZRFhrQ3dpQkhxVW9tclgyS2cxMEdXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvZGFzaGJvYXJkIiwicm91dGUiOiJhZG1pbi5kYXNoYm9hcmQifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MX0=', 1781277275);

CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `users`;
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `is_admin`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Admin', 'admin', NULL, '$2y$12$LuVDNEH3fg/6CFW/mvMY6OW851fgFXKEAwZV/ngWRS.fnNP2lyOsC', 1, NULL, '2026-06-11 06:51:53', '2026-06-11 07:23:15');

CREATE TABLE IF NOT EXISTS `ziswafs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('zakat_fitrah','zakat_mal','infaq','wakaf') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `proof_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','verified','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ziswafs_user_id_foreign` (`user_id`),
  CONSTRAINT `ziswafs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `ziswafs`;
INSERT INTO `ziswafs` (`id`, `name`, `phone`, `category`, `amount`, `message`, `proof_path`, `status`, `created_at`, `updated_at`, `user_id`) VALUES
	(1, 'Bapak Ahmad', '081234567890', 'zakat_fitrah', 500000.00, 'Semoga diterima', 'uploads/zakats/bapak_ahmad.jpg', 'verified', '2026-06-08 08:28:42', '2026-06-12 06:41:11', NULL),
	(2, 'Ibu Siti', '082345678901', 'infaq', 250000.00, 'Berbagi untuk program sosial', 'uploads/infaq/ibu_siti.png', 'verified', '2026-06-08 08:28:42', '2026-06-08 08:28:42', NULL),
	(3, 'Ahmad', '0813444522', 'zakat_fitrah', 1000000.00, NULL, 'ziswaf_proofs/pksChPQY2BXFn2txmrraz8yqvHfcVWZGbwoEUfmx.jpg', 'verified', '2026-06-12 07:12:00', '2026-06-12 07:12:00', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
masjid_albakrie