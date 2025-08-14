-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for laravel
CREATE DATABASE IF NOT EXISTS `laravel` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `laravel`;

-- Dumping structure for table laravel.banner
CREATE TABLE IF NOT EXISTS `banner` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` enum('slideshow','ads') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'slideshow',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int unsigned NOT NULL,
  `created_by` int unsigned NOT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.banner: ~3 rows (approximately)
REPLACE INTO `banner` (`id`, `name`, `link`, `image`, `position`, `description`, `sort_order`, `created_by`, `updated_by`, `created_at`, `updated_at`, `status`, `deleted_at`) VALUES
	(1, 'Slider show update 2', 'slider-show-1-update', 'ban1.webp', 'slideshow', 'Mo ta update', 1, 1, 1, '2024-12-29 02:47:43', '2024-12-29 04:13:58', 1, NULL),
	(2, 'Slider show', 'slider-show-2', 'ban2.webp', 'slideshow', 'Mo ta', 1, 1, NULL, '2024-12-29 02:47:43', NULL, 1, NULL),
	(3, 'Slider show', 'slider-show-3', 'ban3.webp', 'slideshow', 'Mo ta', 1, 1, NULL, '2024-12-29 02:47:43', NULL, 1, NULL);

-- Dumping structure for table laravel.brands
CREATE TABLE IF NOT EXISTS `brands` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int unsigned NOT NULL,
  `created_by` int unsigned NOT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.brands: ~3 rows (approximately)
REPLACE INTO `brands` (`id`, `name`, `slug`, `image`, `description`, `sort_order`, `created_by`, `updated_by`, `created_at`, `updated_at`, `status`, `deleted_at`) VALUES
	(1, 'JomaLone', 'jo-ma-lone', 'brand-1.jpg', 'Description for Brand 1', 1, 1, NULL, '2024-12-29 02:47:43', '2024-12-29 02:47:58', 1, NULL),
	(2, 'Repllica', 'rep-lica', 'brand-2.jpg', 'Description for Brand 2', 1, 1, NULL, '2024-12-29 02:47:43', NULL, 1, NULL),
	(3, 'Creed', 'creed-adventus', 'brand-3.jpg', 'Description for Brand 3', 1, 1, NULL, '2024-12-29 02:47:43', NULL, 1, NULL);

-- Dumping structure for table laravel.categories
CREATE TABLE IF NOT EXISTS `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` int unsigned NOT NULL,
  `sort_order` int unsigned NOT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int unsigned NOT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.categories: ~3 rows (approximately)
REPLACE INTO `categories` (`id`, `name`, `slug`, `parent_id`, `sort_order`, `image`, `description`, `created_by`, `updated_by`, `created_at`, `updated_at`, `status`, `deleted_at`) VALUES
	(1, 'Hạt giống rau củ', 'hat-giong-rau', 0, 1, 'salan.jpg', 'Description for Category 1', 1, NULL, '2024-12-29 02:47:43', NULL, 1, NULL),
	(2, 'Hạt giống hoa,quả', 'hat-giong-hoa-qua', 0, 1, 'tomato.webp', 'Description for Category 2', 1, NULL, '2024-12-29 02:47:43', NULL, 1, NULL),
	(3, 'Dụng cụ làm vườn', 'dung-cu-lam-vuon', 1, 1, 'xeng.jpg', 'Description for Category 3', 1, NULL, '2024-12-29 02:47:43', NULL, 1, NULL);

-- Dumping structure for table laravel.contact
CREATE TABLE IF NOT EXISTS `contact` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reply_id` int unsigned NOT NULL,
  `user_id` int unsigned NOT NULL,
  `created_by` int unsigned NOT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.contact: ~0 rows (approximately)
