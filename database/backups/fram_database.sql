-- MySQL dump
-- Database: farmer_db
-- Generated on: 2026-02-05 03:24:13
-- UTF-8 Encoding for Arabic support

SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;


-- Table: bids
DROP TABLE IF EXISTS `bids`;

CREATE TABLE `bids` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `buyer_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `is_winner` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bids_buyer_id_foreign` (`buyer_id`),
  KEY `bids_product_id_foreign` (`product_id`),
  CONSTRAINT `bids_buyer_id_foreign` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bids_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `bids`
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('1', '10', '15', '5000.00', '0', '2025-12-28 08:35:43', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('2', '7', '15', '5500.00', '0', '2025-12-28 08:36:13', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('3', '10', '15', '8000.00', '0', '2025-12-28 08:36:31', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('4', '7', '15', '10000.00', '0', '2025-12-28 08:37:02', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('5', '10', '15', '20000.00', '0', '2025-12-28 08:37:21', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('6', '7', '15', '25000.00', '0', '2025-12-28 08:38:04', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('7', '10', '15', '30000.00', '0', '2025-12-28 08:38:30', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('8', '7', '15', '40000.00', '0', '2025-12-28 08:38:45', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('9', '10', '15', '43000.00', '0', '2025-12-28 08:39:02', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('10', '7', '15', '50000.00', '1', '2025-12-28 08:39:21', '2025-12-28 08:45:28');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('11', '7', '12', '750000.00', '0', '2026-01-03 13:06:49', '2026-01-03 13:06:49');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('12', '10', '12', '790000.00', '0', '2026-01-03 13:07:08', '2026-01-03 13:07:08');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('13', '7', '12', '800000.00', '0', '2026-01-03 13:07:45', '2026-01-03 13:07:45');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('14', '10', '12', '890000.00', '0', '2026-01-03 13:07:59', '2026-01-03 13:07:59');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('15', '7', '12', '910000.00', '0', '2026-01-03 13:08:21', '2026-01-03 13:08:21');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('16', '10', '12', '990000.00', '0', '2026-01-03 13:08:42', '2026-01-03 13:08:42');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('17', '10', '12', '1000000.00', '0', '2026-01-03 13:09:40', '2026-01-03 13:09:40');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('18', '10', '12', '10000000.00', '1', '2026-01-03 13:10:30', '2026-01-06 21:52:14');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('19', '7', '7', '100.00', '0', '2026-01-06 21:41:47', '2026-01-06 21:41:47');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('20', '10', '7', '150.00', '0', '2026-01-06 21:42:09', '2026-01-06 21:42:09');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('21', '17', '7', '200.00', '0', '2026-01-06 21:42:23', '2026-01-06 21:42:23');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('22', '7', '7', '250.00', '0', '2026-01-06 21:42:36', '2026-01-06 21:42:36');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('23', '10', '7', '270.00', '0', '2026-01-06 21:42:47', '2026-01-06 21:42:47');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('24', '17', '7', '300.00', '0', '2026-01-06 21:43:02', '2026-01-06 21:43:02');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('25', '7', '7', '320.00', '0', '2026-01-06 21:43:16', '2026-01-06 21:43:16');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('26', '10', '7', '350.00', '0', '2026-01-06 21:43:27', '2026-01-06 21:43:27');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('27', '17', '7', '400.00', '1', '2026-01-06 21:43:40', '2026-01-06 21:52:14');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('28', '17', '11', '810.00', '0', '2026-01-06 23:12:27', '2026-01-06 23:12:27');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('29', '10', '11', '870.00', '0', '2026-01-06 23:12:41', '2026-01-06 23:12:41');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('30', '7', '11', '900.00', '0', '2026-01-06 23:12:57', '2026-01-06 23:12:57');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('31', '17', '11', '910.00', '0', '2026-01-06 23:13:12', '2026-01-06 23:13:12');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('32', '10', '11', '930.00', '0', '2026-01-06 23:13:25', '2026-01-06 23:13:25');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('33', '7', '11', '950.00', '0', '2026-01-06 23:13:40', '2026-01-06 23:13:40');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('34', '17', '11', '970.00', '0', '2026-01-06 23:13:52', '2026-01-06 23:13:52');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('35', '7', '11', '980.00', '0', '2026-01-06 23:14:05', '2026-01-06 23:14:05');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('36', '10', '11', '1000.00', '1', '2026-01-06 23:14:18', '2026-01-06 23:21:12');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('37', '10', '17', '900.00', '0', '2026-01-06 23:16:26', '2026-01-06 23:16:26');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('38', '17', '17', '910.00', '0', '2026-01-06 23:16:40', '2026-01-06 23:16:40');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('39', '7', '17', '920.00', '0', '2026-01-06 23:16:52', '2026-01-06 23:16:52');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('40', '7', '17', '1200.00', '1', '2026-01-06 23:17:03', '2026-01-06 23:26:00');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('41', '10', '19', '600.00', '0', '2026-01-06 23:43:12', '2026-01-06 23:43:12');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('42', '17', '19', '610.00', '0', '2026-01-06 23:43:33', '2026-01-06 23:43:33');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('43', '7', '19', '640.00', '0', '2026-01-06 23:43:48', '2026-01-06 23:43:48');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('44', '10', '19', '680.00', '1', '2026-01-06 23:44:13', '2026-01-06 23:47:00');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('45', '15', '8', '190.00', '0', '2026-02-05 03:16:33', '2026-02-05 03:16:33');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('46', '7', '8', '250.00', '0', '2026-02-05 03:16:54', '2026-02-05 03:16:54');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('47', '10', '8', '350.00', '0', '2026-02-05 03:17:06', '2026-02-05 03:17:06');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('48', '15', '8', '450.00', '0', '2026-02-05 03:17:26', '2026-02-05 03:17:26');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('49', '7', '8', '550.00', '0', '2026-02-05 03:17:39', '2026-02-05 03:17:39');
INSERT INTO `bids` (`id`, `buyer_id`, `product_id`, `amount`, `is_winner`, `created_at`, `updated_at`) VALUES ('50', '10', '8', '900.00', '0', '2026-02-05 03:17:53', '2026-02-05 03:17:53');


-- Table: cache
DROP TABLE IF EXISTS `cache`;

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `cache`
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES ('laravel-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:0:{}s:11:\"permissions\";a:0:{}s:5:\"roles\";a:0:{}}', '1770333958');


-- Table: cache_locks
DROP TABLE IF EXISTS `cache_locks`;

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Table: consultation_requests
DROP TABLE IF EXISTS `consultation_requests`;

CREATE TABLE `consultation_requests` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `farmer_id` bigint(20) unsigned NOT NULL,
  `consultant_id` bigint(20) unsigned DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `consultation_date` date DEFAULT NULL,
  `governorate` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `report` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `land_area` decimal(10,2) DEFAULT NULL,
  `soil_type` varchar(255) DEFAULT NULL,
  `water_type` varchar(255) DEFAULT NULL,
  `suitable_crops` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `crop_type` varchar(255) DEFAULT NULL,
  `crop_quality` varchar(255) DEFAULT NULL,
  `ready_quantity` decimal(10,2) DEFAULT NULL,
  `harvest_date` date DEFAULT NULL,
  `crop_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `consultation_requests_farmer_id_foreign` (`farmer_id`),
  KEY `consultation_requests_consultant_id_foreign` (`consultant_id`),
  CONSTRAINT `consultation_requests_consultant_id_foreign` FOREIGN KEY (`consultant_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `consultation_requests_farmer_id_foreign` FOREIGN KEY (`farmer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `consultation_requests`
INSERT INTO `consultation_requests` (`id`, `farmer_id`, `consultant_id`, `type`, `consultation_date`, `governorate`, `region`, `status`, `details`, `report`, `notes`, `land_area`, `soil_type`, `water_type`, `suitable_crops`, `requirements`, `crop_type`, `crop_quality`, `ready_quantity`, `harvest_date`, `crop_image`, `created_at`, `updated_at`) VALUES ('1', '8', '6', 'agricultural', NULL, NULL, NULL, 'completed', '{\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u0625\\u0644\\u0649 \\u062a\\u062d\\u0644\\u064a\\u0644 \\u0627\\u0644\\u062a\\u0631\\u0628\\u0629 \\u0644\\u0645\\u0632\\u0631\\u0639\\u062a\\u064a \\u0641\\u064a \\u0635\\u0646\\u0639\\u0627\\u0621\"}', 'الأرض تشتي لها مشقاية لذلك اشقي', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-27 23:40:08', '2025-12-27 23:48:35');
INSERT INTO `consultation_requests` (`id`, `farmer_id`, `consultant_id`, `type`, `consultation_date`, `governorate`, `region`, `status`, `details`, `report`, `notes`, `land_area`, `soil_type`, `water_type`, `suitable_crops`, `requirements`, `crop_type`, `crop_quality`, `ready_quantity`, `harvest_date`, `crop_image`, `created_at`, `updated_at`) VALUES ('2', '8', '9', 'agricultural', NULL, NULL, NULL, 'completed', '{\"items\":[\"\\u062a\\u062d\\u0644\\u064a\\u0644 \\u062a\\u0631\\u0628\\u0629\",\"\\u0641\\u062d\\u0635 \\u0645\\u064a\\u0627\\u0647\",\"\\u0627\\u062e\\u062a\\u064a\\u0627\\u0631 \\u0645\\u062d\\u0627\\u0635\\u064a\\u0644\"],\"priority\":\"\\u0639\\u0627\\u0644\\u064a\\u0629\",\"location\":\"\\u0635\\u0646\\u0639\\u0627\\u0621\"}', 'تقرير الاستشارة الزراعية

1. معلومات المزارع:
   - الاسم: زيكو
   - الموقع: تعز - الحوبان
   - رقم الهاتف: 730077739

2. تفاصيل الطلب:
   - نوع الاستشارة: زراعية
   - الخدمات المطلوبة:
     * تحليل تربة
     * فحص مياه
     * اختيار محاصيل
   - الأولوية: عالية
   - الموقع: صنعاء

3. التوصيات:
   - نوع التربة: طينية
   - جودة المياه: جيدة
   - المحاصيل المناسبة: القمح، الذرة، الخضروات

4. الخطوات التالية:
   - تحسين الصرف
   - إضافة سماد عضوي
   - البدء بالزراعة في الموسم القادم', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-27 23:40:59', '2025-12-28 01:17:45');
INSERT INTO `consultation_requests` (`id`, `farmer_id`, `consultant_id`, `type`, `consultation_date`, `governorate`, `region`, `status`, `details`, `report`, `notes`, `land_area`, `soil_type`, `water_type`, `suitable_crops`, `requirements`, `crop_type`, `crop_quality`, `ready_quantity`, `harvest_date`, `crop_image`, `created_at`, `updated_at`) VALUES ('3', '11', '13', 'agricultural', NULL, NULL, NULL, 'completed', '{\"governorate\":\"\\u0635\\u0646\\u0639\\u0627\\u0621\",\"region\":\"\\u0628\\u0646\\u064a \\u0627\\u0644\\u062d\\u0627\\u0631\\u062b\",\"land_area\":\"10 \\u0647\\u0643\\u062a\\u0627\\u0631\",\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u0625\\u0644\\u0649 \\u062a\\u062d\\u0644\\u064a\\u0644 \\u0634\\u0627\\u0645\\u0644 \\u0644\\u0644\\u062a\\u0631\\u0628\\u0629 \\u0642\\u0628\\u0644 \\u0627\\u0644\\u0632\\u0631\\u0627\\u0639\\u0629\"}', 'تقرير الاستشارة الزراعية

1. معلومات المزارع:
   - الاسم: زيكو
   - الموقع: تعز - الحوبان
   - رقم الهاتف: 730077739

2. تفاصيل الطلب:
   - نوع الاستشارة: زراعية
   - الخدمات المطلوبة:
     * تحليل تربة
     * فحص مياه
     * اختيار محاصيل
   - الأولوية: عالية
   - الموقع: صنعاء

3. التوصيات:
   - نوع التربة: طينية
   - جودة المياه: جيدة
   - المحاصيل المناسبة: القمح، الذرة، الخضروات

4. الخطوات التالية:
   - تحسين الصرف
   - إضافة سماد عضوي
   - البدء بالزراعة في الموسم القادم', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-28 01:47:11', '2025-12-28 02:01:22');
INSERT INTO `consultation_requests` (`id`, `farmer_id`, `consultant_id`, `type`, `consultation_date`, `governorate`, `region`, `status`, `details`, `report`, `notes`, `land_area`, `soil_type`, `water_type`, `suitable_crops`, `requirements`, `crop_type`, `crop_quality`, `ready_quantity`, `harvest_date`, `crop_image`, `created_at`, `updated_at`) VALUES ('4', '11', NULL, 'service', NULL, NULL, NULL, 'approved', '{\"services\":[\"soil_analysis\",\"crop_selection\"],\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u062a\\u062d\\u0644\\u064a\\u0644 \\u062a\\u0631\\u0628\\u0629 \\u0648\\u0627\\u062e\\u062a\\u064a\\u0627\\u0631 \\u0645\\u062d\\u0627\\u0635\\u064a\\u0644 \\u0645\\u0646\\u0627\\u0633\\u0628\\u0629\"}', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-28 04:44:53', '2025-12-28 04:45:31');
INSERT INTO `consultation_requests` (`id`, `farmer_id`, `consultant_id`, `type`, `consultation_date`, `governorate`, `region`, `status`, `details`, `report`, `notes`, `land_area`, `soil_type`, `water_type`, `suitable_crops`, `requirements`, `crop_type`, `crop_quality`, `ready_quantity`, `harvest_date`, `crop_image`, `created_at`, `updated_at`) VALUES ('5', '11', NULL, 'service', NULL, NULL, NULL, 'rejected', '{\"services\":[\"soil_analysis\",\"\\u0648\\u0623\\u064a \\u0634\\u064a\\u0626\"],\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u062a\\u062d\\u0644\\u064a\\u0644 \\u062a\\u0631\\u0628\\u0629 \\u0648\\u0627\\u062e\\u062a\\u064a\\u0627\\u0631 \\u0645\\u062d\\u0627\\u0635\\u064a\\u0644 \\u0645\\u0646\\u0627\\u0633\\u0628\\u0629\"}', NULL, 'لا توجد بيانات كافية', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-28 04:46:30', '2025-12-28 04:46:57');
INSERT INTO `consultation_requests` (`id`, `farmer_id`, `consultant_id`, `type`, `consultation_date`, `governorate`, `region`, `status`, `details`, `report`, `notes`, `land_area`, `soil_type`, `water_type`, `suitable_crops`, `requirements`, `crop_type`, `crop_quality`, `ready_quantity`, `harvest_date`, `crop_image`, `created_at`, `updated_at`) VALUES ('6', '11', '6', 'agricultural', NULL, NULL, NULL, 'completed', '{\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u0627\\u0633\\u062a\\u0634\\u0627\\u0631\\u0629 \\u062d\\u0648\\u0644 \\u0645\\u0631\\u0636 \\u064a\\u0635\\u064a\\u0628 \\u0645\\u062d\\u0635\\u0648\\u0644 \\u0627\\u0644\\u0637\\u0645\\u0627\\u0637\\u0645 \\u0641\\u064a \\u0645\\u0646\\u0637\\u0642\\u0629 \\u0628\\u0646\\u064a \\u062d\\u0634\\u064a\\u0634\"}', 'بعد الفحص الميداني، تبين أن المشكلة ناتجة عن نقص في التسميد...', 'الحالة عاجلة', NULL, NULL, NULL, NULL, 'سماد عضوي، نيتروجين، فوسفور', NULL, 'acceptable', NULL, NULL, NULL, '2025-12-29 13:32:42', '2025-12-29 13:38:48');


-- Table: failed_jobs
DROP TABLE IF EXISTS `failed_jobs`;

CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Table: job_batches
DROP TABLE IF EXISTS `job_batches`;

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Table: jobs
DROP TABLE IF EXISTS `jobs`;

CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Table: logistics_requests
DROP TABLE IF EXISTS `logistics_requests`;

CREATE TABLE `logistics_requests` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `buyer_id` bigint(20) unsigned NOT NULL,
  `requester_name` varchar(255) NOT NULL,
  `requester_phone` varchar(255) NOT NULL,
  `requester_type` enum('buyer','farmer') NOT NULL,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `needs_transport` tinyint(1) NOT NULL DEFAULT 0,
  `needs_cooling` tinyint(1) NOT NULL DEFAULT 0,
  `needs_packaging` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `pickup_location` text DEFAULT NULL,
  `delivery_location` text DEFAULT NULL,
  `estimated_weight` decimal(10,2) DEFAULT NULL,
  `requested_date` date DEFAULT NULL,
  `admin_response` text DEFAULT NULL,
  `estimated_cost` decimal(10,2) DEFAULT NULL,
  `buyer_response` text DEFAULT NULL,
  `response_date` timestamp NULL DEFAULT NULL,
  `buyer_response_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `logistics_requests_buyer_id_foreign` (`buyer_id`),
  KEY `logistics_requests_order_id_foreign` (`order_id`),
  CONSTRAINT `logistics_requests_buyer_id_foreign` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `logistics_requests_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `logistics_requests`
INSERT INTO `logistics_requests` (`id`, `buyer_id`, `requester_name`, `requester_phone`, `requester_type`, `order_id`, `type`, `needs_transport`, `needs_cooling`, `needs_packaging`, `status`, `details`, `pickup_location`, `delivery_location`, `estimated_weight`, `requested_date`, `admin_response`, `estimated_cost`, `buyer_response`, `response_date`, `buyer_response_date`, `created_at`, `updated_at`) VALUES ('1', '8', 'زيكو', '730077739', 'farmer', NULL, 'transport', '1', '1', '0', 'responded', '{\"product\":\"\\u0637\\u0645\\u0627\\u0637\\u0645\",\"quantity\":\"500 \\u0643\\u062c\\u0645\",\"description\":\"\\u0646\\u0642\\u0644 \\u0645\\u062d\\u0635\\u0648\\u0644 \\u0637\\u0645\\u0627\\u0637\\u0645 \\u0645\\u0646 \\u0627\\u0644\\u0645\\u0632\\u0631\\u0639\\u0629 \\u0625\\u0644\\u0649 \\u0627\\u0644\\u0633\\u0648\\u0642\"}', 'صنعاء - بني الحارث - مزرعة الأمل', 'صنعاء - السوق المركزي', '500.00', '2025-12-30', 'لا يوجد', '100.00', NULL, NULL, NULL, '2025-12-28 01:08:25', '2025-12-28 01:25:06');
INSERT INTO `logistics_requests` (`id`, `buyer_id`, `requester_name`, `requester_phone`, `requester_type`, `order_id`, `type`, `needs_transport`, `needs_cooling`, `needs_packaging`, `status`, `details`, `pickup_location`, `delivery_location`, `estimated_weight`, `requested_date`, `admin_response`, `estimated_cost`, `buyer_response`, `response_date`, `buyer_response_date`, `created_at`, `updated_at`) VALUES ('2', '10', 'عبدالرحمن الجنيد', '738867282', 'buyer', '3', 'transport', '1', '0', '1', 'accepted', '{\"notes\":\"\\u064a\\u0631\\u062c\\u0649 \\u0627\\u0644\\u062a\\u0639\\u0627\\u0645\\u0644 \\u0628\\u062d\\u0630\\u0631 - \\u0641\\u0648\\u0627\\u0643\\u0647 \\u0637\\u0627\\u0632\\u062c\\u0629\"}', 'بني الحارث - تعز', 'الحوجلة - تعز', '800.00', '2026-01-10', 'سيتم إستلام الفلوس في حال وصلنا إليك', '100.00', 'تم قبول العرض', '2026-01-03 11:44:46', '2026-01-03 11:49:07', '2026-01-03 11:43:52', '2026-01-03 11:49:07');
INSERT INTO `logistics_requests` (`id`, `buyer_id`, `requester_name`, `requester_phone`, `requester_type`, `order_id`, `type`, `needs_transport`, `needs_cooling`, `needs_packaging`, `status`, `details`, `pickup_location`, `delivery_location`, `estimated_weight`, `requested_date`, `admin_response`, `estimated_cost`, `buyer_response`, `response_date`, `buyer_response_date`, `created_at`, `updated_at`) VALUES ('3', '8', 'زيكو', '730077739', 'farmer', NULL, 'mixed', '1', '1', '1', 'accepted', '{\"products\":[{\"name\":\"\\u0632\\u064a\\u062a\\u0648\\u0646\",\"quantity\":\"200 \\u0643\\u064a\\u0644\\u0648\"},{\"name\":\"\\u0639\\u0645\\u0628\\u0631\\u0648\\u062a\",\"quantity\":\"150 \\u0643\\u064a\\u0644\\u0648\"}],\"destination\":\"\\u0633\\u0648\\u0642 \\u0627\\u0644\\u062e\\u0636\\u0627\\u0631 - \\u0635\\u0646\\u0639\\u0627\\u0621\",\"notes\":\"\\u0645\\u062d\\u0635\\u0648\\u0644 \\u0637\\u0627\\u0632\\u062c \\u064a\\u062d\\u062a\\u0627\\u062c \\u0646\\u0642\\u0644 \\u0633\\u0631\\u064a\\u0639\"}', 'مزرعة الأمل - تعز - الحوبان', 'سوق باب اليمن - صنعاء', '350.00', '2026-02-08', 'هل السعر مناسب لك ؟', '700.00', 'تم قبول العرض', '2026-02-05 02:47:37', '2026-02-05 02:53:34', '2026-02-05 02:41:59', '2026-02-05 02:53:34');
INSERT INTO `logistics_requests` (`id`, `buyer_id`, `requester_name`, `requester_phone`, `requester_type`, `order_id`, `type`, `needs_transport`, `needs_cooling`, `needs_packaging`, `status`, `details`, `pickup_location`, `delivery_location`, `estimated_weight`, `requested_date`, `admin_response`, `estimated_cost`, `buyer_response`, `response_date`, `buyer_response_date`, `created_at`, `updated_at`) VALUES ('4', '8', 'زيكو', '730077739', 'farmer', NULL, 'مخلوط ولا بينه شي', '1', '1', '1', 'rejected', '{\"products\":[{\"name\":\"\\u0632\\u064a\\u062a\\u0648\\u0646\",\"quantity\":\"300 \\u0643\\u064a\\u0644\\u0648\"},{\"name\":\"\\u0639\\u0645\\u0628\\u0631\\u0648\\u062a\",\"quantity\":\"200 \\u0643\\u064a\\u0644\\u0648\"}],\"destination\":\"\\u0633\\u0648\\u0642 \\u0627\\u0644\\u062e\\u0636\\u0627\\u0631 - \\u0635\\u0646\\u0639\\u0627\\u0621\",\"notes\":\"\\u0645\\u062d\\u0635\\u0648\\u0644 \\u0637\\u0627\\u0632\\u062c \\u064a\\u062d\\u062a\\u0627\\u062c \\u0646\\u0642\\u0644 \\u0633\\u0631\\u064a\\u0639\"}', 'مزرعة الحبيل - تعز - الحوجلة', 'سوق بيت بوس لعند شاكر - صنعاء', '350.00', '2026-02-08', 'هل الكمية اكبر ام أقل ؟', '2800.00', 'يا رجال خاف الله انت مشعب زيادة وهذا الذي بايكون رد المزارع على المدير بعد ما يحدد له السعر', '2026-02-05 02:56:46', '2026-02-05 03:01:46', '2026-02-05 02:44:03', '2026-02-05 03:01:46');
INSERT INTO `logistics_requests` (`id`, `buyer_id`, `requester_name`, `requester_phone`, `requester_type`, `order_id`, `type`, `needs_transport`, `needs_cooling`, `needs_packaging`, `status`, `details`, `pickup_location`, `delivery_location`, `estimated_weight`, `requested_date`, `admin_response`, `estimated_cost`, `buyer_response`, `response_date`, `buyer_response_date`, `created_at`, `updated_at`) VALUES ('5', '8', 'زيكو', '730077739', 'farmer', NULL, 'ما هذا إلا لذيذ', '1', '0', '1', 'pending', '{\"products\":[{\"name\":\"\\u0632\\u064a\\u062a\\u0648\\u0646\",\"quantity\":\"800 \\u0643\\u064a\\u0644\\u0648\"},{\"name\":\"\\u0639\\u0645\\u0628\\u0631\\u0648\\u062a\",\"quantity\":\"900 \\u0643\\u064a\\u0644\\u0648\"}],\"destination\":\"\\u0627\\u0644\\u0623\\u0635\\u0628\\u062d\\u064a\",\"notes\":\"\\u062c\\u0631\\u0628 \\u0648\\u0639\\u0644\\u0649 \\u0636\\u0645\\u0627\\u0646\\u062a\\u064a\"}', 'مزرعة الحبيل - تعز - الحوجلة', 'سوق بيت بوس لعند شاكر - صنعاء', '450.00', '2026-02-08', NULL, NULL, NULL, NULL, NULL, '2026-02-05 02:55:50', '2026-02-05 02:55:50');


-- Table: media
DROP TABLE IF EXISTS `media`;

CREATE TABLE `media` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  `uuid` char(36) DEFAULT NULL,
  `collection_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL,
  `conversions_disk` varchar(255) DEFAULT NULL,
  `size` bigint(20) unsigned NOT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`manipulations`)),
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`custom_properties`)),
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`generated_conversions`)),
  `responsive_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`responsive_images`)),
  `order_column` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `media_uuid_unique` (`uuid`),
  KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  KEY `media_order_column_index` (`order_column`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `media`
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('1', 'App\\Models\\Product', '1', '74659097-1cc4-4bdc-8259-1adc8b379994', 'products', 'مور', 'مور.jpg', 'image/jpeg', 'public', 'public', '5393', '[]', '[]', '[]', '[]', '1', '2025-12-24 00:26:16', '2025-12-24 00:26:16');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('2', 'App\\Models\\Product', '2', '881d355e-a37d-4067-99fb-239e2c61e75a', 'products', 'تفاح', 'تفاح.jpg', 'image/jpeg', 'public', 'public', '5215', '[]', '[]', '[]', '[]', '1', '2025-12-24 00:29:14', '2025-12-24 00:29:14');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('3', 'App\\Models\\Product', '3', 'ee0ab458-4516-4ca2-b31f-1d050abcdfb7', 'products', 'جوافة', 'جوافة.jpg', 'image/jpeg', 'public', 'public', '5784', '[]', '[]', '[]', '[]', '1', '2025-12-24 00:34:48', '2025-12-24 00:34:48');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('4', 'App\\Models\\Product', '4', 'a2bdddad-5e87-42a2-ab01-71d1151e17f6', 'products', 'زيتون', 'زيتون.jpg', 'image/jpeg', 'public', 'public', '9081', '[]', '[]', '[]', '[]', '1', '2025-12-24 01:49:42', '2025-12-24 01:49:42');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('5', 'App\\Models\\Product', '5', '7befecfa-0026-4e58-8b3d-b0fce8c91334', 'products', 'عمبروت', 'عمبروت.jpg', 'image/jpeg', 'public', 'public', '3306', '[]', '[]', '[]', '[]', '1', '2025-12-24 02:06:03', '2025-12-24 02:06:03');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('6', 'App\\Models\\Product', '6', '6e699f87-9a86-4b88-b3ed-8a507b9485fc', 'products', 'عمبروت', 'عمبروت.jpg', 'image/jpeg', 'public', 'public', '3306', '[]', '[]', '[]', '[]', '1', '2025-12-24 02:11:28', '2025-12-24 02:11:28');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('9', 'App\\Models\\Product', '9', '1d350a9d-0273-4341-9af4-928de950234a', 'products', 'عمبروت', 'عمبروت.jpg', 'image/jpeg', 'public', 'public', '3306', '[]', '[]', '[]', '[]', '1', '2025-12-24 02:15:34', '2025-12-24 02:15:34');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('11', 'App\\Models\\Product', '11', '61660308-5404-4e35-8280-25c1adf452b4', 'products', 'medE993', 'auction_11_0.jpeg', 'image/jpeg', 'public', 'public', '5784', '[]', '[]', '[]', '[]', '1', '2025-12-24 02:51:09', '2025-12-24 02:51:09');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('12', 'App\\Models\\Product', '7', '2c3d3dde-be73-4000-9a84-d76112c39787', 'products', 'med3B98', 'auction_7_0.jpeg', 'image/jpeg', 'public', 'public', '5215', '[]', '[]', '[]', '[]', '1', '2025-12-28 02:31:21', '2025-12-28 02:31:21');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('15', 'App\\Models\\Product', '20', 'c52407cb-b663-49db-83bb-2abe9349c140', 'products', 'عمبروت', 'عمبروت.jpg', 'image/jpeg', 'public', 'public', '3306', '[]', '[]', '[]', '[]', '1', '2026-02-05 02:08:38', '2026-02-05 02:08:38');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('16', 'App\\Models\\Product', '21', '28a49624-c979-4f0c-933a-2d7d9973ef29', 'products', 'تفاح', 'تفاح.jpg', 'image/jpeg', 'public', 'public', '5215', '[]', '[]', '[]', '[]', '1', '2026-02-05 02:09:26', '2026-02-05 02:09:26');
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES ('17', 'App\\Models\\Product', '22', 'e50eccac-f39c-442c-90ff-2d0aa369528d', 'products', 'مور', 'مور.jpg', 'image/jpeg', 'public', 'public', '5393', '[]', '[]', '[]', '[]', '1', '2026-02-05 02:10:19', '2026-02-05 02:10:19');


-- Table: migrations
DROP TABLE IF EXISTS `migrations`;

CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `migrations`
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('1', '0001_01_01_000000_create_users_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('2', '0001_01_01_000001_create_cache_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('3', '0001_01_01_000002_create_jobs_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('4', '2025_08_29_201542_create_personal_access_tokens_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('5', '2025_12_07_234331_create_products_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('6', '2025_12_07_234531_create_consultation_requests_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('7', '2025_12_07_234533_create_logistics_requests_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('8', '2025_12_07_234534_create_orders_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('9', '2025_12_08_000056_create_bids_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('10', '2025_12_08_000105_create_notifications_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('11', '2025_12_08_002756_create_permission_tables', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('12', '2025_12_08_025000_create_media_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('13', '2025_12_15_003151_enhance_logistics_requests_table', '1');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES ('14', '2026_01_03_105232_add_order_response_fields_to_logistics_requests', '2');


-- Table: model_has_permissions
DROP TABLE IF EXISTS `model_has_permissions`;

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Table: model_has_roles
DROP TABLE IF EXISTS `model_has_roles`;

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `model_has_roles`
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('1', 'App\\Models\\User', '4');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('1', 'App\\Models\\User', '12');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('1', 'App\\Models\\User', '14');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('2', 'App\\Models\\User', '5');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('2', 'App\\Models\\User', '8');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('2', 'App\\Models\\User', '11');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('2', 'App\\Models\\User', '16');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('2', 'App\\Models\\User', '19');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('3', 'App\\Models\\User', '7');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('3', 'App\\Models\\User', '10');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('3', 'App\\Models\\User', '15');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('3', 'App\\Models\\User', '17');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('3', 'App\\Models\\User', '18');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('4', 'App\\Models\\User', '6');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('4', 'App\\Models\\User', '9');
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES ('4', 'App\\Models\\User', '13');


-- Table: notifications
DROP TABLE IF EXISTS `notifications`;

CREATE TABLE `notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_user_id_foreign` (`user_id`),
  CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=266 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `notifications`
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('1', '8', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'تفاح\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":2,\\\"product_name\\\":\\\"\\\\u062a\\\\u0641\\\\u0627\\\\u062d\\\"}\"', '2025-12-24 00:43:30', '2025-12-24 00:43:30');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('2', '8', 'طلب جديد', 'لديك طلب جديد على منتج جوافة بكمية 30 طن', 'new_order', '0', '\"{\\\"order_id\\\":1,\\\"product_id\\\":3,\\\"quantity\\\":\\\"30\\\"}\"', '2025-12-24 01:02:00', '2025-12-24 01:02:00');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('3', '7', 'تم إنشاء الطلب', 'تم إنشاء طلبك على منتج جوافة بنجاح', 'order_created', '0', '\"{\\\"order_id\\\":1,\\\"product_id\\\":3}\"', '2025-12-24 01:02:00', '2025-12-24 01:02:00');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('4', '7', 'تم تأكيد الطلب', 'تم تأكيد طلبك على منتج جوافة', 'order_confirmed', '0', '\"{\\\"order_id\\\":1,\\\"product_id\\\":3}\"', '2025-12-24 01:15:16', '2025-12-24 01:15:16');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('5', '8', 'طلب جديد', 'لديك طلب جديد على منتج تفاح بكمية 40 طن', 'new_order', '0', '\"{\\\"order_id\\\":2,\\\"product_id\\\":2,\\\"quantity\\\":\\\"40\\\"}\"', '2025-12-24 01:30:44', '2025-12-24 01:30:44');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('6', '7', 'تم إنشاء الطلب', 'تم إنشاء طلبك على منتج تفاح بنجاح', 'order_created', '0', '\"{\\\"order_id\\\":2,\\\"product_id\\\":2}\"', '2025-12-24 01:30:44', '2025-12-24 01:30:44');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('7', '8', 'تم إلغاء طلب', 'تم إلغاء طلب على منتج تفاح', 'order_cancelled', '0', '\"{\\\"order_id\\\":2,\\\"product_id\\\":2}\"', '2025-12-24 01:47:23', '2025-12-24 01:47:23');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('8', '7', 'تم إلغاء الطلب', 'تم إلغاء طلبك على منتج تفاح بنجاح', 'order_cancelled_confirmation', '0', '\"{\\\"order_id\\\":2,\\\"product_id\\\":2}\"', '2025-12-24 01:47:23', '2025-12-24 01:47:23');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('9', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":7,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2025-12-24 02:14:39', '2025-12-24 02:14:50');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('10', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":8,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2025-12-24 02:15:26', '2025-12-24 02:20:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('11', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":9,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2025-12-24 02:15:34', '2025-12-24 02:20:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('12', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'حمزة شوف على حركات\' من قبل زيكو ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":10,\\\"product_name\\\":\\\"\\\\u062d\\\\u0645\\\\u0632\\\\u0629 \\\\u0634\\\\u0648\\\\u0641 \\\\u0639\\\\u0644\\\\u0649 \\\\u062d\\\\u0631\\\\u0643\\\\u0627\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2025-12-24 02:19:22', '2025-12-24 02:20:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('13', '8', 'تم رفض منتجك', 'تم رفض منتجك \'عمبروت\'. السبب: لم يتم تحديد سبب', 'product_rejected', '0', '\"{\\\"product_id\\\":6,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"reason\\\":null}\"', '2025-12-24 02:20:19', '2025-12-24 02:20:19');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('14', '6', 'طلب استشارة جديد', 'تم تكليفك بطلب استشارة من المزارع زيكو', 'consultation_assigned', '0', '\"{\\\"consultation_id\\\":1,\\\"farmer_id\\\":8,\\\"type\\\":\\\"agricultural\\\"}\"', '2025-12-27 23:40:21', '2025-12-27 23:40:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('15', '9', 'طلب استشارة جديد', 'تم تكليفك بطلب استشارة من المزارع زيكو', 'consultation_assigned', '0', '\"{\\\"consultation_id\\\":2,\\\"farmer_id\\\":8,\\\"type\\\":\\\"agricultural\\\"}\"', '2025-12-27 23:41:24', '2025-12-27 23:41:24');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('16', '8', 'تم إرسال تقرير الاستشارة', 'تم إرسال تقرير الاستشارة من قبل الاستشاري', 'consultation_report_submitted', '0', '\"{\\\"consultation_id\\\":1,\\\"consultant_id\\\":6}\"', '2025-12-27 23:48:35', '2025-12-27 23:48:35');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('17', '8', 'تم إرسال تقرير الاستشارة', 'تم إرسال تقرير الاستشارة من قبل الاستشاري', 'consultation_report_submitted', '0', '\"{\\\"consultation_id\\\":2,\\\"consultant_id\\\":9}\"', '2025-12-28 01:17:45', '2025-12-28 01:17:45');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('18', '8', 'استجابة لطلبك اللوجستي', 'تمت الاستجابة لطلبك اللوجستي #1. التكلفة المقدرة: 100 ريال', 'logistics_responded', '0', '\"{\\\"logistics_id\\\":1,\\\"estimated_cost\\\":100,\\\"admin_response\\\":\\\"\\\\u0644\\\\u0627 \\\\u064a\\\\u0648\\\\u062c\\\\u062f\\\",\\\"responded_at\\\":\\\"2025-12-28 01:25:06\\\"}\"', '2025-12-28 01:25:06', '2025-12-28 01:25:06');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('19', '13', 'طلب استشارة جديد', 'تم تكليفك بطلب استشارة من المزارع مراد الجنيد', 'consultation_assigned', '0', '\"{\\\"consultation_id\\\":3,\\\"farmer_id\\\":11,\\\"type\\\":\\\"agricultural\\\"}\"', '2025-12-28 01:57:05', '2025-12-28 01:57:05');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('20', '11', 'تم إرسال تقرير الاستشارة', 'تم إرسال تقرير الاستشارة من قبل الاستشاري', 'consultation_report_submitted', '0', '\"{\\\"consultation_id\\\":3,\\\"consultant_id\\\":13}\"', '2025-12-28 02:01:22', '2025-12-28 02:01:22');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('21', '8', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'ابدأ المزايدة\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":7,\\\"product_name\\\":\\\"\\\\u0627\\\\u0628\\\\u062f\\\\u0623 \\\\u0627\\\\u0644\\\\u0645\\\\u0632\\\\u0627\\\\u064a\\\\u062f\\\\u0629\\\"}\"', '2025-12-28 02:32:30', '2025-12-28 02:32:30');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('22', '8', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'خلاص ابدأ المزايدة\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":8,\\\"product_name\\\":\\\"\\\\u062e\\\\u0644\\\\u0627\\\\u0635 \\\\u0627\\\\u0628\\\\u062f\\\\u0623 \\\\u0627\\\\u0644\\\\u0645\\\\u0632\\\\u0627\\\\u064a\\\\u062f\\\\u0629\\\"}\"', '2025-12-28 02:35:14', '2025-12-28 02:35:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('23', '11', 'تمت الموافقة على طلب الاستشارة', 'تمت الموافقة على طلب الاستشارة الخاص بك', 'consultation_approved', '0', '\"{\\\"consultation_id\\\":4}\"', '2025-12-28 04:45:31', '2025-12-28 04:45:31');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('24', '11', 'تم رفض طلب الاستشارة', 'تم رفض طلب الاستشارة: لا توجد بيانات كافية', 'consultation_rejected', '0', '\"{\\\"consultation_id\\\":5,\\\"reason\\\":\\\"\\\\u0644\\\\u0627 \\\\u062a\\\\u0648\\\\u062c\\\\u062f \\\\u0628\\\\u064a\\\\u0627\\\\u0646\\\\u0627\\\\u062a \\\\u0643\\\\u0627\\\\u0641\\\\u064a\\\\u0629\\\"}\"', '2025-12-28 04:46:57', '2025-12-28 04:46:57');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('25', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":12,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:06:06', '2026-01-03 10:27:54');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('26', '12', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":12,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:06:06', '2025-12-29 11:40:24');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('27', '14', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":12,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:06:06', '2025-12-28 05:06:06');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('28', '11', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'مزاد طماطم عضوية\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":12,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\"}\"', '2025-12-28 05:06:16', '2025-12-28 05:06:16');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('29', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":13,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:13:23', '2026-01-03 10:27:54');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('30', '12', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":13,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:13:23', '2025-12-29 11:40:24');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('31', '14', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":13,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:13:23', '2025-12-28 05:13:23');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('32', '11', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'مزاد طماطم عضوية\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":13,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\"}\"', '2025-12-28 05:13:36', '2025-12-28 05:13:36');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('33', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":14,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:17:02', '2026-01-03 10:27:54');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('34', '12', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":14,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:17:02', '2025-12-29 11:40:24');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('35', '14', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":14,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 05:17:02', '2025-12-28 05:17:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('36', '11', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'مزاد طماطم عضوية\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":14,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\"}\"', '2025-12-28 05:17:19', '2025-12-28 05:17:19');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('37', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":15,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 08:32:21', '2026-01-03 10:27:54');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('38', '12', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '1', '\"{\\\"product_id\\\":15,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 08:32:21', '2025-12-29 11:40:24');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('39', '14', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":15,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"', '2025-12-28 08:32:21', '2025-12-28 08:32:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('40', '11', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'مزاد طماطم عضوية\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":15,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\"}\"', '2025-12-28 08:32:50', '2025-12-28 08:32:50');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('41', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 5000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":1,\\\"amount\\\":\\\"5000\\\"}\"', '2025-12-28 08:35:43', '2025-12-28 08:35:43');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('42', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 5000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":1}\"', '2025-12-28 08:35:43', '2025-12-28 08:35:43');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('43', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 5500 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":2,\\\"amount\\\":\\\"5500\\\"}\"', '2025-12-28 08:36:13', '2025-12-28 08:36:13');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('44', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 5500 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":2}\"', '2025-12-28 08:36:13', '2025-12-28 08:36:13');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('45', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 5500 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"5500\\\"}\"', '2025-12-28 08:36:13', '2025-12-28 08:36:13');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('46', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 8000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":3,\\\"amount\\\":\\\"8000\\\"}\"', '2025-12-28 08:36:31', '2025-12-28 08:36:31');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('47', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 8000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":3}\"', '2025-12-28 08:36:31', '2025-12-28 08:36:31');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('48', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 8000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"8000\\\"}\"', '2025-12-28 08:36:31', '2025-12-28 08:36:31');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('49', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 10000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":4,\\\"amount\\\":\\\"10000\\\"}\"', '2025-12-28 08:37:02', '2025-12-28 08:37:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('50', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 10000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":4}\"', '2025-12-28 08:37:02', '2025-12-28 08:37:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('51', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 10000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"10000\\\"}\"', '2025-12-28 08:37:02', '2025-12-28 08:37:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('52', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 20000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":5,\\\"amount\\\":\\\"20000\\\"}\"', '2025-12-28 08:37:21', '2025-12-28 08:37:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('53', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 20000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":5}\"', '2025-12-28 08:37:21', '2025-12-28 08:37:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('54', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 20000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"20000\\\"}\"', '2025-12-28 08:37:21', '2025-12-28 08:37:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('55', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 25000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":6,\\\"amount\\\":\\\"25000\\\"}\"', '2025-12-28 08:38:04', '2025-12-28 08:38:04');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('56', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 25000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":6}\"', '2025-12-28 08:38:04', '2025-12-28 08:38:04');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('57', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 25000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"25000\\\"}\"', '2025-12-28 08:38:04', '2025-12-28 08:38:04');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('58', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 30000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":7,\\\"amount\\\":\\\"30000\\\"}\"', '2025-12-28 08:38:30', '2025-12-28 08:38:30');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('59', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 30000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":7}\"', '2025-12-28 08:38:30', '2025-12-28 08:38:30');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('60', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 30000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"30000\\\"}\"', '2025-12-28 08:38:30', '2025-12-28 08:38:30');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('61', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 40000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":8,\\\"amount\\\":\\\"40000\\\"}\"', '2025-12-28 08:38:45', '2025-12-28 08:38:45');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('62', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 40000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":8}\"', '2025-12-28 08:38:45', '2025-12-28 08:38:45');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('63', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 40000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"40000\\\"}\"', '2025-12-28 08:38:45', '2025-12-28 08:38:45');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('64', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 43000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":9,\\\"amount\\\":\\\"43000\\\"}\"', '2025-12-28 08:39:02', '2025-12-28 08:39:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('65', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 43000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":9}\"', '2025-12-28 08:39:02', '2025-12-28 08:39:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('66', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 43000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"43000\\\"}\"', '2025-12-28 08:39:02', '2025-12-28 08:39:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('67', '11', 'مزايدة جديدة', 'مزايدة جديدة على مزاد طماطم عضوية بمبلغ 50000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":10,\\\"amount\\\":\\\"50000\\\"}\"', '2025-12-28 08:39:21', '2025-12-28 08:39:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('68', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 50000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":15,\\\"bid_id\\\":10}\"', '2025-12-28 08:39:21', '2025-12-28 08:39:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('69', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 50000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"50000\\\"}\"', '2025-12-28 08:39:21', '2025-12-28 08:39:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('70', '7', 'مبروك! لقد فزت بالمزاد', 'لقد فزت بمزاد: مزاد طماطم عضوية بمبلغ 50000.00', 'auction_won', '0', '\"{\\\"auction_id\\\":15,\\\"bid_id\\\":10,\\\"amount\\\":\\\"50000.00\\\"}\"', '2025-12-28 08:45:28', '2025-12-28 08:45:28');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('71', '11', 'تم إكمال المزاد', 'تم إكمال مزاد: مزاد طماطم عضوية. الفائز: عدنان الجنيد بمبلغ 50000.00', 'auction_completed', '0', '\"{\\\"auction_id\\\":15,\\\"winner_id\\\":7,\\\"amount\\\":\\\"50000.00\\\"}\"', '2025-12-28 08:45:28', '2025-12-28 08:45:28');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('72', '11', 'تمت الموافقة على طلب الاستشارة', 'تمت الموافقة على طلب الاستشارة وتم تعيين المستشار: مرتضى الجنيد', 'consultation_approved', '0', '\"{\\\"consultation_id\\\":6,\\\"consultant_id\\\":6}\"', '2025-12-29 13:33:01', '2025-12-29 13:33:01');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('73', '6', 'تم تعيينك لاستشارة جديدة', 'تم تعيينك لاستشارة من المزارع: مراد الجنيد', 'consultation_assigned', '0', '\"{\\\"consultation_id\\\":6,\\\"farmer_id\\\":11}\"', '2025-12-29 13:33:01', '2025-12-29 13:33:01');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('74', '9', 'طلب استشارة جديد', 'تم تكليفك بطلب استشارة من المزارع مراد الجنيد', 'consultation_assigned', '0', '\"{\\\"consultation_id\\\":6,\\\"farmer_id\\\":11,\\\"type\\\":\\\"agricultural\\\"}\"', '2025-12-29 13:33:08', '2025-12-29 13:33:08');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('75', '6', 'طلب استشارة جديد', 'تم تكليفك بطلب استشارة من المزارع مراد الجنيد', 'consultation_assigned', '0', '\"{\\\"consultation_id\\\":6,\\\"farmer_id\\\":11,\\\"type\\\":\\\"agricultural\\\"}\"', '2025-12-29 13:33:10', '2025-12-29 13:33:10');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('76', '11', 'تم إرسال تقرير الاستشارة', 'تم إرسال تقرير الاستشارة من قبل الاستشاري', 'consultation_report_submitted', '0', '\"{\\\"consultation_id\\\":6,\\\"consultant_id\\\":6}\"', '2025-12-29 13:37:43', '2025-12-29 13:37:43');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('77', '11', 'تم إرسال تقرير الاستشارة', 'تم إرسال تقرير الاستشارة من قبل الاستشاري', 'consultation_report_submitted', '0', '\"{\\\"consultation_id\\\":6,\\\"consultant_id\\\":6}\"', '2025-12-29 13:38:48', '2025-12-29 13:38:48');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('78', '8', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'عمبروت\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":5,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\"}\"', '2026-01-03 11:23:07', '2026-01-03 11:23:07');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('79', '8', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'زيتوووووون\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":4,\\\"product_name\\\":\\\"\\\\u0632\\\\u064a\\\\u062a\\\\u0648\\\\u0648\\\\u0648\\\\u0648\\\\u0648\\\\u0648\\\\u0646\\\"}\"', '2026-01-03 11:23:16', '2026-01-03 11:23:16');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('80', '8', 'تم رفض منتجك', 'تم رفض منتجك \'عمبروت\'. السبب: لم يتم تحديد سبب', 'product_rejected', '0', '\"{\\\"product_id\\\":9,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"reason\\\":null}\"', '2026-01-03 11:24:21', '2026-01-03 11:24:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('81', '5', 'تم رفض منتجك', 'تم رفض منتجك \'موز\'. السبب: لم يتم تحديد سبب', 'product_rejected', '0', '\"{\\\"product_id\\\":1,\\\"product_name\\\":\\\"\\\\u0645\\\\u0648\\\\u0632\\\",\\\"reason\\\":null}\"', '2026-01-03 11:24:33', '2026-01-03 11:24:33');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('82', '8', 'طلب جديد', 'لديك طلب جديد على منتج عمبروت بكمية 800 كيلو', 'new_order', '0', '\"{\\\"order_id\\\":3,\\\"product_id\\\":5,\\\"quantity\\\":\\\"800\\\"}\"', '2026-01-03 11:34:47', '2026-01-03 11:34:47');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('83', '10', 'تم إنشاء الطلب', 'تم إنشاء طلبك على منتج عمبروت بنجاح', 'order_created', '0', '\"{\\\"order_id\\\":3,\\\"product_id\\\":5}\"', '2026-01-03 11:34:47', '2026-01-03 11:34:47');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('84', '10', 'تم تأكيد الطلب', 'تم تأكيد طلبك على منتج عمبروت', 'order_confirmed', '0', '\"{\\\"order_id\\\":3,\\\"product_id\\\":5}\"', '2026-01-03 11:39:31', '2026-01-03 11:39:31');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('85', '10', 'استجابة لطلبك اللوجستي', 'تمت الاستجابة لطلبك اللوجستي #2. التكلفة المقدرة: 100 ريال', 'logistics_responded', '0', '\"{\\\"logistics_id\\\":2,\\\"estimated_cost\\\":100,\\\"admin_response\\\":\\\"\\\\u0633\\\\u064a\\\\u062a\\\\u0645 \\\\u0625\\\\u0633\\\\u062a\\\\u0644\\\\u0627\\\\u0645 \\\\u0627\\\\u0644\\\\u0641\\\\u0644\\\\u0648\\\\u0633 \\\\u0641\\\\u064a \\\\u062d\\\\u0627\\\\u0644 \\\\u0648\\\\u0635\\\\u0644\\\\u0646\\\\u0627 \\\\u0625\\\\u0644\\\\u064a\\\\u0643\\\",\\\"responded_at\\\":\\\"2026-01-03 11:44:46\\\"}\"', '2026-01-03 11:44:46', '2026-01-03 11:44:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('86', '4', 'قبول عرض لوجستي', 'قام عبدالرحمن الجنيد بقبول العرض اللوجستي #2', 'logistics_accepted', '1', '\"{\\\"logistics_id\\\":2,\\\"buyer_name\\\":\\\"\\\\u0639\\\\u0628\\\\u062f\\\\u0627\\\\u0644\\\\u0631\\\\u062d\\\\u0645\\\\u0646 \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\",\\\"accepted_at\\\":\\\"2026-01-03 11:49:07\\\"}\"', '2026-01-03 11:49:07', '2026-01-03 11:53:53');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('87', '12', 'قبول عرض لوجستي', 'قام عبدالرحمن الجنيد بقبول العرض اللوجستي #2', 'logistics_accepted', '0', '\"{\\\"logistics_id\\\":2,\\\"buyer_name\\\":\\\"\\\\u0639\\\\u0628\\\\u062f\\\\u0627\\\\u0644\\\\u0631\\\\u062d\\\\u0645\\\\u0646 \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\",\\\"accepted_at\\\":\\\"2026-01-03 11:49:07\\\"}\"', '2026-01-03 11:49:07', '2026-01-03 11:49:07');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('88', '14', 'قبول عرض لوجستي', 'قام عبدالرحمن الجنيد بقبول العرض اللوجستي #2', 'logistics_accepted', '0', '\"{\\\"logistics_id\\\":2,\\\"buyer_name\\\":\\\"\\\\u0639\\\\u0628\\\\u062f\\\\u0627\\\\u0644\\\\u0631\\\\u062d\\\\u0645\\\\u0646 \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\",\\\"accepted_at\\\":\\\"2026-01-03 11:49:07\\\"}\"', '2026-01-03 11:49:07', '2026-01-03 11:49:07');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('89', '11', 'مزايدة جديدة', 'مزايدة جديدة على طري طري بمبلغ 750000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":11,\\\"amount\\\":\\\"750000\\\"}\"', '2026-01-03 13:06:49', '2026-01-03 13:06:49');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('90', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على طري طري بمبلغ 750000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":11}\"', '2026-01-03 13:06:49', '2026-01-03 13:06:49');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('91', '11', 'مزايدة جديدة', 'مزايدة جديدة على طري طري بمبلغ 790000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":12,\\\"amount\\\":\\\"790000\\\"}\"', '2026-01-03 13:07:08', '2026-01-03 13:07:08');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('92', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على طري طري بمبلغ 790000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":12}\"', '2026-01-03 13:07:09', '2026-01-03 13:07:09');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('93', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 790000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"790000\\\"}\"', '2026-01-03 13:07:09', '2026-01-03 13:07:09');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('94', '11', 'مزايدة جديدة', 'مزايدة جديدة على طري طري بمبلغ 800000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":13,\\\"amount\\\":\\\"800000\\\"}\"', '2026-01-03 13:07:45', '2026-01-03 13:07:45');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('95', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على طري طري بمبلغ 800000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":13}\"', '2026-01-03 13:07:45', '2026-01-03 13:07:45');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('96', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 800000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"800000\\\"}\"', '2026-01-03 13:07:45', '2026-01-03 13:07:45');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('97', '11', 'مزايدة جديدة', 'مزايدة جديدة على طري طري بمبلغ 890000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":14,\\\"amount\\\":\\\"890000\\\"}\"', '2026-01-03 13:07:59', '2026-01-03 13:07:59');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('98', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على طري طري بمبلغ 890000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":14}\"', '2026-01-03 13:07:59', '2026-01-03 13:07:59');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('99', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 890000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"890000\\\"}\"', '2026-01-03 13:07:59', '2026-01-03 13:07:59');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('100', '11', 'مزايدة جديدة', 'مزايدة جديدة على طري طري بمبلغ 910000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":15,\\\"amount\\\":\\\"910000\\\"}\"', '2026-01-03 13:08:21', '2026-01-03 13:08:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('101', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على طري طري بمبلغ 910000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":15}\"', '2026-01-03 13:08:21', '2026-01-03 13:08:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('102', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 910000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"910000\\\"}\"', '2026-01-03 13:08:21', '2026-01-03 13:08:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('103', '11', 'مزايدة جديدة', 'مزايدة جديدة على طري طري بمبلغ 990000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":16,\\\"amount\\\":\\\"990000\\\"}\"', '2026-01-03 13:08:42', '2026-01-03 13:08:42');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('104', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على طري طري بمبلغ 990000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":16}\"', '2026-01-03 13:08:42', '2026-01-03 13:08:42');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('105', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 990000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"990000\\\"}\"', '2026-01-03 13:08:42', '2026-01-03 13:08:42');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('106', '11', 'مزايدة جديدة', 'مزايدة جديدة على طري طري بمبلغ 1000000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":17,\\\"amount\\\":\\\"1000000\\\"}\"', '2026-01-03 13:09:40', '2026-01-03 13:09:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('107', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على طري طري بمبلغ 1000000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":17}\"', '2026-01-03 13:09:40', '2026-01-03 13:09:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('108', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 1000000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"1000000\\\"}\"', '2026-01-03 13:09:40', '2026-01-03 13:09:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('109', '11', 'مزايدة جديدة', 'مزايدة جديدة على طري طري بمبلغ 10000000 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":18,\\\"amount\\\":\\\"10000000\\\"}\"', '2026-01-03 13:10:30', '2026-01-03 13:10:30');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('110', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على طري طري بمبلغ 10000000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":12,\\\"bid_id\\\":18}\"', '2026-01-03 13:10:30', '2026-01-03 13:10:30');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('111', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 10000000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"10000000\\\"}\"', '2026-01-03 13:10:30', '2026-01-03 13:10:30');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('112', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 100 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":19,\\\"amount\\\":\\\"100\\\"}\"', '2026-01-06 21:41:47', '2026-01-06 21:41:47');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('113', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 100 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":19}\"', '2026-01-06 21:41:47', '2026-01-06 21:41:47');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('114', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 150 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":20,\\\"amount\\\":\\\"150\\\"}\"', '2026-01-06 21:42:09', '2026-01-06 21:42:09');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('115', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 150 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":20}\"', '2026-01-06 21:42:09', '2026-01-06 21:42:09');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('116', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 150 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"150\\\"}\"', '2026-01-06 21:42:09', '2026-01-06 21:42:09');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('117', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 200 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":21,\\\"amount\\\":\\\"200\\\"}\"', '2026-01-06 21:42:23', '2026-01-06 21:42:23');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('118', '17', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 200 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":21}\"', '2026-01-06 21:42:23', '2026-01-06 21:42:23');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('119', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 200 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"200\\\"}\"', '2026-01-06 21:42:23', '2026-01-06 21:42:23');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('120', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 200 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"200\\\"}\"', '2026-01-06 21:42:23', '2026-01-06 21:42:23');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('121', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 250 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":22,\\\"amount\\\":\\\"250\\\"}\"', '2026-01-06 21:42:36', '2026-01-06 21:42:36');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('122', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 250 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":22}\"', '2026-01-06 21:42:36', '2026-01-06 21:42:36');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('123', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 250 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"250\\\"}\"', '2026-01-06 21:42:36', '2026-01-06 21:42:36');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('124', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 250 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"250\\\"}\"', '2026-01-06 21:42:36', '2026-01-06 21:42:36');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('125', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 270 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":23,\\\"amount\\\":\\\"270\\\"}\"', '2026-01-06 21:42:47', '2026-01-06 21:42:47');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('126', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 270 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":23}\"', '2026-01-06 21:42:47', '2026-01-06 21:42:47');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('127', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 270 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"270\\\"}\"', '2026-01-06 21:42:47', '2026-01-06 21:42:47');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('128', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 270 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"270\\\"}\"', '2026-01-06 21:42:47', '2026-01-06 21:42:47');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('129', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 300 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":24,\\\"amount\\\":\\\"300\\\"}\"', '2026-01-06 21:43:02', '2026-01-06 21:43:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('130', '17', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 300 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":24}\"', '2026-01-06 21:43:02', '2026-01-06 21:43:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('131', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 300 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"300\\\"}\"', '2026-01-06 21:43:02', '2026-01-06 21:43:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('132', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 300 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"300\\\"}\"', '2026-01-06 21:43:02', '2026-01-06 21:43:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('133', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 320 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":25,\\\"amount\\\":\\\"320\\\"}\"', '2026-01-06 21:43:16', '2026-01-06 21:43:16');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('134', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 320 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":25}\"', '2026-01-06 21:43:16', '2026-01-06 21:43:16');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('135', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 320 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"320\\\"}\"', '2026-01-06 21:43:16', '2026-01-06 21:43:16');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('136', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 320 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"320\\\"}\"', '2026-01-06 21:43:16', '2026-01-06 21:43:16');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('137', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 350 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":26,\\\"amount\\\":\\\"350\\\"}\"', '2026-01-06 21:43:27', '2026-01-06 21:43:27');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('138', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 350 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":26}\"', '2026-01-06 21:43:27', '2026-01-06 21:43:27');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('139', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 350 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"350\\\"}\"', '2026-01-06 21:43:27', '2026-01-06 21:43:27');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('140', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 350 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"350\\\"}\"', '2026-01-06 21:43:27', '2026-01-06 21:43:27');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('141', '8', 'مزايدة جديدة', 'مزايدة جديدة على مزاد علني بمبلغ 400 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":27,\\\"amount\\\":\\\"400\\\"}\"', '2026-01-06 21:43:40', '2026-01-06 21:43:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('142', '17', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على مزاد علني بمبلغ 400 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":7,\\\"bid_id\\\":27}\"', '2026-01-06 21:43:40', '2026-01-06 21:43:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('143', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 400 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"400\\\"}\"', '2026-01-06 21:43:40', '2026-01-06 21:43:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('144', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 400 ريال', 'outbid', '0', '\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"400\\\"}\"', '2026-01-06 21:43:40', '2026-01-06 21:43:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('145', '17', 'مبروك! فزت في المزاد', 'تهانينا! فزت في مزاد مزاد علني بمبلغ 400.00 ريال', 'auction_won', '0', '\"{\\\"product_id\\\":7,\\\"bid_amount\\\":\\\"400.00\\\"}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('146', '8', 'انتهى المزاد', 'انتهى مزاد مزاد علني بنجاح. المبلغ النهائي: 400.00 ريال', 'auction_ended', '0', '\"{\\\"product_id\\\":7,\\\"winner_id\\\":17,\\\"final_amount\\\":\\\"400.00\\\"}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('147', '8', 'انتهى المزاد', 'انتهى مزاد بانغير المزاد بدون مزايدات', 'auction_ended_no_bids', '0', '\"{\\\"product_id\\\":8}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('148', '4', 'انتهى المزاد', 'انتهى مزاد ماذا سنأكل في الصبوح بدون مزايدات', 'auction_ended_no_bids', '1', '\"{\\\"product_id\\\":11}\"', '2026-01-06 21:52:14', '2026-01-06 22:57:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('149', '10', 'مبروك! فزت في المزاد', 'تهانينا! فزت في مزاد طري طري بمبلغ 10000000.00 ريال', 'auction_won', '0', '\"{\\\"product_id\\\":12,\\\"bid_amount\\\":\\\"10000000.00\\\"}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('150', '11', 'انتهى المزاد', 'انتهى مزاد طري طري بنجاح. المبلغ النهائي: 10000000.00 ريال', 'auction_ended', '0', '\"{\\\"product_id\\\":12,\\\"winner_id\\\":10,\\\"final_amount\\\":\\\"10000000.00\\\"}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('151', '11', 'انتهى المزاد', 'انتهى مزاد مزاد طماطم عضوية بدون مزايدات', 'auction_ended_no_bids', '0', '\"{\\\"product_id\\\":13}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('152', '11', 'انتهى المزاد', 'انتهى مزاد مزاد طماطم عضوية بدون مزايدات', 'auction_ended_no_bids', '0', '\"{\\\"product_id\\\":14}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('153', '7', 'مبروك! فزت في المزاد', 'تهانينا! فزت في مزاد مزاد طماطم عضوية بمبلغ 50000.00 ريال', 'auction_won', '0', '\"{\\\"product_id\\\":15,\\\"bid_amount\\\":\\\"50000.00\\\"}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('154', '11', 'انتهى المزاد', 'انتهى مزاد مزاد طماطم عضوية بنجاح. المبلغ النهائي: 50000.00 ريال', 'auction_ended', '0', '\"{\\\"product_id\\\":15,\\\"winner_id\\\":7,\\\"final_amount\\\":\\\"50000.00\\\"}\"', '2026-01-06 21:52:14', '2026-01-06 21:52:14');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('155', '4', 'انتهى المزاد', 'انتهى مزاد الل يفوته المزاد يايندم بدون مزايدات', 'auction_ended_no_bids', '1', '\"{\\\"product_id\\\":16}\"', '2026-01-06 21:52:14', '2026-01-06 22:57:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('156', '4', 'انتهى المزاد', 'انتهى مزاد لا داعي للخوف بدون مزايدات', 'auction_ended_no_bids', '1', '\"{\\\"product_id\\\":17}\"', '2026-01-06 21:52:14', '2026-01-06 22:57:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('157', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 810 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":28,\\\"amount\\\":\\\"810\\\"}\"', '2026-01-06 23:12:27', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('158', '17', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 810 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":28}\"', '2026-01-06 23:12:27', '2026-01-06 23:12:27');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('159', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 870 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":29,\\\"amount\\\":\\\"870\\\"}\"', '2026-01-06 23:12:41', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('160', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 870 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":29}\"', '2026-01-06 23:12:41', '2026-01-06 23:12:41');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('161', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 870 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"870\\\"}\"', '2026-01-06 23:12:41', '2026-01-06 23:12:41');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('162', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 900 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":30,\\\"amount\\\":\\\"900\\\"}\"', '2026-01-06 23:12:57', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('163', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 900 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":30}\"', '2026-01-06 23:12:57', '2026-01-06 23:12:57');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('164', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 900 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"900\\\"}\"', '2026-01-06 23:12:57', '2026-01-06 23:12:57');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('165', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 900 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"900\\\"}\"', '2026-01-06 23:12:57', '2026-01-06 23:12:57');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('166', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 910 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":31,\\\"amount\\\":\\\"910\\\"}\"', '2026-01-06 23:13:12', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('167', '17', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 910 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":31}\"', '2026-01-06 23:13:12', '2026-01-06 23:13:12');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('168', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 910 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"910\\\"}\"', '2026-01-06 23:13:12', '2026-01-06 23:13:12');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('169', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 910 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"910\\\"}\"', '2026-01-06 23:13:12', '2026-01-06 23:13:12');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('170', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 930 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":32,\\\"amount\\\":\\\"930\\\"}\"', '2026-01-06 23:13:25', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('171', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 930 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":32}\"', '2026-01-06 23:13:25', '2026-01-06 23:13:25');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('172', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 930 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"930\\\"}\"', '2026-01-06 23:13:25', '2026-01-06 23:13:25');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('173', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 930 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"930\\\"}\"', '2026-01-06 23:13:25', '2026-01-06 23:13:25');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('174', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 950 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":33,\\\"amount\\\":\\\"950\\\"}\"', '2026-01-06 23:13:40', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('175', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 950 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":33}\"', '2026-01-06 23:13:40', '2026-01-06 23:13:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('176', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 950 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"950\\\"}\"', '2026-01-06 23:13:40', '2026-01-06 23:13:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('177', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 950 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"950\\\"}\"', '2026-01-06 23:13:40', '2026-01-06 23:13:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('178', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 970 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":34,\\\"amount\\\":\\\"970\\\"}\"', '2026-01-06 23:13:52', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('179', '17', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 970 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":34}\"', '2026-01-06 23:13:52', '2026-01-06 23:13:52');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('180', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 970 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"970\\\"}\"', '2026-01-06 23:13:52', '2026-01-06 23:13:52');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('181', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 970 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"970\\\"}\"', '2026-01-06 23:13:52', '2026-01-06 23:13:52');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('182', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 980 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":35,\\\"amount\\\":\\\"980\\\"}\"', '2026-01-06 23:14:05', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('183', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 980 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":35}\"', '2026-01-06 23:14:05', '2026-01-06 23:14:05');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('184', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 980 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"980\\\"}\"', '2026-01-06 23:14:05', '2026-01-06 23:14:05');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('185', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 980 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"980\\\"}\"', '2026-01-06 23:14:05', '2026-01-06 23:14:05');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('186', '4', 'مزايدة جديدة', 'مزايدة جديدة على عليا انت امشي بعدي بمبلغ 1000 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":36,\\\"amount\\\":\\\"1000\\\"}\"', '2026-01-06 23:14:18', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('187', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 1000 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":11,\\\"bid_id\\\":36}\"', '2026-01-06 23:14:18', '2026-01-06 23:14:18');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('188', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 1000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"1000\\\"}\"', '2026-01-06 23:14:18', '2026-01-06 23:14:18');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('189', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 1000 ريال', 'outbid', '0', '\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"1000\\\"}\"', '2026-01-06 23:14:18', '2026-01-06 23:14:18');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('190', '4', 'مزايدة جديدة', 'مزايدة جديدة على ليش كذة بمبلغ 900 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":17,\\\"bid_id\\\":37,\\\"amount\\\":\\\"900\\\"}\"', '2026-01-06 23:16:26', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('191', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على ليش كذة بمبلغ 900 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":17,\\\"bid_id\\\":37}\"', '2026-01-06 23:16:26', '2026-01-06 23:16:26');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('192', '4', 'مزايدة جديدة', 'مزايدة جديدة على ليش كذة بمبلغ 910 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":17,\\\"bid_id\\\":38,\\\"amount\\\":\\\"910\\\"}\"', '2026-01-06 23:16:40', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('193', '17', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على ليش كذة بمبلغ 910 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":17,\\\"bid_id\\\":38}\"', '2026-01-06 23:16:40', '2026-01-06 23:16:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('194', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 910 ريال', 'outbid', '0', '\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"910\\\"}\"', '2026-01-06 23:16:40', '2026-01-06 23:16:40');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('195', '4', 'مزايدة جديدة', 'مزايدة جديدة على ليش كذة بمبلغ 920 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":17,\\\"bid_id\\\":39,\\\"amount\\\":\\\"920\\\"}\"', '2026-01-06 23:16:52', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('196', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على ليش كذة بمبلغ 920 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":17,\\\"bid_id\\\":39}\"', '2026-01-06 23:16:52', '2026-01-06 23:16:52');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('197', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 920 ريال', 'outbid', '0', '\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"920\\\"}\"', '2026-01-06 23:16:52', '2026-01-06 23:16:52');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('198', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 920 ريال', 'outbid', '0', '\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"920\\\"}\"', '2026-01-06 23:16:52', '2026-01-06 23:16:52');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('199', '4', 'مزايدة جديدة', 'مزايدة جديدة على ليش كذة بمبلغ 1200 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":17,\\\"bid_id\\\":40,\\\"amount\\\":\\\"1200\\\"}\"', '2026-01-06 23:17:03', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('200', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على ليش كذة بمبلغ 1200 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":17,\\\"bid_id\\\":40}\"', '2026-01-06 23:17:03', '2026-01-06 23:17:03');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('201', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 1200 ريال', 'outbid', '0', '\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"1200\\\"}\"', '2026-01-06 23:17:03', '2026-01-06 23:17:03');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('202', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 1200 ريال', 'outbid', '0', '\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"1200\\\"}\"', '2026-01-06 23:17:03', '2026-01-06 23:17:03');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('203', '10', 'مبروك! فزت في المزاد', 'تهانينا! فزت في مزاد عليا انت امشي بعدي بمبلغ 1000.00 ريال. يمكنك الآن طلب خدمة لوجستية.', 'auction_won', '0', '\"{\\\"product_id\\\":11,\\\"bid_amount\\\":\\\"1000.00\\\",\\\"order_id\\\":4}\"', '2026-01-06 23:21:12', '2026-01-06 23:21:12');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('204', '4', 'انتهى المزاد', 'انتهى مزاد عليا انت امشي بعدي بنجاح. المبلغ النهائي: 1000.00 ريال', 'auction_ended', '1', '\"{\\\"product_id\\\":11,\\\"winner_id\\\":10,\\\"final_amount\\\":\\\"1000.00\\\",\\\"order_id\\\":4}\"', '2026-01-06 23:21:12', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('205', '7', 'مبروك! فزت في المزاد', 'تهانينا! فزت في مزاد ليش كذة بمبلغ 1200.00 ريال. يمكنك الآن طلب خدمة لوجستية.', 'auction_won', '0', '\"{\\\"product_id\\\":17,\\\"bid_amount\\\":\\\"1200.00\\\",\\\"order_id\\\":5}\"', '2026-01-06 23:26:00', '2026-01-06 23:26:00');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('206', '4', 'انتهى المزاد', 'انتهى مزاد ليش كذة بنجاح. المبلغ النهائي: 1200.00 ريال', 'auction_ended', '1', '\"{\\\"product_id\\\":17,\\\"winner_id\\\":7,\\\"final_amount\\\":\\\"1200.00\\\",\\\"order_id\\\":5}\"', '2026-01-06 23:26:00', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('207', '4', 'انتهى المزاد', 'انتهى مزاد يلا باشوف بدون مزايدات', 'auction_ended_no_bids', '1', '\"{\\\"product_id\\\":18}\"', '2026-01-06 23:37:00', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('208', '4', 'مزايدة جديدة', 'مزايدة جديدة على ضروري بمبلغ 600 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":19,\\\"bid_id\\\":41,\\\"amount\\\":\\\"600\\\"}\"', '2026-01-06 23:43:12', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('209', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على ضروري بمبلغ 600 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":19,\\\"bid_id\\\":41}\"', '2026-01-06 23:43:12', '2026-01-06 23:43:12');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('210', '4', 'مزايدة جديدة', 'مزايدة جديدة على ضروري بمبلغ 610 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":19,\\\"bid_id\\\":42,\\\"amount\\\":\\\"610\\\"}\"', '2026-01-06 23:43:33', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('211', '17', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على ضروري بمبلغ 610 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":19,\\\"bid_id\\\":42}\"', '2026-01-06 23:43:33', '2026-01-06 23:43:33');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('212', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 610 ريال', 'outbid', '0', '\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"610\\\"}\"', '2026-01-06 23:43:33', '2026-01-06 23:43:33');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('213', '4', 'مزايدة جديدة', 'مزايدة جديدة على ضروري بمبلغ 640 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":19,\\\"bid_id\\\":43,\\\"amount\\\":\\\"640\\\"}\"', '2026-01-06 23:43:48', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('214', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على ضروري بمبلغ 640 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":19,\\\"bid_id\\\":43}\"', '2026-01-06 23:43:48', '2026-01-06 23:43:48');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('215', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 640 ريال', 'outbid', '0', '\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"640\\\"}\"', '2026-01-06 23:43:48', '2026-01-06 23:43:48');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('216', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 640 ريال', 'outbid', '0', '\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"640\\\"}\"', '2026-01-06 23:43:48', '2026-01-06 23:43:48');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('217', '4', 'مزايدة جديدة', 'مزايدة جديدة على ضروري بمبلغ 680 ريال', 'new_bid', '1', '\"{\\\"product_id\\\":19,\\\"bid_id\\\":44,\\\"amount\\\":\\\"680\\\"}\"', '2026-01-06 23:44:13', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('218', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على ضروري بمبلغ 680 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":19,\\\"bid_id\\\":44}\"', '2026-01-06 23:44:13', '2026-01-06 23:44:13');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('219', '17', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 680 ريال', 'outbid', '0', '\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"680\\\"}\"', '2026-01-06 23:44:13', '2026-01-06 23:44:13');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('220', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 680 ريال', 'outbid', '0', '\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"680\\\"}\"', '2026-01-06 23:44:13', '2026-01-06 23:44:13');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('221', '10', 'مبروك! فزت في المزاد', 'تهانينا! فزت في مزاد ضروري بمبلغ 680.00 ريال. يمكنك الآن طلب خدمة لوجستية.', 'auction_won', '0', '\"{\\\"product_id\\\":19,\\\"bid_amount\\\":\\\"680.00\\\",\\\"order_id\\\":6}\"', '2026-01-06 23:47:00', '2026-01-06 23:47:00');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('222', '4', 'انتهى المزاد', 'انتهى مزاد ضروري بنجاح. المبلغ النهائي: 680.00 ريال', 'auction_ended', '1', '\"{\\\"product_id\\\":19,\\\"winner_id\\\":10,\\\"final_amount\\\":\\\"680.00\\\",\\\"order_id\\\":6}\"', '2026-01-06 23:47:00', '2026-01-07 00:36:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('223', '8', 'طلب جديد', 'لديك طلب جديد على منتج زيتوووووون بكمية 600 كيلو', 'new_order', '0', '\"{\\\"order_id\\\":7,\\\"product_id\\\":4,\\\"quantity\\\":\\\"600\\\"}\"', '2026-01-06 23:51:02', '2026-01-06 23:51:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('224', '10', 'تم إنشاء الطلب', 'تم إنشاء طلبك على منتج زيتوووووون بنجاح', 'order_created', '0', '\"{\\\"order_id\\\":7,\\\"product_id\\\":4}\"', '2026-01-06 23:51:02', '2026-01-06 23:51:02');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('225', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":20,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:08:38', '2026-02-05 02:08:38');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('226', '12', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":20,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:08:38', '2026-02-05 02:08:38');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('227', '14', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":20,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:08:38', '2026-02-05 02:08:38');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('228', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'تفاح\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":21,\\\"product_name\\\":\\\"\\\\u062a\\\\u0641\\\\u0627\\\\u062d\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:09:26', '2026-02-05 02:09:26');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('229', '12', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'تفاح\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":21,\\\"product_name\\\":\\\"\\\\u062a\\\\u0641\\\\u0627\\\\u062d\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:09:26', '2026-02-05 02:09:26');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('230', '14', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'تفاح\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":21,\\\"product_name\\\":\\\"\\\\u062a\\\\u0641\\\\u0627\\\\u062d\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:09:26', '2026-02-05 02:09:26');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('231', '4', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'موز\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":22,\\\"product_name\\\":\\\"\\\\u0645\\\\u0648\\\\u0632\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:10:19', '2026-02-05 02:10:19');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('232', '12', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'موز\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":22,\\\"product_name\\\":\\\"\\\\u0645\\\\u0648\\\\u0632\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:10:19', '2026-02-05 02:10:19');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('233', '14', 'منتج جديد بانتظار الموافقة', 'تم إضافة منتج جديد \'موز\' من قبل زيكو ويحتاج للموافقة', 'new_product', '0', '\"{\\\"product_id\\\":22,\\\"product_name\\\":\\\"\\\\u0645\\\\u0648\\\\u0632\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"', '2026-02-05 02:10:19', '2026-02-05 02:10:19');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('234', '8', 'تمت الموافقة على منتجك', 'تمت الموافقة على منتجك \'تفاح\' وأصبح متاحاً للعرض في المتجر', 'product_approved', '0', '\"{\\\"product_id\\\":21,\\\"product_name\\\":\\\"\\\\u062a\\\\u0641\\\\u0627\\\\u062d\\\"}\"', '2026-02-05 02:13:24', '2026-02-05 02:13:24');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('235', '8', 'تم رفض منتجك', 'تم رفض منتجك \'موز\'. السبب: لم يتم تحديد سبب', 'product_rejected', '0', '\"{\\\"product_id\\\":22,\\\"product_name\\\":\\\"\\\\u0645\\\\u0648\\\\u0632\\\",\\\"reason\\\":null}\"', '2026-02-05 02:13:46', '2026-02-05 02:13:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('236', '10', 'تم تأكيد الطلب', 'تم تأكيد طلبك على منتج زيتوووووون', 'order_confirmed', '0', '\"{\\\"order_id\\\":7,\\\"product_id\\\":4}\"', '2026-02-05 02:25:58', '2026-02-05 02:25:58');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('237', '8', 'استجابة لطلبك اللوجستي', 'تمت الاستجابة لطلبك اللوجستي #3. التكلفة المقدرة: 700 ريال', 'logistics_responded', '0', '\"{\\\"logistics_id\\\":3,\\\"estimated_cost\\\":700,\\\"admin_response\\\":\\\"\\\\u0647\\\\u0644 \\\\u0627\\\\u0644\\\\u0633\\\\u0639\\\\u0631 \\\\u0645\\\\u0646\\\\u0627\\\\u0633\\\\u0628 \\\\u0644\\\\u0643 \\\\u061f\\\",\\\"responded_at\\\":\\\"2026-02-05 02:47:37\\\"}\"', '2026-02-05 02:47:37', '2026-02-05 02:47:37');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('238', '4', 'قبول عرض لوجستي', 'قام زيكو بقبول العرض اللوجستي 3', 'logistics_accepted', '0', '\"{\\\"logistics_id\\\":3,\\\"buyer_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\",\\\"accepted_at\\\":\\\"2026-02-05 02:53:34\\\"}\"', '2026-02-05 02:53:34', '2026-02-05 02:53:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('239', '12', 'قبول عرض لوجستي', 'قام زيكو بقبول العرض اللوجستي 3', 'logistics_accepted', '0', '\"{\\\"logistics_id\\\":3,\\\"buyer_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\",\\\"accepted_at\\\":\\\"2026-02-05 02:53:34\\\"}\"', '2026-02-05 02:53:34', '2026-02-05 02:53:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('240', '14', 'قبول عرض لوجستي', 'قام زيكو بقبول العرض اللوجستي 3', 'logistics_accepted', '0', '\"{\\\"logistics_id\\\":3,\\\"buyer_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\",\\\"accepted_at\\\":\\\"2026-02-05 02:53:34\\\"}\"', '2026-02-05 02:53:34', '2026-02-05 02:53:34');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('241', '8', 'استجابة لطلبك اللوجستي', 'تمت الاستجابة لطلبك اللوجستي #4. التكلفة المقدرة: 2800 ريال', 'logistics_responded', '0', '\"{\\\"logistics_id\\\":4,\\\"estimated_cost\\\":2800,\\\"admin_response\\\":\\\"\\\\u0647\\\\u0644 \\\\u0627\\\\u0644\\\\u0643\\\\u0645\\\\u064a\\\\u0629 \\\\u0627\\\\u0643\\\\u0628\\\\u0631 \\\\u0627\\\\u0645 \\\\u0623\\\\u0642\\\\u0644 \\\\u061f\\\",\\\"responded_at\\\":\\\"2026-02-05 02:56:46\\\"}\"', '2026-02-05 02:56:46', '2026-02-05 02:56:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('242', '4', 'رفض عرض لوجستي', 'قام زيكو برفض العرض اللوجستي #4', 'logistics_rejected', '0', '\"{\\\"logistics_id\\\":4,\\\"buyer_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\",\\\"reason\\\":\\\"\\\\u064a\\\\u0627 \\\\u0631\\\\u062c\\\\u0627\\\\u0644 \\\\u062e\\\\u0627\\\\u0641 \\\\u0627\\\\u0644\\\\u0644\\\\u0647 \\\\u0627\\\\u0646\\\\u062a \\\\u0645\\\\u0634\\\\u0639\\\\u0628 \\\\u0632\\\\u064a\\\\u0627\\\\u062f\\\\u0629 \\\\u0648\\\\u0647\\\\u0630\\\\u0627 \\\\u0627\\\\u0644\\\\u0630\\\\u064a \\\\u0628\\\\u0627\\\\u064a\\\\u0643\\\\u0648\\\\u0646 \\\\u0631\\\\u062f \\\\u0627\\\\u0644\\\\u0645\\\\u0632\\\\u0627\\\\u0631\\\\u0639 \\\\u0639\\\\u0644\\\\u0649 \\\\u0627\\\\u0644\\\\u0645\\\\u062f\\\\u064a\\\\u0631 \\\\u0628\\\\u0639\\\\u062f \\\\u0645\\\\u0627 \\\\u064a\\\\u062d\\\\u062f\\\\u062f \\\\u0644\\\\u0647 \\\\u0627\\\\u0644\\\\u0633\\\\u0639\\\\u0631\\\",\\\"rejected_at\\\":\\\"2026-02-05 03:01:46\\\"}\"', '2026-02-05 03:01:46', '2026-02-05 03:01:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('243', '12', 'رفض عرض لوجستي', 'قام زيكو برفض العرض اللوجستي #4', 'logistics_rejected', '0', '\"{\\\"logistics_id\\\":4,\\\"buyer_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\",\\\"reason\\\":\\\"\\\\u064a\\\\u0627 \\\\u0631\\\\u062c\\\\u0627\\\\u0644 \\\\u062e\\\\u0627\\\\u0641 \\\\u0627\\\\u0644\\\\u0644\\\\u0647 \\\\u0627\\\\u0646\\\\u062a \\\\u0645\\\\u0634\\\\u0639\\\\u0628 \\\\u0632\\\\u064a\\\\u0627\\\\u062f\\\\u0629 \\\\u0648\\\\u0647\\\\u0630\\\\u0627 \\\\u0627\\\\u0644\\\\u0630\\\\u064a \\\\u0628\\\\u0627\\\\u064a\\\\u0643\\\\u0648\\\\u0646 \\\\u0631\\\\u062f \\\\u0627\\\\u0644\\\\u0645\\\\u0632\\\\u0627\\\\u0631\\\\u0639 \\\\u0639\\\\u0644\\\\u0649 \\\\u0627\\\\u0644\\\\u0645\\\\u062f\\\\u064a\\\\u0631 \\\\u0628\\\\u0639\\\\u062f \\\\u0645\\\\u0627 \\\\u064a\\\\u062d\\\\u062f\\\\u062f \\\\u0644\\\\u0647 \\\\u0627\\\\u0644\\\\u0633\\\\u0639\\\\u0631\\\",\\\"rejected_at\\\":\\\"2026-02-05 03:01:46\\\"}\"', '2026-02-05 03:01:46', '2026-02-05 03:01:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('244', '14', 'رفض عرض لوجستي', 'قام زيكو برفض العرض اللوجستي #4', 'logistics_rejected', '0', '\"{\\\"logistics_id\\\":4,\\\"buyer_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\",\\\"reason\\\":\\\"\\\\u064a\\\\u0627 \\\\u0631\\\\u062c\\\\u0627\\\\u0644 \\\\u062e\\\\u0627\\\\u0641 \\\\u0627\\\\u0644\\\\u0644\\\\u0647 \\\\u0627\\\\u0646\\\\u062a \\\\u0645\\\\u0634\\\\u0639\\\\u0628 \\\\u0632\\\\u064a\\\\u0627\\\\u062f\\\\u0629 \\\\u0648\\\\u0647\\\\u0630\\\\u0627 \\\\u0627\\\\u0644\\\\u0630\\\\u064a \\\\u0628\\\\u0627\\\\u064a\\\\u0643\\\\u0648\\\\u0646 \\\\u0631\\\\u062f \\\\u0627\\\\u0644\\\\u0645\\\\u0632\\\\u0627\\\\u0631\\\\u0639 \\\\u0639\\\\u0644\\\\u0649 \\\\u0627\\\\u0644\\\\u0645\\\\u062f\\\\u064a\\\\u0631 \\\\u0628\\\\u0639\\\\u062f \\\\u0645\\\\u0627 \\\\u064a\\\\u062d\\\\u062f\\\\u062f \\\\u0644\\\\u0647 \\\\u0627\\\\u0644\\\\u0633\\\\u0639\\\\u0631\\\",\\\"rejected_at\\\":\\\"2026-02-05 03:01:46\\\"}\"', '2026-02-05 03:01:46', '2026-02-05 03:01:46');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('245', '8', 'مزايدة جديدة', 'مزايدة جديدة على موز  للبيع بمبلغ 190 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":45,\\\"amount\\\":\\\"190\\\"}\"', '2026-02-05 03:16:33', '2026-02-05 03:16:33');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('246', '15', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على موز  للبيع بمبلغ 190 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":45}\"', '2026-02-05 03:16:33', '2026-02-05 03:16:33');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('247', '8', 'مزايدة جديدة', 'مزايدة جديدة على موز  للبيع بمبلغ 250 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":46,\\\"amount\\\":\\\"250\\\"}\"', '2026-02-05 03:16:54', '2026-02-05 03:16:54');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('248', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على موز  للبيع بمبلغ 250 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":46}\"', '2026-02-05 03:16:54', '2026-02-05 03:16:54');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('249', '15', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 250 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"250\\\"}\"', '2026-02-05 03:16:54', '2026-02-05 03:16:54');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('250', '8', 'مزايدة جديدة', 'مزايدة جديدة على موز  للبيع بمبلغ 350 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":47,\\\"amount\\\":\\\"350\\\"}\"', '2026-02-05 03:17:06', '2026-02-05 03:17:06');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('251', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على موز  للبيع بمبلغ 350 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":47}\"', '2026-02-05 03:17:06', '2026-02-05 03:17:06');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('252', '15', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 350 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"350\\\"}\"', '2026-02-05 03:17:06', '2026-02-05 03:17:06');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('253', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 350 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"350\\\"}\"', '2026-02-05 03:17:06', '2026-02-05 03:17:06');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('254', '8', 'مزايدة جديدة', 'مزايدة جديدة على موز  للبيع بمبلغ 450 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":48,\\\"amount\\\":\\\"450\\\"}\"', '2026-02-05 03:17:26', '2026-02-05 03:17:26');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('255', '15', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على موز  للبيع بمبلغ 450 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":48}\"', '2026-02-05 03:17:26', '2026-02-05 03:17:26');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('256', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 450 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"450\\\"}\"', '2026-02-05 03:17:26', '2026-02-05 03:17:26');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('257', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 450 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"450\\\"}\"', '2026-02-05 03:17:26', '2026-02-05 03:17:26');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('258', '8', 'مزايدة جديدة', 'مزايدة جديدة على موز  للبيع بمبلغ 550 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":49,\\\"amount\\\":\\\"550\\\"}\"', '2026-02-05 03:17:39', '2026-02-05 03:17:39');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('259', '7', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على موز  للبيع بمبلغ 550 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":49}\"', '2026-02-05 03:17:39', '2026-02-05 03:17:39');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('260', '15', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 550 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"550\\\"}\"', '2026-02-05 03:17:39', '2026-02-05 03:17:39');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('261', '10', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 550 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"550\\\"}\"', '2026-02-05 03:17:39', '2026-02-05 03:17:39');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('262', '8', 'مزايدة جديدة', 'مزايدة جديدة على موز  للبيع بمبلغ 900 ريال', 'new_bid', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":50,\\\"amount\\\":\\\"900\\\"}\"', '2026-02-05 03:17:53', '2026-02-05 03:17:53');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('263', '10', 'تم تقديم مزايدتك', 'تم تقديم مزايدتك على موز  للبيع بمبلغ 900 ريال بنجاح', 'bid_placed', '0', '\"{\\\"product_id\\\":8,\\\"bid_id\\\":50}\"', '2026-02-05 03:17:53', '2026-02-05 03:17:53');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('264', '15', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 900 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"900\\\"}\"', '2026-02-05 03:17:53', '2026-02-05 03:17:53');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `data`, `created_at`, `updated_at`) VALUES ('265', '7', 'تم تجاوز مزايدتك', 'تم تجاوز مزايدتك على موز  للبيع. المزايدة الجديدة: 900 ريال', 'outbid', '0', '\"{\\\"product_id\\\":8,\\\"new_bid_amount\\\":\\\"900\\\"}\"', '2026-02-05 03:17:53', '2026-02-05 03:17:53');


-- Table: orders
DROP TABLE IF EXISTS `orders`;

CREATE TABLE `orders` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `buyer_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `delivery_method` varchar(255) NOT NULL DEFAULT 'logistics',
  `contact_seller` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_buyer_id_foreign` (`buyer_id`),
  KEY `orders_product_id_foreign` (`product_id`),
  CONSTRAINT `orders_buyer_id_foreign` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orders_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `orders`
INSERT INTO `orders` (`id`, `buyer_id`, `product_id`, `quantity`, `total_price`, `status`, `delivery_method`, `contact_seller`, `created_at`, `updated_at`) VALUES ('1', '7', '3', '30.00', '3000.00', 'processing', 'logistics', '0', '2025-12-24 01:02:00', '2025-12-24 01:15:16');
INSERT INTO `orders` (`id`, `buyer_id`, `product_id`, `quantity`, `total_price`, `status`, `delivery_method`, `contact_seller`, `created_at`, `updated_at`) VALUES ('2', '7', '2', '40.00', '4000.00', 'cancelled', 'logistics', '0', '2025-12-24 01:30:44', '2025-12-24 01:47:23');
INSERT INTO `orders` (`id`, `buyer_id`, `product_id`, `quantity`, `total_price`, `status`, `delivery_method`, `contact_seller`, `created_at`, `updated_at`) VALUES ('3', '10', '5', '800.00', '200000.00', 'confirmed', 'logistics', '0', '2026-01-03 11:34:47', '2026-01-03 11:59:31');
INSERT INTO `orders` (`id`, `buyer_id`, `product_id`, `quantity`, `total_price`, `status`, `delivery_method`, `contact_seller`, `created_at`, `updated_at`) VALUES ('4', '10', '11', '100.00', '1000.00', 'processing', 'to_be_determined', '0', '2026-01-06 23:21:12', '2026-01-06 23:21:12');
INSERT INTO `orders` (`id`, `buyer_id`, `product_id`, `quantity`, `total_price`, `status`, `delivery_method`, `contact_seller`, `created_at`, `updated_at`) VALUES ('5', '7', '17', '600.00', '1200.00', 'pending', 'to_be_determined', '0', '2026-01-06 23:26:00', '2026-01-06 23:26:00');
INSERT INTO `orders` (`id`, `buyer_id`, `product_id`, `quantity`, `total_price`, `status`, `delivery_method`, `contact_seller`, `created_at`, `updated_at`) VALUES ('6', '10', '19', '900.00', '680.00', 'pending', 'to_be_determined', '0', '2026-01-06 23:47:00', '2026-01-06 23:47:00');
INSERT INTO `orders` (`id`, `buyer_id`, `product_id`, `quantity`, `total_price`, `status`, `delivery_method`, `contact_seller`, `created_at`, `updated_at`) VALUES ('7', '10', '4', '600.00', '150000.00', 'confirmed', 'logistics', '0', '2026-01-06 23:51:01', '2026-02-05 02:25:58');


-- Table: password_reset_tokens
DROP TABLE IF EXISTS `password_reset_tokens`;

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Table: permissions
DROP TABLE IF EXISTS `permissions`;

CREATE TABLE `permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Table: personal_access_tokens
DROP TABLE IF EXISTS `personal_access_tokens`;

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `personal_access_tokens`
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('5', 'App\\Models\\User', '5', 'auth-token', 'e534102e213cdf2fc36efd682c91a2c7441f85afa5303e2066bff6c42bc3dbd8', '[\"*\"]', '2025-12-24 00:26:16', NULL, '2025-12-24 00:21:56', '2025-12-24 00:26:16');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('6', 'App\\Models\\User', '8', 'auth-token', 'e01b25ba272503b066f8895af4473b30e7b64d754b7f406f5a19f2076b800670', '[\"*\"]', '2025-12-24 00:44:40', NULL, '2025-12-24 00:28:26', '2025-12-24 00:44:40');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('7', 'App\\Models\\User', '7', 'auth-token', 'b3cd10b8e1454305ecedab2fe21ded7928ae52e59b3d3db687eb105dcfa0138e', '[\"*\"]', '2025-12-24 01:02:00', NULL, '2025-12-24 00:47:25', '2025-12-24 01:02:00');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('8', 'App\\Models\\User', '8', 'auth-token', 'bb8d15f6ebb521bca06edbe052c9380ac73e3cd9e4cdede364619f23864f4d52', '[\"*\"]', '2025-12-24 01:17:32', NULL, '2025-12-24 01:05:29', '2025-12-24 01:17:32');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('9', 'App\\Models\\User', '7', 'auth-token', 'f70bfff50dfb497614e49c7a8e26249fcab230f21194c122d4dfd567564f640c', '[\"*\"]', '2025-12-24 01:32:12', NULL, '2025-12-24 01:21:18', '2025-12-24 01:32:12');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('10', 'App\\Models\\User', '8', 'auth-token', '81c5e27b8db6016d4943901892bb97bfc79228100803db1c0b31ee85dc9a96b8', '[\"*\"]', '2025-12-24 01:37:27', NULL, '2025-12-24 01:33:16', '2025-12-24 01:37:27');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('11', 'App\\Models\\User', '8', 'auth-token', '4ff9df35ac1ba359c13df357d39094bbf3ca41ea599a0cb28b9e9a175d361e76', '[\"*\"]', '2025-12-24 02:57:48', NULL, '2025-12-24 01:37:53', '2025-12-24 02:57:48');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('13', 'App\\Models\\User', '8', 'auth-token', 'c696b0ce73d9b5dbbbbf2156fba041dedd470540e1f2cb1748f0b3268c3ed926', '[\"*\"]', '2025-12-27 23:40:59', NULL, '2025-12-27 23:24:51', '2025-12-27 23:40:59');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('14', 'App\\Models\\User', '6', 'auth-token', '79c0808a4e4d67b3c34466d0950f5e6a76958252baf6ff17f886a460b028edb2', '[\"*\"]', '2025-12-27 23:48:35', NULL, '2025-12-27 23:45:09', '2025-12-27 23:48:35');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('15', 'App\\Models\\User', '8', 'auth-token', 'd1bbb55e4eb8907911c1776b14eac3c84e302c6a97092d274a4f03b50b8bb197', '[\"*\"]', '2025-12-28 01:04:54', NULL, '2025-12-27 23:49:16', '2025-12-28 01:04:54');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('16', 'App\\Models\\User', '8', 'auth-token', 'ce87b959851b49459300e7ebd90831d418c933a78fdabc299b921b05597608b6', '[\"*\"]', '2025-12-28 01:08:25', NULL, '2025-12-28 01:05:47', '2025-12-28 01:08:25');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('17', 'App\\Models\\User', '9', 'auth-token', 'f4bc076be119d63fef05c99272bfdda699fa96f4146830f27e5176a4210569b8', '[\"*\"]', '2025-12-28 01:17:45', NULL, '2025-12-28 01:12:00', '2025-12-28 01:17:45');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('18', 'App\\Models\\User', '8', 'auth-token', 'fcf928c29faf75cab6b894af8c7b10e0efb7224277f721c5f7b3213d89f7a95f', '[\"*\"]', '2025-12-28 01:29:14', NULL, '2025-12-28 01:19:51', '2025-12-28 01:29:14');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('19', 'App\\Models\\User', '11', 'auth-token', '697cf7c5afdd82ba5b245d9a94bf6d6a0f728d0b2fed0859acf82a2290b7bf1f', '[\"*\"]', '2025-12-28 01:47:11', NULL, '2025-12-28 01:44:27', '2025-12-28 01:47:11');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('20', 'App\\Models\\User', '9', 'auth-token', '84efcc00fe838fa7106064eaca5dc9d3b2e50b984ee1a3bc20b86fc3f4045117', '[\"*\"]', '2025-12-28 01:52:09', NULL, '2025-12-28 01:48:48', '2025-12-28 01:52:09');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('21', 'App\\Models\\User', '6', 'auth-token', '87a7c4fb4a34c186c2cd1e053641490045693dd4f7a32ac93f22f78d7a195eda', '[\"*\"]', '2025-12-28 01:55:09', NULL, '2025-12-28 01:54:34', '2025-12-28 01:55:09');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('22', 'App\\Models\\User', '13', 'auth-token', '6a837944a1d70077b1589f52c8c15c120292d3d59d573150139f445b81575de4', '[\"*\"]', '2025-12-28 02:01:22', NULL, '2025-12-28 01:56:34', '2025-12-28 02:01:22');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('23', 'App\\Models\\User', '11', 'auth-token', 'f5a2cb8f2147d6dbd06d920eb00554226422093c1ec458bdbdb6e25fbf8437ec', '[\"*\"]', '2025-12-28 02:03:23', NULL, '2025-12-28 02:02:39', '2025-12-28 02:03:23');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('24', 'App\\Models\\User', '11', 'auth-token', '728f48e5f2d6b999b96124e6523b6b0eaa27d7d6f21dab52d4194d5a3b6d6a6c', '[\"*\"]', NULL, NULL, '2025-12-28 04:15:28', '2025-12-28 04:15:28');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('26', 'App\\Models\\User', '11', 'auth-token', '77b9b58fe3c01b051fd27e9d95beb96448dcaa03ae1251a1015f1531b95422d2', '[\"*\"]', '2025-12-28 04:46:30', NULL, '2025-12-28 04:44:09', '2025-12-28 04:46:30');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('27', 'App\\Models\\User', '11', 'auth-token', '00e166af7dc167c466f3efee8df6a1f7ab37912cca513836a99c86fa54b8883b', '[\"*\"]', '2025-12-28 04:48:28', NULL, '2025-12-28 04:47:58', '2025-12-28 04:48:28');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('29', 'App\\Models\\User', '7', 'auth-token', '644447a6ebc999555fa5a74474dffbda71aab0615aaae37f18f9d849cad2bc86', '[\"*\"]', '2025-12-28 08:42:29', NULL, '2025-12-28 05:01:40', '2025-12-28 08:42:29');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('30', 'App\\Models\\User', '10', 'auth-token', '5968751f3bea7c81db5a78da81acba5512c732cc95a81cccc5ae3dcbc829381d', '[\"*\"]', '2025-12-28 08:39:02', NULL, '2025-12-28 05:01:55', '2025-12-28 08:39:02');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('31', 'App\\Models\\User', '11', 'auth-token', '11624e1a0a7e42ad5f2367745834c5548e83013287ad3a3424e5f1293a561910', '[\"*\"]', '2025-12-28 08:32:21', NULL, '2025-12-28 05:05:14', '2025-12-28 08:32:21');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('33', 'App\\Models\\User', '7', 'auth-token', 'bb864b5e9cb9df6f595e941fc4bae8780e3b03b87d9a62f75a1dbefb36502063', '[\"*\"]', '2025-12-28 09:04:26', NULL, '2025-12-28 08:55:53', '2025-12-28 09:04:26');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('34', 'App\\Models\\User', '11', 'auth-token', '721235f85db4fa6db8fb53af45f4cd306bab3f01ead00543b63dd8263251b611', '[\"*\"]', '2025-12-29 13:39:20', NULL, '2025-12-29 13:31:57', '2025-12-29 13:39:20');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('35', 'App\\Models\\User', '6', 'auth-token', '7b22a579a56bc246cb730d2df304cedc640bdd90419bf28e5d2e914f6c916800', '[\"*\"]', '2025-12-29 13:38:48', NULL, '2025-12-29 13:34:07', '2025-12-29 13:38:48');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('39', 'App\\Models\\User', '10', 'auth-token', 'ec70b4112ecde03c4d856194a8e924b23b32a439495b89a9480454edc64352e6', '[\"*\"]', '2026-01-03 11:49:07', NULL, '2026-01-03 11:19:35', '2026-01-03 11:49:07');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('40', 'App\\Models\\User', '8', 'auth-token', 'f34c395af5ac32f32151da01ad0ad39a4e76ca8a05f461cd8a3566d7d8170160', '[\"*\"]', '2026-01-03 11:39:31', NULL, '2026-01-03 11:38:16', '2026-01-03 11:39:31');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('43', 'App\\Models\\User', '10', 'auth-token', '6b07ed32e21dbea8051bb2a026982a9f935b0b21aaab9991a0448a797c6f9454', '[\"*\"]', '2026-01-03 13:43:31', NULL, '2026-01-03 12:59:30', '2026-01-03 13:43:31');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('44', 'App\\Models\\User', '7', 'auth-token', '81d98d34aa6b5539c5ade10fb486a97620ede7d8a817c323c59270100da6cb4d', '[\"*\"]', '2026-01-03 13:08:21', NULL, '2026-01-03 12:59:45', '2026-01-03 13:08:21');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('45', 'App\\Models\\User', '10', 'auth-token', 'bb1ad4c0aaef2858e7861a39a1d0fbc867aea3dce24590ce67e0aaa328b981ce', '[\"*\"]', '2026-01-03 13:45:48', NULL, '2026-01-03 13:44:17', '2026-01-03 13:45:48');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('46', 'App\\Models\\User', '7', 'auth-token', '187d00e63396f7f4f28dbf048d6e5fca5d800852708aa8f4be1af2785619fd1f', '[\"*\"]', '2026-01-03 14:15:05', NULL, '2026-01-03 13:46:03', '2026-01-03 14:15:05');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('47', 'App\\Models\\User', '15', 'auth-token', '66bfb89dbd43588a725f7678a7c8c99005b5c647dc29a753120b12a8ce0c841a', '[\"*\"]', '2026-01-03 14:08:44', NULL, '2026-01-03 13:46:32', '2026-01-03 14:08:44');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('49', 'App\\Models\\User', '8', 'auth-token', 'b4a29586d6c4950dd5de82a0e5615f9a00dc954506828de2c25d9e5d5abbdb4e', '[\"*\"]', '2026-01-03 14:42:19', NULL, '2026-01-03 14:41:22', '2026-01-03 14:42:19');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('50', 'App\\Models\\User', '10', 'auth-token', '3c2d9f4507c91efa10d92d282d1d729ec707461eede8e6be17164a98b2bc1c98', '[\"*\"]', '2026-01-06 22:06:10', NULL, '2026-01-06 21:37:42', '2026-01-06 22:06:10');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('51', 'App\\Models\\User', '7', 'auth-token', '1718ccbb44f454610a4d540266dbcb5ea4b1296f2af2337520e3cf651bd2ebef', '[\"*\"]', '2026-01-06 22:02:56', NULL, '2026-01-06 21:37:56', '2026-01-06 22:02:56');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('52', 'App\\Models\\User', '17', 'auth-token', '5f21186de3afcf77269bb9a57f51a377273eba390c6c53a834d9a06f29e80fa0', '[\"*\"]', '2026-01-06 21:53:00', NULL, '2026-01-06 21:38:13', '2026-01-06 21:53:00');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('53', 'App\\Models\\User', '7', 'auth-token', 'fcc45295727603c6fca976fb84ff69d7a60df5ee47b991bc1c732a0cbe9c7092', '[\"*\"]', '2026-01-06 23:43:48', NULL, '2026-01-06 22:45:23', '2026-01-06 23:43:48');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('54', 'App\\Models\\User', '10', 'auth-token', '73e7636157979d20f7f9595d1240e70b24678d595d179588580dec7e8174fe2b', '[\"*\"]', '2026-01-06 23:54:13', NULL, '2026-01-06 22:45:39', '2026-01-06 23:54:13');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('55', 'App\\Models\\User', '17', 'auth-token', 'f0af9dd6162faf8565646896db1ffa20c228f62f3b228da6939b3c2f9d431d95', '[\"*\"]', '2026-01-06 23:43:33', NULL, '2026-01-06 22:45:59', '2026-01-06 23:43:33');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('60', 'App\\Models\\User', '12', 'auth-token', '4bc3ee92f4949c81cd084f7be6a6f33460ed1d9c65506d9cb3cea8c4ac976750', '[\"*\"]', NULL, NULL, '2026-01-20 03:45:17', '2026-01-20 03:45:17');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('70', 'App\\Models\\User', '4', 'auth-token', 'b989b59e2714ba6a86ae60d5bae94598c383776db7970089fc9c4a62d8ed032d', '[\"*\"]', '2026-02-05 03:18:35', NULL, '2026-01-20 04:29:07', '2026-02-05 03:18:35');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('71', 'App\\Models\\User', '10', 'auth-token', '2c4522009cd5ea0a7b1395f6cade6fa57f2879db76b958ede1e5fd865a99cea1', '[\"*\"]', NULL, NULL, '2026-01-20 04:36:01', '2026-01-20 04:36:01');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('72', 'App\\Models\\User', '8', 'auth-token', 'b560dd3ab208964e7287d30f061fdeb09a7b4516e84bd192fc8ecc6edf6fd580', '[\"*\"]', '2026-02-05 03:01:46', NULL, '2026-02-05 02:02:36', '2026-02-05 03:01:46');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('73', 'App\\Models\\User', '10', 'auth-token', '3883385a818ab658c81ef3e608e12701bb8d6e385151e8c5eed4bef4939b30aa', '[\"*\"]', '2026-02-05 03:17:53', NULL, '2026-02-05 03:10:59', '2026-02-05 03:17:53');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('74', 'App\\Models\\User', '7', 'auth-token', '9e5753e1d2ca7177e5ea4d770e80db32d3fcad298126366dfb3e9468da10fb74', '[\"*\"]', '2026-02-05 03:17:39', NULL, '2026-02-05 03:11:13', '2026-02-05 03:17:39');
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES ('75', 'App\\Models\\User', '15', 'auth-token', 'd75d06b5221bfdb72e2b5c9cfae38d535e0331e3df947557d17422a8ea022c97', '[\"*\"]', '2026-02-05 03:17:26', NULL, '2026-02-05 03:11:43', '2026-02-05 03:17:26');


-- Table: products
DROP TABLE IF EXISTS `products`;

CREATE TABLE `products` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `seller_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `land_area` decimal(10,2) DEFAULT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit` varchar(255) NOT NULL,
  `location` varchar(255) NOT NULL,
  `sales_method` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `admin_approval_date` timestamp NULL DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `min_bid` decimal(10,2) DEFAULT NULL,
  `auction_start` timestamp NULL DEFAULT NULL,
  `auction_end` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_seller_id_foreign` (`seller_id`),
  CONSTRAINT `products_seller_id_foreign` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `products`
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('1', '5', 'موز', 'جرب من موزنا ومستحيل تندم', 'فواكه', NULL, NULL, '100.00', 'كيلو', 'بني مطر', 'store', 'rejected', NULL, NULL, '100.00', NULL, NULL, NULL, '2025-12-24 00:26:16', '2026-01-03 11:24:33');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('2', '8', 'تفاح', 'جرب', 'فواكه', NULL, NULL, '50.00', 'طن', 'بني الحارث', 'store', 'approved', '2025-12-24 00:43:30', NULL, '100.00', NULL, NULL, NULL, '2025-12-24 00:29:14', '2025-12-24 01:47:23');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('3', '8', 'جوافة', 'جرب', 'فواكه', NULL, NULL, '20.00', 'طن', 'بني الحارث', 'store', 'approved', NULL, NULL, '100.00', NULL, NULL, NULL, '2025-12-24 00:34:48', '2025-12-24 01:02:00');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('4', '8', 'زيتوووووون', 'جرب', 'فواكه', NULL, NULL, '200.00', 'كيلو', 'بني الحارث', 'store', 'approved', '2026-01-03 11:23:16', NULL, '250.00', NULL, NULL, NULL, '2025-12-24 01:49:42', '2026-01-06 23:51:01');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('5', '8', 'عمبروت', 'ماشاء الله', 'فواكه', NULL, NULL, '0.00', 'كيلو', 'بني الحارث', 'store', 'approved', '2026-01-03 11:23:07', NULL, '250.00', NULL, NULL, NULL, '2025-12-24 02:06:03', '2026-01-03 11:34:47');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('6', '8', 'عمبروت', 'ماشاء الله', 'فواكه', NULL, NULL, '900.00', 'كيلو', 'بني الحارث', 'auction', 'rejected', NULL, NULL, NULL, '250.00', NULL, NULL, '2025-12-24 02:11:28', '2025-12-24 02:20:19');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('7', '8', 'مزاد علني', 'شوف وزايد', 'fruits', NULL, NULL, '900.00', 'كيلو', 'بني الحارث', 'auction', 'closed', '2025-12-28 02:32:30', NULL, NULL, '100.00', '2026-01-06 21:37:00', '2026-01-06 21:47:00', '2025-12-24 02:14:39', '2026-01-06 21:52:14');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('8', '8', 'موز  للبيع', 'مزاد علني يبدأ', 'fruits', NULL, NULL, '500.00', 'كيلو', 'خولان الطيال', 'auction', 'approved', '2025-12-28 02:35:14', NULL, NULL, '100.00', '2026-02-05 02:00:00', '2026-02-12 02:00:00', '2025-12-24 02:15:26', '2026-02-05 01:58:18');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('9', '8', 'عمبروت', 'ماشاء الله', 'فواكه', NULL, NULL, '900.00', 'كيلو', 'بني الحارث', 'auction', 'rejected', NULL, NULL, NULL, '400.00', NULL, NULL, '2025-12-24 02:15:34', '2026-01-03 11:24:21');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('11', '4', 'عليا انت امشي بعدي', 'جبن مالح وفاصولياء', 'grains', NULL, NULL, '100.00', 'كيلو', 'بيروت', 'auction', 'closed', NULL, NULL, NULL, '90.00', '2026-01-06 23:11:00', '2026-01-06 23:15:00', '2025-12-24 02:51:09', '2026-01-06 23:21:12');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('12', '11', 'طري طري', 'طماطم عضوية طازجة من مزارع صنعاء', 'vegetables', NULL, NULL, '8.00', 'طن', 'صنعاء', 'auction', 'closed', '2025-12-28 05:06:16', NULL, NULL, '700000.00', '2026-01-03 13:05:00', '2026-01-03 13:15:00', '2025-12-28 05:06:06', '2026-01-06 21:52:14');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('13', '11', 'الان باجي اجرب', 'طماطم عضوية طازجة من مزارع صنعاء', 'vegetables', NULL, NULL, '500.00', 'كيلو', 'صنعاء', 'auction', 'closed', '2025-12-28 05:13:36', NULL, NULL, '800.00', '2026-01-06 23:03:00', '2026-01-06 23:10:00', '2025-12-28 05:13:23', '2026-01-06 23:01:10');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('15', '11', 'مزاد طماطم عضوية', 'طماطم عضوية طازجة من مزارع صنعاء', 'خضروات', NULL, NULL, '500.00', 'كجم', 'صنعاء', 'auction', 'closed', '2025-12-28 08:32:50', NULL, NULL, '5000.00', '2025-12-28 08:35:00', '2025-12-28 08:40:00', '2025-12-28 08:32:21', '2026-01-06 21:52:14');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('17', '4', 'ليش كذة', 'طماطم لذيذة', 'vegetables', NULL, NULL, '600.00', 'كيلو', 'تعز', 'auction', 'closed', NULL, NULL, NULL, '800.00', '2026-01-06 23:14:00', '2026-01-06 23:26:00', '2026-01-03 13:41:07', '2026-01-06 23:26:00');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('18', '4', 'يلا باشوف', 'زيتون جنان', 'fruits', NULL, NULL, '700.00', 'كيلو', 'ذمار', 'auction', 'closed', NULL, NULL, NULL, '500.00', '2026-01-06 23:33:00', '2026-01-06 23:37:00', '2026-01-06 23:31:03', '2026-01-06 23:37:00');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('19', '4', 'ضروري', 'زيتون بلدي', 'fruits', NULL, NULL, '900.00', 'كيلو', 'صنعاء', 'auction', 'closed', NULL, NULL, NULL, '400.00', '2026-01-06 23:42:00', '2026-01-06 23:47:00', '2026-01-06 23:39:32', '2026-01-06 23:47:00');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('20', '8', 'عمبروت', NULL, 'فواكة', NULL, NULL, '7.00', 'طن', 'حزيز', 'store', 'pending', NULL, NULL, '1000.00', NULL, NULL, NULL, '2026-02-05 02:08:38', '2026-02-05 02:08:38');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('21', '8', 'تفاح', NULL, 'فواكة', NULL, NULL, '70.00', 'كيلو', 'القيضي', 'store', 'approved', '2026-02-05 02:13:24', NULL, '280.00', NULL, NULL, NULL, '2026-02-05 02:09:26', '2026-02-05 02:13:24');
INSERT INTO `products` (`id`, `seller_id`, `name`, `description`, `type`, `image_url`, `land_area`, `quantity`, `unit`, `location`, `sales_method`, `status`, `admin_approval_date`, `rejection_reason`, `price`, `min_bid`, `auction_start`, `auction_end`, `created_at`, `updated_at`) VALUES ('22', '8', 'موز', NULL, 'فواكة', NULL, NULL, '18.00', 'كيلو', 'الاصبحي', 'store', 'rejected', NULL, NULL, '300.00', NULL, NULL, NULL, '2026-02-05 02:10:19', '2026-02-05 02:13:46');


-- Table: role_has_permissions
DROP TABLE IF EXISTS `role_has_permissions`;

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `role_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- Table: roles
DROP TABLE IF EXISTS `roles`;

CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `roles`
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES ('1', 'admin', 'web', '2025-12-20 05:57:53', '2025-12-20 05:57:53');
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES ('2', 'farmer', 'web', '2025-12-20 05:57:53', '2025-12-20 05:57:53');
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES ('3', 'buyer', 'web', '2025-12-20 05:57:53', '2025-12-20 05:57:53');
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES ('4', 'consultant', 'web', '2025-12-20 05:57:53', '2025-12-20 05:57:53');


-- Table: sessions
DROP TABLE IF EXISTS `sessions`;

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `sessions`
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES ('Xo0E0OTXmZBnceRqYE0h44WLJ6HOTINZjuZLMhpC', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzdYZFo1SEk3VGZNZzFSUkpKUFNjb0g5VWR6eFFYclVsMmNoSndxVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VycyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', '1770250678');


-- Table: users
DROP TABLE IF EXISTS `users`;

CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `phone` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `governorate` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `national_id` varchar(255) DEFAULT NULL,
  `user_type` varchar(255) DEFAULT NULL,
  `buyer_type` varchar(255) DEFAULT NULL,
  `institution_name` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `experience_years` int(11) DEFAULT NULL,
  `farming_type` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_phone_unique` (`phone`),
  UNIQUE KEY `users_national_id_unique` (`national_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data for table `users`
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('4', 'محمد احمد الجنيد', 'mohammed.ahmed@gmail.com', NULL, '$2y$12$ZulQ/loioghqY6pxrTt09.1LaINv0CLS3pcAfaRQruZwowwTfLT8a', 'admin', '1', '779991596', 'صنعاء', 'الاصبحي', NULL, NULL, '99999999', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-20 05:59:33', '2025-12-20 05:59:33');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('5', 'حمزة الجنيد', 'hamza@gmail.com', NULL, '$2y$12$ykHskKKbe38GE9GBNuD2/eabaJhGYkkDaI0HYc/TyklieXYr0G2em', 'farmer', '1', '773851779', 'صنعاء', 'الاصبحي', NULL, NULL, '000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-20 06:01:03', '2025-12-20 06:01:03');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('6', 'مرتضى الجنيد', 'murtada@gmail.com', NULL, '$2y$12$APTzBpux0Mk7mfAY6msAk.pka7sKwv4R0foLn.a9X8M6QOv2Xigsi', 'consultant', '1', '774724006', 'صنعاء', 'اللكمة', NULL, NULL, '1111111', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-20 06:02:04', '2025-12-20 06:02:04');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('7', 'عدنان الجنيد', 'adnan@gmail.com', NULL, '$2y$12$W9Y6w/yOtMUj1pLPtZHzu.coT0.TpUzp0hZZ15yJkZds6vUJYt5ia', 'buyer', '1', '770261103', 'صنعاء', 'الاصبحي', NULL, NULL, '222222222', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-20 06:02:55', '2025-12-20 06:02:55');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('8', 'زيكو', 'z@gmail.com', NULL, '$2y$12$bjnyrm68rPOkMM2oTJFbReReryG.PMaid3ciQjbwIIfAobMAEyjx6', 'farmer', '1', '730077739', 'تعز', 'الحوبان', NULL, NULL, '333333', 'individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-20 06:06:06', '2025-12-20 06:06:06');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('9', 'شاكر الجنيد', 'sh@gmail.com', NULL, '$2y$12$p62igWjzpfCQp.tMb4xdgee2o.1mZYD59.ejtJbhhl9rNKPGeIkai', 'consultant', '1', '777304457', 'صنعاء', 'بيت بوس', NULL, NULL, '8888888', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-24 00:04:28', '2025-12-24 00:04:28');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('10', 'عبدالرحمن الجنيد', 'abod@gmail.com', NULL, '$2y$12$mjN0k/4n1MheQ8BzwpsQn.NHnNcJzAPV5eFALQwtM/CHp.uz1mrHG', 'buyer', '1', '738867282', 'تعز', 'الحوجلة', NULL, NULL, '7777777', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-24 00:05:52', '2025-12-24 00:05:52');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('11', 'مراد الجنيد', 'm@gmail.com', NULL, '$2y$12$WNsfd7HFm/Tf5PEHM8yPreiMjqG73UDkMmcdrHia/OjaDotQFHthO', 'farmer', '1', '778836321', 'عدن', 'الشيخ عثمان', NULL, NULL, '33333333', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-24 00:07:11', '2025-12-24 00:07:17');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('12', 'محمد احمد عبدالجليل الجنيد', 'modi@gmail.com', NULL, '$2y$12$2sVjOhHQqNRx9jGoxWZMAOFTR8rLNnufrQWgVSH0BXjMADjEnSJh2', 'admin', '1', '777777777', 'صنعاء', 'المكتب الرئيسي', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-27 23:10:34', '2025-12-27 23:10:34');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('13', 'علي', 'ali@gmail.com', NULL, '$2y$12$9GtHWtpUyurUl4dO23oDq.Zu1DTyG1jUFaqr.bm6PA3/N8j19K00.', 'consultant', '1', '770604899', 'صنعاء', 'الثلاثين', NULL, NULL, '8878786', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-27 23:15:30', '2025-12-27 23:15:30');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('14', 'عبدالكريم', 'abduh@gmail.com', NULL, '$2y$12$o55m5TNUy/YSuXvPO.V5uuTwwLrhrdpn1rOJHuMCocMukyAoy6vIe', 'admin', '1', '777273748', 'صنعاء', 'الاصبحي', NULL, NULL, '437467833', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-28 00:51:15', '2025-12-28 00:51:15');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('15', 'حمادة', 'h@gmail.com', NULL, '$2y$12$LvFz0Ie0W1Va0nDrVrFa9eRnIkdbO8RfcEsWfEpANFC3en3GoY/9m', 'buyer', '1', '777777775', 'صنعاء', 'الدائري', NULL, NULL, '87423842', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-29 11:42:08', '2025-12-29 11:42:08');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('16', 'مجلي', 'mugali@gmail.com', NULL, '$2y$12$CiC6gjRNJcebvid29OgFF.30xVzRXtpfO11Vw8EzlPtCam8AxNbBi', 'farmer', '1', '778833992', 'الحديدة', '16', NULL, NULL, '678', 'institution', NULL, 'مؤسسة الخير', NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-29 14:21:59', '2025-12-29 14:21:59');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('17', 'عمروشة', 'am@gmail.com', NULL, '$2y$12$zKA0mJp6CrSyfLezrVkxn.y0dUizPLCjwQXdEegIdN6DeYUMd2F82', 'buyer', '1', '776655441', 'صنعاء', 'النهضة', NULL, NULL, '87676867', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-06 21:35:14', '2026-01-06 21:35:14');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('18', 'خالد', 'k@gmail.com', NULL, '$2y$12$Aa1yBO1fKnPJjeVX7w8/meisORJkGQw/OZ/Z9bazAHNvhy6bnYWmu', 'buyer', '1', '773223691', 'صنعاء', 'الستين', NULL, NULL, '8598734', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-20 04:30:25', '2026-01-20 04:30:25');
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `phone`, `city`, `address`, `governorate`, `region`, `national_id`, `user_type`, `buyer_type`, `institution_name`, `latitude`, `longitude`, `experience_years`, `farming_type`, `notes`, `remember_token`, `created_at`, `updated_at`) VALUES ('19', 'احمد', 'ah@gmail.com', NULL, '$2y$12$pvZMk0ZXfrn65osQDbI2NeFfyBeh0Bz9n31BOweCuuAGiWwJ9f9ya', 'farmer', '1', '776655443', 'صنعاء', 'الاصبحي', NULL, NULL, '6475643', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-02-05 01:23:10', '2026-02-05 01:23:25');


SET FOREIGN_KEY_CHECKS = 1;
