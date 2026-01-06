-- MariaDB dump 10.19  Distrib 10.4.28-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: fram
-- ------------------------------------------------------
-- Server version	10.4.28-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `bids`
--

DROP TABLE IF EXISTS `bids`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bids`
--

LOCK TABLES `bids` WRITE;
/*!40000 ALTER TABLE `bids` DISABLE KEYS */;
INSERT INTO `bids` VALUES (1,10,15,5000.00,0,'2025-12-28 05:35:43','2025-12-28 05:45:28'),(2,7,15,5500.00,0,'2025-12-28 05:36:13','2025-12-28 05:45:28'),(3,10,15,8000.00,0,'2025-12-28 05:36:31','2025-12-28 05:45:28'),(4,7,15,10000.00,0,'2025-12-28 05:37:02','2025-12-28 05:45:28'),(5,10,15,20000.00,0,'2025-12-28 05:37:21','2025-12-28 05:45:28'),(6,7,15,25000.00,0,'2025-12-28 05:38:04','2025-12-28 05:45:28'),(7,10,15,30000.00,0,'2025-12-28 05:38:30','2025-12-28 05:45:28'),(8,7,15,40000.00,0,'2025-12-28 05:38:45','2025-12-28 05:45:28'),(9,10,15,43000.00,0,'2025-12-28 05:39:02','2025-12-28 05:45:28'),(10,7,15,50000.00,1,'2025-12-28 05:39:21','2025-12-28 05:45:28'),(11,7,12,750000.00,0,'2026-01-03 10:06:49','2026-01-03 10:06:49'),(12,10,12,790000.00,0,'2026-01-03 10:07:08','2026-01-03 10:07:08'),(13,7,12,800000.00,0,'2026-01-03 10:07:45','2026-01-03 10:07:45'),(14,10,12,890000.00,0,'2026-01-03 10:07:59','2026-01-03 10:07:59'),(15,7,12,910000.00,0,'2026-01-03 10:08:21','2026-01-03 10:08:21'),(16,10,12,990000.00,0,'2026-01-03 10:08:42','2026-01-03 10:08:42'),(17,10,12,1000000.00,0,'2026-01-03 10:09:40','2026-01-03 10:09:40'),(18,10,12,10000000.00,1,'2026-01-03 10:10:30','2026-01-06 18:52:14'),(19,7,7,100.00,0,'2026-01-06 18:41:47','2026-01-06 18:41:47'),(20,10,7,150.00,0,'2026-01-06 18:42:09','2026-01-06 18:42:09'),(21,17,7,200.00,0,'2026-01-06 18:42:23','2026-01-06 18:42:23'),(22,7,7,250.00,0,'2026-01-06 18:42:36','2026-01-06 18:42:36'),(23,10,7,270.00,0,'2026-01-06 18:42:47','2026-01-06 18:42:47'),(24,17,7,300.00,0,'2026-01-06 18:43:02','2026-01-06 18:43:02'),(25,7,7,320.00,0,'2026-01-06 18:43:16','2026-01-06 18:43:16'),(26,10,7,350.00,0,'2026-01-06 18:43:27','2026-01-06 18:43:27'),(27,17,7,400.00,1,'2026-01-06 18:43:40','2026-01-06 18:52:14'),(28,17,11,810.00,0,'2026-01-06 20:12:27','2026-01-06 20:12:27'),(29,10,11,870.00,0,'2026-01-06 20:12:41','2026-01-06 20:12:41'),(30,7,11,900.00,0,'2026-01-06 20:12:57','2026-01-06 20:12:57'),(31,17,11,910.00,0,'2026-01-06 20:13:12','2026-01-06 20:13:12'),(32,10,11,930.00,0,'2026-01-06 20:13:25','2026-01-06 20:13:25'),(33,7,11,950.00,0,'2026-01-06 20:13:40','2026-01-06 20:13:40'),(34,17,11,970.00,0,'2026-01-06 20:13:52','2026-01-06 20:13:52'),(35,7,11,980.00,0,'2026-01-06 20:14:05','2026-01-06 20:14:05'),(36,10,11,1000.00,1,'2026-01-06 20:14:18','2026-01-06 20:21:12'),(37,10,17,900.00,0,'2026-01-06 20:16:26','2026-01-06 20:16:26'),(38,17,17,910.00,0,'2026-01-06 20:16:40','2026-01-06 20:16:40'),(39,7,17,920.00,0,'2026-01-06 20:16:52','2026-01-06 20:16:52'),(40,7,17,1200.00,1,'2026-01-06 20:17:03','2026-01-06 20:26:00'),(41,10,19,600.00,0,'2026-01-06 20:43:12','2026-01-06 20:43:12'),(42,17,19,610.00,0,'2026-01-06 20:43:33','2026-01-06 20:43:33'),(43,7,19,640.00,0,'2026-01-06 20:43:48','2026-01-06 20:43:48'),(44,10,19,680.00,1,'2026-01-06 20:44:13','2026-01-06 20:47:00');
/*!40000 ALTER TABLE `bids` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('laravel-cache-spatie.permission.cache','a:3:{s:5:\"alias\";a:0:{}s:11:\"permissions\";a:0:{}s:5:\"roles\";a:0:{}}',1767515971);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consultation_requests`
--

DROP TABLE IF EXISTS `consultation_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consultation_requests`
--

