-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.6 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for burjo_tama
CREATE DATABASE IF NOT EXISTS `burjo_tama` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `burjo_tama`;

-- Dumping structure for table burjo_tama.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.cache: ~0 rows (approximately)
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('laravel-cache-boost.roster.scan', 'a:2:{s:6:"roster";O:21:"Laravel\\Roster\\Roster":3:{s:13:"\0*\0approaches";O:29:"Illuminate\\Support\\Collection":2:{s:8:"\0*\0items";a:0:{}s:28:"\0*\0escapeWhenCastingToString";b:0;}s:11:"\0*\0packages";O:32:"Laravel\\Roster\\PackageCollection":2:{s:8:"\0*\0items";a:8:{i:0;O:22:"Laravel\\Roster\\Package":6:{s:9:"\0*\0direct";b:1;s:13:"\0*\0constraint";s:1:"*";s:10:"\0*\0package";E:36:"Laravel\\Roster\\Enums\\Packages:BREEZE";s:14:"\0*\0packageName";s:14:"laravel/breeze";s:10:"\0*\0version";s:5:"2.3.8";s:6:"\0*\0dev";b:0;}i:1;O:22:"Laravel\\Roster\\Package":6:{s:9:"\0*\0direct";b:1;s:13:"\0*\0constraint";s:5:"^12.0";s:10:"\0*\0package";E:37:"Laravel\\Roster\\Enums\\Packages:LARAVEL";s:14:"\0*\0packageName";s:17:"laravel/framework";s:10:"\0*\0version";s:7:"12.40.2";s:6:"\0*\0dev";b:0;}i:2;O:22:"Laravel\\Roster\\Package":6:{s:9:"\0*\0direct";b:0;s:13:"\0*\0constraint";s:6:"v0.3.8";s:10:"\0*\0package";E:37:"Laravel\\Roster\\Enums\\Packages:PROMPTS";s:14:"\0*\0packageName";s:15:"laravel/prompts";s:10:"\0*\0version";s:5:"0.3.8";s:6:"\0*\0dev";b:0;}i:3;O:22:"Laravel\\Roster\\Package":6:{s:9:"\0*\0direct";b:0;s:13:"\0*\0constraint";s:6:"v0.3.4";s:10:"\0*\0package";E:33:"Laravel\\Roster\\Enums\\Packages:MCP";s:14:"\0*\0packageName";s:11:"laravel/mcp";s:10:"\0*\0version";s:5:"0.3.4";s:6:"\0*\0dev";b:1;}i:4;O:22:"Laravel\\Roster\\Package":6:{s:9:"\0*\0direct";b:1;s:13:"\0*\0constraint";s:5:"^1.24";s:10:"\0*\0package";E:34:"Laravel\\Roster\\Enums\\Packages:PINT";s:14:"\0*\0packageName";s:12:"laravel/pint";s:10:"\0*\0version";s:6:"1.26.0";s:6:"\0*\0dev";b:1;}i:5;O:22:"Laravel\\Roster\\Package":6:{s:9:"\0*\0direct";b:1;s:13:"\0*\0constraint";s:5:"^1.41";s:10:"\0*\0package";E:34:"Laravel\\Roster\\Enums\\Packages:SAIL";s:14:"\0*\0packageName";s:12:"laravel/sail";s:10:"\0*\0version";s:6:"1.48.1";s:6:"\0*\0dev";b:1;}i:6;O:22:"Laravel\\Roster\\Package":6:{s:9:"\0*\0direct";b:1;s:13:"\0*\0constraint";s:7:"^11.5.3";s:10:"\0*\0package";E:37:"Laravel\\Roster\\Enums\\Packages:PHPUNIT";s:14:"\0*\0packageName";s:15:"phpunit/phpunit";s:10:"\0*\0version";s:7:"11.5.44";s:6:"\0*\0dev";b:1;}i:7;O:22:"Laravel\\Roster\\Package":6:{s:9:"\0*\0direct";b:0;s:13:"\0*\0constraint";s:0:"";s:10:"\0*\0package";E:41:"Laravel\\Roster\\Enums\\Packages:TAILWINDCSS";s:14:"\0*\0packageName";s:11:"tailwindcss";s:10:"\0*\0version";s:6:"4.1.17";s:6:"\0*\0dev";b:1;}}s:28:"\0*\0escapeWhenCastingToString";b:0;}s:21:"\0*\0nodePackageManager";E:43:"Laravel\\Roster\\Enums\\NodePackageManager:NPM";}s:9:"timestamp";i:1764601862;}', 1764688262);