REPLACE INTO `contact` (`id`, `name`, `email`, `phone`, `title`, `content`, `reply_id`, `user_id`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`, `status`) VALUES
	(1, 'John Doe update 2', 'john.doe@example.com', '123456789', 'Inquiry about product', 'Can you provide more details about product X?', 0, 1, 1, 1, '2024-12-29 02:47:43', '2024-12-29 04:14:09', NULL, 2);

-- Dumping structure for table laravel.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table laravel.menu
CREATE TABLE IF NOT EXISTS `menu` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` enum('mainmenu','footermenu') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'mainmenu',
  `table_id` int unsigned DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `parent_id` int unsigned NOT NULL DEFAULT '0',
  `created_by` int unsigned NOT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.menu: ~8 rows (approximately)
REPLACE INTO `menu` (`id`, `name`, `link`, `type`, `position`, `table_id`, `sort_order`, `parent_id`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`, `status`) VALUES
	(1, 'Trang chủ', '/', 'internal', 'mainmenu', NULL, 1, 0, 1, 1, '2024-12-29 02:47:43', '2024-12-31 03:54:02', NULL, 1),
	(2, 'Giới thiệu', '/gioi-thieu', 'internal', 'mainmenu', NULL, 1, 0, 1, 1, '2024-12-29 02:47:43', NULL, NULL, 1),
	(3, 'Tất cả hạt giống', '/tat-ca-hat-giong', 'internal', 'mainmenu', NULL, 1, 0, 1, NULL, '2024-12-29 02:47:43', NULL, NULL, 1),
	(4, 'Hạt giống rau', '/danh-muc/hat-giong-rau', 'internal', 'mainmenu', NULL, 1, 0, 1, NULL, '2024-12-29 02:47:43', NULL, NULL, 1),
	(12, 'Hạt giống hoa và quả', '/danh-muc/hat-giong-hoa-qua', 'internal', 'mainmenu', NULL, 1, 0, 1, NULL, '2024-12-29 02:47:43', NULL, NULL, 1),
	(14, 'Dụng cụ làm vườn', '/danh-muc/dung-cu-lam-vuon', 'internal', 'footermenu', NULL, 1, 0, 1, NULL, '2024-12-29 02:47:43', NULL, NULL, 1),
	(15, 'Hướng dẫn trồng', '/huong-dan-trong-hat-giong', 'internal', 'mainmenu', NULL, 0, 0, 1, NULL, '2024-12-29 02:47:43', NULL, NULL, 1),
	(18, 'Bài Viết\r\n', '/tat-ca-bai-viet', 'internal', 'mainmenu', NULL, 1, 0, 1, NULL, '2024-12-29 02:47:43', NULL, NULL, 1);

-- Dumping structure for table laravel.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.migrations: ~14 rows (approximately)
REPLACE INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2014_10_12_100000_create_password_resets_table', 1),
	(2, '2019_08_19_000000_create_failed_jobs_table', 1),
	(3, '2019_12_14_000001_create_personal_access_tokens_table', 1),
	(4, '2024_12_10_103751_create_contact_table', 1),
	(5, '2024_12_10_103801_create_menu_table', 1),
	(6, '2024_12_10_103819_create_order_table', 1),
	(7, '2024_12_10_103835_create_orderdetail_table', 1),
	(8, '2024_12_10_103845_create_post_table', 1),
	(9, '2024_12_10_103903_create_topic_table', 1),
	(10, '2024_12_17_111630_create_banner_table', 1),
	(11, '2024_12_29_081626_create_users_table', 1),
	(12, '2024_12_29_090518_create_products_table', 1),
	(13, '2024_12_29_093832_create_categories_table', 1),
	(14, '2024_12_29_094018_create_brands_table', 1);

-- Dumping structure for table laravel.order
CREATE TABLE IF NOT EXISTS `order` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int unsigned DEFAULT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.order: ~8 rows (approximately)
REPLACE INTO `order` (`id`, `user_id`, `name`, `email`, `phone`, `note`, `address`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`, `status`) VALUES
	(20, 15, 'Minh Phúc', 'pt2004@gmail.com', '0984474998', 'Nuoc hoa Jomalone Star Magonila 100ML nha', 'Default Address12', 1, NULL, '2025-06-04 19:48:35', '2025-06-05 04:07:20', '2025-06-05 04:07:20', 7),
	(21, 15, 'Minh Phúc', 'pt2004@gmail.com', '0984474998', 'Nuoc hoa Creed Original Vetiver 50ML nha', 'Default Address12', 1, NULL, '2025-06-04 20:59:17', '2025-06-05 04:08:34', '2025-06-05 04:08:34', 5),
	(22, 15, 'Minh Phúc', 'pt2004@gmail.com', '0984474998', 'tttttt', 'Default Address12', 1, 19, '2025-06-04 22:32:28', '2025-06-05 04:08:31', '2025-06-05 04:08:31', 5),
	(23, 15, 'Minh Phúc', 'pt2004@gmail.com', '0984474998', 'tttt', 'Default Address12', 1, 19, '2025-06-05 01:42:46', '2025-06-05 04:08:29', '2025-06-05 04:08:29', 5),
	(24, 20, NULL, 'pt2004@gmail.com', '0865109547', 'ttttttttttt', 'HCM', 1, 19, '2025-06-05 03:59:48', '2025-06-18 01:14:29', NULL, 5),
	(25, 20, NULL, 'pt2004@gmail.com', '0865109547', 'Thanh toán khi nhận hàng (COD)', 'HCM', 1, 19, '2025-06-05 04:02:42', '2025-06-10 20:28:08', '2025-06-10 20:28:08', 7),
	(26, 20, NULL, 'pt2004@gmail.com', '0865109547', 'Thanh toán khi nhận hàng (COD)', 'HCM', 1, 19, '2025-06-10 20:25:09', '2025-06-10 20:26:31', '2025-06-10 20:26:31', 5),
	(27, 18, NULL, 'minhphuc2004@gmail.com', '0984474998', 'Thanh toán khi nhận hàng (COD)', 'TPHCM', 1, 19, '2025-06-10 20:29:14', '2025-06-10 20:29:45', '2025-06-10 20:29:45', 5),
	(28, 18, NULL, 'minhphuc2004@gmail.com', '0984474998', 'đg', 'TPHCM', 1, 19, '2025-06-18 00:50:46', '2025-06-18 00:55:44', '2025-06-18 00:55:44', 5);

-- Dumping structure for table laravel.orderdetail
CREATE TABLE IF NOT EXISTS `orderdetail` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `qty` int unsigned NOT NULL,
  `price` double NOT NULL,
  `discount` double NOT NULL,
  `amount` double NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.orderdetail: ~9 rows (approximately)
REPLACE INTO `orderdetail` (`id`, `order_id`, `product_id`, `qty`, `price`, `discount`, `amount`, `deleted_at`) VALUES
	(19, 20, 4, 1, 4339, 0, 4339, NULL),
	(20, 20, 9, 1, 9277, 0, 9277, NULL),
	(21, 20, 12, 1, 433, 0, 433, NULL),
	(22, 21, 12, 1, 433, 0, 433, NULL),
	(23, 21, 13, 1, 760, 0, 760, NULL),
	(24, 22, 13, 1, 760, 0, 760, NULL),
	(25, 23, 5, 1, 7697, 0, 7697, NULL),
	(26, 23, 12, 2, 50000, 0, 100000, NULL),
	(27, 23, 8, 1, 63000, 0, 63000, NULL),
	(28, 24, 3, 1, 35000, 0, 35000, NULL),
	(29, 25, 1, 1, 60000, 0, 60000, NULL),
	(30, 26, 2, 2, 60000, 0, 120000, NULL),
	(31, 27, 6, 5, 36000, 0, 180000, NULL),
	(32, 28, 3, 5, 35000, 0, 175000, NULL);

-- Dumping structure for table laravel.password_resets
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.password_resets: ~0 rows (approximately)

-- Dumping structure for table laravel.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.personal_access_tokens: ~0 rows (approximately)

-- Dumping structure for table laravel.post
CREATE TABLE IF NOT EXISTS `post` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `topic_id` int unsigned DEFAULT NULL,
  `title` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `thumbnail` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('post','page') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'post',
  `created_by` int unsigned NOT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.post: ~4 rows (approximately)
REPLACE INTO `post` (`id`, `topic_id`, `title`, `slug`, `content`, `description`, `thumbnail`, `type`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`, `status`) VALUES
	(1, 1, 'Rau Mùi.Một gia vị không thể thiếu trong cuộc sống', 'rau-mui-gia-vi-khong-the-thieu', '🌿 Tác dụng tuyệt vời của rau mùi:\r\nTăng hương vị món ăn\r\n\r\nRau mùi giúp tạo nên mùi thơm đặc trưng, kích thích vị giác, thường dùng để rắc lên canh, phở, gỏi, cháo...\r\n\r\nThanh lọc cơ thể\r\n\r\nChứa nhiều chất chống oxy hóa, giúp loại bỏ độc tố, đặc biệt là kim loại nặng trong gan và máu.\r\n\r\nHỗ trợ tiêu hóa\r\n\r\nKích thích enzyme tiêu hóa, giúp ăn ngon miệng và giảm tình trạng đầy hơi, khó tiêu.\r\n\r\nGiảm viêm và kháng khuẩn\r\n\r\nTinh dầu từ rau mùi có đặc tính kháng khuẩn nhẹ, giúp hỗ trợ điều trị các bệnh viêm nhiễm nhẹ.\r\n\r\nLàm đẹp da\r\n\r\nCó thể dùng nước rau mùi để giảm mụn, làm sáng da tự nhiên nhờ vào tính thanh mát.', 'Rau mùi không chỉ làm dậy mùi món ăn mà còn mang đến nhiều lợi ích tuyệt vời cho sức khỏe và cuộc sống hằng ngày.', '20250605090520.jpg', 'post', 1, 1, '2024-12-29 02:47:43', '2025-06-05 02:05:20', NULL, 1),
	(2, 1, 'Dưa hấu đỏ là món quá của thiên nhiên', 'dua-hau-do-la-mon-qua-thien-nhien', '👉 Dưa hấu đỏ – loại quả mọng nước, có ruột đỏ tươi, vị ngọt thanh và chứa đến 90% là nước – là món quà tuyệt vời mà thiên nhiên ban tặng trong những ngày nắng nóng.\r\n\r\nKhông chỉ giúp giải khát hiệu quả, dưa hấu còn mang lại nhiều lợi ích sức khỏe:\r\n\r\nBổ sung nước: Giúp cơ thể duy trì độ ẩm, đặc biệt trong mùa hè oi bức.\r\n\r\nChống oxy hóa: Nhờ chứa lycopene – một chất chống oxy hóa mạnh giúp bảo vệ tế bào.\r\n\r\nTốt cho tim mạch: Hỗ trợ điều hòa huyết áp và tăng cường sức khỏe tim.\r\n\r\nLàm đẹp da: Hàm lượng vitamin A, C cao giúp da sáng mịn và khỏe mạnh.\r\n\r\nHỗ trợ tiêu hóa: Chất xơ và nước trong dưa giúp hệ tiêu hóa hoạt động tốt hơn.', 'Trái dưa hấu không chỉ ngọt mát giải nhiệt, mà còn là nguồn dinh dưỡng quý giá đến từ thiên nhiên.', '20250605085921.jpg', 'post', 1, 1, '2024-12-29 02:47:43', '2025-06-05 01:59:21', NULL, 1),
	(3, 1, 'Cỏ hương bài không chỉ là một loại cỏ', 'huong-co-huong-bai-co-tac-dung-gi', '🌱 Hương Cỏ – Dịu Dàng và Thanh Khiết\r\nTạo cảm giác mát mẻ, an yên, giúp xua tan áp lực và căng thẳng.\r\n\r\nGợi nhớ về thiên nhiên, đồng quê, tạo không gian thư giãn và lành mạnh.\r\n\r\nĐược sử dụng trong tinh dầu, nước hoa, và liệu pháp hương liệu.\r\n\r\n🌾 Hương Bài (Vetiver) – Ấm Áp và An Toàn\r\nMùi đất, khô ấm, giúp giữ tinh thần vững vàng, ổn định cảm xúc.\r\n\r\nĐược dùng trong nước hoa cao cấp, nhất là mùi nam tính thanh lịch.\r\n\r\nCó tác dụng làm dịu tâm trí, cải thiện giấc ngủ và tăng tập trung.', 'Hương cỏ và hương bài là hai mùi hương tự nhiên mang lại cảm giác thư giãn sâu, giúp cân bằng tinh thần và thanh lọc không gian sống.', '20250605090259.jpg', 'post', 1, 17, '2024-12-29 02:47:43', '2025-06-05 02:59:28', NULL, 1),
	(4, 2, 'Quãng cáo nước hoa Nhà Replica', 'Quang-cao-nha-replica', 'Content for Post 4', 'Description for Post 4', 'thuonghieurep.webp', 'post', 1, NULL, '2024-12-29 02:47:43', '2025-06-05 01:52:57', '2025-06-05 01:52:57', 1);

-- Dumping structure for table laravel.products
CREATE TABLE IF NOT EXISTS `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int unsigned NOT NULL,
  `brand_id` int unsigned NOT NULL,
  `name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price_buy` double NOT NULL,
  `price_sale` double NOT NULL,
  `qty` int unsigned NOT NULL,
  `thumbnail` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int unsigned NOT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL,
  `view_count` int unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.products: ~19 rows (approximately)
REPLACE INTO `products` (`id`, `category_id`, `brand_id`, `name`, `slug`, `content`, `description`, `price_buy`, `price_sale`, `qty`, `thumbnail`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`, `status`, `view_count`) VALUES
	(1, 1, 1, 'Hạt giống Đậu Cove hạt đen', 'dau-co-ve-hat-den', 'Một số thông tin\r\n• Độ sạch (P): ≥ 99%\r\n• Tỷ lệ nảy mầm (G): ≥ 85%\r\n• Độ ẩm (H): ≤ 10%\r\n\r\nĐặc tính giống\r\n• Cây sinh trưởng khỏe. Năng suất cao.\r\n• Trái màu xanh nhạt, suôn, nhẵn.\r\n\r\nHướng dẫn sử dụng\r\n• Trồng quanh năm ở Miền Nam, vụ Thu Đông và Đông Xuân ở miền Trung và miền Bắc.\r\n• Khoảng cách trồng: 1,2m x 0,2 - 0,3m.\r\n• Lượng hạt cần cho 1000 m²: 1,6kg - 1,8kg (mỗi lỗ gieo 2 - 3 hạt).\r\n', 'Một số thông tin\n• Độ sạch (P): ≥ 99%\n• Tỷ lệ nảy mầm (G): ≥ 85%\n• Độ ẩm (H): ≤ 10%\n\nĐặc tính giống\n• Cây sinh trưởng khỏe. Năng suất cao.\n• Trái màu xanh nhạt, suôn, nhẵn.\n\nHướng dẫn sử dụng\n• Trồng quanh năm ở Miền Nam, vụ Thu Đông và Đông Xuân ở miền Trung và miền Bắc.\n• Khoảng cách trồng: 1,2m x 0,2 - 0,3m.\n• Lượng hạt cần cho 1000 m²: 1,6kg - 1,8kg (mỗi lỗ gieo 2 - 3 hạt).\n', 50000, 60000, 78, '20250605080241.webp', 1, 1, '2024-12-29 02:47:43', '2025-06-19 02:12:37', NULL, 1, 3),
	(2, 1, 1, 'Hạt Giống Cà tím dài PN 65', 'hat-giong-ca-tim', 'Hạt giống Cà Tím PN là loại hạt giống sinh trưởng mạnh, kháng bệnh tốt, có thể trồng được quanh năm, dạng trái dài từ 20-25cm, vỏ màu nâu tím và có cơm màu xanh lai.', 'Hương đầu: Hạt phỉ\nHương giữa: Tuyết tùng\nHương cuối: Gỗ sồi', 40000, 60000, 24, '20250605080736.webp', 1, 1, '2024-12-29 02:47:43', '2025-06-16 05:19:22', NULL, 1, 14),
	(3, 1, 3, 'Hạt giống rau muống cao sản PN', 'lion-chanel', 'Rau muống là loại rau dễ ăn và đặc biệt rau muống cạn là loại rau còn chứa nhiều canxi, vitamin và khoáng chất tốt cho sức khỏe, ăn rau muống còn tốt cho người thiếu máu, bị táo bón hay suy nhược thần kinh.Rau muống cũng rất dễ trồng và có thể trồng quanh năm.', 'Hương đầu: Chanh vàng, Cam bergamot\nHương giữa: Labdanum, Hổ phách\nHương cuối: Vanilla, Xạ hương, Hoắc hương, Đàn hương', 20000, 35000, 59, '20250605080855.webp', 1, 1, '2024-12-29 02:47:43', '2025-06-18 00:50:29', NULL, 1, 3),
	(4, 1, 1, 'Hạt giống Tía tô PN 200 FVN', 'hat-giong-tia-to', 'Cây phát triển mạnh, kháng bệnh tốt, lá to, mặt trên xanh, dưới tím, ăn rất thơm và ngon. Hạt giống tía tô có tỉ lệ nảy mầm cao, hạt sinh trưởng khỏe mạnh và phát triển đồng đều.', 'jomalone-star-magonila', 36000, 56000, 38, '20250605080948.webp', 1, 17, '2024-12-29 02:47:43', '2025-06-19 02:09:33', NULL, 1, 9),
	(5, 2, 2, 'Hạt giống Hoa phong lữ thảo đứng', 'hat-giong-phong-lu-thao', 'Hạt giống Hoa Phong Lữ Thảo đứng nhiều màu FVN có màu sắc hoa đa dạng, cây khỏe, phát triển tốt, thích hợp để trồng chậu hoặc thảm. Hoa phù hợp trồng trong điều kiện thời tiết mát, nắng vừa. Chiều cao cây khoảng 30-35cm, nảy mầm sau 4-5 ngày, ra hoa sau 85-90 ngày sau khi gieo.', 'Hương đầu: Aldehydes, Hoa linh lan, Quả lê.\nHương giữa: Hoa hồng, Diên vĩ, Hoa cam.\nHương cuối: Xạ hương trắng, Hạt vông vang, Hoắc hương Indonesia.', 29000, 39000, 64, '20250605081106.webp', 1, 17, '2024-12-29 02:47:43', '2025-06-16 05:19:39', NULL, 1, 9),
	(6, 2, 3, 'Hạt giống hoa Mười Giờ Mỹ FVN', 'hat-giong-muoi-gio', 'Hoa mười giờ là cây thân thảo mọng nước 1 năm, đường kính hoa tầm 2,5 -3cm, đây là loài hoa đẹp dễ trồng, chăm sóc, thân cây mềm mọc sát đất, đỉnh là nững bông hoa cánh mỏng màu sắc đa dạng như : đỏ, hồng, vàng, cam, trắng, hồng tím, ... Ngày nay hoa mười giờ đã được lai tạo thành nhiều giống khác nhau thời gian nở lâu hơn, có hoa cánh đơn và hoa cánh kép.', 'Hương đầu: Rượu Gin, Chanh vàng, Cây thông\nHương giữa: Hoa hồng\nHương cuối: Tuyết tùng, Cây khuynh diệp, Cam', 36000, 0, 88, '20250605081206.webp', 1, 1, '2024-12-29 02:47:43', '2025-06-19 02:15:45', NULL, 1, 11),
	(7, 2, 3, 'Hạt giống hoa vạn thọ vàng lùn PN', 'hat-giong-van-tho', 'Hạt giống hoa vạn thọ sinh trưởng mạnh, cây kháng bệnh tốt, khả năng thích nghi rộng. Cây cao trung bình 35 - 40cm, hoa màu vàng đậm, hoa to và đường kính trung bình 7 - 9 cm.', 'Hương chính: Gỗ đàn hương, Da thuộc, Lá cói, Gỗ tuyết tùng, Hoa Violet, Bạch đậu khấu, Hoa diên vĩ, Nhựa hổ phách.', 45000, 0, 64, '20250605081303.jpg', 1, 1, '2024-12-29 02:47:43', '2025-06-05 02:38:49', NULL, 1, 6),
	(8, 2, 3, 'Hạt giống hoa cát tường FVN', 'mancera-so-blue', 'Hạt giống hoa cát tường sinh trưởng mạnh, cây kháng bệnh tốt, khả năng thích nghi rộng. Cây cao trung bình 35 - 40cm, hoa màu trắng tinh, hoa to và đường kính trung bình 7 - 9 cm.', 'Hương đầu: Quả chanh vàng, Cam Bergamot, Quả quýt hồng, Trái cây, Tiêu\nHương giữa: Hoa hồng Bulgary, Hoa tím, Hương nước biển, Cây hoắc hương\nHương cuối: Hổ phách, Rêu sồi, Xạ hương, Gỗ đàn hương, Hương Vani', 63000, 0, 78, '20250605081418.jpg', 1, 1, '2024-12-29 02:47:43', '2025-06-05 01:14:18', NULL, 1, 0),
	(9, 2, 3, 'Hạt giống hoa cúc giấy PN', 'hat-giong-hoa-cuc-giay', 'Hạt giống hoa cúc giất sinh trưởng mạnh, cây kháng bệnh tốt, khả năng thích nghi rộng. Cây cao trung bình 35 - 40cm, hoa màu trắng đậm, hoa to và đường kính trung bình 7 - 9 cm.', 'Hương đầu: Quả dừa, Quả chanh xanh, Cam Bergamot, Quả Quýt Sicily.\nHương giữa: Gừng, Hoa hoàng lan, Hoa nhài Ấn Độ, Hoa dâm bụt.\nHương cuối: Rượu Rum trắng, Đường viên, Xạ hương.', 75000, 0, 48, '20250605081549.jpg', 1, 1, '2024-12-29 02:47:43', '2025-06-05 01:15:49', NULL, 1, 4),
	(10, 2, 3, 'Hạt giống hoa thược dược PN', 'hat-giong-hoa-thuoc-duoc', 'Hạt giống hoa thược dược sinh trưởng mạnh, cây kháng bệnh tốt, khả năng thích nghi rộng. Cây cao trung bình 35 - 40cm, hoa màu vàng,trắng,đỏ đậm, hoa to và đường kính trung bình 7 - 9 cm.', 'Hương đầu: Muối biển\nHương giữa: Cánh hoa mộc lan\nLưu ý cơ sở: Hoa vòi voi', 42000, 0, 89, '20250605081729.jpg', 1, 1, '2024-12-29 02:47:43', '2025-06-05 01:17:29', NULL, 1, 2),
	(12, 2, 2, 'Hạt giống dưa hấu đỏ hạt PN', 'dua-hau-do-hat', 'Hạt giống dưa hóa Red-Orange Flesh PN có khả năng sinh trưởng mạnh, kháng bệnh tốt. Trái dài khoảng 20cm. Thịt cam đỏ rất đẹp, vỏ mỏng, ăn ngon ngọt. Trọng lượng trái 0.8 - 1kg', 'Hương đầu: Tiêu hồng, Hoa cam Neroli, Quả chanh vàng.\r\nHương giữa: Rượu Rum, Cỏ hương bài Java, Lá xô thơm.\r\nHương cuối: Thuốc lá, Vanilla, Nhựa hương Styrax.\r\n', 67000, 0, 64, '20250605081859.jpg', 1, 1, '2024-12-29 02:47:43', '2025-06-05 01:18:59', NULL, 1, 2),
	(13, 2, 3, 'Hạt giống dâu PN', 'hat-giong-dau-pn', 'Hạt giống dâu  PN có khả năng sinh trưởng mạnh, kháng bệnh tốt. Thịt  đỏ rất đẹp, vỏ mỏng, ăn ngon ngọt', 'Hương đầu: Cam Bergamot, Gừng, Quả quýt. Hương giữa: Cỏ hương bài Haiti, Gỗ đàn hương, Hoa diên vĩ. Hương cuối: Xạ hương, Long diên hương.', 77000, 0, 48, '20250605082013.jpg', 1, 1, '2024-12-29 02:47:43', '2025-06-05 01:20:13', NULL, 1, 2),
	(14, 1, 1, 'Hạt giống ớt  Đỏ cay 650 FVN', 'hat-giong-ot', 'Một loại ớt ăn nhẹ năng suất cao mà bạn có thể gieo trực tiếp!', 'Một loại ớt ăn nhẹ năng suất cao mà bạn có thể gieo trực tiếp!', 36000, 0, 50, '20250605082256.webp', 1, 17, '2025-06-05 01:22:56', '2025-06-05 02:51:08', NULL, 1, 1),
	(15, 1, 1, 'Hạt giống cà chua', 'hat-giong-ca-chua', 'Cây sinh trưởng hữu hạn, kháng bệnh héo rũ xanh rất cao. Trái tròn dẹp, nặng 120 -140g, vai xanh đậm, trái đỏ đẹp, thịt dày, cứng, vận chuyển xa tốt. Cây cho nhiều chùm, mỗi chùm 5 - 6 trái.', 'Cây sinh trưởng hữu hạn, kháng bệnh héo rũ xanh rất cao. Trái tròn dẹp, nặng 120 -140g, vai xanh đậm, trái đỏ đẹp, thịt dày, cứng, vận chuyển xa tốt. Cây cho nhiều chùm, mỗi chùm 5 - 6 trái.', 69000, 0, 55, '20250605082431.webp', 1, NULL, '2025-06-05 01:24:31', '2025-06-05 01:24:31', NULL, 1, 1),
	(16, 1, 1, 'Hạt giống cà tim LÙN PN 65', 'hat-giong-ca-tim-tim', 'Hạt giống Cà Tím PN là loại hạt giống sinh trưởng mạnh, kháng bệnh tốt, có thể trồng được quanh năm, vỏ màu nâu tím và có cơm màu xanh lai.', 'Hạt giống Cà Tím PN là loại hạt giống sinh trưởng mạnh, kháng bệnh tốt, có thể trồng được quanh năm, vỏ màu nâu tím và có cơm màu xanh lai.', 42000, 0, 55, '20250605082606.webp', 1, 17, '2025-06-05 01:26:06', '2025-06-05 02:51:36', NULL, 1, 1),
	(17, 3, 1, 'Bình Xịt Tưới Cây Tr-750ml', 'binh-xit-tuoi-cay', 'Bình xịt 750 ml tiện dụng khi dùng, xịt thuốc, phun sương lên hoa lan, phun tưới lên các chậu cây nhỏ và bình thường dùng nhiều trong gia đình để xịt ướt quần áo khi ủi và nhiều cách dùng khác tùy vào mục đích sử dụng', 'Bình xịt 750 ml tiện dụng khi dùng, xịt thuốc, phun sương lên hoa lan, phun tưới lên các chậu cây nhỏ và bình thường dùng nhiều trong gia đình để xịt ướt quần áo khi ủi và nhiều cách dùng khác tùy vào mục đích sử dụng', 90000, 0, 50, '20250605083259.jpg', 1, 1, '2025-06-05 01:27:09', '2025-06-16 05:19:46', NULL, 1, 2),
	(18, 3, 1, 'Kéo Tỉa Cành Lưỡi Cong', 'keo-cat-tia-cua-canh', 'Kéo tỉa cành lưỡi inox Asaki AK-8638 được trang bị lưỡi dao sắc bén, được gia công rất tỉ mỉ từ những người thợ rèn lành nghề nhất.', 'éo tỉa cành lưỡi inox Asaki AK-8638 được trang bị lưỡi dao sắc bén, được gia công rất tỉ mỉ từ những người thợ rèn lành nghề nhất.', 77000, 0, 77, '20250605082805.jpg', 1, 17, '2025-06-05 01:28:05', '2025-06-05 02:48:28', NULL, 1, 1),
	(19, 3, 1, 'Bộ 3 Dụng Cụ Làm Vườn (Chỉ, Xẻng, Cào)', 'bo-3-dung-cu-chi-xeng-cao', 'Chức năng & công dụng: Bộ 03 dụng cụ làm vườn dùng để xới đất để tạo độ thoáng khí cho đất trồng, xới rãnh, làm tơi đất và để xúc hoặc bổ sung phân bón khi cần cho cây trồng tại các vườn rau tại nhà.', 'Chức năng & công dụng: Bộ 03 dụng cụ làm vườn dùng để xới đất để tạo độ thoáng khí cho đất trồng, xới rãnh, làm tơi đất và để xúc hoặc bổ sung phân bón khi cần cho cây trồng tại các vườn rau tại nhà.', 120000, 0, 42, '20250605082905.jpg', 1, NULL, '2025-06-05 01:29:05', '2025-06-05 02:46:33', NULL, 1, 7),
	(20, 3, 2, 'Cưa Cành Asaki Có Vỏ Bọc AK-8803', 'cua-canh-asako', 'Cưa cắt cành Asaki AK-8802 có lưỡi cưa làm từ chất liệu thép siêu cứng chắc, có độ bền, chịu được lực cao. Sản phẩm rất bền bỉ tạo sự chắc chắn, tránh cong vênh.', 'Cưa cắt cành Asaki AK-8802 có lưỡi cưa làm từ chất liệu thép siêu cứng chắc, có độ bền, chịu được lực cao. Sản phẩm rất bền bỉ tạo sự chắc chắn, tránh cong vênh.', 100000, 0, 55, '20250605082957.jpg', 1, 19, '2025-06-05 01:29:57', '2025-06-12 01:43:13', NULL, 1, 1);

-- Dumping structure for table laravel.topic
CREATE TABLE IF NOT EXISTS `topic` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int unsigned NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int unsigned NOT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.topic: ~2 rows (approximately)
REPLACE INTO `topic` (`id`, `name`, `slug`, `sort_order`, `description`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`, `status`) VALUES
	(1, 'Bài viết', 'bai-viet', 1, 'Description for Topic 1', 1, 1, '2024-12-29 02:47:43', '2024-12-29 04:03:23', NULL, 1),
	(2, 'Hướng dẫn', 'huong-dan', 1, 'Description for Topic 2', 1, NULL, '2024-12-29 02:47:43', NULL, NULL, 1);

-- Dumping structure for table laravel.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fullname` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thumbnail` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `roles` enum('admin','customer') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'customer',
  `created_by` int unsigned DEFAULT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `status` int unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table laravel.users: ~2 rows (approximately)
REPLACE INTO `users` (`id`, `username`, `password`, `fullname`, `gender`, `thumbnail`, `email`, `phone`, `address`, `roles`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`, `status`) VALUES
	(18, 'minhphuc2004@gmail.com', '$2y$10$xdOWxCDHkQGhgMqQ9VK4Zu6kaaDQK/sjxgtUyuQcg5M0AMh/xnJwy', NULL, NULL, '20250605100202.jpg', 'minhphuc2004@gmail.com', '0984474998', 'TPHCM', 'customer', 1, NULL, '2025-06-05 03:02:02', '2025-06-05 03:02:02', NULL, 1),
	(19, 'minhphucadmin@gmail.com', '$2y$10$SffV0C5nX8RSwFT0ORQD6ezcxOZPE7Sprfr.E.kjrN98k0cgg0Jge', NULL, NULL, '20250605100226.jpg', 'minhphucadmin@gmail.com', '0984474998', 'TpHCM', 'admin', 1, NULL, '2025-06-05 03:02:26', '2025-06-05 03:02:26', NULL, 1),
	(20, 'pt2004@gmail.com', '$2y$10$nQ.arbBPDOIECLQhY0Eu/e7dPci7YuHjs3LbwcAXk8zR/MaZ4Ody2', NULL, NULL, '20250605105827.png', 'pt2004@gmail.com', '0865109547', 'HCM', 'customer', 1, NULL, '2025-06-05 03:58:27', '2025-06-05 03:58:27', NULL, 1);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