LOCK TABLES `consultation_requests` WRITE;
/*!40000 ALTER TABLE `consultation_requests` DISABLE KEYS */;
INSERT INTO `consultation_requests` VALUES (1,8,6,'agricultural',NULL,NULL,NULL,'completed','{\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u0625\\u0644\\u0649 \\u062a\\u062d\\u0644\\u064a\\u0644 \\u0627\\u0644\\u062a\\u0631\\u0628\\u0629 \\u0644\\u0645\\u0632\\u0631\\u0639\\u062a\\u064a \\u0641\\u064a \\u0635\\u0646\\u0639\\u0627\\u0621\"}','الأرض تشتي لها مشقاية لذلك اشقي',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-27 20:40:08','2025-12-27 20:48:35'),(2,8,9,'agricultural',NULL,NULL,NULL,'completed','{\"items\":[\"\\u062a\\u062d\\u0644\\u064a\\u0644 \\u062a\\u0631\\u0628\\u0629\",\"\\u0641\\u062d\\u0635 \\u0645\\u064a\\u0627\\u0647\",\"\\u0627\\u062e\\u062a\\u064a\\u0627\\u0631 \\u0645\\u062d\\u0627\\u0635\\u064a\\u0644\"],\"priority\":\"\\u0639\\u0627\\u0644\\u064a\\u0629\",\"location\":\"\\u0635\\u0646\\u0639\\u0627\\u0621\"}','تقرير الاستشارة الزراعية\n\n1. معلومات المزارع:\n   - الاسم: زيكو\n   - الموقع: تعز - الحوبان\n   - رقم الهاتف: 730077739\n\n2. تفاصيل الطلب:\n   - نوع الاستشارة: زراعية\n   - الخدمات المطلوبة:\n     * تحليل تربة\n     * فحص مياه\n     * اختيار محاصيل\n   - الأولوية: عالية\n   - الموقع: صنعاء\n\n3. التوصيات:\n   - نوع التربة: طينية\n   - جودة المياه: جيدة\n   - المحاصيل المناسبة: القمح، الذرة، الخضروات\n\n4. الخطوات التالية:\n   - تحسين الصرف\n   - إضافة سماد عضوي\n   - البدء بالزراعة في الموسم القادم',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-27 20:40:59','2025-12-27 22:17:45'),(3,11,13,'agricultural',NULL,NULL,NULL,'completed','{\"governorate\":\"\\u0635\\u0646\\u0639\\u0627\\u0621\",\"region\":\"\\u0628\\u0646\\u064a \\u0627\\u0644\\u062d\\u0627\\u0631\\u062b\",\"land_area\":\"10 \\u0647\\u0643\\u062a\\u0627\\u0631\",\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u0625\\u0644\\u0649 \\u062a\\u062d\\u0644\\u064a\\u0644 \\u0634\\u0627\\u0645\\u0644 \\u0644\\u0644\\u062a\\u0631\\u0628\\u0629 \\u0642\\u0628\\u0644 \\u0627\\u0644\\u0632\\u0631\\u0627\\u0639\\u0629\"}','تقرير الاستشارة الزراعية\n\n1. معلومات المزارع:\n   - الاسم: زيكو\n   - الموقع: تعز - الحوبان\n   - رقم الهاتف: 730077739\n\n2. تفاصيل الطلب:\n   - نوع الاستشارة: زراعية\n   - الخدمات المطلوبة:\n     * تحليل تربة\n     * فحص مياه\n     * اختيار محاصيل\n   - الأولوية: عالية\n   - الموقع: صنعاء\n\n3. التوصيات:\n   - نوع التربة: طينية\n   - جودة المياه: جيدة\n   - المحاصيل المناسبة: القمح، الذرة، الخضروات\n\n4. الخطوات التالية:\n   - تحسين الصرف\n   - إضافة سماد عضوي\n   - البدء بالزراعة في الموسم القادم',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-27 22:47:11','2025-12-27 23:01:22'),(4,11,NULL,'service',NULL,NULL,NULL,'approved','{\"services\":[\"soil_analysis\",\"crop_selection\"],\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u062a\\u062d\\u0644\\u064a\\u0644 \\u062a\\u0631\\u0628\\u0629 \\u0648\\u0627\\u062e\\u062a\\u064a\\u0627\\u0631 \\u0645\\u062d\\u0627\\u0635\\u064a\\u0644 \\u0645\\u0646\\u0627\\u0633\\u0628\\u0629\"}',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-28 01:44:53','2025-12-28 01:45:31'),(5,11,NULL,'service',NULL,NULL,NULL,'rejected','{\"services\":[\"soil_analysis\",\"\\u0648\\u0623\\u064a \\u0634\\u064a\\u0626\"],\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u062a\\u062d\\u0644\\u064a\\u0644 \\u062a\\u0631\\u0628\\u0629 \\u0648\\u0627\\u062e\\u062a\\u064a\\u0627\\u0631 \\u0645\\u062d\\u0627\\u0635\\u064a\\u0644 \\u0645\\u0646\\u0627\\u0633\\u0628\\u0629\"}',NULL,'لا توجد بيانات كافية',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-28 01:46:30','2025-12-28 01:46:57'),(6,11,6,'agricultural',NULL,NULL,NULL,'completed','{\"description\":\"\\u0623\\u062d\\u062a\\u0627\\u062c \\u0627\\u0633\\u062a\\u0634\\u0627\\u0631\\u0629 \\u062d\\u0648\\u0644 \\u0645\\u0631\\u0636 \\u064a\\u0635\\u064a\\u0628 \\u0645\\u062d\\u0635\\u0648\\u0644 \\u0627\\u0644\\u0637\\u0645\\u0627\\u0637\\u0645 \\u0641\\u064a \\u0645\\u0646\\u0637\\u0642\\u0629 \\u0628\\u0646\\u064a \\u062d\\u0634\\u064a\\u0634\"}','بعد الفحص الميداني، تبين أن المشكلة ناتجة عن نقص في التسميد...','الحالة عاجلة',NULL,NULL,NULL,NULL,'سماد عضوي، نيتروجين، فوسفور',NULL,'acceptable',NULL,NULL,NULL,'2025-12-29 10:32:42','2025-12-29 10:38:48');
/*!40000 ALTER TABLE `consultation_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `logistics_requests`
--

DROP TABLE IF EXISTS `logistics_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logistics_requests`
--

LOCK TABLES `logistics_requests` WRITE;
/*!40000 ALTER TABLE `logistics_requests` DISABLE KEYS */;
INSERT INTO `logistics_requests` VALUES (1,8,'زيكو','730077739','farmer',NULL,'transport',1,1,0,'responded','{\"product\":\"\\u0637\\u0645\\u0627\\u0637\\u0645\",\"quantity\":\"500 \\u0643\\u062c\\u0645\",\"description\":\"\\u0646\\u0642\\u0644 \\u0645\\u062d\\u0635\\u0648\\u0644 \\u0637\\u0645\\u0627\\u0637\\u0645 \\u0645\\u0646 \\u0627\\u0644\\u0645\\u0632\\u0631\\u0639\\u0629 \\u0625\\u0644\\u0649 \\u0627\\u0644\\u0633\\u0648\\u0642\"}','صنعاء - بني الحارث - مزرعة الأمل','صنعاء - السوق المركزي',500.00,'2025-12-30','لا يوجد',100.00,NULL,NULL,NULL,'2025-12-27 22:08:25','2025-12-27 22:25:06'),(2,10,'عبدالرحمن الجنيد','738867282','buyer',3,'transport',1,0,1,'accepted','{\"notes\":\"\\u064a\\u0631\\u062c\\u0649 \\u0627\\u0644\\u062a\\u0639\\u0627\\u0645\\u0644 \\u0628\\u062d\\u0630\\u0631 - \\u0641\\u0648\\u0627\\u0643\\u0647 \\u0637\\u0627\\u0632\\u062c\\u0629\"}','بني الحارث - تعز','الحوجلة - تعز',800.00,'2026-01-10','سيتم إستلام الفلوس في حال وصلنا إليك',100.00,'تم قبول العرض','2026-01-03 08:44:46','2026-01-03 08:49:07','2026-01-03 08:43:52','2026-01-03 08:49:07');
/*!40000 ALTER TABLE `logistics_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `media`
--

DROP TABLE IF EXISTS `media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `media`
--

LOCK TABLES `media` WRITE;
/*!40000 ALTER TABLE `media` DISABLE KEYS */;
INSERT INTO `media` VALUES (1,'App\\Models\\Product',1,'74659097-1cc4-4bdc-8259-1adc8b379994','products','مور','مور.jpg','image/jpeg','public','public',5393,'[]','[]','[]','[]',1,'2025-12-23 21:26:16','2025-12-23 21:26:16'),(2,'App\\Models\\Product',2,'881d355e-a37d-4067-99fb-239e2c61e75a','products','تفاح','تفاح.jpg','image/jpeg','public','public',5215,'[]','[]','[]','[]',1,'2025-12-23 21:29:14','2025-12-23 21:29:14'),(3,'App\\Models\\Product',3,'ee0ab458-4516-4ca2-b31f-1d050abcdfb7','products','جوافة','جوافة.jpg','image/jpeg','public','public',5784,'[]','[]','[]','[]',1,'2025-12-23 21:34:48','2025-12-23 21:34:48'),(4,'App\\Models\\Product',4,'a2bdddad-5e87-42a2-ab01-71d1151e17f6','products','زيتون','زيتون.jpg','image/jpeg','public','public',9081,'[]','[]','[]','[]',1,'2025-12-23 22:49:42','2025-12-23 22:49:42'),(5,'App\\Models\\Product',5,'7befecfa-0026-4e58-8b3d-b0fce8c91334','products','عمبروت','عمبروت.jpg','image/jpeg','public','public',3306,'[]','[]','[]','[]',1,'2025-12-23 23:06:03','2025-12-23 23:06:03'),(6,'App\\Models\\Product',6,'6e699f87-9a86-4b88-b3ed-8a507b9485fc','products','عمبروت','عمبروت.jpg','image/jpeg','public','public',3306,'[]','[]','[]','[]',1,'2025-12-23 23:11:28','2025-12-23 23:11:28'),(9,'App\\Models\\Product',9,'1d350a9d-0273-4341-9af4-928de950234a','products','عمبروت','عمبروت.jpg','image/jpeg','public','public',3306,'[]','[]','[]','[]',1,'2025-12-23 23:15:34','2025-12-23 23:15:34'),(11,'App\\Models\\Product',11,'61660308-5404-4e35-8280-25c1adf452b4','products','medE993','auction_11_0.jpeg','image/jpeg','public','public',5784,'[]','[]','[]','[]',1,'2025-12-23 23:51:09','2025-12-23 23:51:09'),(12,'App\\Models\\Product',7,'2c3d3dde-be73-4000-9a84-d76112c39787','products','med3B98','auction_7_0.jpeg','image/jpeg','public','public',5215,'[]','[]','[]','[]',1,'2025-12-27 23:31:21','2025-12-27 23:31:21'),(13,'App\\Models\\Product',8,'c1205686-2d44-45aa-9886-b96a34a27f84','products','med7F2B','auction_8_0.jpeg','image/jpeg','public','public',5393,'[]','[]','[]','[]',1,'2025-12-27 23:34:55','2025-12-27 23:34:55'),(14,'App\\Models\\Product',16,'ab288ec7-bc79-4704-be2c-56f9ec36049c','products','medF236','auction_16_0.jpeg','image/jpeg','public','public',5784,'[]','[]','[]','[]',1,'2026-01-03 09:19:23','2026-01-03 09:19:23');
/*!40000 ALTER TABLE `media` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2025_08_29_201542_create_personal_access_tokens_table',1),(5,'2025_12_07_234331_create_products_table',1),(6,'2025_12_07_234531_create_consultation_requests_table',1),(7,'2025_12_07_234533_create_logistics_requests_table',1),(8,'2025_12_07_234534_create_orders_table',1),(9,'2025_12_08_000056_create_bids_table',1),(10,'2025_12_08_000105_create_notifications_table',1),(11,'2025_12_08_002756_create_permission_tables',1),(12,'2025_12_08_025000_create_media_table',1),(13,'2025_12_15_003151_enhance_logistics_requests_table',1),(14,'2026_01_03_105232_add_order_response_fields_to_logistics_requests',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',4),(1,'App\\Models\\User',12),(1,'App\\Models\\User',14),(2,'App\\Models\\User',5),(2,'App\\Models\\User',8),(2,'App\\Models\\User',11),(2,'App\\Models\\User',16),(3,'App\\Models\\User',7),(3,'App\\Models\\User',10),(3,'App\\Models\\User',15),(3,'App\\Models\\User',17),(4,'App\\Models\\User',6),(4,'App\\Models\\User',9),(4,'App\\Models\\User',13);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=225 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,8,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'تفاح\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":2,\\\"product_name\\\":\\\"\\\\u062a\\\\u0641\\\\u0627\\\\u062d\\\"}\"','2025-12-23 21:43:30','2025-12-23 21:43:30'),(2,8,'طلب جديد','لديك طلب جديد على منتج جوافة بكمية 30 طن','new_order',0,'\"{\\\"order_id\\\":1,\\\"product_id\\\":3,\\\"quantity\\\":\\\"30\\\"}\"','2025-12-23 22:02:00','2025-12-23 22:02:00'),(3,7,'تم إنشاء الطلب','تم إنشاء طلبك على منتج جوافة بنجاح','order_created',0,'\"{\\\"order_id\\\":1,\\\"product_id\\\":3}\"','2025-12-23 22:02:00','2025-12-23 22:02:00'),(4,7,'تم تأكيد الطلب','تم تأكيد طلبك على منتج جوافة','order_confirmed',0,'\"{\\\"order_id\\\":1,\\\"product_id\\\":3}\"','2025-12-23 22:15:16','2025-12-23 22:15:16'),(5,8,'طلب جديد','لديك طلب جديد على منتج تفاح بكمية 40 طن','new_order',0,'\"{\\\"order_id\\\":2,\\\"product_id\\\":2,\\\"quantity\\\":\\\"40\\\"}\"','2025-12-23 22:30:44','2025-12-23 22:30:44'),(6,7,'تم إنشاء الطلب','تم إنشاء طلبك على منتج تفاح بنجاح','order_created',0,'\"{\\\"order_id\\\":2,\\\"product_id\\\":2}\"','2025-12-23 22:30:44','2025-12-23 22:30:44'),(7,8,'تم إلغاء طلب','تم إلغاء طلب على منتج تفاح','order_cancelled',0,'\"{\\\"order_id\\\":2,\\\"product_id\\\":2}\"','2025-12-23 22:47:23','2025-12-23 22:47:23'),(8,7,'تم إلغاء الطلب','تم إلغاء طلبك على منتج تفاح بنجاح','order_cancelled_confirmation',0,'\"{\\\"order_id\\\":2,\\\"product_id\\\":2}\"','2025-12-23 22:47:23','2025-12-23 22:47:23'),(9,4,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":7,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"','2025-12-23 23:14:39','2025-12-23 23:14:50'),(10,4,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":8,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"','2025-12-23 23:15:26','2025-12-23 23:20:46'),(11,4,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'عمبروت\' من قبل زيكو ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":9,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"','2025-12-23 23:15:34','2025-12-23 23:20:46'),(12,4,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'حمزة شوف على حركات\' من قبل زيكو ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":10,\\\"product_name\\\":\\\"\\\\u062d\\\\u0645\\\\u0632\\\\u0629 \\\\u0634\\\\u0648\\\\u0641 \\\\u0639\\\\u0644\\\\u0649 \\\\u062d\\\\u0631\\\\u0643\\\\u0627\\\\u062a\\\",\\\"seller_id\\\":8,\\\"seller_name\\\":\\\"\\\\u0632\\\\u064a\\\\u0643\\\\u0648\\\"}\"','2025-12-23 23:19:22','2025-12-23 23:20:46'),(13,8,'تم رفض منتجك','تم رفض منتجك \'عمبروت\'. السبب: لم يتم تحديد سبب','product_rejected',0,'\"{\\\"product_id\\\":6,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"reason\\\":null}\"','2025-12-23 23:20:19','2025-12-23 23:20:19'),(14,6,'طلب استشارة جديد','تم تكليفك بطلب استشارة من المزارع زيكو','consultation_assigned',0,'\"{\\\"consultation_id\\\":1,\\\"farmer_id\\\":8,\\\"type\\\":\\\"agricultural\\\"}\"','2025-12-27 20:40:21','2025-12-27 20:40:21'),(15,9,'طلب استشارة جديد','تم تكليفك بطلب استشارة من المزارع زيكو','consultation_assigned',0,'\"{\\\"consultation_id\\\":2,\\\"farmer_id\\\":8,\\\"type\\\":\\\"agricultural\\\"}\"','2025-12-27 20:41:24','2025-12-27 20:41:24'),(16,8,'تم إرسال تقرير الاستشارة','تم إرسال تقرير الاستشارة من قبل الاستشاري','consultation_report_submitted',0,'\"{\\\"consultation_id\\\":1,\\\"consultant_id\\\":6}\"','2025-12-27 20:48:35','2025-12-27 20:48:35'),(17,8,'تم إرسال تقرير الاستشارة','تم إرسال تقرير الاستشارة من قبل الاستشاري','consultation_report_submitted',0,'\"{\\\"consultation_id\\\":2,\\\"consultant_id\\\":9}\"','2025-12-27 22:17:45','2025-12-27 22:17:45'),(18,8,'استجابة لطلبك اللوجستي','تمت الاستجابة لطلبك اللوجستي #1. التكلفة المقدرة: 100 ريال','logistics_responded',0,'\"{\\\"logistics_id\\\":1,\\\"estimated_cost\\\":100,\\\"admin_response\\\":\\\"\\\\u0644\\\\u0627 \\\\u064a\\\\u0648\\\\u062c\\\\u062f\\\",\\\"responded_at\\\":\\\"2025-12-28 01:25:06\\\"}\"','2025-12-27 22:25:06','2025-12-27 22:25:06'),(19,13,'طلب استشارة جديد','تم تكليفك بطلب استشارة من المزارع مراد الجنيد','consultation_assigned',0,'\"{\\\"consultation_id\\\":3,\\\"farmer_id\\\":11,\\\"type\\\":\\\"agricultural\\\"}\"','2025-12-27 22:57:05','2025-12-27 22:57:05'),(20,11,'تم إرسال تقرير الاستشارة','تم إرسال تقرير الاستشارة من قبل الاستشاري','consultation_report_submitted',0,'\"{\\\"consultation_id\\\":3,\\\"consultant_id\\\":13}\"','2025-12-27 23:01:22','2025-12-27 23:01:22'),(21,8,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'ابدأ المزايدة\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":7,\\\"product_name\\\":\\\"\\\\u0627\\\\u0628\\\\u062f\\\\u0623 \\\\u0627\\\\u0644\\\\u0645\\\\u0632\\\\u0627\\\\u064a\\\\u062f\\\\u0629\\\"}\"','2025-12-27 23:32:30','2025-12-27 23:32:30'),(22,8,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'خلاص ابدأ المزايدة\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":8,\\\"product_name\\\":\\\"\\\\u062e\\\\u0644\\\\u0627\\\\u0635 \\\\u0627\\\\u0628\\\\u062f\\\\u0623 \\\\u0627\\\\u0644\\\\u0645\\\\u0632\\\\u0627\\\\u064a\\\\u062f\\\\u0629\\\"}\"','2025-12-27 23:35:14','2025-12-27 23:35:14'),(23,11,'تمت الموافقة على طلب الاستشارة','تمت الموافقة على طلب الاستشارة الخاص بك','consultation_approved',0,'\"{\\\"consultation_id\\\":4}\"','2025-12-28 01:45:31','2025-12-28 01:45:31'),(24,11,'تم رفض طلب الاستشارة','تم رفض طلب الاستشارة: لا توجد بيانات كافية','consultation_rejected',0,'\"{\\\"consultation_id\\\":5,\\\"reason\\\":\\\"\\\\u0644\\\\u0627 \\\\u062a\\\\u0648\\\\u062c\\\\u062f \\\\u0628\\\\u064a\\\\u0627\\\\u0646\\\\u0627\\\\u062a \\\\u0643\\\\u0627\\\\u0641\\\\u064a\\\\u0629\\\"}\"','2025-12-28 01:46:57','2025-12-28 01:46:57'),(25,4,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":12,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:06:06','2026-01-03 07:27:54'),(26,12,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":12,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:06:06','2025-12-29 08:40:24'),(27,14,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',0,'\"{\\\"product_id\\\":12,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:06:06','2025-12-28 02:06:06'),(28,11,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'مزاد طماطم عضوية\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":12,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\"}\"','2025-12-28 02:06:16','2025-12-28 02:06:16'),(29,4,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":13,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:13:23','2026-01-03 07:27:54'),(30,12,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":13,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:13:23','2025-12-29 08:40:24'),(31,14,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',0,'\"{\\\"product_id\\\":13,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:13:23','2025-12-28 02:13:23'),(32,11,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'مزاد طماطم عضوية\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":13,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\"}\"','2025-12-28 02:13:36','2025-12-28 02:13:36'),(33,4,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":14,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:17:02','2026-01-03 07:27:54'),(34,12,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":14,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:17:02','2025-12-29 08:40:24'),(35,14,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',0,'\"{\\\"product_id\\\":14,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 02:17:02','2025-12-28 02:17:02'),(36,11,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'مزاد طماطم عضوية\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":14,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\"}\"','2025-12-28 02:17:19','2025-12-28 02:17:19'),(37,4,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":15,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 05:32:21','2026-01-03 07:27:54'),(38,12,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',1,'\"{\\\"product_id\\\":15,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 05:32:21','2025-12-29 08:40:24'),(39,14,'منتج جديد بانتظار الموافقة','تم إضافة منتج جديد \'مزاد طماطم عضوية\' من قبل مراد الجنيد ويحتاج للموافقة','new_product',0,'\"{\\\"product_id\\\":15,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\",\\\"seller_id\\\":11,\\\"seller_name\\\":\\\"\\\\u0645\\\\u0631\\\\u0627\\\\u062f \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\"}\"','2025-12-28 05:32:21','2025-12-28 05:32:21'),(40,11,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'مزاد طماطم عضوية\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":15,\\\"product_name\\\":\\\"\\\\u0645\\\\u0632\\\\u0627\\\\u062f \\\\u0637\\\\u0645\\\\u0627\\\\u0637\\\\u0645 \\\\u0639\\\\u0636\\\\u0648\\\\u064a\\\\u0629\\\"}\"','2025-12-28 05:32:50','2025-12-28 05:32:50'),(41,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 5000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":1,\\\"amount\\\":\\\"5000\\\"}\"','2025-12-28 05:35:43','2025-12-28 05:35:43'),(42,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 5000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":1}\"','2025-12-28 05:35:43','2025-12-28 05:35:43'),(43,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 5500 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":2,\\\"amount\\\":\\\"5500\\\"}\"','2025-12-28 05:36:13','2025-12-28 05:36:13'),(44,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 5500 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":2}\"','2025-12-28 05:36:13','2025-12-28 05:36:13'),(45,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 5500 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"5500\\\"}\"','2025-12-28 05:36:13','2025-12-28 05:36:13'),(46,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 8000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":3,\\\"amount\\\":\\\"8000\\\"}\"','2025-12-28 05:36:31','2025-12-28 05:36:31'),(47,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 8000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":3}\"','2025-12-28 05:36:31','2025-12-28 05:36:31'),(48,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 8000 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"8000\\\"}\"','2025-12-28 05:36:31','2025-12-28 05:36:31'),(49,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 10000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":4,\\\"amount\\\":\\\"10000\\\"}\"','2025-12-28 05:37:02','2025-12-28 05:37:02'),(50,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 10000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":4}\"','2025-12-28 05:37:02','2025-12-28 05:37:02'),(51,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 10000 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"10000\\\"}\"','2025-12-28 05:37:02','2025-12-28 05:37:02'),(52,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 20000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":5,\\\"amount\\\":\\\"20000\\\"}\"','2025-12-28 05:37:21','2025-12-28 05:37:21'),(53,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 20000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":5}\"','2025-12-28 05:37:21','2025-12-28 05:37:21'),(54,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 20000 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"20000\\\"}\"','2025-12-28 05:37:21','2025-12-28 05:37:21'),(55,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 25000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":6,\\\"amount\\\":\\\"25000\\\"}\"','2025-12-28 05:38:04','2025-12-28 05:38:04'),(56,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 25000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":6}\"','2025-12-28 05:38:04','2025-12-28 05:38:04'),(57,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 25000 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"25000\\\"}\"','2025-12-28 05:38:04','2025-12-28 05:38:04'),(58,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 30000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":7,\\\"amount\\\":\\\"30000\\\"}\"','2025-12-28 05:38:30','2025-12-28 05:38:30'),(59,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 30000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":7}\"','2025-12-28 05:38:30','2025-12-28 05:38:30'),(60,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 30000 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"30000\\\"}\"','2025-12-28 05:38:30','2025-12-28 05:38:30'),(61,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 40000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":8,\\\"amount\\\":\\\"40000\\\"}\"','2025-12-28 05:38:45','2025-12-28 05:38:45'),(62,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 40000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":8}\"','2025-12-28 05:38:45','2025-12-28 05:38:45'),(63,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 40000 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"40000\\\"}\"','2025-12-28 05:38:45','2025-12-28 05:38:45'),(64,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 43000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":9,\\\"amount\\\":\\\"43000\\\"}\"','2025-12-28 05:39:02','2025-12-28 05:39:02'),(65,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 43000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":9}\"','2025-12-28 05:39:02','2025-12-28 05:39:02'),(66,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 43000 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"43000\\\"}\"','2025-12-28 05:39:02','2025-12-28 05:39:02'),(67,11,'مزايدة جديدة','مزايدة جديدة على مزاد طماطم عضوية بمبلغ 50000 ريال','new_bid',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":10,\\\"amount\\\":\\\"50000\\\"}\"','2025-12-28 05:39:21','2025-12-28 05:39:21'),(68,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد طماطم عضوية بمبلغ 50000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":15,\\\"bid_id\\\":10}\"','2025-12-28 05:39:21','2025-12-28 05:39:21'),(69,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد طماطم عضوية. المزايدة الجديدة: 50000 ريال','outbid',0,'\"{\\\"product_id\\\":15,\\\"new_bid_amount\\\":\\\"50000\\\"}\"','2025-12-28 05:39:21','2025-12-28 05:39:21'),(70,7,'مبروك! لقد فزت بالمزاد','لقد فزت بمزاد: مزاد طماطم عضوية بمبلغ 50000.00','auction_won',0,'\"{\\\"auction_id\\\":15,\\\"bid_id\\\":10,\\\"amount\\\":\\\"50000.00\\\"}\"','2025-12-28 05:45:28','2025-12-28 05:45:28'),(71,11,'تم إكمال المزاد','تم إكمال مزاد: مزاد طماطم عضوية. الفائز: عدنان الجنيد بمبلغ 50000.00','auction_completed',0,'\"{\\\"auction_id\\\":15,\\\"winner_id\\\":7,\\\"amount\\\":\\\"50000.00\\\"}\"','2025-12-28 05:45:28','2025-12-28 05:45:28'),(72,11,'تمت الموافقة على طلب الاستشارة','تمت الموافقة على طلب الاستشارة وتم تعيين المستشار: مرتضى الجنيد','consultation_approved',0,'\"{\\\"consultation_id\\\":6,\\\"consultant_id\\\":6}\"','2025-12-29 10:33:01','2025-12-29 10:33:01'),(73,6,'تم تعيينك لاستشارة جديدة','تم تعيينك لاستشارة من المزارع: مراد الجنيد','consultation_assigned',0,'\"{\\\"consultation_id\\\":6,\\\"farmer_id\\\":11}\"','2025-12-29 10:33:01','2025-12-29 10:33:01'),(74,9,'طلب استشارة جديد','تم تكليفك بطلب استشارة من المزارع مراد الجنيد','consultation_assigned',0,'\"{\\\"consultation_id\\\":6,\\\"farmer_id\\\":11,\\\"type\\\":\\\"agricultural\\\"}\"','2025-12-29 10:33:08','2025-12-29 10:33:08'),(75,6,'طلب استشارة جديد','تم تكليفك بطلب استشارة من المزارع مراد الجنيد','consultation_assigned',0,'\"{\\\"consultation_id\\\":6,\\\"farmer_id\\\":11,\\\"type\\\":\\\"agricultural\\\"}\"','2025-12-29 10:33:10','2025-12-29 10:33:10'),(76,11,'تم إرسال تقرير الاستشارة','تم إرسال تقرير الاستشارة من قبل الاستشاري','consultation_report_submitted',0,'\"{\\\"consultation_id\\\":6,\\\"consultant_id\\\":6}\"','2025-12-29 10:37:43','2025-12-29 10:37:43'),(77,11,'تم إرسال تقرير الاستشارة','تم إرسال تقرير الاستشارة من قبل الاستشاري','consultation_report_submitted',0,'\"{\\\"consultation_id\\\":6,\\\"consultant_id\\\":6}\"','2025-12-29 10:38:48','2025-12-29 10:38:48'),(78,8,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'عمبروت\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":5,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\"}\"','2026-01-03 08:23:07','2026-01-03 08:23:07'),(79,8,'تمت الموافقة على منتجك','تمت الموافقة على منتجك \'زيتوووووون\' وأصبح متاحاً للعرض في المتجر','product_approved',0,'\"{\\\"product_id\\\":4,\\\"product_name\\\":\\\"\\\\u0632\\\\u064a\\\\u062a\\\\u0648\\\\u0648\\\\u0648\\\\u0648\\\\u0648\\\\u0648\\\\u0646\\\"}\"','2026-01-03 08:23:16','2026-01-03 08:23:16'),(80,8,'تم رفض منتجك','تم رفض منتجك \'عمبروت\'. السبب: لم يتم تحديد سبب','product_rejected',0,'\"{\\\"product_id\\\":9,\\\"product_name\\\":\\\"\\\\u0639\\\\u0645\\\\u0628\\\\u0631\\\\u0648\\\\u062a\\\",\\\"reason\\\":null}\"','2026-01-03 08:24:21','2026-01-03 08:24:21'),(81,5,'تم رفض منتجك','تم رفض منتجك \'موز\'. السبب: لم يتم تحديد سبب','product_rejected',0,'\"{\\\"product_id\\\":1,\\\"product_name\\\":\\\"\\\\u0645\\\\u0648\\\\u0632\\\",\\\"reason\\\":null}\"','2026-01-03 08:24:33','2026-01-03 08:24:33'),(82,8,'طلب جديد','لديك طلب جديد على منتج عمبروت بكمية 800 كيلو','new_order',0,'\"{\\\"order_id\\\":3,\\\"product_id\\\":5,\\\"quantity\\\":\\\"800\\\"}\"','2026-01-03 08:34:47','2026-01-03 08:34:47'),(83,10,'تم إنشاء الطلب','تم إنشاء طلبك على منتج عمبروت بنجاح','order_created',0,'\"{\\\"order_id\\\":3,\\\"product_id\\\":5}\"','2026-01-03 08:34:47','2026-01-03 08:34:47'),(84,10,'تم تأكيد الطلب','تم تأكيد طلبك على منتج عمبروت','order_confirmed',0,'\"{\\\"order_id\\\":3,\\\"product_id\\\":5}\"','2026-01-03 08:39:31','2026-01-03 08:39:31'),(85,10,'استجابة لطلبك اللوجستي','تمت الاستجابة لطلبك اللوجستي #2. التكلفة المقدرة: 100 ريال','logistics_responded',0,'\"{\\\"logistics_id\\\":2,\\\"estimated_cost\\\":100,\\\"admin_response\\\":\\\"\\\\u0633\\\\u064a\\\\u062a\\\\u0645 \\\\u0625\\\\u0633\\\\u062a\\\\u0644\\\\u0627\\\\u0645 \\\\u0627\\\\u0644\\\\u0641\\\\u0644\\\\u0648\\\\u0633 \\\\u0641\\\\u064a \\\\u062d\\\\u0627\\\\u0644 \\\\u0648\\\\u0635\\\\u0644\\\\u0646\\\\u0627 \\\\u0625\\\\u0644\\\\u064a\\\\u0643\\\",\\\"responded_at\\\":\\\"2026-01-03 11:44:46\\\"}\"','2026-01-03 08:44:46','2026-01-03 08:44:46'),(86,4,'قبول عرض لوجستي','قام عبدالرحمن الجنيد بقبول العرض اللوجستي #2','logistics_accepted',1,'\"{\\\"logistics_id\\\":2,\\\"buyer_name\\\":\\\"\\\\u0639\\\\u0628\\\\u062f\\\\u0627\\\\u0644\\\\u0631\\\\u062d\\\\u0645\\\\u0646 \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\",\\\"accepted_at\\\":\\\"2026-01-03 11:49:07\\\"}\"','2026-01-03 08:49:07','2026-01-03 08:53:53'),(87,12,'قبول عرض لوجستي','قام عبدالرحمن الجنيد بقبول العرض اللوجستي #2','logistics_accepted',0,'\"{\\\"logistics_id\\\":2,\\\"buyer_name\\\":\\\"\\\\u0639\\\\u0628\\\\u062f\\\\u0627\\\\u0644\\\\u0631\\\\u062d\\\\u0645\\\\u0646 \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\",\\\"accepted_at\\\":\\\"2026-01-03 11:49:07\\\"}\"','2026-01-03 08:49:07','2026-01-03 08:49:07'),(88,14,'قبول عرض لوجستي','قام عبدالرحمن الجنيد بقبول العرض اللوجستي #2','logistics_accepted',0,'\"{\\\"logistics_id\\\":2,\\\"buyer_name\\\":\\\"\\\\u0639\\\\u0628\\\\u062f\\\\u0627\\\\u0644\\\\u0631\\\\u062d\\\\u0645\\\\u0646 \\\\u0627\\\\u0644\\\\u062c\\\\u0646\\\\u064a\\\\u062f\\\",\\\"accepted_at\\\":\\\"2026-01-03 11:49:07\\\"}\"','2026-01-03 08:49:07','2026-01-03 08:49:07'),(89,11,'مزايدة جديدة','مزايدة جديدة على طري طري بمبلغ 750000 ريال','new_bid',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":11,\\\"amount\\\":\\\"750000\\\"}\"','2026-01-03 10:06:49','2026-01-03 10:06:49'),(90,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على طري طري بمبلغ 750000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":11}\"','2026-01-03 10:06:49','2026-01-03 10:06:49'),(91,11,'مزايدة جديدة','مزايدة جديدة على طري طري بمبلغ 790000 ريال','new_bid',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":12,\\\"amount\\\":\\\"790000\\\"}\"','2026-01-03 10:07:08','2026-01-03 10:07:08'),(92,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على طري طري بمبلغ 790000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":12}\"','2026-01-03 10:07:09','2026-01-03 10:07:09'),(93,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 790000 ريال','outbid',0,'\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"790000\\\"}\"','2026-01-03 10:07:09','2026-01-03 10:07:09'),(94,11,'مزايدة جديدة','مزايدة جديدة على طري طري بمبلغ 800000 ريال','new_bid',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":13,\\\"amount\\\":\\\"800000\\\"}\"','2026-01-03 10:07:45','2026-01-03 10:07:45'),(95,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على طري طري بمبلغ 800000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":13}\"','2026-01-03 10:07:45','2026-01-03 10:07:45'),(96,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 800000 ريال','outbid',0,'\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"800000\\\"}\"','2026-01-03 10:07:45','2026-01-03 10:07:45'),(97,11,'مزايدة جديدة','مزايدة جديدة على طري طري بمبلغ 890000 ريال','new_bid',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":14,\\\"amount\\\":\\\"890000\\\"}\"','2026-01-03 10:07:59','2026-01-03 10:07:59'),(98,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على طري طري بمبلغ 890000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":14}\"','2026-01-03 10:07:59','2026-01-03 10:07:59'),(99,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 890000 ريال','outbid',0,'\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"890000\\\"}\"','2026-01-03 10:07:59','2026-01-03 10:07:59'),(100,11,'مزايدة جديدة','مزايدة جديدة على طري طري بمبلغ 910000 ريال','new_bid',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":15,\\\"amount\\\":\\\"910000\\\"}\"','2026-01-03 10:08:21','2026-01-03 10:08:21'),(101,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على طري طري بمبلغ 910000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":15}\"','2026-01-03 10:08:21','2026-01-03 10:08:21'),(102,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 910000 ريال','outbid',0,'\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"910000\\\"}\"','2026-01-03 10:08:21','2026-01-03 10:08:21'),(103,11,'مزايدة جديدة','مزايدة جديدة على طري طري بمبلغ 990000 ريال','new_bid',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":16,\\\"amount\\\":\\\"990000\\\"}\"','2026-01-03 10:08:42','2026-01-03 10:08:42'),(104,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على طري طري بمبلغ 990000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":16}\"','2026-01-03 10:08:42','2026-01-03 10:08:42'),(105,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 990000 ريال','outbid',0,'\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"990000\\\"}\"','2026-01-03 10:08:42','2026-01-03 10:08:42'),(106,11,'مزايدة جديدة','مزايدة جديدة على طري طري بمبلغ 1000000 ريال','new_bid',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":17,\\\"amount\\\":\\\"1000000\\\"}\"','2026-01-03 10:09:40','2026-01-03 10:09:40'),(107,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على طري طري بمبلغ 1000000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":17}\"','2026-01-03 10:09:40','2026-01-03 10:09:40'),(108,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 1000000 ريال','outbid',0,'\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"1000000\\\"}\"','2026-01-03 10:09:40','2026-01-03 10:09:40'),(109,11,'مزايدة جديدة','مزايدة جديدة على طري طري بمبلغ 10000000 ريال','new_bid',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":18,\\\"amount\\\":\\\"10000000\\\"}\"','2026-01-03 10:10:30','2026-01-03 10:10:30'),(110,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على طري طري بمبلغ 10000000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":12,\\\"bid_id\\\":18}\"','2026-01-03 10:10:30','2026-01-03 10:10:30'),(111,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على طري طري. المزايدة الجديدة: 10000000 ريال','outbid',0,'\"{\\\"product_id\\\":12,\\\"new_bid_amount\\\":\\\"10000000\\\"}\"','2026-01-03 10:10:30','2026-01-03 10:10:30'),(112,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 100 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":19,\\\"amount\\\":\\\"100\\\"}\"','2026-01-06 18:41:47','2026-01-06 18:41:47'),(113,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 100 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":19}\"','2026-01-06 18:41:47','2026-01-06 18:41:47'),(114,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 150 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":20,\\\"amount\\\":\\\"150\\\"}\"','2026-01-06 18:42:09','2026-01-06 18:42:09'),(115,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 150 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":20}\"','2026-01-06 18:42:09','2026-01-06 18:42:09'),(116,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 150 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"150\\\"}\"','2026-01-06 18:42:09','2026-01-06 18:42:09'),(117,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 200 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":21,\\\"amount\\\":\\\"200\\\"}\"','2026-01-06 18:42:23','2026-01-06 18:42:23'),(118,17,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 200 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":21}\"','2026-01-06 18:42:23','2026-01-06 18:42:23'),(119,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 200 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"200\\\"}\"','2026-01-06 18:42:23','2026-01-06 18:42:23'),(120,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 200 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"200\\\"}\"','2026-01-06 18:42:23','2026-01-06 18:42:23'),(121,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 250 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":22,\\\"amount\\\":\\\"250\\\"}\"','2026-01-06 18:42:36','2026-01-06 18:42:36'),(122,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 250 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":22}\"','2026-01-06 18:42:36','2026-01-06 18:42:36'),(123,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 250 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"250\\\"}\"','2026-01-06 18:42:36','2026-01-06 18:42:36'),(124,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 250 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"250\\\"}\"','2026-01-06 18:42:36','2026-01-06 18:42:36'),(125,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 270 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":23,\\\"amount\\\":\\\"270\\\"}\"','2026-01-06 18:42:47','2026-01-06 18:42:47'),(126,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 270 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":23}\"','2026-01-06 18:42:47','2026-01-06 18:42:47'),(127,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 270 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"270\\\"}\"','2026-01-06 18:42:47','2026-01-06 18:42:47'),(128,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 270 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"270\\\"}\"','2026-01-06 18:42:47','2026-01-06 18:42:47'),(129,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 300 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":24,\\\"amount\\\":\\\"300\\\"}\"','2026-01-06 18:43:02','2026-01-06 18:43:02'),(130,17,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 300 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":24}\"','2026-01-06 18:43:02','2026-01-06 18:43:02'),(131,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 300 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"300\\\"}\"','2026-01-06 18:43:02','2026-01-06 18:43:02'),(132,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 300 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"300\\\"}\"','2026-01-06 18:43:02','2026-01-06 18:43:02'),(133,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 320 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":25,\\\"amount\\\":\\\"320\\\"}\"','2026-01-06 18:43:16','2026-01-06 18:43:16'),(134,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 320 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":25}\"','2026-01-06 18:43:16','2026-01-06 18:43:16'),(135,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 320 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"320\\\"}\"','2026-01-06 18:43:16','2026-01-06 18:43:16'),(136,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 320 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"320\\\"}\"','2026-01-06 18:43:16','2026-01-06 18:43:16'),(137,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 350 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":26,\\\"amount\\\":\\\"350\\\"}\"','2026-01-06 18:43:27','2026-01-06 18:43:27'),(138,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 350 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":26}\"','2026-01-06 18:43:27','2026-01-06 18:43:27'),(139,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 350 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"350\\\"}\"','2026-01-06 18:43:27','2026-01-06 18:43:27'),(140,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 350 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"350\\\"}\"','2026-01-06 18:43:27','2026-01-06 18:43:27'),(141,8,'مزايدة جديدة','مزايدة جديدة على مزاد علني بمبلغ 400 ريال','new_bid',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":27,\\\"amount\\\":\\\"400\\\"}\"','2026-01-06 18:43:40','2026-01-06 18:43:40'),(142,17,'تم تقديم مزايدتك','تم تقديم مزايدتك على مزاد علني بمبلغ 400 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":7,\\\"bid_id\\\":27}\"','2026-01-06 18:43:40','2026-01-06 18:43:40'),(143,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 400 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"400\\\"}\"','2026-01-06 18:43:40','2026-01-06 18:43:40'),(144,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على مزاد علني. المزايدة الجديدة: 400 ريال','outbid',0,'\"{\\\"product_id\\\":7,\\\"new_bid_amount\\\":\\\"400\\\"}\"','2026-01-06 18:43:40','2026-01-06 18:43:40'),(145,17,'مبروك! فزت في المزاد','تهانينا! فزت في مزاد مزاد علني بمبلغ 400.00 ريال','auction_won',0,'\"{\\\"product_id\\\":7,\\\"bid_amount\\\":\\\"400.00\\\"}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(146,8,'انتهى المزاد','انتهى مزاد مزاد علني بنجاح. المبلغ النهائي: 400.00 ريال','auction_ended',0,'\"{\\\"product_id\\\":7,\\\"winner_id\\\":17,\\\"final_amount\\\":\\\"400.00\\\"}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(147,8,'انتهى المزاد','انتهى مزاد بانغير المزاد بدون مزايدات','auction_ended_no_bids',0,'\"{\\\"product_id\\\":8}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(148,4,'انتهى المزاد','انتهى مزاد ماذا سنأكل في الصبوح بدون مزايدات','auction_ended_no_bids',1,'\"{\\\"product_id\\\":11}\"','2026-01-06 18:52:14','2026-01-06 19:57:02'),(149,10,'مبروك! فزت في المزاد','تهانينا! فزت في مزاد طري طري بمبلغ 10000000.00 ريال','auction_won',0,'\"{\\\"product_id\\\":12,\\\"bid_amount\\\":\\\"10000000.00\\\"}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(150,11,'انتهى المزاد','انتهى مزاد طري طري بنجاح. المبلغ النهائي: 10000000.00 ريال','auction_ended',0,'\"{\\\"product_id\\\":12,\\\"winner_id\\\":10,\\\"final_amount\\\":\\\"10000000.00\\\"}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(151,11,'انتهى المزاد','انتهى مزاد مزاد طماطم عضوية بدون مزايدات','auction_ended_no_bids',0,'\"{\\\"product_id\\\":13}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(152,11,'انتهى المزاد','انتهى مزاد مزاد طماطم عضوية بدون مزايدات','auction_ended_no_bids',0,'\"{\\\"product_id\\\":14}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(153,7,'مبروك! فزت في المزاد','تهانينا! فزت في مزاد مزاد طماطم عضوية بمبلغ 50000.00 ريال','auction_won',0,'\"{\\\"product_id\\\":15,\\\"bid_amount\\\":\\\"50000.00\\\"}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(154,11,'انتهى المزاد','انتهى مزاد مزاد طماطم عضوية بنجاح. المبلغ النهائي: 50000.00 ريال','auction_ended',0,'\"{\\\"product_id\\\":15,\\\"winner_id\\\":7,\\\"final_amount\\\":\\\"50000.00\\\"}\"','2026-01-06 18:52:14','2026-01-06 18:52:14'),(155,4,'انتهى المزاد','انتهى مزاد الل يفوته المزاد يايندم بدون مزايدات','auction_ended_no_bids',1,'\"{\\\"product_id\\\":16}\"','2026-01-06 18:52:14','2026-01-06 19:57:02'),(156,4,'انتهى المزاد','انتهى مزاد لا داعي للخوف بدون مزايدات','auction_ended_no_bids',1,'\"{\\\"product_id\\\":17}\"','2026-01-06 18:52:14','2026-01-06 19:57:02'),(157,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 810 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":28,\\\"amount\\\":\\\"810\\\"}\"','2026-01-06 20:12:27','2026-01-06 21:36:34'),(158,17,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 810 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":28}\"','2026-01-06 20:12:27','2026-01-06 20:12:27'),(159,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 870 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":29,\\\"amount\\\":\\\"870\\\"}\"','2026-01-06 20:12:41','2026-01-06 21:36:34'),(160,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 870 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":29}\"','2026-01-06 20:12:41','2026-01-06 20:12:41'),(161,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 870 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"870\\\"}\"','2026-01-06 20:12:41','2026-01-06 20:12:41'),(162,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 900 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":30,\\\"amount\\\":\\\"900\\\"}\"','2026-01-06 20:12:57','2026-01-06 21:36:34'),(163,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 900 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":30}\"','2026-01-06 20:12:57','2026-01-06 20:12:57'),(164,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 900 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"900\\\"}\"','2026-01-06 20:12:57','2026-01-06 20:12:57'),(165,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 900 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"900\\\"}\"','2026-01-06 20:12:57','2026-01-06 20:12:57'),(166,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 910 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":31,\\\"amount\\\":\\\"910\\\"}\"','2026-01-06 20:13:12','2026-01-06 21:36:34'),(167,17,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 910 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":31}\"','2026-01-06 20:13:12','2026-01-06 20:13:12'),(168,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 910 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"910\\\"}\"','2026-01-06 20:13:12','2026-01-06 20:13:12'),(169,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 910 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"910\\\"}\"','2026-01-06 20:13:12','2026-01-06 20:13:12'),(170,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 930 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":32,\\\"amount\\\":\\\"930\\\"}\"','2026-01-06 20:13:25','2026-01-06 21:36:34'),(171,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 930 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":32}\"','2026-01-06 20:13:25','2026-01-06 20:13:25'),(172,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 930 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"930\\\"}\"','2026-01-06 20:13:25','2026-01-06 20:13:25'),(173,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 930 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"930\\\"}\"','2026-01-06 20:13:25','2026-01-06 20:13:25'),(174,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 950 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":33,\\\"amount\\\":\\\"950\\\"}\"','2026-01-06 20:13:40','2026-01-06 21:36:34'),(175,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 950 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":33}\"','2026-01-06 20:13:40','2026-01-06 20:13:40'),(176,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 950 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"950\\\"}\"','2026-01-06 20:13:40','2026-01-06 20:13:40'),(177,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 950 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"950\\\"}\"','2026-01-06 20:13:40','2026-01-06 20:13:40'),(178,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 970 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":34,\\\"amount\\\":\\\"970\\\"}\"','2026-01-06 20:13:52','2026-01-06 21:36:34'),(179,17,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 970 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":34}\"','2026-01-06 20:13:52','2026-01-06 20:13:52'),(180,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 970 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"970\\\"}\"','2026-01-06 20:13:52','2026-01-06 20:13:52'),(181,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 970 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"970\\\"}\"','2026-01-06 20:13:52','2026-01-06 20:13:52'),(182,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 980 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":35,\\\"amount\\\":\\\"980\\\"}\"','2026-01-06 20:14:05','2026-01-06 21:36:34'),(183,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 980 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":35}\"','2026-01-06 20:14:05','2026-01-06 20:14:05'),(184,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 980 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"980\\\"}\"','2026-01-06 20:14:05','2026-01-06 20:14:05'),(185,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 980 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"980\\\"}\"','2026-01-06 20:14:05','2026-01-06 20:14:05'),(186,4,'مزايدة جديدة','مزايدة جديدة على عليا انت امشي بعدي بمبلغ 1000 ريال','new_bid',1,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":36,\\\"amount\\\":\\\"1000\\\"}\"','2026-01-06 20:14:18','2026-01-06 21:36:34'),(187,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على عليا انت امشي بعدي بمبلغ 1000 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":11,\\\"bid_id\\\":36}\"','2026-01-06 20:14:18','2026-01-06 20:14:18'),(188,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 1000 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"1000\\\"}\"','2026-01-06 20:14:18','2026-01-06 20:14:18'),(189,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على عليا انت امشي بعدي. المزايدة الجديدة: 1000 ريال','outbid',0,'\"{\\\"product_id\\\":11,\\\"new_bid_amount\\\":\\\"1000\\\"}\"','2026-01-06 20:14:18','2026-01-06 20:14:18'),(190,4,'مزايدة جديدة','مزايدة جديدة على ليش كذة بمبلغ 900 ريال','new_bid',1,'\"{\\\"product_id\\\":17,\\\"bid_id\\\":37,\\\"amount\\\":\\\"900\\\"}\"','2026-01-06 20:16:26','2026-01-06 21:36:34'),(191,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على ليش كذة بمبلغ 900 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":17,\\\"bid_id\\\":37}\"','2026-01-06 20:16:26','2026-01-06 20:16:26'),(192,4,'مزايدة جديدة','مزايدة جديدة على ليش كذة بمبلغ 910 ريال','new_bid',1,'\"{\\\"product_id\\\":17,\\\"bid_id\\\":38,\\\"amount\\\":\\\"910\\\"}\"','2026-01-06 20:16:40','2026-01-06 21:36:34'),(193,17,'تم تقديم مزايدتك','تم تقديم مزايدتك على ليش كذة بمبلغ 910 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":17,\\\"bid_id\\\":38}\"','2026-01-06 20:16:40','2026-01-06 20:16:40'),(194,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 910 ريال','outbid',0,'\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"910\\\"}\"','2026-01-06 20:16:40','2026-01-06 20:16:40'),(195,4,'مزايدة جديدة','مزايدة جديدة على ليش كذة بمبلغ 920 ريال','new_bid',1,'\"{\\\"product_id\\\":17,\\\"bid_id\\\":39,\\\"amount\\\":\\\"920\\\"}\"','2026-01-06 20:16:52','2026-01-06 21:36:34'),(196,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على ليش كذة بمبلغ 920 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":17,\\\"bid_id\\\":39}\"','2026-01-06 20:16:52','2026-01-06 20:16:52'),(197,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 920 ريال','outbid',0,'\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"920\\\"}\"','2026-01-06 20:16:52','2026-01-06 20:16:52'),(198,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 920 ريال','outbid',0,'\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"920\\\"}\"','2026-01-06 20:16:52','2026-01-06 20:16:52'),(199,4,'مزايدة جديدة','مزايدة جديدة على ليش كذة بمبلغ 1200 ريال','new_bid',1,'\"{\\\"product_id\\\":17,\\\"bid_id\\\":40,\\\"amount\\\":\\\"1200\\\"}\"','2026-01-06 20:17:03','2026-01-06 21:36:34'),(200,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على ليش كذة بمبلغ 1200 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":17,\\\"bid_id\\\":40}\"','2026-01-06 20:17:03','2026-01-06 20:17:03'),(201,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 1200 ريال','outbid',0,'\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"1200\\\"}\"','2026-01-06 20:17:03','2026-01-06 20:17:03'),(202,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ليش كذة. المزايدة الجديدة: 1200 ريال','outbid',0,'\"{\\\"product_id\\\":17,\\\"new_bid_amount\\\":\\\"1200\\\"}\"','2026-01-06 20:17:03','2026-01-06 20:17:03'),(203,10,'مبروك! فزت في المزاد','تهانينا! فزت في مزاد عليا انت امشي بعدي بمبلغ 1000.00 ريال. يمكنك الآن طلب خدمة لوجستية.','auction_won',0,'\"{\\\"product_id\\\":11,\\\"bid_amount\\\":\\\"1000.00\\\",\\\"order_id\\\":4}\"','2026-01-06 20:21:12','2026-01-06 20:21:12'),(204,4,'انتهى المزاد','انتهى مزاد عليا انت امشي بعدي بنجاح. المبلغ النهائي: 1000.00 ريال','auction_ended',1,'\"{\\\"product_id\\\":11,\\\"winner_id\\\":10,\\\"final_amount\\\":\\\"1000.00\\\",\\\"order_id\\\":4}\"','2026-01-06 20:21:12','2026-01-06 21:36:34'),(205,7,'مبروك! فزت في المزاد','تهانينا! فزت في مزاد ليش كذة بمبلغ 1200.00 ريال. يمكنك الآن طلب خدمة لوجستية.','auction_won',0,'\"{\\\"product_id\\\":17,\\\"bid_amount\\\":\\\"1200.00\\\",\\\"order_id\\\":5}\"','2026-01-06 20:26:00','2026-01-06 20:26:00'),(206,4,'انتهى المزاد','انتهى مزاد ليش كذة بنجاح. المبلغ النهائي: 1200.00 ريال','auction_ended',1,'\"{\\\"product_id\\\":17,\\\"winner_id\\\":7,\\\"final_amount\\\":\\\"1200.00\\\",\\\"order_id\\\":5}\"','2026-01-06 20:26:00','2026-01-06 21:36:34'),(207,4,'انتهى المزاد','انتهى مزاد يلا باشوف بدون مزايدات','auction_ended_no_bids',1,'\"{\\\"product_id\\\":18}\"','2026-01-06 20:37:00','2026-01-06 21:36:34'),(208,4,'مزايدة جديدة','مزايدة جديدة على ضروري بمبلغ 600 ريال','new_bid',1,'\"{\\\"product_id\\\":19,\\\"bid_id\\\":41,\\\"amount\\\":\\\"600\\\"}\"','2026-01-06 20:43:12','2026-01-06 21:36:34'),(209,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على ضروري بمبلغ 600 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":19,\\\"bid_id\\\":41}\"','2026-01-06 20:43:12','2026-01-06 20:43:12'),(210,4,'مزايدة جديدة','مزايدة جديدة على ضروري بمبلغ 610 ريال','new_bid',1,'\"{\\\"product_id\\\":19,\\\"bid_id\\\":42,\\\"amount\\\":\\\"610\\\"}\"','2026-01-06 20:43:33','2026-01-06 21:36:34'),(211,17,'تم تقديم مزايدتك','تم تقديم مزايدتك على ضروري بمبلغ 610 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":19,\\\"bid_id\\\":42}\"','2026-01-06 20:43:33','2026-01-06 20:43:33'),(212,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 610 ريال','outbid',0,'\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"610\\\"}\"','2026-01-06 20:43:33','2026-01-06 20:43:33'),(213,4,'مزايدة جديدة','مزايدة جديدة على ضروري بمبلغ 640 ريال','new_bid',1,'\"{\\\"product_id\\\":19,\\\"bid_id\\\":43,\\\"amount\\\":\\\"640\\\"}\"','2026-01-06 20:43:48','2026-01-06 21:36:34'),(214,7,'تم تقديم مزايدتك','تم تقديم مزايدتك على ضروري بمبلغ 640 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":19,\\\"bid_id\\\":43}\"','2026-01-06 20:43:48','2026-01-06 20:43:48'),(215,10,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 640 ريال','outbid',0,'\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"640\\\"}\"','2026-01-06 20:43:48','2026-01-06 20:43:48'),(216,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 640 ريال','outbid',0,'\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"640\\\"}\"','2026-01-06 20:43:48','2026-01-06 20:43:48'),(217,4,'مزايدة جديدة','مزايدة جديدة على ضروري بمبلغ 680 ريال','new_bid',1,'\"{\\\"product_id\\\":19,\\\"bid_id\\\":44,\\\"amount\\\":\\\"680\\\"}\"','2026-01-06 20:44:13','2026-01-06 21:36:34'),(218,10,'تم تقديم مزايدتك','تم تقديم مزايدتك على ضروري بمبلغ 680 ريال بنجاح','bid_placed',0,'\"{\\\"product_id\\\":19,\\\"bid_id\\\":44}\"','2026-01-06 20:44:13','2026-01-06 20:44:13'),(219,17,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 680 ريال','outbid',0,'\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"680\\\"}\"','2026-01-06 20:44:13','2026-01-06 20:44:13'),(220,7,'تم تجاوز مزايدتك','تم تجاوز مزايدتك على ضروري. المزايدة الجديدة: 680 ريال','outbid',0,'\"{\\\"product_id\\\":19,\\\"new_bid_amount\\\":\\\"680\\\"}\"','2026-01-06 20:44:13','2026-01-06 20:44:13'),(221,10,'مبروك! فزت في المزاد','تهانينا! فزت في مزاد ضروري بمبلغ 680.00 ريال. يمكنك الآن طلب خدمة لوجستية.','auction_won',0,'\"{\\\"product_id\\\":19,\\\"bid_amount\\\":\\\"680.00\\\",\\\"order_id\\\":6}\"','2026-01-06 20:47:00','2026-01-06 20:47:00'),(222,4,'انتهى المزاد','انتهى مزاد ضروري بنجاح. المبلغ النهائي: 680.00 ريال','auction_ended',1,'\"{\\\"product_id\\\":19,\\\"winner_id\\\":10,\\\"final_amount\\\":\\\"680.00\\\",\\\"order_id\\\":6}\"','2026-01-06 20:47:00','2026-01-06 21:36:34'),(223,8,'طلب جديد','لديك طلب جديد على منتج زيتوووووون بكمية 600 كيلو','new_order',0,'\"{\\\"order_id\\\":7,\\\"product_id\\\":4,\\\"quantity\\\":\\\"600\\\"}\"','2026-01-06 20:51:02','2026-01-06 20:51:02'),(224,10,'تم إنشاء الطلب','تم إنشاء طلبك على منتج زيتوووووون بنجاح','order_created',0,'\"{\\\"order_id\\\":7,\\\"product_id\\\":4}\"','2026-01-06 20:51:02','2026-01-06 20:51:02');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,7,3,30.00,3000.00,'processing','logistics',0,'2025-12-23 22:02:00','2025-12-23 22:15:16'),(2,7,2,40.00,4000.00,'cancelled','logistics',0,'2025-12-23 22:30:44','2025-12-23 22:47:23'),(3,10,5,800.00,200000.00,'confirmed','logistics',0,'2026-01-03 08:34:47','2026-01-03 08:59:31'),(4,10,11,100.00,1000.00,'pending','to_be_determined',0,'2026-01-06 20:21:12','2026-01-06 20:21:12'),(5,7,17,600.00,1200.00,'pending','to_be_determined',0,'2026-01-06 20:26:00','2026-01-06 20:26:00'),(6,10,19,900.00,680.00,'pending','to_be_determined',0,'2026-01-06 20:47:00','2026-01-06 20:47:00'),(7,10,4,600.00,150000.00,'pending','logistics',0,'2026-01-06 20:51:01','2026-01-06 20:51:01');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (5,'App\\Models\\User',5,'auth-token','e534102e213cdf2fc36efd682c91a2c7441f85afa5303e2066bff6c42bc3dbd8','[\"*\"]','2025-12-23 21:26:16',NULL,'2025-12-23 21:21:56','2025-12-23 21:26:16'),(6,'App\\Models\\User',8,'auth-token','e01b25ba272503b066f8895af4473b30e7b64d754b7f406f5a19f2076b800670','[\"*\"]','2025-12-23 21:44:40',NULL,'2025-12-23 21:28:26','2025-12-23 21:44:40'),(7,'App\\Models\\User',7,'auth-token','b3cd10b8e1454305ecedab2fe21ded7928ae52e59b3d3db687eb105dcfa0138e','[\"*\"]','2025-12-23 22:02:00',NULL,'2025-12-23 21:47:25','2025-12-23 22:02:00'),(8,'App\\Models\\User',8,'auth-token','bb8d15f6ebb521bca06edbe052c9380ac73e3cd9e4cdede364619f23864f4d52','[\"*\"]','2025-12-23 22:17:32',NULL,'2025-12-23 22:05:29','2025-12-23 22:17:32'),(9,'App\\Models\\User',7,'auth-token','f70bfff50dfb497614e49c7a8e26249fcab230f21194c122d4dfd567564f640c','[\"*\"]','2025-12-23 22:32:12',NULL,'2025-12-23 22:21:18','2025-12-23 22:32:12'),(10,'App\\Models\\User',8,'auth-token','81c5e27b8db6016d4943901892bb97bfc79228100803db1c0b31ee85dc9a96b8','[\"*\"]','2025-12-23 22:37:27',NULL,'2025-12-23 22:33:16','2025-12-23 22:37:27'),(11,'App\\Models\\User',8,'auth-token','4ff9df35ac1ba359c13df357d39094bbf3ca41ea599a0cb28b9e9a175d361e76','[\"*\"]','2025-12-23 23:57:48',NULL,'2025-12-23 22:37:53','2025-12-23 23:57:48'),(13,'App\\Models\\User',8,'auth-token','c696b0ce73d9b5dbbbbf2156fba041dedd470540e1f2cb1748f0b3268c3ed926','[\"*\"]','2025-12-27 20:40:59',NULL,'2025-12-27 20:24:51','2025-12-27 20:40:59'),(14,'App\\Models\\User',6,'auth-token','79c0808a4e4d67b3c34466d0950f5e6a76958252baf6ff17f886a460b028edb2','[\"*\"]','2025-12-27 20:48:35',NULL,'2025-12-27 20:45:09','2025-12-27 20:48:35'),(15,'App\\Models\\User',8,'auth-token','d1bbb55e4eb8907911c1776b14eac3c84e302c6a97092d274a4f03b50b8bb197','[\"*\"]','2025-12-27 22:04:54',NULL,'2025-12-27 20:49:16','2025-12-27 22:04:54'),(16,'App\\Models\\User',8,'auth-token','ce87b959851b49459300e7ebd90831d418c933a78fdabc299b921b05597608b6','[\"*\"]','2025-12-27 22:08:25',NULL,'2025-12-27 22:05:47','2025-12-27 22:08:25'),(17,'App\\Models\\User',9,'auth-token','f4bc076be119d63fef05c99272bfdda699fa96f4146830f27e5176a4210569b8','[\"*\"]','2025-12-27 22:17:45',NULL,'2025-12-27 22:12:00','2025-12-27 22:17:45'),(18,'App\\Models\\User',8,'auth-token','fcf928c29faf75cab6b894af8c7b10e0efb7224277f721c5f7b3213d89f7a95f','[\"*\"]','2025-12-27 22:29:14',NULL,'2025-12-27 22:19:51','2025-12-27 22:29:14'),(19,'App\\Models\\User',11,'auth-token','697cf7c5afdd82ba5b245d9a94bf6d6a0f728d0b2fed0859acf82a2290b7bf1f','[\"*\"]','2025-12-27 22:47:11',NULL,'2025-12-27 22:44:27','2025-12-27 22:47:11'),(20,'App\\Models\\User',9,'auth-token','84efcc00fe838fa7106064eaca5dc9d3b2e50b984ee1a3bc20b86fc3f4045117','[\"*\"]','2025-12-27 22:52:09',NULL,'2025-12-27 22:48:48','2025-12-27 22:52:09'),(21,'App\\Models\\User',6,'auth-token','87a7c4fb4a34c186c2cd1e053641490045693dd4f7a32ac93f22f78d7a195eda','[\"*\"]','2025-12-27 22:55:09',NULL,'2025-12-27 22:54:34','2025-12-27 22:55:09'),(22,'App\\Models\\User',13,'auth-token','6a837944a1d70077b1589f52c8c15c120292d3d59d573150139f445b81575de4','[\"*\"]','2025-12-27 23:01:22',NULL,'2025-12-27 22:56:34','2025-12-27 23:01:22'),(23,'App\\Models\\User',11,'auth-token','f5a2cb8f2147d6dbd06d920eb00554226422093c1ec458bdbdb6e25fbf8437ec','[\"*\"]','2025-12-27 23:03:23',NULL,'2025-12-27 23:02:39','2025-12-27 23:03:23'),(24,'App\\Models\\User',11,'auth-token','728f48e5f2d6b999b96124e6523b6b0eaa27d7d6f21dab52d4194d5a3b6d6a6c','[\"*\"]',NULL,NULL,'2025-12-28 01:15:28','2025-12-28 01:15:28'),(26,'App\\Models\\User',11,'auth-token','77b9b58fe3c01b051fd27e9d95beb96448dcaa03ae1251a1015f1531b95422d2','[\"*\"]','2025-12-28 01:46:30',NULL,'2025-12-28 01:44:09','2025-12-28 01:46:30'),(27,'App\\Models\\User',11,'auth-token','00e166af7dc167c466f3efee8df6a1f7ab37912cca513836a99c86fa54b8883b','[\"*\"]','2025-12-28 01:48:28',NULL,'2025-12-28 01:47:58','2025-12-28 01:48:28'),(29,'App\\Models\\User',7,'auth-token','644447a6ebc999555fa5a74474dffbda71aab0615aaae37f18f9d849cad2bc86','[\"*\"]','2025-12-28 05:42:29',NULL,'2025-12-28 02:01:40','2025-12-28 05:42:29'),(30,'App\\Models\\User',10,'auth-token','5968751f3bea7c81db5a78da81acba5512c732cc95a81cccc5ae3dcbc829381d','[\"*\"]','2025-12-28 05:39:02',NULL,'2025-12-28 02:01:55','2025-12-28 05:39:02'),(31,'App\\Models\\User',11,'auth-token','11624e1a0a7e42ad5f2367745834c5548e83013287ad3a3424e5f1293a561910','[\"*\"]','2025-12-28 05:32:21',NULL,'2025-12-28 02:05:14','2025-12-28 05:32:21'),(33,'App\\Models\\User',7,'auth-token','bb864b5e9cb9df6f595e941fc4bae8780e3b03b87d9a62f75a1dbefb36502063','[\"*\"]','2025-12-28 06:04:26',NULL,'2025-12-28 05:55:53','2025-12-28 06:04:26'),(34,'App\\Models\\User',11,'auth-token','721235f85db4fa6db8fb53af45f4cd306bab3f01ead00543b63dd8263251b611','[\"*\"]','2025-12-29 10:39:20',NULL,'2025-12-29 10:31:57','2025-12-29 10:39:20'),(35,'App\\Models\\User',6,'auth-token','7b22a579a56bc246cb730d2df304cedc640bdd90419bf28e5d2e914f6c916800','[\"*\"]','2025-12-29 10:38:48',NULL,'2025-12-29 10:34:07','2025-12-29 10:38:48'),(39,'App\\Models\\User',10,'auth-token','ec70b4112ecde03c4d856194a8e924b23b32a439495b89a9480454edc64352e6','[\"*\"]','2026-01-03 08:49:07',NULL,'2026-01-03 08:19:35','2026-01-03 08:49:07'),(40,'App\\Models\\User',8,'auth-token','f34c395af5ac32f32151da01ad0ad39a4e76ca8a05f461cd8a3566d7d8170160','[\"*\"]','2026-01-03 08:39:31',NULL,'2026-01-03 08:38:16','2026-01-03 08:39:31'),(43,'App\\Models\\User',10,'auth-token','6b07ed32e21dbea8051bb2a026982a9f935b0b21aaab9991a0448a797c6f9454','[\"*\"]','2026-01-03 10:43:31',NULL,'2026-01-03 09:59:30','2026-01-03 10:43:31'),(44,'App\\Models\\User',7,'auth-token','81d98d34aa6b5539c5ade10fb486a97620ede7d8a817c323c59270100da6cb4d','[\"*\"]','2026-01-03 10:08:21',NULL,'2026-01-03 09:59:45','2026-01-03 10:08:21'),(45,'App\\Models\\User',10,'auth-token','bb1ad4c0aaef2858e7861a39a1d0fbc867aea3dce24590ce67e0aaa328b981ce','[\"*\"]','2026-01-03 10:45:48',NULL,'2026-01-03 10:44:17','2026-01-03 10:45:48'),(46,'App\\Models\\User',7,'auth-token','187d00e63396f7f4f28dbf048d6e5fca5d800852708aa8f4be1af2785619fd1f','[\"*\"]','2026-01-03 11:15:05',NULL,'2026-01-03 10:46:03','2026-01-03 11:15:05'),(47,'App\\Models\\User',15,'auth-token','66bfb89dbd43588a725f7678a7c8c99005b5c647dc29a753120b12a8ce0c841a','[\"*\"]','2026-01-03 11:08:44',NULL,'2026-01-03 10:46:32','2026-01-03 11:08:44'),(48,'App\\Models\\User',4,'auth-token','81947fb937984062d1f2ca3d7e4c102c9c4c545d87a01fb132049ab2e20a2f25','[\"*\"]','2026-01-06 21:36:38',NULL,'2026-01-03 11:26:13','2026-01-06 21:36:38'),(49,'App\\Models\\User',8,'auth-token','b4a29586d6c4950dd5de82a0e5615f9a00dc954506828de2c25d9e5d5abbdb4e','[\"*\"]','2026-01-03 11:42:19',NULL,'2026-01-03 11:41:22','2026-01-03 11:42:19'),(50,'App\\Models\\User',10,'auth-token','3c2d9f4507c91efa10d92d282d1d729ec707461eede8e6be17164a98b2bc1c98','[\"*\"]','2026-01-06 19:06:10',NULL,'2026-01-06 18:37:42','2026-01-06 19:06:10'),(51,'App\\Models\\User',7,'auth-token','1718ccbb44f454610a4d540266dbcb5ea4b1296f2af2337520e3cf651bd2ebef','[\"*\"]','2026-01-06 19:02:56',NULL,'2026-01-06 18:37:56','2026-01-06 19:02:56'),(52,'App\\Models\\User',17,'auth-token','5f21186de3afcf77269bb9a57f51a377273eba390c6c53a834d9a06f29e80fa0','[\"*\"]','2026-01-06 18:53:00',NULL,'2026-01-06 18:38:13','2026-01-06 18:53:00'),(53,'App\\Models\\User',7,'auth-token','fcc45295727603c6fca976fb84ff69d7a60df5ee47b991bc1c732a0cbe9c7092','[\"*\"]','2026-01-06 20:43:48',NULL,'2026-01-06 19:45:23','2026-01-06 20:43:48'),(54,'App\\Models\\User',10,'auth-token','73e7636157979d20f7f9595d1240e70b24678d595d179588580dec7e8174fe2b','[\"*\"]','2026-01-06 20:54:13',NULL,'2026-01-06 19:45:39','2026-01-06 20:54:13'),(55,'App\\Models\\User',17,'auth-token','f0af9dd6162faf8565646896db1ffa20c228f62f3b228da6939b3c2f9d431d95','[\"*\"]','2026-01-06 20:43:33',NULL,'2026-01-06 19:45:59','2026-01-06 20:43:33');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,5,'موز','جرب من موزنا ومستحيل تندم','فواكه',NULL,NULL,100.00,'كيلو','بني مطر','store','rejected',NULL,NULL,100.00,NULL,NULL,NULL,'2025-12-23 21:26:16','2026-01-03 08:24:33'),(2,8,'تفاح','جرب','فواكه',NULL,NULL,50.00,'طن','بني الحارث','store','approved','2025-12-23 21:43:30',NULL,100.00,NULL,NULL,NULL,'2025-12-23 21:29:14','2025-12-23 22:47:23'),(3,8,'جوافة','جرب','فواكه',NULL,NULL,20.00,'طن','بني الحارث','store','approved',NULL,NULL,100.00,NULL,NULL,NULL,'2025-12-23 21:34:48','2025-12-23 22:02:00'),(4,8,'زيتوووووون','جرب','فواكه',NULL,NULL,200.00,'كيلو','بني الحارث','store','approved','2026-01-03 08:23:16',NULL,250.00,NULL,NULL,NULL,'2025-12-23 22:49:42','2026-01-06 20:51:01'),(5,8,'عمبروت','ماشاء الله','فواكه',NULL,NULL,0.00,'كيلو','بني الحارث','store','approved','2026-01-03 08:23:07',NULL,250.00,NULL,NULL,NULL,'2025-12-23 23:06:03','2026-01-03 08:34:47'),(6,8,'عمبروت','ماشاء الله','فواكه',NULL,NULL,900.00,'كيلو','بني الحارث','auction','rejected',NULL,NULL,NULL,250.00,NULL,NULL,'2025-12-23 23:11:28','2025-12-23 23:20:19'),(7,8,'مزاد علني','شوف وزايد','fruits',NULL,NULL,900.00,'كيلو','بني الحارث','auction','closed','2025-12-27 23:32:30',NULL,NULL,100.00,'2026-01-06 18:37:00','2026-01-06 18:47:00','2025-12-23 23:14:39','2026-01-06 18:52:14'),(8,8,'بانغير المزاد','مزاد علني يبدأ','fruits',NULL,NULL,500.00,'كيلو','خولان الطيال','auction','closed','2025-12-27 23:35:14',NULL,NULL,700.00,'2026-01-03 09:53:00','2026-01-03 10:01:00','2025-12-23 23:15:26','2026-01-06 18:52:14'),(9,8,'عمبروت','ماشاء الله','فواكه',NULL,NULL,900.00,'كيلو','بني الحارث','auction','rejected',NULL,NULL,NULL,400.00,NULL,NULL,'2025-12-23 23:15:34','2026-01-03 08:24:21'),(11,4,'عليا انت امشي بعدي','جبن مالح وفاصولياء','grains',NULL,NULL,100.00,'كيلو','بيروت','auction','closed',NULL,NULL,NULL,90.00,'2026-01-06 20:11:00','2026-01-06 20:15:00','2025-12-23 23:51:09','2026-01-06 20:21:12'),(12,11,'طري طري','طماطم عضوية طازجة من مزارع صنعاء','vegetables',NULL,NULL,8.00,'طن','صنعاء','auction','closed','2025-12-28 02:06:16',NULL,NULL,700000.00,'2026-01-03 10:05:00','2026-01-03 10:15:00','2025-12-28 02:06:06','2026-01-06 18:52:14'),(13,11,'الان باجي اجرب','طماطم عضوية طازجة من مزارع صنعاء','vegetables',NULL,NULL,500.00,'كيلو','صنعاء','auction','closed','2025-12-28 02:13:36',NULL,NULL,800.00,'2026-01-06 20:03:00','2026-01-06 20:10:00','2025-12-28 02:13:23','2026-01-06 20:01:10'),(14,11,'الان بانجرب','طماطم عضوية طازجة من مزارع صنعاء','vegetables',NULL,NULL,500.00,'كجم','صنعاء','auction','closed','2025-12-28 02:17:19',NULL,NULL,800.00,'2026-01-06 19:59:00','2026-01-06 20:10:00','2025-12-28 02:17:02','2026-01-06 19:56:40'),(15,11,'مزاد طماطم عضوية','طماطم عضوية طازجة من مزارع صنعاء','خضروات',NULL,NULL,500.00,'كجم','صنعاء','auction','closed','2025-12-28 05:32:50',NULL,NULL,5000.00,'2025-12-28 05:35:00','2025-12-28 05:40:00','2025-12-28 05:32:21','2026-01-06 18:52:14'),(16,4,'الل يفوته المزاد يايندم','طماطم روعة','خضروات',NULL,NULL,1000.00,'طن','صنعاء','auction','closed',NULL,NULL,NULL,2500.00,'2026-01-03 09:21:00','2026-01-03 09:30:00','2026-01-03 09:19:23','2026-01-06 18:52:14'),(17,4,'ليش كذة','طماطم لذيذة','vegetables',NULL,NULL,600.00,'كيلو','تعز','auction','closed',NULL,NULL,NULL,800.00,'2026-01-06 20:14:00','2026-01-06 20:26:00','2026-01-03 10:41:07','2026-01-06 20:26:00'),(18,4,'يلا باشوف','زيتون جنان','fruits',NULL,NULL,700.00,'كيلو','ذمار','auction','closed',NULL,NULL,NULL,500.00,'2026-01-06 20:33:00','2026-01-06 20:37:00','2026-01-06 20:31:03','2026-01-06 20:37:00'),(19,4,'ضروري','زيتون بلدي','fruits',NULL,NULL,900.00,'كيلو','صنعاء','auction','closed',NULL,NULL,NULL,400.00,'2026-01-06 20:42:00','2026-01-06 20:47:00','2026-01-06 20:39:32','2026-01-06 20:47:00');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `role_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','web','2025-12-20 02:57:53','2025-12-20 02:57:53'),(2,'farmer','web','2025-12-20 02:57:53','2025-12-20 02:57:53'),(3,'buyer','web','2025-12-20 02:57:53','2025-12-20 02:57:53'),(4,'consultant','web','2025-12-20 02:57:53','2025-12-20 02:57:53');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('0N94RoTk5oLsOK0H5KtR3auMI2PCPO6jYhihhZbz',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjFnRTJZd1N0bXR5b2d3YnRkYTI1T0hBbmJNVDlEWXBNZ2lGdkIzNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC90ZXJtcyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1767006630),('46URBvTRzH8BjAuF8KJ4OLjKix4RQkiBwgVA842N',NULL,'127.0.0.1','PostmanRuntime/7.51.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoib0hsRzU2TjBZU1Bwcko2RXpGalJPcGJ3VmpTWDVHRXpGeWdhSFoybiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9hcGkvYXVjdGlvbiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1767437242),('5C2TYO4uPvXi3VrWhY0FSWRbfnLq5KbnMjpu9gDo',NULL,'127.0.0.1','PostmanRuntime/7.51.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0tVRFN4RzVrZk9qcHU0a3dWdWFENzB5TWFzWWl1blNqVDhHRlkzVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvYXBpL2F1Y3Rpb25zP3N0YXR1cz1lbmRlZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1766901100),('aEQrxfpimKzrudYDlKn31eRvrlRRnhxf8IhzsCbh',NULL,'127.0.0.1','PostmanRuntime/7.51.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRllXaFViUEF1Uk5lZndhYldkeDNLMmNXUFJOd2JPbHppTzlSZ0VvTiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NjY6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9hcGkvY29uc3VsdGF0aW9uLXJlcXVlc3RzLzEvbXktY29uc3VsdGF0aW9ucyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1766879880),('Aph6whBwFBO0OwqUZf7qfU88M5z8JKufCbFuTEN1',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVNmaHVLRWZUU0xQT1J4eFVpSGZrNDVwNDFueE5HVEk4QlpBSEZQRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hdWN0aW9ucy8xNSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1766903086),('ftAYVhElgpdcx8gTKv2SyqFDxy6oFytdPJ3VUTEV',NULL,'127.0.0.1','PostmanRuntime/7.51.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXgxRFpSV05uVVVld21rZ1RaZUhvRjF3MnhZRHJFbUs1UVFaOE1qRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9hcGkvb3JkZXJzLzIvY2FuY2VsIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1766540327),('JPJ5tGTTkP7d41HgzheQ5vGrGl0McrLEdv18CJMh',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjBDTDY4M2tDUElFeGVBcVV0UHRJdlhnTlFUU3hwblloRHlpeXFoTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1767439555),('kerNcNXChvLBW94ojFK0aGiXUDBECAsf7J7z4J3N',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0xpU242ZzlEMWZ1T1FJNE9IelJ6TWtzZlI4WjdtQ3FJcGtOelc2cCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hdWN0aW9ucyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1767723749),('LoB1kWITaSO2OuSzsldmWc46t2fyKtf3NcXgHofe',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoia1U3TElSR1NoQ1ZJcWdVVUt6WlBLZ0FOckJxWVlQd010OGNhRk5meSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9vcmRlcnMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1767733285),('NQ4qVXHjNjkK5A0Fprl4uemuKqlFeYJ9yAcUPFoY',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzJzbXo5Z1dIbUxMSXIydkpqTGw1QnZVRTNyM0h1OWRmTXFjWFU0MSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VycyI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1767438938),('WAdt7CLghPL5EV24tVYviq7Nmnj1v2hAa2ZhYmdK',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiOThGeHZ0MG03RDBXakxXSHFleEZXT2NqOG1pNmJ5Qno5SXpiZG5NdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hdWN0aW9ucyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1766544672),('wFsjPLRnfEEMwQshbwHcQsVy8BQMGZMhnKFuvOsb',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3NKZmNIcHg3clpDazlFT3BCbldJOE1hZUVOYW5nUFFTZDM4c2IwTCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC8ud2VsbC1rbm93bi9hcHBzcGVjaWZpYy9jb20uY2hyb21lLmRldnRvb2xzLmpzb24iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1766210922);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (4,'محمد احمد الجنيد','mohammed.ahmed@gmail.com',NULL,'$2y$12$ZulQ/loioghqY6pxrTt09.1LaINv0CLS3pcAfaRQruZwowwTfLT8a','admin',1,'779991596','صنعاء','الاصبحي',NULL,NULL,'99999999',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-20 02:59:33','2025-12-20 02:59:33'),(5,'حمزة الجنيد','hamza@gmail.com',NULL,'$2y$12$ykHskKKbe38GE9GBNuD2/eabaJhGYkkDaI0HYc/TyklieXYr0G2em','farmer',1,'773851779','صنعاء','الاصبحي',NULL,NULL,'000000',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-20 03:01:03','2025-12-20 03:01:03'),(6,'مرتضى الجنيد','murtada@gmail.com',NULL,'$2y$12$APTzBpux0Mk7mfAY6msAk.pka7sKwv4R0foLn.a9X8M6QOv2Xigsi','consultant',1,'774724006','صنعاء','اللكمة',NULL,NULL,'1111111',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-20 03:02:04','2025-12-20 03:02:04'),(7,'عدنان الجنيد','adnan@gmail.com',NULL,'$2y$12$W9Y6w/yOtMUj1pLPtZHzu.coT0.TpUzp0hZZ15yJkZds6vUJYt5ia','buyer',1,'770261103','صنعاء','الاصبحي',NULL,NULL,'222222222',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-20 03:02:55','2025-12-20 03:02:55'),(8,'زيكو','z@gmail.com',NULL,'$2y$12$bjnyrm68rPOkMM2oTJFbReReryG.PMaid3ciQjbwIIfAobMAEyjx6','farmer',1,'730077739','تعز','الحوبان',NULL,NULL,'333333','individual',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-20 03:06:06','2025-12-20 03:06:06'),(9,'شاكر الجنيد','sh@gmail.com',NULL,'$2y$12$p62igWjzpfCQp.tMb4xdgee2o.1mZYD59.ejtJbhhl9rNKPGeIkai','consultant',1,'777304457','صنعاء','بيت بوس',NULL,NULL,'8888888',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-23 21:04:28','2025-12-23 21:04:28'),(10,'عبدالرحمن الجنيد','abod@gmail.com',NULL,'$2y$12$mjN0k/4n1MheQ8BzwpsQn.NHnNcJzAPV5eFALQwtM/CHp.uz1mrHG','buyer',1,'738867282','تعز','الحوجلة',NULL,NULL,'7777777',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-23 21:05:52','2025-12-23 21:05:52'),(11,'مراد الجنيد','m@gmail.com',NULL,'$2y$12$WNsfd7HFm/Tf5PEHM8yPreiMjqG73UDkMmcdrHia/OjaDotQFHthO','farmer',1,'778836321','عدن','الشيخ عثمان',NULL,NULL,'33333333',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-23 21:07:11','2025-12-23 21:07:17'),(12,'محمد احمد عبدالجليل الجنيد','modi@gmail.com',NULL,'$2y$12$2sVjOhHQqNRx9jGoxWZMAOFTR8rLNnufrQWgVSH0BXjMADjEnSJh2','admin',1,'777777777','صنعاء','المكتب الرئيسي',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-27 20:10:34','2025-12-27 20:10:34'),(13,'علي','ali@gmail.com',NULL,'$2y$12$9GtHWtpUyurUl4dO23oDq.Zu1DTyG1jUFaqr.bm6PA3/N8j19K00.','consultant',1,'770604899','صنعاء','الثلاثين',NULL,NULL,'8878786',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-27 20:15:30','2025-12-27 20:15:30'),(14,'عبدالكريم','abduh@gmail.com',NULL,'$2y$12$o55m5TNUy/YSuXvPO.V5uuTwwLrhrdpn1rOJHuMCocMukyAoy6vIe','admin',1,'777273748','صنعاء','الاصبحي',NULL,NULL,'437467833',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-27 21:51:15','2025-12-27 21:51:15'),(15,'حمادة','h@gmail.com',NULL,'$2y$12$LvFz0Ie0W1Va0nDrVrFa9eRnIkdbO8RfcEsWfEpANFC3en3GoY/9m','buyer',1,'777777775','صنعاء','الدائري',NULL,NULL,'87423842',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-29 08:42:08','2025-12-29 08:42:08'),(16,'مجلي','mugali@gmail.com',NULL,'$2y$12$CiC6gjRNJcebvid29OgFF.30xVzRXtpfO11Vw8EzlPtCam8AxNbBi','farmer',1,'778833992','الحديدة','16',NULL,NULL,'678','institution',NULL,'مؤسسة الخير',NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-29 11:21:59','2025-12-29 11:21:59'),(17,'عمروشة','am@gmail.com',NULL,'$2y$12$zKA0mJp6CrSyfLezrVkxn.y0dUizPLCjwQXdEegIdN6DeYUMd2F82','buyer',1,'776655441','صنعاء','النهضة',NULL,NULL,'87676867',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-01-06 18:35:14','2026-01-06 18:35:14');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'fram'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-07  0:51:40