-- Dumping structure for table burjo_tama.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.cache_locks: ~0 rows (approximately)

-- Dumping structure for table burjo_tama.daily_finance
CREATE TABLE IF NOT EXISTS `daily_finance` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `hpp` decimal(15,2) NOT NULL,
  `omzet` decimal(15,2) NOT NULL,
  `profit` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.daily_finance: ~0 rows (approximately)
INSERT INTO `daily_finance` (`id`, `date`, `hpp`, `omzet`, `profit`, `created_at`, `updated_at`) VALUES
	(2, '2025-12-02', 900000.00, 1350000.00, 450000.00, '2025-12-01 08:00:39', '2025-12-01 08:00:39'),
	(3, '2025-12-03', 800000.00, 1100000.00, 300000.00, '2025-12-01 08:01:53', '2025-12-01 08:01:53'),
	(4, '2025-12-04', 1100000.00, 1600000.00, 500000.00, '2025-12-01 08:21:46', '2025-12-01 08:21:46'),
	(5, '2025-12-01', 850000.00, 1200000.00, 350000.00, '2025-12-01 08:29:32', '2025-12-01 08:29:32'),
	(6, '2025-12-05', 950000.00, 1400000.00, 450000.00, '2025-12-01 08:30:00', '2025-12-01 08:30:00');

-- Dumping structure for table burjo_tama.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table burjo_tama.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.jobs: ~0 rows (approximately)

-- Dumping structure for table burjo_tama.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.job_batches: ~0 rows (approximately)

-- Dumping structure for table burjo_tama.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.migrations: ~0 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_12_01_140750_create_daily_finance_table', 2);

-- Dumping structure for table burjo_tama.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table burjo_tama.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.sessions: ~0 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('d5mSDkQbX7MCwHPMpuLG0Cwc31bXaeIDXL7Aw55S', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicUdnWGpLWGNkVWZGaHlFRTFUaGFFMEttdHNtV2tDbjJMMGZaUHBFcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly9sb2NhbGhvc3QvcnBsL3B1YmxpYyI7czo1OiJyb3V0ZSI7czo5OiJkYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1764601124),
	('Dw1cFZP8ysoyejYGnK09ISf2n7IdunAe2Ozy1eXg', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiaHNUVWZVV1BoSW5WOWQ2UHFMdmVvT0oyWkdzUE1EeG5TU1Fvc1Q1VSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo5OiJkYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjc6InVzZXJfaWQiO2k6MjtzOjg6InVzZXJuYW1lIjtzOjExOiJBZG1pbiBCdXJqbyI7fQ==', 1764604248);

-- Dumping structure for table burjo_tama.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table burjo_tama.users: ~0 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'admin', 'ardhank08@gmail.com', NULL, '$2y$12$oMG8VFyfANnyiPDcFKwzeuj5yoE5jn07dxWqhf.b2U3LjBnDtRIqe', NULL, '2025-12-01 08:44:40', '2025-12-01 08:44:40'),
	(2, 'Admin Burjo', 'admin@burjo.com', NULL, '$2y$12$KnH7/Sig/acVBS9SaRrS9.sLqTyh4Qos7ddYIH.vFjZlldULcaQYu', NULL, '2025-12-01 08:50:21', '2025-12-01 08:50:21');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
