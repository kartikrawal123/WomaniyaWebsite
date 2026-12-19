/*M!999999\- enable the sandbox mode */ 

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
DROP TABLE IF EXISTS `wp_actionscheduler_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `hook` varchar(191) NOT NULL,
  `status` varchar(20) NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `priority` tinyint(3) unsigned NOT NULL DEFAULT 10,
  `args` varchar(191) DEFAULT NULL,
  `schedule` longtext DEFAULT NULL,
  `group_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `extended_args` varchar(8000) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  KEY `args` (`args`),
  KEY `group_id` (`group_id`),
  KEY `last_attempt_gmt` (`last_attempt_gmt`),
  KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  KEY `status_claim_id` (`status`,`claim_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_actionscheduler_actions` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_actions` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_actions` VALUES
(5,'woocommerce_run_update_callback','pending','2026-10-28 17:46:35','2026-10-28 17:46:35',10,'{\"update_callback\":[\"Automattic\\\\WooCommerce\\\\Internal\\\\VariationGallery\\\\Migration\",\"run\"]}','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209595;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209595;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(6,'action_scheduler/migration_hook','pending','2026-10-28 17:47:35','2026-10-28 17:47:35',10,'[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209655;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209655;}',2,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(7,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[50,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(8,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[51,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(9,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[52,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(10,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[53,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(11,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[54,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(12,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[55,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(13,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[56,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(14,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[57,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(15,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[58,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(16,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[59,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(17,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[60,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(18,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[61,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(19,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[62,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(20,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[63,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(21,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[64,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(22,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[65,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(23,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[66,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(24,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[67,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(25,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[68,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(26,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[69,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(27,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[70,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(28,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[71,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(29,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[72,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(30,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[73,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(31,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[74,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(32,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[75,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(33,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[76,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(34,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[77,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL),
(35,'woocommerce_run_product_attribute_lookup_update_callback','pending','2026-10-28 17:46:46','2026-10-28 17:46:46',10,'[78,1]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1793209606;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1793209606;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
/*!40000 ALTER TABLE `wp_actionscheduler_actions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_actionscheduler_claims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_claims` (
  `claim_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`claim_id`),
  KEY `date_created_gmt` (`date_created_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_actionscheduler_claims` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_actionscheduler_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_groups` (
  `group_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) NOT NULL,
  PRIMARY KEY (`group_id`),
  KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_actionscheduler_groups` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_groups` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_groups` VALUES
(1,'woocommerce-db-updates'),
(2,'action-scheduler-migration');
/*!40000 ALTER TABLE `wp_actionscheduler_groups` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_actionscheduler_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_logs` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `action_id` bigint(20) unsigned NOT NULL,
  `message` text NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`log_id`),
  KEY `action_id` (`action_id`),
  KEY `log_date_gmt` (`log_date_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_actionscheduler_logs` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_logs` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_logs` VALUES
(1,5,'action created','2026-10-28 17:46:35','2026-10-28 17:46:35'),
(2,6,'action created','2026-10-28 17:46:35','2026-10-28 17:46:35'),
(3,7,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(4,8,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(5,9,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(6,10,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(7,11,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(8,12,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(9,13,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(10,14,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(11,15,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(12,16,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(13,17,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(14,18,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(15,19,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(16,20,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(17,21,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(18,22,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(19,23,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(20,24,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(21,25,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(22,26,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(23,27,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(24,28,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(25,29,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(26,30,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(27,31,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(28,32,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(29,33,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(30,34,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45'),
(31,35,'action created','2026-10-28 17:46:45','2026-10-28 17:46:45');
/*!40000 ALTER TABLE `wp_actionscheduler_logs` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10)),
  KEY `woo_idx_comment_type` (`comment_type`),
  KEY `woo_idx_comment_date_type` (`comment_date_gmt`,`comment_type`,`comment_approved`,`comment_post_ID`),
  KEY `woo_idx_comment_approved_type` (`comment_approved`,`comment_type`,`comment_post_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=442 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES
(1,'cron','a:8:{i:1793209559;a:1:{s:26:\"action_scheduler_run_queue\";a:1:{s:32:\"0d04ed39571b55704c122d726248bbac\";a:3:{s:8:\"schedule\";s:12:\"every_minute\";s:4:\"args\";a:1:{i:0;s:7:\"WP Cron\";}s:8:\"interval\";i:60;}}}i:1793209595;a:6:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:20:\"jetpack_clean_nonces\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}s:20:\"jetpack_v2_heartbeat\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:33:\"wc_admin_process_orders_milestone\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}s:41:\"wp_privacy_personal_data_cleanup_requests\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1793209666;a:1:{s:30:\"wp_1_wc_regenerate_images_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:39:\"wp_1_wc_regenerate_images_cron_interval\";s:4:\"args\";a:0:{}s:8:\"interval\";i:300;}}}i:1793213159;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1793214959;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1793216759;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1793295995;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}','on'),
(2,'siteurl','https://womaniya.shop','on'),
(3,'home','https://womaniya.shop','on'),
(4,'blogname','O Womaniya','on'),
(5,'blogdescription','','on'),
(6,'users_can_register','0','on'),
(7,'admin_email','kartikrawal51@gmail.com','on'),
(8,'start_of_week','1','on'),
(9,'use_balanceTags','0','on'),
(10,'use_smilies','1','on'),
(11,'require_name_email','1','on'),
(12,'comments_notify','1','on'),
(13,'posts_per_rss','10','on'),
(14,'rss_use_excerpt','0','on'),
(15,'mailserver_url','mail.example.com','on'),
(16,'mailserver_login','login@example.com','on'),
(17,'mailserver_pass','','on'),
(18,'mailserver_port','110','on'),
(19,'default_category','1','on'),
(20,'default_comment_status','open','on'),
(21,'default_ping_status','open','on'),
(22,'default_pingback_flag','0','on'),
(23,'posts_per_page','10','on'),
(24,'date_format','F j, Y','on'),
(25,'time_format','g:i a','on'),
(26,'links_updated_date_format','F j, Y g:i a','on'),
(27,'comment_moderation','0','on'),
(28,'moderation_notify','1','on'),
(29,'permalink_structure','/%postname%/','on'),
(30,'rewrite_rules','a:278:{s:24:\"^wc-auth/v([1]{1})/(.*)?\";s:63:\"index.php?wc-auth-version=$matches[1]&wc-auth-route=$matches[2]\";s:21:\"^wc/file/transient/?$\";s:33:\"index.php?wc-transient-file-name=\";s:24:\"^wc/file/transient/(.+)$\";s:44:\"index.php?wc-transient-file-name=$matches[1]\";s:22:\"^wc-api/v([1-3]{1})/?$\";s:51:\"index.php?wc-api-version=$matches[1]&wc-api-route=/\";s:24:\"^wc-api/v([1-3]{1})(.*)?\";s:61:\"index.php?wc-api-version=$matches[1]&wc-api-route=$matches[2]\";s:7:\"shop/?$\";s:27:\"index.php?post_type=product\";s:37:\"shop/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:32:\"shop/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:24:\"shop/page/([0-9]{1,})/?$\";s:45:\"index.php?post_type=product&paged=$matches[1]\";s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:12:\"portfolio/?$\";s:29:\"index.php?post_type=portfolio\";s:42:\"portfolio/feed/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?post_type=portfolio&feed=$matches[1]\";s:37:\"portfolio/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?post_type=portfolio&feed=$matches[1]\";s:29:\"portfolio/page/([0-9]{1,})/?$\";s:47:\"index.php?post_type=portfolio&paged=$matches[1]\";s:15:\"^checkout-link$\";s:28:\"index.php?checkout-link=true\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:43:\"category/(.+?)/wc/file/transient(/(.*))?/?$\";s:65:\"index.php?category_name=$matches[1]&wc/file/transient=$matches[3]\";s:32:\"category/(.+?)/wc-api(/(.*))?/?$\";s:54:\"index.php?category_name=$matches[1]&wc-api=$matches[3]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:40:\"tag/([^/]+)/wc/file/transient(/(.*))?/?$\";s:55:\"index.php?tag=$matches[1]&wc/file/transient=$matches[3]\";s:29:\"tag/([^/]+)/wc-api(/(.*))?/?$\";s:44:\"index.php?tag=$matches[1]&wc-api=$matches[3]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:44:\"brand/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:39:\"brand/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?product_brand=$matches[1]&feed=$matches[2]\";s:20:\"brand/(.+?)/embed/?$\";s:46:\"index.php?product_brand=$matches[1]&embed=true\";s:32:\"brand/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?product_brand=$matches[1]&paged=$matches[2]\";s:14:\"brand/(.+?)/?$\";s:35:\"index.php?product_brand=$matches[1]\";s:55:\"product-category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:50:\"product-category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_cat=$matches[1]&feed=$matches[2]\";s:31:\"product-category/(.+?)/embed/?$\";s:44:\"index.php?product_cat=$matches[1]&embed=true\";s:43:\"product-category/(.+?)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_cat=$matches[1]&paged=$matches[2]\";s:25:\"product-category/(.+?)/?$\";s:33:\"index.php?product_cat=$matches[1]\";s:52:\"product-tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:47:\"product-tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?product_tag=$matches[1]&feed=$matches[2]\";s:28:\"product-tag/([^/]+)/embed/?$\";s:44:\"index.php?product_tag=$matches[1]&embed=true\";s:40:\"product-tag/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?product_tag=$matches[1]&paged=$matches[2]\";s:22:\"product-tag/([^/]+)/?$\";s:33:\"index.php?product_tag=$matches[1]\";s:35:\"product/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"product/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"product/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"product/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"product/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"product/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:24:\"product/([^/]+)/embed/?$\";s:40:\"index.php?product=$matches[1]&embed=true\";s:28:\"product/([^/]+)/trackback/?$\";s:34:\"index.php?product=$matches[1]&tb=1\";s:48:\"product/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:43:\"product/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:36:\"product/([^/]+)/page/?([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&paged=$matches[2]\";s:43:\"product/([^/]+)/comment-page-([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&cpage=$matches[2]\";s:44:\"product/([^/]+)/wc/file/transient(/(.*))?/?$\";s:59:\"index.php?product=$matches[1]&wc/file/transient=$matches[3]\";s:33:\"product/([^/]+)/wc-api(/(.*))?/?$\";s:48:\"index.php?product=$matches[1]&wc-api=$matches[3]\";s:50:\"product/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:61:\"product/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:39:\"product/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:50:\"product/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:32:\"product/([^/]+)(?:/([0-9]+))?/?$\";s:46:\"index.php?product=$matches[1]&page=$matches[2]\";s:24:\"product/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:34:\"product/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:54:\"product/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"product/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"product/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:30:\"product/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:47:\"wpb_gutenberg_param/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:57:\"wpb_gutenberg_param/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:77:\"wpb_gutenberg_param/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"wpb_gutenberg_param/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"wpb_gutenberg_param/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:53:\"wpb_gutenberg_param/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:36:\"wpb_gutenberg_param/([^/]+)/embed/?$\";s:67:\"index.php?post_type=wpb_gutenberg_param&name=$matches[1]&embed=true\";s:40:\"wpb_gutenberg_param/([^/]+)/trackback/?$\";s:61:\"index.php?post_type=wpb_gutenberg_param&name=$matches[1]&tb=1\";s:48:\"wpb_gutenberg_param/([^/]+)/page/?([0-9]{1,})/?$\";s:74:\"index.php?post_type=wpb_gutenberg_param&name=$matches[1]&paged=$matches[2]\";s:55:\"wpb_gutenberg_param/([^/]+)/comment-page-([0-9]{1,})/?$\";s:74:\"index.php?post_type=wpb_gutenberg_param&name=$matches[1]&cpage=$matches[2]\";s:56:\"wpb_gutenberg_param/([^/]+)/wc/file/transient(/(.*))?/?$\";s:86:\"index.php?post_type=wpb_gutenberg_param&name=$matches[1]&wc/file/transient=$matches[3]\";s:45:\"wpb_gutenberg_param/([^/]+)/wc-api(/(.*))?/?$\";s:75:\"index.php?post_type=wpb_gutenberg_param&name=$matches[1]&wc-api=$matches[3]\";s:62:\"wpb_gutenberg_param/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:73:\"wpb_gutenberg_param/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:51:\"wpb_gutenberg_param/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:62:\"wpb_gutenberg_param/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:44:\"wpb_gutenberg_param/([^/]+)(?:/([0-9]+))?/?$\";s:73:\"index.php?post_type=wpb_gutenberg_param&name=$matches[1]&page=$matches[2]\";s:36:\"wpb_gutenberg_param/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:46:\"wpb_gutenberg_param/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:66:\"wpb_gutenberg_param/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"wpb_gutenberg_param/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"wpb_gutenberg_param/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:42:\"wpb_gutenberg_param/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:37:\"portfolio/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:47:\"portfolio/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:67:\"portfolio/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"portfolio/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:62:\"portfolio/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:43:\"portfolio/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:26:\"portfolio/([^/]+)/embed/?$\";s:42:\"index.php?portfolio=$matches[1]&embed=true\";s:30:\"portfolio/([^/]+)/trackback/?$\";s:36:\"index.php?portfolio=$matches[1]&tb=1\";s:50:\"portfolio/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:48:\"index.php?portfolio=$matches[1]&feed=$matches[2]\";s:45:\"portfolio/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:48:\"index.php?portfolio=$matches[1]&feed=$matches[2]\";s:38:\"portfolio/([^/]+)/page/?([0-9]{1,})/?$\";s:49:\"index.php?portfolio=$matches[1]&paged=$matches[2]\";s:45:\"portfolio/([^/]+)/comment-page-([0-9]{1,})/?$\";s:49:\"index.php?portfolio=$matches[1]&cpage=$matches[2]\";s:46:\"portfolio/([^/]+)/wc/file/transient(/(.*))?/?$\";s:61:\"index.php?portfolio=$matches[1]&wc/file/transient=$matches[3]\";s:35:\"portfolio/([^/]+)/wc-api(/(.*))?/?$\";s:50:\"index.php?portfolio=$matches[1]&wc-api=$matches[3]\";s:52:\"portfolio/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:63:\"portfolio/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:41:\"portfolio/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:52:\"portfolio/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:34:\"portfolio/([^/]+)(?:/([0-9]+))?/?$\";s:48:\"index.php?portfolio=$matches[1]&page=$matches[2]\";s:26:\"portfolio/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:36:\"portfolio/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:56:\"portfolio/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:51:\"portfolio/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:51:\"portfolio/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:32:\"portfolio/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:54:\"portfolio_cat/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?portfolio_cat=$matches[1]&feed=$matches[2]\";s:49:\"portfolio_cat/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?portfolio_cat=$matches[1]&feed=$matches[2]\";s:30:\"portfolio_cat/([^/]+)/embed/?$\";s:46:\"index.php?portfolio_cat=$matches[1]&embed=true\";s:42:\"portfolio_cat/([^/]+)/page/?([0-9]{1,})/?$\";s:53:\"index.php?portfolio_cat=$matches[1]&paged=$matches[2]\";s:24:\"portfolio_cat/([^/]+)/?$\";s:35:\"index.php?portfolio_cat=$matches[1]\";s:56:\"portfolio_skill/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:54:\"index.php?portfolio_skill=$matches[1]&feed=$matches[2]\";s:51:\"portfolio_skill/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:54:\"index.php?portfolio_skill=$matches[1]&feed=$matches[2]\";s:32:\"portfolio_skill/([^/]+)/embed/?$\";s:48:\"index.php?portfolio_skill=$matches[1]&embed=true\";s:44:\"portfolio_skill/([^/]+)/page/?([0-9]{1,})/?$\";s:55:\"index.php?portfolio_skill=$matches[1]&paged=$matches[2]\";s:26:\"portfolio_skill/([^/]+)/?$\";s:37:\"index.php?portfolio_skill=$matches[1]\";s:33:\"block/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:43:\"block/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:63:\"block/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"block/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"block/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:39:\"block/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:22:\"block/([^/]+)/embed/?$\";s:38:\"index.php?block=$matches[1]&embed=true\";s:26:\"block/([^/]+)/trackback/?$\";s:32:\"index.php?block=$matches[1]&tb=1\";s:34:\"block/([^/]+)/page/?([0-9]{1,})/?$\";s:45:\"index.php?block=$matches[1]&paged=$matches[2]\";s:41:\"block/([^/]+)/comment-page-([0-9]{1,})/?$\";s:45:\"index.php?block=$matches[1]&cpage=$matches[2]\";s:42:\"block/([^/]+)/wc/file/transient(/(.*))?/?$\";s:57:\"index.php?block=$matches[1]&wc/file/transient=$matches[3]\";s:31:\"block/([^/]+)/wc-api(/(.*))?/?$\";s:46:\"index.php?block=$matches[1]&wc-api=$matches[3]\";s:48:\"block/[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:59:\"block/[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:37:\"block/[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:48:\"block/[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:30:\"block/([^/]+)(?:/([0-9]+))?/?$\";s:44:\"index.php?block=$matches[1]&page=$matches[2]\";s:22:\"block/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:32:\"block/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:52:\"block/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"block/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"block/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:28:\"block/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:50:\"block_cat/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:62:\"index.php?taxonomy=block_cat&term=$matches[1]&feed=$matches[2]\";s:45:\"block_cat/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:62:\"index.php?taxonomy=block_cat&term=$matches[1]&feed=$matches[2]\";s:26:\"block_cat/([^/]+)/embed/?$\";s:56:\"index.php?taxonomy=block_cat&term=$matches[1]&embed=true\";s:38:\"block_cat/([^/]+)/page/?([0-9]{1,})/?$\";s:63:\"index.php?taxonomy=block_cat&term=$matches[1]&paged=$matches[2]\";s:20:\"block_cat/([^/]+)/?$\";s:45:\"index.php?taxonomy=block_cat&term=$matches[1]\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:39:\"index.php?&page_id=79&cpage=$matches[1]\";s:28:\"wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:17:\"wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:37:\"comments/wc/file/transient(/(.*))?/?$\";s:40:\"index.php?&wc/file/transient=$matches[2]\";s:26:\"comments/wc-api(/(.*))?/?$\";s:29:\"index.php?&wc-api=$matches[2]\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:40:\"search/(.+)/wc/file/transient(/(.*))?/?$\";s:53:\"index.php?s=$matches[1]&wc/file/transient=$matches[3]\";s:29:\"search/(.+)/wc-api(/(.*))?/?$\";s:42:\"index.php?s=$matches[1]&wc-api=$matches[3]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:43:\"author/([^/]+)/wc/file/transient(/(.*))?/?$\";s:63:\"index.php?author_name=$matches[1]&wc/file/transient=$matches[3]\";s:32:\"author/([^/]+)/wc-api(/(.*))?/?$\";s:52:\"index.php?author_name=$matches[1]&wc-api=$matches[3]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:65:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:93:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc/file/transient=$matches[5]\";s:54:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:82:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&wc-api=$matches[5]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:52:\"([0-9]{4})/([0-9]{1,2})/wc/file/transient(/(.*))?/?$\";s:77:\"index.php?year=$matches[1]&monthnum=$matches[2]&wc/file/transient=$matches[4]\";s:41:\"([0-9]{4})/([0-9]{1,2})/wc-api(/(.*))?/?$\";s:66:\"index.php?year=$matches[1]&monthnum=$matches[2]&wc-api=$matches[4]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:39:\"([0-9]{4})/wc/file/transient(/(.*))?/?$\";s:56:\"index.php?year=$matches[1]&wc/file/transient=$matches[3]\";s:28:\"([0-9]{4})/wc-api(/(.*))?/?$\";s:45:\"index.php?year=$matches[1]&wc-api=$matches[3]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:36:\"(.?.+?)/wc/file/transient(/(.*))?/?$\";s:60:\"index.php?pagename=$matches[1]&wc/file/transient=$matches[3]\";s:25:\"(.?.+?)/wc-api(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&wc-api=$matches[3]\";s:28:\"(.?.+?)/order-pay(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&order-pay=$matches[3]\";s:33:\"(.?.+?)/order-received(/(.*))?/?$\";s:57:\"index.php?pagename=$matches[1]&order-received=$matches[3]\";s:25:\"(.?.+?)/orders(/(.*))?/?$\";s:49:\"index.php?pagename=$matches[1]&orders=$matches[3]\";s:29:\"(.?.+?)/view-order(/(.*))?/?$\";s:53:\"index.php?pagename=$matches[1]&view-order=$matches[3]\";s:28:\"(.?.+?)/downloads(/(.*))?/?$\";s:52:\"index.php?pagename=$matches[1]&downloads=$matches[3]\";s:31:\"(.?.+?)/edit-account(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-account=$matches[3]\";s:31:\"(.?.+?)/edit-address(/(.*))?/?$\";s:55:\"index.php?pagename=$matches[1]&edit-address=$matches[3]\";s:34:\"(.?.+?)/payment-methods(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&payment-methods=$matches[3]\";s:32:\"(.?.+?)/lost-password(/(.*))?/?$\";s:56:\"index.php?pagename=$matches[1]&lost-password=$matches[3]\";s:34:\"(.?.+?)/customer-logout(/(.*))?/?$\";s:58:\"index.php?pagename=$matches[1]&customer-logout=$matches[3]\";s:37:\"(.?.+?)/add-payment-method(/(.*))?/?$\";s:61:\"index.php?pagename=$matches[1]&add-payment-method=$matches[3]\";s:40:\"(.?.+?)/delete-payment-method(/(.*))?/?$\";s:64:\"index.php?pagename=$matches[1]&delete-payment-method=$matches[3]\";s:45:\"(.?.+?)/set-default-payment-method(/(.*))?/?$\";s:69:\"index.php?pagename=$matches[1]&set-default-payment-method=$matches[3]\";s:42:\".?.+?/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:53:\".?.+?/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:31:\".?.+?/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:42:\".?.+?/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:36:\"([^/]+)/wc/file/transient(/(.*))?/?$\";s:56:\"index.php?name=$matches[1]&wc/file/transient=$matches[3]\";s:25:\"([^/]+)/wc-api(/(.*))?/?$\";s:45:\"index.php?name=$matches[1]&wc-api=$matches[3]\";s:42:\"[^/]+/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:53:\"[^/]+/attachment/([^/]+)/wc/file/transient(/(.*))?/?$\";s:62:\"index.php?attachment=$matches[1]&wc/file/transient=$matches[3]\";s:31:\"[^/]+/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:42:\"[^/]+/attachment/([^/]+)/wc-api(/(.*))?/?$\";s:51:\"index.php?attachment=$matches[1]&wc-api=$matches[3]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','on'),
(31,'hack_file','0','on'),
(32,'blog_charset','UTF-8','on'),
(33,'moderation_keys','','off'),
(34,'active_plugins','a:3:{i:0;s:27:\"js_composer/js_composer.php\";i:1;s:37:\"kapee-extensions/kapee-extensions.php\";i:2;s:27:\"woocommerce/woocommerce.php\";}','on'),
(35,'category_base','','on'),
(36,'ping_sites','https://rpc.pingomatic.com/','on'),
(37,'comment_max_links','2','on'),
(38,'gmt_offset','0','on'),
(39,'default_email_category','1','on'),
(40,'recently_edited','','off'),
(41,'template','kapee','on'),
(42,'stylesheet','kapee-child','on'),
(43,'comment_registration','0','on'),
(44,'html_type','text/html','on'),
(45,'use_trackback','0','on'),
(46,'default_role','subscriber','on'),
(47,'db_version','61833','on'),
(48,'uploads_use_yearmonth_folders','1','on'),
(49,'upload_path','','on'),
(50,'blog_public','0','on'),
(51,'default_link_category','2','on'),
(52,'show_on_front','page','on'),
(53,'tag_base','','on'),
(54,'show_avatars','1','on'),
(55,'avatar_rating','G','on'),
(56,'upload_url_path','','on'),
(57,'thumbnail_size_w','150','on'),
(58,'thumbnail_size_h','150','on'),
(59,'thumbnail_crop','1','on'),
(60,'medium_size_w','300','on'),
(61,'medium_size_h','300','on'),
(62,'avatar_default','mystery','on'),
(63,'large_size_w','1024','on'),
(64,'large_size_h','1024','on'),
(65,'image_default_link_type','none','on'),
(66,'image_default_size','','on'),
(67,'image_default_align','','on'),
(68,'close_comments_for_old_posts','0','on'),
(69,'close_comments_days_old','14','on'),
(70,'thread_comments','1','on'),
(71,'thread_comments_depth','5','on'),
(72,'page_comments','0','on'),
(73,'comments_per_page','50','on'),
(74,'default_comments_page','newest','on'),
(75,'comment_order','asc','on'),
(76,'sticky_posts','a:0:{}','on'),
(77,'widget_categories','a:0:{}','on'),
(78,'widget_text','a:0:{}','on'),
(79,'widget_rss','a:0:{}','on'),
(80,'uninstall_plugins','a:0:{}','off'),
(81,'timezone_string','','on'),
(82,'page_for_posts','0','on'),
(83,'page_on_front','79','on'),
(84,'default_post_format','0','on'),
(85,'link_manager_enabled','0','on'),
(86,'finished_splitting_shared_terms','1','on'),
(87,'site_icon','0','on'),
(88,'medium_large_size_w','768','on'),
(89,'medium_large_size_h','0','on'),
(90,'wp_page_for_privacy_policy','3','on'),
(91,'show_comments_cookies_opt_in','1','on'),
(92,'admin_email_lifespan','1808761559','on'),
(93,'disallowed_keys','','off'),
(94,'comment_previously_approved','1','on'),
(95,'auto_plugin_theme_update_emails','a:0:{}','off'),
(96,'auto_update_core_dev','enabled','on'),
(97,'auto_update_core_minor','enabled','on'),
(98,'auto_update_core_major','enabled','on'),
(99,'wp_force_deactivated_plugins','a:0:{}','on'),
(100,'wp_attachment_pages_enabled','0','on'),
(101,'wp_notes_notify','1','on'),
(102,'initial_db_version','61833','on'),
(103,'wp_user_roles','a:7:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:115:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}s:8:\"customer\";a:2:{s:4:\"name\";s:8:\"Customer\";s:12:\"capabilities\";a:1:{s:4:\"read\";b:1;}}s:12:\"shop_manager\";a:2:{s:4:\"name\";s:12:\"Shop manager\";s:12:\"capabilities\";a:93:{s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:4:\"read\";b:1;s:18:\"read_private_pages\";b:1;s:18:\"read_private_posts\";b:1;s:10:\"edit_posts\";b:1;s:10:\"edit_pages\";b:1;s:20:\"edit_published_posts\";b:1;s:20:\"edit_published_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"edit_private_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:17:\"edit_others_pages\";b:1;s:13:\"publish_posts\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_posts\";b:1;s:12:\"delete_pages\";b:1;s:20:\"delete_private_pages\";b:1;s:20:\"delete_private_posts\";b:1;s:22:\"delete_published_pages\";b:1;s:22:\"delete_published_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:19:\"delete_others_pages\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:17:\"moderate_comments\";b:1;s:12:\"upload_files\";b:1;s:6:\"export\";b:1;s:6:\"import\";b:1;s:10:\"list_users\";b:1;s:18:\"edit_theme_options\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;}}}','on'),
(104,'fresh_site','0','off'),
(105,'user_count','1','off'),
(106,'widget_block','a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:227:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','auto'),
(107,'sidebars_widgets','a:11:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:17:\"shop-page-sidebar\";a:0:{}s:20:\"shop-filters-sidebar\";a:0:{}s:20:\"product-page-sidebar\";a:0:{}s:13:\"footer-area-1\";a:0:{}s:13:\"footer-area-2\";a:0:{}s:13:\"footer-area-3\";a:0:{}s:13:\"footer-area-4\";a:0:{}s:13:\"footer-area-5\";a:0:{}s:13:\"array_version\";i:3;}','auto'),
(108,'action_scheduler_hybrid_store_demarkation','4','auto'),
(109,'schema-ActionScheduler_StoreSchema','8.0.1793209559','auto'),
(110,'schema-ActionScheduler_LoggerSchema','3.0.1793209559','auto'),
(112,'woocommerce_newly_installed','yes','auto'),
(113,'woocommerce_order_stats_has_fulfillment_column','no','off'),
(114,'woocommerce_schema_version','920','auto'),
(115,'woocommerce_store_address','','on'),
(116,'woocommerce_store_address_2','','on'),
(117,'woocommerce_store_city','','on'),
(118,'woocommerce_default_country','IN:RJ','on'),
(119,'woocommerce_store_postcode','','on'),
(120,'woocommerce_allowed_countries','all','on'),
(121,'woocommerce_all_except_countries','','on'),
(122,'woocommerce_specific_allowed_countries','','on'),
(123,'woocommerce_ship_to_countries','','on'),
(124,'woocommerce_specific_ship_to_countries','','on'),
(125,'woocommerce_default_customer_address','base','on'),
(126,'woocommerce_address_autocomplete_enabled','no','on'),
(127,'woocommerce_calc_taxes','no','on'),
(128,'woocommerce_enable_coupons','yes','on'),
(129,'woocommerce_calc_discounts_sequentially','no','off'),
(130,'woocommerce_currency','INR','on'),
(131,'woocommerce_currency_pos','left','on'),
(132,'woocommerce_price_thousand_sep',',','on'),
(133,'woocommerce_price_decimal_sep','.','on'),
(134,'woocommerce_price_num_decimals','2','on'),
(135,'woocommerce_shop_page_id','5','on'),
(136,'woocommerce_cart_redirect_after_add','no','on'),
(137,'woocommerce_enable_ajax_add_to_cart','yes','on'),
(138,'woocommerce_placeholder_image','4','on'),
(139,'woocommerce_weight_unit','lbs','on'),
(140,'woocommerce_dimension_unit','in','on'),
(141,'woocommerce_enable_reviews','yes','on'),
(142,'woocommerce_review_rating_verification_label','yes','off'),
(143,'woocommerce_review_rating_verification_required','no','off'),
(144,'woocommerce_enable_review_rating','yes','on'),
(145,'woocommerce_review_rating_required','yes','off'),
(146,'woocommerce_manage_stock','yes','on'),
(147,'woocommerce_hold_stock_minutes','60','off'),
(148,'woocommerce_notify_low_stock','yes','off'),
(149,'woocommerce_notify_no_stock','yes','off'),
(150,'woocommerce_notify_backorder','yes','off'),
(151,'woocommerce_stock_email_recipient','kartikrawal51@gmail.com','off'),
(152,'woocommerce_notify_low_stock_amount','2','off'),
(153,'woocommerce_notify_no_stock_amount','0','on'),
(154,'woocommerce_hide_out_of_stock_items','no','on'),
(155,'woocommerce_stock_format','','on'),
(156,'woocommerce_file_download_method','force','off'),
(157,'woocommerce_downloads_redirect_fallback_allowed','no','off'),
(158,'woocommerce_downloads_require_login','no','off'),
(159,'woocommerce_downloads_grant_access_after_payment','yes','off'),
(160,'woocommerce_downloads_deliver_inline','','off'),
(161,'woocommerce_downloads_add_hash_to_filename','yes','on'),
(162,'woocommerce_downloads_count_partial','yes','on'),
(164,'woocommerce_attribute_lookup_direct_updates','no','on'),
(165,'woocommerce_attribute_lookup_optimized_updates','no','on'),
(166,'woocommerce_product_match_featured_image_by_sku','no','on'),
(167,'woocommerce_prices_include_tax','no','on'),
(168,'woocommerce_tax_based_on','shipping','on'),
(169,'woocommerce_shipping_tax_class','inherit','on'),
(170,'woocommerce_tax_round_at_subtotal','no','on'),
(171,'woocommerce_tax_classes','','on'),
(172,'woocommerce_tax_display_shop','excl','on'),
(173,'woocommerce_tax_display_cart','excl','on'),
(174,'woocommerce_price_display_suffix','','on'),
(175,'woocommerce_tax_total_display','itemized','off'),
(176,'woocommerce_enable_shipping_calc','yes','off'),
(177,'woocommerce_shipping_cost_requires_address','no','on'),
(178,'woocommerce_shipping_hide_rates_when_free','no','off'),
(179,'woocommerce_ship_to_destination','billing','off'),
(180,'woocommerce_shipping_debug_mode','no','on'),
(181,'woocommerce_enable_guest_checkout','yes','off'),
(182,'woocommerce_enable_checkout_login_reminder','no','off'),
(183,'woocommerce_enable_signup_and_login_from_checkout','no','off'),
(184,'woocommerce_enable_myaccount_registration','no','off'),
(185,'woocommerce_registration_generate_password','yes','off'),
(186,'woocommerce_registration_generate_username','yes','off'),
(187,'woocommerce_erasure_request_removes_order_data','no','off'),
(188,'woocommerce_erasure_request_removes_download_data','no','off'),
(189,'woocommerce_allow_bulk_remove_personal_data','no','off'),
(190,'woocommerce_registration_privacy_policy_text','Your personal data will be used to support your experience throughout this website, to manage access to your account, and for other purposes described in our [privacy_policy].','on'),
(191,'woocommerce_checkout_privacy_policy_text','Your personal data will be used to process your order, support your experience throughout this website, and for other purposes described in our [privacy_policy].','on'),
(192,'woocommerce_delete_inactive_accounts','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(193,'woocommerce_trash_pending_orders','','off'),
(194,'woocommerce_trash_failed_orders','','off'),
(195,'woocommerce_trash_cancelled_orders','','off'),
(196,'woocommerce_anonymize_refunded_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(197,'woocommerce_anonymize_completed_orders','a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}','off'),
(198,'woocommerce_email_from_address','kartikrawal51@gmail.com','off'),
(199,'woocommerce_email_reply_to_enabled','no','off'),
(200,'woocommerce_email_reply_to_name','','off'),
(201,'woocommerce_email_reply_to_address','','off'),
(202,'woocommerce_email_header_image','','off'),
(203,'woocommerce_email_header_image_width','120','on'),
(204,'woocommerce_email_header_alignment','left','on'),
(205,'woocommerce_email_font_family','Helvetica','on'),
(206,'woocommerce_email_footer_text','{site_title}<br />{store_address}','off'),
(207,'woocommerce_email_base_color','#720eec','off'),
(208,'woocommerce_email_background_color','#f7f7f7','off'),
(209,'woocommerce_email_body_background_color','#ffffff','off'),
(210,'woocommerce_email_text_color','#3c3c3c','off'),
(211,'woocommerce_email_footer_text_color','#3c3c3c','off'),
(212,'woocommerce_email_auto_sync_with_theme','no','off'),
(213,'woocommerce_pos_store_address','','on'),
(214,'woocommerce_pos_store_phone','','on'),
(215,'woocommerce_pos_store_email','kartikrawal51@gmail.com','on'),
(216,'woocommerce_pos_refund_returns_policy','','on'),
(217,'woocommerce_cart_page_id','6','off'),
(218,'woocommerce_checkout_page_id','7','off'),
(219,'woocommerce_myaccount_page_id','8','off'),
(220,'woocommerce_terms_page_id','','off'),
(221,'woocommerce_force_ssl_checkout','no','on'),
(222,'woocommerce_unforce_ssl_checkout','no','on'),
(223,'woocommerce_checkout_pay_endpoint','order-pay','on'),
(224,'woocommerce_checkout_order_received_endpoint','order-received','on'),
(225,'woocommerce_myaccount_add_payment_method_endpoint','add-payment-method','on'),
(226,'woocommerce_myaccount_delete_payment_method_endpoint','delete-payment-method','on'),
(227,'woocommerce_myaccount_set_default_payment_method_endpoint','set-default-payment-method','on'),
(228,'woocommerce_myaccount_orders_endpoint','orders','on'),
(229,'woocommerce_myaccount_view_order_endpoint','view-order','on'),
(230,'woocommerce_myaccount_downloads_endpoint','downloads','on'),
(231,'woocommerce_myaccount_edit_account_endpoint','edit-account','on'),
(232,'woocommerce_myaccount_edit_address_endpoint','edit-address','on'),
(233,'woocommerce_myaccount_payment_methods_endpoint','payment-methods','on'),
(234,'woocommerce_myaccount_lost_password_endpoint','lost-password','on'),
(235,'woocommerce_logout_endpoint','customer-logout','on'),
(236,'woocommerce_allow_tracking','no','on'),
(237,'woocommerce_show_marketplace_suggestions','yes','off'),
(238,'woocommerce_custom_orders_table_enabled','yes','on'),
(239,'woocommerce_analytics_enabled','yes','on'),
(240,'woocommerce_feature_rate_limit_checkout_enabled','no','on'),
(241,'woocommerce_feature_order_withdrawal_enabled','no','on'),
(242,'woocommerce_queue_flush_rewrite_rules','no','auto'),
(243,'woocommerce_feature_order_attribution_enabled','yes','on'),
(244,'woocommerce_hpos_datastore_caching_enabled','no','on'),
(245,'woocommerce_feature_remote_logging_enabled','yes','on'),
(246,'woocommerce_feature_deferred_transactional_emails_enabled','no','on'),
(247,'woocommerce_feature_customer_review_request_enabled','no','on'),
(248,'woocommerce_feature_email_improvements_enabled','no','on'),
(249,'woocommerce_email_improvements_disabled_count','1','auto'),
(250,'woocommerce_email_improvements_first_disabled_at','2026-10-28 17:46:00','auto'),
(251,'woocommerce_email_improvements_last_disabled_at','2026-10-28 17:46:00','auto'),
(252,'woocommerce_feature_blueprint_enabled','yes','on'),
(253,'woocommerce_feature_cost_of_goods_sold_enabled','no','on'),
(254,'woocommerce_feature_product_gallery_videos_enabled','no','on'),
(255,'woocommerce_hpos_fts_index_enabled','no','on'),
(256,'woocommerce_feature_block_email_editor_enabled','no','on'),
(257,'woocommerce_feature_mcp_integration_enabled','no','on'),
(258,'woocommerce_feature_destroy-empty-sessions_enabled','no','on'),
(259,'woocommerce_feature_rest_api_caching_enabled','no','on'),
(260,'woocommerce_cart_save_for_later_enabled','no','on'),
(261,'woocommerce_product_wishlist_enabled','no','on'),
(262,'woocommerce_feature_product_instance_caching_enabled','no','on'),
(263,'woocommerce_feature_customer_stock_notifications_enabled','no','on'),
(264,'woocommerce_feature_block_editor_unified_assets_enabled','no','on'),
(265,'woocommerce_single_image_width','600','on'),
(266,'woocommerce_thumbnail_image_width','300','on'),
(267,'woocommerce_checkout_highlight_required_fields','yes','on'),
(268,'woocommerce_demo_store','no','off'),
(269,'wc_downloads_approved_directories_mode','enabled','auto'),
(270,'woocommerce_permalinks','a:5:{s:12:\"product_base\";s:7:\"product\";s:13:\"category_base\";s:16:\"product-category\";s:8:\"tag_base\";s:11:\"product-tag\";s:14:\"attribute_base\";s:0:\"\";s:22:\"use_verbose_page_rules\";b:0;}','auto'),
(272,'default_product_cat','15','auto'),
(273,'woocommerce_refund_returns_page_id','9','auto'),
(274,'woocommerce_paypal_settings','a:25:{s:7:\"enabled\";s:2:\"no\";s:5:\"title\";s:6:\"PayPal\";s:11:\"description\";s:85:\"Pay via PayPal; you can pay with your credit card if you don\'t have a PayPal account.\";s:5:\"email\";s:23:\"kartikrawal51@gmail.com\";s:8:\"advanced\";s:0:\"\";s:8:\"testmode\";s:2:\"no\";s:13:\"paymentaction\";s:4:\"sale\";s:14:\"paypal_buttons\";s:3:\"yes\";s:14:\"invoice_prefix\";s:3:\"WC-\";s:13:\"send_shipping\";s:3:\"yes\";s:16:\"address_override\";s:2:\"no\";s:5:\"debug\";s:2:\"no\";s:9:\"image_url\";s:0:\"\";s:16:\"ipn_notification\";s:3:\"yes\";s:14:\"receiver_email\";s:23:\"kartikrawal51@gmail.com\";s:14:\"identity_token\";s:0:\"\";s:11:\"api_details\";s:0:\"\";s:12:\"api_username\";s:0:\"\";s:12:\"api_password\";s:0:\"\";s:13:\"api_signature\";s:0:\"\";s:20:\"sandbox_api_username\";s:0:\"\";s:20:\"sandbox_api_password\";s:0:\"\";s:21:\"sandbox_api_signature\";s:0:\"\";s:28:\"transact_onboarding_complete\";s:2:\"no\";s:12:\"_should_load\";s:2:\"no\";}','on'),
(275,'woocommerce_version','11.2.1','auto'),
(276,'woocommerce_db_version','11.2.1','auto'),
(277,'woocommerce_store_id','8e144d13-8916-4e0c-b210-27fefbbc1ebe','auto'),
(278,'woocommerce_admin_install_timestamp','1793209560','auto'),
(279,'woocommerce_inbox_variant_assignment','1','auto'),
(280,'woocommerce_remote_variant_assignment','56','auto'),
(281,'woocommerce_attribute_lookup_enabled','no','auto'),
(282,'woocommerce_admin_notices','a:0:{}','auto'),
(283,'woocommerce_maxmind_geolocation_settings','a:1:{s:15:\"database_prefix\";s:32:\"PaL8RsD4OEwTXO5e4QtoccfSJ3CHDtA3\";}','on'),
(284,'_transient_woocommerce_webhook_ids_status_active','a:0:{}','on'),
(285,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(286,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(287,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(288,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(289,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(290,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(291,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(292,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(293,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(294,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(295,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(296,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(297,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(298,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(299,'widget_woocommerce_widget_cart','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(300,'widget_woocommerce_layered_nav_filters','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(301,'widget_woocommerce_layered_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(302,'widget_woocommerce_price_filter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(303,'widget_woocommerce_product_categories','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(304,'widget_woocommerce_product_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(305,'widget_woocommerce_product_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(306,'widget_woocommerce_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(307,'widget_woocommerce_recently_viewed_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(308,'widget_woocommerce_top_rated_products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(309,'widget_woocommerce_recent_reviews','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(310,'widget_woocommerce_rating_filter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(311,'widget_wc_brands_brand_description','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(312,'widget_woocommerce_brand_nav','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(313,'widget_wc_brands_brand_thumbnails','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(314,'_transient_wc_attribute_taxonomies','a:0:{}','on'),
(315,'current_theme_supports_woocommerce','yes','auto'),
(318,'_transient_timeout_as-post-store-dependencies-met','1793295995','off'),
(319,'_transient_as-post-store-dependencies-met','yes','off'),
(320,'_site_transient_timeout_woocommerce_blocks_patterns','1795801595','off'),
(321,'_site_transient_woocommerce_blocks_patterns','a:2:{s:7:\"version\";s:6:\"11.2.1\";s:8:\"patterns\";a:21:{i:0;a:10:{s:5:\"title\";s:23:\"Coming Soon Entire Site\";s:4:\"slug\";s:35:\"woocommerce/coming-soon-entire-site\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:27:\"coming-soon-entire-site.php\";}i:1;a:10:{s:5:\"title\";s:22:\"Coming Soon Store Only\";s:4:\"slug\";s:34:\"woocommerce/coming-soon-store-only\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:26:\"coming-soon-store-only.php\";}i:2;a:10:{s:5:\"title\";s:11:\"Coming Soon\";s:4:\"slug\";s:23:\"woocommerce/coming-soon\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:15:\"coming-soon.php\";}i:3;a:10:{s:5:\"title\";s:12:\"Large Footer\";s:4:\"slug\";s:31:\"woocommerce-blocks/footer-large\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/footer\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:16:\"footer-large.php\";}i:4;a:10:{s:5:\"title\";s:23:\"Footer with Simple Menu\";s:4:\"slug\";s:37:\"woocommerce-blocks/footer-simple-menu\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/footer\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:22:\"footer-simple-menu.php\";}i:5;a:10:{s:5:\"title\";s:19:\"Footer with 3 Menus\";s:4:\"slug\";s:38:\"woocommerce-blocks/footer-with-3-menus\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/footer\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:23:\"footer-with-3-menus.php\";}i:6;a:10:{s:5:\"title\";s:20:\"Centered Header Menu\";s:4:\"slug\";s:39:\"woocommerce-blocks/header-centered-menu\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:27:\"header-centered-pattern.php\";}i:7;a:10:{s:5:\"title\";s:23:\"Distraction Free Header\";s:4:\"slug\";s:42:\"woocommerce-blocks/header-distraction-free\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:27:\"header-distraction-free.php\";}i:8;a:10:{s:5:\"title\";s:16:\"Essential Header\";s:4:\"slug\";s:35:\"woocommerce-blocks/header-essential\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:20:\"header-essential.php\";}i:9;a:10:{s:5:\"title\";s:12:\"Large Header\";s:4:\"slug\";s:31:\"woocommerce-blocks/header-large\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:16:\"header-large.php\";}i:10;a:10:{s:5:\"title\";s:14:\"Minimal Header\";s:4:\"slug\";s:33:\"woocommerce-blocks/header-minimal\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:25:\"core/template-part/header\";s:8:\"inserter\";s:0:\"\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:18:\"header-minimal.php\";}i:11;a:10:{s:5:\"title\";s:33:\"No Products Found - Clear Filters\";s:4:\"slug\";s:43:\"woocommerce/no-products-found-clear-filters\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:2:\"no\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:29:\"no-products-found-filters.php\";}i:12;a:10:{s:5:\"title\";s:17:\"No Products Found\";s:4:\"slug\";s:29:\"woocommerce/no-products-found\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:2:\"no\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:21:\"no-products-found.php\";}i:13;a:10:{s:5:\"title\";s:19:\"Default Coming Soon\";s:4:\"slug\";s:36:\"woocommerce/page-coming-soon-default\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:28:\"page-coming-soon-default.php\";}i:14;a:10:{s:5:\"title\";s:25:\"Coming Soon Image Gallery\";s:4:\"slug\";s:42:\"woocommerce/page-coming-soon-image-gallery\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:34:\"page-coming-soon-image-gallery.php\";}i:15;a:10:{s:5:\"title\";s:30:\"Coming Soon Minimal Left Image\";s:4:\"slug\";s:47:\"woocommerce/page-coming-soon-minimal-left-image\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:39:\"page-coming-soon-minimal-left-image.php\";}i:16;a:10:{s:5:\"title\";s:24:\"Coming Soon Modern Black\";s:4:\"slug\";s:41:\"woocommerce/page-coming-soon-modern-black\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:33:\"page-coming-soon-modern-black.php\";}i:17;a:10:{s:5:\"title\";s:29:\"Coming Soon Split Right Image\";s:4:\"slug\";s:46:\"woocommerce/page-coming-soon-split-right-image\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:38:\"page-coming-soon-split-right-image.php\";}i:18;a:10:{s:5:\"title\";s:34:\"Coming Soon with Header and Footer\";s:4:\"slug\";s:47:\"woocommerce/page-coming-soon-with-header-footer\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:11:\"coming-soon\";s:6:\"source\";s:39:\"page-coming-soon-with-header-footer.php\";}i:19;a:10:{s:5:\"title\";s:14:\"Product Search\";s:4:\"slug\";s:31:\"woocommerce/product-search-form\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:2:\"no\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:23:\"product-search-form.php\";}i:20;a:10:{s:5:\"title\";s:16:\"Related Products\";s:4:\"slug\";s:35:\"woocommerce-blocks/related-products\";s:11:\"description\";s:0:\"\";s:13:\"viewportWidth\";s:0:\"\";s:10:\"categories\";s:11:\"WooCommerce\";s:8:\"keywords\";s:0:\"\";s:10:\"blockTypes\";s:0:\"\";s:8:\"inserter\";s:5:\"false\";s:13:\"templateTypes\";s:0:\"\";s:6:\"source\";s:20:\"related-products.php\";}}}','off'),
(322,'vc_version','9.0.1','auto'),
(327,'product_cat_children','a:0:{}','auto'),
(328,'_transient_product_query-transient-version','1793209666.728160','on'),
(331,'_transient_product-transient-version','1793209605.983873','on'),
(386,'_transient_timeout_wc_term_counts','1795801666','off'),
(387,'_transient_wc_term_counts','a:4:{s:14:\"17_product_cat\";i:29;s:14:\"18_product_cat\";i:0;s:14:\"16_product_cat\";i:0;s:14:\"15_product_cat\";i:0;}','off'),
(388,'theme_mods_twentytwentyfive','a:1:{s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1793209606;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}','off'),
(389,'current_theme','Kapee Child','auto'),
(390,'theme_switched','','auto'),
(391,'kapee_options','a:8:{s:12:\"theme-layout\";s:4:\"wide\";s:21:\"theme-container-width\";s:4:\"1200\";s:9:\"lazy-load\";s:1:\"0\";s:14:\"site-preloader\";s:1:\"0\";s:11:\"back-to-top\";s:1:\"1\";s:18:\"back-to-top-mobile\";s:1:\"1\";s:20:\"mobile-bottom-navbar\";s:1:\"1\";s:20:\"header-mobile-search\";s:1:\"1\";}','auto'),
(392,'woocommerce_coming_soon','no','auto'),
(393,'woocommerce_custom_orders_table_created','yes','auto'),
(394,'woocommerce_custom_orders_table_data_sync_enabled','no','auto'),
(396,'woocommerce_bacs_settings','a:1:{s:7:\"enabled\";s:2:\"no\";}','auto'),
(397,'woocommerce_cheque_settings','a:1:{s:7:\"enabled\";s:2:\"no\";}','auto'),
(398,'woocommerce_cod_settings','a:1:{s:7:\"enabled\";s:2:\"no\";}','auto'),
(399,'theme_mods_kapee-child','a:2:{s:18:\"nav_menu_locations\";a:3:{s:10:\"ow-primary\";i:19;s:14:\"ow-footer-shop\";i:20;s:14:\"ow-footer-info\";i:21;}s:18:\"custom_css_post_id\";i:-1;}','auto'),
(400,'_transient_jetpack_autoloader_plugin_paths','a:1:{i:0;s:29:\"{{WP_PLUGIN_DIR}}/woocommerce\";}','on'),
(401,'widget_kapee-about-us','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(402,'widget_kapee-contact-us','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(403,'widget_kapee-author','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(404,'widget_kapee-recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(405,'widget_kapee-social-links','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(406,'widget_kapee-tab-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(407,'widget_kapee-instagram','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(408,'widget_kapee-twitter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(409,'widget_kapee-facebook-page','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(410,'widget_kapee-flickr','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(411,'widget_kapee-posts-list','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(412,'widget_kapee-portfolios','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(413,'widget_kapee-products-tab','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(414,'widget_kapee-products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(415,'widget_kapee-recent-viewed-products','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(416,'widget_kapee-recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(417,'widget_kapee-newsletter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(418,'widget_kapee-attributes-filter','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(419,'widget_kapee-product-brand','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(420,'widget_kapee_product_sorting','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(421,'widget_kapee-price-filter-list','a:1:{s:12:\"_multiwidget\";i:1;}','auto'),
(422,'_site_transient_timeout_wp_theme_files_patterns-855be10f2900e43dbc251d8f5f7cce6a','1793211466','off'),
(423,'_site_transient_wp_theme_files_patterns-855be10f2900e43dbc251d8f5f7cce6a','a:2:{s:7:\"version\";s:5:\"1.1.0\";s:8:\"patterns\";a:0:{}}','off'),
(424,'_site_transient_timeout_wp_theme_files_patterns-1a94be9fd111f6f2e819435d78cb03ed','1793211466','off'),
(425,'_site_transient_wp_theme_files_patterns-1a94be9fd111f6f2e819435d78cb03ed','a:2:{s:7:\"version\";s:5:\"1.7.6\";s:8:\"patterns\";a:0:{}}','off'),
(426,'woocommerce_maybe_regenerate_images_hash','f295711100eef51cf7195e603d0739ad','auto'),
(427,'wp_1_wc_regenerate_images_batch_44fa4db793bdb8412db97992f4f73d4e','a:41:{i:0;a:1:{s:13:\"attachment_id\";s:2:\"49\";}i:1;a:1:{s:13:\"attachment_id\";s:2:\"48\";}i:2;a:1:{s:13:\"attachment_id\";s:2:\"47\";}i:3;a:1:{s:13:\"attachment_id\";s:2:\"46\";}i:4;a:1:{s:13:\"attachment_id\";s:2:\"45\";}i:5;a:1:{s:13:\"attachment_id\";s:2:\"44\";}i:6;a:1:{s:13:\"attachment_id\";s:2:\"43\";}i:7;a:1:{s:13:\"attachment_id\";s:2:\"42\";}i:8;a:1:{s:13:\"attachment_id\";s:2:\"41\";}i:9;a:1:{s:13:\"attachment_id\";s:2:\"40\";}i:10;a:1:{s:13:\"attachment_id\";s:2:\"39\";}i:11;a:1:{s:13:\"attachment_id\";s:2:\"38\";}i:12;a:1:{s:13:\"attachment_id\";s:2:\"37\";}i:13;a:1:{s:13:\"attachment_id\";s:2:\"36\";}i:14;a:1:{s:13:\"attachment_id\";s:2:\"35\";}i:15;a:1:{s:13:\"attachment_id\";s:2:\"34\";}i:16;a:1:{s:13:\"attachment_id\";s:2:\"33\";}i:17;a:1:{s:13:\"attachment_id\";s:2:\"32\";}i:18;a:1:{s:13:\"attachment_id\";s:2:\"31\";}i:19;a:1:{s:13:\"attachment_id\";s:2:\"30\";}i:20;a:1:{s:13:\"attachment_id\";s:2:\"29\";}i:21;a:1:{s:13:\"attachment_id\";s:2:\"28\";}i:22;a:1:{s:13:\"attachment_id\";s:2:\"27\";}i:23;a:1:{s:13:\"attachment_id\";s:2:\"26\";}i:24;a:1:{s:13:\"attachment_id\";s:2:\"25\";}i:25;a:1:{s:13:\"attachment_id\";s:2:\"24\";}i:26;a:1:{s:13:\"attachment_id\";s:2:\"23\";}i:27;a:1:{s:13:\"attachment_id\";s:2:\"22\";}i:28;a:1:{s:13:\"attachment_id\";s:2:\"21\";}i:29;a:1:{s:13:\"attachment_id\";s:2:\"20\";}i:30;a:1:{s:13:\"attachment_id\";s:2:\"19\";}i:31;a:1:{s:13:\"attachment_id\";s:2:\"18\";}i:32;a:1:{s:13:\"attachment_id\";s:2:\"17\";}i:33;a:1:{s:13:\"attachment_id\";s:2:\"16\";}i:34;a:1:{s:13:\"attachment_id\";s:2:\"15\";}i:35;a:1:{s:13:\"attachment_id\";s:2:\"14\";}i:36;a:1:{s:13:\"attachment_id\";s:2:\"13\";}i:37;a:1:{s:13:\"attachment_id\";s:2:\"12\";}i:38;a:1:{s:13:\"attachment_id\";s:2:\"11\";}i:39;a:1:{s:13:\"attachment_id\";s:2:\"10\";}i:40;a:1:{s:13:\"attachment_id\";s:1:\"4\";}}','off'),
(428,'wp_calendar_block_has_published_posts','1','auto'),
(429,'_transient_wp_styles_for_blocks','a:2:{s:4:\"hash\";s:32:\"94289267f68ccac1fefa45915ab93347\";s:6:\"blocks\";a:9:{s:32:\"832dc2d864d79097d8b8b493ad93453b\";s:0:\"\";s:32:\"45d3e0c4afcbd8cf25cb1ba51abfb3d7\";s:46:\":root :where(.wp-block-icon svg){width: 24px;}\";s:32:\"feca6e996f694be2d29599793228e0d7\";s:0:\"\";s:32:\"5eef131663eddaf830554df656fc2968\";s:324:\":where(.wp-block-gallery.is-layout-flex){gap: var( --wp--style--gallery-gap-default, var( --gallery-block--gutter-size, var( --wp--style--block-gap, 0.5em ) ) );}:where(.wp-block-gallery.is-layout-grid){gap: var( --wp--style--gallery-gap-default, var( --gallery-block--gutter-size, var( --wp--style--block-gap, 0.5em ) ) );}\";s:32:\"c99c05932c6685777ec5b856698fcc7d\";s:118:\":where(.wp-block-latest-posts.is-layout-flex){gap: 1.25em;}:where(.wp-block-latest-posts.is-layout-grid){gap: 1.25em;}\";s:32:\"dec8d648f30b13caec8e61374591787d\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:32:\"6c35533f7a92cce94808323603db9fc8\";s:120:\":where(.wp-block-term-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-term-template.is-layout-grid){gap: 1.25em;}\";s:32:\"6a0505cd5c78a87ed77570cda43c1132\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:32:\"25a66f156386551185570f72a9f7d44e\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}','on'),
(430,'product_brand_children','a:0:{}','auto'),
(431,'_transient_timeout_wc_related_50','1793296152','off'),
(432,'_transient_wc_related_50','a:1:{s:51:\"limit=12&exclude_ids%5B0%5D=0&exclude_ids%5B1%5D=50\";a:28:{i:0;s:2:\"51\";i:1;s:2:\"52\";i:2;s:2:\"53\";i:3;s:2:\"54\";i:4;s:2:\"55\";i:5;s:2:\"56\";i:6;s:2:\"57\";i:7;s:2:\"58\";i:8;s:2:\"59\";i:9;s:2:\"60\";i:10;s:2:\"61\";i:11;s:2:\"62\";i:12;s:2:\"63\";i:13;s:2:\"64\";i:14;s:2:\"65\";i:15;s:2:\"66\";i:16;s:2:\"67\";i:17;s:2:\"68\";i:18;s:2:\"69\";i:19;s:2:\"70\";i:20;s:2:\"71\";i:21;s:2:\"72\";i:22;s:2:\"73\";i:23;s:2:\"74\";i:24;s:2:\"75\";i:25;s:2:\"76\";i:26;s:2:\"77\";i:27;s:2:\"78\";}}','off'),
(433,'woocommerce_checkout_phone_field','optional','auto'),
(434,'woocommerce_checkout_company_field','hidden','auto'),
(435,'woocommerce_checkout_address_2_field','optional','auto'),
(436,'_transient_timeout_wc_blocks_query_5363a57d92ddac380bcea0733b79eaad','1795801752','off'),
(437,'_transient_wc_blocks_query_5363a57d92ddac380bcea0733b79eaad','a:2:{s:7:\"version\";s:17:\"1793209666.728160\";s:5:\"value\";a:4:{i:0;i:78;i:1;i:77;i:2;i:76;i:3;i:75;}}','off'),
(438,'_transient_shipping-transient-version','1793209752.646797','on'),
(439,'_transient_timeout_wc_shipping_method_count','1795801752','off'),
(440,'_transient_wc_shipping_method_count','a:4:{s:7:\"version\";s:17:\"1793209752.646797\";s:6:\"legacy\";i:0;s:7:\"enabled\";i:0;s:8:\"disabled\";i:0;}','off'),
(441,'_transient_woocommerce_product_task_has_product_transient','no','on');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=799 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES
(2,3,'_wp_page_template','default'),
(3,4,'_wp_attached_file','woocommerce-placeholder.webp'),
(4,4,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"woocommerce-placeholder.webp\";s:8:\"filesize\";i:9892;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1362;}s:5:\"large\";a:5:{s:4:\"file\";s:38:\"woocommerce-placeholder-1024x1024.webp\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6032;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-150x150.webp\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:662;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-768x768.webp\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4240;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(5,10,'_wp_attached_file','2026/10/ow-2843-purple-1.jpg'),
(6,10,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:28:\"2026/10/ow-2843-purple-1.jpg\";s:8:\"filesize\";i:140283;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:28:\"ow-2843-purple-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:13260;}s:5:\"large\";a:5:{s:4:\"file\";s:29:\"ow-2843-purple-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:94934;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:28:\"ow-2843-purple-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5711;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"ow-2843-purple-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:94934;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:28:\"ow-2843-purple-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17157;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:28:\"ow-2843-purple-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:65052;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:28:\"ow-2843-purple-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3278;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(7,10,'_wp_attachment_image_alt','Purple Floral Suit design 2843 — product view'),
(8,11,'_wp_attached_file','2026/10/ow-2843-purple-2.jpg'),
(9,11,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:28:\"2026/10/ow-2843-purple-2.jpg\";s:8:\"filesize\";i:139902;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:28:\"ow-2843-purple-2-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:14694;}s:5:\"large\";a:5:{s:4:\"file\";s:29:\"ow-2843-purple-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:97114;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:28:\"ow-2843-purple-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6272;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"ow-2843-purple-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:97114;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:28:\"ow-2843-purple-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18429;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:28:\"ow-2843-purple-2-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:67402;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:28:\"ow-2843-purple-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3527;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(10,11,'_wp_attachment_image_alt','Purple Floral Suit design 2843 — detail view'),
(11,12,'_wp_attached_file','2026/10/ow-2843-wine-1.jpg'),
(12,12,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:26:\"2026/10/ow-2843-wine-1.jpg\";s:8:\"filesize\";i:129857;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:26:\"ow-2843-wine-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:13209;}s:5:\"large\";a:5:{s:4:\"file\";s:27:\"ow-2843-wine-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:90061;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:26:\"ow-2843-wine-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5766;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"ow-2843-wine-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:90061;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:26:\"ow-2843-wine-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16844;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:26:\"ow-2843-wine-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:61994;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:26:\"ow-2843-wine-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3320;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(13,12,'_wp_attachment_image_alt','Wine Floral Suit design 2843 — product view'),
(14,13,'_wp_attached_file','2026/10/ow-2843-wine-2.jpg'),
(15,13,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:26:\"2026/10/ow-2843-wine-2.jpg\";s:8:\"filesize\";i:124222;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:26:\"ow-2843-wine-2-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:14205;}s:5:\"large\";a:5:{s:4:\"file\";s:27:\"ow-2843-wine-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:89347;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:26:\"ow-2843-wine-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6146;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"ow-2843-wine-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:89347;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:26:\"ow-2843-wine-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17551;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:26:\"ow-2843-wine-2-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:62999;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:26:\"ow-2843-wine-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3503;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(16,13,'_wp_attachment_image_alt','Wine Floral Suit design 2843 — detail view'),
(17,14,'_wp_attached_file','2026/10/ow-maharani-1.jpg'),
(18,14,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:25:\"2026/10/ow-maharani-1.jpg\";s:8:\"filesize\";i:231714;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"ow-maharani-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19740;}s:5:\"large\";a:5:{s:4:\"file\";s:26:\"ow-maharani-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:147809;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"ow-maharani-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7792;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:26:\"ow-maharani-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:147809;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:25:\"ow-maharani-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:24477;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:25:\"ow-maharani-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:100536;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:25:\"ow-maharani-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4406;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(19,14,'_wp_attachment_image_alt','Pink Flared Suit design Maharani — product view'),
(20,15,'_wp_attached_file','2026/10/ow-vantara-pink-1.jpg'),
(21,15,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:29:\"2026/10/ow-vantara-pink-1.jpg\";s:8:\"filesize\";i:162742;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:29:\"ow-vantara-pink-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15125;}s:5:\"large\";a:5:{s:4:\"file\";s:30:\"ow-vantara-pink-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106304;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:29:\"ow-vantara-pink-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6573;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:30:\"ow-vantara-pink-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106304;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:29:\"ow-vantara-pink-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19088;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:29:\"ow-vantara-pink-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:72559;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:29:\"ow-vantara-pink-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3803;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(22,15,'_wp_attachment_image_alt','Pink Elephant Motif Suit design Vantara — product view'),
(23,16,'_wp_attached_file','2026/10/ow-vantara-beige-1.jpg'),
(24,16,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:30:\"2026/10/ow-vantara-beige-1.jpg\";s:8:\"filesize\";i:163187;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:30:\"ow-vantara-beige-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15165;}s:5:\"large\";a:5:{s:4:\"file\";s:31:\"ow-vantara-beige-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106271;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:30:\"ow-vantara-beige-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6726;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:31:\"ow-vantara-beige-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106271;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:30:\"ow-vantara-beige-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19335;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:30:\"ow-vantara-beige-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:72588;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:30:\"ow-vantara-beige-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3911;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(25,16,'_wp_attachment_image_alt','Beige Elephant Motif Suit design Vantara — product view'),
(26,17,'_wp_attached_file','2026/10/ow-dc49-1.jpg'),
(27,17,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:914;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-dc49-1.jpg\";s:8:\"filesize\";i:579477;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-dc49-1-214x300.jpg\";s:5:\"width\";i:214;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19149;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-dc49-1-731x1024.jpg\";s:5:\"width\";i:731;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:175848;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dc49-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7910;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-dc49-1-768x1076.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1076;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:190493;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-dc49-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:28765;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-dc49-1-600x840.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:840;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:125182;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dc49-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4047;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(28,17,'_wp_attachment_image_alt','Ivory Botanical Suit design DC49 — product view'),
(29,18,'_wp_attached_file','2026/10/ow-dc49-2.jpg'),
(30,18,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:914;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-dc49-2.jpg\";s:8:\"filesize\";i:576773;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-dc49-2-214x300.jpg\";s:5:\"width\";i:214;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18342;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-dc49-2-731x1024.jpg\";s:5:\"width\";i:731;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:165940;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dc49-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7521;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-dc49-2-768x1076.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1076;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:180377;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-dc49-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:25016;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-dc49-2-600x840.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:840;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:117118;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dc49-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3987;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(31,18,'_wp_attachment_image_alt','Ivory Botanical Suit design DC49 — detail view'),
(32,19,'_wp_attached_file','2026/10/ow-dc49-3.jpg'),
(33,19,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:914;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-dc49-3.jpg\";s:8:\"filesize\";i:502589;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-dc49-3-214x300.jpg\";s:5:\"width\";i:214;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17757;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-dc49-3-731x1024.jpg\";s:5:\"width\";i:731;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:143935;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dc49-3-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7549;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-dc49-3-768x1076.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1076;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:156068;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-dc49-3-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:23830;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-dc49-3-600x840.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:840;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:102177;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dc49-3-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4086;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(34,19,'_wp_attachment_image_alt','Ivory Botanical Suit design DC49 — detail view'),
(35,20,'_wp_attached_file','2026/10/ow-4011-1.jpg'),
(36,20,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1357;s:6:\"height\";i:1600;s:4:\"file\";s:21:\"2026/10/ow-4011-1.jpg\";s:8:\"filesize\";i:549627;s:5:\"sizes\";a:8:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-4011-1-254x300.jpg\";s:5:\"width\";i:254;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:24581;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-4011-1-868x1024.jpg\";s:5:\"width\";i:868;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:268231;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-4011-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7883;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-4011-1-768x906.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:906;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:215506;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:23:\"ow-4011-1-1303x1536.jpg\";s:5:\"width\";i:1303;s:6:\"height\";i:1536;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:524024;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-4011-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:30605;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-4011-1-600x707.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:707;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:135652;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-4011-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4010;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(37,20,'_wp_attachment_image_alt','Multicolour Striped Suit design 4011 — product view'),
(38,21,'_wp_attached_file','2026/10/ow-1071-1.jpg'),
(39,21,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1066;s:6:\"height\";i:1600;s:4:\"file\";s:21:\"2026/10/ow-1071-1.jpg\";s:8:\"filesize\";i:705750;s:5:\"sizes\";a:8:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-1071-1-200x300.jpg\";s:5:\"width\";i:200;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15698;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-1071-1-682x1024.jpg\";s:5:\"width\";i:682;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:107723;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1071-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7078;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-1071-1-768x1153.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1153;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:129727;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:23:\"ow-1071-1-1023x1536.jpg\";s:5:\"width\";i:1023;s:6:\"height\";i:1536;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:203542;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-1071-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20416;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-1071-1-600x901.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:901;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:88180;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1071-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3974;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(40,21,'_wp_attachment_image_alt','Champagne Suit design 1071 — product view'),
(41,22,'_wp_attached_file','2026/10/ow-374-1.jpg'),
(42,22,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-374-1.jpg\";s:8:\"filesize\";i:410175;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-374-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17529;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-374-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:120752;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-374-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6835;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-374-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:120752;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-374-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20727;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-374-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:82408;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-374-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3769;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(43,22,'_wp_attachment_image_alt','Taupe Floral Suit design 374 — product view'),
(44,23,'_wp_attached_file','2026/10/ow-374-2.jpg'),
(45,23,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-374-2.jpg\";s:8:\"filesize\";i:430988;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-374-2-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18524;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-374-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:128453;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-374-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7345;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-374-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:128453;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-374-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:21843;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-374-2-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:86203;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-374-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4151;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(46,23,'_wp_attachment_image_alt','Taupe Floral Suit design 374 — detail view'),
(47,24,'_wp_attached_file','2026/10/ow-1030-1.jpg'),
(48,24,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-1030-1.jpg\";s:8:\"filesize\";i:159708;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-1030-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16160;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-1030-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106305;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1030-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6905;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-1030-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106305;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-1030-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18791;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-1030-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:73629;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1030-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3997;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(49,24,'_wp_attachment_image_alt','Ivory Flared Suit design 1030 — product view'),
(50,25,'_wp_attached_file','2026/10/ow-dj3b-1.jpg'),
(51,25,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:720;s:6:\"height\";i:1279;s:4:\"file\";s:21:\"2026/10/ow-dj3b-1.jpg\";s:8:\"filesize\";i:109335;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-dj3b-1-169x300.jpg\";s:5:\"width\";i:169;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:10944;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-dj3b-1-576x1024.jpg\";s:5:\"width\";i:576;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:75887;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dj3b-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5504;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-dj3b-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17008;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:22:\"ow-dj3b-1-600x1066.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:1066;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:81791;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dj3b-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3259;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(52,25,'_wp_attachment_image_alt','Blue Patterned Suit design DJ3B — product view'),
(53,26,'_wp_attached_file','2026/10/ow-dc46-1.jpg'),
(54,26,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:768;s:6:\"height\";i:1024;s:4:\"file\";s:21:\"2026/10/ow-dc46-1.jpg\";s:8:\"filesize\";i:283863;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-dc46-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16803;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dc46-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7039;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-dc46-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20454;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-dc46-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:79200;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dc46-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4009;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(55,26,'_wp_attachment_image_alt','Olive Sleeveless Suit design DC46 — product view'),
(56,27,'_wp_attached_file','2026/10/ow-rkc14-ivory-1.jpg'),
(57,27,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1086;s:6:\"height\";i:1448;s:4:\"file\";s:28:\"2026/10/ow-rkc14-ivory-1.jpg\";s:8:\"filesize\";i:462091;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:28:\"ow-rkc14-ivory-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16893;}s:5:\"large\";a:5:{s:4:\"file\";s:29:\"ow-rkc14-ivory-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:118032;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:28:\"ow-rkc14-ivory-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6827;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"ow-rkc14-ivory-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:118032;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:28:\"ow-rkc14-ivory-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19969;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:28:\"ow-rkc14-ivory-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:80038;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:28:\"ow-rkc14-ivory-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3794;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(58,27,'_wp_attachment_image_alt','Ivory Motif Suit design RKC14 — product view'),
(59,28,'_wp_attached_file','2026/10/ow-rkc14-lilac-1.jpg'),
(60,28,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1086;s:6:\"height\";i:1448;s:4:\"file\";s:28:\"2026/10/ow-rkc14-lilac-1.jpg\";s:8:\"filesize\";i:543436;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:28:\"ow-rkc14-lilac-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18956;}s:5:\"large\";a:5:{s:4:\"file\";s:29:\"ow-rkc14-lilac-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:138388;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:28:\"ow-rkc14-lilac-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7228;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"ow-rkc14-lilac-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:138388;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:28:\"ow-rkc14-lilac-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:22297;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:28:\"ow-rkc14-lilac-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:94091;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:28:\"ow-rkc14-lilac-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3939;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(61,28,'_wp_attachment_image_alt','Lilac Motif Suit design RKC14 — product view'),
(62,29,'_wp_attached_file','2026/10/ow-2807-1.jpg'),
(63,29,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-2807-1.jpg\";s:8:\"filesize\";i:149792;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-2807-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15748;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-2807-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:107730;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-2807-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6533;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-2807-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:107730;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-2807-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19649;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-2807-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:75359;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-2807-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3660;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(64,29,'_wp_attachment_image_alt','White Floral Tiered Suit design 2807 — product view'),
(65,30,'_wp_attached_file','2026/10/ow-kc4-1.jpg'),
(66,30,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:323;s:6:\"height\";i:512;s:4:\"file\";s:20:\"2026/10/ow-kc4-1.jpg\";s:8:\"filesize\";i:100429;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-kc4-1-189x300.jpg\";s:5:\"width\";i:189;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16424;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-kc4-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7498;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-kc4-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:21932;s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-kc4-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4062;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(67,30,'_wp_attachment_image_alt','Ivory Occasion Suit design KC4 — product view'),
(68,31,'_wp_attached_file','2026/10/ow-279f-1.jpg'),
(69,31,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:854;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-279f-1.jpg\";s:8:\"filesize\";i:321122;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-279f-1-200x300.jpg\";s:5:\"width\";i:200;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:14683;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-279f-1-683x1024.jpg\";s:5:\"width\";i:683;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:94937;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-279f-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6695;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-279f-1-768x1151.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1151;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:114457;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-279f-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19219;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-279f-1-600x899.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:899;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:79739;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-279f-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3811;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(70,31,'_wp_attachment_image_alt','Pale Mint Suit design 279F — product view'),
(71,32,'_wp_attached_file','2026/10/ow-344-1.jpg'),
(72,32,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-344-1.jpg\";s:8:\"filesize\";i:313935;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-344-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:12326;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-344-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:94107;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-344-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5089;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-344-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:94107;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-344-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15338;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-344-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:63578;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-344-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:2939;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(73,32,'_wp_attachment_image_alt','Dusty Rose Floral Suit design 344 — product view'),
(74,33,'_wp_attached_file','2026/10/ow-344-2.jpg'),
(75,33,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1208;s:6:\"height\";i:1600;s:4:\"file\";s:20:\"2026/10/ow-344-2.jpg\";s:8:\"filesize\";i:481993;s:5:\"sizes\";a:8:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-344-2-227x300.jpg\";s:5:\"width\";i:227;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16941;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-344-2-773x1024.jpg\";s:5:\"width\";i:773;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:112773;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-344-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6614;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-344-2-768x1017.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1017;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:111048;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:22:\"ow-344-2-1160x1536.jpg\";s:5:\"width\";i:1160;s:6:\"height\";i:1536;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:200912;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-344-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19430;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-344-2-600x795.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:795;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:77407;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-344-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3898;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(76,33,'_wp_attachment_image_alt','Dusty Rose Floral Suit design 344 — detail view'),
(77,34,'_wp_attached_file','2026/10/ow-110-1.jpg'),
(78,34,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-110-1.jpg\";s:8:\"filesize\";i:156506;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-110-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16043;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-110-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:105471;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-110-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6924;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-110-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:105471;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-110-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20235;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-110-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:73689;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-110-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3992;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(79,34,'_wp_attachment_image_alt','Cream Suit with Striped Dupatta design 110 — product view'),
(80,35,'_wp_attached_file','2026/10/ow-shangar-1.jpg'),
(81,35,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:24:\"2026/10/ow-shangar-1.jpg\";s:8:\"filesize\";i:180101;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:24:\"ow-shangar-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17196;}s:5:\"large\";a:5:{s:4:\"file\";s:25:\"ow-shangar-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:119861;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:24:\"ow-shangar-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7226;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"ow-shangar-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:119861;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:24:\"ow-shangar-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:21247;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:24:\"ow-shangar-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:82464;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:24:\"ow-shangar-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4075;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(82,35,'_wp_attachment_image_alt','Sage Suit with Striped Dupatta design Shangar — product view'),
(83,36,'_wp_attached_file','2026/10/ow-430-1.jpg'),
(84,36,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-430-1.jpg\";s:8:\"filesize\";i:151937;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-430-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:12184;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-430-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:97598;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-430-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5213;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-430-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:97598;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-430-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16662;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-430-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:65165;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-430-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3011;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(85,36,'_wp_attachment_image_alt','Red Dotted Suit design 430 — product view'),
(86,37,'_wp_attached_file','2026/10/ow-1002-1.jpg'),
(87,37,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-1002-1.jpg\";s:8:\"filesize\";i:196527;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-1002-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20790;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-1002-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:134826;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1002-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8537;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-1002-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:134826;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-1002-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:25240;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-1002-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:93897;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1002-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4699;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(88,37,'_wp_attachment_image_alt','Brown and Pink Colourblock Suit design 1002 — product view'),
(89,38,'_wp_attached_file','2026/10/ow-193-1.jpg'),
(90,38,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-193-1.jpg\";s:8:\"filesize\";i:444739;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-193-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18643;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-193-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:137548;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-193-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7095;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-193-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:137548;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-193-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:21871;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-193-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:94615;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-193-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3926;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(91,38,'_wp_attachment_image_alt','Sage Floral Suit design 193 — product view'),
(92,39,'_wp_attached_file','2026/10/ow-193-2.jpg'),
(93,39,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-193-2.jpg\";s:8:\"filesize\";i:469695;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-193-2-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18011;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-193-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:144425;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-193-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6764;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-193-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:144425;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-193-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:22373;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-193-2-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:97307;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-193-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3680;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(94,39,'_wp_attachment_image_alt','Sage Floral Suit design 193 — detail view'),
(95,40,'_wp_attached_file','2026/10/ow-195-1.jpg'),
(96,40,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-195-1.jpg\";s:8:\"filesize\";i:420024;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-195-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16196;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-195-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:127732;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-195-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6331;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-195-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:127732;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-195-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19746;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-195-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:86492;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-195-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3464;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(97,40,'_wp_attachment_image_alt','Aqua Floral Suit design 195 — product view'),
(98,41,'_wp_attached_file','2026/10/ow-195-2.jpg'),
(99,41,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:20:\"2026/10/ow-195-2.jpg\";s:8:\"filesize\";i:404548;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"ow-195-2-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15788;}s:5:\"large\";a:5:{s:4:\"file\";s:21:\"ow-195-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:121537;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-195-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5926;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"ow-195-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:121537;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:20:\"ow-195-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:18312;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:20:\"ow-195-2-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:82447;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:20:\"ow-195-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3355;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(100,41,'_wp_attachment_image_alt','Aqua Floral Suit design 195 — detail view'),
(101,42,'_wp_attached_file','2026/10/ow-1106-1.jpg'),
(102,42,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:856;s:6:\"height\";i:1281;s:4:\"file\";s:21:\"2026/10/ow-1106-1.jpg\";s:8:\"filesize\";i:127025;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-1106-1-200x300.jpg\";s:5:\"width\";i:200;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:13575;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-1106-1-684x1024.jpg\";s:5:\"width\";i:684;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:92689;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1106-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6034;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-1106-1-768x1149.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1149;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:109772;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-1106-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16952;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-1106-1-600x898.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:898;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:75261;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1106-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3530;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(103,42,'_wp_attachment_image_alt','Olive Floral Co-ord design 1106 — product view'),
(104,43,'_wp_attached_file','2026/10/ow-1106-2.jpg'),
(105,43,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:874;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-1106-2.jpg\";s:8:\"filesize\";i:168938;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-1106-2-205x300.jpg\";s:5:\"width\";i:205;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:14401;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-1106-2-699x1024.jpg\";s:5:\"width\";i:699;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:113521;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1106-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6612;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-1106-2-768x1125.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1125;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:132193;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-1106-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:21680;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-1106-2-600x879.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:879;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:88482;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1106-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3633;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(106,43,'_wp_attachment_image_alt','Olive Floral Co-ord design 1106 — detail view'),
(107,44,'_wp_attached_file','2026/10/ow-1104-1.jpg'),
(108,44,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:854;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-1104-1.jpg\";s:8:\"filesize\";i:346622;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-1104-1-200x300.jpg\";s:5:\"width\";i:200;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15499;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-1104-1-683x1024.jpg\";s:5:\"width\";i:683;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:115957;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1104-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6740;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-1104-1-768x1151.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1151;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:138407;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-1104-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:21228;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-1104-1-600x899.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:899;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:94973;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1104-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3721;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(109,44,'_wp_attachment_image_alt','Blush Floral Co-ord design 1104 — product view'),
(110,45,'_wp_attached_file','2026/10/ow-1104-2.jpg'),
(111,45,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:855;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-1104-2.jpg\";s:8:\"filesize\";i:379318;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-1104-2-200x300.jpg\";s:5:\"width\";i:200;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:13969;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-1104-2-684x1024.jpg\";s:5:\"width\";i:684;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:122313;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1104-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5675;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-1104-2-768x1150.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:148019;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-1104-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19218;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-1104-2-600x898.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:898;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:98532;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-1104-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3276;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(112,45,'_wp_attachment_image_alt','Blush Floral Co-ord design 1104 — detail view'),
(113,46,'_wp_attached_file','2026/10/ow-rkc16-1.jpg'),
(114,46,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1086;s:6:\"height\";i:1448;s:4:\"file\";s:22:\"2026/10/ow-rkc16-1.jpg\";s:8:\"filesize\";i:474178;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"ow-rkc16-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16311;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"ow-rkc16-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:117112;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"ow-rkc16-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6435;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"ow-rkc16-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:117112;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:22:\"ow-rkc16-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19673;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:22:\"ow-rkc16-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:79706;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:22:\"ow-rkc16-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3562;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(115,46,'_wp_attachment_image_alt','Beige Motif Suit design RKC16 — product view'),
(116,47,'_wp_attached_file','2026/10/ow-dt10-1.jpg'),
(117,47,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:558;s:6:\"height\";i:1600;s:4:\"file\";s:21:\"2026/10/ow-dt10-1.jpg\";s:8:\"filesize\";i:306330;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-dt10-1-105x300.jpg\";s:5:\"width\";i:105;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8995;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-dt10-1-357x1024.jpg\";s:5:\"width\";i:357;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:64402;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dt10-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6761;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:22:\"ow-dt10-1-536x1536.jpg\";s:5:\"width\";i:536;s:6:\"height\";i:1536;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:117692;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-dt10-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20454;s:9:\"uncropped\";b:0;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-dt10-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3693;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(118,47,'_wp_attachment_image_alt','Mustard Floral Suit design DT10 — product view'),
(119,48,'_wp_attached_file','2026/10/ow-y345-1.jpg'),
(120,48,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:960;s:6:\"height\";i:1280;s:4:\"file\";s:21:\"2026/10/ow-y345-1.jpg\";s:8:\"filesize\";i:380989;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-y345-1-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16213;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-y345-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:120113;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-y345-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6663;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-y345-1-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:120113;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-y345-1-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:19825;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-y345-1-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:80471;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-y345-1-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3758;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(121,48,'_wp_attachment_image_alt','Taupe Floral Suit design Y345 — product view'),
(122,49,'_wp_attached_file','2026/10/ow-y345-2.jpg'),
(123,49,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:896;s:6:\"height\";i:1195;s:4:\"file\";s:21:\"2026/10/ow-y345-2.jpg\";s:8:\"filesize\";i:462323;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"ow-y345-2-225x300.jpg\";s:5:\"width\";i:225;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:20932;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"ow-y345-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:157155;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-y345-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8110;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"ow-y345-2-768x1024.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:157155;}s:21:\"woocommerce_thumbnail\";a:6:{s:4:\"file\";s:21:\"ow-y345-2-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:25650;s:9:\"uncropped\";b:0;}s:18:\"woocommerce_single\";a:5:{s:4:\"file\";s:21:\"ow-y345-2-600x800.jpg\";s:5:\"width\";i:600;s:6:\"height\";i:800;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106616;}s:29:\"woocommerce_gallery_thumbnail\";a:5:{s:4:\"file\";s:21:\"ow-y345-2-100x100.jpg\";s:5:\"width\";i:100;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4350;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(124,49,'_wp_attachment_image_alt','Taupe Floral Suit design Y345 — detail view'),
(125,50,'_sku','OW-SUT-2843-PURPLE'),
(126,50,'total_sales','0'),
(127,50,'_tax_status','taxable'),
(128,50,'_tax_class',''),
(129,50,'_manage_stock','no'),
(130,50,'_backorders','no'),
(131,50,'_sold_individually','no'),
(132,50,'_virtual','no'),
(133,50,'_downloadable','no'),
(134,50,'_product_image_gallery','11'),
(135,50,'_download_limit','-1'),
(136,50,'_download_expiry','-1'),
(137,50,'_thumbnail_id','10'),
(138,50,'_stock',NULL),
(139,50,'_stock_status','instock'),
(140,50,'_wc_average_rating','0'),
(141,50,'_wc_review_count','0'),
(142,50,'_product_version','11.2.1'),
(143,51,'_sku','OW-SUT-2843-WINE'),
(144,51,'total_sales','0'),
(145,51,'_tax_status','taxable'),
(146,51,'_tax_class',''),
(147,51,'_manage_stock','no'),
(148,51,'_backorders','no'),
(149,51,'_sold_individually','no'),
(150,51,'_virtual','no'),
(151,51,'_downloadable','no'),
(152,51,'_product_image_gallery','13'),
(153,51,'_download_limit','-1'),
(154,51,'_download_expiry','-1'),
(155,51,'_thumbnail_id','12'),
(156,51,'_stock',NULL),
(157,51,'_stock_status','instock'),
(158,51,'_wc_average_rating','0'),
(159,51,'_wc_review_count','0'),
(160,51,'_product_version','11.2.1'),
(161,52,'_sku','OW-SUT-MAHARANI'),
(162,52,'total_sales','0'),
(163,52,'_tax_status','taxable'),
(164,52,'_tax_class',''),
(165,52,'_manage_stock','no'),
(166,52,'_backorders','no'),
(167,52,'_sold_individually','no'),
(168,52,'_virtual','no'),
(169,52,'_downloadable','no'),
(170,52,'_download_limit','-1'),
(171,52,'_download_expiry','-1'),
(172,52,'_thumbnail_id','14'),
(173,52,'_stock',NULL),
(174,52,'_stock_status','instock'),
(175,52,'_wc_average_rating','0'),
(176,52,'_wc_review_count','0'),
(177,52,'_product_version','11.2.1'),
(178,53,'_sku','OW-SUT-VANTARA-PINK'),
(179,53,'total_sales','0'),
(180,53,'_tax_status','taxable'),
(181,53,'_tax_class',''),
(182,53,'_manage_stock','no'),
(183,53,'_backorders','no'),
(184,53,'_sold_individually','no'),
(185,53,'_virtual','no'),
(186,53,'_downloadable','no'),
(187,53,'_download_limit','-1'),
(188,53,'_download_expiry','-1'),
(189,53,'_thumbnail_id','15'),
(190,53,'_stock',NULL),
(191,53,'_stock_status','instock'),
(192,53,'_wc_average_rating','0'),
(193,53,'_wc_review_count','0'),
(194,53,'_product_version','11.2.1'),
(195,54,'_sku','OW-SUT-VANTARA-BEIGE'),
(196,54,'total_sales','0'),
(197,54,'_tax_status','taxable'),
(198,54,'_tax_class',''),
(199,54,'_manage_stock','no'),
(200,54,'_backorders','no'),
(201,54,'_sold_individually','no'),
(202,54,'_virtual','no'),
(203,54,'_downloadable','no'),
(204,54,'_download_limit','-1'),
(205,54,'_download_expiry','-1'),
(206,54,'_thumbnail_id','16'),
(207,54,'_stock',NULL),
(208,54,'_stock_status','instock'),
(209,54,'_wc_average_rating','0'),
(210,54,'_wc_review_count','0'),
(211,54,'_product_version','11.2.1'),
(212,55,'_sku','OW-SUT-DC49'),
(213,55,'total_sales','0'),
(214,55,'_tax_status','taxable'),
(215,55,'_tax_class',''),
(216,55,'_manage_stock','no'),
(217,55,'_backorders','no'),
(218,55,'_sold_individually','no'),
(219,55,'_virtual','no'),
(220,55,'_downloadable','no'),
(221,55,'_product_image_gallery','18,19'),
(222,55,'_download_limit','-1'),
(223,55,'_download_expiry','-1'),
(224,55,'_thumbnail_id','17'),
(225,55,'_stock',NULL),
(226,55,'_stock_status','instock'),
(227,55,'_wc_average_rating','0'),
(228,55,'_wc_review_count','0'),
(229,55,'_product_version','11.2.1'),
(230,56,'_sku','OW-SUT-4011'),
(231,56,'total_sales','0'),
(232,56,'_tax_status','taxable'),
(233,56,'_tax_class',''),
(234,56,'_manage_stock','no'),
(235,56,'_backorders','no'),
(236,56,'_sold_individually','no'),
(237,56,'_virtual','no'),
(238,56,'_downloadable','no'),
(239,56,'_download_limit','-1'),
(240,56,'_download_expiry','-1'),
(241,56,'_thumbnail_id','20'),
(242,56,'_stock',NULL),
(243,56,'_stock_status','instock'),
(244,56,'_wc_average_rating','0'),
(245,56,'_wc_review_count','0'),
(246,56,'_product_version','11.2.1'),
(247,57,'_sku','OW-SUT-1071'),
(248,57,'total_sales','0'),
(249,57,'_tax_status','taxable'),
(250,57,'_tax_class',''),
(251,57,'_manage_stock','no'),
(252,57,'_backorders','no'),
(253,57,'_sold_individually','no'),
(254,57,'_virtual','no'),
(255,57,'_downloadable','no'),
(256,57,'_download_limit','-1'),
(257,57,'_download_expiry','-1'),
(258,57,'_thumbnail_id','21'),
(259,57,'_stock',NULL),
(260,57,'_stock_status','instock'),
(261,57,'_wc_average_rating','0'),
(262,57,'_wc_review_count','0'),
(263,57,'_product_version','11.2.1'),
(264,58,'_sku','OW-SUT-374'),
(265,58,'total_sales','0'),
(266,58,'_tax_status','taxable'),
(267,58,'_tax_class',''),
(268,58,'_manage_stock','no'),
(269,58,'_backorders','no'),
(270,58,'_sold_individually','no'),
(271,58,'_virtual','no'),
(272,58,'_downloadable','no'),
(273,58,'_product_image_gallery','23'),
(274,58,'_download_limit','-1'),
(275,58,'_download_expiry','-1'),
(276,58,'_thumbnail_id','22'),
(277,58,'_stock',NULL),
(278,58,'_stock_status','instock'),
(279,58,'_wc_average_rating','0'),
(280,58,'_wc_review_count','0'),
(281,58,'_product_version','11.2.1'),
(282,59,'_sku','OW-SUT-1030'),
(283,59,'total_sales','0'),
(284,59,'_tax_status','taxable'),
(285,59,'_tax_class',''),
(286,59,'_manage_stock','no'),
(287,59,'_backorders','no'),
(288,59,'_sold_individually','no'),
(289,59,'_virtual','no'),
(290,59,'_downloadable','no'),
(291,59,'_download_limit','-1'),
(292,59,'_download_expiry','-1'),
(293,59,'_thumbnail_id','24'),
(294,59,'_stock',NULL),
(295,59,'_stock_status','instock'),
(296,59,'_wc_average_rating','0'),
(297,59,'_wc_review_count','0'),
(298,59,'_product_version','11.2.1'),
(299,60,'_sku','OW-SUT-DJ3B'),
(300,60,'total_sales','0'),
(301,60,'_tax_status','taxable'),
(302,60,'_tax_class',''),
(303,60,'_manage_stock','no'),
(304,60,'_backorders','no'),
(305,60,'_sold_individually','no'),
(306,60,'_virtual','no'),
(307,60,'_downloadable','no'),
(308,60,'_download_limit','-1'),
(309,60,'_download_expiry','-1'),
(310,60,'_thumbnail_id','25'),
(311,60,'_stock',NULL),
(312,60,'_stock_status','instock'),
(313,60,'_wc_average_rating','0'),
(314,60,'_wc_review_count','0'),
(315,60,'_product_version','11.2.1'),
(316,61,'_sku','OW-SUT-DC46'),
(317,61,'total_sales','0'),
(318,61,'_tax_status','taxable'),
(319,61,'_tax_class',''),
(320,61,'_manage_stock','no'),
(321,61,'_backorders','no'),
(322,61,'_sold_individually','no'),
(323,61,'_virtual','no'),
(324,61,'_downloadable','no'),
(325,61,'_download_limit','-1'),
(326,61,'_download_expiry','-1'),
(327,61,'_thumbnail_id','26'),
(328,61,'_stock',NULL),
(329,61,'_stock_status','instock'),
(330,61,'_wc_average_rating','0'),
(331,61,'_wc_review_count','0'),
(332,61,'_product_version','11.2.1'),
(333,62,'_sku','OW-SUT-RKC14-IVORY'),
(334,62,'total_sales','0'),
(335,62,'_tax_status','taxable'),
(336,62,'_tax_class',''),
(337,62,'_manage_stock','no'),
(338,62,'_backorders','no'),
(339,62,'_sold_individually','no'),
(340,62,'_virtual','no'),
(341,62,'_downloadable','no'),
(342,62,'_download_limit','-1'),
(343,62,'_download_expiry','-1'),
(344,62,'_thumbnail_id','27'),
(345,62,'_stock',NULL),
(346,62,'_stock_status','instock'),
(347,62,'_wc_average_rating','0'),
(348,62,'_wc_review_count','0'),
(349,62,'_product_version','11.2.1'),
(350,63,'_sku','OW-SUT-RKC14-LILAC'),
(351,63,'total_sales','0'),
(352,63,'_tax_status','taxable'),
(353,63,'_tax_class',''),
(354,63,'_manage_stock','no'),
(355,63,'_backorders','no'),
(356,63,'_sold_individually','no'),
(357,63,'_virtual','no'),
(358,63,'_downloadable','no'),
(359,63,'_download_limit','-1'),
(360,63,'_download_expiry','-1'),
(361,63,'_thumbnail_id','28'),
(362,63,'_stock',NULL),
(363,63,'_stock_status','instock'),
(364,63,'_wc_average_rating','0'),
(365,63,'_wc_review_count','0'),
(366,63,'_product_version','11.2.1'),
(367,64,'_sku','OW-SUT-2807'),
(368,64,'total_sales','0'),
(369,64,'_tax_status','taxable'),
(370,64,'_tax_class',''),
(371,64,'_manage_stock','no'),
(372,64,'_backorders','no'),
(373,64,'_sold_individually','no'),
(374,64,'_virtual','no'),
(375,64,'_downloadable','no'),
(376,64,'_download_limit','-1'),
(377,64,'_download_expiry','-1'),
(378,64,'_thumbnail_id','29'),
(379,64,'_stock',NULL),
(380,64,'_stock_status','instock'),
(381,64,'_wc_average_rating','0'),
(382,64,'_wc_review_count','0'),
(383,64,'_product_version','11.2.1'),
(384,65,'_sku','OW-SUT-KC4'),
(385,65,'total_sales','0'),
(386,65,'_tax_status','taxable'),
(387,65,'_tax_class',''),
(388,65,'_manage_stock','no'),
(389,65,'_backorders','no'),
(390,65,'_sold_individually','no'),
(391,65,'_virtual','no'),
(392,65,'_downloadable','no'),
(393,65,'_download_limit','-1'),
(394,65,'_download_expiry','-1'),
(395,65,'_thumbnail_id','30'),
(396,65,'_stock',NULL),
(397,65,'_stock_status','instock'),
(398,65,'_wc_average_rating','0'),
(399,65,'_wc_review_count','0'),
(400,65,'_product_version','11.2.1'),
(401,66,'_sku','OW-SUT-279F'),
(402,66,'total_sales','0'),
(403,66,'_tax_status','taxable'),
(404,66,'_tax_class',''),
(405,66,'_manage_stock','no'),
(406,66,'_backorders','no'),
(407,66,'_sold_individually','no'),
(408,66,'_virtual','no'),
(409,66,'_downloadable','no'),
(410,66,'_download_limit','-1'),
(411,66,'_download_expiry','-1'),
(412,66,'_thumbnail_id','31'),
(413,66,'_stock',NULL),
(414,66,'_stock_status','instock'),
(415,66,'_wc_average_rating','0'),
(416,66,'_wc_review_count','0'),
(417,66,'_product_version','11.2.1'),
(418,67,'_sku','OW-SUT-344'),
(419,67,'total_sales','0'),
(420,67,'_tax_status','taxable'),
(421,67,'_tax_class',''),
(422,67,'_manage_stock','no'),
(423,67,'_backorders','no'),
(424,67,'_sold_individually','no'),
(425,67,'_virtual','no'),
(426,67,'_downloadable','no'),
(427,67,'_product_image_gallery','33'),
(428,67,'_download_limit','-1'),
(429,67,'_download_expiry','-1'),
(430,67,'_thumbnail_id','32'),
(431,67,'_stock',NULL),
(432,67,'_stock_status','instock'),
(433,67,'_wc_average_rating','0'),
(434,67,'_wc_review_count','0'),
(435,67,'_product_version','11.2.1'),
(436,68,'_sku','OW-SUT-110'),
(437,68,'total_sales','0'),
(438,68,'_tax_status','taxable'),
(439,68,'_tax_class',''),
(440,68,'_manage_stock','no'),
(441,68,'_backorders','no'),
(442,68,'_sold_individually','no'),
(443,68,'_virtual','no'),
(444,68,'_downloadable','no'),
(445,68,'_download_limit','-1'),
(446,68,'_download_expiry','-1'),
(447,68,'_thumbnail_id','34'),
(448,68,'_stock',NULL),
(449,68,'_stock_status','instock'),
(450,68,'_wc_average_rating','0'),
(451,68,'_wc_review_count','0'),
(452,68,'_product_version','11.2.1'),
(453,69,'_sku','OW-SUT-SHANGAR'),
(454,69,'total_sales','0'),
(455,69,'_tax_status','taxable'),
(456,69,'_tax_class',''),
(457,69,'_manage_stock','no'),
(458,69,'_backorders','no'),
(459,69,'_sold_individually','no'),
(460,69,'_virtual','no'),
(461,69,'_downloadable','no'),
(462,69,'_download_limit','-1'),
(463,69,'_download_expiry','-1'),
(464,69,'_thumbnail_id','35'),
(465,69,'_stock',NULL),
(466,69,'_stock_status','instock'),
(467,69,'_wc_average_rating','0'),
(468,69,'_wc_review_count','0'),
(469,69,'_product_version','11.2.1'),
(470,70,'_sku','OW-SUT-430'),
(471,70,'total_sales','0'),
(472,70,'_tax_status','taxable'),
(473,70,'_tax_class',''),
(474,70,'_manage_stock','no'),
(475,70,'_backorders','no'),
(476,70,'_sold_individually','no'),
(477,70,'_virtual','no'),
(478,70,'_downloadable','no'),
(479,70,'_download_limit','-1'),
(480,70,'_download_expiry','-1'),
(481,70,'_thumbnail_id','36'),
(482,70,'_stock',NULL),
(483,70,'_stock_status','instock'),
(484,70,'_wc_average_rating','0'),
(485,70,'_wc_review_count','0'),
(486,70,'_product_version','11.2.1'),
(487,71,'_sku','OW-SUT-1002'),
(488,71,'total_sales','0'),
(489,71,'_tax_status','taxable'),
(490,71,'_tax_class',''),
(491,71,'_manage_stock','no'),
(492,71,'_backorders','no'),
(493,71,'_sold_individually','no'),
(494,71,'_virtual','no'),
(495,71,'_downloadable','no'),
(496,71,'_download_limit','-1'),
(497,71,'_download_expiry','-1'),
(498,71,'_thumbnail_id','37'),
(499,71,'_stock',NULL),
(500,71,'_stock_status','instock'),
(501,71,'_wc_average_rating','0'),
(502,71,'_wc_review_count','0'),
(503,71,'_product_version','11.2.1'),
(504,72,'_sku','OW-SUT-193'),
(505,72,'total_sales','0'),
(506,72,'_tax_status','taxable'),
(507,72,'_tax_class',''),
(508,72,'_manage_stock','no'),
(509,72,'_backorders','no'),
(510,72,'_sold_individually','no'),
(511,72,'_virtual','no'),
(512,72,'_downloadable','no'),
(513,72,'_product_image_gallery','39'),
(514,72,'_download_limit','-1'),
(515,72,'_download_expiry','-1'),
(516,72,'_thumbnail_id','38'),
(517,72,'_stock',NULL),
(518,72,'_stock_status','instock'),
(519,72,'_wc_average_rating','0'),
(520,72,'_wc_review_count','0'),
(521,72,'_product_version','11.2.1'),
(522,73,'_sku','OW-SUT-195'),
(523,73,'total_sales','0'),
(524,73,'_tax_status','taxable'),
(525,73,'_tax_class',''),
(526,73,'_manage_stock','no'),
(527,73,'_backorders','no'),
(528,73,'_sold_individually','no'),
(529,73,'_virtual','no'),
(530,73,'_downloadable','no'),
(531,73,'_product_image_gallery','41'),
(532,73,'_download_limit','-1'),
(533,73,'_download_expiry','-1'),
(534,73,'_thumbnail_id','40'),
(535,73,'_stock',NULL),
(536,73,'_stock_status','instock'),
(537,73,'_wc_average_rating','0'),
(538,73,'_wc_review_count','0'),
(539,73,'_product_version','11.2.1'),
(540,74,'_sku','OW-SUT-1106'),
(541,74,'total_sales','0'),
(542,74,'_tax_status','taxable'),
(543,74,'_tax_class',''),
(544,74,'_manage_stock','no'),
(545,74,'_backorders','no'),
(546,74,'_sold_individually','no'),
(547,74,'_virtual','no'),
(548,74,'_downloadable','no'),
(549,74,'_product_image_gallery','43'),
(550,74,'_download_limit','-1'),
(551,74,'_download_expiry','-1'),
(552,74,'_thumbnail_id','42'),
(553,74,'_stock',NULL),
(554,74,'_stock_status','instock'),
(555,74,'_wc_average_rating','0'),
(556,74,'_wc_review_count','0'),
(557,74,'_product_version','11.2.1'),
(558,75,'_sku','OW-SUT-1104'),
(559,75,'total_sales','0'),
(560,75,'_tax_status','taxable'),
(561,75,'_tax_class',''),
(562,75,'_manage_stock','no'),
(563,75,'_backorders','no'),
(564,75,'_sold_individually','no'),
(565,75,'_virtual','no'),
(566,75,'_downloadable','no'),
(567,75,'_product_image_gallery','45'),
(568,75,'_download_limit','-1'),
(569,75,'_download_expiry','-1'),
(570,75,'_thumbnail_id','44'),
(571,75,'_stock',NULL),
(572,75,'_stock_status','instock'),
(573,75,'_wc_average_rating','0'),
(574,75,'_wc_review_count','0'),
(575,75,'_product_version','11.2.1'),
(576,76,'_sku','OW-SUT-RKC16'),
(577,76,'total_sales','0'),
(578,76,'_tax_status','taxable'),
(579,76,'_tax_class',''),
(580,76,'_manage_stock','no'),
(581,76,'_backorders','no'),
(582,76,'_sold_individually','no'),
(583,76,'_virtual','no'),
(584,76,'_downloadable','no'),
(585,76,'_download_limit','-1'),
(586,76,'_download_expiry','-1'),
(587,76,'_thumbnail_id','46'),
(588,76,'_stock',NULL),
(589,76,'_stock_status','instock'),
(590,76,'_wc_average_rating','0'),
(591,76,'_wc_review_count','0'),
(592,76,'_product_version','11.2.1'),
(593,77,'_sku','OW-SUT-DT10'),
(594,77,'total_sales','0'),
(595,77,'_tax_status','taxable'),
(596,77,'_tax_class',''),
(597,77,'_manage_stock','no'),
(598,77,'_backorders','no'),
(599,77,'_sold_individually','no'),
(600,77,'_virtual','no'),
(601,77,'_downloadable','no'),
(602,77,'_download_limit','-1'),
(603,77,'_download_expiry','-1'),
(604,77,'_thumbnail_id','47'),
(605,77,'_stock',NULL),
(606,77,'_stock_status','instock'),
(607,77,'_wc_average_rating','0'),
(608,77,'_wc_review_count','0'),
(609,77,'_product_version','11.2.1'),
(610,78,'_sku','OW-SUT-Y345'),
(611,78,'total_sales','0'),
(612,78,'_tax_status','taxable'),
(613,78,'_tax_class',''),
(614,78,'_manage_stock','no'),
(615,78,'_backorders','no'),
(616,78,'_sold_individually','no'),
(617,78,'_virtual','no'),
(618,78,'_downloadable','no'),
(619,78,'_product_image_gallery','49'),
(620,78,'_download_limit','-1'),
(621,78,'_download_expiry','-1'),
(622,78,'_thumbnail_id','48'),
(623,78,'_stock',NULL),
(624,78,'_stock_status','instock'),
(625,78,'_wc_average_rating','0'),
(626,78,'_wc_review_count','0'),
(627,78,'_product_version','11.2.1'),
(628,79,'_wpb_vc_js_status','true'),
(629,79,'_ow_editorial_page','1'),
(630,79,'_kp_layout','full-width'),
(631,79,'_kp_page_title_section','disable'),
(632,79,'_kp_header_transparent','disable'),
(633,80,'_wp_page_template','page-templates/information.php'),
(634,80,'_ow_milestone6_key','about'),
(635,81,'_wp_page_template','page-templates/information.php'),
(636,81,'_ow_milestone6_key','contact'),
(637,82,'_wp_page_template','page-templates/information.php'),
(638,82,'_ow_milestone6_key','shipping'),
(639,83,'_wp_page_template','page-templates/information.php'),
(640,83,'_ow_milestone6_key','returns'),
(641,84,'_wp_page_template','page-templates/information.php'),
(642,84,'_ow_milestone6_key','privacy'),
(643,85,'_wp_page_template','page-templates/information.php'),
(644,85,'_ow_milestone6_key','terms'),
(645,86,'_wp_page_template','page-templates/information.php'),
(646,86,'_ow_milestone6_key','size-guide'),
(647,87,'_menu_item_type','custom'),
(648,87,'_menu_item_menu_item_parent','0'),
(649,87,'_menu_item_object_id','87'),
(650,87,'_menu_item_object','custom'),
(651,87,'_menu_item_target',''),
(652,87,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(653,87,'_menu_item_xfn',''),
(654,87,'_menu_item_url','https://womaniya.shop/'),
(655,88,'_menu_item_type','post_type'),
(656,88,'_menu_item_menu_item_parent','0'),
(657,88,'_menu_item_object_id','5'),
(658,88,'_menu_item_object','page'),
(659,88,'_menu_item_target',''),
(660,88,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(661,88,'_menu_item_xfn',''),
(662,88,'_menu_item_url',''),
(663,89,'_menu_item_type','taxonomy'),
(664,89,'_menu_item_menu_item_parent','0'),
(665,89,'_menu_item_object_id','16'),
(666,89,'_menu_item_object','product_cat'),
(667,89,'_menu_item_target',''),
(668,89,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(669,89,'_menu_item_xfn',''),
(670,89,'_menu_item_url',''),
(671,90,'_menu_item_type','taxonomy'),
(672,90,'_menu_item_menu_item_parent','0'),
(673,90,'_menu_item_object_id','17'),
(674,90,'_menu_item_object','product_cat'),
(675,90,'_menu_item_target',''),
(676,90,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(677,90,'_menu_item_xfn',''),
(678,90,'_menu_item_url',''),
(679,91,'_menu_item_type','taxonomy'),
(680,91,'_menu_item_menu_item_parent','0'),
(681,91,'_menu_item_object_id','18'),
(682,91,'_menu_item_object','product_cat'),
(683,91,'_menu_item_target',''),
(684,91,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(685,91,'_menu_item_xfn',''),
(686,91,'_menu_item_url',''),
(687,92,'_menu_item_type','post_type'),
(688,92,'_menu_item_menu_item_parent','0'),
(689,92,'_menu_item_object_id','80'),
(690,92,'_menu_item_object','page'),
(691,92,'_menu_item_target',''),
(692,92,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(693,92,'_menu_item_xfn',''),
(694,92,'_menu_item_url',''),
(695,93,'_menu_item_type','post_type'),
(696,93,'_menu_item_menu_item_parent','0'),
(697,93,'_menu_item_object_id','5'),
(698,93,'_menu_item_object','page'),
(699,93,'_menu_item_target',''),
(700,93,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(701,93,'_menu_item_xfn',''),
(702,93,'_menu_item_url',''),
(703,94,'_menu_item_type','post_type'),
(704,94,'_menu_item_menu_item_parent','0'),
(705,94,'_menu_item_object_id','6'),
(706,94,'_menu_item_object','page'),
(707,94,'_menu_item_target',''),
(708,94,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(709,94,'_menu_item_xfn',''),
(710,94,'_menu_item_url',''),
(711,95,'_menu_item_type','taxonomy'),
(712,95,'_menu_item_menu_item_parent','0'),
(713,95,'_menu_item_object_id','16'),
(714,95,'_menu_item_object','product_cat'),
(715,95,'_menu_item_target',''),
(716,95,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(717,95,'_menu_item_xfn',''),
(718,95,'_menu_item_url',''),
(719,96,'_menu_item_type','taxonomy'),
(720,96,'_menu_item_menu_item_parent','0'),
(721,96,'_menu_item_object_id','17'),
(722,96,'_menu_item_object','product_cat'),
(723,96,'_menu_item_target',''),
(724,96,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(725,96,'_menu_item_xfn',''),
(726,96,'_menu_item_url',''),
(727,97,'_menu_item_type','taxonomy'),
(728,97,'_menu_item_menu_item_parent','0'),
(729,97,'_menu_item_object_id','18'),
(730,97,'_menu_item_object','product_cat'),
(731,97,'_menu_item_target',''),
(732,97,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(733,97,'_menu_item_xfn',''),
(734,97,'_menu_item_url',''),
(735,98,'_menu_item_type','post_type'),
(736,98,'_menu_item_menu_item_parent','0'),
(737,98,'_menu_item_object_id','80'),
(738,98,'_menu_item_object','page'),
(739,98,'_menu_item_target',''),
(740,98,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(741,98,'_menu_item_xfn',''),
(742,98,'_menu_item_url',''),
(743,99,'_menu_item_type','post_type'),
(744,99,'_menu_item_menu_item_parent','0'),
(745,99,'_menu_item_object_id','8'),
(746,99,'_menu_item_object','page'),
(747,99,'_menu_item_target',''),
(748,99,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(749,99,'_menu_item_xfn',''),
(750,99,'_menu_item_url',''),
(751,100,'_menu_item_type','post_type'),
(752,100,'_menu_item_menu_item_parent','0'),
(753,100,'_menu_item_object_id','81'),
(754,100,'_menu_item_object','page'),
(755,100,'_menu_item_target',''),
(756,100,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(757,100,'_menu_item_xfn',''),
(758,100,'_menu_item_url',''),
(759,101,'_menu_item_type','post_type'),
(760,101,'_menu_item_menu_item_parent','0'),
(761,101,'_menu_item_object_id','82'),
(762,101,'_menu_item_object','page'),
(763,101,'_menu_item_target',''),
(764,101,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(765,101,'_menu_item_xfn',''),
(766,101,'_menu_item_url',''),
(767,102,'_menu_item_type','post_type'),
(768,102,'_menu_item_menu_item_parent','0'),
(769,102,'_menu_item_object_id','83'),
(770,102,'_menu_item_object','page'),
(771,102,'_menu_item_target',''),
(772,102,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(773,102,'_menu_item_xfn',''),
(774,102,'_menu_item_url',''),
(775,103,'_menu_item_type','post_type'),
(776,103,'_menu_item_menu_item_parent','0'),
(777,103,'_menu_item_object_id','84'),
(778,103,'_menu_item_object','page'),
(779,103,'_menu_item_target',''),
(780,103,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(781,103,'_menu_item_xfn',''),
(782,103,'_menu_item_url',''),
(783,104,'_menu_item_type','post_type'),
(784,104,'_menu_item_menu_item_parent','0'),
(785,104,'_menu_item_object_id','85'),
(786,104,'_menu_item_object','page'),
(787,104,'_menu_item_target',''),
(788,104,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(789,104,'_menu_item_xfn',''),
(790,104,'_menu_item_url',''),
(791,105,'_menu_item_type','post_type'),
(792,105,'_menu_item_menu_item_parent','0'),
(793,105,'_menu_item_object_id','86'),
(794,105,'_menu_item_object','page'),
(795,105,'_menu_item_target',''),
(796,105,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(797,105,'_menu_item_xfn',''),
(798,105,'_menu_item_url','');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES
(3,1,'2026-10-28 17:45:59','2026-10-28 17:45:59','<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we are</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Our website address is: https://womaniya.shop.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Comments</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor&#8217;s IP address and browser user agent string to help spam detection.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Media</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year. If you select &quot;Remember Me&quot;, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Embedded content from other websites</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we share your data with</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you request a password reset, your IP address will be included in the reset email.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">How long we retain your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What rights you have over your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Where your data is sent</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Visitor comments may be checked through an automated spam detection service.</p>\n<!-- /wp:paragraph -->\n','Privacy Policy','','draft','closed','open','','privacy-policy','','','2026-10-28 17:45:59','2026-10-28 17:45:59','',0,'https://womaniya.shop/?page_id=3',0,'page','',0),
(4,0,'2026-10-28 17:46:00','2026-10-28 17:46:00','','woocommerce-placeholder','','inherit','open','closed','','woocommerce-placeholder','','','2026-10-28 17:46:00','2026-10-28 17:46:00','',0,'/wp-content/uploads/2026/10/woocommerce-placeholder.webp',0,'attachment','image/webp',0),
(5,1,'2026-10-28 17:46:00','2026-10-28 17:46:00','','Shop','','publish','closed','closed','','shop','','','2026-10-28 17:46:00','2026-10-28 17:46:00','',0,'https://womaniya.shop/?page_id=5',0,'page','',0),
(6,1,'2026-10-28 17:46:00','2026-10-28 17:46:00','<!-- wp:woocommerce/cart -->\n<div class=\"wp-block-woocommerce-cart alignwide is-loading\"><!-- wp:woocommerce/filled-cart-block -->\n<div class=\"wp-block-woocommerce-filled-cart-block\"><!-- wp:woocommerce/cart-items-block -->\n<div class=\"wp-block-woocommerce-cart-items-block\"><!-- wp:woocommerce/cart-line-items-block -->\n<div class=\"wp-block-woocommerce-cart-line-items-block\"></div>\n<!-- /wp:woocommerce/cart-line-items-block -->\n\n<!-- wp:woocommerce/product-collection {\"queryId\":0,\"query\":{\"perPage\":3,\"pages\":1,\"offset\":0,\"postType\":\"product\",\"order\":\"asc\",\"orderBy\":\"title\",\"search\":\"\",\"exclude\":[],\"inherit\":false,\"taxQuery\":[],\"isProductCollectionBlock\":true,\"featured\":false,\"woocommerceOnSale\":false,\"woocommerceStockStatus\":[\"instock\",\"outofstock\",\"onbackorder\"],\"woocommerceAttributes\":[],\"woocommerceHandPickedProducts\":[],\"filterable\":false,\"relatedBy\":{\"categories\":true,\"tags\":true}},\"tagName\":\"div\",\"displayLayout\":{\"type\":\"flex\",\"columns\":3,\"shrinkColumns\":true},\"dimensions\":{\"widthType\":\"fill\"},\"collection\":\"woocommerce/product-collection/cross-sells\",\"hideControls\":[\"filterable\"],\"queryContextIncludes\":[\"collection\"]} -->\n<div class=\"wp-block-woocommerce-product-collection\"><!-- wp:heading {\"textAlign\":\"left\",\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"1rem\"}}}} -->\n<h2 class=\"wp-block-heading has-text-align-left\" style=\"margin-bottom:1rem\">You may be interested in&hellip;</h2>\n\n<!-- /wp:heading -->\n\n<!-- wp:woocommerce/product-template -->\n<!-- wp:woocommerce/product-image {\"showSaleBadge\":false,\"imageSizing\":\"thumbnail\",\"isDescendentOfQueryLoop\":true} -->\n<!-- wp:woocommerce/product-sale-badge {\"align\":\"right\"} /-->\n<!-- /wp:woocommerce/product-image -->\n\n<!-- wp:post-title {\"textAlign\":\"center\",\"isLink\":true,\"style\":{\"spacing\":{\"margin\":{\"bottom\":\"0.75rem\",\"top\":\"0\"}},\"typography\":{\"lineHeight\":\"1.4\"}},\"fontSize\":\"medium\",\"__woocommerceNamespace\":\"woocommerce/product-collection/product-title\"} /-->\n\n<!-- wp:woocommerce/product-price {\"isDescendentOfQueryLoop\":true,\"textAlign\":\"center\",\"fontSize\":\"small\"} /-->\n\n<!-- wp:woocommerce/product-button {\"textAlign\":\"center\",\"isDescendentOfQueryLoop\":true,\"fontSize\":\"small\"} /-->\n<!-- /wp:woocommerce/product-template --></div>\n<!-- /wp:woocommerce/product-collection --></div>\n\n<!-- /wp:woocommerce/cart-items-block -->\n\n<!-- wp:woocommerce/cart-totals-block -->\n<div class=\"wp-block-woocommerce-cart-totals-block\"><!-- wp:woocommerce/cart-order-summary-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-block\"><!-- wp:woocommerce/cart-order-summary-heading-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-heading-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-heading-block -->\n\n<!-- wp:woocommerce/cart-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/cart-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/cart-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-fee-block -->\n\n<!-- wp:woocommerce/cart-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-discount-block -->\n\n<!-- wp:woocommerce/cart-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/cart-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-cart-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/cart-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/cart-order-summary-block -->\n\n<!-- wp:woocommerce/cart-express-payment-block -->\n<div class=\"wp-block-woocommerce-cart-express-payment-block\"></div>\n<!-- /wp:woocommerce/cart-express-payment-block -->\n\n<!-- wp:woocommerce/proceed-to-checkout-block -->\n<div class=\"wp-block-woocommerce-proceed-to-checkout-block\"></div>\n<!-- /wp:woocommerce/proceed-to-checkout-block -->\n\n<!-- wp:woocommerce/cart-accepted-payment-methods-block -->\n<div class=\"wp-block-woocommerce-cart-accepted-payment-methods-block\"></div>\n<!-- /wp:woocommerce/cart-accepted-payment-methods-block --></div>\n<!-- /wp:woocommerce/cart-totals-block --></div>\n<!-- /wp:woocommerce/filled-cart-block -->\n\n<!-- wp:woocommerce/empty-cart-block -->\n<div class=\"wp-block-woocommerce-empty-cart-block\"><!-- wp:pattern {\"slug\":\"woocommerce/cart-empty-message\"} /-->\n\n<!-- wp:separator {\"className\":\"is-style-dots\"} -->\n<hr class=\"wp-block-separator has-alpha-channel-opacity is-style-dots\" />\n<!-- /wp:separator -->\n\n<!-- wp:pattern {\"slug\":\"woocommerce/cart-new-in-store-message\"} /-->\n\n<!-- wp:woocommerce/product-new {\"columns\":4,\"rows\":1} /--></div>\n<!-- /wp:woocommerce/empty-cart-block --></div>\n<!-- /wp:woocommerce/cart -->','Cart','','publish','closed','closed','','cart','','','2026-10-28 17:46:00','2026-10-28 17:46:00','',0,'https://womaniya.shop/?page_id=6',0,'page','',0),
(7,1,'2026-10-28 17:46:00','2026-10-28 17:46:00','<!-- wp:woocommerce/checkout -->\n<div class=\"wp-block-woocommerce-checkout alignwide wc-block-checkout is-loading\"><!-- wp:woocommerce/checkout-fields-block -->\n<div class=\"wp-block-woocommerce-checkout-fields-block\"><!-- wp:woocommerce/checkout-express-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-express-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-express-payment-block -->\n\n<!-- wp:woocommerce/checkout-contact-information-block -->\n<div class=\"wp-block-woocommerce-checkout-contact-information-block\"></div>\n<!-- /wp:woocommerce/checkout-contact-information-block -->\n\n<!-- wp:woocommerce/checkout-shipping-method-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-method-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-method-block -->\n\n<!-- wp:woocommerce/checkout-pickup-options-block -->\n<div class=\"wp-block-woocommerce-checkout-pickup-options-block\"></div>\n<!-- /wp:woocommerce/checkout-pickup-options-block -->\n\n<!-- wp:woocommerce/checkout-shipping-address-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-address-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-address-block -->\n\n<!-- wp:woocommerce/checkout-billing-address-block -->\n<div class=\"wp-block-woocommerce-checkout-billing-address-block\"></div>\n<!-- /wp:woocommerce/checkout-billing-address-block -->\n\n<!-- wp:woocommerce/checkout-shipping-methods-block -->\n<div class=\"wp-block-woocommerce-checkout-shipping-methods-block\"></div>\n<!-- /wp:woocommerce/checkout-shipping-methods-block -->\n\n<!-- wp:woocommerce/checkout-payment-block -->\n<div class=\"wp-block-woocommerce-checkout-payment-block\"></div>\n<!-- /wp:woocommerce/checkout-payment-block -->\n\n<!-- wp:woocommerce/checkout-additional-information-block -->\n<div class=\"wp-block-woocommerce-checkout-additional-information-block\"></div>\n<!-- /wp:woocommerce/checkout-additional-information-block -->\n\n<!-- wp:woocommerce/checkout-order-note-block -->\n<div class=\"wp-block-woocommerce-checkout-order-note-block\"></div>\n<!-- /wp:woocommerce/checkout-order-note-block -->\n\n<!-- wp:woocommerce/checkout-terms-block -->\n<div class=\"wp-block-woocommerce-checkout-terms-block\"></div>\n<!-- /wp:woocommerce/checkout-terms-block -->\n\n<!-- wp:woocommerce/checkout-actions-block -->\n<div class=\"wp-block-woocommerce-checkout-actions-block\"></div>\n<!-- /wp:woocommerce/checkout-actions-block --></div>\n<!-- /wp:woocommerce/checkout-fields-block -->\n\n<!-- wp:woocommerce/checkout-totals-block -->\n<div class=\"wp-block-woocommerce-checkout-totals-block\"><!-- wp:woocommerce/checkout-order-summary-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-block\"><!-- wp:woocommerce/checkout-order-summary-cart-items-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-cart-items-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-cart-items-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-coupon-form-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-coupon-form-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-coupon-form-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-subtotal-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-subtotal-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-subtotal-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-fee-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-fee-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-fee-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-discount-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-discount-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-discount-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-shipping-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-shipping-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-shipping-block -->\n\n<!-- wp:woocommerce/checkout-order-summary-taxes-block -->\n<div class=\"wp-block-woocommerce-checkout-order-summary-taxes-block\"></div>\n<!-- /wp:woocommerce/checkout-order-summary-taxes-block --></div>\n<!-- /wp:woocommerce/checkout-order-summary-block --></div>\n<!-- /wp:woocommerce/checkout-totals-block --></div>\n<!-- /wp:woocommerce/checkout -->','Checkout','','publish','closed','closed','','checkout','','','2026-10-28 17:46:00','2026-10-28 17:46:00','',0,'https://womaniya.shop/?page_id=7',0,'page','',0),
(8,1,'2026-10-28 17:46:00','2026-10-28 17:46:00','<!-- wp:shortcode -->[woocommerce_my_account]<!-- /wp:shortcode -->','My account','','publish','closed','closed','','my-account','','','2026-10-28 17:46:00','2026-10-28 17:46:00','',0,'https://womaniya.shop/?page_id=8',0,'page','',0),
(9,1,'2026-10-28 17:46:00','0000-00-00 00:00:00','<!-- wp:paragraph -->\n<p><b>This is a sample page.</b></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Overview</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Our refund and returns policy lasts 30 days. If 30 days have passed since your purchase, we can’t offer you a full refund or exchange.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>To be eligible for a return, your item must be unused and in the same condition that you received it. It must also be in the original packaging.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Several types of goods are exempt from being returned. Perishable goods such as food, flowers, newspapers or magazines cannot be returned. We also do not accept products that are intimate or sanitary goods, hazardous materials, or flammable liquids or gases.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Additional non-returnable items:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul>\n<li>Gift cards</li>\n<li>Downloadable software products</li>\n<li>Some health and personal care items</li>\n</ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>To complete your return, we require a receipt or proof of purchase.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Please do not send your purchase back to the manufacturer.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>There are certain situations where only partial refunds are granted:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul>\n<li>Book with obvious signs of use</li>\n<li>CD, DVD, VHS tape, software, video game, cassette tape, or vinyl record that has been opened.</li>\n<li>Any item not in its original condition, is damaged or missing parts for reasons not due to our error.</li>\n<li>Any item that is returned more than 30 days after delivery</li>\n</ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Refunds</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Once your return is received and inspected, we will send you an email to notify you that we have received your returned item. We will also notify you of the approval or rejection of your refund.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>If you are approved, then your refund will be processed, and a credit will automatically be applied to your credit card or original method of payment, within a certain amount of days.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Late or missing refunds</h3>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>If you haven’t received a refund yet, first check your bank account again.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Then contact your credit card company, it may take some time before your refund is officially posted.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Next contact your bank. There is often some processing time before a refund is posted.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>If you’ve done all of this and you still have not received your refund yet, please contact us at {email address}.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading {\"level\":3} -->\n<h3 class=\"wp-block-heading\">Sale items</h3>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Only regular priced items may be refunded. Sale items cannot be refunded.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Exchanges</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>We only replace items if they are defective or damaged. If you need to exchange it for the same item, send us an email at {email address} and send your item to: {physical address}.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Gifts</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>If the item was marked as a gift when purchased and shipped directly to you, you’ll receive a gift credit for the value of your return. Once the returned item is received, a gift certificate will be mailed to you.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>If the item wasn’t marked as a gift when purchased, or the gift giver had the order shipped to themselves to give to you later, we will send a refund to the gift giver and they will find out about your return.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Shipping returns</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>To return your product, you should mail your product to: {physical address}.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>You will be responsible for paying for your own shipping costs for returning your item. Shipping costs are non-refundable. If you receive a refund, the cost of return shipping will be deducted from your refund.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Depending on where you live, the time it may take for your exchanged product to reach you may vary.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>If you are returning more expensive items, you may consider using a trackable shipping service or purchasing shipping insurance. We don’t guarantee that we will receive your returned item.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Need help?</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Contact us at {email} for questions related to refunds and returns.</p>\n<!-- /wp:paragraph -->','Refund and Returns Policy','','draft','closed','closed','','refund_returns','','','2026-10-28 17:46:00','0000-00-00 00:00:00','',0,'https://womaniya.shop/?page_id=9',0,'page','',0),
(10,0,'2026-10-28 17:46:35','2026-10-28 17:46:35','','ow-2843-purple-1','','inherit','open','closed','','ow-2843-purple-1','','','2026-10-28 17:46:35','2026-10-28 17:46:35','',0,'https://womaniya.shop/?attachment_id=10',0,'attachment','image/jpeg',0),
(11,0,'2026-10-28 17:46:35','2026-10-28 17:46:35','','ow-2843-purple-2','','inherit','open','closed','','ow-2843-purple-2','','','2026-10-28 17:46:35','2026-10-28 17:46:35','',0,'https://womaniya.shop/?attachment_id=11',0,'attachment','image/jpeg',0),
(12,0,'2026-10-28 17:46:36','2026-10-28 17:46:36','','ow-2843-wine-1','','inherit','open','closed','','ow-2843-wine-1','','','2026-10-28 17:46:36','2026-10-28 17:46:36','',0,'https://womaniya.shop/?attachment_id=12',0,'attachment','image/jpeg',0),
(13,0,'2026-10-28 17:46:36','2026-10-28 17:46:36','','ow-2843-wine-2','','inherit','open','closed','','ow-2843-wine-2','','','2026-10-28 17:46:36','2026-10-28 17:46:36','',0,'https://womaniya.shop/?attachment_id=13',0,'attachment','image/jpeg',0),
(14,0,'2026-10-28 17:46:36','2026-10-28 17:46:36','','ow-maharani-1','','inherit','open','closed','','ow-maharani-1','','','2026-10-28 17:46:36','2026-10-28 17:46:36','',0,'https://womaniya.shop/?attachment_id=14',0,'attachment','image/jpeg',0),
(15,0,'2026-10-28 17:46:36','2026-10-28 17:46:36','','ow-vantara-pink-1','','inherit','open','closed','','ow-vantara-pink-1','','','2026-10-28 17:46:36','2026-10-28 17:46:36','',0,'https://womaniya.shop/?attachment_id=15',0,'attachment','image/jpeg',0),
(16,0,'2026-10-28 17:46:36','2026-10-28 17:46:36','','ow-vantara-beige-1','','inherit','open','closed','','ow-vantara-beige-1','','','2026-10-28 17:46:36','2026-10-28 17:46:36','',0,'https://womaniya.shop/?attachment_id=16',0,'attachment','image/jpeg',0),
(17,0,'2026-10-28 17:46:37','2026-10-28 17:46:37','','ow-dc49-1','','inherit','open','closed','','ow-dc49-1','','','2026-10-28 17:46:37','2026-10-28 17:46:37','',0,'https://womaniya.shop/?attachment_id=17',0,'attachment','image/jpeg',0),
(18,0,'2026-10-28 17:46:37','2026-10-28 17:46:37','','ow-dc49-2','','inherit','open','closed','','ow-dc49-2','','','2026-10-28 17:46:37','2026-10-28 17:46:37','',0,'https://womaniya.shop/?attachment_id=18',0,'attachment','image/jpeg',0),
(19,0,'2026-10-28 17:46:37','2026-10-28 17:46:37','','ow-dc49-3','','inherit','open','closed','','ow-dc49-3','','','2026-10-28 17:46:37','2026-10-28 17:46:37','',0,'https://womaniya.shop/?attachment_id=19',0,'attachment','image/jpeg',0),
(20,0,'2026-10-28 17:46:37','2026-10-28 17:46:37','','ow-4011-1','','inherit','open','closed','','ow-4011-1','','','2026-10-28 17:46:37','2026-10-28 17:46:37','',0,'https://womaniya.shop/?attachment_id=20',0,'attachment','image/jpeg',0),
(21,0,'2026-10-28 17:46:38','2026-10-28 17:46:38','','ow-1071-1','','inherit','open','closed','','ow-1071-1','','','2026-10-28 17:46:38','2026-10-28 17:46:38','',0,'https://womaniya.shop/?attachment_id=21',0,'attachment','image/jpeg',0),
(22,0,'2026-10-28 17:46:38','2026-10-28 17:46:38','','ow-374-1','','inherit','open','closed','','ow-374-1','','','2026-10-28 17:46:38','2026-10-28 17:46:38','',0,'https://womaniya.shop/?attachment_id=22',0,'attachment','image/jpeg',0),
(23,0,'2026-10-28 17:46:38','2026-10-28 17:46:38','','ow-374-2','','inherit','open','closed','','ow-374-2','','','2026-10-28 17:46:38','2026-10-28 17:46:38','',0,'https://womaniya.shop/?attachment_id=23',0,'attachment','image/jpeg',0),
(24,0,'2026-10-28 17:46:39','2026-10-28 17:46:39','','ow-1030-1','','inherit','open','closed','','ow-1030-1','','','2026-10-28 17:46:39','2026-10-28 17:46:39','',0,'https://womaniya.shop/?attachment_id=24',0,'attachment','image/jpeg',0),
(25,0,'2026-10-28 17:46:39','2026-10-28 17:46:39','','ow-dj3b-1','','inherit','open','closed','','ow-dj3b-1','','','2026-10-28 17:46:39','2026-10-28 17:46:39','',0,'https://womaniya.shop/?attachment_id=25',0,'attachment','image/jpeg',0),
(26,0,'2026-10-28 17:46:39','2026-10-28 17:46:39','','ow-dc46-1','','inherit','open','closed','','ow-dc46-1','','','2026-10-28 17:46:39','2026-10-28 17:46:39','',0,'https://womaniya.shop/?attachment_id=26',0,'attachment','image/jpeg',0),
(27,0,'2026-10-28 17:46:39','2026-10-28 17:46:39','','ow-rkc14-ivory-1','','inherit','open','closed','','ow-rkc14-ivory-1','','','2026-10-28 17:46:39','2026-10-28 17:46:39','',0,'https://womaniya.shop/?attachment_id=27',0,'attachment','image/jpeg',0),
(28,0,'2026-10-28 17:46:39','2026-10-28 17:46:39','','ow-rkc14-lilac-1','','inherit','open','closed','','ow-rkc14-lilac-1','','','2026-10-28 17:46:39','2026-10-28 17:46:39','',0,'https://womaniya.shop/?attachment_id=28',0,'attachment','image/jpeg',0),
(29,0,'2026-10-28 17:46:40','2026-10-28 17:46:40','','ow-2807-1','','inherit','open','closed','','ow-2807-1','','','2026-10-28 17:46:40','2026-10-28 17:46:40','',0,'https://womaniya.shop/?attachment_id=29',0,'attachment','image/jpeg',0),
(30,0,'2026-10-28 17:46:40','2026-10-28 17:46:40','','ow-kc4-1','','inherit','open','closed','','ow-kc4-1','','','2026-10-28 17:46:40','2026-10-28 17:46:40','',0,'https://womaniya.shop/?attachment_id=30',0,'attachment','image/jpeg',0),
(31,0,'2026-10-28 17:46:40','2026-10-28 17:46:40','','ow-279f-1','','inherit','open','closed','','ow-279f-1','','','2026-10-28 17:46:40','2026-10-28 17:46:40','',0,'https://womaniya.shop/?attachment_id=31',0,'attachment','image/jpeg',0),
(32,0,'2026-10-28 17:46:40','2026-10-28 17:46:40','','ow-344-1','','inherit','open','closed','','ow-344-1','','','2026-10-28 17:46:40','2026-10-28 17:46:40','',0,'https://womaniya.shop/?attachment_id=32',0,'attachment','image/jpeg',0),
(33,0,'2026-10-28 17:46:40','2026-10-28 17:46:40','','ow-344-2','','inherit','open','closed','','ow-344-2','','','2026-10-28 17:46:40','2026-10-28 17:46:40','',0,'https://womaniya.shop/?attachment_id=33',0,'attachment','image/jpeg',0),
(34,0,'2026-10-28 17:46:41','2026-10-28 17:46:41','','ow-110-1','','inherit','open','closed','','ow-110-1','','','2026-10-28 17:46:41','2026-10-28 17:46:41','',0,'https://womaniya.shop/?attachment_id=34',0,'attachment','image/jpeg',0),
(35,0,'2026-10-28 17:46:41','2026-10-28 17:46:41','','ow-shangar-1','','inherit','open','closed','','ow-shangar-1','','','2026-10-28 17:46:41','2026-10-28 17:46:41','',0,'https://womaniya.shop/?attachment_id=35',0,'attachment','image/jpeg',0),
(36,0,'2026-10-28 17:46:41','2026-10-28 17:46:41','','ow-430-1','','inherit','open','closed','','ow-430-1','','','2026-10-28 17:46:41','2026-10-28 17:46:41','',0,'https://womaniya.shop/?attachment_id=36',0,'attachment','image/jpeg',0),
(37,0,'2026-10-28 17:46:42','2026-10-28 17:46:42','','ow-1002-1','','inherit','open','closed','','ow-1002-1','','','2026-10-28 17:46:42','2026-10-28 17:46:42','',0,'https://womaniya.shop/?attachment_id=37',0,'attachment','image/jpeg',0),
(38,0,'2026-10-28 17:46:42','2026-10-28 17:46:42','','ow-193-1','','inherit','open','closed','','ow-193-1','','','2026-10-28 17:46:42','2026-10-28 17:46:42','',0,'https://womaniya.shop/?attachment_id=38',0,'attachment','image/jpeg',0),
(39,0,'2026-10-28 17:46:42','2026-10-28 17:46:42','','ow-193-2','','inherit','open','closed','','ow-193-2','','','2026-10-28 17:46:42','2026-10-28 17:46:42','',0,'https://womaniya.shop/?attachment_id=39',0,'attachment','image/jpeg',0),
(40,0,'2026-10-28 17:46:42','2026-10-28 17:46:42','','ow-195-1','','inherit','open','closed','','ow-195-1','','','2026-10-28 17:46:42','2026-10-28 17:46:42','',0,'https://womaniya.shop/?attachment_id=40',0,'attachment','image/jpeg',0),
(41,0,'2026-10-28 17:46:42','2026-10-28 17:46:42','','ow-195-2','','inherit','open','closed','','ow-195-2','','','2026-10-28 17:46:42','2026-10-28 17:46:42','',0,'https://womaniya.shop/?attachment_id=41',0,'attachment','image/jpeg',0),
(42,0,'2026-10-28 17:46:43','2026-10-28 17:46:43','','ow-1106-1','','inherit','open','closed','','ow-1106-1','','','2026-10-28 17:46:43','2026-10-28 17:46:43','',0,'https://womaniya.shop/?attachment_id=42',0,'attachment','image/jpeg',0),
(43,0,'2026-10-28 17:46:43','2026-10-28 17:46:43','','ow-1106-2','','inherit','open','closed','','ow-1106-2','','','2026-10-28 17:46:43','2026-10-28 17:46:43','',0,'https://womaniya.shop/?attachment_id=43',0,'attachment','image/jpeg',0),
(44,0,'2026-10-28 17:46:43','2026-10-28 17:46:43','','ow-1104-1','','inherit','open','closed','','ow-1104-1','','','2026-10-28 17:46:43','2026-10-28 17:46:43','',0,'https://womaniya.shop/?attachment_id=44',0,'attachment','image/jpeg',0),
(45,0,'2026-10-28 17:46:43','2026-10-28 17:46:43','','ow-1104-2','','inherit','open','closed','','ow-1104-2','','','2026-10-28 17:46:43','2026-10-28 17:46:43','',0,'https://womaniya.shop/?attachment_id=45',0,'attachment','image/jpeg',0),
(46,0,'2026-10-28 17:46:44','2026-10-28 17:46:44','','ow-rkc16-1','','inherit','open','closed','','ow-rkc16-1','','','2026-10-28 17:46:44','2026-10-28 17:46:44','',0,'https://womaniya.shop/?attachment_id=46',0,'attachment','image/jpeg',0),
(47,0,'2026-10-28 17:46:44','2026-10-28 17:46:44','','ow-dt10-1','','inherit','open','closed','','ow-dt10-1','','','2026-10-28 17:46:44','2026-10-28 17:46:44','',0,'https://womaniya.shop/?attachment_id=47',0,'attachment','image/jpeg',0),
(48,0,'2026-10-28 17:46:44','2026-10-28 17:46:44','','ow-y345-1','','inherit','open','closed','','ow-y345-1','','','2026-10-28 17:46:44','2026-10-28 17:46:44','',0,'https://womaniya.shop/?attachment_id=48',0,'attachment','image/jpeg',0),
(49,0,'2026-10-28 17:46:44','2026-10-28 17:46:44','','ow-y345-2','','inherit','open','closed','','ow-y345-2','','','2026-10-28 17:46:44','2026-10-28 17:46:44','',0,'https://womaniya.shop/?attachment_id=49',0,'attachment','image/jpeg',0),
(50,0,'2026-10-28 17:46:44','2026-10-28 17:46:44','','Purple Floral Suit — 2843','','publish','closed','closed','','purple-floral-suit-2843','','','2026-10-28 17:46:44','2026-10-28 17:46:44','',0,'https://womaniya.shop/?product=purple-floral-suit-2843',0,'product','',0),
(51,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Wine Floral Suit — 2843','','publish','closed','closed','','wine-floral-suit-2843','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=wine-floral-suit-2843',0,'product','',0),
(52,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Pink Flared Suit — Maharani','','publish','closed','closed','','pink-flared-suit-maharani','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=pink-flared-suit-maharani',0,'product','',0),
(53,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Pink Elephant Motif Suit — Vantara','','publish','closed','closed','','pink-elephant-motif-suit-vantara','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=pink-elephant-motif-suit-vantara',0,'product','',0),
(54,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Beige Elephant Motif Suit — Vantara','','publish','closed','closed','','beige-elephant-motif-suit-vantara','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=beige-elephant-motif-suit-vantara',0,'product','',0),
(55,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Ivory Botanical Suit — DC49','','publish','closed','closed','','ivory-botanical-suit-dc49','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=ivory-botanical-suit-dc49',0,'product','',0),
(56,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Multicolour Striped Suit — 4011','','publish','closed','closed','','multicolour-striped-suit-4011','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=multicolour-striped-suit-4011',0,'product','',0),
(57,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Champagne Suit — 1071','','publish','closed','closed','','champagne-suit-1071','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=champagne-suit-1071',0,'product','',0),
(58,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Taupe Floral Suit — 374','','publish','closed','closed','','taupe-floral-suit-374','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=taupe-floral-suit-374',0,'product','',0),
(59,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Ivory Flared Suit — 1030','','publish','closed','closed','','ivory-flared-suit-1030','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=ivory-flared-suit-1030',0,'product','',0),
(60,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Blue Patterned Suit — DJ3B','','publish','closed','closed','','blue-patterned-suit-dj3b','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=blue-patterned-suit-dj3b',0,'product','',0),
(61,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Olive Sleeveless Suit — DC46','','publish','closed','closed','','olive-sleeveless-suit-dc46','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=olive-sleeveless-suit-dc46',0,'product','',0),
(62,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Ivory Motif Suit — RKC14','','publish','closed','closed','','ivory-motif-suit-rkc14','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=ivory-motif-suit-rkc14',0,'product','',0),
(63,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Lilac Motif Suit — RKC14','','publish','closed','closed','','lilac-motif-suit-rkc14','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=lilac-motif-suit-rkc14',0,'product','',0),
(64,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','White Floral Tiered Suit — 2807','','publish','closed','closed','','white-floral-tiered-suit-2807','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=white-floral-tiered-suit-2807',0,'product','',0),
(65,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Ivory Occasion Suit — KC4','','publish','closed','closed','','ivory-occasion-suit-kc4','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=ivory-occasion-suit-kc4',0,'product','',0),
(66,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Pale Mint Suit — 279F','','publish','closed','closed','','pale-mint-suit-279f','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=pale-mint-suit-279f',0,'product','',0),
(67,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Dusty Rose Floral Suit — 344','','publish','closed','closed','','dusty-rose-floral-suit-344','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=dusty-rose-floral-suit-344',0,'product','',0),
(68,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Cream Suit with Striped Dupatta — 110','','publish','closed','closed','','cream-suit-with-striped-dupatta-110','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=cream-suit-with-striped-dupatta-110',0,'product','',0),
(69,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Sage Suit with Striped Dupatta — Shangar','','publish','closed','closed','','sage-suit-with-striped-dupatta-shangar','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=sage-suit-with-striped-dupatta-shangar',0,'product','',0),
(70,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Red Dotted Suit — 430','','publish','closed','closed','','red-dotted-suit-430','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=red-dotted-suit-430',0,'product','',0),
(71,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Brown and Pink Colourblock Suit — 1002','','publish','closed','closed','','brown-and-pink-colourblock-suit-1002','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=brown-and-pink-colourblock-suit-1002',0,'product','',0),
(72,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Sage Floral Suit — 193','','publish','closed','closed','','sage-floral-suit-193','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=sage-floral-suit-193',0,'product','',0),
(73,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Aqua Floral Suit — 195','','publish','closed','closed','','aqua-floral-suit-195','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=aqua-floral-suit-195',0,'product','',0),
(74,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Olive Floral Co-ord — 1106','','publish','closed','closed','','olive-floral-co-ord-1106','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=olive-floral-co-ord-1106',0,'product','',0),
(75,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Blush Floral Co-ord — 1104','','publish','closed','closed','','blush-floral-co-ord-1104','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=blush-floral-co-ord-1104',0,'product','',0),
(76,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Beige Motif Suit — RKC16','','publish','closed','closed','','beige-motif-suit-rkc16','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=beige-motif-suit-rkc16',0,'product','',0),
(77,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Mustard Floral Suit — DT10','','publish','closed','closed','','mustard-floral-suit-dt10','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=mustard-floral-suit-dt10',0,'product','',0),
(78,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','','Taupe Floral Suit — Y345','','publish','closed','closed','','taupe-floral-suit-y345','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?product=taupe-floral-suit-y345',0,'product','',0),
(79,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','[vc_row][vc_column][ow_editorial_hero image=\"11\" eyebrow=\"O Womaniya · Dungarpur\" title=\"Indian wear.\" accent=\"Your way.\" text=\"Sarees, suit sets and everyday favourites. A contemporary point of view on the clothes you love to wear.\" link=\"url:%23ow-categories\" label=\"Explore the edit\" caption=\"Contemporary Indian dressing, from everyday moments to occasions worth remembering.\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_categories image2=\"11\" eyebrow=\"Find your favourite\" title=\"Many moods.\" accent=\"One wardrobe.\" category1=\"16\" category2=\"17\" category3=\"18\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_products eyebrow=\"The latest edit\" title=\"New arrivals\" categories=\"16,17,18\" limit=\"4\" empty_text=\"Approved O Womaniya products have not been loaded yet. This preview deliberately excludes the imported demo catalogue.\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_panel style=\"collection\" image=\"11\" eyebrow=\"A considered palette\" title=\"Earth tones.\" accent=\"Fresh perspective.\" text=\"A visual study in warm colour, texture and the details that bring an outfit together.\" note=\"Explore our suit sets; prices and product details are being updated.\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_panel style=\"story\" eyebrow=\"Our point of view\" title=\"From Dungarpur,\" accent=\"with a point of view.\" text=\"O Womaniya is an ethnic fashion boutique in Dungarpur, Rajasthan. Our focus is contemporary Indian dressing: sarees, suit sets, kurtas and everyday ethnic wear, at approachable prices.\" note=\"Boutique and team photographs will be added here.\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_confidence eyebrow=\"Shop with clarity\" title=\"Feel good about\" accent=\"your choice.\" items=\"%5B%7B%22title%22%3A%22Finding%20your%20fit%22%2C%22text%22%3A%22Size%20charts%20and%20garment%20measurements%20are%20required%20for%20each%20approved%20product.%22%7D%2C%7B%22title%22%3A%22The%20details%20matter%22%2C%22text%22%3A%22Fabric%2C%20lining%2C%20care%20and%20what%20is%20included%20will%20be%20confirmed%20with%20the%20real%20catalogue.%22%7D%2C%7B%22title%22%3A%22A%20personal%20connection%22%2C%22text%22%3A%22Verified%20customer%20support%20details%20will%20be%20added%20before%20launch.%22%7D%5D\" note=\"Preview information only. Shopping policies and support destinations await business approval.\"][/vc_column][/vc_row]','O Womaniya — Indian wear. Your way.','','publish','closed','closed','','o-womaniya-indian-wear-your-way','','','2026-10-28 17:47:46','2026-10-28 17:47:46','',0,'https://womaniya.shop/?page_id=79',0,'page','',0),
(80,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','<!-- wp:paragraph {\"className\":\"ow-draft-notice\"} -->\n<p class=\"ow-draft-notice\"><strong>LOCAL REVIEW — OWNER VERIFICATION REQUIRED.</strong> Editable local review copy. Confirm the marked details before public launch; this is not an active store policy.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph {\"className\":\"ow-information-lead\"} -->\n<p class=\"ow-information-lead\">Indian wear. Your way.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Rooted in Dungarpur</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>O Womaniya is a women’s ethnic fashion boutique in Dungarpur, Rajasthan. Our focus is sarees, suit sets and kurtas, for everyday dressing and occasions.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">A considered wardrobe</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Contemporary Indian style, with an approachable point of view. We are preparing our online store to bring the boutique’s collection to shoppers across India.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Our story</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: founder/team names, founding story and dates you wish to share. Add only confirmed facts and consented personal details.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Meet the boutique</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: genuine boutique/team photograph, image rights, caption and alternative text. Text-only presentation is acceptable until a real image is approved.]</p>\n<!-- /wp:paragraph -->\n','About O Womaniya','','publish','closed','closed','','ow-about-review','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?page_id=80',0,'page','',0),
(81,0,'2026-10-28 17:46:45','2026-10-28 17:46:45','<!-- wp:paragraph {\"className\":\"ow-draft-notice\"} -->\n<p class=\"ow-draft-notice\"><strong>LOCAL REVIEW — OWNER VERIFICATION REQUIRED.</strong> Editable local review copy. Confirm the marked details before public launch; this is not an active store policy.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph {\"className\":\"ow-information-lead\"} -->\n<p class=\"ow-information-lead\">Let’s find the right next step.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Visit or contact us</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>O Womaniya · Dungarpur, Rajasthan, India.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Customer support</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: staffed public support email, telephone and whether WhatsApp is offered. No contact link is active in this draft.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Opening and support hours</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: opening hours, time zone, holidays, response target and whether appointments or walk-in visits are offered.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Boutique address</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: full public address, PIN code, directions and permission to publish the location. Do not infer a street address from the city.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Order enquiries</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>When you contact us about an order, include your order number and a short description of your query. Never send passwords, card security codes or UPI PINs.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Escalation</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: customer grievance contact name, designation, channel and applicable response/resolution process. Configure and test any future enquiry form before adding it.]</p>\n<!-- /wp:paragraph -->\n','Contact and Customer Support','','publish','closed','closed','','ow-contact-review','','','2026-10-28 17:46:45','2026-10-28 17:46:45','',0,'https://womaniya.shop/?page_id=81',0,'page','',0),
(82,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','<p class=\"ow-draft-notice\"><strong>LOCAL REVIEW — OWNER VERIFICATION REQUIRED.</strong> Suggested page structure, not an active policy. Replace the marked details before public launch.</p>\n<p class=\"ow-information-lead\">From our boutique to your wardrobe.</p>\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Delivery locations</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Our planned launch serves serviceable PIN codes within India. [OWNER VERIFY: courier coverage, excluded PIN codes and pickup options.]</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Shipping charges</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: shipping rate, any approved free-shipping threshold, remote-area charges and tax treatment.] Confirm these values against checkout before launch.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Preparing your order</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Orders will be prepared after confirmed payment. [OWNER VERIFY: dispatch time, working days and holiday arrangements.]</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Delivery estimates</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: courier delivery estimates by region.] Explain separately how long preparation and transit take; do not promise a delivery date the courier cannot support.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Tracking your parcel</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: tracking email/SMS channel and when tracking becomes available.] Add the verified customer-support contact for delayed or missing parcels.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Address changes and undelivered parcels</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: address-change cutoff, delivery attempts, return-to-origin process and responsibility for charges.]</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Need help?</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Please use our Contact and Customer Support page once its contact details are verified. Keep your order reference ready when asking about a shipment.</p>\n<!-- /wp:paragraph -->\n','Shipping Information','','publish','closed','closed','','ow-shipping-review','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/?page_id=82',0,'page','',0),
(83,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','<p class=\"ow-draft-notice\"><strong>LOCAL REVIEW — OWNER VERIFICATION REQUIRED.</strong> Suggested page structure, not an active policy. Replace the marked details before public launch.</p>\n<p class=\"ow-information-lead\">A clear process when something is not right.</p>\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Before requesting a return</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: eligible products, request window and when it starts, condition/tag requirements and any lawful exclusions.] These decisions must reflect your actual operations.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">How to request help</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Proposed process for owner review: contact the verified support channel with your order number, the item concerned and the reason for your request. [OWNER VERIFY: support channel and required evidence.]</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Damaged, incorrect or defective items</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: reporting process, remedies and shipping-cost responsibility.] Keep this process clear and consistent with applicable consumer rights.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Returning the parcel</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Wait for the store’s return instructions before sending anything. [OWNER VERIFY: return address, reverse-pickup serviceability, packaging instructions and charges.]</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Exchanges</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: exchange eligibility, stock availability, size/colour changes, price differences and logistics charges.] Do not promise an unavailable replacement.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Refunds</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: inspection/approval process, refund destination, store processing time and provider processing time.] Distinguish the store’s action from the bank’s credit timeline.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cancellations</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: cancellation cutoff, contact channel and refund handling before and after dispatch.]</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Contact us</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p>Add your verified support contact and business hours on the Contact and Customer Support page before public launch.</p>\n<!-- /wp:paragraph -->\n','Returns and Exchanges','','publish','closed','closed','','ow-returns-review','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/?page_id=83',0,'page','',0),
(84,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','<!-- wp:paragraph {\"className\":\"ow-draft-notice\"} -->\n<p class=\"ow-draft-notice\"><strong>LOCAL REVIEW — OWNER VERIFICATION REQUIRED.</strong> Editable local review copy. Confirm the marked details before public launch; this is not an active store policy.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph {\"className\":\"ow-information-lead\"} -->\n<p class=\"ow-information-lead\">Your information, explained clearly.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who is responsible</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: legal entity/trading name, business address, privacy contact and applicable notice effective date.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Information and purposes</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: actual data collected through orders, accounts, enquiries, cookies and marketing; purpose and lawful basis for each. The planned store uses WordPress/WooCommerce; no claim of an operational payment service is made by this draft.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Payments and service providers</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: Razorpay when activated, hosting, email, couriers and any other processors actually used; shared data, purposes, locations and contractual safeguards. Installed plugins alone do not establish active sharing.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies and marketing choices</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: required cart/session cookies, analytics or advertising cookies, actual consent controls and withdrawal/unsubscribe routes. Review active social/marketing plugins and the checkout opt-in; do not claim they are disabled or anonymous without testing.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Retention, security and requests</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: category-specific retention periods, legal/tax record obligations, access/correction/erasure/consent requests, identity verification and safeguards. Do not promise immediate deletion of legally required records or absolute security.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Children, transfers and complaints</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[LEGAL VERIFY: applicable age/consent requirements, cross-border processing, grievance process and rights under the law in force on the publication date.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Updates</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: approved effective date, version history and notification method for material changes.]</p>\n<!-- /wp:paragraph -->\n','Privacy Policy','','publish','closed','closed','','ow-privacy-review','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/?page_id=84',0,'page','',0),
(85,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','<!-- wp:paragraph {\"className\":\"ow-draft-notice\"} -->\n<p class=\"ow-draft-notice\"><strong>LOCAL REVIEW — OWNER VERIFICATION REQUIRED.</strong> Editable local review copy. Confirm the marked details before public launch; this is not an active store policy.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph {\"className\":\"ow-information-lead\"} -->\n<p class=\"ow-information-lead\">The details of shopping with us.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Business and scope</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: legal seller identity, registered/public address and contact details. O Womaniya is the boutique name; legal identity must not be inferred from it.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Products and prices</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: accurate product descriptions, currency, tax-inclusive/exclusive display and handling of genuine pricing/listing errors. Do not use a disclaimer to excuse inaccurate product representations.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Ordering and payment</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: when an order is accepted, payment confirmation, cancellation and refund handling. Planned online gateway: Razorpay for supported UPI and domestic cards, subject to activation/testing. COD is deferred; do not advertise it.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Delivery, returns and support</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: approved Shipping, Returns and Contact pages and consistent policy references. No links to unapproved drafts are included.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Accounts and acceptable use</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: account responsibilities, lawful acceptable-use terms and account closure process, without overriding mandatory consumer protections.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Rights, disputes and changes</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[LEGAL VERIFY: intellectual-property permissions, fair liability terms, applicable law, dispute/grievance routes and terms-update process. Do not invent jurisdiction, waivers or limitations.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Approval record</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER / LEGAL VERIFY: reviewer, approval date and effective date. This document is not ready for publication.]</p>\n<!-- /wp:paragraph -->\n','Terms and Conditions','','publish','closed','closed','','ow-terms-review','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/?page_id=85',0,'page','',0),
(86,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','<!-- wp:paragraph {\"className\":\"ow-draft-notice\"} -->\n<p class=\"ow-draft-notice\"><strong>LOCAL REVIEW — OWNER VERIFICATION REQUIRED.</strong> Editable local review copy. Confirm the marked details before public launch; this is not an active store policy.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph {\"className\":\"ow-information-lead\"} -->\n<p class=\"ow-information-lead\">Start with the measurements.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Use the product’s own size information</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Compare measurements using the guide supplied for the specific product. Size labels alone are not a consistent measurement across garments or suppliers.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Measure consistently</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Use a flexible measuring tape and record the unit. Keep garment measurements separate from body measurements. A flat garment width is not the same as a circumference; follow the specific chart’s labelled method.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Kurtas and suit sets</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: product-specific bust/chest, waist, hip, shoulder, sleeve and garment length where relevant; bottom waist/hip/inseam or length; whether measurements are body or garment, flat or circumference; unit, fit and verified tolerance. Record each included garment separately.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Sarees and blouse pieces</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: saree length and width, blouse-piece inclusion and dimensions, stitched/unstitched state if relevant. Do not assume every saree includes a blouse piece.]</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Choosing between sizes</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>[OWNER VERIFY: item-specific fit advice and approved support contact. Do not publish a universal numeric size chart or generic size-up advice without verified garment data.]</p>\n<!-- /wp:paragraph -->\n','Size Guide','','publish','closed','closed','','ow-size-guide-review','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/?page_id=86',0,'page','',0),
(87,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','Home','','publish','closed','closed','','home','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/home',0,'nav_menu_item','',0),
(88,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','Shop all','','publish','closed','closed','','shop-all','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/shop-all',2,'nav_menu_item','',0),
(89,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','89','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/89',3,'nav_menu_item','',0),
(90,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','90','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/90',4,'nav_menu_item','',0),
(91,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','91','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/91',5,'nav_menu_item','',0),
(92,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','About','','publish','closed','closed','','about','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/about',6,'nav_menu_item','',0),
(93,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','Shop all','','publish','closed','closed','','shop-all-2','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/shop-all-2',0,'nav_menu_item','',0),
(94,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','Shopping bag','','publish','closed','closed','','shopping-bag','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/shopping-bag',2,'nav_menu_item','',0),
(95,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','95','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/95',3,'nav_menu_item','',0),
(96,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','96','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/96',4,'nav_menu_item','',0),
(97,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','97','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/97',5,'nav_menu_item','',0),
(98,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','98','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/98',6,'nav_menu_item','',0),
(99,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','99','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/99',0,'nav_menu_item','',0),
(100,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','Contact &amp; Support','','publish','closed','closed','','contact-support','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/contact-support',2,'nav_menu_item','',0),
(101,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','Shipping','','publish','closed','closed','','shipping','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/shipping',3,'nav_menu_item','',0),
(102,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','Returns &amp; Exchanges','','publish','closed','closed','','returns-exchanges','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/returns-exchanges',4,'nav_menu_item','',0),
(103,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','103','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/103',5,'nav_menu_item','',0),
(104,0,'2026-10-28 17:46:46','2026-10-28 17:46:46','','Terms &amp; Conditions','','publish','closed','closed','','terms-conditions','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/terms-conditions',6,'nav_menu_item','',0),
(105,0,'2026-10-28 17:46:46','2026-10-28 17:46:46',' ','','','publish','closed','closed','','105','','','2026-10-28 17:46:46','2026-10-28 17:46:46','',0,'https://womaniya.shop/105',7,'nav_menu_item','',0),
(106,0,'2026-10-28 17:47:46','2026-10-28 17:47:46','[vc_row][vc_column][ow_editorial_hero image=\"11\" eyebrow=\"O Womaniya · Dungarpur\" title=\"Indian wear.\" accent=\"Your way.\" text=\"Sarees, suit sets and everyday favourites. A contemporary point of view on the clothes you love to wear.\" link=\"url:%23ow-categories\" label=\"Explore the edit\" caption=\"Contemporary Indian dressing, from everyday moments to occasions worth remembering.\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_categories image2=\"11\" eyebrow=\"Find your favourite\" title=\"Many moods.\" accent=\"One wardrobe.\" category1=\"16\" category2=\"17\" category3=\"18\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_products eyebrow=\"The latest edit\" title=\"New arrivals\" categories=\"16,17,18\" limit=\"4\" empty_text=\"Approved O Womaniya products have not been loaded yet. This preview deliberately excludes the imported demo catalogue.\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_panel style=\"collection\" image=\"11\" eyebrow=\"A considered palette\" title=\"Earth tones.\" accent=\"Fresh perspective.\" text=\"A visual study in warm colour, texture and the details that bring an outfit together.\" note=\"Explore our suit sets; prices and product details are being updated.\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_panel style=\"story\" eyebrow=\"Our point of view\" title=\"From Dungarpur,\" accent=\"with a point of view.\" text=\"O Womaniya is an ethnic fashion boutique in Dungarpur, Rajasthan. Our focus is contemporary Indian dressing: sarees, suit sets, kurtas and everyday ethnic wear, at approachable prices.\" note=\"Boutique and team photographs will be added here.\"][/vc_column][/vc_row][vc_row][vc_column][ow_editorial_confidence eyebrow=\"Shop with clarity\" title=\"Feel good about\" accent=\"your choice.\" items=\"%5B%7B%22title%22%3A%22Finding%20your%20fit%22%2C%22text%22%3A%22Size%20charts%20and%20garment%20measurements%20are%20required%20for%20each%20approved%20product.%22%7D%2C%7B%22title%22%3A%22The%20details%20matter%22%2C%22text%22%3A%22Fabric%2C%20lining%2C%20care%20and%20what%20is%20included%20will%20be%20confirmed%20with%20the%20real%20catalogue.%22%7D%2C%7B%22title%22%3A%22A%20personal%20connection%22%2C%22text%22%3A%22Verified%20customer%20support%20details%20will%20be%20added%20before%20launch.%22%7D%5D\" note=\"Preview information only. Shopping policies and support destinations await business approval.\"][/vc_column][/vc_row]','O Womaniya — Indian wear. Your way.','','inherit','closed','closed','','79-revision-v1','','','2026-10-28 17:47:46','2026-10-28 17:47:46','',79,'https://womaniya.shop/?p=106',0,'revision','',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES
(50,2,0),
(50,17,0),
(51,2,0),
(51,17,0),
(52,2,0),
(52,17,0),
(53,2,0),
(53,17,0),
(54,2,0),
(54,17,0),
(55,2,0),
(55,17,0),
(56,2,0),
(56,17,0),
(57,2,0),
(57,17,0),
(58,2,0),
(58,17,0),
(59,2,0),
(59,17,0),
(60,2,0),
(60,17,0),
(61,2,0),
(61,17,0),
(62,2,0),
(62,17,0),
(63,2,0),
(63,17,0),
(64,2,0),
(64,17,0),
(65,2,0),
(65,17,0),
(66,2,0),
(66,17,0),
(67,2,0),
(67,17,0),
(68,2,0),
(68,17,0),
(69,2,0),
(69,17,0),
(70,2,0),
(70,17,0),
(71,2,0),
(71,17,0),
(72,2,0),
(72,17,0),
(73,2,0),
(73,17,0),
(74,2,0),
(74,17,0),
(75,2,0),
(75,17,0),
(76,2,0),
(76,17,0),
(77,2,0),
(77,17,0),
(78,2,0),
(78,17,0),
(87,19,0),
(88,19,0),
(89,19,0),
(90,19,0),
(91,19,0),
(92,19,0),
(93,20,0),
(94,20,0),
(95,20,0),
(96,20,0),
(97,20,0),
(98,20,0),
(99,21,0),
(100,21,0),
(101,21,0),
(102,21,0),
(103,21,0),
(104,21,0),
(105,21,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES
(1,1,'category','',0,0),
(2,2,'product_type','',0,29),
(3,3,'product_type','',0,0),
(4,4,'product_type','',0,0),
(5,5,'product_type','',0,0),
(6,6,'product_visibility','',0,0),
(7,7,'product_visibility','',0,0),
(8,8,'product_visibility','',0,0),
(9,9,'product_visibility','',0,0),
(10,10,'product_visibility','',0,0),
(11,11,'product_visibility','',0,0),
(12,12,'product_visibility','',0,0),
(13,13,'product_visibility','',0,0),
(14,14,'product_visibility','',0,0),
(15,15,'product_cat','',0,0),
(16,16,'product_cat','',0,0),
(17,17,'product_cat','',0,29),
(18,18,'product_cat','',0,0),
(19,19,'nav_menu','',0,6),
(20,20,'nav_menu','',0,6),
(21,21,'nav_menu','',0,7);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
INSERT INTO `wp_termmeta` VALUES
(1,17,'product_count_product_cat','29'),
(2,17,'thumbnail_id','11');
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES
(1,'Uncategorized','uncategorized',0),
(2,'simple','simple',0),
(3,'grouped','grouped',0),
(4,'variable','variable',0),
(5,'external','external',0),
(6,'exclude-from-search','exclude-from-search',0),
(7,'exclude-from-catalog','exclude-from-catalog',0),
(8,'featured','featured',0),
(9,'outofstock','outofstock',0),
(10,'rated-1','rated-1',0),
(11,'rated-2','rated-2',0),
(12,'rated-3','rated-3',0),
(13,'rated-4','rated-4',0),
(14,'rated-5','rated-5',0),
(15,'Uncategorized','uncategorized',0),
(16,'Sarees','sarees',0),
(17,'Suit Sets','suit-sets',0),
(18,'Kurtas','kurtas',0),
(19,'O Womaniya ow-primary','o-womaniya-ow-primary',0),
(20,'O Womaniya ow-footer-shop','o-womaniya-ow-footer-shop',0),
(21,'O Womaniya ow-footer-info','o-womaniya-ow-footer-info',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES
(1,1,'nickname','ow-owner'),
(2,1,'first_name',''),
(3,1,'last_name',''),
(4,1,'description',''),
(5,1,'rich_editing','true'),
(6,1,'syntax_highlighting','true'),
(7,1,'infinite_scrolling','true'),
(8,1,'comment_shortcuts','false'),
(9,1,'admin_color','modern'),
(10,1,'use_ssl','0'),
(11,1,'show_admin_bar_front','true'),
(12,1,'locale',''),
(13,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}'),
(14,1,'wp_user_level','10'),
(15,1,'dismissed_wp_pointers',''),
(16,1,'show_welcome_panel','1');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES
(1,'ow-owner','$wp$2y$12$51O0vAvnevvtEi90oQMs5eTpoZRAC8mW8v130NbNVpRjyz43FVboO','ow-owner','kartikrawal51@gmail.com','https://womaniya.shop','2026-10-28 17:45:59','',0,'ow-owner');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_admin_note_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_admin_note_actions` (
  `action_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `note_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `query` longtext NOT NULL,
  `status` varchar(255) NOT NULL,
  `actioned_text` varchar(255) NOT NULL,
  `nonce_action` varchar(255) DEFAULT NULL,
  `nonce_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `note_id` (`note_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_admin_note_actions` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_admin_note_actions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_admin_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_admin_notes` (
  `note_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL,
  `locale` varchar(20) NOT NULL,
  `title` longtext NOT NULL,
  `content` longtext NOT NULL,
  `content_data` longtext DEFAULT NULL,
  `status` varchar(200) NOT NULL,
  `source` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_reminder` datetime DEFAULT NULL,
  `is_snoozable` tinyint(1) NOT NULL DEFAULT 0,
  `layout` varchar(20) NOT NULL DEFAULT '',
  `image` varchar(200) DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `icon` varchar(200) NOT NULL DEFAULT 'info',
  PRIMARY KEY (`note_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_admin_notes` WRITE;
/*!40000 ALTER TABLE `wp_wc_admin_notes` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_admin_notes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_category_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_category_lookup` (
  `category_tree_id` bigint(20) unsigned NOT NULL,
  `category_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`category_tree_id`,`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_category_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_category_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_category_lookup` VALUES
(16,16),
(17,17),
(18,18);
/*!40000 ALTER TABLE `wp_wc_category_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_customer_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_customer_lookup` (
  `customer_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `username` varchar(60) NOT NULL DEFAULT '',
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `date_last_active` timestamp NULL DEFAULT NULL,
  `date_registered` timestamp NULL DEFAULT NULL,
  `country` char(2) NOT NULL DEFAULT '',
  `postcode` varchar(20) NOT NULL DEFAULT '',
  `city` varchar(100) NOT NULL DEFAULT '',
  `state` varchar(100) NOT NULL DEFAULT '',
  `billing_phone` varchar(100) NOT NULL DEFAULT '',
  `shipping_phone` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_customer_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_customer_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_download_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_download_log` (
  `download_log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `permission_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `user_ip_address` varchar(100) DEFAULT '',
  PRIMARY KEY (`download_log_id`),
  KEY `permission_id` (`permission_id`),
  KEY `timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_download_log` WRITE;
/*!40000 ALTER TABLE `wp_wc_download_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_download_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_addresses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `address_type` varchar(20) DEFAULT NULL,
  `first_name` text DEFAULT NULL,
  `last_name` text DEFAULT NULL,
  `company` text DEFAULT NULL,
  `address_1` text DEFAULT NULL,
  `address_2` text DEFAULT NULL,
  `city` text DEFAULT NULL,
  `state` text DEFAULT NULL,
  `postcode` text DEFAULT NULL,
  `country` text DEFAULT NULL,
  `email` varchar(320) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `address_type_order_id` (`address_type`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `email` (`email`(191)),
  KEY `phone` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_addresses` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_addresses` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_coupon_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_coupon_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `coupon_id` bigint(20) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `discount_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_id`,`coupon_id`),
  KEY `coupon_id` (`coupon_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_coupon_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_coupon_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_operational_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_operational_data` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `created_via` varchar(100) DEFAULT NULL,
  `woocommerce_version` varchar(20) DEFAULT NULL,
  `prices_include_tax` tinyint(1) DEFAULT NULL,
  `coupon_usages_are_counted` tinyint(1) DEFAULT NULL,
  `download_permission_granted` tinyint(1) DEFAULT NULL,
  `cart_hash` varchar(100) DEFAULT NULL,
  `new_order_email_sent` tinyint(1) DEFAULT NULL,
  `order_key` varchar(100) DEFAULT NULL,
  `order_stock_reduced` tinyint(1) DEFAULT NULL,
  `date_paid_gmt` datetime DEFAULT NULL,
  `date_completed_gmt` datetime DEFAULT NULL,
  `shipping_tax_amount` decimal(26,8) DEFAULT NULL,
  `shipping_total_amount` decimal(26,8) DEFAULT NULL,
  `discount_tax_amount` decimal(26,8) DEFAULT NULL,
  `discount_total_amount` decimal(26,8) DEFAULT NULL,
  `recorded_sales` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`),
  KEY `order_key` (`order_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_operational_data` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_operational_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_operational_data` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_product_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_product_lookup` (
  `order_item_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `variation_id` bigint(20) unsigned NOT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `product_qty` int(11) NOT NULL,
  `product_net_revenue` double NOT NULL DEFAULT 0,
  `product_gross_revenue` double NOT NULL DEFAULT 0,
  `coupon_amount` double NOT NULL DEFAULT 0,
  `tax_amount` double NOT NULL DEFAULT 0,
  `shipping_amount` double NOT NULL DEFAULT 0,
  `shipping_tax_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_item_id`,`order_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  KEY `customer_id` (`customer_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_product_date` (`customer_id`,`product_id`,`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_product_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_product_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_stats` (
  `order_id` bigint(20) unsigned NOT NULL,
  `parent_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_paid` datetime DEFAULT '0000-00-00 00:00:00',
  `date_completed` datetime DEFAULT '0000-00-00 00:00:00',
  `num_items_sold` int(11) NOT NULL DEFAULT 0,
  `total_sales` double NOT NULL DEFAULT 0,
  `tax_total` double NOT NULL DEFAULT 0,
  `shipping_total` double NOT NULL DEFAULT 0,
  `net_total` double NOT NULL DEFAULT 0,
  `returning_customer` tinyint(1) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `customer_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `date_created` (`date_created`),
  KEY `customer_id` (`customer_id`),
  KEY `status` (`status`),
  KEY `idx_date_paid_status_parent` (`date_paid`,`status`,`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_stats` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_stats` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_stats` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_order_tax_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_order_tax_lookup` (
  `order_id` bigint(20) unsigned NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `order_item_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `shipping_tax` double NOT NULL DEFAULT 0,
  `order_tax` double NOT NULL DEFAULT 0,
  `total_tax` double NOT NULL DEFAULT 0,
  `taxable_amount` double NOT NULL DEFAULT 0,
  PRIMARY KEY (`order_id`,`tax_rate_id`,`order_item_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `date_created` (`date_created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_order_tax_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_order_tax_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_orders` (
  `id` bigint(20) unsigned NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `tax_amount` decimal(26,8) DEFAULT NULL,
  `total_amount` decimal(26,8) DEFAULT NULL,
  `customer_id` bigint(20) unsigned DEFAULT NULL,
  `billing_email` varchar(320) DEFAULT NULL,
  `date_created_gmt` datetime DEFAULT NULL,
  `date_updated_gmt` datetime DEFAULT NULL,
  `parent_order_id` bigint(20) unsigned DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `payment_method_title` text DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `customer_note` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `date_created` (`date_created_gmt`),
  KEY `customer_id_billing_email` (`customer_id`,`billing_email`(171)),
  KEY `customer_id_status` (`customer_id`,`status`),
  KEY `billing_email` (`billing_email`(191)),
  KEY `transaction_id` (`transaction_id`(20)),
  KEY `type_status_date` (`type`,`status`,`date_created_gmt`),
  KEY `parent_order_id` (`parent_order_id`),
  KEY `date_updated` (`date_updated_gmt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_orders` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_orders` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_orders_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_orders_meta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `meta_key_value` (`meta_key`(50),`meta_value`(20)),
  KEY `order_id_meta_key_meta_value` (`order_id`,`meta_key`(100),`meta_value`(82))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_orders_meta` WRITE;
/*!40000 ALTER TABLE `wp_wc_orders_meta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_orders_meta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_product_attributes_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_attributes_lookup` (
  `product_id` bigint(20) NOT NULL,
  `product_or_parent_id` bigint(20) NOT NULL,
  `taxonomy` varchar(32) NOT NULL,
  `term_id` bigint(20) NOT NULL,
  `is_variation_attribute` tinyint(1) NOT NULL,
  `in_stock` tinyint(1) NOT NULL,
  PRIMARY KEY (`product_or_parent_id`,`term_id`,`product_id`,`taxonomy`),
  KEY `is_variation_attribute_term_id` (`is_variation_attribute`,`term_id`),
  KEY `taxonomy_term_id_in_stock_product_or_parent_id` (`taxonomy`,`term_id`,`in_stock`,`product_or_parent_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_product_attributes_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_product_attributes_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_product_download_directories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_download_directories` (
  `url_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(256) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`url_id`),
  KEY `url` (`url`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_product_download_directories` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_download_directories` DISABLE KEYS */;
INSERT INTO `wp_wc_product_download_directories` VALUES
(1,'file:///home/kartik/.local/share/o-womaniya-hostinger-preparation/site/wp-content/uploads/woocommerce_uploads/',1),
(2,'file:///wp-content/uploads/woocommerce_uploads/',1);
/*!40000 ALTER TABLE `wp_wc_product_download_directories` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_product_meta_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_product_meta_lookup` (
  `product_id` bigint(20) NOT NULL,
  `sku` varchar(100) DEFAULT '',
  `global_unique_id` varchar(100) DEFAULT '',
  `virtual` tinyint(1) DEFAULT 0,
  `downloadable` tinyint(1) DEFAULT 0,
  `min_price` decimal(19,4) DEFAULT NULL,
  `max_price` decimal(19,4) DEFAULT NULL,
  `onsale` tinyint(1) DEFAULT 0,
  `stock_quantity` double DEFAULT NULL,
  `stock_status` varchar(100) DEFAULT 'instock',
  `rating_count` bigint(20) DEFAULT 0,
  `average_rating` decimal(3,2) DEFAULT 0.00,
  `total_sales` bigint(20) DEFAULT 0,
  `tax_status` varchar(100) DEFAULT 'taxable',
  `tax_class` varchar(100) DEFAULT '',
  PRIMARY KEY (`product_id`),
  KEY `virtual` (`virtual`),
  KEY `downloadable` (`downloadable`),
  KEY `stock_status` (`stock_status`),
  KEY `stock_quantity` (`stock_quantity`),
  KEY `onsale` (`onsale`),
  KEY `min_max_price` (`min_price`,`max_price`),
  KEY `sku` (`sku`(50)),
  KEY `global_unique_id` (`global_unique_id`(50))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_product_meta_lookup` WRITE;
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` DISABLE KEYS */;
INSERT INTO `wp_wc_product_meta_lookup` VALUES
(50,'OW-SUT-2843-PURPLE','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(51,'OW-SUT-2843-WINE','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(52,'OW-SUT-MAHARANI','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(53,'OW-SUT-VANTARA-PINK','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(54,'OW-SUT-VANTARA-BEIGE','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(55,'OW-SUT-DC49','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(56,'OW-SUT-4011','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(57,'OW-SUT-1071','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(58,'OW-SUT-374','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(59,'OW-SUT-1030','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(60,'OW-SUT-DJ3B','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(61,'OW-SUT-DC46','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(62,'OW-SUT-RKC14-IVORY','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(63,'OW-SUT-RKC14-LILAC','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(64,'OW-SUT-2807','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(65,'OW-SUT-KC4','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(66,'OW-SUT-279F','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(67,'OW-SUT-344','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(68,'OW-SUT-110','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(69,'OW-SUT-SHANGAR','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(70,'OW-SUT-430','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(71,'OW-SUT-1002','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(72,'OW-SUT-193','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(73,'OW-SUT-195','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(74,'OW-SUT-1106','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(75,'OW-SUT-1104','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(76,'OW-SUT-RKC16','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(77,'OW-SUT-DT10','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable',''),
(78,'OW-SUT-Y345','',0,0,0.0000,0.0000,0,NULL,'instock',0,0.00,0,'taxable','');
/*!40000 ALTER TABLE `wp_wc_product_meta_lookup` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_rate_limits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_rate_limits` (
  `rate_limit_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `rate_limit_key` varchar(200) NOT NULL,
  `rate_limit_expiry` bigint(20) unsigned NOT NULL,
  `rate_limit_remaining` smallint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`rate_limit_id`),
  UNIQUE KEY `rate_limit_key` (`rate_limit_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_rate_limits` WRITE;
/*!40000 ALTER TABLE `wp_wc_rate_limits` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_rate_limits` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_reserved_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_reserved_stock` (
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `stock_quantity` double NOT NULL DEFAULT 0,
  `timestamp` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `expires` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`order_id`,`product_id`),
  KEY `product_id_expires` (`product_id`,`expires`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_reserved_stock` WRITE;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_reserved_stock` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_stock_notificationmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_stock_notificationmeta` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `notification_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notification_id` (`notification_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_stock_notificationmeta` WRITE;
/*!40000 ALTER TABLE `wp_wc_stock_notificationmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_stock_notificationmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_stock_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_stock_notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `date_created_gmt` datetime DEFAULT NULL,
  `date_modified_gmt` datetime DEFAULT NULL,
  `date_confirmed_gmt` datetime DEFAULT NULL,
  `date_last_attempt_gmt` datetime DEFAULT NULL,
  `date_notified_gmt` datetime DEFAULT NULL,
  `date_cancelled_gmt` datetime DEFAULT NULL,
  `cancellation_source` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_status_attempt` (`product_id`,`status`,`date_last_attempt_gmt`,`id`),
  KEY `user_lookup` (`user_id`,`product_id`,`status`),
  KEY `email_lookup` (`user_email`,`product_id`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_stock_notifications` WRITE;
/*!40000 ALTER TABLE `wp_wc_stock_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_stock_notifications` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_tax_rate_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_tax_rate_classes` (
  `tax_rate_class_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_class_id`),
  UNIQUE KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_tax_rate_classes` WRITE;
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` DISABLE KEYS */;
INSERT INTO `wp_wc_tax_rate_classes` VALUES
(1,'Reduced rate','reduced-rate'),
(2,'Zero rate','zero-rate');
/*!40000 ALTER TABLE `wp_wc_tax_rate_classes` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_wc_webhooks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wc_webhooks` (
  `webhook_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(200) NOT NULL,
  `name` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `delivery_url` text NOT NULL,
  `secret` text NOT NULL,
  `topic` varchar(200) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `api_version` smallint(4) NOT NULL,
  `failure_count` smallint(10) NOT NULL DEFAULT 0,
  `pending_delivery` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`webhook_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_wc_webhooks` WRITE;
/*!40000 ALTER TABLE `wp_wc_webhooks` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wc_webhooks` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_api_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_api_keys` (
  `key_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `permissions` varchar(10) NOT NULL,
  `consumer_key` char(64) NOT NULL,
  `consumer_secret` char(43) NOT NULL,
  `nonces` longtext DEFAULT NULL,
  `truncated_key` char(7) NOT NULL,
  `last_access` datetime DEFAULT NULL,
  PRIMARY KEY (`key_id`),
  KEY `consumer_key` (`consumer_key`),
  KEY `consumer_secret` (`consumer_secret`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_api_keys` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_api_keys` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_attribute_taxonomies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_attribute_taxonomies` (
  `attribute_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `attribute_name` varchar(200) NOT NULL,
  `attribute_label` varchar(200) DEFAULT NULL,
  `attribute_type` varchar(20) NOT NULL,
  `attribute_orderby` varchar(20) NOT NULL,
  `attribute_public` int(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`attribute_id`),
  KEY `attribute_name` (`attribute_name`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_attribute_taxonomies` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_attribute_taxonomies` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_downloadable_product_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_downloadable_product_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `download_id` varchar(36) NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `order_key` varchar(200) NOT NULL,
  `user_email` varchar(200) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `downloads_remaining` varchar(9) DEFAULT NULL,
  `access_granted` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access_expires` datetime DEFAULT NULL,
  `download_count` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`permission_id`),
  KEY `download_order_key_product` (`product_id`,`order_id`,`order_key`(16),`download_id`),
  KEY `download_order_product` (`download_id`,`order_id`,`product_id`),
  KEY `order_id` (`order_id`),
  KEY `user_order_remaining_expires` (`user_id`,`order_id`,`downloads_remaining`,`access_expires`),
  KEY `idx_user_email` (`user_email`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_downloadable_product_permissions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_downloadable_product_permissions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_log` (
  `log_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `level` smallint(4) NOT NULL,
  `source` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `context` longtext DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `level` (`level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_log` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_log` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_order_itemmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_order_itemmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `order_item_id` (`order_item_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_order_itemmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_order_itemmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_order_items` (
  `order_item_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_item_name` text NOT NULL,
  `order_item_type` varchar(200) NOT NULL DEFAULT '',
  `order_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_order_items` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_order_items` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_payment_tokenmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_payment_tokenmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `payment_token_id` bigint(20) unsigned NOT NULL,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `payment_token_id` (`payment_token_id`),
  KEY `meta_key` (`meta_key`(32))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_payment_tokenmeta` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokenmeta` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_payment_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_payment_tokens` (
  `token_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `gateway_id` varchar(200) NOT NULL,
  `token` text NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `type` varchar(200) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`token_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_payment_tokens` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_payment_tokens` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_sessions` (
  `session_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `session_key` char(32) NOT NULL,
  `session_value` longtext NOT NULL,
  `session_expiry` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`session_id`),
  UNIQUE KEY `session_key` (`session_key`),
  KEY `session_expiry` (`session_expiry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_sessions` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_sessions` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_shipping_zone_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zone_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_id` bigint(20) unsigned NOT NULL,
  `location_code` varchar(200) NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `zone_id` (`zone_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_shipping_zone_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_locations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_shipping_zone_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zone_methods` (
  `zone_id` bigint(20) unsigned NOT NULL,
  `instance_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `method_id` varchar(200) NOT NULL,
  `method_order` bigint(20) unsigned NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`instance_id`),
  KEY `zone_id` (`zone_id`),
  KEY `method_id` (`method_id`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_shipping_zone_methods` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zone_methods` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_shipping_zones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_shipping_zones` (
  `zone_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `zone_name` varchar(200) NOT NULL,
  `zone_order` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`zone_id`),
  KEY `zone_order_id` (`zone_order`,`zone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_shipping_zones` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_shipping_zones` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_tax_rate_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_tax_rate_locations` (
  `location_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `location_code` varchar(200) NOT NULL,
  `tax_rate_id` bigint(20) unsigned NOT NULL,
  `location_type` varchar(40) NOT NULL,
  PRIMARY KEY (`location_id`),
  KEY `tax_rate_id` (`tax_rate_id`),
  KEY `location_type_code` (`location_type`(10),`location_code`(20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_tax_rate_locations` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rate_locations` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `wp_woocommerce_tax_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_woocommerce_tax_rates` (
  `tax_rate_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tax_rate_country` varchar(2) NOT NULL DEFAULT '',
  `tax_rate_state` varchar(200) NOT NULL DEFAULT '',
  `tax_rate` varchar(8) NOT NULL DEFAULT '',
  `tax_rate_name` varchar(200) NOT NULL DEFAULT '',
  `tax_rate_priority` bigint(20) unsigned NOT NULL,
  `tax_rate_compound` int(1) NOT NULL DEFAULT 0,
  `tax_rate_shipping` int(1) NOT NULL DEFAULT 1,
  `tax_rate_order` bigint(20) unsigned NOT NULL,
  `tax_rate_class` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`tax_rate_id`),
  KEY `tax_rate_country` (`tax_rate_country`),
  KEY `tax_rate_state` (`tax_rate_state`(2)),
  KEY `tax_rate_class` (`tax_rate_class`(10)),
  KEY `tax_rate_priority` (`tax_rate_priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `wp_woocommerce_tax_rates` WRITE;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_woocommerce_tax_rates` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

