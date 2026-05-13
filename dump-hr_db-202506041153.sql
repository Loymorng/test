/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: hr_db
-- ------------------------------------------------------
-- Server version	11.6.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `absences`
--

DROP TABLE IF EXISTS `absences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `absences` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(10) unsigned NOT NULL,
  `absence_date` date DEFAULT NULL,
  `reason` varchar(300) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `absences`
--

LOCK TABLES `absences` WRITE;
/*!40000 ALTER TABLE `absences` DISABLE KEYS */;
/*!40000 ALTER TABLE `absences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `account_number` varchar(1000) DEFAULT NULL,
  `trx_id` binary(16) DEFAULT NULL,
  `balance` decimal(16,2) DEFAULT 0.00,
  `last_balance_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `currency_code` varchar(10) NOT NULL DEFAULT 'KHR',
  `account_type` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `account_name` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES
(1,NULL,'1',NULL,915000.00,'2025-02-18 04:22:53','KHR','Payroll','2025-02-02 11:14:30','2025-02-02 11:14:30','2025-02-02 11:14:30','2025-02-02 11:14:30',NULL,NULL,NULL,NULL,1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(29,1,'LC100015-P',NULL,28567500.00,'2025-02-18 04:22:52','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(30,2,'LC100016-P',NULL,9250000.00,'2025-02-18 04:22:53','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(31,3,'LC100017-P',NULL,7691666.67,'2025-02-18 04:22:53','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(32,4,'LC100018-P',NULL,4500000.00,'2025-02-15 10:02:00','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(33,5,'LC100019-P',NULL,3660000.00,'2025-02-15 10:02:00','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(34,6,'LC100020-P',NULL,638333.33,'2025-02-15 10:02:00','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(35,7,'LC100021-P',NULL,3159000.00,'2025-02-15 10:02:00','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(36,8,'LC100022-P',NULL,0.00,'2025-01-30 16:34:27','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(37,9,'LC100023-P',NULL,0.00,'2025-01-30 16:34:27','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(38,10,'LC100024-P',NULL,2000000.00,'2025-02-15 10:10:22','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(39,11,'LC100025-P',NULL,0.00,'2025-01-30 16:34:27','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(40,12,'LC100026-P',NULL,0.00,'2025-01-30 16:34:27','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(41,13,'LC100027-P',NULL,0.00,'2025-01-30 16:34:27','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(42,16,'LC100029-P',NULL,0.00,'2025-01-30 16:34:27','KHR','Payroll','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27','2025-01-30 16:34:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(43,1,'LC100015-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(44,2,'LC100016-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(45,3,'LC100017-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(46,4,'LC100018-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(47,5,'LC100019-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(48,6,'LC100020-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(49,7,'LC100021-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(50,8,'LC100022-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(51,9,'LC100023-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(52,10,'LC100024-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(53,11,'LC100025-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(54,12,'LC100026-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(55,13,'LC100027-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(56,16,'LC100029-W',NULL,0.00,'2025-01-30 16:43:47','KHR','Wallet','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47','2025-01-30 16:43:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL);
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `action`
--

DROP TABLE IF EXISTS `action`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `action` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `action`
--

LOCK TABLES `action` WRITE;
/*!40000 ALTER TABLE `action` DISABLE KEYS */;
INSERT INTO `action` VALUES
(1,'Pending','p÷’çIH4’Øƒ8Ìwá'),
(2,'Approved','p÷’çIH4’Øƒ8Ìwá'),
(3,'Reject','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `action` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attendances`
--

DROP TABLE IF EXISTS `attendances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendances` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(10) unsigned NOT NULL,
  `check_in_time` time DEFAULT '08:00:00',
  `check_out_time` time DEFAULT '17:00:00',
  `attendance_date` date DEFAULT NULL,
  `status_id` enum('Present','Absent','Late','On Leave') NOT NULL DEFAULT 'Present',
  `remark` varchar(250) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendances`
--

LOCK TABLES `attendances` WRITE;
/*!40000 ALTER TABLE `attendances` DISABLE KEYS */;
INSERT INTO `attendances` VALUES
(1,2,'08:00:00','17:00:00','2024-10-14','Present','Headache','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-12 05:50:36','2024-10-12 08:50:04','2024-10-12 05:50:36','2024-10-12 05:50:36',1,1,'Admin','Admin'),
(2,3,'00:00:00','00:00:00','2024-10-14','Present','Headache','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-12 05:52:04','2024-10-12 08:52:33','2024-10-12 05:52:04','2024-10-12 05:52:04',1,1,'Admin','Admin'),
(3,1,'00:00:00','00:00:00','2024-10-14','Present','Headache','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-12 05:53:04','2024-10-12 05:53:04','2024-10-12 05:53:04','2024-10-12 05:53:04',1,1,'Admin','Admin'),
(4,1,'00:00:00','00:00:00','2024-10-16','Present','Headache','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-12 07:05:33','2024-10-12 07:05:33','2024-10-12 07:05:33','2024-10-12 07:05:33',1,1,'Admin','Admin'),
(5,1,'00:00:00','00:00:00','2024-10-16','Present','Headache','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-12 07:06:13','2024-10-12 07:06:13','2024-10-12 07:06:13','2024-10-12 07:06:13',1,1,'Admin','Admin'),
(6,1,'08:00:00','17:00:00','2024-10-14','Present','Headache','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-12 07:38:05','2024-10-12 07:38:05','2024-10-12 07:38:05','2024-10-12 07:38:05',1,1,'Admin','Admin'),
(7,1,'08:00:00','17:00:00','2024-10-14','Present','Headache','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-12 08:49:50','2024-10-12 08:49:50','2024-10-12 08:49:50','2024-10-12 08:49:50',1,1,'Admin','Admin'),
(8,4,'00:00:00','00:00:00','2024-10-14','Present','Headache','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-12 08:54:53','2024-10-12 08:54:53','2024-10-12 08:54:53','2024-10-12 08:54:53',1,1,'Admin','Admin');
/*!40000 ALTER TABLE `attendances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `benefit_categories`
--

DROP TABLE IF EXISTS `benefit_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `benefit_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `benefit_categories`
--

LOCK TABLES `benefit_categories` WRITE;
/*!40000 ALTER TABLE `benefit_categories` DISABLE KEYS */;
INSERT INTO `benefit_categories` VALUES
(1,'Bonus','p÷’çIH4’Øƒ8Ìwá'),
(2,'Seniority','p÷’çIH4’Øƒ8Ìwá'),
(3,'Life Insurance','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `benefit_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `benefit_category`
--

DROP TABLE IF EXISTS `benefit_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `benefit_category` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `benefit_category`
--

LOCK TABLES `benefit_category` WRITE;
/*!40000 ALTER TABLE `benefit_category` DISABLE KEYS */;
INSERT INTO `benefit_category` VALUES
(1,'Bonus','p÷’çIH4’Øƒ8Ìwá'),
(2,'Seniority','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `benefit_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `benefit_disburse_policies`
--

DROP TABLE IF EXISTS `benefit_disburse_policies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `benefit_disburse_policies` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `benefit_id` int(11) NOT NULL,
  `target_month` int(11) DEFAULT NULL,
  `target_year` int(11) DEFAULT NULL,
  `withdraw_rate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `benefit_disburse_policies`
--

LOCK TABLES `benefit_disburse_policies` WRITE;
/*!40000 ALTER TABLE `benefit_disburse_policies` DISABLE KEYS */;
INSERT INTO `benefit_disburse_policies` VALUES
(1,1,12,2024,50.00,'2024-12-06 09:14:27','2024-12-09 06:02:44','2024-12-06 09:14:27','2024-12-06 09:14:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,2,12,2024,100.00,'2024-12-06 09:14:47','2024-12-09 06:13:56','2024-12-06 09:14:47','2024-12-06 09:14:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(7,3,1,2025,100.00,'2024-12-07 05:34:04','2024-12-07 06:21:59','2024-12-07 05:34:04','2024-12-07 05:34:04',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `benefit_disburse_policies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `benefit_disbursements`
--

DROP TABLE IF EXISTS `benefit_disbursements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `benefit_disbursements` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `benefit_id` int(11) NOT NULL,
  `target_month` int(11) DEFAULT NULL,
  `target_year` int(11) DEFAULT NULL,
  `withdraw_rate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `benefit_disbursements`
--

LOCK TABLES `benefit_disbursements` WRITE;
/*!40000 ALTER TABLE `benefit_disbursements` DISABLE KEYS */;
INSERT INTO `benefit_disbursements` VALUES
(1,1,1,12,2024,70.00,'2024-12-05 07:43:37','2024-12-05 07:43:37','2024-12-05 07:43:37','2024-12-05 07:43:37',NULL,NULL,NULL,NULL,NULL,'');
/*!40000 ALTER TABLE `benefit_disbursements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `benefits`
--

DROP TABLE IF EXISTS `benefits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `benefits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `type_id` int(11) DEFAULT NULL COMMENT '1.remuneration\r\n2.fringe',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `benefits`
--

LOCK TABLES `benefits` WRITE;
/*!40000 ALTER TABLE `benefits` DISABLE KEYS */;
INSERT INTO `benefits` VALUES
(1,'Bonus',NULL,'2024-12-07 04:03:37','2024-12-07 06:37:44','2024-12-07 04:03:37','2024-12-07 04:03:37',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,'Seniority',NULL,'2024-12-07 04:07:24','2024-12-07 04:07:24','2024-12-07 04:07:24','2024-12-07 04:07:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,'Life Insurance',NULL,'2024-12-07 04:07:43','2024-12-07 04:07:43','2024-12-07 04:07:43','2024-12-07 04:07:43',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,'Other',NULL,'2024-12-07 06:06:57','2024-12-07 06:32:23','2024-12-07 06:06:57','2024-12-07 06:06:57',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `benefits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `branch_changes`
--

DROP TABLE IF EXISTS `branch_changes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `branch_changes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `from_branch_id` int(11) DEFAULT NULL,
  `to_branch_id` int(11) DEFAULT NULL,
  `remarks` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branch_changes`
--

LOCK TABLES `branch_changes` WRITE;
/*!40000 ALTER TABLE `branch_changes` DISABLE KEYS */;
/*!40000 ALTER TABLE `branch_changes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `branch_leaders`
--

DROP TABLE IF EXISTS `branch_leaders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `branch_leaders` (
  `branch_id` int(11) DEFAULT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `pos_rank` int(11) DEFAULT NULL,
  `start_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_user` varchar(150) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branch_leaders`
--

LOCK TABLES `branch_leaders` WRITE;
/*!40000 ALTER TABLE `branch_leaders` DISABLE KEYS */;
/*!40000 ALTER TABLE `branch_leaders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `check_point_categories`
--

DROP TABLE IF EXISTS `check_point_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `check_point_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `check_point_categories`
--

LOCK TABLES `check_point_categories` WRITE;
/*!40000 ALTER TABLE `check_point_categories` DISABLE KEYS */;
INSERT INTO `check_point_categories` VALUES
(1,'á”áŸá¡á¶á’á·á€á¶áš','2024-12-10 06:53:31','2024-12-10 06:53:31','2024-12-10 06:53:31','2024-12-10 06:53:31',NULL,NULL,NULL,NULL,NULL,''),
(2,'á“á¶á™á€áŸá¶áá¶/ááŸ’á“á¶á€áŸ‹á‚áŸ’ášá”áŸ‹á‚áŸ’ášá„á•áŸ’á‘á¶á›áŸ‹','2024-12-10 06:53:31','2024-12-10 06:53:31','2024-12-10 06:53:31','2024-12-10 06:53:31',NULL,NULL,NULL,NULL,NULL,''),
(3,'á˜á“áŸ’ášáŸ’áá¸á’á“á’á¶á“á˜á“á»áŸáŸ’áŸ','2024-12-10 06:54:34','2024-12-10 06:54:34','2024-12-10 06:54:34','2024-12-10 06:54:34',NULL,NULL,NULL,NULL,NULL,''),
(4,'á™áŸ„á”á›áŸ‹á•áŸ’áŸáŸá„á‘áŸ€ááŸ–','2024-12-10 06:54:34','2024-12-10 06:54:34','2024-12-10 06:54:34','2024-12-10 06:54:34',NULL,NULL,NULL,NULL,NULL,'');
/*!40000 ALTER TABLE `check_point_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `check_points`
--

DROP TABLE IF EXISTS `check_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `check_points` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(350) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `category_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `check_points`
--

LOCK TABLES `check_points` WRITE;
/*!40000 ALTER TABLE `check_points` DISABLE KEYS */;
INSERT INTO `check_points` VALUES
(1,'á˜á½á€áŸá»áœááŸ’áá·á—á¶á–','2024-12-16 03:41:30','2024-12-16 03:41:30','2024-12-16 03:41:30','2024-12-16 03:41:30',NULL,NULL,NULL,NULL,NULL,0,NULL),
(2,'áŸáŸ€áœá—áŸ…á€ááŸ‹ááŸ’ášá¶','2024-12-16 03:41:43','2024-12-16 03:41:43','2024-12-16 03:41:43','2024-12-16 03:41:43',NULL,NULL,NULL,NULL,NULL,0,NULL),
(3,'ID Card','2024-12-16 03:41:52','2024-12-16 03:41:52','2024-12-16 03:41:52','2024-12-16 03:41:52',NULL,NULL,NULL,NULL,NULL,0,NULL),
(4,'á¢á¶áœá™áºá','2024-12-16 03:42:03','2024-12-16 03:42:03','2024-12-16 03:42:03','2024-12-16 03:42:03',NULL,NULL,NULL,NULL,NULL,0,NULL),
(5,'á¢á¶áœá€áŸ’ášáŸ…','2024-12-16 03:42:13','2024-12-16 03:42:13','2024-12-16 03:42:13','2024-12-16 03:42:13',NULL,NULL,NULL,NULL,NULL,0,NULL),
(6,'ááŸ’ášá¶áˆáŸ’á˜áŸ„áŸ‡','2024-12-16 03:42:25','2024-12-16 03:42:25','2024-12-16 03:42:25','2024-12-16 03:42:25',NULL,NULL,NULL,NULL,NULL,0,NULL),
(7,'á”áŸ’ášá‚á›áŸ‹áŸáŸŠá¸á˜á€á¶á','2024-12-16 03:42:35','2024-12-16 03:42:35','2024-12-16 03:42:35','2024-12-16 03:42:35',NULL,NULL,NULL,NULL,NULL,0,NULL),
(8,'á¯á€áŸá¶ášá€á˜áŸ’á…á¸','2024-12-16 03:42:44','2024-12-16 03:42:44','2024-12-16 03:42:44','2024-12-16 03:42:44',NULL,NULL,NULL,NULL,NULL,0,NULL),
(9,'á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–','2024-12-16 03:42:58','2024-12-16 03:42:58','2024-12-16 03:42:58','2024-12-16 03:42:58',NULL,NULL,NULL,NULL,NULL,0,NULL),
(10,'á€á¶áá¶á”','2024-12-16 03:43:08','2024-12-16 03:43:08','2024-12-16 03:43:08','2024-12-16 03:43:08',NULL,NULL,NULL,NULL,NULL,0,NULL),
(11,'ááŸ’ášá¶á€áŸ’ášá»á˜á áŸŠá»á“','2024-12-16 03:44:34','2024-12-16 03:44:34','2024-12-16 03:44:34','2024-12-16 03:44:34',NULL,NULL,NULL,NULL,NULL,0,NULL),
(12,'ášá”á¶á™á€á¶ášááŸá•áŸ’á‘áŸášá€á¶ášá„á¶ášá…á»á„á€áŸ’ášáŸ„á™','2024-12-16 03:44:45','2024-12-16 03:44:45','2024-12-16 03:44:45','2024-12-16 03:44:45',NULL,NULL,NULL,NULL,NULL,0,NULL),
(13,'á€á¼á“áŸáŸ„áŠáŸ‚á›á‡áŸ†á–á¶á€áŸ‹áŸ– á€á¶ášá·á™á¶á›áŸá™, á‘á¼áŠáŸ‚á€ ,á‘á¼áŠá¶á€áŸ‹á¯á€áŸá¶áš áŸ”á›áŸ”','2024-12-16 03:45:29','2024-12-16 03:45:29','2024-12-16 03:45:29','2024-12-16 03:45:29',NULL,NULL,NULL,NULL,NULL,0,NULL),
(14,'á€á»áŸ†á–áŸ’á™á¼á‘áŸáš Laptop','2024-12-16 03:45:39','2024-12-16 03:45:39','2024-12-16 03:45:39','2024-12-16 03:45:39',NULL,NULL,NULL,NULL,NULL,0,NULL),
(15,'á€á¶ášá‘á¼á‘á¶ááŸ‹á”áŸ’ášá¶á€áŸ‹á€á˜áŸ’á…á¸','2024-12-16 03:45:48','2024-12-16 03:45:48','2024-12-16 03:45:48','2024-12-16 03:45:48',NULL,NULL,NULL,NULL,NULL,0,NULL),
(16,'á€á¶ášá•á¶á€á–á·á“áŸá™á›á¾á€á·á…áŸ’á…áŸá“áŸ’á™á¶á€á¶ášá„á¶áš','2024-12-16 03:46:02','2024-12-16 03:46:02','2024-12-16 03:46:02','2024-12-16 03:46:02',NULL,NULL,NULL,NULL,NULL,0,NULL),
(17,'á”áŸ’ášá¶á€áŸ‹áŸáŸ†áá„á›á¾á€á¶ášá€áŸá„á”á“áŸ’á›áŸ†','2024-12-16 03:46:12','2024-12-16 03:46:12','2024-12-16 03:46:12','2024-12-16 03:46:12',NULL,NULL,NULL,NULL,NULL,0,NULL),
(18,'á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–','2024-12-16 03:46:22','2024-12-16 03:46:22','2024-12-16 03:46:22','2024-12-16 03:46:22',NULL,NULL,NULL,NULL,NULL,0,NULL),
(19,'á‚áá“á¸á¢áŸŠá¸á˜áŸ‚á›ááŸ’ášá¼áœá”á¶á“áŠá€á…áŸá‰','2024-12-16 03:46:37','2024-12-16 03:46:37','2024-12-16 03:46:37','2024-12-16 03:46:37',NULL,NULL,NULL,NULL,NULL,0,NULL),
(20,'á€á¶ášá›á»á”á…áŸ„á›á’á¶á“á¶ášáŸ‰á¶á”áŸ‹ášá„ á“á·á„á€á¶á','2024-12-16 03:46:46','2024-12-16 03:46:46','2024-12-16 03:46:46','2024-12-16 03:46:46',NULL,NULL,NULL,NULL,NULL,0,NULL),
(21,'á€á¶ášáˆá”áŸ‹áŸá˜áŸ’ášá¶á€á”áŸ’ášá…á¶áŸ†á†áŸ’á“á¶áŸ† áŸá›áŸ‹ á¬á‡áŸ†á–á¶á€áŸ‹','2024-12-16 03:46:58','2024-12-16 03:46:58','2024-12-16 03:46:58','2024-12-16 03:46:58',NULL,NULL,NULL,NULL,NULL,0,NULL),
(22,'á”áŸ’ášá¶á€áŸ‹áŸáŸ„á’á“á“á·áœááŸ’áá“áŸáŸ£%','2024-12-16 03:47:08','2024-12-16 03:47:08','2024-12-16 03:47:08','2024-12-16 03:47:08',NULL,NULL,NULL,NULL,NULL,0,NULL),
(23,'á”áŸ’ášá¶á€áŸ‹áŸáŸ„á’á“á“á·áœááŸ’áá“áŸáŸ¥%','2024-12-16 03:47:17','2024-12-16 03:47:17','2024-12-16 03:47:17','2024-12-16 03:47:17',NULL,NULL,NULL,NULL,NULL,0,NULL),
(24,'á”áŸ’ášá¶á€áŸ‹á”áŸ€áœááŸ’áŸ á…áŸ†á“á½á“ááŸ’á„áŸƒá€á¶ášá„á¶áš','2024-12-16 03:47:27','2024-12-16 03:47:27','2024-12-16 03:47:27','2024-12-16 03:47:27',NULL,NULL,NULL,NULL,NULL,0,NULL),
(25,'á”áŸ’ášá¶á€áŸ‹á‡á½á›á˜áŸ‰á¼áá¼','2024-12-16 03:47:35','2024-12-16 03:47:35','2024-12-16 03:47:35','2024-12-16 03:47:35',NULL,NULL,NULL,NULL,NULL,0,NULL),
(26,'á”áŸ’ášá¶á€áŸ‹á›á¾á€á‘á¹á€á…á·ááŸ’á','2024-12-16 03:47:44','2024-12-16 03:47:44','2024-12-16 03:47:44','2024-12-16 03:47:44',NULL,NULL,NULL,NULL,NULL,0,NULL),
(27,'á‡á¶á”áŸ‹á€á·á…áŸ’á…áŸá“áŸ’á™á¶áœá‚áŸ’á‚á”ááŸ’áá»áŸ‡á”ááŸ’áá¶á›','2024-12-16 03:47:53','2024-12-16 03:47:53','2024-12-16 03:47:53','2024-12-16 03:47:53',NULL,NULL,NULL,NULL,NULL,0,NULL),
(28,'á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–','2024-12-16 03:48:02','2024-12-16 03:48:02','2024-12-16 03:48:02','2024-12-16 03:48:02',NULL,NULL,NULL,NULL,NULL,0,NULL),
(29,'Asad','2025-01-18 10:23:37','2025-01-18 10:23:37','2025-01-18 10:23:37','2025-01-18 10:23:37',NULL,NULL,NULL,NULL,NULL,0,1),
(30,'asdsadsad','2025-01-18 10:23:42','2025-01-18 10:23:42','2025-01-18 10:23:42','2025-01-18 10:23:42',NULL,NULL,NULL,NULL,NULL,0,1),
(31,'sadsadsad','2025-01-18 10:23:47','2025-01-18 10:23:47','2025-01-18 10:23:47','2025-01-18 10:23:47',NULL,NULL,NULL,NULL,NULL,0,3),
(32,'sdsaddsd','2025-01-18 10:23:54','2025-01-18 10:23:54','2025-01-18 10:23:54','2025-01-18 10:23:54',NULL,NULL,NULL,NULL,NULL,0,3),
(33,'asdsadsadsd','2025-01-18 10:23:59','2025-01-18 10:23:59','2025-01-18 10:23:59','2025-01-18 10:23:59',NULL,NULL,NULL,NULL,NULL,0,3);
/*!40000 ALTER TABLE `check_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currencies`
--

DROP TABLE IF EXISTS `currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `currencies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `code` varchar(10) NOT NULL,
  `name` varchar(50) NOT NULL,
  `symbol` varchar(5) NOT NULL,
  `symbol_after` tinyint(4) NOT NULL DEFAULT 0,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_date` time DEFAULT NULL,
  `decimal_points` int(11) DEFAULT 2,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `thousand_separator` varchar(3) DEFAULT ',',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currencies`
--

LOCK TABLES `currencies` WRITE;
/*!40000 ALTER TABLE `currencies` DISABLE KEYS */;
INSERT INTO `currencies` VALUES
(1,1,'USD','American Dollar','$',0,'2024-07-27 07:21:32.826556','Samsethy',1,NULL,NULL,NULL,2,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',','),
(2,1,'KHR','Khmer Riel','áŸ›',0,'2024-07-27 07:21:32.826556','Samsethy',1,NULL,NULL,NULL,2,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',',');
/*!40000 ALTER TABLE `currencies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `shortcut` varchar(10) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `inactive` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES
(1,'None','None','None','2024-12-05 05:11:01','2024-12-05 05:11:01','2024-12-05 05:11:01','2024-12-05 05:11:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(2,'Human Resources','HR','Handles recruitment employee relations and organizational development','2024-12-05 06:22:54','2024-12-28 11:00:29','2024-12-05 06:22:54','2024-12-05 06:22:54',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(3,'Finance','FIN','Manages the companyâ€™s finances budgets and investments','2024-12-05 06:23:16','2024-12-05 06:23:16','2024-12-05 06:23:16','2024-12-05 06:23:16',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(4,'Information Technology','IT','Oversees the technology infrastructure and systems','2024-12-05 06:23:33','2024-12-05 06:23:33','2024-12-05 06:23:33','2024-12-05 06:23:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(5,'Marketing','MKT','Focuses on promoting and branding the companyâ€™s products','2024-12-05 06:23:47','2024-12-05 06:23:47','2024-12-05 06:23:47','2024-12-05 06:23:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(6,'Operations','OPS','Handles daytoday operations to ensure efficiency','2024-12-05 06:24:01','2024-12-05 06:24:01','2024-12-05 06:24:01','2024-12-05 06:24:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(7,'Sales','SLS','Drives revenue through customer acquisition and retention','2024-12-05 06:24:21','2024-12-05 06:24:21','2024-12-05 06:24:21','2024-12-05 06:24:21',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(8,'Security','SE',NULL,'2024-12-06 05:21:26','2024-12-06 05:24:23','2024-12-06 05:21:26','2024-12-06 05:21:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(9,'Environment','ENV',NULL,'2024-12-06 05:21:33','2024-12-06 05:25:32','2024-12-06 05:21:33','2024-12-06 05:21:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',0),
(10,'asdf','asdf','asdfg','2024-12-13 09:28:26','2024-12-13 09:28:26','2024-12-13 09:28:26','2024-12-13 09:28:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1);
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_types`
--

DROP TABLE IF EXISTS `document_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_types`
--

LOCK TABLES `document_types` WRITE;
/*!40000 ALTER TABLE `document_types` DISABLE KEYS */;
INSERT INTO `document_types` VALUES
(1,'Other','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45',NULL,NULL,NULL,NULL,NULL,NULL),
(2,'ID Card','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45',NULL,NULL,NULL,NULL,NULL,NULL),
(3,'Passport','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45',NULL,NULL,NULL,NULL,NULL,NULL),
(4,'CV','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45',NULL,NULL,NULL,NULL,NULL,NULL),
(5,'Contract','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45','2025-02-22 09:57:45',NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `document_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `edu_levels`
--

DROP TABLE IF EXISTS `edu_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `edu_levels` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `edu_levels`
--

LOCK TABLES `edu_levels` WRITE;
/*!40000 ALTER TABLE `edu_levels` DISABLE KEYS */;
INSERT INTO `edu_levels` VALUES
(1,'High School',NULL,1,'2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21',NULL,NULL,NULL,NULL),
(2,'Associate Degree',NULL,1,'2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21',NULL,NULL,NULL,NULL),
(3,'Bachelorâ€™s Degree',NULL,1,'2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21',NULL,NULL,NULL,NULL),
(4,'Masterâ€™s Degree',NULL,NULL,'2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21',NULL,NULL,NULL,NULL),
(5,'Doctorate',NULL,NULL,'2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21','2024-10-18 10:06:21',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `edu_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_attendances`
--

DROP TABLE IF EXISTS `emp_attendances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_attendances` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(10) unsigned NOT NULL,
  `scan_time` varchar(50) DEFAULT NULL,
  `scan_action` varchar(30) DEFAULT NULL,
  `attendance_date` date DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `action_type` varchar(35) DEFAULT NULL,
  `session` varchar(10) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `work_shift_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_attendances`
--

LOCK TABLES `emp_attendances` WRITE;
/*!40000 ALTER TABLE `emp_attendances` DISABLE KEYS */;
INSERT INTO `emp_attendances` VALUES
(1,16,'08:00:00','Checkin','2024-11-29','Present','Checkin',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 04:11:53','2024-11-29 04:11:53','2024-11-29 04:11:53','2024-11-29 04:11:53',1,1,'Admin','Admin',1),
(2,15,'08:20:00','Checkin','2024-11-29','Late','Checkin',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 04:13:04','2024-11-29 04:13:04','2024-11-29 04:13:04','2024-11-29 04:13:04',1,1,'Admin','Admin',1),
(3,14,'08:00:00','Checkin','2024-11-30','attendance for employee','Checkin',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-30 05:18:45','2024-11-30 05:18:45','2024-11-30 05:18:45','2024-11-30 05:18:45',1,1,'Admin','Admin',1),
(4,14,'12:00:00','Checkout','2024-11-30','attendance for employee','Checkout',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-30 07:52:42','2024-11-30 07:52:42','2024-11-30 07:52:42','2024-11-30 07:52:42',1,1,'Admin','Admin',1),
(5,14,'13:00:00','Checkin','2024-11-01','attendance for employee','Checkin',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-30 09:34:07','2024-11-30 09:34:07','2024-11-30 09:34:07','2024-11-30 09:34:07',1,1,'Admin','Admin',1),
(6,6,'08:00:00','Check In','2024-12-02','attendance for employee','Check In',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-02 02:05:38','2024-12-02 02:05:38','2024-12-02 02:05:38','2024-12-02 02:05:38',1,1,'Admin','Admin',1),
(7,6,'12:00:00','Check Out','2024-12-02','attendance for employee','Check Out',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-02 02:06:30','2024-12-02 02:06:30','2024-12-02 02:06:30','2024-12-02 02:06:30',1,1,'Admin','Admin',1),
(8,6,'13:00:00','Check In','2024-12-02','attendance for employee','Check In',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-02 02:06:46','2024-12-02 02:06:46','2024-12-02 02:06:46','2024-12-02 02:06:46',1,1,'Admin','Admin',1),
(9,6,'17:00:00','Check Out','2024-12-02','attendance for employee','Check Out',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-02 02:07:01','2024-12-02 02:07:01','2024-12-02 02:07:01','2024-12-02 02:07:01',1,1,'Admin','Admin',1),
(10,16,'05:00:00','Check Out','2024-12-02','attendance for employee','Check Out',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-02 02:18:42','2024-12-02 02:18:42','2024-12-02 02:18:42','2024-12-02 02:18:42',1,1,'Admin','Admin',1),
(11,1,'00:00:00',NULL,'2024-12-11',NULL,'Check In',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-11 01:54:14','2024-12-11 01:54:14','2024-12-11 01:54:14','2024-12-11 01:54:14',1,1,'Admin','Admin',1),
(12,1,'00:00:00','asdfgh','2024-12-13','sdfgh','Check In',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-13 08:57:00','2024-12-13 08:57:00','2024-12-13 08:57:00','2024-12-13 08:57:00',1,1,'Admin','Admin',1);
/*!40000 ALTER TABLE `emp_attendances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_benefits`
--

DROP TABLE IF EXISTS `emp_benefits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_benefits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `benefit_id` int(11) DEFAULT NULL,
  `tax_option_id` int(11) DEFAULT NULL COMMENT '1.taxible\r\n2.none tax\r\n3.flat rate',
  `flat_tax_rate` decimal(10,0) DEFAULT 0,
  `effective_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `amount` decimal(10,2) DEFAULT 0.00,
  `balance` decimal(10,2) DEFAULT 0.00,
  `remarks` varchar(250) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `last_disburse_id` binary(16) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_benefits`
--

LOCK TABLES `emp_benefits` WRITE;
/*!40000 ALTER TABLE `emp_benefits` DISABLE KEYS */;
INSERT INTO `emp_benefits` VALUES
(2,2,1,2,0,'0000-00-00 00:00:00',100000.00,0.00,NULL,'2024-12-05 07:40:13','2024-12-06 02:13:17','2024-12-05 07:40:13','2024-12-06 02:13:17',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(3,7,1,3,20,'0000-00-00 00:00:00',100000.00,0.00,NULL,'2024-12-05 07:40:20','2024-12-06 04:55:48','2024-12-05 07:40:20','2024-12-06 04:55:48',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(4,1,2,1,0,'2025-06-02 17:00:00',200000.00,0.00,NULL,'2024-12-07 03:39:59','2025-06-03 03:44:07','2024-12-07 03:39:59','2025-06-03 03:44:07',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR',NULL);
/*!40000 ALTER TABLE `emp_benefits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_bonuses`
--

DROP TABLE IF EXISTS `emp_bonuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_bonuses` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `benefit_id` int(11) NOT NULL,
  `bonus_type` varchar(50) DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_bonuses`
--

LOCK TABLES `emp_bonuses` WRITE;
/*!40000 ALTER TABLE `emp_bonuses` DISABLE KEYS */;
INSERT INTO `emp_bonuses` VALUES
(1,1,NULL,'Bonus of November 2024','2024-10-29 08:55:33','2024-11-29 03:37:51','2024-10-29 08:55:33','2024-11-29 03:37:51',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,4,NULL,'Bonus of November','2024-10-29 09:07:00','2024-11-29 03:44:11','2024-10-29 09:07:00','2024-11-29 03:44:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,6,NULL,'Bonus of November 2024','2024-11-27 10:13:53','2024-11-27 10:13:53','2024-11-27 10:13:53','2024-11-27 10:13:53',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,7,NULL,'Bonus Of November 2024','2024-11-28 06:05:49','2024-11-28 06:05:49','2024-11-28 06:05:49','2024-11-28 06:05:49',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_bonuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_branches`
--

DROP TABLE IF EXISTS `emp_branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_branches` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `promo_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `effective_date` date NOT NULL,
  `remarks` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `to_branch_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_branches`
--

LOCK TABLES `emp_branches` WRITE;
/*!40000 ALTER TABLE `emp_branches` DISABLE KEYS */;
INSERT INTO `emp_branches` VALUES
(1,10,28,2,'2024-11-30',NULL,'2024-11-29 03:47:54','2024-11-29 03:47:54','2024-11-29 03:47:54','2024-11-29 03:47:54',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',NULL),
(2,13,33,2,'2025-01-01','move to other branch','2024-12-13 03:34:07','2024-12-13 03:34:07','2024-12-13 03:34:07','2024-12-13 03:34:07',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',NULL),
(3,16,41,1,'2025-02-08','dsfdsfdsf','2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',2),
(4,13,45,1,'2025-02-08','dsfdsfdsf','2025-02-08 08:07:23','2025-02-08 08:07:23','2025-02-08 08:07:23','2025-02-08 08:07:23',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1),
(5,16,46,1,'2025-02-08',NULL,'2025-02-08 08:08:34','2025-02-08 08:08:34','2025-02-08 08:08:34','2025-02-08 08:08:34',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1),
(6,16,47,1,'2025-02-08','sdfdsfsd','2025-02-08 08:10:35','2025-02-08 08:10:35','2025-02-08 08:10:35','2025-02-08 08:10:35',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',2),
(7,16,48,1,'2025-02-08','sdfdsfsd','2025-02-08 08:10:36','2025-02-08 08:10:36','2025-02-08 08:10:36','2025-02-08 08:10:36',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',2),
(8,16,49,1,'2025-02-08','sdfdsfsd','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',2),
(9,16,50,1,'2025-02-08','fdsfdsf','2025-02-08 08:20:47','2025-02-08 08:20:47','2025-02-08 08:20:47','2025-02-08 08:20:47',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1),
(10,16,51,1,'2025-02-08','fdsfdsf','2025-02-08 08:20:54','2025-02-08 08:20:54','2025-02-08 08:20:54','2025-02-08 08:20:54',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1),
(11,16,52,1,'2025-02-08','fdsfdsf','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1);
/*!40000 ALTER TABLE `emp_branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_documents`
--

DROP TABLE IF EXISTS `emp_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_documents` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `description` varchar(150) DEFAULT NULL,
  `document_type_id` int(11) DEFAULT NULL,
  `file_name` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_documents`
--

LOCK TABLES `emp_documents` WRITE;
/*!40000 ALTER TABLE `emp_documents` DISABLE KEYS */;
INSERT INTO `emp_documents` VALUES
(1,13,'Payroll',NULL,'0_675aa32a02751_20241212_031238.pdf','2024-12-12 08:47:38','2024-12-12 08:47:38','2024-12-12 08:47:38','2024-12-12 08:47:38',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,13,'Picture',NULL,'0_675aa38310e86_20241212_031207.jpg','2024-12-12 08:49:07','2024-12-12 08:49:07','2024-12-12 08:49:07','2024-12-12 08:49:07',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,13,'Sok San',NULL,'0_675b949270111_20241213_081238.pdf','2024-12-13 01:57:38','2024-12-13 01:57:38','2024-12-13 01:57:38','2024-12-13 01:57:38',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,16,'Sok San',NULL,'0_675ce1df086bf_20241214_081243.xlsx','2024-12-14 01:39:43','2024-12-14 01:39:43','2024-12-14 01:39:43','2024-12-14 01:39:43',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_educations`
--

DROP TABLE IF EXISTS `emp_educations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_educations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `period` varchar(50) DEFAULT NULL,
  `start_year` int(11) DEFAULT NULL,
  `finish_year` int(11) DEFAULT NULL,
  `major` varchar(150) DEFAULT NULL,
  `diploma` varchar(150) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `edu_level_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_educations`
--

LOCK TABLES `emp_educations` WRITE;
/*!40000 ALTER TABLE `emp_educations` DISABLE KEYS */;
INSERT INTO `emp_educations` VALUES
(1,1,1,'4 Years',NULL,NULL,'ITE','2019','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-18 10:11:48','2024-10-18 10:11:48','2024-10-18 10:11:48','2024-10-18 10:11:48',1,1,'Admin','Admin',3),
(2,2,1,'4 Years',NULL,NULL,'ITE','2019','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-19 01:47:39','2024-10-19 01:47:39','2024-10-19 01:47:39','2024-10-19 01:47:39',1,1,'Admin','Admin',3),
(3,10,1,'4 Years',NULL,NULL,'Account','2019','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-25 03:26:07','2024-10-25 03:26:07','2024-10-25 03:26:07','2024-10-25 03:26:07',1,1,'Admin','Admin',3),
(4,10,1,'4 Years',NULL,NULL,'Account','2019','p÷’çIH4’Øƒ8Ìwá',1,'2024-10-25 05:10:18','2024-10-25 05:10:18','2024-10-25 05:10:18','2024-10-25 05:10:18',1,1,'Admin','Admin',4),
(5,12,1,'2020-2024',2020,2024,'ITE','2017','p÷’çIH4’Øƒ8Ìwá',1,'2024-12-02 08:26:22','2024-12-02 08:26:22','2024-12-02 08:26:22','2024-12-02 08:26:22',1,1,'Admin','Admin',4),
(6,13,1,'2020-2024',2020,2024,'ITE','2017','p÷’çIH4’Øƒ8Ìwá',1,'2024-12-10 03:53:31','2024-12-10 03:53:31','2024-12-10 03:53:31','2024-12-10 03:53:31',1,1,'Admin','Admin',3),
(9,16,1,'2023-',2020,2025,'ITE','ITE','p÷’çIH4’Øƒ8Ìwá',1,'2024-12-13 08:40:39','2025-01-19 05:37:00','2024-12-13 08:40:39','2024-12-13 08:40:39',1,1,'Admin','Admin',3),
(10,16,2,'2025 until now',2025,NULL,'Economics','Economics','p÷’çIH4’Øƒ8Ìwá',1,'2025-01-19 05:04:54','2025-01-19 07:32:56','2025-01-19 05:04:54','2025-01-19 05:04:54',1,1,'Admin','Admin',3),
(11,16,2,'2024 until now',2024,NULL,'sadsadasdsd','sdfsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-01-19 07:15:53','2025-01-19 07:32:37','2025-01-19 07:15:53','2025-01-19 07:15:53',1,1,'Admin','Admin',3),
(12,16,2,'2023 to 2028',2023,2028,'sdfdsf','sdfsdfsdf','p÷’çIH4’Øƒ8Ìwá',1,'2025-01-19 07:28:56','2025-01-19 07:30:22','2025-01-19 07:28:56','2025-01-19 07:28:56',1,1,'Admin','Admin',2);
/*!40000 ALTER TABLE `emp_educations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_events`
--

DROP TABLE IF EXISTS `emp_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `impact` varchar(100) DEFAULT NULL,
  `event_date` date NOT NULL,
  `remarks` varchar(400) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_events`
--

LOCK TABLES `emp_events` WRITE;
/*!40000 ALTER TABLE `emp_events` DISABLE KEYS */;
INSERT INTO `emp_events` VALUES
(1,1,1,'Positive','2024-11-29','Bonus of November 2024','2024-11-29 03:37:51','2024-11-29 03:37:51','2024-11-29 03:37:51','2024-11-29 03:37:51',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,3,2,'Positive','2024-11-29','2 month','2024-11-29 03:40:27','2024-11-29 03:40:27','2024-11-29 03:40:27','2024-11-29 03:40:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,4,1,'Positive','2024-11-29','á”áŸáŸ','2024-11-29 03:41:16','2024-11-29 03:41:16','2024-11-29 03:41:16','2024-11-29 03:41:16',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,4,3,'Positive','2024-11-29','á”áŸáŸ','2024-11-29 03:42:06','2024-11-29 03:42:06','2024-11-29 03:42:06','2024-11-29 03:42:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,4,3,'Positive','2024-11-29','á”áŸáŸ','2024-11-29 03:42:29','2024-11-29 03:42:29','2024-11-29 03:42:29','2024-11-29 03:42:29',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,2,1,'Positive','2024-11-29','Bonus of November','2024-11-29 03:44:11','2024-11-29 03:44:11','2024-11-29 03:44:11','2024-11-29 03:44:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(7,10,4,'Positive','2024-11-29',NULL,'2024-11-29 03:47:54','2024-11-29 03:47:54','2024-11-29 03:47:54','2024-11-29 03:47:54',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,9,5,'Positive','2024-11-29',NULL,'2024-11-29 03:55:11','2024-11-29 03:55:11','2024-11-29 03:55:11','2024-11-29 03:55:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(9,9,6,'Positive','2024-11-29',NULL,'2024-11-29 03:57:52','2024-11-29 03:57:52','2024-11-29 03:57:52','2024-11-29 03:57:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(10,1,7,'Positive','2024-12-07','','2024-12-07 03:39:59','2024-12-07 03:39:59','2024-12-07 03:39:59','2024-12-07 03:39:59',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(11,1,7,'Positive','2024-12-07','','2024-12-07 03:40:19','2024-12-07 03:40:19','2024-12-07 03:40:19','2024-12-07 03:40:19',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(12,1,8,'Positive','2024-12-07','','2024-12-07 03:42:23','2024-12-07 03:42:23','2024-12-07 03:42:23','2024-12-07 03:42:23',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(13,13,4,'Positive','2024-12-13',NULL,'2024-12-13 03:34:07','2024-12-13 03:34:07','2024-12-13 03:34:07','2024-12-13 03:34:07',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(14,5,5,'Positive','2024-12-13',NULL,'2024-12-13 03:35:01','2024-12-13 03:35:01','2024-12-13 03:35:01','2024-12-13 03:35:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(15,5,6,'Positive','2024-12-13',NULL,'2024-12-13 03:35:49','2024-12-13 03:35:49','2024-12-13 03:35:49','2024-12-13 03:35:49',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(16,1,7,'Positive','2024-12-13','qwe','2024-12-13 09:04:50','2024-12-13 09:04:50','2024-12-13 09:04:50','2024-12-13 09:04:50',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(17,12,9,'Neutral','2024-12-13','werty','2024-12-13 10:19:34','2024-12-13 10:19:34','2024-12-13 10:19:34','2024-12-13 10:19:34',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(18,3,9,'Neutral','2024-12-13','Late','2024-12-13 10:22:20','2024-12-13 10:22:20','2024-12-13 10:22:20','2024-12-13 10:22:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(19,4,10,'Positive','2025-02-03','cdsfsdf','2025-02-03 05:50:19','2025-02-03 05:50:19','2025-02-03 05:50:19','2025-02-03 05:50:19',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(20,16,11,'Positive','2025-02-08',NULL,'2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(21,16,5,'Positive','2025-02-08',NULL,'2025-02-08 07:18:23','2025-02-08 07:18:23','2025-02-08 07:18:23','2025-02-08 07:18:23',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(22,16,4,'Positive','2025-02-08',NULL,'2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(23,16,5,'Positive','2025-02-08',NULL,'2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(24,16,4,'Positive','2025-02-08',NULL,'2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(25,16,5,'Positive','2025-02-08',NULL,'2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(26,16,6,'Positive','2025-02-08',NULL,'2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(27,16,11,'Positive','2025-02-08',NULL,'2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(28,16,4,'Positive','2025-02-08',NULL,'2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(29,16,5,'Positive','2025-02-08',NULL,'2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(30,16,6,'Positive','2025-02-08',NULL,'2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(31,16,11,'Positive','2025-02-08',NULL,'2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_experiences`
--

DROP TABLE IF EXISTS `emp_experiences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_experiences` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `organization_id` int(11) NOT NULL,
  `position_id` int(11) DEFAULT NULL,
  `period` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` varchar(300) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `update_user` varchar(100) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `create_uid` bigint(20) unsigned DEFAULT NULL,
  `update_uid` bigint(20) unsigned DEFAULT NULL,
  `position` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_experiences`
--

LOCK TABLES `emp_experiences` WRITE;
/*!40000 ALTER TABLE `emp_experiences` DISABLE KEYS */;
INSERT INTO `emp_experiences` VALUES
(1,4,2,3,'Full-time','2022-01-01','2023-06-01','Worked as a senior software developer okay okay',1,'Admin','2024-10-18 04:14:46','2024-10-18 06:09:50','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(2,2,2,3,'Full-time','2022-01-01','2023-06-01','Worked as a senior software developer 1',1,'Admin','2024-10-18 04:33:22','2024-10-18 04:33:22','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(4,4,2,3,'Full-time','2022-01-01','2023-06-01','Worked as a senior software developer 3',1,'Admin','2024-10-18 04:33:43','2024-10-18 04:33:43','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(5,4,2,3,'Full-time','2022-01-01','2023-06-01','Worked as a senior software developer okay nob',1,'Admin','2024-10-18 06:10:31','2024-10-18 06:10:31','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(6,5,1,4,'2 years','2024-10-18','2025-01-01','software is the best skill for developer',1,'Admin','2024-10-18 06:47:33','2024-10-18 09:44:04','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(7,5,1,8,'1 month','2024-10-01','2024-10-31','internship',1,'Admin','2024-10-18 07:54:25','2024-10-18 07:54:25','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(8,1,1,6,'1 month','2024-10-01','2024-10-31','javascript  html',1,'Admin','2024-10-18 08:38:24','2024-10-18 08:38:24','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(10,7,2,8,'Saepe omnis cupidita','1990-02-27','1999-03-31','Qui amet veritatis',1,'Admin','2024-10-18 09:34:52','2024-10-18 09:35:19','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(11,5,1,6,'2 months','2024-08-01','2024-10-31','software is the best skill for developer',1,'Admin','2024-10-19 01:33:28','2024-10-19 01:33:28','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(12,5,2,2,'Ut aliquid tenetur i','1994-09-06','2018-09-28','Perspiciatis deleni',1,'Admin','2024-10-19 02:06:02','2024-10-19 02:06:02','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(14,1,1,3,'4 weeks','2024-10-04','2024-10-09','javascript',1,'Admin','2024-10-19 02:50:45','2024-10-19 02:50:45','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(15,6,2,3,'4 weeks','2024-10-02','2024-10-23','javascript  html',1,'Admin','2024-10-19 02:52:29','2024-10-19 02:52:29','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(16,3,1,1,'1 month','2024-10-01','2024-10-31','testing',1,'Admin','2024-10-19 02:59:12','2024-10-19 02:59:12','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(18,5,2,1,'12 years','1997-09-05','2010-08-10','CEO of APD Bank',1,'Admin','2024-10-19 04:16:11','2024-10-19 04:16:11','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(19,5,1,16,'3 years','2022-01-01','2024-10-31','Debitis est expedit',1,'Admin','2024-10-19 04:42:50','2024-10-19 04:42:50','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(20,5,1,1,'1 years','2002-10-20','2004-10-24','Aut est expedita au',1,'Admin','2024-10-22 01:56:21','2024-10-22 01:56:21','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(21,18,2,3,'1 month','2024-10-22','2024-11-30','web developer',1,'Admin','2024-10-22 07:19:07','2024-10-22 07:19:07','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(22,10,1,4,'3 month','2024-07-25','2024-10-25','Internship',1,'Admin','2024-10-25 03:36:27','2024-10-25 03:36:27','Admin','p÷’çIH4’Øƒ8Ìwá',1,1,NULL),
(23,12,1,6,'3 month','2024-08-01','2024-11-01','Internship',1,NULL,'2024-12-02 08:27:18','2024-12-02 08:27:18',NULL,NULL,NULL,NULL,NULL),
(24,13,1,6,'1 year ','2023-01-01','2024-12-12',NULL,1,NULL,'2024-12-10 04:04:56','2024-12-10 04:04:56',NULL,NULL,NULL,NULL,NULL),
(25,16,1,1,'16-Dec-2024 to 19-Feb-2025','2024-12-16','2025-02-19','do something there',1,NULL,'2024-12-13 08:39:09','2025-01-19 06:36:01','Admin',NULL,NULL,1,'Credit Officer'),
(26,16,2,3,'15-Dec-2024 to 21-Mar-2025','2024-12-15','2025-03-21','asdsadsa',NULL,'Admin','2025-01-19 06:23:22','2025-01-19 06:36:12','Admin',NULL,1,1,'Credit Officer');
/*!40000 ALTER TABLE `emp_experiences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_life_insurances`
--

DROP TABLE IF EXISTS `emp_life_insurances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_life_insurances` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `benefit_id` int(11) NOT NULL,
  `life_insurance_type` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_life_insurances`
--

LOCK TABLES `emp_life_insurances` WRITE;
/*!40000 ALTER TABLE `emp_life_insurances` DISABLE KEYS */;
INSERT INTO `emp_life_insurances` VALUES
(1,3,NULL,'2024-11-29','2024-11-30','á”áŸáŸ','2024-11-29 03:42:06','2024-11-29 03:42:29','2024-11-29 03:42:06','2024-11-29 03:42:29',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_life_insurances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_movements`
--

DROP TABLE IF EXISTS `emp_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_movements` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `movement_name` varchar(100) DEFAULT NULL,
  `seniority_payment` int(11) DEFAULT NULL,
  `promotion` int(11) DEFAULT NULL,
  `warning_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_movements`
--

LOCK TABLES `emp_movements` WRITE;
/*!40000 ALTER TABLE `emp_movements` DISABLE KEYS */;
/*!40000 ALTER TABLE `emp_movements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_positions`
--

DROP TABLE IF EXISTS `emp_positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_positions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `promo_id` int(11) NOT NULL,
  `position_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `to_position_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_positions`
--

LOCK TABLES `emp_positions` WRITE;
/*!40000 ALTER TABLE `emp_positions` DISABLE KEYS */;
INSERT INTO `emp_positions` VALUES
(1,9,31,18,'2024-12-01','change to other position','p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 03:55:11','2024-11-29 03:55:11','2024-11-29 03:55:11','2024-11-29 03:55:11',1,1,'Admin','Admin',NULL),
(2,16,37,1,'2025-02-11','asdsadsdf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 07:18:23','2025-02-08 07:18:23','2025-02-08 07:18:23','2025-02-08 07:18:23',1,1,'Admin','Admin',5),
(3,16,41,5,'2025-02-08','sdfdsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32',1,1,'Admin','Admin',7),
(4,16,42,7,'2025-02-08','sfdsfdsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:05:06','2025-02-08 08:05:06','2025-02-08 08:05:06','2025-02-08 08:05:06',1,1,'Admin','Admin',7),
(5,16,43,7,'2025-02-08','sfdsfdsfdfsdfdf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:05:15','2025-02-08 08:05:15','2025-02-08 08:05:15','2025-02-08 08:05:15',1,1,'Admin','Admin',7),
(6,16,44,7,'2025-02-08','sfdsfdsfdfsdfdf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:05:24','2025-02-08 08:05:24','2025-02-08 08:05:24','2025-02-08 08:05:24',1,1,'Admin','Admin',4),
(7,13,45,6,'2025-02-08','sdfdsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:07:23','2025-02-08 08:07:23','2025-02-08 08:07:23','2025-02-08 08:07:23',1,1,'Admin','Admin',7),
(8,16,46,4,'2025-02-08','23424','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:08:34','2025-02-08 08:08:34','2025-02-08 08:08:34','2025-02-08 08:08:34',1,1,'Admin','Admin',7),
(9,16,47,7,'2025-02-08','sdfdsfdsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:10:35','2025-02-08 08:10:35','2025-02-08 08:10:35','2025-02-08 08:10:35',1,1,'Admin','Admin',7),
(10,16,48,7,'2025-02-08','sdfdsfdsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:10:36','2025-02-08 08:10:36','2025-02-08 08:10:36','2025-02-08 08:10:36',1,1,'Admin','Admin',7),
(11,16,49,7,'2025-02-08','sdfdsfdsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin',6),
(12,16,51,6,'2025-02-08','sdfsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:20:54','2025-02-08 08:20:54','2025-02-08 08:20:54','2025-02-08 08:20:54',1,1,'Admin','Admin',4),
(13,16,52,6,'2025-02-08','sdfsf','p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin',4);
/*!40000 ALTER TABLE `emp_positions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_promotions`
--

DROP TABLE IF EXISTS `emp_promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_promotions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `promotion_date` timestamp NULL DEFAULT current_timestamp(),
  `change_position` int(11) DEFAULT 0,
  `change_branch` int(11) DEFAULT 0,
  `change_salary` int(11) DEFAULT 0,
  `change_work_shift` int(11) DEFAULT 0,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_promotions`
--

LOCK TABLES `emp_promotions` WRITE;
/*!40000 ALTER TABLE `emp_promotions` DISABLE KEYS */;
INSERT INTO `emp_promotions` VALUES
(1,1,'2024-11-25 17:00:00',0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 04:20:27','2024-11-26 04:20:27','2024-11-26 04:20:27','2024-11-26 04:20:27',1,1,'Admin','Admin'),
(2,2,'2024-11-25 17:00:00',0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 04:21:35','2024-11-26 04:21:35','2024-11-26 04:21:35','2024-11-26 04:21:35',1,1,'Admin','Admin'),
(3,4,'2024-11-12 17:00:00',1,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 05:14:18','2024-11-26 05:14:18','2024-11-26 05:14:18','2024-11-26 05:14:18',1,1,'Admin','Admin'),
(4,4,'2024-11-03 17:00:00',1,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 05:15:34','2024-11-26 05:15:34','2024-11-26 05:15:34','2024-11-26 05:15:34',1,1,'Admin','Admin'),
(5,9,'2024-11-25 17:00:00',1,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 05:30:15','2024-11-26 05:30:15','2024-11-26 05:30:15','2024-11-26 05:30:15',1,1,'Admin','Admin'),
(6,9,NULL,1,0,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 05:37:48','2024-11-26 05:37:48','2024-11-26 05:37:48','2024-11-26 05:37:48',1,1,'Admin','Admin'),
(7,7,NULL,1,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 06:00:44','2024-11-26 06:00:44','2024-11-26 06:00:44','2024-11-26 06:00:44',1,1,'Admin','Admin'),
(8,9,NULL,1,1,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 06:04:54','2024-11-26 06:04:54','2024-11-26 06:04:54','2024-11-26 06:04:54',1,1,'Admin','Admin'),
(9,9,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 07:22:29','2024-11-26 07:22:29','2024-11-26 07:22:29','2024-11-26 07:22:29',1,1,'Admin','Admin'),
(10,9,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 08:32:59','2024-11-26 08:32:59','2024-11-26 08:32:59','2024-11-26 08:32:59',1,1,'Admin','Admin'),
(11,9,NULL,1,1,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 09:30:09','2024-11-26 09:30:09','2024-11-26 09:30:09','2024-11-26 09:30:09',1,1,'Admin','Admin'),
(12,3,NULL,1,1,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 09:48:15','2024-11-26 09:48:15','2024-11-26 09:48:15','2024-11-26 09:48:15',1,1,'Admin','Admin'),
(13,9,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 10:05:10','2024-11-26 10:05:10','2024-11-26 10:05:10','2024-11-26 10:05:10',1,1,'Admin','Admin'),
(14,6,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 10:08:04','2024-11-26 10:08:04','2024-11-26 10:08:04','2024-11-26 10:08:04',1,1,'Admin','Admin'),
(15,9,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 10:08:38','2024-11-26 10:08:38','2024-11-26 10:08:38','2024-11-26 10:08:38',1,1,'Admin','Admin'),
(16,6,NULL,0,0,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-26 10:10:07','2024-11-26 10:10:07','2024-11-26 10:10:07','2024-11-26 10:10:07',1,1,'Admin','Admin'),
(17,15,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 03:33:00','2024-11-27 03:33:00','2024-11-27 03:33:00','2024-11-27 03:33:00',1,1,'Admin','Admin'),
(18,15,NULL,1,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 03:34:07','2024-11-27 03:34:07','2024-11-27 03:34:07','2024-11-27 03:34:07',1,1,'Admin','Admin'),
(19,15,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 03:40:07','2024-11-27 03:40:07','2024-11-27 03:40:07','2024-11-27 03:40:07',1,1,'Admin','Admin'),
(20,15,NULL,0,0,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 03:53:28','2024-11-27 03:53:28','2024-11-27 03:53:28','2024-11-27 03:53:28',1,1,'Admin','Admin'),
(21,15,NULL,0,0,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 03:54:43','2024-11-27 03:54:43','2024-11-27 03:54:43','2024-11-27 03:54:43',1,1,'Admin','Admin'),
(22,9,NULL,1,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 03:56:42','2024-11-27 03:56:42','2024-11-27 03:56:42','2024-11-27 03:56:42',1,1,'Admin','Admin'),
(23,6,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 08:47:07','2024-11-27 08:47:07','2024-11-27 08:47:07','2024-11-27 08:47:07',1,1,'Admin','Admin'),
(24,16,NULL,1,1,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 08:53:16','2024-11-27 08:53:16','2024-11-27 08:53:16','2024-11-27 08:53:16',1,1,'Admin','Admin'),
(25,16,NULL,0,0,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-28 02:52:45','2024-11-28 02:52:45','2024-11-28 02:52:45','2024-11-28 02:52:45',1,1,'Admin','Admin'),
(26,16,NULL,0,0,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 03:00:17','2024-11-29 03:00:17','2024-11-29 03:00:17','2024-11-29 03:00:17',1,1,'Admin','Admin'),
(27,12,NULL,0,0,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 03:31:11','2024-11-29 03:31:11','2024-11-29 03:31:11','2024-11-29 03:31:11',1,1,'Admin','Admin'),
(28,10,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 03:47:54','2024-11-29 03:47:54','2024-11-29 03:47:54','2024-11-29 03:47:54',1,1,'Admin','Admin'),
(29,12,NULL,1,0,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 03:50:05','2024-11-29 03:50:05','2024-11-29 03:50:05','2024-11-29 03:50:05',1,1,'Admin','Admin'),
(30,12,NULL,1,0,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 03:50:42','2024-11-29 03:50:42','2024-11-29 03:50:42','2024-11-29 03:50:42',1,1,'Admin','Admin'),
(31,9,NULL,1,0,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 03:55:11','2024-11-29 03:55:11','2024-11-29 03:55:11','2024-11-29 03:55:11',1,1,'Admin','Admin'),
(32,9,NULL,0,0,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-29 03:57:52','2024-11-29 03:57:52','2024-11-29 03:57:52','2024-11-29 03:57:52',1,1,'Admin','Admin'),
(33,13,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-13 03:34:07','2024-12-13 03:34:07','2024-12-13 03:34:07','2024-12-13 03:34:07',1,1,'Admin','Admin'),
(34,5,NULL,1,0,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-13 03:35:01','2024-12-13 03:35:01','2024-12-13 03:35:01','2024-12-13 03:35:01',1,1,'Admin','Admin'),
(35,5,NULL,0,0,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-13 03:35:49','2024-12-13 03:35:49','2024-12-13 03:35:49','2024-12-13 03:35:49',1,1,'Admin','Admin'),
(36,16,NULL,0,0,0,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20',1,1,'Admin','Admin'),
(37,16,NULL,1,0,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 07:18:23','2025-02-08 07:18:23','2025-02-08 07:18:23','2025-02-08 07:18:23',1,1,'Admin','Admin'),
(38,16,NULL,1,1,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 07:19:12','2025-02-08 07:19:12','2025-02-08 07:19:12','2025-02-08 07:19:12',1,1,'Admin','Admin'),
(39,16,NULL,0,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:03:12','2025-02-08 08:03:12','2025-02-08 08:03:12','2025-02-08 08:03:12',1,1,'Admin','Admin'),
(40,16,NULL,1,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:03:29','2025-02-08 08:03:29','2025-02-08 08:03:29','2025-02-08 08:03:29',1,1,'Admin','Admin'),
(41,16,NULL,1,1,0,0,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32','2025-02-08 08:04:32',1,1,'Admin','Admin'),
(42,16,NULL,1,0,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:05:06','2025-02-08 08:05:06','2025-02-08 08:05:06','2025-02-08 08:05:06',1,1,'Admin','Admin'),
(43,16,NULL,1,0,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:05:15','2025-02-08 08:05:15','2025-02-08 08:05:15','2025-02-08 08:05:15',1,1,'Admin','Admin'),
(44,16,NULL,1,0,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:05:24','2025-02-08 08:05:24','2025-02-08 08:05:24','2025-02-08 08:05:24',1,1,'Admin','Admin'),
(45,13,NULL,1,1,1,0,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:07:23','2025-02-08 08:07:23','2025-02-08 08:07:23','2025-02-08 08:07:23',1,1,'Admin','Admin'),
(46,16,NULL,1,1,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:08:34','2025-02-08 08:08:34','2025-02-08 08:08:34','2025-02-08 08:08:34',1,1,'Admin','Admin'),
(47,16,NULL,1,1,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:10:35','2025-02-08 08:10:35','2025-02-08 08:10:35','2025-02-08 08:10:35',1,1,'Admin','Admin'),
(48,16,NULL,1,1,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:10:36','2025-02-08 08:10:36','2025-02-08 08:10:36','2025-02-08 08:10:36',1,1,'Admin','Admin'),
(49,16,NULL,1,1,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin'),
(50,16,NULL,1,1,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:20:47','2025-02-08 08:20:47','2025-02-08 08:20:47','2025-02-08 08:20:47',1,1,'Admin','Admin'),
(51,16,NULL,1,1,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:20:54','2025-02-08 08:20:54','2025-02-08 08:20:54','2025-02-08 08:20:54',1,1,'Admin','Admin'),
(52,16,NULL,1,1,1,1,'p÷’çIH4’Øƒ8Ìwá',1,'2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin');
/*!40000 ALTER TABLE `emp_promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_roles`
--

DROP TABLE IF EXISTS `emp_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_roles` (
  `id` int(10) unsigned NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_roles`
--

LOCK TABLES `emp_roles` WRITE;
/*!40000 ALTER TABLE `emp_roles` DISABLE KEYS */;
INSERT INTO `emp_roles` VALUES
(1,'Internship','2024-10-10 22:19:00','2024-10-10 22:19:00','2024-10-10 22:19:00','2024-10-10 22:19:00',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(2,'In Probation','2024-10-10 22:19:00','2024-10-10 22:19:00','2024-10-10 22:19:00','2024-10-10 22:19:00',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(3,'Staff','2024-10-10 22:19:21','2024-10-10 22:19:21','2024-10-10 22:19:21','2024-10-10 22:19:21',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_salary_histories`
--

DROP TABLE IF EXISTS `emp_salary_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_salary_histories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `promo_id` int(11) NOT NULL,
  `org_position_id` int(11) DEFAULT NULL,
  `org_salary` decimal(15,4) DEFAULT 0.0000,
  `new_position_id` int(11) DEFAULT NULL,
  `new_salary` decimal(10,2) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_salary_histories`
--

LOCK TABLES `emp_salary_histories` WRITE;
/*!40000 ALTER TABLE `emp_salary_histories` DISABLE KEYS */;
INSERT INTO `emp_salary_histories` VALUES
(1,12,27,18,0.0000,18,5000000.00,NULL,'2024-11-29 03:31:11','2024-11-29 03:31:11','2024-11-29 03:31:11','2024-11-29 03:31:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,9,32,18,4000000.0000,18,60000000.00,NULL,'2024-11-29 03:57:52','2024-11-29 03:57:52','2024-11-29 03:57:52','2024-11-29 03:57:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,5,35,8,2000000.0000,8,4000000.00,NULL,'2024-12-13 03:35:49','2024-12-13 03:35:49','2024-12-13 03:35:49','2024-12-13 03:35:49',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,16,44,4,80000000.0000,7,NULL,NULL,'2025-02-08 08:05:24','2025-02-08 08:05:24','2025-02-08 08:05:24','2025-02-08 08:05:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,13,45,7,4000000.0000,6,NULL,NULL,'2025-02-08 08:07:23','2025-02-08 08:07:23','2025-02-08 08:07:23','2025-02-08 08:07:23',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,16,49,6,3000343427.0000,7,NULL,NULL,'2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,16,52,4,45456456.0000,6,NULL,NULL,'2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_salary_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_seniorities`
--

DROP TABLE IF EXISTS `emp_seniorities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_seniorities` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `benefit_id` int(11) NOT NULL,
  `seniority_type` varchar(50) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_seniorities`
--

LOCK TABLES `emp_seniorities` WRITE;
/*!40000 ALTER TABLE `emp_seniorities` DISABLE KEYS */;
INSERT INTO `emp_seniorities` VALUES
(1,2,NULL,'2024-10-31','2024-11-30','2 month','2024-11-29 03:40:27','2024-11-29 03:40:27','2024-11-29 03:40:27','2024-11-29 03:40:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_seniorities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_skills`
--

DROP TABLE IF EXISTS `emp_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_skills` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `skill_id` int(11) DEFAULT NULL,
  `rate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_skills`
--

LOCK TABLES `emp_skills` WRITE;
/*!40000 ALTER TABLE `emp_skills` DISABLE KEYS */;
INSERT INTO `emp_skills` VALUES
(1,13,4,82.00,'2024-12-10 03:51:33','2024-12-10 03:51:33','2024-12-10 03:51:33','2024-12-10 03:51:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,13,3,70.00,'2024-12-10 03:51:46','2024-12-10 03:51:46','2024-12-10 03:51:46','2024-12-10 03:51:46',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,13,5,60.00,'2024-12-10 03:51:55','2024-12-10 03:51:55','2024-12-10 03:51:55','2024-12-10 03:51:55',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,13,7,50.00,'2024-12-11 06:03:25','2024-12-11 06:03:25','2024-12-11 06:03:25','2024-12-11 06:03:25',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,13,3,20.00,'2024-12-11 06:15:46','2024-12-11 06:15:46','2024-12-11 06:15:46','2024-12-11 06:15:46',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,16,1,70.00,'2024-12-13 08:22:15','2024-12-13 08:22:15','2024-12-13 08:22:15','2024-12-13 08:22:15',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(9,16,4,90.00,'2024-12-13 08:35:27','2025-01-19 07:33:04','2024-12-13 08:35:27','2024-12-13 08:35:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_types`
--

DROP TABLE IF EXISTS `emp_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_types` (
  `id` int(10) unsigned NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `h_order` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_types`
--

LOCK TABLES `emp_types` WRITE;
/*!40000 ALTER TABLE `emp_types` DISABLE KEYS */;
INSERT INTO `emp_types` VALUES
(1,'Internship','2024-10-10 22:19:00','2024-10-10 22:19:00','2024-10-10 22:19:00','2024-10-10 22:19:00',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',1),
(2,'In Probation','2024-10-10 22:19:00','2024-10-10 22:19:00','2024-10-10 22:19:00','2024-10-10 22:19:00',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',2),
(3,'Staff','2024-10-10 22:19:21','2024-10-10 22:19:21','2024-10-10 22:19:21','2024-10-10 22:19:21',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',3);
/*!40000 ALTER TABLE `emp_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_warnings`
--

DROP TABLE IF EXISTS `emp_warnings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_warnings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `warning_type` varchar(50) DEFAULT NULL COMMENT '''First Warning'', ''Second Warning'', ''Last Warning''',
  `warning_date` date NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_warnings`
--

LOCK TABLES `emp_warnings` WRITE;
/*!40000 ALTER TABLE `emp_warnings` DISABLE KEYS */;
INSERT INTO `emp_warnings` VALUES
(1,1,'First Warning','2024-11-20','come late',NULL,'2024-11-20 02:49:20','2024-11-20 02:49:20','2024-11-20 02:49:20','2024-11-20 02:49:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,2,'First Warning','2024-11-20','come late',NULL,'2024-11-20 03:55:44','2024-11-20 03:55:44','2024-11-20 03:55:44','2024-11-20 03:55:44',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,2,'Second Warning','2024-11-21','come late',NULL,'2024-11-20 03:59:13','2024-11-20 03:59:13','2024-11-20 03:59:13','2024-11-20 03:59:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,3,'First Warning','2024-12-13','Late','Late','2024-12-13 10:22:20','2024-12-13 10:22:20','2024-12-13 10:22:20','2024-12-13 10:22:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_warnings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_work_shifts`
--

DROP TABLE IF EXISTS `emp_work_shifts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_work_shifts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `promo_id` int(11) DEFAULT NULL,
  `work_shift_id` int(11) DEFAULT NULL,
  `to_work_shift_id` int(11) DEFAULT NULL,
  `effective_date` date DEFAULT NULL,
  `remarks` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_work_shifts`
--

LOCK TABLES `emp_work_shifts` WRITE;
/*!40000 ALTER TABLE `emp_work_shifts` DISABLE KEYS */;
INSERT INTO `emp_work_shifts` VALUES
(1,16,36,1,3,NULL,'asdsadsad','2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,16,44,NULL,1,'2025-02-08','sdfsdgdfg','2025-02-08 08:05:24','2025-02-08 08:05:24','2025-02-08 08:05:24','2025-02-08 08:05:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,16,49,NULL,1,'2025-02-08','sedfsdfdsf','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,16,52,NULL,2,'2025-02-08','sdfdsfg','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `emp_work_shifts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_code_control`
--

DROP TABLE IF EXISTS `employee_code_control`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_code_control` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `last_id` int(11) DEFAULT NULL,
  `prefix` varchar(10) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_code_control`
--

LOCK TABLES `employee_code_control` WRITE;
/*!40000 ALTER TABLE `employee_code_control` DISABLE KEYS */;
INSERT INTO `employee_code_control` VALUES
(1,1,18,'EM','p÷’çIH4’Øƒ8Ìwá'),
(3,1,7,'emp','p÷’çIH4’Øƒ8Ìwá'),
(4,1,36,'LC',NULL);
/*!40000 ALTER TABLE `employee_code_control` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_log`
--

DROP TABLE IF EXISTS `employee_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `action_name` varchar(100) DEFAULT NULL,
  `description` varchar(350) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_user` varchar(100) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_log`
--

LOCK TABLES `employee_log` WRITE;
/*!40000 ALTER TABLE `employee_log` DISABLE KEYS */;
INSERT INTO `employee_log` VALUES
(1,16,'change_joining_date','Admin changed joining date from 2024-11-19 to 2024-11-21 at 2025-02-03 13:16:38',1,1,'2025-02-03 06:16:38','2025-02-03 06:16:38','2025-02-03 06:16:38','2025-02-03 06:16:38','Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1),
(2,1,'change_work_shift','Admin changed workshift for staff LC100015 at 2025-02-08 14:12:20',1,1,'2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20','Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1),
(3,3,'change_work_shift','Admin changed workshift for staff Sok San( LC100036) from 3 to 1 at 2025-02-08 15:10:42',1,1,'2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','2025-02-08 08:10:42','Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1),
(4,4,'change_work_shift','Admin changed workshift for staff Sok San( LC100036) from 1 to 2 at 2025-02-08 15:20:58',1,1,'2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','2025-02-08 08:20:58','Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1);
/*!40000 ALTER TABLE `employee_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_statuses`
--

DROP TABLE IF EXISTS `employee_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_statuses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL,
  `status_code` varchar(20) NOT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_statuses`
--

LOCK TABLES `employee_statuses` WRITE;
/*!40000 ALTER TABLE `employee_statuses` DISABLE KEYS */;
INSERT INTO `employee_statuses` VALUES
(10,'Active','Active','p÷’çIH4’Øƒ8Ìwá'),
(20,'Resigned','Resigned','p÷’çIH4’Øƒ8Ìwá'),
(21,'Terminated','Terminated','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `employee_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `name_kh` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone_number` varchar(12) DEFAULT NULL,
  `sex` varchar(30) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `position_id` int(11) DEFAULT NULL,
  `salary` decimal(10,0) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `nssf_id` varchar(50) DEFAULT NULL,
  `nid` varchar(50) NOT NULL,
  `apply_payroll_tax` tinyint(4) DEFAULT 1 COMMENT '0. non tax\r\n1. tax\r\n',
  `status_id` int(11) NOT NULL COMMENT 'status_id: 10 = Active, 20 =Resigned, 21 = Terminated ',
  `photo_file_name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `code` varchar(11) DEFAULT NULL,
  `work_shift_id` int(11) DEFAULT NULL,
  `emp_type_id` int(11) NOT NULL,
  `marital_status` varchar(35) DEFAULT NULL,
  `spouse_name` varchar(150) DEFAULT NULL,
  `spouse_emp_id` int(11) DEFAULT NULL,
  `spouse_occ_code` varchar(30) DEFAULT NULL,
  `passport_number` varchar(30) DEFAULT NULL,
  `nationality_id` int(11) DEFAULT NULL,
  `birth_country_id` int(11) DEFAULT NULL,
  `birth_city_id` int(11) DEFAULT NULL,
  `passport_expiry_date` date DEFAULT NULL,
  `nid_expiry_date` date DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `last_rejoin_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES
(1,'Sok San lola','Sok San','soksan@gmail.com','098765432','M','1990-01-01','Cambodia',1,10000000,'2024-09-01','1234567234','12345678',0,10,'0_file_06732d6dec6ac120241112_111134.png','2024-11-12 04:17:34','2025-02-09 04:53:24','2024-11-12 04:17:34','2024-11-12 04:17:34',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100015',1,3,'Married',NULL,NULL,NULL,NULL,14,NULL,15,NULL,'2025-02-21','KHR',NULL),
(2,'Lim Yoona','Lim Yoona','limyoona@gmail.com','0912345679','F','1995-02-02','Korea',2,5000000,'2024-09-01','112345674','123456798',0,10,'0_file_06732d7390665720241112_111105.png','2024-11-12 04:19:05','2024-11-12 04:19:05','2024-11-12 04:19:05','2024-11-12 04:19:05',1,1,'Admin','Admin',2,'p÷’çIH4’Øƒ8Ìwá','LC100016',1,3,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,NULL,NULL,'KHR',NULL),
(3,'Oh Lala','Oh Lala','ohlala@gmail.com','091234563','M','2003-03-03','Cambodia',6,5000000,'2024-09-10','1234567766','12345674123',0,10,'0_file_06732d79da678420241112_111145.png','2024-11-12 04:20:45','2024-11-12 04:20:45','2024-11-12 04:20:45','2024-11-12 04:20:45',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100017',1,3,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,NULL,NULL,'KHR',NULL),
(4,'Ling','Ling','ling@gmail.com','0912345666','M','2004-04-04','Cambodia',6,4500000,'2024-09-01','12345672342','123456712345',1,10,'0_file_06732d7f4eb98c20241112_111112.png','2024-11-12 04:22:12','2025-02-03 05:50:19','2024-11-12 04:22:12','2024-11-12 04:22:12',1,1,'Admin','Admin',2,'p÷’çIH4’Øƒ8Ìwá','LC100018',1,3,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,NULL,NULL,'KHR',NULL),
(5,'Jhonshon','Jhonshon','jhonshon@gmail.com','0912345688','M','1995-05-05','USA',8,4000000,'2024-10-10','1234567898777','123456784',0,10,'0_file_06732d854141cf20241112_111148.png','2024-11-12 04:23:48','2024-11-12 04:23:48','2024-11-12 04:23:48','2024-11-12 04:23:48',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100019',1,3,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,NULL,NULL,'KHR',NULL),
(6,'Kim Nana','Kim Nana','kimnana@gmail.com','091234556','F','1997-07-27','Cambodian',4,2000000,'2024-09-01','12345674651','123456783',0,20,'0_file_06732d8ba6d56a20241112_111130.png','2024-11-12 04:25:30','2024-11-12 04:25:30','2024-11-12 04:25:30','2024-11-12 04:25:30',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100020',1,2,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,NULL,NULL,'KHR',NULL),
(7,'Ko ko','Ko ko111','koko@gmail.com','0912345633','M','1997-07-27','Cambodia',6,4000000,'2024-11-05','12345687654','1234567234',0,10,'0_file_06732d9352c8dd20241112_111133.png','2024-11-12 04:27:33','2025-02-09 04:46:36','2024-11-12 04:27:33','2024-11-12 04:27:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100021',1,3,'Married',NULL,NULL,NULL,NULL,14,NULL,NULL,NULL,'2025-02-22','KHR',NULL),
(8,'Willam Jame','Willam Jame','willamjame@gmail.com','0912345623','O','2002-01-01','USA',8,4000000,'2024-12-01','12345677667','123456781',0,10,'0_file_06732db8b2194d20241112_111131.png','2024-11-12 04:37:31','2024-11-12 04:37:31','2024-11-12 04:37:31','2024-11-12 04:37:31',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100022',1,3,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,NULL,NULL,'KHR',NULL),
(10,'Jack','Jack','jack@gmail.com','0912345334','M','1999-01-01','USA',8,1000000,'2024-10-10','12345677653','123456766',0,10,'0_file_06733273f6b64720241112_051131.png','2024-11-12 10:00:31','2025-06-03 03:24:42','2024-11-12 10:00:31','2024-11-12 10:00:31',1,1,'Admin','Admin',2,'p÷’çIH4’Øƒ8Ìwá','LC100024',1,3,'Single',NULL,NULL,NULL,'12345679800',14,NULL,15,'2025-02-20','2025-02-13','KHR',NULL),
(11,'Keo Bona','Keo Bona','keobona@gmail.com','091234523','M','2001-01-01','Cambodia',5,6000000,'2024-12-10','12345672342','123456776',0,10,'0_file_067340e30f29e920241113_091152.png','2024-11-13 02:25:52','2024-11-13 02:25:52','2024-11-13 02:25:52','2024-11-13 02:25:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100025',1,2,NULL,NULL,NULL,NULL,NULL,14,NULL,NULL,NULL,NULL,'KHR',NULL),
(12,'Mey Mey','Mey Mey','meymey@gmail.com','091234532','F','2002-02-10','Cambodia',8,1000000,'2024-12-10','12345677668','123456732',0,10,'0_file_0675a3ff99da2e20241212_081225.png','2024-11-29 02:46:24','2025-02-09 04:43:07','2024-11-29 02:46:24','2024-11-29 02:46:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100026',1,3,'Single',NULL,NULL,NULL,NULL,14,NULL,15,NULL,'2025-02-20','KHR',NULL),
(13,'Kim Dara111','á‚á¸á˜ áá¶ášá¶','kimdara@gmail.com','0912387654','M','1991-01-01','Takeo Cambodia',7,4000000,'2025-01-01','123456776522','12345678221',0,10,'0_file_06783e76dc86db20250112_110149.png','2024-12-09 08:10:01','2025-02-09 04:52:24','2024-12-09 08:10:01','2024-12-09 08:10:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100027',1,3,'Married','Srey Sros',NULL,'Teacher',NULL,14,NULL,18,NULL,'2025-02-12','KHR',NULL),
(16,'Sok San','á›á¸á„','asdfg','06543212','M','2001-01-01','werty',4,45456456,'2024-11-21','12345677653','12345678234',0,10,'0_file_067b4b2577e6bc20250218_110223.png','2024-12-13 08:11:08','2025-06-03 01:50:27','2024-12-13 08:11:08','2024-12-13 08:11:08',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','LC100036',2,3,'Single',NULL,NULL,NULL,NULL,14,NULL,15,NULL,'2025-01-17','KHR',NULL);
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees_bonus`
--

DROP TABLE IF EXISTS `employees_bonus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees_bonus` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees_bonus`
--

LOCK TABLES `employees_bonus` WRITE;
/*!40000 ALTER TABLE `employees_bonus` DISABLE KEYS */;
/*!40000 ALTER TABLE `employees_bonus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_impacts`
--

DROP TABLE IF EXISTS `event_impacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_impacts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_impacts`
--

LOCK TABLES `event_impacts` WRITE;
/*!40000 ALTER TABLE `event_impacts` DISABLE KEYS */;
/*!40000 ALTER TABLE `event_impacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) DEFAULT NULL,
  `event_type` varchar(150) DEFAULT 'General',
  `impact` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES
(1,'Receive Bonus',' General',NULL,'2024-11-29 03:37:51','2024-11-29 03:37:51','2024-11-29 03:37:51','2024-11-29 03:37:51',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,'Seniority',' General',NULL,'2024-11-29 03:40:27','2024-11-29 03:40:27','2024-11-29 03:40:27','2024-11-29 03:40:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,'Life Insurance',' General',NULL,'2024-11-29 03:42:06','2024-11-29 03:42:06','2024-11-29 03:42:06','2024-11-29 03:42:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,'Change Branch',' General',NULL,'2024-11-29 03:47:54','2024-11-29 03:47:54','2024-11-29 03:47:54','2024-11-29 03:47:54',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,'Change Position',' General',NULL,'2024-11-29 03:55:11','2024-11-29 03:55:11','2024-11-29 03:55:11','2024-11-29 03:55:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,'Change Salary',' General',NULL,'2024-11-29 03:57:52','2024-11-29 03:57:52','2024-11-29 03:57:52','2024-11-29 03:57:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(7,'remuneration',' General',NULL,'2024-12-07 03:39:59','2024-12-07 03:39:59','2024-12-07 03:39:59','2024-12-07 03:39:59',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,'fringe benefit',' General',NULL,'2024-12-07 03:42:23','2024-12-07 03:42:23','2024-12-07 03:42:23','2024-12-07 03:42:23',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(9,'Employee Warnings',' General',NULL,'2024-12-13 10:19:34','2024-12-13 10:19:34','2024-12-13 10:19:34','2024-12-13 10:19:34',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(10,'Promote intern to staff',' General',NULL,'2025-02-03 05:50:19','2025-02-03 05:50:19','2025-02-03 05:50:19','2025-02-03 05:50:19',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(11,'Change Work Shift',' General',NULL,'2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20','2025-02-08 07:12:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exchange_rates`
--

DROP TABLE IF EXISTS `exchange_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exchange_rates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `base_currency` varchar(10) DEFAULT NULL,
  `quoted_currency` varchar(10) DEFAULT NULL,
  `rate` decimal(15,6) DEFAULT NULL,
  `x_date` date DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_user` varchar(100) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `buy_rate` decimal(15,6) DEFAULT NULL,
  `sell_rate` decimal(15,6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exchange_rates`
--

LOCK TABLES `exchange_rates` WRITE;
/*!40000 ALTER TABLE `exchange_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `exchange_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exit_form_items`
--

DROP TABLE IF EXISTS `exit_form_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exit_form_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `form_id` int(11) DEFAULT NULL,
  `check_point_id` int(11) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `settled` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `item_type` varchar(35) DEFAULT 'general',
  `status_id` int(11) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `name` varchar(250) DEFAULT NULL,
  `category` varchar(250) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exit_form_items`
--

LOCK TABLES `exit_form_items` WRITE;
/*!40000 ALTER TABLE `exit_form_items` DISABLE KEYS */;
INSERT INTO `exit_form_items` VALUES
(1,2,1,3000000,'borrow helmet',NULL,'2024-12-16 04:06:36','2024-12-16 04:06:36','2024-12-16 04:06:36','2024-12-16 04:06:36',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'á˜á½á€áŸá»áœááŸ’áá·á—á¶á–',NULL,NULL),
(2,2,2,10000,'borrow',NULL,'2024-12-16 04:13:05','2024-12-16 04:13:05','2024-12-16 04:13:05','2024-12-16 04:13:05',NULL,NULL,NULL,NULL,1,'','general',NULL,NULL,'áŸáŸ€áœá—áŸ…á€ááŸ‹ááŸ’ášá¶',NULL,NULL),
(3,2,2,10000,'borrow',NULL,'2024-12-16 04:14:50','2024-12-16 04:14:50','2024-12-16 04:14:50','2024-12-16 04:14:50',NULL,NULL,NULL,NULL,1,'','general',NULL,NULL,'áŸáŸ€áœá—áŸ…á€ááŸ‹ááŸ’ášá¶',NULL,NULL),
(4,2,5,10000,'borrow',NULL,'2024-12-16 04:20:05','2024-12-16 04:20:05','2024-12-16 04:20:05','2024-12-16 04:20:05',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'á¢á¶áœá€áŸ’ášáŸ…',NULL,NULL),
(5,2,4,9000,'borrow',NULL,'2024-12-16 04:48:18','2024-12-16 04:48:18','2024-12-16 04:48:18','2024-12-16 04:48:18',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'á¢á¶áœá™áºá',NULL,NULL),
(7,2,3,9000000,'test',NULL,'2024-12-16 04:53:28','2024-12-16 04:53:28','2024-12-16 04:53:28','2024-12-16 04:53:28',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'ID Card',NULL,NULL),
(8,2,1,90000,'borrow',NULL,'2024-12-16 04:54:18','2024-12-16 04:54:18','2024-12-16 04:54:18','2024-12-16 04:54:18',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'á˜á½á€áŸá»áœááŸ’áá·á—á¶á–',NULL,NULL),
(9,2,2,90000,'borrow',NULL,'2024-12-16 04:54:56','2024-12-16 04:54:56','2024-12-16 04:54:56','2024-12-16 04:54:56',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'áŸáŸ€áœá—áŸ…á€ááŸ‹ááŸ’ášá¶',NULL,NULL),
(10,2,4,30000,'borrow',NULL,'2024-12-16 04:56:10','2024-12-16 04:56:10','2024-12-16 04:56:10','2024-12-16 04:56:10',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'á¢á¶áœá™áºá',NULL,NULL),
(11,2,6,90000,'borrow',NULL,'2024-12-16 04:56:27','2024-12-16 04:56:27','2024-12-16 04:56:27','2024-12-16 04:56:27',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'ááŸ’ášá¶áˆáŸ’á˜áŸ„áŸ‡',NULL,NULL),
(12,2,8,8000000,'borrows',NULL,'2024-12-16 04:56:43','2024-12-16 04:56:43','2024-12-16 04:56:43','2024-12-16 04:56:43',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'á¯á€áŸá¶ášá€á˜áŸ’á…á¸',NULL,NULL),
(13,3,8,9000000,'borrow',NULL,'2024-12-17 06:39:28','2024-12-17 06:39:28','2024-12-17 06:39:28','2024-12-17 06:39:28',NULL,NULL,NULL,NULL,1,NULL,'general',NULL,NULL,'á¯á€áŸá¶ášá€á˜áŸ’á…á¸',NULL,NULL),
(14,7,1,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á˜á½á€áŸá»áœááŸ’áá·á—á¶á–',NULL,NULL),
(15,7,2,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'document',1,'KHR','áŸáŸ€áœá—áŸ…á€ááŸ‹ááŸ’ášá¶',NULL,NULL),
(16,7,3,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','ID Card',NULL,NULL),
(17,7,4,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á¢á¶áœá™áºá',NULL,NULL),
(18,7,5,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á¢á¶áœá€áŸ’ášáŸ…',NULL,NULL),
(19,7,6,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','ááŸ’ášá¶áˆáŸ’á˜áŸ„áŸ‡',NULL,NULL),
(20,7,7,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á”áŸ’ášá‚á›áŸ‹áŸáŸŠá¸á˜á€á¶á',NULL,NULL),
(21,7,8,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'document',1,'KHR','á¯á€áŸá¶ášá€á˜áŸ’á…á¸',NULL,NULL),
(22,7,9,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'general',1,'KHR','á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–',NULL,NULL),
(23,7,10,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á¶áá¶á”',NULL,NULL),
(24,7,11,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','ááŸ’ášá¶á€áŸ’ášá»á˜á áŸŠá»á“',NULL,NULL),
(25,7,12,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'document',1,'KHR','ášá”á¶á™á€á¶ášááŸá•áŸ’á‘áŸášá€á¶ášá„á¶ášá…á»á„á€áŸ’ášáŸ„á™',NULL,NULL),
(26,7,13,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á¼á“áŸáŸ„áŠáŸ‚á›á‡áŸ†á–á¶á€áŸ‹áŸ– á€á¶ášá·á™á¶á›áŸá™, á‘á¼áŠáŸ‚á€ ,á‘á¼áŠá¶á€áŸ‹á¯á€áŸá¶áš áŸ”á›áŸ”',NULL,NULL),
(27,7,14,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á»áŸ†á–áŸ’á™á¼á‘áŸáš Laptop',NULL,NULL),
(28,7,15,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á€á¶ášá‘á¼á‘á¶ááŸ‹á”áŸ’ášá¶á€áŸ‹á€á˜áŸ’á…á¸',NULL,NULL),
(29,7,16,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á€á¶ášá•á¶á€á–á·á“áŸá™á›á¾á€á·á…áŸ’á…áŸá“áŸ’á™á¶á€á¶ášá„á¶áš',NULL,NULL),
(30,7,17,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹áŸáŸ†áá„á›á¾á€á¶ášá€áŸá„á”á“áŸ’á›áŸ†',NULL,NULL),
(31,7,18,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'general',1,'KHR','á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–',NULL,NULL),
(32,7,19,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á‚áá“á¸á¢áŸŠá¸á˜áŸ‚á›ááŸ’ášá¼áœá”á¶á“áŠá€á…áŸá‰',NULL,NULL),
(33,7,20,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á¶ášá›á»á”á…áŸ„á›á’á¶á“á¶ášáŸ‰á¶á”áŸ‹ášá„ á“á·á„á€á¶á',NULL,NULL),
(34,7,21,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á¶ášáˆá”áŸ‹áŸá˜áŸ’ášá¶á€á”áŸ’ášá…á¶áŸ†á†áŸ’á“á¶áŸ† áŸá›áŸ‹ á¬á‡áŸ†á–á¶á€áŸ‹',NULL,NULL),
(35,7,22,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹áŸáŸ„á’á“á“á·áœááŸ’áá“áŸáŸ£%',NULL,NULL),
(36,7,23,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹áŸáŸ„á’á“á“á·áœááŸ’áá“áŸáŸ¥%',NULL,NULL),
(37,7,24,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹á”áŸ€áœááŸ’áŸ á…áŸ†á“á½á“ááŸ’á„áŸƒá€á¶ášá„á¶áš',NULL,NULL),
(38,7,25,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹á‡á½á›á˜áŸ‰á¼áá¼',NULL,NULL),
(39,7,26,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹á›á¾á€á‘á¹á€á…á·ááŸ’á',NULL,NULL),
(40,7,27,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á‡á¶á”áŸ‹á€á·á…áŸ’á…áŸá“áŸ’á™á¶áœá‚áŸ’á‚á”ááŸ’áá»áŸ‡á”ááŸ’áá¶á›',NULL,NULL),
(41,7,28,0,'N/A',NULL,'2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38','2025-01-12 06:39:38',1,1,'Admin','Admin',1,NULL,'general',1,'KHR','á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–',NULL,NULL),
(42,8,1,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á˜á½á€áŸá»áœááŸ’áá·á—á¶á–',NULL,NULL),
(43,8,2,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'document',1,'KHR','áŸáŸ€áœá—áŸ…á€ááŸ‹ááŸ’ášá¶',NULL,NULL),
(44,8,3,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','ID Card',NULL,NULL),
(45,8,4,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á¢á¶áœá™áºá',NULL,NULL),
(46,8,5,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á¢á¶áœá€áŸ’ášáŸ…',NULL,NULL),
(47,8,6,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','ááŸ’ášá¶áˆáŸ’á˜áŸ„áŸ‡',NULL,NULL),
(48,8,7,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á”áŸ’ášá‚á›áŸ‹áŸáŸŠá¸á˜á€á¶á',NULL,NULL),
(49,8,8,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'document',1,'KHR','á¯á€áŸá¶ášá€á˜áŸ’á…á¸',NULL,NULL),
(50,8,9,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'general',1,'KHR','á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–',NULL,NULL),
(51,8,10,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á¶áá¶á”',NULL,NULL),
(52,8,11,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','ááŸ’ášá¶á€áŸ’ášá»á˜á áŸŠá»á“',NULL,NULL),
(53,8,12,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'document',1,'KHR','ášá”á¶á™á€á¶ášááŸá•áŸ’á‘áŸášá€á¶ášá„á¶ášá…á»á„á€áŸ’ášáŸ„á™',NULL,NULL),
(54,8,13,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á¼á“áŸáŸ„áŠáŸ‚á›á‡áŸ†á–á¶á€áŸ‹áŸ– á€á¶ášá·á™á¶á›áŸá™, á‘á¼áŠáŸ‚á€ ,á‘á¼áŠá¶á€áŸ‹á¯á€áŸá¶áš áŸ”á›áŸ”',NULL,NULL),
(55,8,14,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á»áŸ†á–áŸ’á™á¼á‘áŸáš Laptop',NULL,NULL),
(56,8,15,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á€á¶ášá‘á¼á‘á¶ááŸ‹á”áŸ’ášá¶á€áŸ‹á€á˜áŸ’á…á¸',NULL,NULL),
(57,8,16,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á€á¶ášá•á¶á€á–á·á“áŸá™á›á¾á€á·á…áŸ’á…áŸá“áŸ’á™á¶á€á¶ášá„á¶áš',NULL,NULL),
(58,8,17,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹áŸáŸ†áá„á›á¾á€á¶ášá€áŸá„á”á“áŸ’á›áŸ†',NULL,NULL),
(59,8,18,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'general',1,'KHR','á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–',NULL,NULL),
(60,8,19,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á‚áá“á¸á¢áŸŠá¸á˜áŸ‚á›ááŸ’ášá¼áœá”á¶á“áŠá€á…áŸá‰',NULL,NULL),
(61,8,20,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á¶ášá›á»á”á…áŸ„á›á’á¶á“á¶ášáŸ‰á¶á”áŸ‹ášá„ á“á·á„á€á¶á',NULL,NULL),
(62,8,21,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á€á¶ášáˆá”áŸ‹áŸá˜áŸ’ášá¶á€á”áŸ’ášá…á¶áŸ†á†áŸ’á“á¶áŸ† áŸá›áŸ‹ á¬á‡áŸ†á–á¶á€áŸ‹',NULL,NULL),
(63,8,22,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹áŸáŸ„á’á“á“á·áœááŸ’áá“áŸáŸ£%',NULL,NULL),
(64,8,23,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹áŸáŸ„á’á“á“á·áœááŸ’áá“áŸáŸ¥%',NULL,NULL),
(65,8,24,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹á”áŸ€áœááŸ’áŸ á…áŸ†á“á½á“ááŸ’á„áŸƒá€á¶ášá„á¶áš',NULL,NULL),
(66,8,25,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹á‡á½á›á˜áŸ‰á¼áá¼',NULL,NULL),
(67,8,26,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'loan',1,'KHR','á”áŸ’ášá¶á€áŸ‹á›á¾á€á‘á¹á€á…á·ááŸ’á',NULL,NULL),
(68,8,27,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'item',1,'KHR','á‡á¶á”áŸ‹á€á·á…áŸ’á…áŸá“áŸ’á™á¶áœá‚áŸ’á‚á”ááŸ’áá»áŸ‡á”ááŸ’áá¶á›',NULL,NULL),
(69,8,28,0,'N/A',NULL,'2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24','2025-01-12 06:40:24',1,1,'Admin','Admin',1,NULL,'general',1,'KHR','á•áŸ’áŸáŸá„áŸ— á…á¼ášášáŸ€á”ášá¶á”áŸ‹áŸ–',NULL,NULL),
(70,10,29,0,NULL,NULL,'2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','General',1,NULL,'Asad','á”áŸá¡á¶á’á·á€á¶áš',1),
(71,10,30,0,NULL,NULL,'2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','General',0,NULL,'asdsadsad','á”áŸá¡á¶á’á·á€á¶áš',1),
(72,10,31,0,NULL,NULL,'2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','General',1,NULL,'sadsadsad','á˜á“áŸ’ášáŸ’áá¸á’á“á’á¶á“á˜á“á»áŸáŸ’áŸ',3),
(73,10,32,0,NULL,NULL,'2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','General',1,NULL,'sdsaddsd','á˜á“áŸ’ášáŸ’áá¸á’á“á’á¶á“á˜á“á»áŸáŸ’áŸ',3),
(74,10,33,0,NULL,NULL,'2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11','2025-01-18 10:24:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','General',1,NULL,'asdsadsadsd','á˜á“áŸ’ášáŸ’áá¸á’á“á’á¶á“á˜á“á»áŸáŸ’áŸ',3);
/*!40000 ALTER TABLE `exit_form_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exit_forms`
--

DROP TABLE IF EXISTS `exit_forms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exit_forms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `status` int(11) DEFAULT NULL COMMENT '1. Done 2.Not Yet\r\n',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `is_finished` tinyint(4) DEFAULT 0 COMMENT '1= Finished, 0=Pending',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exit_forms`
--

LOCK TABLES `exit_forms` WRITE;
/*!40000 ALTER TABLE `exit_forms` DISABLE KEYS */;
INSERT INTO `exit_forms` VALUES
(2,1,'áŸá˜áŸ’á—á¶ášáŸˆááŸ’á…á¸á€áŸ’ášá»á˜á áŸŠá»á“','borrows',2,'2024-12-16 03:58:05','2024-12-16 03:58:05','2024-12-16 03:58:05','2024-12-16 03:58:05',NULL,NULL,NULL,NULL,NULL,NULL,0),
(3,1,'á¯á€áŸá¶ášá•áŸ’áŸáŸá„áŸ—á‘áŸ€á','borrows',1,'2024-12-16 04:00:54','2024-12-16 04:00:54','2024-12-16 04:00:54','2024-12-16 04:00:54',NULL,NULL,NULL,NULL,NULL,NULL,0),
(4,3,'á˜á’áŸ’á™áŸ„á”á¶á™á’áŸ’áœá¾áŠáŸ†áá¾áš','borrowed',2,'2024-12-17 04:40:27','2024-12-17 04:40:27','2024-12-17 04:40:27','2024-12-17 04:40:27',NULL,NULL,NULL,NULL,NULL,NULL,0),
(10,6,'sadsadsadsafdsFDGDGG',NULL,NULL,'2025-01-18 10:24:11','2025-02-10 13:16:35','2025-01-18 10:24:11','2025-01-18 10:24:11',1,1,'Admin','Admin','p÷’çIH4’Øƒ8Ìwá',1,1);
/*!40000 ALTER TABLE `exit_forms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `experience`
--

DROP TABLE IF EXISTS `experience`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `experience` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `employees_id` int(11) DEFAULT NULL,
  `person_id` int(11) DEFAULT NULL,
  `period_type` varchar(25) NOT NULL,
  `name` varchar(25) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `organization` varchar(100) DEFAULT NULL,
  `position` varchar(255) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `update_user` varchar(100) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `experience`
--

LOCK TABLES `experience` WRITE;
/*!40000 ALTER TABLE `experience` DISABLE KEYS */;
/*!40000 ALTER TABLE `experience` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ext_partners`
--

DROP TABLE IF EXISTS `ext_partners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ext_partners` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(250) DEFAULT NULL,
  `api_key` varchar(1000) DEFAULT NULL,
  `api_secret` varchar(250) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ext_partners`
--

LOCK TABLES `ext_partners` WRITE;
/*!40000 ALTER TABLE `ext_partners` DISABLE KEYS */;
INSERT INTO `ext_partners` VALUES
(1,'Vatanak Bank','e0829383bbf778fbfaed7f72d13a3bd0','0c2aab740bce5cc362ae4c23d88cc6c1ec25ba7215317a2b7b6e8b37b3dafa16','Admin',1,NULL,'2024-11-13 06:15:27',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `ext_partners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `general_tracks`
--

DROP TABLE IF EXISTS `general_tracks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `general_tracks` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `branch_id` int(10) NOT NULL,
  `description` varchar(350) NOT NULL,
  `target_table` varchar(50) NOT NULL,
  `pk_field` varchar(50) DEFAULT '',
  `pk_value` varchar(100) DEFAULT '',
  `action_name` varchar(50) NOT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(10) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(10) DEFAULT NULL,
  `pk_field_type` varchar(20) DEFAULT 'int' COMMENT 'int | binary16 | string',
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1344 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `general_tracks`
--

LOCK TABLES `general_tracks` WRITE;
/*!40000 ALTER TABLE `general_tracks` DISABLE KEYS */;
/*!40000 ALTER TABLE `general_tracks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `holiday_types`
--

DROP TABLE IF EXISTS `holiday_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `holiday_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `holiday_types`
--

LOCK TABLES `holiday_types` WRITE;
/*!40000 ALTER TABLE `holiday_types` DISABLE KEYS */;
INSERT INTO `holiday_types` VALUES
(1,'Public Holiday','2024-11-08 07:42:38','2024-11-08 07:42:38','2024-11-08 07:42:38','2024-11-08 07:42:38',NULL,NULL,NULL,NULL,NULL,''),
(2,'Private Holiday','2024-11-08 07:42:53','2024-11-08 07:42:53','2024-11-08 07:42:53','2024-11-08 07:42:53',NULL,NULL,NULL,NULL,NULL,'');
/*!40000 ALTER TABLE `holiday_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `holidays`
--

DROP TABLE IF EXISTS `holidays`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `holidays` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `holiday_type_id` int(11) NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `holidays`
--

LOCK TABLES `holidays` WRITE;
/*!40000 ALTER TABLE `holidays` DISABLE KEYS */;
INSERT INTO `holidays` VALUES
(1,1,'á‘á·áœá¶á…á¼á›á†áŸ’á“á¶áŸ†áŸá€á›','2024-01-01','2024-01-01','áŸ áŸ¡ á˜á€ášá¶áŸ–   á‘á·áœá¶á…á¼á›á†áŸ’á“á¶áŸ†áŸá€á›','2024-11-12 01:29:30','2024-11-12 01:29:30',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,1,'á‘á·áœá¶á‡áŸá™á‡á˜áŸ’á“áŸ‡á”áŸ’ášá¶áŸ†á–á¸ášá˜á€ášá¶','2024-07-07','2024-01-07','áŸ áŸ§ á˜á€ášá¶áŸ–   á‘á·áœá¶á‡áŸá™á‡á˜áŸ’á“áŸ‡á›á¾ášá”á”á”áŸ’ášá›áŸá™á–á¼á‡áŸá¶áŸá“áŸ','2024-11-12 01:30:24','2024-11-12 01:30:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,1,'á‘á·áœá¶á¢á“áŸ’áášá‡á¶áá·á“á¶ášá¸','2024-03-08','2024-03-08','áŸ áŸ¨ á˜á¸á“á¶áŸ–    á‘á·áœá¶á¢á“áŸ’áášá‡á¶áá·á“á¶ášá¸','2024-11-12 01:31:04','2024-11-12 01:31:04',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,1,'á”á»ááŸ’á™á…á¼á›á†áŸ’á“á¶áŸ†ááŸ’á˜á¸á”áŸ’ášá–áŸƒáá¸ááŸ’á˜áŸ‚áš','2024-04-13','2024-04-16','áŸ¡áŸ£áŸ¡áŸ¤áŸ¡áŸ¥áŸ¡áŸ¦ á˜áŸáŸá¶áŸ– á”á»ááŸ’á™á…á¼á›á†áŸ’á“á¶áŸ†ááŸ’á˜á¸á”áŸ’ášá–áŸƒáá¸ááŸ’á˜áŸ‚áš','2024-11-12 01:31:43','2024-11-12 01:31:43',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,1,'á‘á·áœá¶á–á›á€á˜áŸ’á˜á¢á“áŸ’áášá‡á¶áá·','2024-05-01','2024-05-01','áŸ áŸ¡ á§áŸá—á¶áŸ– á‘á·áœá¶á–á›á€á˜áŸ’á˜á¢á“áŸ’áášá‡á¶áá·','2024-11-12 01:32:13','2024-11-12 01:32:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,1,'á…á˜áŸ’ášá¾á“á–áŸ’ášáŸ‡á‡á“áŸ’á˜â€‹â€‹áŸá˜áŸ’ááŸá…','2024-05-14','2024-05-14','áŸ¡áŸ¤ á§áŸá—á¶áŸ– á–áŸ’ášáŸ‡ášá¶á‡á–á·á’á¸á”á»ááŸ’á™á…á˜áŸ’ášá¾á“á–áŸ’ášáŸ‡á‡á“áŸ’á˜ á–áŸ’ášáŸ‡á€ášá»áá¶ á–áŸ’ášáŸ‡á”á¶á‘áŸá˜áŸ’ááŸá…á–áŸ’ášáŸ‡á”ášá˜á“á¶á á“ášáŸ„ááŸ’áá˜ áŸá¸á á˜á»á“á¸','2024-11-12 01:34:28','2024-11-12 01:34:28',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(7,1,'á–á·á’á¸á”á»ááŸ’á™áœá·áŸá¶áá”á¼á‡á¶','2024-05-22','2024-05-22','áŸ¢áŸ¢ á§áŸá—á¶áŸ– á–á·á’á¸á”á»ááŸ’á™áœá·áŸá¶áá”á¼á‡á¶','2024-11-12 01:35:27','2024-11-12 01:35:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,1,'á–áŸ’ášáŸ‡ášá¶á‡á–á·á’á¸á…áŸ’ášááŸ‹á–áŸ’ášáŸ‡á“á„áŸ’á‚áŸá›','2024-05-26','2024-05-26','áŸ¢áŸ¦ á§áŸá—á¶áŸ– á–áŸ’ášáŸ‡ášá¶á‡á–á·á’á¸á…áŸ’ášááŸ‹á–áŸ’ášáŸ‡á“á„áŸ’á‚áŸá›','2024-11-12 01:36:00','2024-11-12 01:36:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(9,1,'á…á˜áŸ’ášá¾á“á–áŸ’ášáŸ‡á‡á“áŸ’á˜á“ášáŸ„ááŸ’áá˜á˜á»á“á·á“á¶á','2024-06-18','2024-06-18','áŸ¡áŸ¨ á˜á·áá»á“á¶áŸ–   á–áŸ’ášáŸ‡ášá¶á‡á–á·á’á¸á”á»ááŸ’á™á…á˜áŸ’ášá¾á“á–áŸ’ášáŸ‡á‡á“áŸ’á˜ áŸá˜áŸ’ááŸá…á–áŸ’ášáŸ‡á˜á á¶á€áŸ’áŸááŸ’ášá¸ á–áŸ’ášáŸ‡áœášášá¶á‡á˜á¶áá¶ á“ášáŸ„ááŸ’áá˜ á˜á»á“á·á“á¶áâ€‹ áŸá¸á á“á»','2024-11-12 01:37:17','2024-11-12 01:37:17',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(10,1,'á‘á·áœá¶á”áŸ’ášá€á¶áŸášáŠáŸ’á‹á’á˜áŸ’á˜á“á»á‰áŸ’á‰','2024-09-24','2024-09-24','áŸ¢áŸ¤ á€á‰áŸ’á‰á¶áŸ–   á‘á·áœá¶á”áŸ’ášá€á¶áŸášáŠáŸ’á‹á’á˜áŸ’á˜á“á»á‰áŸ’á‰','2024-11-12 01:45:58','2024-11-12 01:45:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(11,1,'á–á·á’á¸á”á»ááŸ’á™á—áŸ’á‡á»áŸ†á”á·ááŸ’áŒ','2024-10-01','2024-10-03','áŸ áŸ¡áŸ áŸ¢áŸ áŸ£ áá»á›á¶áŸ– á–á·á’á¸á”á»ááŸ’á™á—áŸ’á‡á»áŸ†á”á·ááŸ’áŒ','2024-11-12 01:46:25','2024-11-12 01:46:25',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(12,1,'á–á·á’á¸á‚áŸ„ášá–á–áŸ’ášáŸ‡áœá·á‰áŸ’á‰á¶áá€áŸ’áá“áŸ’á‹','2024-10-15','2024-10-15','áŸ¡áŸ¥ áá»á›á¶áŸ–  á‘á·áœá¶á”áŸ’ášá¶ášá–áŸ’á‹á–á·á’á¸á‚áŸ„ášá–á–áŸ’ášáŸ‡áœá·á‰áŸ’á‰á¶áá€áŸ’áá“áŸ’á‹ á–áŸ’ášáŸ‡á€ášá»áá¶ á–áŸ’ášáŸ‡á”á¶á‘áŸá˜áŸ’ááŸá…á–áŸ’ášáŸ‡ á“ášáŸ„ááŸ’áá˜ áŸá¸á á“á» á–áŸ’ášáŸ‡á˜á á¶áœá¸ášá€áŸ’áŸááŸ’áš á–áŸ’ášáŸ‡áœášášá¶á‡á”á·áá¶á¯á€ášá¶á‡áŸ’á™ á”á¼ášáá—á¶á–á‘á¹á€áŠá¸ á“á·á„á¯á€á—á¶á–á‡á¶áá·ááŸ’á˜áŸ‚áš á–áŸ’ášáŸ‡á”ášá˜ášáá“á€áŸ„áŠáŸ’á‹','2024-11-12 01:47:31','2024-11-12 01:47:31',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(13,1,'á–áŸ’ášáŸ‡ášá¶á‡á–á·á’á¸á‚áŸ’ášá„á–áŸ’ášáŸ‡á”ášá˜ášá¶á‡áŸá˜áŸ’á”ááŸ’áá·','2024-10-29','2024-10-29','áŸ¢áŸ© áá»á›á¶áŸ–  á–áŸ’ášáŸ‡ášá¶á‡á–á·á’á¸á‚áŸ’ášá„á–áŸ’ášáŸ‡á”ášá˜ášá¶á‡áŸá˜áŸ’á”ááŸ’áá· ášá”áŸáŸ‹ á–áŸ’ášáŸ‡á€ášá»áá¶ á–áŸ’ášáŸ‡á”á¶á‘áŸá˜áŸ’ááŸá…á–áŸ’ášáŸ‡á”ášá˜á“á¶á á“ášáŸ„ááŸ’áá˜ áŸá¸á á˜á»á“á¸ á–áŸ’ášáŸ‡á˜á á¶á€áŸ’áŸááŸ’ášá“áŸƒá–áŸ’ášáŸ‡ášá¶á‡á¶áá¶á…á€áŸ’ášá€á˜áŸ’á–á»á‡á¶','2024-11-12 01:48:49','2024-11-12 01:48:49',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(14,1,'á”á»ááŸ’á™á¯á€ášá¶á‡áŸ’á™á‡á¶áá·','2024-11-09','2024-11-09','áŸ áŸ© áœá·á…áŸ’á†á·á€á¶áŸ–  á”á»ááŸ’á™á¯á€ášá¶á‡áŸ’á™á‡á¶áá·','2024-11-12 01:49:14','2024-11-12 01:49:14',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(15,1,'á–áŸ’ášáŸ‡ášá¶á‡á–á·á’á¸á”á»ááŸ’á™á¢á»áŸ†á‘á¼á€','2024-11-14','2024-11-16','áŸ¡áŸ¤áŸ¡áŸ¥áŸ¡áŸ¦ áœá·á…áŸ’á†á·á€á¶áŸ– á–áŸ’ášáŸ‡ášá¶á‡á–á·á’á¸á”á»ááŸ’á™á¢á»áŸ†á‘á¼á€ á”ááŸ’ááŸ‚áá”áŸ’ášá‘á¸á” á“á·á„áŸáŸ†á–áŸ‡á–áŸ’ášáŸ‡ááŸ‚á¢á€á¢áŸ†á”á»á€','2024-11-12 01:49:50','2024-11-12 01:49:50',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(16,1,'á‘á·áœá¶áŸá“áŸ’áá·á—á¶á– á“áŸ…á€á˜áŸ’á–á»á‡á¶','2024-12-29','2024-12-29','áŸ¢áŸ©á’áŸ’á“á¼áŸ– á‘á·áœá¶áŸá“áŸ’áá·á—á¶á– á“áŸ…á€á˜áŸ’á–á»á‡á¶','2024-11-12 01:50:16','2024-11-12 01:50:16',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `holidays` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imported_files`
--

DROP TABLE IF EXISTS `imported_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `imported_files` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `file_name` varchar(200) DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `imported_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imported_files`
--

LOCK TABLES `imported_files` WRITE;
/*!40000 ALTER TABLE `imported_files` DISABLE KEYS */;
INSERT INTO `imported_files` VALUES
(1,'New Student','1_6539cb87ec0dc_20231026_091031.xlsx','xlsx','2023-10-26','2023-10-26 09:14:32','2023-10-26 09:14:32',1,1,'Samsethy','Samsethy',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,'New Student','1_655450cfacf65_20231115_121107.xlsx','xlsx','2023-11-15','2023-11-15 12:02:07','2023-11-15 12:02:07',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,'New Student','1_65545fe7814ff_20231115_011131.xlsx','xlsx','2023-11-15','2023-11-15 13:06:31','2023-11-15 13:06:31',5,5,'Sov Sokheng','Sov Sokheng',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `imported_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_levels`
--

DROP TABLE IF EXISTS `job_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_levels` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `description` varchar(300) DEFAULT NULL,
  `rank` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_levels`
--

LOCK TABLES `job_levels` WRITE;
/*!40000 ALTER TABLE `job_levels` DISABLE KEYS */;
INSERT INTO `job_levels` VALUES
(1,'Board of Directors','The top governing body responsible for overseeing the organizations mission strategy and governance.',1,'2024-12-05 05:30:07','2024-12-06 08:27:01',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin'),
(2,'Chief Executive Officer','The highest-ranking executive in the company accountable to the Board.',2,'2024-12-05 05:30:35','2024-12-05 06:04:48',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin'),
(3,'Vice President','Senior executive responsible for managing specific business units or departments.',3,'2024-12-05 05:34:54','2024-12-05 06:05:00',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin'),
(4,'Head of Department','Leader of a specific department eg HR IT Finance',4,'2024-12-05 05:35:53','2024-12-05 05:41:45',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin'),
(5,'Manager','Oversees day-to-day operations of teams within a department.',5,'2024-12-05 05:38:02','2024-12-05 07:49:04',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin'),
(6,'Technician','Skilled professionals executing specific specialized tasks within the organization.',6,'2024-12-05 05:38:49','2024-12-05 07:46:12',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin'),
(7,'Staff','Provides essential administrative or operational support to the company.',7,'2024-12-05 05:39:10','2024-12-05 07:45:39',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin'),
(8,'Intern','Entry-level participant gaining hands-on experience in the organization.',8,'2024-12-05 07:45:52','2024-12-05 07:45:52',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin'),
(9,'Probation','start learn',9,'2024-12-05 08:11:48','2024-12-05 08:11:48',1,'p÷’çIH4’Øƒ8Ìwá',1,1,'Admin','Admin');
/*!40000 ALTER TABLE `job_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `last_gc_time`
--

DROP TABLE IF EXISTS `last_gc_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `last_gc_time` (
  `last_gc_time` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `id` int(11) NOT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `last_gc_time`
--

LOCK TABLES `last_gc_time` WRITE;
/*!40000 ALTER TABLE `last_gc_time` DISABLE KEYS */;
INSERT INTO `last_gc_time` VALUES
('2025-02-21 06:13:56.000000',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `last_gc_time` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_changes`
--

DROP TABLE IF EXISTS `leave_changes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_changes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `leave_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_changes`
--

LOCK TABLES `leave_changes` WRITE;
/*!40000 ALTER TABLE `leave_changes` DISABLE KEYS */;
/*!40000 ALTER TABLE `leave_changes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_statuses`
--

DROP TABLE IF EXISTS `leave_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_statuses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(20) DEFAULT NULL,
  `code` varchar(20) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_statuses`
--

LOCK TABLES `leave_statuses` WRITE;
/*!40000 ALTER TABLE `leave_statuses` DISABLE KEYS */;
INSERT INTO `leave_statuses` VALUES
(1,'Pending','Pending','p÷’çIH4’Øƒ8Ìwá'),
(2,'Approved','Approved','p÷’çIH4’Øƒ8Ìwá'),
(3,'Rejected','Rejected','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `leave_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_types`
--

DROP TABLE IF EXISTS `leave_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `description` varchar(250) DEFAULT NULL,
  `max_days` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_types`
--

LOCK TABLES `leave_types` WRITE;
/*!40000 ALTER TABLE `leave_types` DISABLE KEYS */;
INSERT INTO `leave_types` VALUES
(1,'Sick Leave','Leave for illness or medical emergencies',10,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(2,'Vacation Leave','Annual vacation leave',15,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(3,'Maternity Leave','Leave for maternity',90,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(4,'Paternity Leave','Leave for paternity',10,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(5,'Bereavement Leave','Leave for attending to a family death',5,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `leave_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leaves`
--

DROP TABLE IF EXISTS `leaves`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `leaves` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `leave_type_id` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `status_id` int(11) NOT NULL DEFAULT 1 COMMENT '1=pending, 2=approved, 3=reject',
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leaves`
--

LOCK TABLES `leaves` WRITE;
/*!40000 ALTER TABLE `leaves` DISABLE KEYS */;
INSERT INTO `leaves` VALUES
(1,4,4,'2024-09-01','2024-10-01','Samll break',2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-15 10:01:41','2024-10-15 10:01:41','2024-10-15 10:01:41','2024-10-15 10:01:41',1,1,'Admin','Admin'),
(2,2,1,'2024-10-15','2024-10-16','Sick',2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-15 10:02:39','2024-10-15 10:02:39','2024-10-15 10:02:39','2024-10-15 10:02:39',1,1,'Admin','Admin'),
(3,3,2,'2024-10-15','2024-10-16','Day of',2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-15 10:06:21','2024-10-15 10:06:21','2024-10-15 10:06:21','2024-10-15 10:06:21',1,1,'Admin','Admin'),
(4,8,3,'2024-10-17','2024-10-18','qwer',2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-17 05:18:29','2024-10-17 05:18:29','2024-10-17 05:18:29','2024-10-17 05:18:29',1,1,'Admin','Admin'),
(5,7,4,'2024-10-17','2024-10-18','kjhgf',2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-17 05:18:54','2024-10-17 05:18:54','2024-10-17 05:18:54','2024-10-17 05:18:54',1,1,'Admin','Admin'),
(6,1,1,'2024-10-17','2024-10-18','cold',2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-17 07:37:47','2024-10-17 07:37:47','2024-10-17 07:37:47','2024-10-17 07:37:47',1,1,'Admin','Admin'),
(7,9,1,'2024-10-17','2024-10-17','headache',2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-17 08:56:00','2024-10-17 08:56:00','2024-10-17 08:56:00','2024-10-17 08:56:00',1,1,'Admin','Admin'),
(8,1,1,'2024-10-22','2024-10-23','Sick',2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-22 01:52:20','2024-10-22 01:52:20','2024-10-22 01:52:20','2024-10-26 03:45:39',1,1,'Admin','Admin'),
(9,10,2,'2024-10-28','2024-10-31',NULL,2,'p÷’çIH4’Øƒ8Ìwá',1,'2024-10-28 09:12:16','2024-10-28 09:12:16','2024-10-28 09:12:16','2024-10-28 09:12:16',1,1,'Admin','Admin'),
(10,1,1,'2024-11-21','2024-11-22','go hospital',1,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-21 01:56:03','2024-11-21 01:56:03','2024-11-21 01:56:03','2024-11-21 01:56:03',1,1,'Admin','Admin'),
(11,1,1,'2024-11-27','2024-11-28','go hospital',1,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 02:04:41','2024-11-27 02:04:41','2024-11-27 02:04:41','2024-11-27 02:04:41',1,1,'Admin','Admin'),
(12,7,2,'2024-11-27','2024-11-27','Day of',1,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 02:05:15','2024-11-27 02:05:15','2024-11-27 02:05:15','2024-11-27 02:05:15',1,1,'Admin','Admin'),
(13,11,2,'2024-11-27','2024-11-29','Go Home Town',1,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 02:14:13','2024-11-27 03:51:33','2024-11-27 02:14:13','2024-11-27 02:14:13',1,1,'Admin','Admin'),
(15,4,2,'2024-11-27','2024-11-30','Go Home Town',1,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-27 08:34:14','2024-11-27 08:34:14','2024-11-27 08:34:14','2024-11-27 08:34:14',1,1,'Admin','Admin'),
(16,9,1,'2024-11-30','2024-12-01','Sick',1,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-30 01:59:31','2024-11-30 01:59:31','2024-11-30 01:59:31','2024-11-30 01:59:31',1,1,'Admin','Admin'),
(17,8,2,'2024-12-02','2024-12-03','Go Home Town',1,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-02 08:22:39','2024-12-02 08:22:39','2024-12-02 08:22:39','2024-12-02 08:22:39',1,1,'Admin','Admin'),
(19,4,2,'2024-12-14','2024-12-14','Go Home Town',1,'p÷’çIH4’Øƒ8Ìwá',1,'2024-12-14 01:40:23','2024-12-14 01:40:23','2024-12-14 01:40:23','2024-12-14 01:40:23',1,1,'Admin','Admin');
/*!40000 ALTER TABLE `leaves` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loc_cities`
--

DROP TABLE IF EXISTS `loc_cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `loc_cities` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `country_id` bigint(20) unsigned NOT NULL,
  `name` varchar(150) NOT NULL,
  `name_kh` varchar(150) DEFAULT NULL,
  `is_capital` tinyint(4) DEFAULT 0,
  `create_user` varchar(50) DEFAULT '',
  `create_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(35) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `loc_lat` decimal(10,2) DEFAULT NULL,
  `loc_lng` decimal(10,2) DEFAULT NULL,
  `loc_url` varchar(250) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `subs_id` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `loc_cities_country_id_foreign` (`country_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loc_cities`
--

LOCK TABLES `loc_cities` WRITE;
/*!40000 ALTER TABLE `loc_cities` DISABLE KEYS */;
INSERT INTO `loc_cities` VALUES
(1,14,'Phnom Penh','ášá¶á‡á’á¶á“á¸á—áŸ’á“áŸ†á–áŸá‰',1,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(2,14,'Kandal','ááŸááŸ’áá€ááŸ’áá¶á›',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(3,14,'Kampong Cham','ááŸááŸ’áá€áŸ†á–á„áŸ‹á…á¶á˜',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(4,14,'Kampong Chhnang','ááŸááŸ’áá€áŸ†á–á„áŸ‹á†áŸ’á“á¶áŸ†á„',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(5,14,'Kampong Speu','ááŸááŸ’áá€áŸ†á–á„áŸ‹áŸáŸ’á–áº',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(6,14,'Kampong Thom','ááŸááŸ’áá€áŸ†á–á„áŸ‹á’áŸ†',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(7,14,'Kampot','ááŸááŸ’áá€áŸ†á–á',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(8,14,'Koh Kong','ááŸááŸ’áá€áŸ„áŸ‡á€á»á„',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(9,14,'Kratie','ááŸááŸ’áá€áŸ’ášá…áŸáŸ‡',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(10,14,'Mondulkiri','ááŸááŸ’áá˜ááŸ’áŒá›á‚á·ášá¸',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(11,14,'Oddar Meanchey','ááŸááŸ’áá§ááŸ’áášá˜á¶á“á‡áŸá™',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(12,14,'Pailin','ááŸááŸ’áá”áŸ‰áŸƒá›á·á“',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(13,14,'Preah Vihear','ááŸááŸ’áá–áŸ’ášáŸ‡áœá·á á¶áš',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(14,14,'Prey Veng','ááŸááŸ’áá–áŸ’ášáŸƒáœáŸ‚á„',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(15,14,'Pursat','ááŸááŸ’áá–áŸ„á’á·áŸáŸá¶ááŸ‹',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(16,14,'Ratanakiri','ááŸááŸ’áášáá“á‚á·ášá¸',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(17,14,'Siem Reap','ááŸááŸ’ááŸáŸ€á˜ášá¶á”',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(18,14,'Preah Sihanouk','ááŸááŸ’áá–áŸ’ášáŸ‡áŸá¸á á“á»',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(19,14,'Stung Treng','ááŸááŸ’ááŸáŸ’á‘á¹á„ááŸ’ášáŸ‚á„',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(20,14,'Svay Rieng','ááŸááŸ’ááŸáŸ’áœá¶á™ášáŸ€á„',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(21,14,'Takeo','ááŸááŸ’ááá¶á€áŸ‚áœ',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(22,14,'Banteay Meanchey','ááŸááŸ’áá”á“áŸ’á‘á¶á™á˜á¶á“á‡áŸá™',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(23,14,'Battambang','ááŸááŸ’áá”á¶ááŸ‹áŠáŸ†á”á„',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(24,14,'Kep','ááŸááŸ’áá€áŸ‚á”',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1),
(25,14,'Tbong Khmum','ááŸááŸ’áááŸ’á”á¼á„áƒáŸ’á˜á»áŸ†',0,'Admin',NULL,'Admin',1,NULL,NULL,NULL,1,'2025-02-11 20:08:25','p÷’çIH4’Øƒ8Ìwá',NULL,1);
/*!40000 ALTER TABLE `loc_cities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loc_communes`
--

DROP TABLE IF EXISTS `loc_communes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `loc_communes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `country_id` bigint(20) unsigned DEFAULT NULL,
  `city_id` bigint(20) unsigned DEFAULT NULL,
  `district_id` bigint(20) unsigned NOT NULL,
  `name` varchar(250) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `name_kh` varchar(100) DEFAULT NULL,
  `loc_lat` decimal(10,2) DEFAULT NULL,
  `loc_lng` decimal(10,2) DEFAULT NULL,
  `loc_url` varchar(250) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `loc_communes_country_id_foreign` (`country_id`),
  KEY `loc_communes_city_id_foreign` (`city_id`),
  KEY `loc_communes_district_id_foreign` (`district_id`)
) ENGINE=InnoDB AUTO_INCREMENT=154 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loc_communes`
--

LOCK TABLES `loc_communes` WRITE;
/*!40000 ALTER TABLE `loc_communes` DISABLE KEYS */;
INSERT INTO `loc_communes` VALUES
(57,14,13,37,'á‘á“áŸ’á›áŸá”á¶áŸá¶á€áŸ‹',1,'á‘á“áŸ’á›áŸá”á¶áŸá¶á€áŸ‹',NULL,NULL,NULL,'Puthea','2021-11-21 23:57:18','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(58,14,13,37,'á”á¹á„á€áŸá„á€á„á‘á¸ áŸ¡',1,'á”á¹á„á€áŸá„á€á„á‘á¸ áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 00:00:18','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(59,14,13,37,'á”á¹á„á€áŸá„á€á„á‘á¸ áŸ¢',1,'á”á¹á„á€áŸá„á€á„á‘á¸ áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 00:00:30','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(60,14,13,37,'á”á¹á„á€áŸá„á€á„á‘á¸ áŸ£',1,'á”á¹á„á€áŸá„á€á„á‘á¸ áŸ£',NULL,NULL,NULL,'Puthea','2021-11-22 00:00:53','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(61,14,13,37,'á¢á¼á¡á¶áŸ†á–á·á€',1,'á¢á¼á¡á¶áŸ†á–á·á€',NULL,NULL,NULL,'Puthea','2021-11-22 00:01:34','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(62,14,13,37,'á‘á½á›áŸáŸ’áœá¶á™á–áŸ’ášáŸƒá‘á¸ áŸ¡',1,'á‘á½á›áŸáŸ’áœá¶á™á–áŸ’ášáŸƒá‘á¸ áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 00:01:53','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(63,14,13,37,'á‘á½á›áŸáŸ’áœá¶á™á–áŸ’ášáŸƒá‘á¸ áŸ¢',1,'á‘á½á›áŸáŸ’áœá¶á™á–áŸ’ášáŸƒá‘á¸ áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 00:02:08','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(64,14,13,37,'á‘áŸ†á“á”áŸ‹á‘á¹á€',1,'á‘áŸ†á“á”áŸ‹á‘á¹á€',NULL,NULL,NULL,'Puthea','2021-11-22 00:02:24','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(65,14,13,37,'á‘á½á›á‘áŸ†á–á¼á„á‘á¸áŸ¢',1,'á‘á½á›á‘áŸ†á–á¼á„á‘á¸áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 00:02:38','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(66,14,13,37,'á‘á½á›á‘áŸ†á–á¼á„á‘á¸áŸ¡',1,'á‘á½á›á‘áŸ†á–á¼á„á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 00:02:51','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(67,14,13,37,'á”á¹á„ááŸ’ášá”áŸ‚á€',1,'á”á¹á„ááŸ’ášá”áŸ‚á€',NULL,NULL,NULL,'Puthea','2021-11-22 00:03:03','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(68,14,13,37,'á•áŸ’áŸá¶áŠá¾á˜ááŸ’á€á¼áœ',1,'á•áŸ’áŸá¶áŠá¾á˜ááŸ’á€á¼áœ',NULL,NULL,NULL,'Puthea','2021-11-22 00:03:13','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(69,14,13,38,'áŠá„áŸ’á€áŸ„',1,'áŠá„áŸ’á€áŸ„',NULL,NULL,NULL,'Puthea','2021-11-22 15:33:12','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(70,14,13,38,'á–á„á‘á¹á€',1,'á–á„á‘á¹á€',NULL,NULL,NULL,'Puthea','2021-11-22 15:34:15','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(71,14,13,38,'á–áŸ’ášáŸƒáœáŸ‚á„',1,'á–áŸ’ášáŸƒáœáŸ‚á„',NULL,NULL,NULL,'Puthea','2021-11-22 15:34:27','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(72,14,13,38,'á–áŸ’ášáŸƒáŸ',1,'á–áŸ’ášáŸƒáŸ',NULL,NULL,NULL,'Puthea','2021-11-22 15:34:45','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(73,14,13,38,'á€áŸ’ášá¶áŸ†á„á–á„áŸ’áš',1,'á€áŸ’ášá¶áŸ†á„á–á„áŸ’áš',NULL,NULL,NULL,'Puthea','2021-11-22 15:34:54','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(74,14,13,38,'á”áŸ’ášá‘áŸ‡á¡á¶á„',1,'á”áŸ’ášá‘áŸ‡á¡á¶á„',NULL,NULL,NULL,'Puthea','2021-11-22 15:35:11','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(75,14,13,38,'áŸá¶á€áŸ‹áŸáŸ†á–áŸ…',1,'áŸá¶á€áŸ‹áŸáŸ†á–áŸ…',NULL,NULL,NULL,'Puthea','2021-11-22 15:35:23','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(76,14,13,38,'á‡á™áŸá‡áŸ†á“áŸ‡',1,'á‡á™áŸá‡áŸ†á“áŸ‡',NULL,NULL,NULL,'Puthea','2021-11-22 15:35:34','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(77,14,13,38,'á•áŸ’áŸá¶á…á¶áŸáŸ‹',1,'á•áŸ’áŸá¶á…á¶áŸáŸ‹',NULL,NULL,NULL,'Puthea','2021-11-22 15:35:54','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(78,14,13,38,'áœááŸ’áá—áŸ’á“áŸ†',1,'áœááŸ’áá—áŸ’á“áŸ†',NULL,NULL,NULL,'Puthea','2021-11-22 15:36:09','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(79,14,13,39,'á•áŸ’áŸá¶áŠáŸá”áŸ‰á¼á‘á¸áŸ¡',1,'á•áŸ’áŸá¶áŠáŸá”áŸ‰á¼á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 15:37:43','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(80,14,13,39,'á•áŸ’áŸá¶áŠáŸá”áŸ‰á¼á‘á¸áŸ¢',1,'á•áŸ’áŸá¶áŠáŸá”áŸ‰á¼á‘á¸áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 15:48:19','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(81,14,13,39,'á•áŸ’áŸá¶áŠáŸá”áŸ‰á¼á‘á¸áŸ£',1,'á•áŸ’áŸá¶áŠáŸá”áŸ‰á¼á‘á¸áŸ£',NULL,NULL,NULL,'Puthea','2021-11-22 15:48:31','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(82,14,13,39,'á‘á¹á€á›áŸ’á¢á€áŸ‹á‘á¸áŸ¡',1,'á‘á¹á€á›áŸ’á¢á€áŸ‹á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 15:48:43','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(83,14,13,39,'á‘á¹á€á›áŸ’á¢á€áŸ‹á‘á¸áŸ¢',1,'á‘á¹á€á›áŸ’á¢á€áŸ‹á‘á¸áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 15:48:55','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(84,14,13,39,'á‘á¹á€á›áŸ’á¢á€áŸ‹á‘á¸áŸ£',1,'á‘á¹á€á›áŸ’á¢á€áŸ‹á‘á¸áŸ£',NULL,NULL,NULL,'Puthea','2021-11-22 15:49:06','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(85,14,13,39,'á”á¹á„á€á€áŸ‹á‘á¸áŸ¡',1,'á”á¹á„á€á€áŸ‹á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 15:49:17','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(86,14,13,39,'á‡á¾á„á¢áŸ‚á€',1,'á‡á¾á„á¢áŸ‚á€',NULL,NULL,NULL,'Puthea','2021-11-22 15:49:53','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(87,14,13,39,'á‚á„á“á™',1,'á‚á„á“á™',NULL,NULL,NULL,'Puthea','2021-11-22 15:50:06','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(88,14,13,39,'á–áŸ’ášáŸ‚á€á€áŸ†á–á¹áŸ',1,'á–áŸ’ášáŸ‚á€á€áŸ†á–á¹áŸ',NULL,NULL,NULL,'Puthea','2021-11-22 15:50:16','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(89,14,13,39,'ášá›á½áŸ',1,'ášá›á½áŸ',NULL,NULL,NULL,'Puthea','2021-11-22 15:50:27','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(90,14,13,39,'áŸáŸ’á–á¶á“ááŸ’á˜',1,'áŸáŸ’á–á¶á“ááŸ’á˜',NULL,NULL,NULL,'Puthea','2021-11-22 15:50:39','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(91,14,13,39,'á‘áŸ€á“',1,'á‘áŸ€á“',NULL,NULL,NULL,'Puthea','2021-11-22 15:50:53','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(92,14,13,40,'á¢á¼á¬áŸáŸ’áŸá¸á‘á¸áŸ¡',1,'á¢á¼á¬áŸáŸ’áŸá¸á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 15:51:40','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(93,14,13,40,'á¢á¼á¬áŸáŸ’áŸá¸á‘á¸áŸ£',1,'á¢á¼á¬áŸáŸ’áŸá¸á‘á¸áŸ£',NULL,NULL,NULL,'Puthea','2021-11-22 15:52:11','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(94,14,13,40,'á¢á¼á¬áŸáŸ’áŸá¸á‘á¸áŸ¤',1,'á¢á¼á¬áŸáŸ’áŸá¸á‘á¸áŸ¤',NULL,NULL,NULL,'Puthea','2021-11-22 15:52:11','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(95,14,13,40,'á˜á“áŸ„ášá˜áŸ’á™',1,'á˜á“áŸ„ášá˜áŸ’á™',NULL,NULL,NULL,'Puthea','2021-11-22 15:52:23','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(96,14,13,40,'á˜á·ááŸ’áá—á¶á–',1,'á˜á·ááŸ’áá—á¶á–',NULL,NULL,NULL,'Puthea','2021-11-22 15:52:32','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(97,14,13,40,'áœá¶á›áœá„áŸ‹',1,'áœá¶á›áœá„áŸ‹',NULL,NULL,NULL,'Puthea','2021-11-22 15:52:41','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(98,14,13,40,'á”á¹á„á–áŸ’ášá›á·á',1,'á”á¹á„á–áŸ’ášá›á·á',NULL,NULL,NULL,'Puthea','2021-11-22 15:52:51','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(99,14,13,41,'á‘á½á›áŸá„áŸ’á€áŸ‚',1,'á‘á½á›áŸá„áŸ’á€áŸ‚',NULL,NULL,NULL,'Puthea','2021-11-22 15:53:08','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(100,14,13,41,'áŸáŸ’áœá¶á™á”áŸ‰á¶á€',1,'áŸáŸ’áœá¶á™á”áŸ‰á¶á€',NULL,NULL,NULL,'Puthea','2021-11-22 15:53:21','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(101,14,13,41,'á‚á¸á¡á¼á˜áŸ‰áŸ‚áá›áŸááŸ¦',1,'á‚á¸á¡á¼á˜áŸ‰áŸ‚áá›áŸááŸ¦',NULL,NULL,NULL,'Puthea','2021-11-22 15:53:32','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(102,14,13,41,'á¬áŸáŸ’áŸá¸á€áŸ‚á„',1,'á¬áŸáŸ’áŸá¸á€áŸ‚á„',NULL,NULL,NULL,'Puthea','2021-11-22 15:53:43','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(103,14,13,41,'á…áŸ’ášá¶áŸ†á„á…áŸ†ášáŸáŸ‡á‘á¸áŸ¡',1,'á…áŸ’ášá¶áŸ†á„á…áŸ†ášáŸáŸ‡á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 15:53:53','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(104,14,13,41,'á…áŸ’ášá¶áŸ†á„á…áŸ†ášáŸáŸ‡á‘á¸áŸ¢',1,'á…áŸ’ášá¶áŸ†á„á…áŸ†ášáŸáŸ‡á‘á¸áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 15:54:03','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(105,14,13,42,'á—áŸ’á“áŸ†á–áŸá‰ááŸ’á˜á¸',1,'á—áŸ’á“áŸ†á–áŸá‰ááŸ’á˜á¸',NULL,NULL,NULL,'Puthea','2021-11-22 15:54:23','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(106,14,13,42,'á‘á¹á€ááŸ’á›á¶',1,'á‘á¹á€ááŸ’á›á¶',NULL,NULL,NULL,'Puthea','2021-11-22 15:54:34','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(107,14,13,42,'áˆáŸ’á“á½á›',1,'áˆáŸ’á“á½á›',NULL,NULL,NULL,'Puthea','2021-11-22 15:54:47','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(108,14,13,42,'á€áŸ’ášá¶áŸ†á„ááŸ’á“á„áŸ‹',1,'á€áŸ’ášá¶áŸ†á„ááŸ’á“á„áŸ‹',NULL,NULL,NULL,'Puthea','2021-11-22 15:55:00','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(109,14,13,43,'ááŸ’ášá–á¶áŸ†á„á€áŸ’ášáŸá¶áŸ†á„',1,'ááŸ’ášá–á¶áŸ†á„á€áŸ’ášáŸá¶áŸ†á„',NULL,NULL,NULL,'Puthea','2021-11-22 15:55:24','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(110,14,13,43,'á—áŸ’á›á¾á„á†áŸáŸ‡ášá‘á·áŸ‡',1,'á—áŸ’á›á¾á„á†áŸáŸ‡ášá‘á·áŸ‡',NULL,NULL,NULL,'Puthea','2021-11-22 15:55:43','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(111,14,13,43,'á…áŸ„á˜á…áŸ…',1,'á…áŸ„á˜á…áŸ…',NULL,NULL,NULL,'Puthea','2021-11-22 15:55:43','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(112,14,13,43,'á€á¶á€á¶á”',1,'á€á¶á€á¶á”',NULL,NULL,NULL,'Puthea','2021-11-22 15:55:52','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(113,14,13,43,'áŸáŸ†ášáŸ„á„á€áŸ’ášáŸ„á˜',1,'áŸáŸ†ášáŸ„á„á€áŸ’ášáŸ„á˜',NULL,NULL,NULL,'Puthea','2021-11-22 15:56:02','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(114,14,13,43,'á”á¹á„á’áŸ†',1,'á”á¹á„á’áŸ†',NULL,NULL,NULL,'Puthea','2021-11-22 15:56:11','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(115,14,13,43,'á€áŸ†á”á¼á›',1,'á€áŸ†á”á¼á›',NULL,NULL,NULL,'Puthea','2021-11-22 15:56:22','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(116,14,13,43,'á€á“áŸ’á‘áŸ„á€',1,'á€á“áŸ’á‘áŸ„á€',NULL,NULL,NULL,'Puthea','2021-11-22 15:56:32','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(117,14,13,43,'áªá¡áŸ„á€',1,'áªá¡áŸ„á€',NULL,NULL,NULL,'Puthea','2021-11-22 15:56:42','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(118,14,13,43,'áŸáŸ’á“á¾áš',1,'áŸáŸ’á“á¾áš',NULL,NULL,NULL,'Puthea','2021-11-22 15:56:51','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(119,14,13,44,'á–áŸ’ášáŸ‚á€á—áŸ’á“áŸ…',1,'á–áŸ’ášáŸ‚á€á—áŸ’á“áŸ…',NULL,NULL,NULL,'Puthea','2021-11-22 15:57:08','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(120,14,13,44,'á–á‰á¶á–á“áŸ‹',1,'á–á‰á¶á–á“áŸ‹',NULL,NULL,NULL,'Puthea','2021-11-22 15:57:18','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(121,14,13,44,'áŸáŸ†ášáŸ„á„',1,'áŸáŸ†ášáŸ„á„',NULL,NULL,NULL,'Puthea','2021-11-22 15:57:27','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(122,14,13,44,'á‚áŸ„á€ášá€á¶',1,'á‚áŸ„á€ášá€á¶',NULL,NULL,NULL,'Puthea','2021-11-22 15:57:38','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(123,14,13,44,'á€á“áŸ’áŸáŸ‚á„',1,'á€á“áŸ’áŸáŸ‚á„',NULL,NULL,NULL,'Puthea','2021-11-22 15:57:47','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(124,14,13,45,'á•áŸ’áŸá¶ášááŸ’á˜á¸á‘á¸áŸ¡',1,'á•áŸ’áŸá¶ášááŸ’á˜á¸á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 15:58:06','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(125,14,13,45,'á•áŸ’áŸá¶ášááŸ’á˜á¸á‘á¸áŸ¢',1,'á•áŸ’áŸá¶ášááŸ’á˜á¸á‘á¸áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 15:58:18','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(126,14,13,45,'á•áŸ’áŸá¶ášááŸ’á˜á¸á‘á¸áŸ£',1,'á•áŸ’áŸá¶ášááŸ’á˜á¸á‘á¸áŸ£',NULL,NULL,NULL,'Puthea','2021-11-22 15:58:34','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(127,14,13,45,'á”á¹á„ášá¶áŸ†á„',1,'á”á¹á„ášá¶áŸ†á„',NULL,NULL,NULL,'Puthea','2021-11-22 15:58:45','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(128,14,13,45,'á•áŸ’áŸá¶á€ááŸ’áŠá¶á›á‘á¸áŸ¡',1,'á•áŸ’áŸá¶á€ááŸ’áŠá¶á›á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 15:58:54','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(129,14,13,45,'á•áŸ’áŸá¶á€ááŸ’áŠá¶á›á‘á¸áŸ¢',1,'á•áŸ’áŸá¶á€ááŸ’áŠá¶á›á‘á¸áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 15:59:03','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(130,14,13,45,'á…áá»á˜á»á',1,'á…áá»á˜á»á',NULL,NULL,NULL,'Puthea','2021-11-22 15:59:17','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(131,14,13,46,'áŸáŸ’á‘á¹á„á˜á¶á“á‡á™áŸ',1,'áŸáŸ’á‘á¹á„á˜á¶á“á‡á™áŸ',NULL,NULL,NULL,'Puthea','2021-11-22 15:59:50','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(132,14,13,46,'á”á¹á„á‘áŸ†á–á»á“',1,'á”á¹á„á‘áŸ†á–á»á“',NULL,NULL,NULL,'Puthea','2021-11-22 16:00:01','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(133,14,13,46,'á…á¶á€áŸ‹á¢á„áŸ’ášáŸ‚á›á¾',1,'á…á¶á€áŸ‹á¢á„áŸ’ášáŸ‚á›á¾',NULL,NULL,NULL,'Puthea','2021-11-22 16:00:10','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(134,14,13,46,'á…á¶á€áŸ‹á¢á„áŸ’ášáŸ‚á€áŸ’ášáŸ„á˜',1,'á…á¶á€áŸ‹á¢á„áŸ’ášáŸ‚á€áŸ’ášáŸ„á˜',NULL,NULL,NULL,'Puthea','2021-11-22 16:00:21','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(136,14,13,47,'á–áŸ’ášáŸ‚á€á›á¶á”',1,'á–áŸ’ášáŸ‚á€á›á¶á”',NULL,NULL,NULL,'Puthea','2021-11-22 16:00:50','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(137,14,13,47,'á–áŸ’ášáŸ‚á€áá¶áŸáŸá€',1,'á–áŸ’ášáŸ‚á€áá¶áŸáŸá€',NULL,NULL,NULL,'Puthea','2021-11-22 16:01:09','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(138,14,13,47,'á€áŸ„áŸ‡áŠá¶á…áŸ‹',1,'á€áŸ„áŸ‡áŠá¶á…áŸ‹',NULL,NULL,NULL,'Puthea','2021-11-22 16:01:09','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(139,14,13,47,'á”á¶á€áŸ‹ááŸ‚á„',1,'á”á¶á€áŸ‹ááŸ‚á„',NULL,NULL,NULL,'Puthea','2021-11-22 16:02:59','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(140,14,13,48,'á…áŸ’á”á¶á¢áŸ†á–áŸ…á‘á¸áŸ¡',1,'á…áŸ’á”á¶á¢áŸ†á–áŸ…á‘á¸áŸ¡',NULL,NULL,NULL,'Puthea','2021-11-22 16:03:49','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(141,14,13,48,'á…áŸ’á”á¶á¢áŸ†á–áŸ…á‘á¸áŸ¢',1,'á…áŸ’á”á¶á¢áŸ†á–áŸ…á‘á¸áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 16:03:59','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(142,14,13,48,'á“á·ášáŸ„á’',1,'á“á·ášáŸ„á’',NULL,NULL,NULL,'Puthea','2021-11-22 16:04:09','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(143,14,13,48,'á–áŸ’ášáŸ‚á€á”áŸ’ášá¶',1,'á–áŸ’ášáŸ‚á€á”áŸ’ášá¶',NULL,NULL,NULL,'Puthea','2021-11-22 16:04:29','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(144,14,13,48,'áœá¶á›áŸáŸ’á”á¼áœ',1,'áœá¶á›áŸáŸ’á”á¼áœ',NULL,NULL,NULL,'Puthea','2021-11-22 16:04:30','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(145,14,13,48,'á–áŸ’ášáŸ‚á€á¢áŸ‚á„',1,'á–áŸ’ášáŸ‚á€á¢áŸ‚á„',NULL,NULL,NULL,'Puthea','2021-11-22 16:04:51','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(146,14,13,48,'á€áŸ’á”á¶á›á€áŸ„áŸ‡',1,'á€áŸ’á”á¶á›á€áŸ„áŸ‡',NULL,NULL,NULL,'Puthea','2021-11-22 16:05:05','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(147,14,13,38,'áŸáŸ’ášáŸ‡á…á€',1,'áŸáŸ’ášáŸ‡á…á€',NULL,NULL,NULL,'Puthea','2021-11-22 16:08:13','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(148,14,13,40,'á¢á¼á¬áŸáŸ’áŸá¸á‘á¸áŸ¢',1,'á¢á¼á¬áŸáŸ’áŸá¸á‘á¸áŸ¢',NULL,NULL,NULL,'Puthea','2021-11-22 16:10:43','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(149,14,13,48,'á–áŸ’ášáŸ‚á€ááŸ’á˜á¸',1,'á–áŸ’ášáŸ‚á€ááŸ’á˜á¸',NULL,NULL,NULL,'Puthea','2021-11-22 16:13:40','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(150,14,13,47,'á‡áŸ’ášáŸ„á™á…á„áŸ’áœá¶áš',1,'á‡áŸ’ášáŸ„á™á…á„áŸ’áœá¶áš',NULL,NULL,NULL,'Puthea','2021-11-23 20:20:41','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(151,14,13,39,'Kabol',1,'Kabol',NULL,NULL,NULL,'admin@gmail.com','2021-12-24 01:45:20','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(152,NULL,NULL,51,'á‚áŸ„á€á–áŸ’ášáŸá…',NULL,'á‚áŸ„á€á–áŸ’ášáŸá…',NULL,NULL,NULL,'Admin',NULL,NULL,'2024-12-13 04:46:59',1,'2024-12-13 04:46:59','Admin',1),
(153,NULL,NULL,51,'á€áŸ„áŸ‡á€á»áŸá›áŸ‹',NULL,'á€áŸ„áŸ‡á€á»áŸá›áŸ‹',NULL,NULL,NULL,'Admin',NULL,NULL,'2024-12-13 04:47:27',1,'2024-12-13 04:47:27','Admin',1);
/*!40000 ALTER TABLE `loc_communes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loc_countries`
--

DROP TABLE IF EXISTS `loc_countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `loc_countries` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `name_kh` varchar(100) NOT NULL,
  `nationality` varchar(150) DEFAULT NULL,
  `flag_file_name` varchar(150) DEFAULT NULL,
  `lang_code` varchar(10) DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `region` varchar(150) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `loc_lat` decimal(10,2) DEFAULT NULL,
  `loc_lng` decimal(10,2) DEFAULT NULL,
  `loc_url` varchar(250) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `nationality_kh` varchar(150) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loc_countries`
--

LOCK TABLES `loc_countries` WRITE;
/*!40000 ALTER TABLE `loc_countries` DISABLE KEYS */;
INSERT INTO `loc_countries` VALUES
(14,'Cambodia','Cambodia','Cambodian',NULL,NULL,'KHR','Asia Pacific','Admin','2021-11-21 23:30:12',1,NULL,NULL,NULL,NULL,'2023-07-06 03:40:19',NULL,1,'2024-12-26 10:14:06','Admin','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `loc_countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loc_districts`
--

DROP TABLE IF EXISTS `loc_districts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `loc_districts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `city_id` bigint(20) unsigned NOT NULL,
  `name` varchar(150) NOT NULL,
  `name_kh` varchar(150) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT '',
  `create_date` timestamp NULL DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `loc_lat` decimal(10,2) DEFAULT NULL,
  `loc_lng` decimal(10,2) DEFAULT NULL,
  `loc_url` varchar(250) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `loc_districts_city_id_foreign` (`city_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loc_districts`
--

LOCK TABLES `loc_districts` WRITE;
/*!40000 ALTER TABLE `loc_districts` DISABLE KEYS */;
INSERT INTO `loc_districts` VALUES
(35,12,'áááŸ’áŒá…áŸ†á€á¶ášá˜á“','áááŸ’áŒá…áŸ†á€á¶ášá˜á“','Puthea','2021-11-21 23:40:17',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(36,12,'áááŸ’áŒáŸáŠá„áŸ’á€áŸ„','áááŸ’áŒáŸáŠá„áŸ’á€áŸ„','Puthea','2021-11-21 23:40:59',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(37,13,'áááŸ’áŒáŸá…áŸ†á€á¶ášá˜á“','áááŸ’áŒáŸá…áŸ†á€á¶ášá˜á“','Sopha','2021-11-21 23:42:11',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(38,13,'áááŸ’áŒáŸáŠá„áŸ’á€áŸ„','áááŸ’áŒáŸáŠá„áŸ’á€áŸ„','Sopha','2021-11-21 23:42:27',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(39,13,'áááŸ’áŒáŸá‘á½á›á‚á€','áááŸ’áŒáŸá‘á½á›á‚á€','Puthea','2021-11-21 23:44:55',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(40,13,'áááŸ’áŒáŸáŸ§á˜á€ášá¶','áááŸ’áŒáŸáŸ§á˜á€ášá¶','Puthea','2021-11-21 23:49:35',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(41,13,'áááŸ’áŒáŸá¬áŸáŸ’áŸá¸á€áŸ‚áœ','áááŸ’áŒáŸá¬áŸáŸ’áŸá¸á€áŸ‚áœ','Puthea','2021-11-21 23:50:18',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(42,13,'áááŸ’áŒáŸáŸáŸ‚á“áŸá»á','áááŸ’áŒáŸáŸáŸ‚á“áŸá»á','Puthea','2021-11-21 23:50:40',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(43,13,'áááŸ’áŒáŸá–áŸ„áŸáŸ‚á“á‡á™áŸ','áááŸ’áŒáŸá–áŸ„áŸáŸ‚á“á‡á™áŸ','Puthea','2021-11-21 23:50:54',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(44,13,'áááŸ’áŒáŸá–áŸ’ášáŸ‚á€á—áŸ’á“áŸ…','áááŸ’áŒáŸá–áŸ’ášáŸ‚á€á—áŸ’á“áŸ…','Puthea','2021-11-21 23:51:16',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(45,13,'áááŸ’áŒáŸáŠá¼á“á–áŸá‰','áááŸ’áŒáŸáŠá¼á“á–áŸá‰','Puthea','2021-11-21 23:51:37',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(46,13,'áááŸ’áŒáŸá˜á¶á“á‡á™áŸ','áááŸ’áŒáŸá˜á¶á“á‡á™áŸ','Puthea','2021-11-21 23:51:58',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(47,13,'áááŸ’áŒáŸá‡áŸ’ášáŸ„á™á…á„áŸ’áœá¶áš','áááŸ’áŒáŸá‡áŸ’ášáŸ„á™á…á„áŸ’áœá¶áš','Puthea','2021-11-21 23:52:15',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(48,13,'áááŸ’áŒáŸá…áŸ’á”á¶á¢áŸ†á–áŸ…','áááŸ’áŒáŸá…áŸ’á”á¶á¢áŸ†á–áŸ…','Puthea','2021-11-21 23:52:32',1,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(50,14,'á‚á·ášá¸áœá„áŸ‹','á‚á·ášá¸áœá„áŸ‹','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 02:09:52',1,'2024-12-13 02:09:52','Admin',1),
(51,15,'á‚á·ášá¸áœá„áŸ‹','á‚á·ášá¸áœá„áŸ‹','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 02:10:13',1,'2024-12-13 02:10:13','Admin',1),
(53,14,'undefinedcvfd','undefinedcvfd','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 02:37:20',1,'2024-12-13 02:37:20','Admin',1),
(54,15,'á‘áŸ’ášá¶áŸ†á„',NULL,'Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 03:06:13',1,'2024-12-13 03:19:23','Admin',1),
(55,15,'á€áŸ„áŸ‡á¢ááŸ’áŠáŸ‚á','á€áŸ„áŸ‡á¢ááŸ’áŠáŸ‚á','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 03:19:59',1,'2024-12-13 03:19:59','Admin',1),
(56,16,'áŸáŸ’á¢á¶á„','áŸáŸ’á¢á¶á„','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 03:48:54',1,'2024-12-13 03:48:54','Admin',1),
(57,15,'á”á»ášá¸á‡á›áŸá¶áš','á”á»ášá¸á‡á›áŸá¶áš','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 03:49:52',1,'2024-12-13 03:49:52','Admin',1),
(58,15,'á‘áŸ’ášá¶áŸ†á€á€áŸ‹','á‘áŸ’ášá¶áŸ†á€á€áŸ‹','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 03:57:09',1,'2024-12-13 03:57:09','Admin',1),
(59,15,'á”á¶á‘á¸','á”á¶á‘á¸','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 04:00:33',1,'2024-12-13 04:00:33','Admin',1),
(60,16,'ááŸ’áŸá¶á…áŸ‹á€ááŸ’áŠá¶á›','ááŸ’áŸá¶á…áŸ‹á€ááŸ’áŠá¶á›','Admin',NULL,NULL,NULL,NULL,NULL,NULL,'2024-12-13 04:06:10',1,'2024-12-13 04:06:10','Admin',1);
/*!40000 ALTER TABLE `loc_districts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loc_villages`
--

DROP TABLE IF EXISTS `loc_villages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `loc_villages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `name_kh` varchar(100) NOT NULL,
  `commune_id` int(11) NOT NULL,
  `create_user` varchar(50) NOT NULL,
  `create_date` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `subs_id` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loc_villages`
--

LOCK TABLES `loc_villages` WRITE;
/*!40000 ALTER TABLE `loc_villages` DISABLE KEYS */;
/*!40000 ALTER TABLE `loc_villages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'2024_05_27_150312_create_os_supplier_bills_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,'2024_05_27_153424_create_os_suppliers_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,'2024_05_27_154222_create_os_shipment_code_control_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,'2024_05_27_154956_create_sender_type_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,'2024_05_27_155425_create_sender_statuses_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,'2024_05_27_155827_create_sender_price_list_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(7,'2024_05_27_160628_create_sender_code_control_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,'2024_05_27_161709_create_sender_classes_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(9,'2024_05_27_162852_create_sender_business_types_table',1,'p÷’çIH4’Øƒ8Ìwá'),
(10,'2024_05_28_094852_create_price_list_names_table',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notif_categories`
--

DROP TABLE IF EXISTS `notif_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notif_categories` (
  `id` int(11) NOT NULL,
  `notif_category` varchar(50) NOT NULL,
  `title_color` varchar(50) DEFAULT NULL,
  `text_color` varchar(50) DEFAULT NULL,
  `app_id` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notif_categories`
--

LOCK TABLES `notif_categories` WRITE;
/*!40000 ALTER TABLE `notif_categories` DISABLE KEYS */;
INSERT INTO `notif_categories` VALUES
(1,'default','000000','191919','default',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(2,'lead_qualified','089349','191919','554C7FF2155D11EC89909781A8B0D7BML',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(3,'lead_disqualified','f5510f','191919','554C7FF2155D11EC89909781A8B0D7BML',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(4,'payment_success','11d54f','191919','554C7FF2155D11EC89909781A8B0D7BML',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(5,'lead_deleted','f5510f','191919','554C7FF2155D11EC89909781A8B0D7BML',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(6,'new_info','1164d5','191919','554C7FF2155D11EC89909781A8B0D7BML',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(7,'new_merchant','11d54f','191919','554C7FF2155D11EC89909781A8B0D7BML',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(8,'lost_deal','f5510f','191919','554C7FF2155D11EC89909781A8B0D7BML',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `notif_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notif_last_clearing_date`
--

DROP TABLE IF EXISTS `notif_last_clearing_date`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notif_last_clearing_date` (
  `last_clearing_date` date NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notif_last_clearing_date`
--

LOCK TABLES `notif_last_clearing_date` WRITE;
/*!40000 ALTER TABLE `notif_last_clearing_date` DISABLE KEYS */;
/*!40000 ALTER TABLE `notif_last_clearing_date` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_reads`
--

DROP TABLE IF EXISTS `notification_reads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_reads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `notif_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL COMMENT 'user_id is official_id such as sender_id or driver_id',
  `create_date` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=126500 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_reads`
--

LOCK TABLES `notification_reads` WRITE;
/*!40000 ALTER TABLE `notification_reads` DISABLE KEYS */;
/*!40000 ALTER TABLE `notification_reads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL COMMENT 'user_id is the sanser_id or driver_id',
  `message` varchar(500) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `expiry_time` timestamp NULL DEFAULT NULL,
  `is_read` tinyint(4) NOT NULL DEFAULT 0,
  `image_url` varchar(350) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_class` varchar(25) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_uid` int(11) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT 1,
  `create_user` varchar(255) DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `app_id` binary(16) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `photo_file_name` varchar(150) DEFAULT NULL,
  `detail_id` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES
(1,1,NULL,'Some test message','Test Title','2023-09-17 08:51:23',0,NULL,'2023-09-15 08:51:23','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(2,1,NULL,'Message to students','Test Title','2023-09-17 08:51:23',0,NULL,'2023-09-15 08:51:23','student','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(3,1,2,'Some test message','Test Title','2023-09-17 08:52:01',0,NULL,'2023-09-15 08:52:01','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(4,1,2,'Message to students','Test Title','2023-09-17 08:52:01',0,NULL,'2023-09-15 08:52:01','student','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(5,1,2,'Some test message','Test Title','2023-09-17 08:53:01',0,NULL,'2023-09-15 08:53:01','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(6,1,2,'Some test message','Test Title','2023-09-17 08:53:40',0,NULL,'2023-09-15 08:53:40','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(7,1,2,'Message to students','Test Title','2023-09-17 08:53:40',0,NULL,'2023-09-15 08:53:40','student','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(8,1,2,'Some test message','Test Title','2023-09-17 08:56:48',0,NULL,'2023-09-15 08:56:48','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(9,1,33,'Some test message','Test Title','2023-09-17 09:13:45',0,NULL,'2023-09-15 09:13:45','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(10,1,33,'Some test message','Test Title','2023-09-17 09:15:25',0,NULL,'2023-09-15 09:15:25','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(11,1,33,'Some test message','Test Title','2023-09-17 09:17:13',0,NULL,'2023-09-15 09:17:13','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(12,1,2,'Some test message','Test Title','2023-09-17 09:17:29',0,NULL,'2023-09-15 09:17:29','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(13,1,2,'Some test message','Test Title','2023-09-17 09:18:59',0,NULL,'2023-09-15 09:18:59','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(14,1,2,'Some test message','Test Title','2023-09-17 09:20:28',0,NULL,'2023-09-15 09:20:28','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(15,1,2,'Some test message','Test Title','2023-09-17 09:22:59',0,NULL,'2023-09-15 09:22:59','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(16,1,33,'Some test message','Test Title','2023-09-17 09:25:00',0,NULL,'2023-09-15 09:25:00','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(17,1,33,'Some test message','Test Title','2023-09-17 09:47:28',0,NULL,'2023-09-15 09:47:28','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(18,1,33,'Some test message','Test Title','2023-09-17 09:50:47',0,NULL,'2023-09-15 09:50:47','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(19,1,33,'Some test message','Test Title','2023-09-17 09:52:34',0,NULL,'2023-09-15 09:52:34','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(20,1,33,'Some test message','Test Title','2023-09-17 09:56:19',0,NULL,'2023-09-15 09:56:19','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(21,1,NULL,'Some test message','Test Title','2023-09-17 09:57:38',0,NULL,'2023-09-15 09:57:38','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(22,1,NULL,'Some test message','Test Title','2023-09-17 09:58:25',0,NULL,'2023-09-15 09:58:25','parent','2023-09-18 09:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(23,1,3,'Some test message','Test Private Message','2023-10-09 04:29:47',0,NULL,'2023-10-06 04:29:47','parent','2023-10-06 04:29:47',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(24,1,3,'Some test message','Test Private Message123','2023-10-09 04:30:17',0,NULL,'2023-10-06 04:30:17','parent','2023-10-06 04:30:17',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(25,1,NULL,'Test message from AdminTester','Test Title','2023-10-09 04:34:20',0,NULL,'2023-10-06 04:34:20','parent','2023-10-06 04:34:20',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(26,1,NULL,'Test message from AdminTester','Test Title','2023-10-09 04:34:56',0,NULL,'2023-10-06 04:34:56','parent','2023-10-06 04:34:56',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(27,1,NULL,'Test message from AdminTester','Test Title','2023-10-09 04:40:45',0,NULL,'2023-10-06 04:40:45','parent','2023-10-06 04:40:45',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(28,1,NULL,'Test message from AdminTester','Test Title','2023-10-09 04:42:11',0,NULL,'2023-10-06 04:42:11','parent','2023-10-06 04:42:11',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(29,1,NULL,'Testinvoice(V12023-00008) Not Paid','Test Title','2023-10-09 05:11:49',0,NULL,'2023-10-06 05:11:49','parent','2023-10-06 05:11:49',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(30,1,NULL,'Testinvoice(V12023-00009) Not Paid','Test Title','2023-10-09 05:14:02',0,NULL,'2023-10-06 05:14:02','parent','2023-10-06 05:14:02',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(31,1,NULL,'Testinvoice(V12023-00010) Not Paid','Test Title','2023-10-09 05:15:24',0,NULL,'2023-10-06 05:15:24','parent','2023-10-06 05:15:24',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(32,1,NULL,'test send invoice','Test Title','2023-10-09 05:16:32',0,NULL,'2023-10-06 05:16:32','parent','2023-10-06 05:16:32',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(33,1,3,'Some test message','Test Private Message123','2023-10-09 05:17:48',0,NULL,'2023-10-06 05:17:48','parent','2023-10-06 05:17:48',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(34,1,NULL,'test send invoice','Test Title','2023-10-09 05:18:33',0,NULL,'2023-10-06 05:18:33','parent','2023-10-06 05:18:33',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(35,1,NULL,'test send Invoice Details','Test Title','2023-10-09 05:20:13',0,NULL,'2023-10-06 05:20:13','parent','2023-10-06 05:20:13',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(36,1,NULL,'Test(V12023-00014)','Test Title','2023-10-09 05:21:40',0,NULL,'2023-10-06 05:21:40','parent','2023-10-06 05:21:40',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(37,1,NULL,'Test(V12023-00015)Not Paid','Test Title','2023-10-09 05:47:12',0,NULL,'2023-10-06 05:47:12','parent','2023-10-06 05:47:12',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(38,1,NULL,'Test(V12023-00016)unpaid120.00','Test Title','2023-10-09 05:49:06',0,NULL,'2023-10-06 05:49:06','parent','2023-10-06 05:49:06',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(39,1,NULL,'Test(V12023-00017)unpaid(v.due_amount)','Test Title','2023-10-09 05:50:09',0,NULL,'2023-10-06 05:50:09','parent','2023-10-06 05:50:09',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(40,1,NULL,'Test(V12023-00019)unpaid(55.00)','Test Title','2023-10-09 05:53:57',0,NULL,'2023-10-06 05:53:57','parent','2023-10-06 05:53:57',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(41,1,NULL,'Name:Test(Invoice Number:V12023-00020)unpaid(80.50)','Test Title','2023-10-09 06:33:28',0,NULL,'2023-10-06 06:33:28','parent','2023-10-06 06:33:28',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(42,1,NULL,'Check in 20 min late','Invoice','2023-10-09 17:20:22',0,NULL,'2023-10-06 17:20:22','parent','2023-10-06 10:20:22',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(43,1,NULL,'Check out 20 min late','Invoice','2023-10-09 17:22:18',0,NULL,'2023-10-06 17:22:18','parent','2023-10-06 10:22:18',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(44,1,NULL,'Check in 20 min late','Invoice','2023-10-09 17:27:04',0,NULL,'2023-10-06 17:27:04','parent','2023-10-06 10:27:04',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(45,1,NULL,'Check out 20 min late','Invoice','2023-10-09 17:27:55',0,NULL,'2023-10-06 17:27:55','parent','2023-10-06 10:27:55',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(46,1,NULL,'Check in 20 min late','Invoice','2023-10-09 18:36:34',0,NULL,'2023-10-06 18:36:34','parent','2023-10-06 11:36:34',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(47,1,2,'Your child testaudio has checked out','Student Attendance','2023-10-09 23:31:23',0,NULL,'2023-10-06 23:31:23','parent','2023-10-06 16:31:23',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(48,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 09:44:55',0,NULL,'2023-10-07 09:44:55','parent','2023-10-07 02:44:55',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(49,1,2,'Your child testaudio has checked out','Student Attendance','2023-10-10 09:45:12',0,NULL,'2023-10-07 09:45:12','parent','2023-10-07 02:45:12',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(50,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 09:46:11',0,NULL,'2023-10-07 09:46:11','parent','2023-10-07 02:46:11',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(51,1,2,'Your child testaudio has checked out','Student Attendance','2023-10-10 09:46:17',0,NULL,'2023-10-07 09:46:17','parent','2023-10-07 02:46:17',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(52,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 09:47:57',0,NULL,'2023-10-07 09:47:57','parent','2023-10-07 02:47:57',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(53,1,2,'Your child testaudio has checked out','Student Attendance','2023-10-10 09:48:10',0,NULL,'2023-10-07 09:48:10','parent','2023-10-07 02:48:10',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(54,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 09:49:15',0,NULL,'2023-10-07 09:49:15','parent','2023-10-07 02:49:15',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(55,1,2,'Your child testaudio has checked out','Student Attendance','2023-10-10 09:49:20',0,NULL,'2023-10-07 09:49:20','parent','2023-10-07 02:49:20',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(56,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 09:49:57',0,NULL,'2023-10-07 09:49:57','parent','2023-10-07 02:49:57',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(57,1,2,'Your child testaudio has checked out','Student Attendance','2023-10-10 09:50:07',0,NULL,'2023-10-07 09:50:07','parent','2023-10-07 02:50:07',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(58,1,3,'Your child Keo Vesna has checked in','Student Attendance','2023-10-10 14:20:55',0,NULL,'2023-10-07 14:20:55','parent','2023-10-07 07:20:55',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(59,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 14:34:22',0,NULL,'2023-10-07 14:34:22','parent','2023-10-07 07:34:23',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(60,1,2,'Your child testaudio has checked out','Student Attendance','2023-10-10 14:35:32',0,NULL,'2023-10-07 14:35:32','parent','2023-10-07 07:35:32',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(61,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 17:22:47',0,NULL,'2023-10-07 17:22:47','parent','2023-10-07 10:22:57',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(62,1,2,'Your child testaudio has checked out','Student Attendance','2023-10-10 17:25:26',0,NULL,'2023-10-07 17:25:26','parent','2023-10-07 10:25:32',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(63,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 17:28:58',0,NULL,'2023-10-07 17:28:58','parent','2023-10-07 10:28:58',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(64,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 17:31:36',0,NULL,'2023-10-07 17:31:36','parent','2023-10-07 10:31:36',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(65,1,2,'Your child testaudio has checked in','Student Attendance','2023-10-10 17:35:07',0,NULL,'2023-10-07 17:35:07','parent','2023-10-07 10:35:07',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(66,1,3,'Your child Keo Vesna has checked in','Student Attendance','2023-10-10 17:56:57',0,NULL,'2023-10-07 17:56:57','parent','2023-10-07 10:56:58',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(67,1,3,'Some test message','Test Private Message123','2023-10-11 11:53:36',0,NULL,'2023-10-08 11:53:36','parent','2023-10-08 04:53:36',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(68,1,7,'Your child sok kea has checked in','Student Attendance','2023-10-13 13:19:42',1,NULL,'2023-10-10 13:19:42','parent','2023-10-10 06:19:42',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(69,1,7,'Your child sok kea has checked in','Student Attendance','2023-10-13 13:25:20',1,NULL,'2023-10-10 13:25:20','parent','2023-10-10 06:25:20',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(70,1,7,'Your child student1 has checked in','Student Attendance','2023-10-13 13:39:16',1,NULL,'2023-10-10 13:39:16','parent','2023-10-10 06:39:16',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(71,1,7,'Your child student1 has checked out','Student Attendance','2023-10-13 13:40:25',1,NULL,'2023-10-10 13:40:25','parent','2023-10-10 06:40:26',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(72,1,7,'Your child Sok Kea has checked in','Student Attendance','2023-10-13 13:45:21',1,NULL,'2023-10-10 13:45:21','parent','2023-10-10 06:45:21',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(73,1,7,'Your child Sok Kea has checked out','Student Attendance','2023-10-13 13:46:07',1,NULL,'2023-10-10 13:46:07','parent','2023-10-10 06:46:07',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(74,1,7,'Your child Sok Kea has checked in','Student Attendance','2023-10-14 16:41:15',1,NULL,'2023-10-11 16:41:15','parent','2023-10-11 09:41:15',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(75,1,7,'Your child Sok Kea has checked out','Student Attendance','2023-10-14 16:42:06',1,NULL,'2023-10-11 16:42:06','parent','2023-10-11 09:42:06',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(76,1,7,'Your child Sok Kea has checked in','Student Attendance','2023-10-14 16:44:25',1,NULL,'2023-10-11 16:44:25','parent','2023-10-11 09:44:25',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(77,1,7,'Your child Sok Kea has checked in','Student Attendance','2023-10-14 16:48:50',1,NULL,'2023-10-11 16:48:50','parent','2023-10-11 09:48:50',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(78,1,7,'Your child Sok Kea has checked out','Student Attendance','2023-10-14 16:49:12',1,NULL,'2023-10-11 16:49:12','parent','2023-10-11 09:49:12',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(79,1,3,'Some test message','Test Private Message123','2023-10-19 14:35:14',0,NULL,'2023-10-16 14:35:14','parent','2023-10-16 07:35:16',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(80,1,8,'Some test message','Test Private Message123','2023-10-19 14:35:37',0,NULL,'2023-10-16 14:35:37','parent','2023-10-16 07:35:38',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(81,1,7,'Some test message','Test Private Message123','2023-10-19 14:36:04',1,NULL,'2023-10-16 14:36:04','parent','2023-10-16 07:36:05',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(82,1,7,'Some test message','Test Private Message123','2023-10-19 14:43:21',1,NULL,'2023-10-16 14:43:21','parent','2023-10-16 07:43:22',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(83,1,7,'Some test message','Test Private Message123','2023-10-19 14:46:23',1,NULL,'2023-10-16 14:46:23','parent','2023-10-16 07:46:23',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(84,1,NULL,'Some test message','Test Private Message123','2023-10-19 14:47:23',0,NULL,'2023-10-16 14:47:23','parent','2023-10-16 07:47:23',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(85,1,7,'Some test message','Test Private Message123','2023-10-19 15:21:20',1,NULL,'2023-10-16 15:21:20','parent','2023-10-16 08:21:22',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(86,1,7,'Some test message','Test Private Message123','2023-10-19 15:29:12',1,NULL,'2023-10-16 15:29:12','parent','2023-10-16 08:29:13',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(87,1,7,'Some test message','Test Private Message123','2023-10-20 16:27:35',1,NULL,'2023-10-17 16:27:35','parent','2023-10-17 09:27:35',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(88,1,7,'Some test OK','Test Private Message13','2023-10-20 16:28:02',1,NULL,'2023-10-17 16:28:02','parent','2023-10-17 09:28:02',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(89,1,7,'Your child Sok Kea has checked in','Student Attendance','2023-10-21 16:46:36',1,NULL,'2023-10-18 16:46:36','parent','2023-10-18 09:46:36',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(90,1,7,'Your child Sok Kea has checked out','Student Attendance','2023-10-21 16:46:45',1,NULL,'2023-10-18 16:46:45','parent','2023-10-18 09:46:45',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(91,1,7,'Your child Sok Kea has checked in','Student Attendance','2023-10-21 16:49:09',1,NULL,'2023-10-18 16:49:09','parent','2023-10-18 09:49:09',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(92,1,7,'Your child Sok Kea has checked out','Student Attendance','2023-10-21 16:49:15',1,NULL,'2023-10-18 16:49:15','parent','2023-10-18 09:49:15',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(93,1,7,'Your child Sok Kea has checked in','Student Attendance','2023-10-21 16:50:59',1,NULL,'2023-10-18 16:50:59','parent','2023-10-18 09:50:59',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(94,1,7,'Your child Sok Kea has checked out','Student Attendance','2023-10-21 16:51:04',1,NULL,'2023-10-18 16:51:04','parent','2023-10-18 09:51:04',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL),
(95,1,7,'Some test message','Test Private Message123','2023-11-12 10:18:34',0,NULL,'2023-11-09 10:18:34','parent','2023-11-09 03:18:34',NULL,NULL,1,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organizations`
--

DROP TABLE IF EXISTS `organizations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `organizations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organizations`
--

LOCK TABLES `organizations` WRITE;
/*!40000 ALTER TABLE `organizations` DISABLE KEYS */;
INSERT INTO `organizations` VALUES
(1,'Vectorasoft','Vectorasoft Co., Ltd, AP-1151, Aphivath BLV, Dermkor, Chongva, Chroy Changva. , Phnom Penh, Cambodia','2024-10-18 03:47:31','2024-10-18 03:47:31',NULL,NULL,NULL,''),
(2,'APD BANK','Vectorasoft Co., Ltd, ášá¶á‡á’á¶á“á¸, AP-1151, Aphivath BLV, Dermkor, Chongva, Chroy Changva. , Phnom Penh, Cambodia','2024-10-18 03:47:31','2024-10-18 03:47:31',NULL,NULL,NULL,'');
/*!40000 ALTER TABLE `organizations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `os_shipment_code_control`
--

DROP TABLE IF EXISTS `os_shipment_code_control`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `os_shipment_code_control` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `last_id` int(11) DEFAULT NULL,
  `prefix` varchar(10) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `os_shipment_code_control`
--

LOCK TABLES `os_shipment_code_control` WRITE;
/*!40000 ALTER TABLE `os_shipment_code_control` DISABLE KEYS */;
/*!40000 ALTER TABLE `os_shipment_code_control` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `os_supplier_bills`
--

DROP TABLE IF EXISTS `os_supplier_bills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `os_supplier_bills` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `supplier_id` int(11) DEFAULT NULL,
  `supplier_email` varchar(100) DEFAULT NULL,
  `supplier_address` varchar(255) DEFAULT NULL,
  `bill_type` varchar(20) DEFAULT '1' COMMENT '1=informal,2=commercial,3=tax',
  `amount` decimal(10,2) DEFAULT 0.00,
  `discount_percent` decimal(10,2) DEFAULT 0.00,
  `discount_amount` decimal(10,2) DEFAULT 0.00,
  `discount_type` varchar(35) DEFAULT NULL,
  `amount_due` decimal(10,2) DEFAULT 0.00,
  `issue_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `due_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `pmt_terms` varchar(25) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `paid_amount` decimal(10,2) DEFAULT 0.00,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `os_supplier_bills`
--

LOCK TABLES `os_supplier_bills` WRITE;
/*!40000 ALTER TABLE `os_supplier_bills` DISABLE KEYS */;
/*!40000 ALTER TABLE `os_supplier_bills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `os_suppliers`
--

DROP TABLE IF EXISTS `os_suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `os_suppliers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `phone_number` varchar(25) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `referrer_id` int(11) DEFAULT NULL,
  `price_list_id` int(11) NOT NULL,
  `code` varchar(11) DEFAULT NULL,
  `photo_file_name` varchar(255) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `status_code` varchar(20) DEFAULT 'active',
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT current_timestamp(),
  `create_date` timestamp NULL DEFAULT current_timestamp(),
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `os_suppliers`
--

LOCK TABLES `os_suppliers` WRITE;
/*!40000 ALTER TABLE `os_suppliers` DISABLE KEYS */;
/*!40000 ALTER TABLE `os_suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_methods`
--

DROP TABLE IF EXISTS `payment_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_methods` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_methods`
--

LOCK TABLES `payment_methods` WRITE;
/*!40000 ALTER TABLE `payment_methods` DISABLE KEYS */;
INSERT INTO `payment_methods` VALUES
(2,'Cheque','2023-09-11 03:40:11','2023-10-03 02:45:55',NULL,1,NULL,'Samsethy',NULL,'p÷’çIH4’Øƒ8Ìwá'),
(3,'ABA','2023-09-11 03:40:11','2023-10-03 05:32:01',NULL,1,NULL,'Samsethy',NULL,'p÷’çIH4’Øƒ8Ìwá'),
(4,'Acleda','2023-09-11 03:40:11','2023-09-11 03:40:11',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(9,'Cash','2023-10-02 10:02:41','2023-10-02 10:02:41',1,1,'Samsethy','Samsethy',NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `payment_methods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll_disbursements`
--

DROP TABLE IF EXISTS `payroll_disbursements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll_disbursements` (
  `id` binary(16) NOT NULL,
  `description` varchar(250) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `total` decimal(15,4) DEFAULT 0.0000,
  `currency_code` varchar(10) DEFAULT NULL,
  `head_count` int(11) DEFAULT 0,
  `payroll_id` int(11) DEFAULT NULL,
  `disburse_id` int(11) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll_disbursements`
--

LOCK TABLES `payroll_disbursements` WRITE;
/*!40000 ALTER TABLE `payroll_disbursements` DISABLE KEYS */;
INSERT INTO `payroll_disbursements` VALUES
('5ÿö÷I	ƒHl7ÿ4½b','disbursement by Admin at 15-Feb-2025 05:10',1,1,'Admin','Admin','2025-02-15 10:10:22','2025-02-15 10:10:22',1,93956456.0000,'USD',13,5,NULL,'p÷’çIH4’Øƒ8Ìwá','2025-02-15 10:10:22'),
('ft–«Mš‹ï›»7ƒŠ€','disbursement by Admin at 18-Feb-2025 11:22',1,1,'Admin','Admin','2025-02-18 04:22:52','2025-02-18 04:22:52',1,93956456.0000,'USD',13,5,NULL,'p÷’çIH4’Øƒ8Ìwá','2025-02-18 04:22:52'),
('Ï»ekNH“°›ñŞÌ¡µ','disbursement by Admin at 15-Feb-2025 05:02',1,1,'Admin','Admin','2025-02-15 10:02:00','2025-02-15 10:02:00',1,30381500.0000,'KHR',9,2,NULL,'p÷’çIH4’Øƒ8Ìwá','2025-02-15 10:02:00');
/*!40000 ALTER TABLE `payroll_disbursements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll_list`
--

DROP TABLE IF EXISTS `payroll_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll_list` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payroll_id` int(11) DEFAULT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `salary` decimal(15,4) DEFAULT 0.0000,
  `benefit_taxable` decimal(15,4) DEFAULT 0.0000,
  `benefit_non_tax` decimal(15,4) DEFAULT 0.0000,
  `benefit_flat_rate` varchar(250) DEFAULT NULL,
  `deduction` decimal(15,4) DEFAULT 0.0000,
  `tax_rate` decimal(10,0) NOT NULL DEFAULT 0,
  `count_day` int(11) NOT NULL DEFAULT 0,
  `p_salary` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `p_allowance` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `p_bias` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `tax_base` decimal(15,4) DEFAULT 0.0000,
  `benefit_tax` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `total_salary` decimal(15,4) DEFAULT 0.0000,
  `disbursed` tinyint(4) DEFAULT 0,
  `trx_id` binary(16) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `disburse_user` varchar(100) DEFAULT NULL,
  `disburse_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `currency_code` varchar(10) DEFAULT NULL,
  `bias` decimal(15,4) NOT NULL DEFAULT 0.0000,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll_list`
--

LOCK TABLES `payroll_list` WRITE;
/*!40000 ALTER TABLE `payroll_list` DISABLE KEYS */;
INSERT INTO `payroll_list` VALUES
(1,1,1,10000000.0000,0.0000,0.0000,NULL,NULL,15,31,10000000.0000,450000.0000,0.0000,1432500.0000,0.0000,8567500.0000,0,'€¶ŠûS—Mkœ¼I«J','2024-12-18 04:56:27','2025-01-19 07:36:41','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(2,1,2,5000000.0000,0.0000,0.0000,NULL,NULL,10,31,5000000.0000,0.0000,0.0000,750000.0000,0.0000,4250000.0000,0,'uf7Š°ÌOP½6§˜¼æ¹','2024-12-18 04:56:27','2025-01-19 07:36:41','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(3,1,3,5000000.0000,0.0000,0.0000,NULL,NULL,10,31,5000000.0000,0.0000,0.0000,750000.0000,0.0000,4250000.0000,0,'Q6¬õ\0G¸‹ô½ÊLi','2024-12-18 04:56:27','2025-01-19 07:36:41','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(4,1,4,4500000.0000,0.0000,0.0000,NULL,NULL,0,31,4500000.0000,0.0000,0.0000,0.0000,0.0000,4500000.0000,0,'PvÕDDÔ ke4ˆTÜ£','2024-12-18 04:56:27','2025-01-19 07:36:41','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(5,1,5,4000000.0000,0.0000,0.0000,NULL,NULL,10,22,2838709.6800,425806.4500,0.0000,241290.3200,0.0000,2597419.3500,0,'oü6‰ê¬Cl³Ql\ZF','2024-12-18 04:56:27','2025-01-19 07:36:41','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(6,1,6,2000000.0000,0.0000,0.0000,NULL,NULL,5,31,2000000.0000,300000.0000,0.0000,85000.0000,0.0000,1915000.0000,0,'Ø…™Œ§OtZdÑ¯íÇ','2024-12-18 04:56:27','2025-01-19 07:36:41','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(7,1,9,2000000.0000,0.0000,0.0000,NULL,NULL,5,31,2000000.0000,300000.0000,0.0000,85000.0000,0.0000,1915000.0000,0,'CÍkëmNI„Òa¤õNo','2024-12-18 04:56:27','2025-01-19 07:36:41','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(8,1,10,1000000.0000,0.0000,0.0000,NULL,NULL,0,22,709677.4200,0.0000,0.0000,0.0000,0.0000,709677.4200,0,'ÜCYšaÉI÷°ö\rsLVÀ–','2024-12-18 04:56:27','2025-01-19 07:36:41','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(18,3,1,10000000.0000,0.0000,0.0000,'0.00',NULL,15,31,10000000.0000,450000.0000,600000.0000,832500.0000,0.0000,9167500.0000,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(19,3,2,5000000.0000,0.0000,0.0000,'0.00',NULL,10,31,5000000.0000,0.0000,175000.0000,325000.0000,0.0000,4725000.0000,1,'U™Ì ™MJ„¾æNø„–Ü','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(21,3,4,4500000.0000,0.0000,0.0000,'0.00',NULL,0,31,4500000.0000,0.0000,124193.5500,0.0000,0.0000,4500000.0000,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(22,3,5,4000000.0000,0.0000,0.0000,'0.00',NULL,10,31,4000000.0000,600000.0000,175000.0000,165000.0000,0.0000,3835000.0000,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(23,3,7,4000000.0000,0.0000,0.0000,'0.00',NULL,10,31,4000000.0000,450000.0000,175000.0000,180000.0000,10000.0000,3860000.0000,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(24,3,8,4000000.0000,0.0000,0.0000,'0.00',NULL,10,31,4000000.0000,0.0000,175000.0000,225000.0000,0.0000,3775000.0000,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(25,3,9,2000000.0000,0.0000,0.0000,'0.00',NULL,5,31,2000000.0000,300000.0000,75000.0000,10000.0000,0.0000,1990000.0000,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(26,3,10,1000000.0000,0.0000,0.0000,'0.00',NULL,0,31,1000000.0000,0.0000,0.0000,0.0000,0.0000,1000000.0000,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(27,3,11,6000000.0000,0.0000,0.0000,'0.00',NULL,10,22,4258064.5200,0.0000,124193.5500,301612.9000,0.0000,3956451.6100,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(28,3,12,1000000.0000,0.0000,0.0000,'0.00',NULL,0,22,709677.4200,0.0000,0.0000,0.0000,0.0000,709677.4200,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(29,3,16,80000000.0000,0.0000,0.0000,'0.00',NULL,20,19,49032258.0600,275806.4500,750806.4500,9000483.8700,0.0000,40031774.1900,0,NULL,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39','KHR',0.0000),
(30,5,1,10000000.0000,0.0000,0.0000,'',NULL,0,28,10000000.0000,10943.5800,0.0000,0.0000,0.0000,10000000.0000,1,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(31,5,2,5000000.0000,0.0000,0.0000,'',NULL,0,28,5000000.0000,0.0000,0.0000,0.0000,0.0000,5000000.0000,1,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(32,5,3,5000000.0000,0.0000,0.0000,'',NULL,0,28,5000000.0000,0.0000,0.0000,0.0000,0.0000,5000000.0000,1,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(33,5,4,4500000.0000,0.0000,0.0000,'',NULL,0,28,4500000.0000,0.0000,0.0000,0.0000,0.0000,4500000.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(34,5,5,4000000.0000,0.0000,0.0000,'',NULL,0,28,4000000.0000,14591.4400,0.0000,0.0000,0.0000,4000000.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(35,5,7,4000000.0000,0.0000,0.0000,'',NULL,0,28,4000000.0000,10943.5800,0.0000,0.0000,0.0000,4000000.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(36,5,8,4000000.0000,0.0000,0.0000,'',NULL,0,28,4000000.0000,0.0000,0.0000,0.0000,0.0000,4000000.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(37,5,9,2000000.0000,0.0000,0.0000,'0.00',NULL,5,0,0.0000,0.0000,0.0000,NULL,0.0000,NULL,0,NULL,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','KHR',0.0000),
(38,5,10,1000000.0000,0.0000,0.0000,'',NULL,0,28,1000000.0000,0.0000,0.0000,0.0000,0.0000,1000000.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(39,5,11,6000000.0000,0.0000,0.0000,'',NULL,0,28,6000000.0000,0.0000,0.0000,0.0000,0.0000,6000000.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(40,5,12,1000000.0000,0.0000,0.0000,'',NULL,0,28,1000000.0000,0.0000,0.0000,0.0000,0.0000,1000000.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(41,5,13,4000000.0000,0.0000,0.0000,'',NULL,0,28,4000000.0000,7295.7700,0.0000,0.0000,0.0000,4000000.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(42,5,16,45456456.0000,0.0000,0.0000,'',NULL,0,28,45456456.0000,11544.5000,0.0000,0.0000,0.0000,45456456.0000,0,NULL,'2024-12-30 11:30:20','2025-02-18 04:20:48','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:30:20','USD',0.0000),
(43,4,1,10000000.0000,0.0000,0.0000,NULL,NULL,15,31,10000000.0000,450000.0000,0.0000,1432500.0000,0.0000,8567500.0000,1,'êètè	AO¤Áv¸®ÄÌª','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(44,4,2,5000000.0000,0.0000,0.0000,NULL,NULL,10,31,5000000.0000,0.0000,0.0000,750000.0000,0.0000,4250000.0000,1,'–7JöÎH¥ªçDCS','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(45,4,3,5000000.0000,0.0000,0.0000,NULL,NULL,10,31,5000000.0000,0.0000,0.0000,750000.0000,0.0000,4250000.0000,1,'n³ŠÇµAq¬Şœ¦º\rt','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(46,4,4,4500000.0000,0.0000,0.0000,NULL,NULL,0,31,4500000.0000,0.0000,0.0000,0.0000,0.0000,4500000.0000,1,'¹5uHû6Iœ¿tÁ0Ï‡','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(47,4,5,4000000.0000,0.0000,0.0000,NULL,NULL,10,31,4000000.0000,600000.0000,0.0000,340000.0000,0.0000,3660000.0000,1,'OdjQD»LÍ4W','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(48,4,7,4000000.0000,0.0000,0.0000,NULL,NULL,10,31,4000000.0000,450000.0000,0.0000,355000.0000,0.0000,3645000.0000,1,'ëz6QKWºqüj¶ô','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(49,4,8,4000000.0000,0.0000,0.0000,NULL,NULL,10,31,4000000.0000,0.0000,0.0000,400000.0000,0.0000,3600000.0000,1,'66Í»ÜN¾¤™Û¨i¹«','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(50,4,9,2000000.0000,0.0000,0.0000,NULL,NULL,5,31,2000000.0000,300000.0000,0.0000,85000.0000,0.0000,1915000.0000,1,'pQ¦üäCœ°øãP¹§','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(51,4,10,1000000.0000,0.0000,0.0000,NULL,NULL,0,31,1000000.0000,0.0000,0.0000,0.0000,0.0000,1000000.0000,1,'£aŞğÿA±Bßë‹ËA\r','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(52,4,11,6000000.0000,0.0000,0.0000,NULL,NULL,10,31,6000000.0000,0.0000,0.0000,900000.0000,0.0000,5100000.0000,1,'6näF­¼à‰Ÿ','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(53,4,12,1000000.0000,0.0000,0.0000,NULL,NULL,0,31,1000000.0000,0.0000,0.0000,0.0000,0.0000,1000000.0000,1,'¾›ÍıxÇG¬¾M30ÏÄë','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(54,4,13,4000000.0000,0.0000,0.0000,NULL,NULL,10,31,4000000.0000,300002.0000,0.0000,369999.8000,0.0000,3630000.2000,1,'ÀQÙ¼JÈ¨AÉ×†fTã','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(55,4,16,80000000.0000,0.0000,0.0000,NULL,NULL,20,31,80000000.0000,450000.0000,0.0000,0.0000,0.0000,80000000.0000,1,'k”®ŠØGx“QZy£9ú','2024-12-30 11:36:13','2025-01-19 09:46:36','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:36:13','KHR',0.0000),
(69,3,3,5000000.0000,0.0000,0.0000,'0.00',NULL,10,0,0.0000,0.0000,0.0000,NULL,0.0000,NULL,0,NULL,'2024-12-30 11:40:38','2024-12-30 11:40:38','2024-12-30 11:40:38','2024-12-30 11:40:38',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:40:38','KHR',0.0000),
(70,2,1,10000000.0000,0.0000,0.0000,NULL,0.0000,0,30,10000000.0000,450000.0000,0.0000,1432500.0000,0.0000,8567500.0000,1,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(71,2,2,5000000.0000,0.0000,0.0000,NULL,0.0000,0,30,5000000.0000,0.0000,0.0000,750000.0000,0.0000,4250000.0000,1,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(72,2,3,5000000.0000,0.0000,0.0000,NULL,0.0000,0,19,3166666.6700,0.0000,0.0000,475000.0000,0.0000,2691666.6700,1,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(73,2,4,4500000.0000,0.0000,0.0000,NULL,0.0000,0,30,4500000.0000,0.0000,0.0000,0.0000,0.0000,4500000.0000,1,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(74,2,5,4000000.0000,0.0000,0.0000,NULL,0.0000,0,30,4000000.0000,600000.0000,0.0000,340000.0000,0.0000,3660000.0000,1,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(75,2,6,2000000.0000,0.0000,0.0000,NULL,0.0000,0,10,666666.6700,100000.0000,0.0000,28333.3300,0.0000,638333.3300,1,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(76,2,7,4000000.0000,0.0000,0.0000,NULL,0.0000,0,26,3466666.6700,390000.0000,0.0000,307666.6700,0.0000,3159000.0000,1,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(77,2,9,2000000.0000,0.0000,0.0000,NULL,0.0000,0,30,2000000.0000,300000.0000,0.0000,85000.0000,0.0000,1915000.0000,0,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(78,2,10,1000000.0000,0.0000,0.0000,NULL,0.0000,0,30,1000000.0000,0.0000,0.0000,0.0000,0.0000,1000000.0000,1,NULL,'2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01','2025-01-19 07:50:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 07:50:01',NULL,0.0000),
(79,9,1,10000000.0000,0.0000,0.0000,NULL,0.0000,0,30,10000000.0000,450000.0000,0.0000,1432500.0000,0.0000,8567500.0000,1,'W38‰HGğºÓ¡¾“','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(80,9,2,5000000.0000,0.0000,0.0000,NULL,0.0000,0,30,5000000.0000,0.0000,0.0000,750000.0000,0.0000,4250000.0000,1,'ªĞPÚÊOú½™½¶Œ	','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(81,9,3,5000000.0000,0.0000,0.0000,NULL,0.0000,0,30,5000000.0000,0.0000,0.0000,750000.0000,0.0000,4250000.0000,1,'ëD¿\0aKH¼ŞÎ»Qˆú','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(82,9,4,4500000.0000,0.0000,0.0000,NULL,0.0000,0,30,4500000.0000,0.0000,0.0000,0.0000,0.0000,4500000.0000,1,'c´°¼øC®‚¹oEo','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(83,9,5,4000000.0000,0.0000,0.0000,NULL,0.0000,0,30,4000000.0000,600000.0000,0.0000,340000.0000,0.0000,3660000.0000,1,'”šddªK¥×±™ª¼‰','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(84,9,7,4000000.0000,0.0000,0.0000,NULL,0.0000,0,30,4000000.0000,450000.0000,0.0000,355000.0000,0.0000,3645000.0000,1,'×ñ¹N¿š‘šÑÈ','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(85,9,8,4000000.0000,0.0000,0.0000,NULL,0.0000,0,30,4000000.0000,0.0000,0.0000,400000.0000,0.0000,3600000.0000,1,'q¸ÓÔEDĞvælPø“','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(86,9,9,2000000.0000,0.0000,0.0000,NULL,0.0000,0,30,2000000.0000,300000.0000,0.0000,85000.0000,0.0000,1915000.0000,1,'vàAúJ•ŒG\Zt˜Kø','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(87,9,10,1000000.0000,0.0000,0.0000,NULL,0.0000,0,30,1000000.0000,0.0000,0.0000,0.0000,0.0000,1000000.0000,1,'¸å­ÉŞOÕ‡ôa9€gb','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(88,9,11,6000000.0000,0.0000,0.0000,NULL,0.0000,0,30,6000000.0000,0.0000,0.0000,900000.0000,0.0000,5100000.0000,1,'ŞGˆjĞuKqØ„øq½','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(89,9,12,1000000.0000,0.0000,0.0000,NULL,0.0000,0,30,1000000.0000,0.0000,0.0000,0.0000,0.0000,1000000.0000,1,'´Ã´‘ÒM\Z‰Ÿğq¡','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(90,9,13,4000000.0000,0.0000,0.0000,NULL,0.0000,0,30,4000000.0000,300002.0000,0.0000,369999.8000,0.0000,3630000.2000,1,'Ëijç®Auˆàºêo½','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000),
(91,9,16,80000000.0000,0.0000,0.0000,NULL,0.0000,0,30,80000000.0000,450000.0000,0.0000,0.0000,0.0000,80000000.0000,1,'8ì¥\0Ø¹GP¼\nšEs–a','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:36:26',NULL,0.0000);
/*!40000 ALTER TABLE `payroll_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll_list_benefits`
--

DROP TABLE IF EXISTS `payroll_list_benefits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll_list_benefits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payroll_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `benefit_id` int(11) NOT NULL,
  `full_amount` decimal(15,4) DEFAULT 0.0000,
  `used_amount` decimal(15,4) DEFAULT 0.0000,
  `withdraw_rate` decimal(10,2) DEFAULT 0.00,
  `tax_option_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `emp_benefit_id` int(11) DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `flat_tax_rate` decimal(10,2) DEFAULT 0.00,
  `disburse_id` int(11) DEFAULT NULL,
  `disbursed` int(11) DEFAULT 0,
  `target_month` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll_list_benefits`
--

LOCK TABLES `payroll_list_benefits` WRITE;
/*!40000 ALTER TABLE `payroll_list_benefits` DISABLE KEYS */;
INSERT INTO `payroll_list_benefits` VALUES
(1,1,1,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(2,1,2,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(3,1,3,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(4,1,4,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(5,1,5,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(6,1,6,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(7,1,9,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(8,1,10,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27','2024-12-18 04:56:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(9,2,1,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(10,2,2,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(11,2,3,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(12,2,4,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(13,2,5,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(14,2,6,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(15,2,7,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(16,2,9,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(17,2,10,0,0.0000,0.0000,0.00,0,'2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32','2024-12-18 04:56:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(18,3,1,1,0.0000,0.0000,70.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(19,3,2,1,100000.0000,50000.0000,50.00,2,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(20,3,3,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(21,3,4,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(22,3,5,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(23,3,7,1,100000.0000,50000.0000,50.00,3,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(24,3,8,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(25,3,9,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(26,3,10,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(27,3,11,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(28,3,12,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(29,3,16,1,0.0000,0.0000,50.00,0,'2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42','2024-12-18 04:56:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(30,3,1,2,200000.0000,140000.0000,70.00,1,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(31,3,3,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(32,3,4,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(33,3,5,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(34,3,8,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(35,3,9,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(36,3,10,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(37,3,11,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(38,3,12,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(39,3,16,0,0.0000,0.0000,100.00,0,'2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10','2024-12-30 11:27:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(40,5,1,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(41,5,2,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(42,5,3,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(43,5,4,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(44,5,5,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(45,5,7,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(46,5,8,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(47,5,9,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(48,5,10,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(49,5,11,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(50,5,12,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(51,5,13,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(52,5,16,0,0.0000,0.0000,0.00,0,'2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20','2024-12-30 11:30:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(53,4,1,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(54,4,2,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(55,4,3,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(56,4,4,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(57,4,5,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(58,4,7,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(59,4,8,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(60,4,9,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(61,4,10,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(62,4,11,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(63,4,12,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(64,4,13,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(65,4,16,0,0.0000,0.0000,100.00,0,'2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13','2024-12-30 11:36:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(66,7,1,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(67,7,2,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(68,7,3,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(69,7,4,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(70,7,5,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(71,7,7,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(72,7,8,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(73,7,9,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(74,7,10,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(75,7,11,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(76,7,12,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(77,7,13,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(78,7,16,0,0.0000,0.0000,0.00,0,'2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22','2024-12-30 11:38:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'KHR',0.00,NULL,0,NULL),
(79,9,1,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(80,9,2,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(81,9,3,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(82,9,4,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(83,9,5,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(84,9,7,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(85,9,8,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(86,9,9,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(87,9,10,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(88,9,11,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(89,9,12,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(90,9,13,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL),
(91,9,16,0,0.0000,0.0000,0.00,0,'2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26','2025-01-19 10:36:26',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,0.00,NULL,0,NULL);
/*!40000 ALTER TABLE `payroll_list_benefits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll_list_del`
--

DROP TABLE IF EXISTS `payroll_list_del`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll_list_del` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payroll_id` int(11) DEFAULT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `position_id` int(11) DEFAULT NULL,
  `process_tax` decimal(10,0) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll_list_del`
--

LOCK TABLES `payroll_list_del` WRITE;
/*!40000 ALTER TABLE `payroll_list_del` DISABLE KEYS */;
INSERT INTO `payroll_list_del` VALUES
(1,3,2,1,20,'2024-09-13 03:16:32','2024-09-13 03:16:32','2024-09-13 03:16:32','2024-09-13 03:16:32',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,1,1,1,20,'2024-09-13 03:16:45','2024-09-13 03:16:45','2024-09-13 03:16:45','2024-09-13 03:16:45',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,3,3,2,30,'2024-09-13 03:17:48','2024-09-13 03:17:48','2024-09-13 03:17:48','2024-09-13 03:17:48',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,4,4,5,30,'2024-09-13 03:18:33','2024-09-13 03:18:33','2024-09-13 03:18:33','2024-09-13 03:18:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,6,7,6,30,'2024-09-13 03:18:45','2024-09-13 03:18:45','2024-09-13 03:18:45','2024-09-13 03:18:45',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,1,2,2,30,'2024-09-13 03:18:57','2024-09-13 03:18:57','2024-09-13 03:18:57','2024-09-13 03:18:57',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `payroll_list_del` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payrolls`
--

DROP TABLE IF EXISTS `payrolls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payrolls` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `month` int(11) NOT NULL,
  `year` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `p_number` int(11) DEFAULT NULL,
  `total` decimal(16,2) DEFAULT 0.00,
  `head_count` int(11) NOT NULL DEFAULT 0,
  `authorized` int(11) DEFAULT NULL COMMENT '0.Panding\r\n1.Approved\r\n',
  `disbursed` int(11) DEFAULT NULL COMMENT '0.Panding\r\n1.Success',
  `currency_code` varchar(5) DEFAULT NULL,
  `exchange_rate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `auth_user` varchar(100) DEFAULT NULL,
  `auth_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `disburse_user` varchar(100) DEFAULT NULL,
  `disburse_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_disburse_id` binary(16) DEFAULT NULL,
  `auth_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payrolls`
--

LOCK TABLES `payrolls` WRITE;
/*!40000 ALTER TABLE `payrolls` DISABLE KEYS */;
INSERT INTO `payrolls` VALUES
(1,'October 2024',10,2024,'2024-10-01','2024-10-31',1,28704596.77,8,0,0,'KHR',40.87,'2024-10-30 01:51:32','2024-12-04 04:46:14','2024-10-30 01:51:32','2024-12-18 05:09:16',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-02-15 09:56:09',NULL,'2024-12-30 11:04:39',NULL,NULL),
(2,'November 2024',11,2024,'2024-11-01','2024-11-30',1,30381500.00,9,1,1,'KHR',40.82,'2024-10-30 01:52:06','2024-12-04 08:57:15','2024-10-30 01:52:06','2024-12-30 11:22:07',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Admin','2025-02-15 09:56:51',NULL,'2024-12-30 11:04:39','Ï»ekNH“°›ñŞÌ¡µ',1),
(3,'December 2024',12,2024,'2024-12-01','2024-12-31',1,77550403.22,12,1,1,'KHR',40.82,'2024-10-30 01:52:44','2024-11-29 04:44:57','2024-10-30 01:52:44','2025-01-19 09:59:46',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39',NULL,'2024-12-30 11:04:39',NULL,NULL),
(4,'January 2025',1,2025,'2025-01-01','2025-01-31',1,125117500.20,13,1,0,'KHR',40.87,'2024-10-30 01:53:28','2024-11-29 04:51:43','2024-10-30 01:53:28','2025-01-19 10:00:08',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2024-12-30 11:04:39',NULL,'2024-12-30 11:04:39',NULL,NULL),
(5,'Februry 2025',2,2025,'2025-02-01','2025-02-28',1,93956456.00,13,1,0,'USD',41.12,'2024-10-30 01:54:10','2024-10-30 01:54:10','2024-10-30 01:54:10','2025-01-19 10:36:08',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Admin','2025-02-18 04:20:56',NULL,'2024-12-30 11:04:39',NULL,1),
(9,'Apr2025',4,2025,'2025-04-01','2025-04-30',0,125117500.20,13,1,0,'KHR',4050.00,'2025-01-19 10:33:51','2025-01-19 10:33:51','2025-01-19 10:33:51','2025-01-19 10:42:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',NULL,'2025-01-19 10:33:51',NULL,'2025-01-19 10:33:51',NULL,NULL);
/*!40000 ALTER TABLE `payrolls` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `persons`
--

DROP TABLE IF EXISTS `persons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `persons` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `sex` varchar(10) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `nationality_id` int(11) DEFAULT NULL,
  `phone_number` varchar(50) DEFAULT NULL,
  `phone_number1` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  `national_id` varchar(250) DEFAULT NULL,
  `cp_name` varchar(250) DEFAULT NULL,
  `cp_phone_number` varchar(250) DEFAULT NULL,
  `create_user` varchar(50) NOT NULL,
  `create_uid` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `cp_email` varchar(100) DEFAULT NULL,
  `photo_file_type` varchar(100) DEFAULT NULL,
  `photo_file_name` varchar(120) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `persons`
--

LOCK TABLES `persons` WRITE;
/*!40000 ALTER TABLE `persons` DISABLE KEYS */;
INSERT INTO `persons` VALUES
(1,1,'Sinora','Sin','M','2023-03-12',15,'012567672',NULL,'dd@gmailcom',NULL,NULL,NULL,NULL,'',0,NULL,'Samsethy',1,'2023-04-19 08:53:33',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(2,1,'DR','Samsethy','M','2023-03-20',14,'012345646',NULL,'samg@mailcom',NULL,NULL,NULL,NULL,'',0,NULL,'Samsethy',1,'2023-04-19 08:53:37',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(50,1,'Darany','Ms','F','2022-10-10',14,'012555653',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-01 03:19:48',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(51,1,'','KKKKK','F','2022-09-12',14,'0125656765',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-03 10:39:11',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(52,1,'name client one','new','M','2023-01-02',14,'012555666',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-04 06:19:03','Samsethy',1,'2023-01-01 08:55:42',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(53,1,'','DDDDDD','M','2023-05-08',14,'093488789',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-04 06:40:21','Samsethy',1,'2023-05-01 12:14:24',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(54,1,'AAA','DSDF','M','2023-05-17',14,'0112225653',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-04 06:41:53','Samsethy',1,'2023-05-01 12:14:05',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(55,1,'ONE','NEW','M','2022-11-07',14,'012333221',NULL,'cddsg','fsdgdgfd',NULL,NULL,NULL,'Samsethy',1,'2022-12-04 07:09:38','Samsethy',1,'2023-01-01 09:02:03',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(56,1,'Sobana','Bun','F','2022-10-03',14,'0115656565',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-06 04:24:58',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(57,1,'','Borya','M','2022-09-05',14,'0125689898',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-06 05:02:15','Samsethy',1,'2023-03-01 09:13:21',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(58,1,'','DDGDGDGD','F','2022-12-06',14,'0125686455',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-07 10:20:23',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(59,1,'','Sonary','F','2022-08-02',14,'0102256765',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-08 02:52:09',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(60,1,'','Ginara','F','2022-09-05',14,'01023765423',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-08 03:03:45',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(61,1,'name','Funny','F','2022-10-10',14,'011235768',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-08 04:01:25',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(62,1,'one','some','M','2022-06-06',14,'012565656',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-09 03:04:17','Samsethy',1,'2023-01-01 07:41:17',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(63,1,'','KKKKK','F',NULL,14,'01025657667',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-10 12:10:53',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(64,1,'','KKK1','F',NULL,14,'01245656',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-10 12:14:08',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(65,1,'','HHH2','F',NULL,14,'011023255',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-10 12:23:16',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(66,1,'','HKKK','F',NULL,14,'01245657',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-10 12:25:59',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(67,1,'','GGG1','M',NULL,14,'0125765676',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-10 12:30:24',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(68,1,'','sfddgfdgdfgdfg','F',NULL,14,'012234353',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-10 13:53:28',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(69,1,'','sdgdfhfdhgfh','F',NULL,14,'012456576',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-10 13:55:17',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(70,1,'','sdfdggdf','F','2022-08-08',14,'012456546',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-11 04:46:44',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(71,1,'','sfsdgfdgd','F',NULL,14,'012565676',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-11 05:53:57',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(72,1,'','HJKJKJK','F',NULL,14,'010566767',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-11 18:44:14',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(73,1,'','vikara','M',NULL,14,'0102343322',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2022-12-16 07:10:24',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(74,1,NULL,NULL,'M','2022-10-03',NULL,'012565656',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 05:42:35',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(75,1,NULL,NULL,'M','2022-06-06',NULL,'012565656',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 05:42:54',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(76,1,NULL,NULL,'M','2022-06-06',NULL,'012565656',NULL,NULL,'admingmailcom',NULL,NULL,NULL,'Samsethy',1,'2023-01-01 05:45:07',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(77,1,NULL,NULL,'M','1998-03-02',NULL,'012565656',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 05:45:19',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(78,1,NULL,NULL,'M','2022-09-05',NULL,'012998898',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 05:46:04',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(79,1,'','MMMMMM','F','2007-07-10',14,'012455465',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 07:54:26',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(80,1,'','HEHEERER','F',NULL,14,'0122323243',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 09:01:05',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(81,1,'changed name','different','F','2022-11-07',14,'01255666756',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 09:08:04',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(82,1,'','sovannary','M','2022-06-02',14,'093488777',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 09:15:20','Samsethy',1,'2023-01-01 09:33:51',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(83,1,'Dane','Chea','M','2022-08-08',14,'012456565',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 09:19:36','Samsethy',1,'2023-01-01 09:44:08',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(84,1,'','GGGGG1','M','2023-01-09',14,'012546565',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-01 09:27:42','Samsethy',1,'2023-01-01 09:44:49',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(85,1,'','Liza','M','2022-11-07',14,'01234546',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-02 15:15:53','Samsethy',1,'2023-01-02 15:34:18',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(86,1,'','dsfsfdsf','M','2022-09-06',14,'012234324',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-05 02:57:54','Samsethy',1,'2023-01-05 02:59:33',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(87,1,'','Dyna','M','2022-08-08',14,'0124565464',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-05 03:28:35','Samsethy',1,'2023-01-10 11:45:28',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(88,1,'pat','ABC','F','2022-11-06',14,'012456456',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-11 09:12:58',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(89,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'sam2gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:39:59',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(90,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'sam2gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:40:33',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(91,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'sam2gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:44:37',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(92,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'sam2gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:44:39',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(93,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'sam2gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:44:40',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(94,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:47:49',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(95,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:47:51',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(96,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:52:04',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(97,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 02:52:42',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(98,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 03:10:27',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(99,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 03:10:28',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(100,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 03:10:28',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(101,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 03:10:29',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(102,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 03:10:29','Samsethy',1,'2023-02-21 21:43:50',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(103,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 03:10:41','Samsethy',1,'2023-01-14 15:29:45',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(104,1,NULL,NULL,'M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-12 06:48:25',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(105,1,'','dfgdfhf','F',NULL,14,'02334534543',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-19 11:27:48',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(106,1,'','sadsfd','F','2023-01-02',14,'012324332',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-01-19 11:36:28',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(107,1,'','sdfgdgf','F',NULL,14,'02324',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-02-09 00:40:25',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(108,1,'pov','srey','F',NULL,14,'01255665',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-02-21 23:19:49',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(109,1,'','jghjghjg','F',NULL,14,'012324235',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-02-21 23:45:38',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(110,1,'','Dyna','F',NULL,14,'01325435',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-02-21 23:47:42',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(111,1,'','Daravan','M','2023-03-06',14,'012435455',NULL,NULL,'sdfsdgdg',NULL,NULL,NULL,'Samsethy',1,'2023-03-06 04:36:39','Samsethy',1,'2023-03-06 06:23:05',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(112,1,'','HKKK','M','2023-01-08',14,'012456575',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-03-06 07:01:22','Samsethy',1,'2023-03-06 07:14:40',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(113,1,'Sophana','Sin','F','2022-09-11',14,'0234565756',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-03-06 07:15:52',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(114,1,'','Solika','F','2023-02-05',14,'012464565',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-03-06 07:31:31',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(115,1,'','Dyna','M','2023-01-08',14,'023546657',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-03-06 08:29:47','Samsethy',1,'2023-04-19 16:57:41',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(116,1,'','Gonna','M','2023-03-26',14,'023546641',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-03-06 09:20:43','Samsethy',1,'2023-04-19 17:01:13',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(117,1,'THOUN','Samsethy','M','2000-01-01',NULL,'012345646',NULL,'samgmailcom',NULL,NULL,NULL,NULL,'sam',4,'2023-03-20 12:52:13',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(118,1,'sfddsg','GGG','M','2022-12-05',14,'011255671',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-03-20 20:32:25','Samsethy',1,'2023-04-19 17:23:45',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(119,1,'','Dynano','F','2023-03-05',14,'0124565464',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-03-31 05:45:55',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(120,1,'sdsfds','Sopheara','M','2022-11-06',14,'023546645',NULL,'sdfsdfdsdfdsg email','adddfdfgdgdresss',NULL,NULL,NULL,'Samsethy',1,'2023-04-04 09:30:17','Samsethy',1,'2023-04-19 16:59:01',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(121,1,'','Sinara','F','2022-10-16',14,'01111221',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-08 15:42:16',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(122,1,'','Sopan','F','2023-02-12',14,'01167661',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-08 15:42:37',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(123,1,'','Sotheara','F','2023-04-02',14,'015556765',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-08 15:55:18',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(124,1,'DG Name','new','M','2023-04-02',14,'01146456',NULL,'sfdssdgdgcom','dsfdsgdfg',NULL,NULL,NULL,'Samsethy',1,'2023-04-09 03:14:06','Samsethy',1,'2023-04-19 17:35:04',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(125,1,'one A','Some','F','2022-02-06',14,'011456456',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-09 08:43:38',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(126,1,'','sasfsd','M','2023-04-09',14,'012214234',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-09 09:09:00',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(127,1,'','Fana','M','1998-04-18',14,'0124546456',NULL,'fana@gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-18 04:48:33',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(136,0,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(137,1,'HHH','GGG','M',NULL,14,'011565656',NULL,'sds@gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-19 08:31:25',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(138,1,' KKK','JJJ','M',NULL,14,'0234234',NULL,'dd@gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-19 08:32:37',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(139,1,'P','NEW','F','2000-04-21',14,'011235325',NULL,'dd@gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-21 08:44:11',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(140,1,'LALA','NEW','F','1998-04-21',14,'0125657567',NULL,'sdfdf@gmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-21 08:47:02',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(141,1,'VVV','NEW','M','1993-04-21',14,'423756357690',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-21 08:55:54',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(142,1,'AND REAL V','HYPER','M','1998-04-21',14,'011456457657',NULL,'sdsgmailcom',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-21 08:58:41','Samsethy',1,'2023-04-21 15:28:45',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(143,1,'one A','Some','M','1990-04-21',14,'011456456456',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-21 16:48:29','Samsethy',1,'2023-04-23 15:28:36',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(144,1,'','Davan','F','1995-04-24',14,'0112324234',NULL,'dfdsf',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-23 18:18:09',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(145,1,'Patient','New','M','1991-04-24',14,'012235345',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-23 18:29:31',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(146,1,'','fdgfdgdfgdfg','F','1990-04-24',14,'012243545',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-24 02:39:03',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(147,1,'','fsdfdsfgdgfd','M','1990-04-27',14,'012214324523',NULL,'ddgmailcom','fgertert',NULL,NULL,NULL,'Samsethy',1,'2023-04-26 17:27:36','Samsethy',1,'2023-05-01 14:25:02',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(148,1,'','fdfdgfdgfdg','M','1987-04-27',14,'011234232',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-26 17:59:00',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(149,1,'','DFFFSdf','M','1987-04-27',14,'012435456',NULL,'dfdggdf','dfdghfdh',NULL,NULL,NULL,'Samsethy',1,'2023-04-26 18:02:36','Samsethy',1,'2023-05-02 03:27:08',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(150,1,'','fsddfg','M','1988-04-27',14,'0124543645',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-26 18:06:41',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(151,1,'','sdsdfgfdgfdgfd','M','1990-04-27',14,'0123534645',NULL,'errt','dfdgdfhfghfghfg',NULL,NULL,NULL,'Samsethy',1,'2023-04-26 18:09:21','Samsethy',1,'2023-05-01 12:20:44',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(152,1,'','Liza','M','2022-12-05',14,'0123454645',NULL,'somegmailcom','sfddsgf BBB',NULL,NULL,NULL,'Samsethy',1,'2023-04-26 18:10:23','Samsethy',1,'2023-05-01 12:27:28',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(153,1,'name','new','M','2022-10-02',14,'0124354365',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-26 18:11:13','Samsethy',1,'2023-04-30 11:09:41',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(154,1,'p1','Super','M','2022-12-05',14,'012345346',NULL,NULL,NULL,NULL,NULL,NULL,'Samsethy',1,'2023-04-27 10:53:52','Samsethy',1,'2023-05-01 04:42:40',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(155,1,'NEW','BBB','M','1993-05-01',14,'0123243543',NULL,'dfdsfdfd',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-05-01 11:53:18',NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(156,1,'','Sotheary','M','2023-03-12',14,'012234325345',NULL,'sotheary@gmail.com',NULL,NULL,NULL,NULL,'Samsethy',1,'2023-05-23 02:49:26','Samsethy',1,'2023-05-23 02:49:37',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `persons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pmt_status`
--

DROP TABLE IF EXISTS `pmt_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pmt_status` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(25) DEFAULT NULL COMMENT 'This col is for status in enrollment',
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pmt_status`
--

LOCK TABLES `pmt_status` WRITE;
/*!40000 ALTER TABLE `pmt_status` DISABLE KEYS */;
INSERT INTO `pmt_status` VALUES
(1,'pending',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(2,'verified',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(3,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(4,'Surcharge',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `pmt_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `positions`
--

DROP TABLE IF EXISTS `positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `positions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `job_level_id` int(11) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `salary` decimal(10,2) NOT NULL,
  `inactive` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `positions`
--

LOCK TABLES `positions` WRITE;
/*!40000 ALTER TABLE `positions` DISABLE KEYS */;
INSERT INTO `positions` VALUES
(1,7,'HR',2,80000000.00,0,'2024-10-31 03:31:19','2024-12-05 07:41:57','2024-10-31 03:31:19','2024-10-31 03:31:19',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(2,1,'dfg',2,123456.00,1,'2024-10-31 03:35:11','2024-12-13 09:28:46','2024-10-31 03:35:11','2024-10-31 03:35:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(3,6,'Sell',7,25000000.00,0,'2024-10-31 03:36:24','2024-12-05 07:20:59','2024-10-31 03:36:24','2024-10-31 03:36:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(4,6,'PHP  MySQL',4,3000000.00,0,'2024-11-04 09:24:21','2024-12-05 07:21:07','2024-11-04 09:24:21','2024-11-04 09:24:21',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(5,6,'FrontEnd Developer',4,1000000.00,0,'2024-11-04 10:03:16','2024-12-05 07:21:16','2024-11-04 10:03:16','2024-11-04 10:03:16',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(6,6,'BackEnd Developer',4,4000000.00,0,'2024-11-05 02:20:57','2024-12-05 07:21:22','2024-11-05 02:20:57','2024-11-05 02:20:57',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(7,6,'UX  UI Designer',4,2000000.00,0,'2024-11-05 02:24:03','2024-12-05 07:21:28','2024-11-05 02:24:03','2024-11-05 02:24:03',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(8,6,'FrontEnd',4,1000000.00,0,'2024-11-05 02:29:39','2024-12-05 07:21:35','2024-11-05 02:29:39','2024-11-05 02:29:39',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(9,2,'CEO',1,10000000.00,0,'2024-12-05 07:22:29','2024-12-05 07:41:48','2024-12-05 07:22:29','2024-12-05 07:22:29',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(10,1,'Board',1,8000.00,0,'2024-12-05 08:07:49','2024-12-05 08:07:49','2024-12-05 08:07:49','2024-12-05 08:07:49',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(11,7,'Sell HD',3,1000000.00,1,'2024-12-05 08:09:33','2024-12-05 08:09:33','2024-12-05 08:09:33','2024-12-05 08:09:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR');
/*!40000 ALTER TABLE `positions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prepaid_trans`
--

DROP TABLE IF EXISTS `prepaid_trans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prepaid_trans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `prepaid_id` int(11) DEFAULT NULL,
  `session_id` int(11) DEFAULT NULL,
  `trx_amount` decimal(10,2) DEFAULT NULL,
  `trx_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `level_id` int(11) DEFAULT NULL,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `cancel` tinyint(4) DEFAULT 0 COMMENT 'Demote or other.. | 1,0',
  `remarks` varchar(300) DEFAULT NULL,
  `term_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prepaid_trans`
--

LOCK TABLES `prepaid_trans` WRITE;
/*!40000 ALTER TABLE `prepaid_trans` DISABLE KEYS */;
INSERT INTO `prepaid_trans` VALUES
(8,8,1,450.00,'2024-07-27 07:21:39.222898',1,'2024-07-27 07:21:39.222898',1,'Admin','2024-07-27 07:21:39.222898',1,'Admin',1,0,NULL,12,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `prepaid_trans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `price_list_names`
--

DROP TABLE IF EXISTS `price_list_names`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_list_names` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `kg_marker` decimal(10,0) NOT NULL,
  `create_user` varchar(35) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `id_default` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `price_list_names`
--

LOCK TABLES `price_list_names` WRITE;
/*!40000 ALTER TABLE `price_list_names` DISABLE KEYS */;
/*!40000 ALTER TABLE `price_list_names` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotion_tracks`
--

DROP TABLE IF EXISTS `promotion_tracks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotion_tracks` (
  `promo_id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `change_type` varchar(50) DEFAULT NULL,
  `old_value` decimal(10,0) DEFAULT NULL,
  `new_value` decimal(10,0) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`promo_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotion_tracks`
--

LOCK TABLES `promotion_tracks` WRITE;
/*!40000 ALTER TABLE `promotion_tracks` DISABLE KEYS */;
/*!40000 ALTER TABLE `promotion_tracks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `referals`
--

DROP TABLE IF EXISTS `referals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `referals` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) DEFAULT NULL,
  `referrer_id` int(11) DEFAULT NULL,
  `referrer_type` varchar(30) DEFAULT NULL,
  `commission` decimal(10,2) DEFAULT 0.00,
  `commission_type` varchar(30) DEFAULT NULL COMMENT 'commission type can be discount as percentage or cash',
  `is_paid` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `invoice_id` int(11) DEFAULT NULL COMMENT 'get commission in invoice id',
  `use_date` date DEFAULT NULL,
  `use_invoice_id` int(11) DEFAULT NULL COMMENT 'use in invoice id',
  `remarks` varchar(250) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referals`
--

LOCK TABLES `referals` WRITE;
/*!40000 ALTER TABLE `referals` DISABLE KEYS */;
INSERT INTO `referals` VALUES
(1,58,54,'student',10.00,'percentage',0,'2024-07-11 07:18:57','2024-08-20 20:56:09',1,1,'Admin','Admin',1,NULL,NULL,NULL,'Chan Leonado has received 10% by recommended to Sokan','p÷’çIH4’Øƒ8Ìwá'),
(2,59,55,'student',15.00,'percentage',0,'2024-07-11 07:39:28','2024-08-20 20:56:07',1,1,'Admin','Admin',1,NULL,NULL,NULL,'fsdf has recommended by student t1','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `referals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `referrals`
--

DROP TABLE IF EXISTS `referrals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `referrals` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` int(11) DEFAULT NULL,
  `referrer_id` int(11) DEFAULT NULL,
  `referrer_type` varchar(30) DEFAULT NULL,
  `commission` decimal(10,2) DEFAULT 0.00,
  `commission_type` varchar(30) DEFAULT NULL COMMENT 'commission type can be discount as percentage or cash',
  `is_paid` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `invoice_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referrals`
--

LOCK TABLES `referrals` WRITE;
/*!40000 ALTER TABLE `referrals` DISABLE KEYS */;
/*!40000 ALTER TABLE `referrals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rejoins`
--

DROP TABLE IF EXISTS `rejoins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rejoins` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `rejoin_date` date DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NULL DEFAULT current_timestamp(),
  `update_date` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rejoins`
--

LOCK TABLES `rejoins` WRITE;
/*!40000 ALTER TABLE `rejoins` DISABLE KEYS */;
INSERT INTO `rejoins` VALUES
(1,3,'2024-12-10','In','2024-11-13 02:57:25','2024-11-13 03:58:02','2024-11-13 02:57:25','2024-11-13 03:58:02',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `rejoins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `module_id` int(11) NOT NULL DEFAULT 100,
  `code` varchar(35) DEFAULT '',
  `name` varchar(150) NOT NULL,
  `category` varchar(20) NOT NULL COMMENT 'category= "payment","enrollment","schedule".  => show reports by category or group  of report',
  `params` varchar(250) DEFAULT NULL,
  `display_order` int(11) DEFAULT NULL,
  `hidden` tinyint(4) NOT NULL DEFAULT 0,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `description` varchar(350) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `permission_id` int(11) DEFAULT NULL,
  `app_id` binary(16) DEFAULT NULL,
  `category_id` int(11) DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
INSERT INTO `reports` VALUES
(1,247,'attendance_report','Attendance Report','Company Report','start_date|end_date|staff',NULL,0,'Admin','2025-02-17 22:13:06',1,'2025-02-17 22:13:06','Admin',1,NULL,NULL,NULL,518,'Šä–ôÈ´w!µ²ëÛÅF',1),
(2,247,'payroll_list','Payroll List','Company Report','start_date|end_date|staff',NULL,0,'Admin','2025-02-17 22:21:05',1,'2025-02-18 03:02:16','Admin',1,NULL,NULL,NULL,519,'Šä–ôÈ´w!µ²ëÛÅF',1),
(3,247,'employee_benefits_report','Employee Benefits report','Company Report','start_date|end_date|status|staff',NULL,0,'Admin','2025-02-17 22:22:50',1,'2025-02-17 22:22:50','Admin',1,NULL,NULL,NULL,520,'Šä–ôÈ´w!µ²ëÛÅF',1),
(4,247,'employee_account_report','Employee Account report','Company Report','start_date|end_date|staff',NULL,0,'Admin','2025-02-17 22:23:40',1,'2025-02-17 22:23:40','Admin',1,NULL,NULL,NULL,521,'Šä–ôÈ´w!µ²ëÛÅF',1),
(5,247,'wallet_account_list','Wallet account list','Company Report','start_date|end_date|staff',NULL,0,'Admin','2025-02-17 22:24:22',1,'2025-02-17 22:24:22','Admin',1,NULL,NULL,NULL,522,'Šä–ôÈ´w!µ²ëÛÅF',1),
(6,247,'payslip_print','Payslip print','Company Report','staff',NULL,0,'Admin','2025-02-17 22:25:09',1,'2025-02-17 22:25:09','Admin',1,NULL,NULL,NULL,523,'Šä–ôÈ´w!µ²ëÛÅF',1),
(7,247,'employee_movement_report','Employee Movement report','Company Report','start_date|end_date|staff|event_name',NULL,0,'Admin','2025-02-17 22:25:58',1,'2025-02-17 22:25:58','Admin',1,NULL,NULL,NULL,524,'Šä–ôÈ´w!µ²ëÛÅF',1),
(8,247,'print_employee_CV','Print Employee CV','Company Report','staff',NULL,0,'Admin','2025-02-17 22:26:41',1,'2025-02-17 22:26:41','Admin',1,NULL,NULL,NULL,525,'Šä–ôÈ´w!µ²ëÛÅF',1);
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resignations`
--

DROP TABLE IF EXISTS `resignations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `resignations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) NOT NULL,
  `effective_date` date NOT NULL,
  `resign_date` date NOT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resignations`
--

LOCK TABLES `resignations` WRITE;
/*!40000 ALTER TABLE `resignations` DISABLE KEYS */;
INSERT INTO `resignations` VALUES
(1,6,'2024-11-11','2024-11-01',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-12 05:54:57','2024-11-12 05:54:57','2024-11-12 05:54:57','2024-11-12 05:54:57',1,1,'Admin','Admin'),
(2,3,'2024-11-20','2024-11-01',NULL,'p÷’çIH4’Øƒ8Ìwá',1,'2024-11-13 02:45:37','2024-11-13 02:45:37','2024-11-13 02:45:37','2024-11-13 02:45:37',1,1,'Admin','Admin');
/*!40000 ALTER TABLE `resignations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salary_histories`
--

DROP TABLE IF EXISTS `salary_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `salary_histories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `org_position_id` int(11) DEFAULT NULL,
  `org_salary` decimal(10,2) DEFAULT NULL,
  `new_position_id` int(11) DEFAULT NULL,
  `new_salary` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary_histories`
--

LOCK TABLES `salary_histories` WRITE;
/*!40000 ALTER TABLE `salary_histories` DISABLE KEYS */;
/*!40000 ALTER TABLE `salary_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scan_plans`
--

DROP TABLE IF EXISTS `scan_plans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `scan_plans` (
  `id` int(10) unsigned NOT NULL,
  `shift_details_id` int(11) DEFAULT NULL,
  `scan_time` varchar(100) DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scan_plans`
--

LOCK TABLES `scan_plans` WRITE;
/*!40000 ALTER TABLE `scan_plans` DISABLE KEYS */;
/*!40000 ALTER TABLE `scan_plans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schools`
--

DROP TABLE IF EXISTS `schools`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `schools` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `location` varchar(250) DEFAULT NULL,
  `established_year` year(4) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schools`
--

LOCK TABLES `schools` WRITE;
/*!40000 ALTER TABLE `schools` DISABLE KEYS */;
INSERT INTO `schools` VALUES
(1,'Royal University of Phnom Penh','Phnom Penh, Cambodia',1991,NULL,'2024-10-18 02:51:32','2024-10-18 02:51:32',NULL,NULL,NULL,NULL,NULL),
(2,'Western Univerity','Phnom Penh',NULL,NULL,'2025-01-19 05:04:10','2025-01-19 05:04:10',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `schools` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sender_business_types`
--

DROP TABLE IF EXISTS `sender_business_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sender_business_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `business_type` varchar(150) NOT NULL,
  `allow_register` tinyint(4) DEFAULT 1,
  `applyTo` varchar(25) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sender_business_types`
--

LOCK TABLES `sender_business_types` WRITE;
/*!40000 ALTER TABLE `sender_business_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `sender_business_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sender_classes`
--

DROP TABLE IF EXISTS `sender_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sender_classes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sender_id` int(11) DEFAULT NULL,
  `sender_class` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT 1,
  `update_date` timestamp NULL DEFAULT current_timestamp(),
  `create_date` timestamp NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sender_classes`
--

LOCK TABLES `sender_classes` WRITE;
/*!40000 ALTER TABLE `sender_classes` DISABLE KEYS */;
/*!40000 ALTER TABLE `sender_classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sender_code_control`
--

DROP TABLE IF EXISTS `sender_code_control`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sender_code_control` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `last_id` int(11) DEFAULT NULL,
  `prefix` varchar(10) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sender_code_control`
--

LOCK TABLES `sender_code_control` WRITE;
/*!40000 ALTER TABLE `sender_code_control` DISABLE KEYS */;
/*!40000 ALTER TABLE `sender_code_control` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sender_price_list`
--

DROP TABLE IF EXISTS `sender_price_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sender_price_list` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sender_id` int(11) NOT NULL,
  `price_per_kg` decimal(10,2) NOT NULL,
  `start_kg` decimal(10,2) NOT NULL,
  `end_kg` decimal(10,2) NOT NULL,
  `zone_code` varchar(15) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `base_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `delivery_type` varchar(25) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `never_expires` tinyint(4) DEFAULT 1,
  `price_option` varchar(15) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT current_timestamp(),
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sender_price_list`
--

LOCK TABLES `sender_price_list` WRITE;
/*!40000 ALTER TABLE `sender_price_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `sender_price_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sender_statuses`
--

DROP TABLE IF EXISTS `sender_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sender_statuses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(35) NOT NULL,
  `name` varchar(35) NOT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sender_statuses`
--

LOCK TABLES `sender_statuses` WRITE;
/*!40000 ALTER TABLE `sender_statuses` DISABLE KEYS */;
/*!40000 ALTER TABLE `sender_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sender_type`
--

DROP TABLE IF EXISTS `sender_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sender_type` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sender_type`
--

LOCK TABLES `sender_type` WRITE;
/*!40000 ALTER TABLE `sender_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `sender_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seniority`
--

DROP TABLE IF EXISTS `seniority`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `seniority` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `period` varchar(100) DEFAULT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seniority`
--

LOCK TABLES `seniority` WRITE;
/*!40000 ALTER TABLE `seniority` DISABLE KEYS */;
INSERT INTO `seniority` VALUES
(3,3,'2 Years','Lorem ipsum dolor sit amet consectetur adipisicing elit Expedita',300,'2024-10-07 09:31:47','2024-10-09 04:14:27','2024-10-07 09:31:47','2024-10-07 09:31:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,10,'5 Years','Overtime after work',100,'2024-10-08 02:15:58','2024-10-08 02:48:49','2024-10-08 02:15:58','2024-10-08 02:15:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,6,'5 Years','Bonus in year',111,'2024-10-08 02:30:38','2024-10-08 02:49:02','2024-10-08 02:30:38','2024-10-08 02:30:38',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,7,'4 Years','red apple',222,'2024-10-08 02:42:08','2024-10-08 02:48:29','2024-10-08 02:42:08','2024-10-08 02:42:08',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(13,5,'4 Years','Bonus in year',100,'2024-10-09 02:56:18','2024-10-09 02:56:18','2024-10-09 02:56:18','2024-10-09 02:56:18',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(14,8,'4 Years','Bonus in year',500,'2024-10-09 03:03:43','2024-10-09 03:03:43','2024-10-09 03:03:43','2024-10-09 03:03:43',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(15,2,'5 Years','Bonus in year',12,'2024-10-09 03:35:16','2024-10-09 03:35:16','2024-10-09 03:35:16','2024-10-09 03:35:16',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `seniority` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `shortcut` varchar(10) DEFAULT NULL,
  `checkin_time` time DEFAULT NULL,
  `checkout_time` time DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
(1,1,'Half Day Morning','HDM','07:00:00','11:30:00','2023-10-10 05:56:26','2023-11-21 20:21:43',NULL,NULL,6,'Leng','p÷’çIH4’Øƒ8Ìwá'),
(2,1,'Full Day','FD','07:00:00','16:30:00','2023-10-10 05:56:26','2023-11-21 20:20:53',NULL,NULL,6,'Leng','p÷’çIH4’Øƒ8Ìwá'),
(3,1,'Half Day Afternoon','HDA','12:30:00','16:30:00','2023-10-10 05:56:26','2023-11-21 20:22:30',NULL,NULL,6,'Leng','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings_invoice_currency`
--

DROP TABLE IF EXISTS `settings_invoice_currency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings_invoice_currency` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `currency_code` varchar(10) NOT NULL,
  `exchange_rate` decimal(10,4) NOT NULL,
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings_invoice_currency`
--

LOCK TABLES `settings_invoice_currency` WRITE;
/*!40000 ALTER TABLE `settings_invoice_currency` DISABLE KEYS */;
INSERT INTO `settings_invoice_currency` VALUES
(1,1,'USD',4501.0000,'2024-07-27 07:21:41.078820',1,'Admin',NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `settings_invoice_currency` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings_number`
--

DROP TABLE IF EXISTS `settings_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings_number` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `key` varchar(20) NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `description` varchar(150) DEFAULT NULL,
  `category` varchar(25) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings_number`
--

LOCK TABLES `settings_number` WRITE;
/*!40000 ALTER TABLE `settings_number` DISABLE KEYS */;
INSERT INTO `settings_number` VALUES
(1,1,'USE_TRACK_PREFIX',1.00,'Use Prefix for tracking number',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(3,1,'PRICE_PER_KG',0.15,'Delivery Fee per KG',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(4,1,'MULTI_WS_OP',1.00,'Multiple Warehouse Operation = 1 or 0. This denotes if the company has multiple branches in differrent locations or diffent offices ',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(13,1,'COD_FEE_PERCENT',0.07,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(14,1,'EXCHANGE_RATE_BUY',4100.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(15,1,'EXCHANGE_RATE_SELL',4100.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(16,0,'DEFAULT_BASE_FEE',1.20,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `settings_number` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings_string`
--

DROP TABLE IF EXISTS `settings_string`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings_string` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `op_key` varchar(25) NOT NULL,
  `op_value` varchar(200) DEFAULT '',
  `description` varchar(150) DEFAULT NULL,
  `category` varchar(25) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings_string`
--

LOCK TABLES `settings_string` WRITE;
/*!40000 ALTER TABLE `settings_string` DISABLE KEYS */;
INSERT INTO `settings_string` VALUES
(1,1,'invoice_signer_name','Samsethy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(2,1,'pmt_account_number','00601893',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(3,1,'pmt_account_name','Samsethy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(4,1,'pmt_bank_name','ABA',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(5,1,'invoice_base_currency','USD',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(6,1,'invoice_currency','USD',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `settings_string` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shift_details`
--

DROP TABLE IF EXISTS `shift_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `shift_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `work_shift_id` int(11) DEFAULT NULL,
  `day` varchar(100) DEFAULT NULL,
  `time` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `action` varchar(100) NOT NULL,
  `session` varchar(10) DEFAULT NULL,
  `start_time` varchar(10) DEFAULT NULL,
  `end_time` varchar(10) DEFAULT NULL,
  `shift_order_number` int(11) DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shift_details`
--

LOCK TABLES `shift_details` WRITE;
/*!40000 ALTER TABLE `shift_details` DISABLE KEYS */;
INSERT INTO `shift_details` VALUES
(1,1,'Tue','8:00AM','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(2,1,'Mon','8:00AM','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(3,1,'Wed','8:00AM','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(4,1,'Thu','8:00AM','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(5,1,'Fri','8:00AM','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(6,1,'Sat','8:00AM','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17','2024-11-22 06:38:17',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(7,1,'Tue','12:00PM','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(8,1,'Mon','12:00PM','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(9,1,'Wed','12:00PM','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(10,1,'Thu','12:00PM','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(11,1,'Fri','12:00PM','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(12,1,'Sat','12:00PM','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24','2024-11-22 06:53:24',1,1,'','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(13,2,'Tue','8:00AM','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(14,2,'Mon','8:00AM','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(15,2,'Wed','8:00AM','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(16,2,'Thu','8:00AM','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(17,2,'Fri','8:00AM','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(18,2,'Sat','8:00AM','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52','2024-11-22 07:35:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckIn',NULL,NULL,NULL,1),
(19,2,'Tue','12:00PM','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(20,2,'Mon','12:00PM','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(21,2,'Wed','12:00PM','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(22,2,'Thu','12:00PM','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(23,2,'Fri','12:00PM','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','CheckOut',NULL,NULL,NULL,1),
(24,2,'Sat','12:00PM','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13','2024-11-22 07:45:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Day Off',NULL,NULL,NULL,1),
(25,2,'Tue','12:00PM','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','DayOff',NULL,NULL,NULL,1),
(26,2,'Mon','12:00PM','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(27,2,'Wed','12:00PM','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(28,2,'Thu','12:00PM','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(29,2,'Fri','12:00PM','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(30,2,'Sat','12:00PM','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28','2024-11-22 09:29:28',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(31,2,'Tue','12:00PM','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(32,2,'Mon','12:00PM','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(33,2,'Wed','12:00PM','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(34,2,'Thu','12:00PM','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(35,2,'Fri','12:00PM','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(36,2,'Sat','12:00PM','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39','2024-11-22 10:38:39',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(37,2,'Mon','13:15','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(38,2,'Tue','13:15','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(39,2,'Wed','13:15','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(40,2,'Thu','13:15','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(41,2,'Fri','13:15','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(42,2,'Sat','13:15','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(43,2,'Sun','13:15','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01','2024-11-23 04:16:01',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(44,2,'Mon','17:17','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(45,2,'Tue','17:17','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(46,2,'Wed','17:17','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(47,2,'Thu','17:17','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(48,2,'Fri','17:17','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(49,2,'Sat','17:17','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(50,2,'Sun','17:17','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33','2024-11-23 04:17:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(51,2,'Mon','17:30','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(52,2,'Tue','17:30','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(53,2,'Wed','17:30','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(54,2,'Thu','17:30','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(55,2,'Fri','17:30','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(56,2,'Sat','17:30','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(57,2,'Sun','17:30','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47','2024-11-23 04:17:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(58,2,'Mon','21:30','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(59,2,'Tue','21:30','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(60,2,'Wed','21:30','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(61,2,'Thu','21:30','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(62,2,'Fri','21:30','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(63,2,'Sat','21:30','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(64,2,'Sun','21:30','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00','2024-11-23 04:18:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(65,6,'Mon','12:00','2024-11-23 04:56:47','2024-11-23 04:56:47','2024-11-23 04:56:47','2024-11-23 04:56:47',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(66,6,'Tue','17:00','2024-11-23 04:57:18','2024-11-23 04:57:18','2024-11-23 04:57:18','2024-11-23 04:57:18',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(67,6,'Wed','07:00','2024-11-23 04:57:56','2024-11-23 04:57:56','2024-11-23 04:57:56','2024-11-23 04:57:56',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(68,5,'Mon','08:00','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(69,5,'Tue','08:00','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(70,5,'Wed','08:00','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(71,5,'Thu','08:00','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(72,5,'Fri','08:00','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(73,5,'Sat','08:00','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(74,5,'Sun','08:00','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06','2024-11-23 04:59:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(75,4,'Mon','12:03','2024-11-23 05:03:56','2024-11-23 05:03:56','2024-11-23 05:03:56','2024-11-23 05:03:56',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(76,4,'Tue','12:03','2024-11-23 05:03:56','2024-11-23 05:03:56','2024-11-23 05:03:56','2024-11-23 05:03:56',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(77,3,'Mon','12:05','2024-11-23 05:05:06','2024-11-23 05:05:06','2024-11-23 05:05:06','2024-11-23 05:05:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(78,3,'Wed','12:05','2024-11-23 05:05:06','2024-11-23 05:05:06','2024-11-23 05:05:06','2024-11-23 05:05:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(79,3,'Mon','17:05','2024-11-23 05:05:35','2024-11-23 05:05:35','2024-11-23 05:05:35','2024-11-23 05:05:35',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(80,3,'Wed','17:05','2024-11-23 05:05:35','2024-11-23 05:05:35','2024-11-23 05:05:35','2024-11-23 05:05:35',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(81,1,'Mon','10:21','2024-11-25 03:21:21','2024-11-25 03:21:21','2024-11-25 03:21:21','2024-11-25 03:21:21',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(82,1,'Tue','10:22','2024-11-25 03:22:09','2024-11-25 03:22:09','2024-11-25 03:22:09','2024-11-25 03:22:09',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(83,1,'Wed','10:22','2024-11-25 03:22:09','2024-11-25 03:22:09','2024-11-25 03:22:09','2024-11-25 03:22:09',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(84,1,'Mon','10:25','2024-11-25 03:25:10','2024-11-25 03:25:10','2024-11-25 03:25:10','2024-11-25 03:25:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check Out',NULL,NULL,NULL,1),
(85,9,'Mon','20:00','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(86,9,'Tue','20:00','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(87,9,'Wed','20:00','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(88,9,'Thu','20:00','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(89,9,'Fri','20:00','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1),
(90,9,'Sat','20:00','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15','2024-12-13 09:01:15',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','Check In',NULL,NULL,NULL,1);
/*!40000 ALTER TABLE `shift_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shifts`
--

DROP TABLE IF EXISTS `shifts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `shifts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shifts`
--

LOCK TABLES `shifts` WRITE;
/*!40000 ALTER TABLE `shifts` DISABLE KEYS */;
INSERT INTO `shifts` VALUES
(1,'morning','2023-07-28 07:25:17','2023-07-28 07:25:17',NULL,NULL,NULL,NULL,0,'p÷’çIH4’Øƒ8Ìwá'),
(2,'afternoon','2023-07-28 07:25:17','2023-07-28 07:25:17',NULL,NULL,NULL,NULL,0,'p÷’çIH4’Øƒ8Ìwá'),
(3,'evening\r\n','2023-07-28 07:25:17','2023-07-28 07:25:17',NULL,NULL,NULL,NULL,0,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `shifts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skills`
--

DROP TABLE IF EXISTS `skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `skills` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `image_file_name` varchar(1000) DEFAULT NULL,
  `count_member` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skills`
--

LOCK TABLES `skills` WRITE;
/*!40000 ALTER TABLE `skills` DISABLE KEYS */;
INSERT INTO `skills` VALUES
(1,'Human Resources','HR Human Resources skills refer to the competencies needed to manage the people and organizational  culture within a company These skills are essential for handling various aspects of employee relations recruitment development and legal compliance','0_file_06711c22f967d020241018_091031.png',7,'2024-10-15 09:23:02','2024-10-18 02:04:31','2024-10-15 09:23:02','2024-10-15 09:23:02',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,'Full Stack','Full stack development skills encompass both frontend and backend development allowing a developer to build and manage the entire application from the user interface to the server and database Full stack developers are versatile capable of handling all aspects of web or software development','0_file_06711c23d46dc720241018_091045.png',7,'2024-10-15 09:24:00','2024-10-18 02:04:45','2024-10-15 09:24:00','2024-10-15 09:24:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,'Frontend Developer','Frontend developer skills involve creating and optimizing the userfacing part of websites and web applications ensuring they are visually appealing responsive and function seamlessly Frontend  developers work closely with designers and backend developers to bring the clientside of applications to life','0_file_06711c24889f1020241018_091056.png',7,'2024-10-15 09:25:38','2024-10-18 02:04:56','2024-10-15 09:25:38','2024-10-15 09:25:38',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,'Backend Developer','Backend development skills involve creating and maintaining the serverside logic databases and infrastructure that power applications and websites Backend developers focus on how the application  works behind the scenes handling data user requests and business logic','0_file_06711c25349f0f20241018_091007.png',7,'2024-10-15 09:26:34','2024-10-18 02:05:07','2024-10-15 09:26:34','2024-10-15 09:26:34',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,'Database Manager','Database DB skills refer to the expertise required to manage maintain and optimize databases ensuring data integrity security and performance These skills are essential for storing organizing  retrieving and managing large volumes of data efficiently','0_file_06711c25c2e26420241018_091016.png',7,'2024-10-15 09:27:27','2024-10-18 02:05:16','2024-10-15 09:27:27','2024-10-15 09:27:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,'Software Engineer','Software engineering skills encompass a broad range of technical analytical and problemsolving abilities required to design develop test and maintain software applications Software engineers use their expertise in programming systems design and software lifecycle management to build reliable scalable and efficient software solutions','0_file_06711c26a7ab1f20241018_091030.png',7,'2024-10-15 09:28:29','2024-12-28 11:31:45','2024-10-15 09:28:29','2024-10-15 09:28:29',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(7,'Marketing','Marketing skills refer to a range of abilities that enable professionals to promote products services  or brands effectively These skills involve understanding customer needs analyzing market trends and developing strategies to reach and engage target audiences','0_file_06711c27fa141320241018_091051.png',7,'2024-10-15 10:18:36','2024-10-18 02:05:51','2024-10-15 10:18:36','2024-10-15 10:18:36',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_media`
--

DROP TABLE IF EXISTS `social_media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_media` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(300) DEFAULT NULL,
  `file_name` varchar(200) DEFAULT NULL,
  `url` varchar(300) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `subs_id` blob DEFAULT NULL,
  `customer_id` binary(16) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_media`
--

LOCK TABLES `social_media` WRITE;
/*!40000 ALTER TABLE `social_media` DISABLE KEYS */;
INSERT INTO `social_media` VALUES
(2,'Telegram','1_file_16520d1719308820231007_101005.png','https://t.me/kwisschool','2023-10-07 10:33:00','2023-10-07 10:33:00',1,1,'Samsethy','Samsethy',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(6,'Facebook','1_file_1652cdf0de79bf20231016_011021.png','https://www.facebook.com/kidsworldinternational','2023-10-16 13:58:21','2023-10-16 13:58:21',1,1,'Samsethy','Samsethy',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(7,'YouTube','1_file_1652f3464444be20231018_081000.png','https://www.youtube.com/@kwis168','2023-10-18 08:26:30','2023-10-18 13:24:51',5,5,'Sov Sokheng','Sov Sokheng',1,'p÷’çIH4’Øƒ8Ìwá',NULL),
(8,'facebook','0_file_066c509bcab72020240821_040816.png','23','2024-08-20 21:25:16','2024-08-20 21:25:16',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','!{Ê¿B«€|u®³bª¢');
/*!40000 ALTER TABLE `social_media` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_benefits`
--

DROP TABLE IF EXISTS `staff_benefits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_benefits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `benefit_id` int(11) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_benefits`
--

LOCK TABLES `staff_benefits` WRITE;
/*!40000 ALTER TABLE `staff_benefits` DISABLE KEYS */;
INSERT INTO `staff_benefits` VALUES
(1,1,1,500,'2024-09-11 08:20:06','2024-09-11 08:20:06','2024-09-11 08:20:06','2024-09-11 08:20:06',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,2,2,500,'2024-09-11 08:24:02','2024-09-11 08:24:02','2024-09-11 08:24:02','2024-09-11 08:24:02',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,1,3,1000,'2024-09-11 08:24:18','2024-09-11 08:24:18','2024-09-11 08:24:18','2024-09-11 08:24:18',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,1,4,1000,'2024-09-11 08:24:35','2024-09-11 08:24:35','2024-09-11 08:24:35','2024-09-11 08:24:35',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,1,5,1000,'2024-09-11 08:24:40','2024-09-11 08:24:40','2024-09-11 08:24:39','2024-09-11 08:24:39',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,1,3,1000,'2024-09-11 08:44:37','2024-09-11 08:44:37','2024-09-11 08:44:37','2024-09-11 08:44:37',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,2,4,1000,'2024-09-11 08:44:48','2024-09-11 08:44:48','2024-09-11 08:44:48','2024-09-11 08:44:48',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(13,2,8,1000,'2024-09-11 09:03:03','2024-09-11 09:03:03','2024-09-11 09:03:03','2024-09-11 09:03:03',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(14,2,8,1000,'2024-09-13 03:10:23','2024-09-13 03:10:23','2024-09-13 03:10:23','2024-09-13 03:10:23',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `staff_benefits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staffs`
--

DROP TABLE IF EXISTS `staffs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `staffs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `position_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `transactions` blob NOT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staffs`
--

LOCK TABLES `staffs` WRITE;
/*!40000 ALTER TABLE `staffs` DISABLE KEYS */;
INSERT INTO `staffs` VALUES
(1,'Nana',2,'2024-09-07 05:10:21','2024-09-07 05:10:21','2024-09-07 05:10:21','2024-09-07 08:37:10',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(2,'Koko',1,'2024-09-07 05:15:23','2024-09-07 05:15:23','2024-09-07 05:15:23','2024-09-07 05:15:23',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(3,'Jojo',1,'2024-09-07 05:15:39','2024-09-07 05:15:39','2024-09-07 05:15:39','2024-09-07 05:15:39',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(5,'Nono',1,'2024-09-07 05:49:24','2024-09-07 05:49:24','2024-09-07 05:49:24','2024-09-07 05:49:24',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(6,'Nono',1,'2024-09-07 05:55:30','2024-09-07 05:55:30','2024-09-07 05:55:30','2024-09-07 05:55:30',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(7,'Nono',1,'2024-09-07 06:01:30','2024-09-07 06:01:30','2024-09-07 06:01:30','2024-09-07 06:01:30',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(8,'Nono',1,'2024-09-07 06:03:12','2024-09-07 06:03:12','2024-09-07 06:03:12','2024-09-07 06:03:12',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(9,'Nono',1,'2024-09-07 06:08:36','2024-09-07 06:08:36','2024-09-07 06:08:36','2024-09-07 06:08:36',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(10,'Ling',2,'2024-09-07 07:40:33','2024-09-07 07:40:33','2024-09-07 07:40:33','2024-09-07 07:40:33',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(11,'Tin',2,'2024-09-07 07:40:42','2024-09-07 07:40:42','2024-09-07 07:40:42','2024-09-07 07:40:42',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(12,'Yin',2,'2024-09-07 07:40:49','2024-09-07 07:40:49','2024-09-07 07:40:49','2024-09-07 07:40:49',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(13,'Yima',2,'2024-09-07 08:36:15','2024-09-07 08:36:15','2024-09-07 08:36:15','2024-09-07 08:36:15',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá'),
(14,'Nana',2,'2024-09-07 08:37:41','2024-09-07 08:37:41','2024-09-07 08:37:41','2024-09-07 08:37:41',1,1,'Admin','Admin',1,'','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `staffs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `start_count`
--

DROP TABLE IF EXISTS `start_count`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `start_count` (
  `v_count` int(11) DEFAULT 0,
  `start_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `start_count`
--

LOCK TABLES `start_count` WRITE;
/*!40000 ALTER TABLE `start_count` DISABLE KEYS */;
INSERT INTO `start_count` VALUES
(1,'2023-05-09 01:12:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(1,'2025-06-03 03:16:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(1,'2025-06-03 03:24:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(1,'2025-06-03 03:26:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `start_count` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status`
--

DROP TABLE IF EXISTS `status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `status` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(20) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status`
--

LOCK TABLES `status` WRITE;
/*!40000 ALTER TABLE `status` DISABLE KEYS */;
INSERT INTO `status` VALUES
(1,'pending',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(2,'verified',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(3,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `statuses`
--

DROP TABLE IF EXISTS `statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `statuses` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `statuses`
--

LOCK TABLES `statuses` WRITE;
/*!40000 ALTER TABLE `statuses` DISABLE KEYS */;
INSERT INTO `statuses` VALUES
(1,'Panding','p÷’çIH4’Øƒ8Ìwá'),
(2,'In progress','p÷’çIH4’Øƒ8Ìwá'),
(3,'Success','p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tax_allowances`
--

DROP TABLE IF EXISTS `tax_allowances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tax_allowances` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `qty` int(11) NOT NULL DEFAULT 0,
  `allowance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `remarks` varchar(250) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tax_allowances`
--

LOCK TABLES `tax_allowances` WRITE;
/*!40000 ALTER TABLE `tax_allowances` DISABLE KEYS */;
INSERT INTO `tax_allowances` VALUES
(1,7,150000.00,3,450000.00,'1 wife 2 children','2024-11-12 04:28:36','2024-11-12 04:28:36','2024-11-12 04:28:36','2024-11-12 04:28:36',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(2,5,150000.00,4,600000.00,'1 wife 3 children','2024-11-12 04:29:12','2024-11-12 09:30:12','2024-11-12 04:29:12','2024-11-12 04:29:12',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(3,1,150000.00,3,450000.00,'1 wife 2 children','2024-11-12 04:29:35','2024-11-12 04:29:35','2024-11-12 04:29:35','2024-11-12 04:29:35',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(4,6,150000.00,2,300000.00,'2 children','2024-11-12 04:30:17','2024-11-12 04:30:17','2024-11-12 04:30:17','2024-11-12 04:30:17',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(5,9,150000.00,2,300000.00,'1 wife 1 child','2024-11-12 07:42:27','2024-11-12 07:42:27','2024-11-12 07:42:27','2024-11-12 07:42:27',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(6,10,0.00,0,0.00,'No','2024-11-12 10:00:54','2024-11-12 10:04:00','2024-11-12 10:00:54','2024-11-12 10:00:54',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(8,13,150001.00,2,300002.00,'1 wife 1 child','2024-12-10 02:28:05','2025-01-19 03:32:35','2024-12-10 02:28:05','2024-12-10 02:28:05',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(9,12,0.00,0,0.00,'No','2024-12-10 03:31:36','2024-12-10 03:31:36','2024-12-10 03:31:36','2024-12-10 03:31:36',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(15,16,150000.00,3,450000.00,'1 wife 2 children','2024-12-13 08:45:57','2025-01-19 05:37:11','2024-12-13 08:45:57','2024-12-13 08:45:57',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(18,16,12355.00,1,12355.00,'asdsfsf','2025-01-19 03:14:48','2025-01-19 03:14:48','2025-01-19 03:14:48','2025-01-19 03:14:48',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(19,16,12355.00,1,12355.00,'asdsfsf','2025-01-19 03:15:03','2025-01-19 03:15:03','2025-01-19 03:15:03','2025-01-19 03:15:03',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR');
/*!40000 ALTER TABLE `tax_allowances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tax_brackets`
--

DROP TABLE IF EXISTS `tax_brackets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tax_brackets` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `lower_amount` decimal(10,2) DEFAULT 0.00,
  `upper_amount` decimal(10,2) DEFAULT 0.00,
  `rate` decimal(10,2) DEFAULT 0.00,
  `bias` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tax_brackets`
--

LOCK TABLES `tax_brackets` WRITE;
/*!40000 ALTER TABLE `tax_brackets` DISABLE KEYS */;
INSERT INTO `tax_brackets` VALUES
(10,0.00,1500000.00,0.00,0.00,'2025-01-06 04:50:48','2025-01-08 04:13:56','2025-01-06 04:50:48','2025-01-06 04:50:48',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(11,1500001.00,2000000.00,5.00,0.00,'2025-01-08 03:59:15','2025-01-08 04:14:39','2025-01-08 03:59:15','2025-01-08 03:59:15',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(12,2000001.00,4500000.00,10.00,0.00,'2025-01-08 03:59:36','2025-01-08 04:15:19','2025-01-08 03:59:36','2025-01-08 03:59:36',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(13,4500001.00,12000000.00,15.00,0.00,'2025-01-08 04:16:11','2025-01-08 06:41:24','2025-01-08 04:16:11','2025-01-08 04:16:11',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR'),
(14,12000000.00,13000000.00,20.00,0.00,'2025-01-08 06:44:04','2025-01-08 06:44:04','2025-01-08 06:44:04','2025-01-08 06:44:04',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá','KHR');
/*!40000 ALTER TABLE `tax_brackets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temp`
--

DROP TABLE IF EXISTS `temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `temp` (
  `group_name` varchar(150) DEFAULT NULL,
  `code` varchar(150) DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  `UOM` varchar(50) DEFAULT NULL,
  `unit_id` int(11) DEFAULT NULL,
  `group_id` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temp`
--

LOCK TABLES `temp` WRITE;
/*!40000 ALTER TABLE `temp` DISABLE KEYS */;
INSERT INTO `temp` VALUES
('Topical Product','TP0066','Bioselenium Shampoo 100ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0002','Fixderma Moisturizing Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0003','Tidact gel','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0001','Tacroz','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0004','Disut-H Cream 15g','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0005','Tacopic 0.1%','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0006','Disuf-B cream 15g','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0007','Candid-B Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0008','Candid Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0009','Elosone Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0010','Cloderm Cream 15g','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0011','Beprosalic Ointment ','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0012','Rozex gel 50g','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0013','Beprogel Lotion 30ml','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0014','Virest Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0015','H-cort Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0016','Ecocort Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0017','Disuf Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0018','Supirocine Ointment 5g','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0019','Akne-Derm 5% Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0020','Diprosalic Pommade','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0021','Neutriderm Moisturizing Lotion 125ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0022','Dermavive Nappy Rash Cream','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0023','Fixderma Moisturizing Lotion','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0001','Serum physiodose 5ml','Tube',3,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0001','Prednisolone','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0002','Acnotin','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0003','Doxycycline cap 100mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0004','Promethazine 25mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0002','Syringe 3ml Vinahankook B/100P','Tube',3,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0003','Syringe 1ml Vinahankook B/100P','Tube',3,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0004','Syringe 5ml-25G Vinahankook B/100P','Tube',3,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0005','Syringe 10ml Vinahankook B/100P','Tube',3,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0006','Glove Sterile 7.0','Set',5,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0001','Nss 500ml China ','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0007','Compress Sterile 20*20cm','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0008','Catheter 18G-Healflon IND(100/BOX)','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0009','Catheter 24G-Healflon B/100unit','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0010','Nipro Catherter24G*3/4 B/50 ','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0011','Trouss china(R, orange color) P/25','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0012','Nipro Needle 18G B/100','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0013','Nipro Needle 21G B/100','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0014','Nipro Needle 30G B/100','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0015','Scalp Vein set24 B/50','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0016','Betadine dermique 125ml 10%Fr ','Bottle',2,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0017','Wellgard no powder size S ','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0018','Wellgard no powder size M','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0019','Safety box 5L','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0020','Vaseline Petrolatum Gauze B/10','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0021','Innoplastic B/100','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0022','CRL-aperture adhesive plaster 18cm*4cm','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0023','Adhesive plaster with holes','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0024','Vaseline pet jelly orig 100ml/fl','Bottle',2,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0025','Needle dermapen VIP 42 ','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0002','Prednisolone USA 1FL','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0067','KTC Scalp solution','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0005','Neocilor ','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0006','Telfast Hd 180mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0007','Atarax 25mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0008','Cloxacap 500mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0009','Terbinaforce 250mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0010','Inox 100mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0011','Zithrosun-250','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0012','Augmentin 625mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0013','Codalgin Forte 500','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0014','Alpha Choay 4.15mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0015','Esome 40mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0025','Deriva MS gel 15g','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0003','Medi-Ceftriaxone inj','Vial',8,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0004','Clavox 1.2g IV','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0005','Lidocaine 2% 50ml','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0006','Tanganil 500mg/5ml IV','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0007','Met-Sil 2ml','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0008','Para Kabi 1000mg/100ml','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0009','Anadol Inj 100mg/2ml','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0010','Remopain 3% Inj','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0011','Adrenaline Inj 1ml','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0012','Dexamedico inj','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0013','Genta inj-uto','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0014','Hydromark-100','Vial',8,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0015','VIK 1-vitamin K1 inj 10mg/1ml','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0016','Onasia','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0017','Exacyl inj','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0026','Effaclar Duo(+) 40ml','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0027','Anthelios Anti-shine','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0028','Anthelios Fluid invisible','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0029','Cicaplast gel B5 40ml','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0030','Cicaplast Baume B5 100ml','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0031','Water Max Milk Cleanser 1200ml','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0032','Counteractive Bubble Clear 150ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0033','Alpha Cleansing Foam 1200ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0034','Peppermint Cool plus modeling mask 1kg','Pack',6,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0035','Gold Plus Modeling mask 1kg','Pack',6,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0036','Marine Aqua Plus Modeling mask 1kg','Pack',6,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0037','Azulene Complex Ampoule 72 150ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0038','EGF Complex Ampoule 50 150ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0039','Hyaluron Complex Ampoule 62 150ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0040','History Conductive Gel 500ml ','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0041','Histo HQ Cream 1000ml','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0042','Histo Aloe Vera gel 1200ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0043','Gamma Crystal Serum 500ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0044','Beta Fresh toner 1200ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0045','Premium renewal Essence 500ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0046','Premium Timeless Cream 250g','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0047','Premium Eye Cream 250g','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0048','Whiteness Lightening Serum 80ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0049','Triangle Peel PA 80ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0050','Triangle Peel PB 80ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0051','Delta Active Cream 500ml','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0052','Glycolic Skin Peel 70% 480ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0053','Lactic acid Peel 70% 480ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0054','Combination Peel 240ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0055','Salicylic Peel 30% 120ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0056','Ice Jeju Aloe 300ml(Thefaceshop)','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0057','Aloe 99% 300ml(Thefaceshop)','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0058','Smart Peeling Honey Scrub (thefaceshop)','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0059','Smart Peeling white jewel','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0026','Centrifuge Virtuose','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0027','PRP tube 9ml Virtuose','Tube',3,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0028','Dermapen A6','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0029','Needle Dermapen A6 nano','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0030','Needle Dermapen A6 42','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0031','Skin marker','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0032','Cotton Facial pad','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0033','Acne extraction','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0034','Cautery ','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0035','???? Peel','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0018','Meso GTM Gold cell PDRN8% (Box/10 3,3ml)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0019','Meso Restructurer Innoaesthetic (B/4 5ml)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0020','Meso Redness ID innoaethetic (B/4 2.5ml)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0021','Meso Melatocin Essence Melasma (B/10 5ml)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0022','Meso GTM mela cell 3% melasma (B/10 3,5ml)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0023','Placenta Melsmon 2ml ','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0024','Placenta Lannec 2ml','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0025','Botulax 100UI ','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0027','AMC Slimming Drip','Set',5,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0026','Japan Whitening Drip','Set',5,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0036','Meso Multi Needle','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0028','Sivkoit (Triamcinolone) 80mg','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0029','Para Inj 300mg ','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0030','NSS 100ml Thai','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0031','NSS 500ml Thai','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0037','Surgical cap','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0060','Skinoren Cream 30g','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0061','Skarfix-TX cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0062','Isis Teen Derm gel sensitive 100ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0063','Isis Neotone Gel 150ml','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0064','Isis Ruboril Expert S','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0065','Isis Aqua Ruboril 250ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0032','NSS 250ml korea','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0033','Neuramis gold','Box',7,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0038','Needle 30G 4mm','pcs',11,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0034','D5W Thai 500ml','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0035','Lactate Thai 500ml','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0036','D10W Thai ','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0039','Glove Sterile 6.5','Pack',6,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0040','Nipro Needle 30G 13mm','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0068','Saforelle soin','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0001','ISIS Aqua Ruboril 400ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0002','ISIS Ketoplast Cracks 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0003','ISIS Ketoplast Scars SPF50+ 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0004','ISIS Neotone Aqua 250ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0005','ISIS Neotone Body 100ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0006','ISIS Neotone Eyes 15ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0007','ISIS Neotone Prevent SPF50+ Mineral Tinted','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0008','ISIS Neotone Radiance SPF50+ 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0009','ISIS Neotone Sensitive 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0011','ISIS Ruboril Expert M 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0012','ISIS Ruboril Expert SPF 50+ 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0013','ISIS Ruboril Expert Intense 15ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0014','ISIS Ruboril Expert Lotion 250ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0015','ISIS Secalia AHA 200ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0016','ISIS Secalia Balm 200ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0017','ISIS Secalia Ultra 200ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0018','ISIS Sensylia 24h 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0019','ISIS Sensylia 24h Legere 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0020','ISIS Sensylia Aqua 100ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0021','ISIS Sensylia Gelee 250ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0022','ISIS Suavigel 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0023','ISIS Teen Derm Aqua 100ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0024','ISIS Teen Derm Aqua 250ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0025','ISIS Teen Derm Alpha Pure 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0026','ISIS Teen Derm Gel 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0027','ISIS Teen Derm Gel 150ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0028','ISIS Teen Derm Gel Sensitive 250ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0029','ISIS Teen Derm Hydra 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0030','ISIS Teen Derm K 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0031','ISIS Teen Derm K Concentrate 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0032','ISIS Urelia 10 150ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0033','ISIS Urelia 50 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0034','ISIS Urelia Gel 200ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0035','ISIS SPF50+ Day Secure Invisible','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0036','ISIS SPF50+ Invisible Fluid 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0037','ISIS SPF50+ Light Tinted Fluid 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0038','ISIS SPF50+ Tinted Mineral Cream','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0039','ISIS SPF50+ Mineral Cream 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0040','ISIS SPF30+ Dry Touch 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0041','ISIS SPF80 Invisible cream 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0042','ISIS Vitiskin 50ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0043','Noreva Norelift Day Cream','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0044','Noreva Actipur BB light 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0045','Noreva Actipur BB Golden 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0046','Noreva Actipur Cleansing Gel 150ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0047','Noreva Exfoliac Global 6 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0048','Noreva Exfoliac Foaming Gel 200ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0049','Noreva Trio Dark Spot Serum 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0050','Noreva Trio Dark Spot Care SPF 50+ ','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0051','Noreva Trio Dark Spot Care 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0052','Noreva Xerodiane AP+ Cream 400ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0053','Noreva Xerodiane AP+ Cleaning Shower','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0054','Noreva Sensidiane AR Anti-Redness cream 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0055','Embryolisse Lait-Creme Concentre 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0056','Embryolisse Lait-Creme Fluide 75ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0057','Embryolisse Eua De Beaute 200ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0058','Embryolisse Lotion Micellaire 250ml','Bottle',2,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0059','Embryolisse lashes & brows Booster 6.5ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0060','Embryolisse Intense Smooth 50ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0061','Embryolisse Complexion BB Cream','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0062','Embryolisse Complexion CC Cream 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0063','Embryolisse Consealer (Beige) 8ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0064','Embryolisse Consealer (PInk) 8ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0065','Embryolisse Smooth Rodiant 40ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0066','Embryolisse Radiant Powder 12g','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0067','Embryolisse Radiant Eye 4.5g','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Sale product','SP0010','ISIS Neotone Serum 30ml','Tube',3,5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0037','Bupivacaine ','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0038','Glucose Thai inj 50%','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0041','Cannula 25G*50MM','pcs',11,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0042','Cannula 18G*50MM','pcs',11,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0043','Skin marker white ','pcs',11,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0039','Botox USA','Tube',3,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0069','Whiteness lightening serum','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0017','Firide 1mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0070','Minoxin 5%','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0071','Acnetin 0.05','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0040','F-ACN (FUSION)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0041','F-RADIAN (FUSION)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','42','F-EYECONTOUR (FUSION)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0043','F-HAIR MEN (FUSION)','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0072','Minoxin 2%','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0073','Orrepast','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0018','Mediclovir 400mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0019','Gofen 400mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0074','Y Mycin N','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0075','Y Mycin A ','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0044','Nitrile No powder Size S','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0045','Nitrile No powder Size M','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0020','Lergicet 10mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0021','Falete 250mg','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0044','Medixon 125mg ','FL',9,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0076','Cicaplast Baume B5 40ml','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0077','Bioderma Sensibio Gel moussant 200ml','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0078','Bioderma Sensibio Gel moussant 45ml','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0079','Akne-Derm 2.5 Cream','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0046','Syringe Leur Lock 3ml','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0047','Syringe Leur Lock 5ml','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0048','Syringe Leur Lock 10ml','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0049','Syringe Leur Lock 50ml','Box',7,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0022','Biotin Nature Own','Bottle',2,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0080','Hydrogel Brightening Mask','pcs',11,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0081','Hydrogel Gold Mask','pcs',11,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0082','Hydrogel Snail Mask','pcs',11,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','2','Grand Compress (Bloc)','pcs',11,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','4','Esome 40mg(Injection)','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0083','LRP Spray SPF50+','Bottle',2,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0084','M-Cain Cream','Box',7,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0046','Neuramis Gray','Box',7,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0047','Liporase','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Equipment','EP0051','PRP Tube USA','Tube',3,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0048','Genta Injection','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0049','Cimetidine Injection','Amp',10,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Oral Medicine','OM0023','Pengesic 50mg (Tramadol)','Tablet',4,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Injection','IN0050','F-MELACLEAR','Bottle',2,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
('Topical Product','TP0085','Vitara TXPPE','Tube',3,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `temp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `id` binary(16) NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `payroll_id` int(11) DEFAULT NULL,
  `account_id` int(11) DEFAULT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `currency_code` varchar(10) DEFAULT NULL,
  `remarks` varchar(350) DEFAULT NULL,
  `trx_type` int(11) DEFAULT NULL COMMENT '1. deposit\r\n2.withdrawal\r\n3.transfer',
  `status` varchar(5) NOT NULL,
  `from_account_id` int(11) DEFAULT NULL,
  `to_account_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `exchange_rate` decimal(15,2) DEFAULT 1.00,
  `disburse_id` binary(16) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES
('KrI\rK†¤lÌî¸9I',NULL,2,32,4500000.00,'KHR','November 2024',3,'in',1,32,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('\nõ«¬­A4–ëÃSuS‹ö',NULL,5,1,10000000.00,'KHR','Februry 2025',3,'out',1,29,'2025-02-15 10:10:22','2025-02-15 10:10:22','2025-02-15 10:10:22','2025-02-15 10:10:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'5ÿö÷I	ƒHl7ÿ4½b'),
('\ré•phxD˜¬oìæQó•Z',NULL,2,30,4250000.00,'KHR','November 2024',3,'in',1,30,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('èMüOFùª›9¥yŞì',NULL,5,31,5000000.00,'KHR','Februry 2025',3,'in',1,31,'2025-02-18 04:22:53','2025-02-18 04:22:53','2025-02-18 04:22:53','2025-02-18 04:22:53',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'ft–«Mš‹ï›»7ƒŠ€'),
('\Z‡k€IMóµÉ¹ŠÜ‡',NULL,5,29,10000000.00,'KHR','Februry 2025',3,'in',1,29,'2025-02-15 10:10:22','2025-02-15 10:10:22','2025-02-15 10:10:22','2025-02-15 10:10:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'5ÿö÷I	ƒHl7ÿ4½b'),
('DŒö0NZ´ÊúEZÙ³o',NULL,2,1,3159000.00,'KHR','November 2024',3,'out',1,35,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('gB¤°IB—IF8Š3F‡',NULL,2,1,4250000.00,'KHR','November 2024',3,'out',1,30,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('Oy˜ŞDv¨…øš¤',NULL,2,1,2691666.67,'KHR','November 2024',3,'out',1,31,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('V¿çHD¤°—¯àFFÁ',NULL,5,1,5000000.00,'KHR','Februry 2025',3,'out',1,31,'2025-02-18 04:22:53','2025-02-18 04:22:53','2025-02-18 04:22:53','2025-02-18 04:22:53',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'ft–«Mš‹ï›»7ƒŠ€'),
('i—G3«õM­Œ²½¶9Á',NULL,2,31,2691666.67,'KHR','November 2024',3,'in',1,31,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('m¤Îé´âGi›Ùvø5F',NULL,2,29,8567500.00,'KHR','November 2024',3,'in',1,29,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('z0F´Dµ¿Pwoï¡',NULL,5,1,5000000.00,'KHR','Februry 2025',3,'out',1,30,'2025-02-18 04:22:53','2025-02-18 04:22:53','2025-02-18 04:22:53','2025-02-18 04:22:53',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'ft–«Mš‹ï›»7ƒŠ€'),
('zşÍHjƒ0T†×”Ê‡',NULL,5,38,1000000.00,'KHR','Februry 2025',3,'in',1,38,'2025-02-15 10:10:22','2025-02-15 10:10:22','2025-02-15 10:10:22','2025-02-15 10:10:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'5ÿö÷I	ƒHl7ÿ4½b'),
('Š”»¹L³ƒZ8A ',NULL,2,34,638333.33,'KHR','November 2024',3,'in',1,34,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('Œ”L÷¨iF¢ÄFz¾m',NULL,2,38,1000000.00,'KHR','November 2024',3,'in',1,38,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('–yú¬¥Fb„Q¥íù8',NULL,5,1,10000000.00,'KHR','Februry 2025',3,'out',1,29,'2025-02-18 04:22:52','2025-02-18 04:22:52','2025-02-18 04:22:52','2025-02-18 04:22:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'ft–«Mš‹ï›»7ƒŠ€'),
('—L¤äñDcV8sY‡ı4',NULL,2,1,8567500.00,'KHR','November 2024',3,'out',1,29,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('¦×•QGr\Z9fÀäDñ',NULL,2,35,3159000.00,'KHR','November 2024',3,'in',1,35,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('©V­õ¾tI™\0ŠP”Ü',NULL,2,1,1000000.00,'KHR','November 2024',3,'out',1,38,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('±­”zH	Jû¹˜½',NULL,NULL,1,20000000.00,'KHR',NULL,1,'in',NULL,1,'2025-02-18 04:22:42','2025-02-18 04:22:42','2025-02-18 04:22:42','2025-02-18 04:22:42',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,NULL),
('¾î\ZjË7D¥„È ¯ümw',NULL,NULL,1,30381500.00,'KHR','sdfsdfds',1,'in',NULL,1,'2025-02-15 09:58:31','2025-02-15 09:58:31','2025-02-15 09:58:31','2025-02-15 09:58:31',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,NULL),
('¿öŠTdÙL¬™½É©˜Y',NULL,2,33,3660000.00,'KHR','November 2024',3,'in',1,33,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('É ëE¾ÚÛ½„mŸ',NULL,5,29,10000000.00,'KHR','Februry 2025',3,'in',1,29,'2025-02-18 04:22:52','2025-02-18 04:22:52','2025-02-18 04:22:52','2025-02-18 04:22:52',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'ft–«Mš‹ï›»7ƒŠ€'),
('Õ†fáN°¿Ğzfï1»',NULL,5,30,5000000.00,'KHR','Februry 2025',3,'in',1,30,'2025-02-18 04:22:53','2025-02-18 04:22:53','2025-02-18 04:22:53','2025-02-18 04:22:53',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'ft–«Mš‹ï›»7ƒŠ€'),
('×­kÁ FK¨ŠümqGE˜',NULL,NULL,1,10000000.00,'KHR','werewr',1,'in',NULL,1,'2025-02-15 09:57:33','2025-02-15 09:57:33','2025-02-15 09:57:33','2025-02-15 09:57:33',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,NULL),
('ß\n©€mN˜ˆBÙ¬ŞĞNÂ',NULL,2,1,638333.33,'KHR','November 2024',3,'out',1,34,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('èµh¸J½O†VîD',NULL,5,1,1000000.00,'KHR','Februry 2025',3,'out',1,38,'2025-02-15 10:10:22','2025-02-15 10:10:22','2025-02-15 10:10:22','2025-02-15 10:10:22',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'5ÿö÷I	ƒHl7ÿ4½b'),
('ìf›üTK†€ythôğ¯c',NULL,2,1,3660000.00,'KHR','November 2024',3,'out',1,33,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ'),
('û4MF˜MÛ’yLJÆ¼Ú',NULL,2,1,4500000.00,'KHR','November 2024',3,'out',1,32,'2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00','2025-02-15 10:02:00',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá',1.00,'Ï»ekNH“°›ñŞÌ¡µ');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_app_admins`
--

DROP TABLE IF EXISTS `um_app_admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_app_admins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_id` binary(16) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `start_date` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_user` varchar(150) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_app_admins`
--

LOCK TABLES `um_app_admins` WRITE;
/*!40000 ALTER TABLE `um_app_admins` DISABLE KEYS */;
INSERT INTO `um_app_admins` VALUES
(20,'Šä–ôÈ´w!µ²ëÛÅF',1,'2024-07-21 15:00:52',1,NULL,'2024-07-21 15:00:52','Admin',NULL,NULL,NULL,NULL),
(21,'Ô·Èéğe£²Íï‡«e',1,'2024-07-21 15:00:52',1,NULL,'2024-07-21 15:00:52','Admin',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `um_app_admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_app_modules`
--

DROP TABLE IF EXISTS `um_app_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_app_modules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_module_id` int(11) DEFAULT NULL,
  `ref_code` varchar(20) DEFAULT '',
  `name` varchar(200) DEFAULT NULL,
  `name_native` varchar(200) DEFAULT NULL,
  `icon_image` varchar(100) DEFAULT '',
  `target_url` varchar(150) DEFAULT NULL,
  `hidden` tinyint(4) NOT NULL DEFAULT 0,
  `disabled` tinyint(4) NOT NULL DEFAULT 0,
  `display_order` int(11) DEFAULT 0,
  `branch_id` int(11) DEFAULT 0,
  `app_id` binary(16) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=356 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_app_modules`
--

LOCK TABLES `um_app_modules` WRITE;
/*!40000 ALTER TABLE `um_app_modules` DISABLE KEYS */;
INSERT INTO `um_app_modules` VALUES
(239,NULL,'','Skills','Skills','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:38:58','2024-12-23 09:38:58'),
(240,NULL,'','Job Levels','Job Levels','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:39:07','2025-02-08 06:47:23'),
(241,NULL,'','Employee','Employee','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:39:16','2024-12-23 09:39:16'),
(242,NULL,'','Payroll','Payroll','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:39:29','2024-12-23 09:39:29'),
(243,NULL,'','PayrollList','PayrollList','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:39:43','2024-12-23 09:39:43'),
(244,NULL,'','Departments','Departments','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:40:00','2025-02-08 06:36:42'),
(245,NULL,'','Positions','Positions','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:40:10','2025-02-08 06:47:36'),
(246,NULL,'','Leaves','Leaves','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:40:18','2025-02-08 06:47:29'),
(247,NULL,'','Report Center','ReportCenter','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:40:27','2024-12-23 09:40:27'),
(248,NULL,'','Warnings','Warnings','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:40:37','2025-02-08 06:48:14'),
(251,NULL,'','Staff Attendances','Staff Attendances','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:41:09','2025-02-08 06:47:46'),
(252,NULL,'','Employee Movements','Employee Movements','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:41:18','2025-02-08 06:48:36'),
(253,NULL,'','Employee Benefits','Employee Benefits','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:41:27','2025-02-08 06:36:52'),
(254,NULL,'','Account','Account','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:41:45','2024-12-23 09:41:45'),
(255,NULL,'','Tax Brackets','Tax Brackets','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:41:53','2025-02-08 06:47:53'),
(256,NULL,'','Wallet Accounts','Wallet Accounts','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:42:04','2025-02-08 06:48:03'),
(257,NULL,'','Holidays','Holidays','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:42:13','2025-02-08 06:47:16'),
(258,NULL,'','Workshift','Workshift','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:42:23','2024-12-23 09:42:23'),
(259,NULL,'','WorkShiftList','WorkShiftList','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:42:31','2024-12-23 09:42:31'),
(260,NULL,'','Benefit Disbursement','Benefit Disbursement','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:42:52','2025-02-08 06:35:41'),
(261,NULL,'','Benefit Disburse Policy','Benefit Disburse Policy','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:43:02','2025-02-08 06:35:52'),
(262,NULL,'','Benefit','Benefit','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:43:31','2024-12-23 09:43:31'),
(263,NULL,'','Exit Forms','Exit Forms','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:43:46','2025-02-08 06:47:10'),
(264,NULL,'','Checkpoint Categories','Checkpoint Categories','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:43:57','2025-02-08 06:36:18'),
(265,NULL,'','CheckPoint','CheckPoint','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:44:09','2024-12-23 09:44:09'),
(266,NULL,'','BranchManagement','BranchManagement','',NULL,0,0,0,0,'Ô·Èéğe£²Íï‡«e','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:44:42','2024-12-23 09:44:42'),
(267,NULL,'','RoleManagement','RoleManagement','',NULL,0,0,0,0,'Ô·Èéğe£²Íï‡«e','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:45:01','2024-12-23 09:45:01'),
(268,NULL,'','Branch Management','Branch Management','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:48:19','2025-02-08 06:36:02'),
(269,NULL,'','Roles and Users','Roles and Users','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:48:27','2025-02-08 06:46:40'),
(270,NULL,'','Company Profile','Company Profile','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:49:25','2024-12-23 09:49:25'),
(271,NULL,'','Benefit List','Benefit List','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2025-02-08 06:50:43','2025-02-08 06:50:43'),
(272,NULL,'','Staff Benefits','Staff Benefits','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2025-02-08 06:51:20','2025-02-08 06:51:20'),
(354,NULL,'','Dashboard','Dashboard','',NULL,0,0,0,0,'Šä–ôÈ´w!µ²ëÛÅF','Admin',1,NULL,1,NULL,'Admin','2024-12-23 09:38:14','2025-02-11 07:09:34');
/*!40000 ALTER TABLE `um_app_modules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_applications`
--

DROP TABLE IF EXISTS `um_applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_applications` (
  `name` varchar(150) NOT NULL,
  `name_native` varchar(150) NOT NULL,
  `is_mobile_app` tinyint(4) DEFAULT 0,
  `icon_file_name` varchar(150) DEFAULT NULL,
  `id` binary(16) NOT NULL,
  `home_route` varchar(50) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `user_class` varchar(35) DEFAULT NULL,
  `display_order` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_applications`
--

LOCK TABLES `um_applications` WRITE;
/*!40000 ALTER TABLE `um_applications` DISABLE KEYS */;
INSERT INTO `um_applications` VALUES
('HR Portal','HR Portal',1,NULL,':‚º`%lMõ¶sÖnò‰4','mobile','Admin',1,NULL,NULL,'Admin',NULL,'2024-08-04 03:25:56','2024-08-04 03:25:56',1,NULL,NULL),
('HR System','HR System',0,NULL,'Šä–ôÈ´w!µ²ëÛÅF','hr',NULL,NULL,NULL,NULL,'Admin',NULL,NULL,'2024-12-22 02:45:45',1,'admin',NULL);
/*!40000 ALTER TABLE `um_applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_branches`
--

DROP TABLE IF EXISTS `um_branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_branches` (
  `name` varchar(150) NOT NULL,
  `name_kh` varchar(150) NOT NULL,
  `logo_file_name` varchar(250) DEFAULT '',
  `logo_file_type` varchar(50) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  `phone_number` varchar(100) DEFAULT NULL,
  `first_cp_name` varchar(50) DEFAULT '',
  `second_cp_name` varchar(50) DEFAULT '',
  `first_cp_phone` varchar(50) DEFAULT '',
  `second_cp_phone` varchar(50) DEFAULT '',
  `first_cp_email` varchar(50) DEFAULT '',
  `second_contact_email` varchar(50) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `  director_id` int(11) DEFAULT NULL,
  `address_kh` varchar(250) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `update_user` varchar(35) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `website` varchar(150) DEFAULT NULL,
  `crate_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `subs_id` binary(16) DEFAULT NULL,
  `parent_branch_id` int(11) DEFAULT NULL,
  `branch_type` varchar(35) DEFAULT NULL COMMENT 'branch_type = HQ | Subsidiary',
  `branch_rank` int(11) DEFAULT NULL COMMENT 'branch_rank =1 => it is Head Quarter, branch_rank =2 it is subsidiary',
  `country_id` int(11) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `region_id` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `shortcut` varchar(25) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `deleted` tinyint(4) DEFAULT 0,
  `loc_lat` decimal(10,5) DEFAULT NULL,
  `loc_lng` decimal(10,5) DEFAULT NULL,
  `phone_number1` varchar(35) DEFAULT NULL,
  `director_id` int(11) DEFAULT NULL,
  `display_order` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_branches`
--

LOCK TABLES `um_branches` WRITE;
/*!40000 ALTER TABLE `um_branches` DISABLE KEYS */;
INSERT INTO `um_branches` VALUES
('LC BTB','LC BTB','1_file_1669dcc62c0c0e20240722_100706.jpeg','jpeg',NULL,'0126546',NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,'dsfdsf','info@kwis.com','Admin','2025-02-06 02:52:31.194864',NULL,NULL,1,1,'p÷’çIH4’Øƒ8Ìwá',NULL,'HQ',1,13,NULL,NULL,NULL,NULL,NULL,NULL,'2024-08-04 03:24:57','TK',NULL,0,NULL,NULL,NULL,5,0),
('LC SR','LC SR','',NULL,NULL,'',NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,'Admin','2025-02-08 06:32:45.042308',NULL,NULL,1,2,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL,NULL,1,'Admin','2024-08-04 02:41:26',1,'2025-02-06 03:08:54','BTB',NULL,0,NULL,NULL,NULL,16,0);
/*!40000 ALTER TABLE `um_branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_customers`
--

DROP TABLE IF EXISTS `um_customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_customers` (
  `id` binary(16) NOT NULL,
  `name` varchar(250) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(100) NOT NULL,
  `billing_address` varchar(250) NOT NULL,
  `country_id` int(11) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `customer_type` varchar(35) NOT NULL DEFAULT 'General',
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `created_by` varchar(50) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `updated_by` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `deleted_by` varchar(50) DEFAULT NULL,
  `deleted_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `deleted` tinyint(4) DEFAULT 0,
  `branch_id` int(11) DEFAULT NULL,
  `website` varchar(250) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  `address_kh` varchar(250) DEFAULT NULL,
  `phone_number1` varchar(35) DEFAULT NULL,
  `name_kh` varchar(250) DEFAULT NULL,
  `first_cp_name` varchar(150) DEFAULT NULL,
  `first_cp_email` varchar(150) DEFAULT NULL,
  `first_cp_phone` varchar(50) DEFAULT NULL,
  `second_cp_name` varchar(150) DEFAULT NULL,
  `second_cp_email` varchar(150) DEFAULT NULL,
  `second_cp_phone` varchar(50) DEFAULT NULL,
  `logo_file_name` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_customers`
--

LOCK TABLES `um_customers` WRITE;
/*!40000 ALTER TABLE `um_customers` DISABLE KEYS */;
INSERT INTO `um_customers` VALUES
('7ç9AVçL¨”…M\rHÎ','KWIS','admin@kwis.com','0000000','TK Avenue',NULL,NULL,'General','2025-02-11 01:33:20.044166','2025-02-11 01:33:20.044166','2025-02-11 01:33:20.000000','2025-02-11 01:33:20.044166',1,NULL,NULL,NULL,NULL,'Admin',NULL,'2025-02-11 01:33:20.044166',0,NULL,NULL,'dgdg','dsfgdsf',NULL,'sddfdfg',NULL,NULL,NULL,NULL,NULL,NULL,'0_file_067aaa8dab2ead20250211_080214.png');
/*!40000 ALTER TABLE `um_customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_invoices`
--

DROP TABLE IF EXISTS `um_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_invoices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `issue_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `customer_id` int(11) NOT NULL,
  `billing_address` varchar(250) NOT NULL,
  `amount` decimal(10,0) NOT NULL DEFAULT 0,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `invoice_type` varchar(20) NOT NULL COMMENT 'upgrade | purchase | renewal',
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_invoices`
--

LOCK TABLES `um_invoices` WRITE;
/*!40000 ALTER TABLE `um_invoices` DISABLE KEYS */;
/*!40000 ALTER TABLE `um_invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_linked_users`
--

DROP TABLE IF EXISTS `um_linked_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_linked_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `target_user_id` int(11) DEFAULT NULL,
  `target_app_id` binary(16) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_linked_users`
--

LOCK TABLES `um_linked_users` WRITE;
/*!40000 ALTER TABLE `um_linked_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `um_linked_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_permission_actions`
--

DROP TABLE IF EXISTS `um_permission_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_permission_actions` (
  `permission_id` int(11) DEFAULT NULL,
  `action_name` varchar(35) DEFAULT NULL,
  `display_order` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_permission_actions`
--

LOCK TABLES `um_permission_actions` WRITE;
/*!40000 ALTER TABLE `um_permission_actions` DISABLE KEYS */;
INSERT INTO `um_permission_actions` VALUES
(343,'view',NULL),
(343,'print',NULL),
(343,'export',NULL),
(345,'view',NULL),
(345,'print',NULL),
(345,'export_excel',NULL),
(345,'export_pdf',NULL),
(345,'export_csv',NULL),
(346,'export_csv',NULL),
(346,'export_pdf',NULL),
(346,'export_excel',NULL),
(346,'print',NULL),
(346,'view',NULL),
(354,'excel',NULL),
(354,'print',NULL),
(354,'view',NULL),
(355,'view',NULL),
(355,'print',NULL),
(355,'export_excel',NULL),
(355,'export_pdf',NULL),
(355,'export_csv',NULL),
(356,'view',NULL),
(356,'print',NULL),
(356,'export_excel',NULL),
(356,'export_pdf',NULL),
(356,'export_csv',NULL);
/*!40000 ALTER TABLE `um_permission_actions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_permissions`
--

DROP TABLE IF EXISTS `um_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `module_id` int(11) NOT NULL,
  `category` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `app_id` binary(16) DEFAULT NULL,
  `primary_action_name` varchar(150) DEFAULT 'can_do',
  `action_count` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(150) DEFAULT NULL,
  `update_user` varchar(150) DEFAULT NULL,
  `display_order` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=526 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_permissions`
--

LOCK TABLES `um_permissions` WRITE;
/*!40000 ALTER TABLE `um_permissions` DISABLE KEYS */;
INSERT INTO `um_permissions` VALUES
(100,'Create user',101,'create','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(101,'Delete user',101,'delete','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(102,'Create role',101,'create','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(103,'Delete role',101,'update','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(104,'Modify role name',101,'create','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(106,'Set User Status as Active or Inactive',101,'special','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(107,'Add role members',101,'create','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(108,'Delete role members',101,'delete','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(109,'Reset user password',101,'special','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(110,'Change Login name',101,'update','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(112,'Update User',101,'update','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(113,'Set Lock Account',101,'special','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(200,'Register Student',201,'create','Šä–ôÈ´w!µ²ëÛÅF','primary',0,'2024-12-22 19:11:18','2024-12-22 19:11:19',NULL,NULL,NULL,NULL,0),
(201,'Create Skill',239,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 19:50:56','2024-12-23 19:50:56',1,1,'Admin','Admin',0),
(202,'Update Skill',239,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 19:51:33','2024-12-23 19:51:33',1,1,'Admin','Admin',0),
(203,'Delete Skill',239,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 19:52:03','2024-12-23 19:52:03',1,1,'Admin','Admin',0),
(204,'Create JobsLevel',240,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 19:57:58','2024-12-23 19:57:58',1,1,'Admin','Admin',0),
(205,'Update JobsLevel',240,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 19:58:19','2024-12-23 19:58:19',1,1,'Admin','Admin',0),
(206,'Delete JobsLevel',240,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 19:58:45','2024-12-23 19:58:45',1,1,'Admin','Admin',0),
(207,'Add Employee',241,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 19:59:20','2025-02-06 21:03:18',1,1,'Admin','Admin',0),
(208,'Update Employee',241,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 19:59:37','2024-12-23 19:59:37',1,1,'Admin','Admin',0),
(209,'Delete Employee',241,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 19:59:59','2024-12-23 19:59:59',1,1,'Admin','Admin',0),
(210,'Create Bulk Payroll Account',242,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 20:00:41','2025-02-06 21:45:09',1,1,'Admin','Admin',0),
(211,'Detail Payroll Account',242,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 20:01:05','2025-02-06 21:46:16',1,1,'Admin','Admin',0),
(212,'Delete Payroll Account',242,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 20:02:00','2025-02-06 21:45:25',1,1,'Admin','Admin',0),
(213,'Import PayrollList',243,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 20:02:43','2025-02-06 21:59:42',1,1,'Admin','Admin',0),
(214,'Deduction PayrollList',243,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 20:03:06','2025-02-06 22:00:36',1,1,'Admin','Admin',0),
(215,'Delete PayrollList',243,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:03:28','2024-12-23 20:03:28',1,1,'Admin','Admin',0),
(216,'Create Department',244,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:03:58','2024-12-23 20:03:58',1,1,'Admin','Admin',0),
(217,'Update Department',244,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:04:17','2024-12-23 20:04:17',1,1,'Admin','Admin',0),
(218,'Delete Department',244,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:06:00','2024-12-23 20:06:00',1,1,'Admin','Admin',0),
(219,'Create Position',245,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:06:31','2024-12-23 20:06:31',1,1,'Admin','Admin',0),
(220,'Update Position',245,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:06:55','2024-12-23 20:06:55',1,1,'Admin','Admin',0),
(221,'Delete Position',245,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:07:18','2024-12-23 20:07:18',1,1,'Admin','Admin',0),
(222,'View info Employee',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:10:16','2024-12-23 20:10:16',1,1,'Admin','Admin',0),
(223,'Set Resign',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:11:01','2024-12-23 20:11:01',1,1,'Admin','Admin',0),
(224,'Add Employee Skill',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 20:12:16','2025-02-07 00:45:35',1,1,'Admin','Admin',0),
(225,'Add Education',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:12:38','2024-12-23 20:12:38',1,1,'Admin','Admin',0),
(226,'Add Employee Experience',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:13:09','2024-12-23 22:23:55',1,1,'Admin','Admin',0),
(227,'Add Tax Allowance',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:14:04','2024-12-23 20:14:04',1,1,'Admin','Admin',0),
(228,'Add Employee Documents',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:14:32','2024-12-23 20:14:32',1,1,'Admin','Admin',0),
(229,'Employee Movement',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 20:17:51','2025-02-07 00:49:15',1,1,'Admin','Admin',0),
(230,'Edit Employee Skill',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 20:39:21','2025-02-07 00:45:46',1,1,'Admin','Admin',0),
(231,'Edit Education',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:39:51','2024-12-23 20:39:51',1,1,'Admin','Admin',0),
(232,'Edit Employee Experience',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:40:20','2024-12-23 22:24:11',1,1,'Admin','Admin',0),
(233,'Download Employee Document',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:46:41','2024-12-23 20:46:41',1,1,'Admin','Admin',0),
(234,'Edit Tax Allowance',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:51:36','2024-12-23 20:51:36',1,1,'Admin','Admin',0),
(235,'Delete Employee Skill',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:54:20','2024-12-23 20:54:20',1,1,'Admin','Admin',0),
(236,'Delete Employee Education',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:55:00','2024-12-23 20:55:00',1,1,'Admin','Admin',0),
(237,'Delete Employee Experience',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:55:30','2024-12-23 20:55:30',1,1,'Admin','Admin',0),
(238,'Delete Employee Document',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:56:00','2024-12-23 20:56:00',1,1,'Admin','Admin',0),
(239,'Delete Employee Tax Allowance',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:56:44','2024-12-23 20:56:44',1,1,'Admin','Admin',0),
(240,'Create Leave Request',246,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:58:06','2024-12-23 21:00:38',1,1,'Admin','Admin',0),
(241,'Update Leave Request',246,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 20:59:43','2024-12-23 20:59:43',1,1,'Admin','Admin',0),
(242,'Delete Leave Request',246,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:00:15','2024-12-23 21:00:15',1,1,'Admin','Admin',0),
(243,'Change Status',246,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:01:21','2024-12-23 21:01:21',1,1,'Admin','Admin',0),
(244,'Create Warning',248,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:04:49','2024-12-23 21:04:49',1,1,'Admin','Admin',0),
(245,'Update Warning',248,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:06:11','2024-12-23 21:06:11',1,1,'Admin','Admin',0),
(246,'Delete Warning',248,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:07:23','2024-12-23 21:07:23',1,1,'Admin','Admin',0),
(247,'Create Attendance',275,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:18:21','2025-02-06 21:28:07',1,1,'Admin','Admin',0),
(253,'Create Tax Bracket',255,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:38:22','2024-12-23 21:38:22',1,1,'Admin','Admin',0),
(254,'Update Tax Bracket',255,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:39:12','2024-12-23 21:39:12',1,1,'Admin','Admin',0),
(255,'Delete Tax Bracket',255,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:39:34','2024-12-23 21:39:34',1,1,'Admin','Admin',0),
(256,'Create Wallet Account',256,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:40:28','2025-02-07 00:17:44',1,1,'Admin','Admin',0),
(257,'Detail Wallet Account',256,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:41:01','2025-02-07 00:22:40',1,1,'Admin','Admin',0),
(258,'Delete Wallet Account',256,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:41:40','2025-02-07 00:17:32',1,1,'Admin','Admin',0),
(259,'View Wallet Account Transaction',256,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:43:06','2024-12-23 21:43:06',1,1,'Admin','Admin',0),
(260,'Create Holiday',257,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:43:54','2024-12-23 21:43:54',1,1,'Admin','Admin',0),
(262,'Update Holiday',257,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:45:01','2024-12-23 21:45:01',1,1,'Admin','Admin',0),
(263,'Delete Holiday',257,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:45:25','2024-12-23 21:45:25',1,1,'Admin','Admin',0),
(264,'Create Schedule',259,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:47:01','2024-12-23 21:50:37',1,1,'Admin','Admin',0),
(265,'Update Schedule',259,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:47:32','2024-12-23 21:50:56',1,1,'Admin','Admin',0),
(266,'Delete Schedule',259,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 21:49:11','2024-12-23 21:50:48',1,1,'Admin','Admin',0),
(267,'Create Shift List',277,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:51:48','2025-02-06 21:30:02',1,1,'Admin','Admin',0),
(268,'Update Shift List',277,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:52:42','2025-02-06 21:30:50',1,1,'Admin','Admin',0),
(269,'Delete Shift Lists',277,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:53:13','2025-02-06 21:30:31',1,1,'Admin','Admin',0),
(270,'Create Benefit List',262,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:54:18','2025-02-06 21:35:08',1,1,'Admin','Admin',0),
(271,'Update Benefit List',262,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 21:55:07','2025-02-06 21:35:34',1,1,'Admin','Admin',0),
(272,'Delete Benefit List',262,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 22:07:24','2025-02-06 21:35:25',1,1,'Admin','Admin',0),
(273,'Create Staff Benefit',273,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 22:11:16','2025-02-06 21:37:45',1,1,'Admin','Admin',0),
(274,'Update Staff Benefit',273,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 22:11:45','2025-02-06 21:38:27',1,1,'Admin','Admin',0),
(275,'Delete Staff Benefit',273,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 22:12:22','2025-02-06 21:38:06',1,1,'Admin','Admin',0),
(276,'Create Benefit Disbursement Plan',279,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 22:13:18','2025-02-06 21:41:55',1,1,'Admin','Admin',0),
(277,'Update Benefit Disbursement Plan',279,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 22:13:48','2025-02-06 21:43:02',1,1,'Admin','Admin',0),
(278,'Delete Benefit Disbursement Plan',279,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2024-12-23 22:14:18','2025-02-06 21:42:22',1,1,'Admin','Admin',0),
(279,'Create Benefit Disburse Policy',261,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:15:01','2024-12-23 22:15:01',1,1,'Admin','Admin',0),
(280,'Update Benefit Disburse Policy',261,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:15:24','2024-12-23 22:15:24',1,1,'Admin','Admin',0),
(281,'Delete Benefit Disburse Policy',261,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:15:43','2024-12-23 22:15:43',1,1,'Admin','Admin',0),
(282,'Create Exit Form',263,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:19:21','2024-12-23 22:19:21',1,1,'Admin','Admin',0),
(283,'Update Exit Form',263,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:24:58','2024-12-23 22:24:58',1,1,'Admin','Admin',0),
(284,'Delete Exit Form',263,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:25:23','2024-12-23 22:25:23',1,1,'Admin','Admin',0),
(285,'View Exit Form',263,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:25:49','2024-12-23 22:25:49',1,1,'Admin','Admin',0),
(286,'Print Exit Form',263,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:26:23','2024-12-23 22:26:23',1,1,'Admin','Admin',0),
(287,'Create Country',271,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:29:08','2024-12-23 22:29:08',1,1,'Admin','Admin',0),
(288,'Delete Country',271,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:29:38','2024-12-23 22:29:38',1,1,'Admin','Admin',0),
(289,'Create City',271,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:31:50','2024-12-23 22:31:50',1,1,'Admin','Admin',0),
(290,'Update City',271,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:33:44','2024-12-23 22:33:44',1,1,'Admin','Admin',0),
(291,'Delete City',271,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:34:06','2024-12-23 22:34:06',1,1,'Admin','Admin',0),
(292,'Create District',271,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:35:19','2024-12-23 22:35:19',1,1,'Admin','Admin',0),
(293,'Update District',271,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:35:44','2024-12-23 22:35:44',1,1,'Admin','Admin',0),
(294,'Delete District',271,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:36:42','2024-12-23 22:36:42',1,1,'Admin','Admin',0),
(295,'Create Commune',271,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:38:07','2024-12-23 22:38:07',1,1,'Admin','Admin',0),
(296,'Update Commune',271,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:40:04','2024-12-23 22:40:04',1,1,'Admin','Admin',0),
(297,'Delete Commune',271,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:40:49','2024-12-23 22:40:49',1,1,'Admin','Admin',0),
(298,'Create Checkpoints Category',264,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:43:25','2024-12-23 22:43:25',1,1,'Admin','Admin',0),
(299,'Update Checkpoints Category',264,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:43:48','2024-12-23 22:43:48',1,1,'Admin','Admin',0),
(300,'Delete Checkpoints Category',264,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:44:12','2024-12-23 22:44:12',1,1,'Admin','Admin',0),
(301,'Create Check Point',265,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:45:09','2024-12-23 22:45:09',1,1,'Admin','Admin',0),
(302,'Update Check Point',265,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:45:36','2024-12-23 22:45:36',1,1,'Admin','Admin',0),
(303,'Delete Check Point',265,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:46:07','2024-12-23 22:46:07',1,1,'Admin','Admin',0),
(304,'Create Exit Form Item',272,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:54:26','2024-12-23 22:54:26',1,1,'Admin','Admin',0),
(305,'Update Exit Form Item',272,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:57:39','2024-12-23 22:57:39',1,1,'Admin','Admin',0),
(306,'Delete Exit Form Item',272,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:58:10','2024-12-23 22:58:10',1,1,'Admin','Admin',0),
(307,'View Exit Form Item',272,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:58:40','2024-12-23 22:58:40',1,1,'Admin','Admin',0),
(308,'Update Logo',270,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 22:59:59','2024-12-23 22:59:59',1,1,'Admin','Admin',0),
(309,'Delete Logo',270,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 23:00:24','2024-12-23 23:00:24',1,1,'Admin','Admin',0),
(310,'Update Profile',270,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 23:00:54','2024-12-23 23:00:54',1,1,'Admin','Admin',0),
(311,'Create Branch',268,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 23:01:45','2024-12-23 23:01:45',1,1,'Admin','Admin',0),
(312,'Update Branch',268,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 23:02:11','2024-12-23 23:02:11',1,1,'Admin','Admin',0),
(313,'Delete Branch',268,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 23:02:57','2024-12-23 23:02:57',1,1,'Admin','Admin',0),
(314,'Asign Branch',268,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',1,'2024-12-23 23:03:24','2024-12-23 23:03:24',1,1,'Admin','Admin',0),
(315,'Add Payroll Account',242,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 20:58:26','2025-02-06 20:58:26',1,1,'Admin','Admin',0),
(316,'Create Contract',241,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:13:25','2025-02-06 21:13:25',1,1,'Admin','Admin',0),
(317,'Print CV',241,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:14:45','2025-02-06 21:14:45',1,1,'Admin','Admin',0),
(318,'Add School',241,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:16:13','2025-02-06 21:16:13',1,1,'Admin','Admin',0),
(319,'Add Organization',241,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:17:00','2025-02-06 21:17:00',1,1,'Admin','Admin',0),
(320,'Add Document Type',241,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:17:42','2025-02-06 21:17:42',1,1,'Admin','Admin',0),
(321,'Change Leave Status',246,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:22:56','2025-02-06 21:22:56',1,1,'Admin','Admin',0),
(322,'Create Attendance Tracking',278,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:33:07','2025-02-06 21:33:07',1,1,'Admin','Admin',0),
(323,'Update Attendance Tracking',278,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:33:41','2025-02-06 21:33:41',1,1,'Admin','Admin',0),
(324,'Delete Attendance Tracking',278,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:34:31','2025-02-06 21:34:31',1,1,'Admin','Admin',0),
(325,'Import Staff Benefit',273,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:39:12','2025-02-06 21:39:12',1,1,'Admin','Admin',0),
(326,'Deposit Payroll Account',242,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:47:08','2025-02-06 21:47:08',1,1,'Admin','Admin',0),
(327,'Transfer',242,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:47:48','2025-02-06 21:47:48',1,1,'Admin','Admin',0),
(328,'View Transaction Payroll Account',242,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:48:51','2025-02-06 21:48:51',1,1,'Admin','Admin',0),
(471,'Create Bulk Wallet Account',256,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:51:47','2025-02-06 21:52:18',1,1,'Admin','Admin',0),
(473,'Add Payroll',281,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:55:17','2025-02-06 21:55:17',1,1,'Admin','Admin',0),
(474,'Authorized Payroll',281,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:57:00','2025-02-06 21:57:00',1,1,'Admin','Admin',0),
(475,'Reset Payroll',281,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:57:31','2025-02-06 21:57:31',1,1,'Admin','Admin',0),
(476,'Disburse All Payroll',281,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:57:52','2025-02-06 21:57:52',1,1,'Admin','Admin',0),
(477,'Update Payroll',281,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:58:17','2025-02-06 21:58:17',1,1,'Admin','Admin',0),
(478,'Delete Payroll',281,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 21:58:39','2025-02-06 21:58:39',1,1,'Admin','Admin',0),
(479,'View Play Slip',243,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 22:01:15','2025-02-06 22:01:15',1,1,'Admin','Admin',0),
(480,'Calculate PayrollList',243,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 22:01:54','2025-02-06 22:01:54',1,1,'Admin','Admin',0),
(481,'Disbursed All Payroll List',243,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 22:02:39','2025-02-06 22:02:39',1,1,'Admin','Admin',0),
(482,'Reverse Transaction',243,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 22:03:12','2025-02-06 22:03:12',1,1,'Admin','Admin',0),
(483,'Update Country',271,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 22:07:39','2025-02-06 22:07:39',1,1,'Admin','Admin',0),
(484,'Change Login Name',101,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-06 23:23:44','2025-02-06 23:23:44',1,1,'Admin','Admin',0),
(485,'Promote Employee',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 00:51:49','2025-02-07 00:51:49',1,1,'Admin','Admin',0),
(486,'Set Rejoin',241,'special','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 00:53:33','2025-02-07 00:54:03',1,1,'Admin','Admin',0),
(487,'Create work Shift',276,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 01:56:17','2025-02-07 01:56:17',1,1,'Admin','Admin',0),
(488,'Update Workshift',276,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 01:57:00','2025-02-07 01:57:00',1,1,'Admin','Admin',0),
(489,'Delete Workshift',276,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 01:57:28','2025-02-07 01:57:28',1,1,'Admin','Admin',0),
(490,'Create Tax Allowance',285,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:10:33','2025-02-07 21:10:33',1,1,'Admin','Admin',0),
(491,'Update Tax Allowance',285,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:10:54','2025-02-07 21:10:54',1,1,'Admin','Admin',0),
(492,'Delete Tax Allowance',285,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:11:21','2025-02-07 21:11:21',1,1,'Admin','Admin',0),
(493,'Create Education',286,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:14:34','2025-02-07 21:14:34',1,1,'Admin','Admin',0),
(494,'Update Education',286,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:14:54','2025-02-07 21:14:54',1,1,'Admin','Admin',0),
(495,'Delete Education',286,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:15:14','2025-02-07 21:15:14',1,1,'Admin','Admin',0),
(496,'Create School',287,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:17:49','2025-02-07 21:17:49',1,1,'Admin','Admin',0),
(497,'Create Experience',288,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:20:24','2025-02-07 21:20:24',1,1,'Admin','Admin',0),
(498,'Update Experience',288,'update','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:20:43','2025-02-07 21:20:43',1,1,'Admin','Admin',0),
(499,'Delete Experience',288,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:21:06','2025-02-07 21:21:06',1,1,'Admin','Admin',0),
(500,'Create Organization',289,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:22:59','2025-02-07 21:22:59',1,1,'Admin','Admin',0),
(501,'Create Document',290,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:24:13','2025-02-07 21:24:13',1,1,'Admin','Admin',0),
(502,'Delete Document',290,'delete','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:28:43','2025-02-07 21:28:43',1,1,'Admin','Admin',0),
(503,'Create Document Type',291,'create','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-07 21:30:10','2025-02-07 21:30:10',1,1,'Admin','Admin',0),
(518,'Attendance Report',247,'Report','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-17 22:13:06','2025-02-17 22:13:06',1,1,'Admin','Admin',0),
(519,'Payroll List',247,'Report','Šä–ôÈ´w!µ²ëÛÅF','can_do',4,'2025-02-17 22:21:05','2025-02-18 03:02:16',1,1,'Admin','Admin',0),
(520,'Employee Benefits report',247,'Report','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-17 22:22:50','2025-02-17 22:22:50',1,1,'Admin','Admin',0),
(521,'Employee Account report',247,'Report','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-17 22:23:40','2025-02-17 22:23:40',1,1,'Admin','Admin',0),
(522,'Wallet account list',247,'Report','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-17 22:24:22','2025-02-17 22:24:22',1,1,'Admin','Admin',0),
(523,'Payslip print',247,'Report','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-17 22:25:09','2025-02-17 22:25:09',1,1,'Admin','Admin',0),
(524,'Employee Movement report',247,'Report','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-17 22:25:58','2025-02-17 22:25:58',1,1,'Admin','Admin',0),
(525,'Print Employee CV',247,'Report','Šä–ôÈ´w!µ²ëÛÅF','can_do',0,'2025-02-17 22:26:41','2025-02-17 22:26:41',1,1,'Admin','Admin',0);
/*!40000 ALTER TABLE `um_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_plan_apps`
--

DROP TABLE IF EXISTS `um_plan_apps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_plan_apps` (
  `plan_id` int(11) NOT NULL,
  `app_id` binary(16) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_plan_apps`
--

LOCK TABLES `um_plan_apps` WRITE;
/*!40000 ALTER TABLE `um_plan_apps` DISABLE KEYS */;
INSERT INTO `um_plan_apps` VALUES
(1,'Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(1,'Ô·Èéğe£²Íï‡«e',NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `um_plan_apps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_plans`
--

DROP TABLE IF EXISTS `um_plans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_plans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(250) NOT NULL,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `created_by` varchar(50) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_plans`
--

LOCK TABLES `um_plans` WRITE;
/*!40000 ALTER TABLE `um_plans` DISABLE KEYS */;
INSERT INTO `um_plans` VALUES
(1,'Default Plan',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `um_plans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_report_actions`
--

DROP TABLE IF EXISTS `um_report_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_report_actions` (
  `name` varchar(35) DEFAULT NULL,
  `display_order` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_report_actions`
--

LOCK TABLES `um_report_actions` WRITE;
/*!40000 ALTER TABLE `um_report_actions` DISABLE KEYS */;
INSERT INTO `um_report_actions` VALUES
('view',1),
('print',2),
('excel',3),
('pdf',4);
/*!40000 ALTER TABLE `um_report_actions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_role_apps`
--

DROP TABLE IF EXISTS `um_role_apps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_role_apps` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `app_id` binary(16) NOT NULL,
  `role_id` int(11) NOT NULL,
  `start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(100) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_role_apps`
--

LOCK TABLES `um_role_apps` WRITE;
/*!40000 ALTER TABLE `um_role_apps` DISABLE KEYS */;
INSERT INTO `um_role_apps` VALUES
(25,'Ô·Èéğe£²Íï‡«e',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(31,'K¿b\05Mİ›àM·–ÖÌ',1,'2025-02-08 06:32:57.000000','Admin',NULL,1,1,'Admin',NULL,NULL,'2025-02-08 06:32:57','2025-02-08 06:32:57'),
(33,'Šä–ôÈ´w!µ²ëÛÅF',1,'2025-02-08 06:33:50.000000','Admin',NULL,1,1,'Admin',NULL,NULL,'2025-02-08 06:33:50','2025-02-08 06:33:50'),
(34,'Šä–ôÈ´w!µ²ëÛÅF',43,'2025-02-11 05:46:41.000000','Admin',NULL,1,1,'Admin',NULL,NULL,'2025-02-11 05:46:41','2025-02-11 05:46:41');
/*!40000 ALTER TABLE `um_role_apps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_role_groups`
--

DROP TABLE IF EXISTS `um_role_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_role_groups` (
  `id` int(11) NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_role_groups`
--

LOCK TABLES `um_role_groups` WRITE;
/*!40000 ALTER TABLE `um_role_groups` DISABLE KEYS */;
INSERT INTO `um_role_groups` VALUES
(1,'General','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(2,'Official','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(3,'Unofficial','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(4,'Other','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `um_role_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_role_modules`
--

DROP TABLE IF EXISTS `um_role_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_role_modules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `module_id` int(11) NOT NULL,
  `start_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=255 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_role_modules`
--

LOCK TABLES `um_role_modules` WRITE;
/*!40000 ALTER TABLE `um_role_modules` DISABLE KEYS */;
INSERT INTO `um_role_modules` VALUES
(217,42,236,'2024-07-13 04:53:28',1,'Owner Admin','2024-07-13 04:53:28',1,'2024-07-13 04:53:28','Owner Admin',NULL,NULL,NULL),
(218,42,235,'2024-07-13 04:53:31',1,'Owner Admin','2024-07-13 04:53:31',1,'2024-07-13 04:53:31','Owner Admin',NULL,NULL,NULL),
(220,42,233,'2024-07-13 09:46:07',1,'Owner Admin','2024-07-13 09:46:07',1,'2024-07-13 09:46:07','Owner Admin',NULL,NULL,NULL),
(221,42,205,'2024-07-13 16:24:11',1,'Owner Admin','2024-07-13 16:24:11',1,'2024-07-13 16:24:11','Owner Admin',NULL,NULL,NULL),
(222,42,201,'2024-07-13 16:24:12',1,'Owner Admin','2024-07-13 16:24:12',1,'2024-07-13 16:24:12','Owner Admin',NULL,NULL,NULL),
(223,42,202,'2024-07-13 16:24:13',1,'Owner Admin','2024-07-13 16:24:13',1,'2024-07-13 16:24:13','Owner Admin',NULL,NULL,NULL),
(224,42,203,'2024-07-13 16:24:17',1,'Owner Admin','2024-07-13 16:24:17',1,'2024-07-13 16:24:17','Owner Admin',NULL,NULL,NULL),
(225,42,232,'2024-07-14 08:00:03',1,'Owner Admin','2024-07-14 08:00:03',1,'2024-07-14 08:00:03','Owner Admin',NULL,NULL,NULL),
(226,42,209,'2024-07-14 08:52:19',1,'Owner Admin','2024-07-14 08:52:19',1,'2024-07-14 08:52:19','Owner Admin',NULL,NULL,NULL),
(229,1,354,'2024-12-22 11:52:34',1,'Admin',NULL,1,NULL,'Admin',NULL,'2024-12-22 11:52:34','2024-12-22 11:52:34'),
(230,1,240,'2024-12-22 11:52:39',1,'Admin',NULL,1,NULL,'Admin',NULL,'2024-12-22 11:52:39','2024-12-22 11:52:39'),
(233,1,242,'2024-12-23 07:40:42',1,'Admin',NULL,1,NULL,'Admin',NULL,'2024-12-23 07:40:42','2024-12-23 07:40:42'),
(234,1,243,'2024-12-23 07:43:17',1,'Admin',NULL,1,NULL,'Admin',NULL,'2024-12-23 07:43:17','2024-12-23 07:43:17'),
(235,1,244,'2024-12-23 07:43:18',1,'Admin',NULL,1,NULL,'Admin',NULL,'2024-12-23 07:43:18','2024-12-23 07:43:18'),
(236,1,254,'2025-02-08 06:33:54',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:33:54','2025-02-08 06:33:54'),
(237,1,260,'2025-02-08 06:33:55',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:33:55','2025-02-08 06:33:55'),
(238,1,268,'2025-02-08 06:33:56',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:33:56','2025-02-08 06:33:56'),
(239,1,241,'2025-02-08 06:33:59',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:33:59','2025-02-08 06:33:59'),
(240,1,253,'2025-02-08 06:34:00',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:34:00','2025-02-08 06:34:00'),
(241,1,252,'2025-02-08 06:34:01',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:34:01','2025-02-08 06:34:01'),
(242,1,239,'2025-02-08 06:34:27',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:34:27','2025-02-08 06:34:27'),
(243,1,247,'2025-02-08 06:34:28',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:34:28','2025-02-08 06:34:28'),
(244,1,245,'2025-02-08 06:34:29',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-08 06:34:29','2025-02-08 06:34:29'),
(245,43,254,'2025-02-11 05:47:31',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-11 05:47:31','2025-02-11 05:47:31'),
(246,43,262,'2025-02-11 05:47:31',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-11 05:47:31','2025-02-11 05:47:31'),
(247,43,354,'2025-02-11 05:47:43',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-11 05:47:43','2025-02-11 05:47:43'),
(248,43,270,'2025-02-11 05:47:52',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-11 05:47:52','2025-02-11 05:47:52'),
(249,43,264,'2025-02-11 08:00:54',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-11 08:00:54','2025-02-11 08:00:54'),
(250,43,258,'2025-02-12 17:04:40',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-12 17:04:40','2025-02-12 17:04:40'),
(251,43,259,'2025-02-12 17:04:41',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-12 17:04:41','2025-02-12 17:04:41'),
(252,43,260,'2025-02-12 17:04:44',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-12 17:04:44','2025-02-12 17:04:44'),
(253,43,239,'2025-02-12 17:04:55',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-12 17:04:55','2025-02-12 17:04:55'),
(254,43,247,'2025-02-19 04:31:36',1,'Admin',NULL,1,NULL,'Admin',NULL,'2025-02-19 04:31:36','2025-02-19 04:31:36');
/*!40000 ALTER TABLE `um_role_modules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_role_permissions`
--

DROP TABLE IF EXISTS `um_role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_role_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `permission_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `start_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `action_name` varchar(35) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=293 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_role_permissions`
--

LOCK TABLES `um_role_permissions` WRITE;
/*!40000 ALTER TABLE `um_role_permissions` DISABLE KEYS */;
INSERT INTO `um_role_permissions` VALUES
(1,100,1,1,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(2,101,1,2,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(3,102,1,2,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(4,103,1,2,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(243,110,1,1,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(244,109,1,1,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(245,106,1,1,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(247,100,22,1,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(248,110,36,1,'2023-11-24 08:23:17',NULL,NULL,'2023-11-24 08:24:05','2023-11-24 08:24:05',NULL,NULL,NULL,NULL,'primary'),
(256,303,42,NULL,'2024-07-13 07:30:50',1,'Owner Admin','2024-07-13 07:30:50','2024-07-13 07:30:50',1,'Owner Admin',NULL,NULL,'primary'),
(257,305,42,NULL,'2024-07-13 09:51:24',1231,'Chan Na Rith','2024-07-13 09:51:24','2024-07-13 09:51:24',1231,'Chan Na Rith',NULL,NULL,'primary'),
(262,311,42,NULL,'2024-07-13 10:54:38',1,'Owner Admin','2024-07-13 10:54:38','2024-07-13 10:54:38',1,'Owner Admin',NULL,NULL,'primary'),
(263,274,42,NULL,'2024-07-13 16:24:11',1,'Owner Admin','2024-07-13 16:24:11','2024-07-13 16:24:11',1,'Owner Admin',NULL,NULL,'primary'),
(264,221,42,NULL,'2024-07-13 16:24:12',1,'Owner Admin','2024-07-13 16:24:12','2024-07-13 16:24:12',1,'Owner Admin',NULL,NULL,'primary'),
(265,227,42,NULL,'2024-07-13 16:24:13',1,'Owner Admin','2024-07-13 16:24:13','2024-07-13 16:24:13',1,'Owner Admin',NULL,NULL,'primary'),
(266,233,42,NULL,'2024-07-13 16:24:17',1,'Owner Admin','2024-07-13 16:24:17','2024-07-13 16:24:17',1,'Owner Admin',NULL,NULL,'primary'),
(267,302,42,NULL,'2024-07-14 08:00:03',1,'Owner Admin','2024-07-14 08:00:03','2024-07-14 08:00:03',1,'Owner Admin',NULL,NULL,'primary'),
(268,262,42,NULL,'2024-07-14 08:52:19',1,'Owner Admin','2024-07-14 08:52:19','2024-07-14 08:52:19',1,'Owner Admin',NULL,NULL,'primary'),
(269,259,42,NULL,'2024-07-14 08:52:20',1,'Owner Admin','2024-07-14 08:52:20','2024-07-14 08:52:20',1,'Owner Admin',NULL,NULL,'primary'),
(270,258,42,NULL,'2024-07-14 08:52:20',1,'Owner Admin','2024-07-14 08:52:20','2024-07-14 08:52:20',1,'Owner Admin',NULL,NULL,'primary'),
(271,341,1,NULL,'2024-12-22 12:19:22',1,'Admin','2024-12-22 12:19:22','2024-12-22 12:19:22',1,'Admin','2024-12-22 12:19:22','2024-12-22 12:19:22','primary'),
(273,343,1,NULL,'2024-12-22 12:22:54',1,'Admin','2024-12-22 12:22:54','2024-12-22 12:22:54',1,'Admin','2024-12-22 12:22:54','2024-12-22 12:22:54','primary'),
(274,343,1,NULL,'2024-12-22 12:22:56',1,'Admin','2024-12-22 12:22:56','2024-12-22 12:22:56',1,'Admin','2024-12-22 12:22:56','2024-12-22 12:22:56','excel'),
(275,340,1,NULL,'2024-12-22 16:04:07',1,'Admin','2024-12-22 16:04:07','2024-12-22 16:04:07',1,'Admin','2024-12-22 16:04:07','2024-12-22 16:04:07','primary'),
(277,206,1,NULL,'2024-12-23 07:43:18',1,'Admin','2024-12-23 07:43:18','2024-12-23 07:43:18',1,'Admin','2024-12-23 07:43:18','2024-12-23 07:43:18','primary'),
(278,207,1,NULL,'2024-12-23 07:43:19',1,'Admin','2024-12-23 07:43:19','2024-12-23 07:43:19',1,'Admin','2024-12-23 07:43:19','2024-12-23 07:43:19','primary'),
(279,201,43,NULL,'2025-02-12 17:04:55',1,'Admin','2025-02-12 17:04:55','2025-02-12 17:04:55',1,'Admin','2025-02-12 17:04:55','2025-02-12 17:04:55','primary'),
(280,203,43,NULL,'2025-02-12 17:04:56',1,'Admin','2025-02-12 17:04:56','2025-02-12 17:04:56',1,'Admin','2025-02-12 17:04:56','2025-02-12 17:04:56','primary'),
(281,518,43,NULL,'2025-02-19 04:31:36',1,'Admin','2025-02-19 04:31:36','2025-02-19 04:31:36',1,'Admin','2025-02-19 04:31:36','2025-02-19 04:31:36','primary'),
(282,522,43,NULL,'2025-02-19 04:31:38',1,'Admin','2025-02-19 04:31:38','2025-02-19 04:31:38',1,'Admin','2025-02-19 04:31:38','2025-02-19 04:31:38','primary'),
(283,522,43,NULL,'2025-02-19 04:31:41',1,'Admin','2025-02-19 04:31:41','2025-02-19 04:31:41',1,'Admin','2025-02-19 04:31:41','2025-02-19 04:31:41','print'),
(284,520,43,NULL,'2025-02-19 04:31:41',1,'Admin','2025-02-19 04:31:41','2025-02-19 04:31:41',1,'Admin','2025-02-19 04:31:41','2025-02-19 04:31:41','print'),
(285,518,43,NULL,'2025-02-19 04:31:42',1,'Admin','2025-02-19 04:31:42','2025-02-19 04:31:42',1,'Admin','2025-02-19 04:31:42','2025-02-19 04:31:42','print'),
(286,520,43,NULL,'2025-02-19 04:39:54',1,'Admin','2025-02-19 04:39:54','2025-02-19 04:39:54',1,'Admin','2025-02-19 04:39:54','2025-02-19 04:39:54','primary'),
(287,523,43,NULL,'2025-02-19 04:39:56',1,'Admin','2025-02-19 04:39:56','2025-02-19 04:39:56',1,'Admin','2025-02-19 04:39:56','2025-02-19 04:39:56','primary'),
(288,519,43,NULL,'2025-02-19 04:39:57',1,'Admin','2025-02-19 04:39:57','2025-02-19 04:39:57',1,'Admin','2025-02-19 04:39:57','2025-02-19 04:39:57','primary'),
(289,524,43,NULL,'2025-02-19 04:39:58',1,'Admin','2025-02-19 04:39:58','2025-02-19 04:39:58',1,'Admin','2025-02-19 04:39:58','2025-02-19 04:39:58','primary'),
(290,518,1,NULL,'2025-02-21 06:24:45',1,'Admin','2025-02-21 06:24:45','2025-02-21 06:24:45',1,'Admin','2025-02-21 06:24:45','2025-02-21 06:24:45','primary'),
(291,524,1,NULL,'2025-02-21 06:24:46',1,'Admin','2025-02-21 06:24:46','2025-02-21 06:24:46',1,'Admin','2025-02-21 06:24:46','2025-02-21 06:24:46','primary'),
(292,521,1,NULL,'2025-02-21 06:24:47',1,'Admin','2025-02-21 06:24:47','2025-02-21 06:24:47',1,'Admin','2025-02-21 06:24:47','2025-02-21 06:24:47','primary');
/*!40000 ALTER TABLE `um_role_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_roles`
--

DROP TABLE IF EXISTS `um_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(35) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `user_class` varchar(25) DEFAULT NULL,
  `protected` tinyint(4) DEFAULT 0 COMMENT 'protected =1 to prevent user from delete this role because the role name must exist for some application fixed or hard-coded logic to work',
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT current_timestamp(),
  `subs_id` binary(16) NOT NULL,
  `group_id` int(11) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `display_order` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_roles`
--

LOCK TABLES `um_roles` WRITE;
/*!40000 ALTER TABLE `um_roles` DISABLE KEYS */;
INSERT INTO `um_roles` VALUES
(1,'System',NULL,NULL,NULL,'admin',0,NULL,1,'Admin','2024-07-21 15:00:52','p÷’çIH4’Øƒ8Ìwá',1,NULL,'2024-12-19 11:22:01',0),
(43,'Normal Staff',NULL,'Admin',NULL,'admin',0,1,1,'Admin','2024-08-04 03:25:15','p÷’çIH4’Øƒ8Ìwá',2,'2024-08-04 03:25:15','2024-12-19 11:21:55',0);
/*!40000 ALTER TABLE `um_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_sessions`
--

DROP TABLE IF EXISTS `um_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_sessions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) DEFAULT NULL,
  `login_name` varchar(35) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `last_active_time` timestamp NULL DEFAULT NULL,
  `session_id` varchar(150) DEFAULT NULL,
  `csrf_code` varchar(150) DEFAULT NULL,
  `access_token` varchar(800) DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL COMMENT 'status ={online,offline}',
  `lang` varchar(50) DEFAULT 'en',
  `app_id` binary(16) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26767 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_sessions`
--

LOCK TABLES `um_sessions` WRITE;
/*!40000 ALTER TABLE `um_sessions` DISABLE KEYS */;
INSERT INTO `um_sessions` VALUES
(26747,NULL,'admin',1,'2025-04-02 10:01:58','2025-04-02 10:01:58','IdHhyZyuMvacYHsmKVTUIkIkNEa64Wg7kmd0GN','XDPcXIYLwM2acMEaHLdIoHMlIYrjnTX91vRGFh','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODgxMTgsIm5iZiI6MTc0MzU4ODExOCwiZXhwIjoxNzQzNTk4OTE4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.oJqv2pzNJGKqVbwt--QUjlTI4bttRZtL4wPu_PUj5wk',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26748,NULL,'admin',1,'2025-04-02 10:03:17','2025-04-02 10:03:17','avQXxOw8h3lkaqYMSjYi1gC62rE9DQkDBMG97e','MYNoAM49MKgctJ2GWt57AHdXiaPg939gsQC3Wv','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODgxOTcsIm5iZiI6MTc0MzU4ODE5NywiZXhwIjoxNzQzNTk4OTk3LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.9XfNlVcU5yge_1-P9ZKcsLlXHsoYJDA2LfsTzDb3PuM',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26749,NULL,'admin',1,'2025-04-02 10:05:15','2025-04-02 10:05:15','IwhfG43PDPKs947fqbXAKt4K238toLv5rw99A7','CiH672P5z3QHSCuI49iD84vW7pbV1X933ej84H','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODgzMTUsIm5iZiI6MTc0MzU4ODMxNSwiZXhwIjoxNzQzNTk5MTE1LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.NmdPako5a-CNAAoaHZ3xzV3gMHC8LK-K5VIRg1Ndu-o',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26750,NULL,'admin',1,'2025-04-02 10:06:16','2025-04-02 10:06:16','s2vui3421X6skCJ75Fq7q0G2G9KQPvVHRe7xnr','u9aP061F58i25Li3mSCwcMA4r8k83I6C7veezl','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODgzNzYsIm5iZiI6MTc0MzU4ODM3NiwiZXhwIjoxNzQzNTk5MTc2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.E5lxBG_MlKsrjQok-A3hnZRdBxT19A6yDgL5WK8tVnw',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26751,NULL,'admin',1,'2025-04-02 10:23:45','2025-04-02 10:23:45','lLF7Kq6HkSR9c4LrOsZ2kibxZDb21LR1C4fykG','TvELzCzsgNtP1rGxCop2lkzMMJ6dY34l8IxIcG','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODk0MjUsIm5iZiI6MTc0MzU4OTQyNSwiZXhwIjoxNzQzNjAwMjI1LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.OhVKJY7Uxq-t_cm18LOEZVqC8BXkjhrlVxKJbNqcDrI',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26752,NULL,'admin',1,'2025-04-02 10:30:36','2025-04-02 10:30:36','7d7xsTYEh1e32tSwsF091HWk7n9GRP5DLhCk6h','yBBHqy2J0A0dxn61iD7FSa5yh2HBWDg91n945A','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODk4MzYsIm5iZiI6MTc0MzU4OTgzNiwiZXhwIjoxNzQzNjAwNjM2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.XQTDUJF0iANbzswZkNXsbJimVKiwrZni6QfJG6iNYXg',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26753,NULL,'admin',1,'2025-04-02 10:32:38','2025-04-02 10:32:38','E1FLu8nDCE48f25Xl1bR6UG5S6ieq2H2Rkeikj','Nx528VB4uL098jMxuf2Sju21d8H22br3G99tKe','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODk5NTgsIm5iZiI6MTc0MzU4OTk1OCwiZXhwIjoxNzQzNjAwNzU4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.1wGoSM-YaxJYed6CHW73d441lpVrH6UmvV6U2MTD8js',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26754,NULL,'admin',1,'2025-04-02 10:34:16','2025-04-02 10:34:16','NQyXjZ0MZAQTbXRnSwd8KW3i61ClHwgnrOYkqr','7dDz63rbLWvP0pkNPn35I0N3532lIGPdy68Il6','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1OTAwNTYsIm5iZiI6MTc0MzU5MDA1NiwiZXhwIjoxNzQzNjAwODU2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.zu2QcbAUPVh-7_hF4y_ZzSdKpYjNLXtDoBMoG1INRuw',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26755,NULL,'admin',1,'2025-05-13 03:57:59','2025-05-13 03:57:59','lEpDlV5W7u2w5Ow7hp5nuhaGp5FN3xjmJOksY1','Qj6gTqe2wCbohS64q6mj0GHe859aFXd15X2v1p','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDcxMDg2NzksIm5iZiI6MTc0NzEwODY3OSwiZXhwIjoxNzQ3MTE5NDc5LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0._RWwyP0gfNmbdd7rPB9bnltCHBkLsY_0iDNZ-wzV0J8',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26756,NULL,'admin',1,'2025-05-13 04:52:27','2025-05-13 04:52:27','oC4qrPOxs5bhmRQ5OYA8qU9s2oyezy9ARwkgs8','uX38893OlL39986D8xGV122FvydHeXpz7t6mck','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDcxMTE5NDcsIm5iZiI6MTc0NzExMTk0NywiZXhwIjoxNzQ3MTIyNzQ3LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.GJCxAibIVnUPlJn3w_wuHQACnTPOu0vsc3udr7nBJQk',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26757,NULL,'admin',1,'2025-05-13 05:03:41','2025-05-13 05:03:41','m66FXZdUkLvCLHYWQdd9VIlEtPsId5gbTgK64B','v9KV3V55ySmYa6L5lQ1x4a7tHuQ60H2fr80z66','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDcxMTI2MjEsIm5iZiI6MTc0NzExMjYyMSwiZXhwIjoxNzQ3MTIzNDIxLCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.EaLABPCi9LR5Ncu9z0LJYMP94ndcXgGbxyiBH8eC7g8',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26758,NULL,'admin',1,'2025-05-13 05:07:38','2025-05-13 05:07:38','pnq8bZ96V2eGoDIR69LurH1zSDcccQKYsddM3f','W2Fc58pKZ3g0Vw7C30t6rFh8Fx98pH4AfhfUFR','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDcxMTI4NTgsIm5iZiI6MTc0NzExMjg1OCwiZXhwIjoxNzQ3MTIzNjU4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.7g2z__aQd8yz6annTsITkCsk81GA8VGNK8xFeRSHbq4',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26759,NULL,'admin',1,'2025-05-20 03:40:49','2025-05-20 03:40:49','QTzrY2foxrelv9zWueP2Qw58AeSU428usaT7r3','B7VS3uXX40oy2mRwxM5jc7DpDUxO641suMpbeH','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDc3MTI0NDksIm5iZiI6MTc0NzcxMjQ0OSwiZXhwIjoxNzQ3NzIzMjQ5LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.UaBCObYKdbE-nXDmt408ZYQzpud7vWwmNJ6SYxmtvtA',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26760,NULL,'admin',1,'2025-06-03 01:31:06','2025-06-03 01:31:06','yjnnz71fOJm8zZWbm3zHGRrSyjWuPZTyQeB7tC','qcw5mNGxzIl4QQynR00DJhXrkM1Oo72t9c9jpq','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MTQyNjYsIm5iZiI6MTc0ODkxNDI2NiwiZXhwIjoxNzQ4OTI1MDY2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.ZftToW6Z_m1vDS_gnkVnhpwJ9g9r42Sh6HbJUTv5kv4',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26761,NULL,'admin',1,'2025-06-03 01:47:28','2025-06-03 01:47:28','76gKk1UtP9niXSycETI2vnDsmhr5KYLYd171yp','F431LwJ2FX91elUUJ8V860aF5ffDJ6zlW1nNEN','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MTUyNDgsIm5iZiI6MTc0ODkxNTI0OCwiZXhwIjoxNzQ4OTI2MDQ4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.AZCqA9m7PSKx1d1InynJ6iRgf3QVl-zS7FUMfYvPUk4',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26762,NULL,'admin',1,'2025-06-03 02:25:30','2025-06-03 02:25:30','xYc1Vj1NN1xVOcSZOYO027Uf1O2bl3n04zq2a4','LXAPI5MkxmGYLfJ1MiI7GSV5A9VzKEfsN24ECj','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MTc1MzAsIm5iZiI6MTc0ODkxNzUzMCwiZXhwIjoxNzQ4OTI4MzMwLCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.X1FB0Gm5SlqNuhDNRzqy-eiaqZ1jxMYUF3ZEivsEtAM',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26763,NULL,'admin',1,'2025-06-03 02:28:38','2025-06-03 02:28:38','XJU1P11tVem93QY7G1RM4LjfXz93DWT5U6U11o','85XeyJ81YB68zXhUueur46A7RGpD6aUSbu79by','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MTc3MTgsIm5iZiI6MTc0ODkxNzcxOCwiZXhwIjoxNzQ4OTI4NTE4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.36EAAXU9sA-kuYq6aNljtjxbiIrRy4SekoBo1HXFVr0',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26764,NULL,'admin',1,'2025-06-03 03:16:38','2025-06-03 03:16:38','yEtCJPrxu5v1093U86yu4YQ2To0RZPAx6ttla9','4g7P2278hYVOFghPPcxBY8z9b7F3npmFbjVR1o','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MjA1OTgsIm5iZiI6MTc0ODkyMDU5OCwiZXhwIjoxNzQ4OTMxMzk4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.wU_1pomt8FEtMh7Zv-J8pklUKwr-e7gB4LIiYbVzAO0',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26765,NULL,'admin',1,'2025-06-03 03:24:30','2025-06-03 03:24:30','5t9vAzIwxXlO1132LnIYtk6A2srlaL97o3xdui','Ai1W9RT77li3de1KzoxdzuA3p1z86Z5LV3p7T1','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MjEwNzAsIm5iZiI6MTc0ODkyMTA3MCwiZXhwIjoxNzQ4OTMxODcwLCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.FnTrWJZX0hWLBIO-7OmZ8PkBFCIkgVqCTcq1J0Xji4o',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL),
(26766,NULL,'admin',1,'2025-06-03 03:26:26','2025-06-03 03:26:26','yK3RpMvy63g9pC2vokzM7fqXSVmyW2En544u9v','Uyzm3RQMs1105EXPJI9pq9tHsiNN1P1dbeSSAy','eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MjExODYsIm5iZiI6MTc0ODkyMTE4NiwiZXhwIjoxNzQ4OTMxOTg2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.oXxNaGx61z9NJGEr7lOKat9E5Od1cXdvoCZIHLdMmYU',NULL,'en','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `um_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_subs_apps`
--

DROP TABLE IF EXISTS `um_subs_apps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_subs_apps` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `subs_id` binary(16) NOT NULL,
  `app_id` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `branch_id` int(11) DEFAULT NULL COMMENT 'if btanch_id > 0, it is Head Quarter branch or main branch. If no branch_id, it means the app does not need to have company ID',
  `max_user_count` int(11) DEFAULT 0 COMMENT '0= unlimited',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_subs_apps`
--

LOCK TABLES `um_subs_apps` WRITE;
/*!40000 ALTER TABLE `um_subs_apps` DISABLE KEYS */;
INSERT INTO `um_subs_apps` VALUES
(32,'p÷’çIH4’Øƒ8Ìwá',':‚º`%lMõ¶sÖnò‰4',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),
(33,'p÷’çIH4’Øƒ8Ìwá','K¿b\05Mİ›àM·–ÖÌ',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),
(34,'p÷’çIH4’Øƒ8Ìwá','Šä–ôÈ´w!µ²ëÛÅF',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0);
/*!40000 ALTER TABLE `um_subs_apps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_subs_renewals`
--

DROP TABLE IF EXISTS `um_subs_renewals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_subs_renewals` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `subs_id` binary(16) NOT NULL,
  `start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `end_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `will_expire` tinyint(4) NOT NULL DEFAULT 1,
  `amount` decimal(10,2) NOT NULL,
  `currency_code` varchar(10) NOT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `invoice_id` int(11) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_subs_renewals`
--

LOCK TABLES `um_subs_renewals` WRITE;
/*!40000 ALTER TABLE `um_subs_renewals` DISABLE KEYS */;
/*!40000 ALTER TABLE `um_subs_renewals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_subs_upgrades`
--

DROP TABLE IF EXISTS `um_subs_upgrades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_subs_upgrades` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `subs_id` binary(16) NOT NULL,
  `from_plan_id` int(11) NOT NULL,
  `to_plan_id` int(11) NOT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `invoice_id` int(11) DEFAULT 0,
  `status_code` varchar(25) NOT NULL DEFAULT 'Pending' COMMENT 'Penging | Active',
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_subs_upgrades`
--

LOCK TABLES `um_subs_upgrades` WRITE;
/*!40000 ALTER TABLE `um_subs_upgrades` DISABLE KEYS */;
/*!40000 ALTER TABLE `um_subs_upgrades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_subscriptions`
--

DROP TABLE IF EXISTS `um_subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_subscriptions` (
  `description` varchar(250) DEFAULT NULL,
  `start_date` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `plan_id` int(11) NOT NULL,
  `status_code` varchar(15) NOT NULL COMMENT 'status = Active|expired|terminiated',
  `end_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `will_expire` tinyint(4) DEFAULT 1,
  `customer_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_subscriptions`
--

LOCK TABLES `um_subscriptions` WRITE;
/*!40000 ALTER TABLE `um_subscriptions` DISABLE KEYS */;
INSERT INTO `um_subscriptions` VALUES
('default subscription','2025-02-11 01:32:35.773307',1,'Active','2025-02-11 01:32:35.773307',1,'7ç9AVçL¨”…M\rHÎ','p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `um_subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_temp_stores`
--

DROP TABLE IF EXISTS `um_temp_stores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_temp_stores` (
  `cnt` int(11) DEFAULT 0,
  `last_count` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_temp_stores`
--

LOCK TABLES `um_temp_stores` WRITE;
/*!40000 ALTER TABLE `um_temp_stores` DISABLE KEYS */;
INSERT INTO `um_temp_stores` VALUES
(50000,'2024-02-20 17:00:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `um_temp_stores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_user_apps`
--

DROP TABLE IF EXISTS `um_user_apps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_user_apps` (
  `user_id` int(11) NOT NULL,
  `is_super_admin` tinyint(4) NOT NULL DEFAULT 0,
  `role_id` int(11) DEFAULT NULL,
  `role_start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `superadmin_start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `is_default` tinyint(4) DEFAULT 0,
  `app_id` binary(16) NOT NULL,
  `subs_id` binary(16) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_user_apps`
--

LOCK TABLES `um_user_apps` WRITE;
/*!40000 ALTER TABLE `um_user_apps` DISABLE KEYS */;
INSERT INTO `um_user_apps` VALUES
(1231,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,9,1,'²ÃÔåö) ±ÂÓäõ¡','\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',NULL);
/*!40000 ALTER TABLE `um_user_apps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_user_branches`
--

DROP TABLE IF EXISTS `um_user_branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_user_branches` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `is_branch_admin` tinyint(4) DEFAULT 0,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_user` varchar(50) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `is_default` int(11) NOT NULL DEFAULT 0,
  `subs_id` binary(16) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_user_branches`
--

LOCK TABLES `um_user_branches` WRITE;
/*!40000 ALTER TABLE `um_user_branches` DISABLE KEYS */;
INSERT INTO `um_user_branches` VALUES
(3,1,1231,0,'2024-07-12 08:55:57.625668','2024-07-12 08:55:57.625668','2024-07-12 08:55:57.625668',NULL,NULL,NULL,NULL,NULL,1,NULL),
(4,1,1233,0,NULL,'2024-07-12 09:33:06.000000',NULL,'2024-07-12 09:33:06.000000','Owner Admin','Owner Admin',1,1,1,NULL),
(7,1,1,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL),
(8,1,1,0,'2024-08-07 15:13:40.485352','2024-08-07 15:13:40.485352','2024-08-07 15:13:40.000000','2024-08-07 15:13:40.485352','Admin','Admin',1,1,0,NULL),
(9,2,1,0,'2024-08-04 03:14:42.000000',NULL,'2024-08-04 03:14:42.000000',NULL,'Admin','Admin',1,1,1,NULL),
(10,2,1,0,'2024-08-12 04:12:27.055271','2024-08-12 04:12:27.055271','2024-08-12 04:12:27.000000','2024-08-12 04:12:27.055271','Admin','Admin',1,1,0,NULL),
(11,1,1,0,'2024-08-12 04:20:44.000000',NULL,'2024-08-12 04:20:44.000000',NULL,'Admin','Admin',1,1,1,NULL),
(12,1,1,0,'2024-08-12 04:23:31.000000',NULL,'2024-08-12 04:23:31.000000',NULL,'Admin','Admin',1,1,1,NULL),
(13,1,1234,0,'2025-02-11 05:35:09.000000',NULL,'2025-02-11 05:35:09.000000',NULL,'Admin','Admin',1,1,1,NULL),
(14,1,1234,0,'2025-02-11 05:35:09.000000',NULL,'2025-02-11 05:35:09.000000',NULL,'Admin','Admin',1,1,0,NULL);
/*!40000 ALTER TABLE `um_user_branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_user_modules`
--

DROP TABLE IF EXISTS `um_user_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_user_modules` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `module_id` int(11) NOT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `role_id` int(11) DEFAULT NULL,
  `access_type` varchar(15) DEFAULT NULL COMMENT 'access_type = "role | user". If access_type = "role" means user can access the module or permission or app because he or she in particular role',
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=901 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_user_modules`
--

LOCK TABLES `um_user_modules` WRITE;
/*!40000 ALTER TABLE `um_user_modules` DISABLE KEYS */;
INSERT INTO `um_user_modules` VALUES
(109,188,102,'2023-11-24 15:48:53.000000','Admin',1,'2023-11-24 15:48:53.000000',1,'Admin','2023-11-24 15:48:53.000000',NULL,NULL,NULL,NULL,NULL),
(110,188,103,'2023-11-24 15:48:55.000000','Admin',1,'2023-11-24 15:48:55.000000',1,'Admin','2023-11-24 15:48:55.000000',NULL,NULL,NULL,NULL,NULL),
(111,188,201,'2023-11-24 15:48:59.000000','Admin',1,'2023-11-24 15:48:59.000000',1,'Admin','2023-11-24 15:48:59.000000',NULL,NULL,NULL,NULL,NULL),
(112,188,202,'2023-11-24 15:49:00.000000','Admin',1,'2023-11-24 15:49:00.000000',1,'Admin','2023-11-24 15:49:00.000000',NULL,NULL,NULL,NULL,NULL),
(113,188,104,'2023-11-24 15:49:28.000000','Admin',1,'2023-11-24 15:49:28.000000',1,'Admin','2023-11-24 15:49:28.000000',NULL,NULL,NULL,NULL,NULL),
(114,182,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(116,205,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(118,180,105,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(119,193,105,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(120,164,105,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(121,217,105,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(122,263,105,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(123,189,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(124,216,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(125,327,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(126,330,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(127,189,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(128,216,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(129,327,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(130,330,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(131,188,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(132,189,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(133,216,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(134,327,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(135,330,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(136,188,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(137,189,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(138,216,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(139,327,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(140,330,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(142,189,205,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(143,216,205,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(144,327,205,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(147,189,206,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(148,216,206,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(149,327,206,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(151,188,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(152,189,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(153,216,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(154,327,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(156,180,106,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(157,193,106,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(158,164,106,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(159,217,106,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(160,263,106,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(161,180,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(162,193,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(163,164,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(164,217,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(165,263,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(166,180,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(167,193,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(168,164,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(169,217,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(170,263,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(171,180,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(172,193,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(173,164,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(174,217,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(175,263,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(176,180,212,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(177,193,212,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(178,164,212,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(179,217,212,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(180,263,212,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(181,180,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(182,193,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(183,164,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(184,217,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(185,263,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(186,180,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(187,193,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(188,164,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(189,217,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(190,263,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(191,180,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(192,193,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(193,164,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(194,217,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(195,263,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(196,180,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(197,193,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(198,164,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(199,217,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(200,263,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(201,180,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(202,193,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(203,164,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(204,217,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(205,263,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(206,180,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(207,193,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(208,164,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(209,217,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(210,263,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(211,180,218,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(212,193,218,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(213,164,218,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(214,217,218,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(215,263,218,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(216,180,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(217,193,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(218,164,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(219,217,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(221,180,215,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(222,193,215,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(223,164,215,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(224,217,215,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(225,263,215,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(226,180,100,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(227,193,100,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(228,164,100,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(229,217,100,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(230,263,100,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(231,180,217,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(232,193,217,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(233,164,217,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(234,217,217,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(235,263,217,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(236,180,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(237,193,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(238,164,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(239,217,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(240,263,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(241,188,215,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(243,216,215,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(246,190,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(247,191,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(248,190,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(251,191,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(252,190,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(253,191,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(254,190,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(255,191,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(256,190,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(257,191,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(258,187,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(259,194,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(260,187,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(261,194,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(262,187,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(263,194,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(264,187,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(265,194,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(266,187,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(267,194,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(268,187,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(269,194,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(270,2,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(271,16,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(272,17,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(273,20,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(274,27,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(275,32,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(276,34,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(277,51,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(278,52,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(279,55,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(280,57,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(281,64,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(282,65,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(283,66,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(284,68,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(285,70,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(286,72,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(287,74,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(288,78,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(289,82,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(290,90,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(291,91,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(292,92,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(293,93,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(294,94,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(295,95,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(296,96,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(297,97,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(298,109,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(299,110,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(300,111,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(301,112,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(302,113,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(303,114,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(304,115,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(305,116,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(306,117,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(307,118,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(308,119,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(309,120,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(310,121,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(311,122,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(312,123,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(313,124,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(314,128,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(315,129,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(316,130,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(317,131,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(318,132,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(319,133,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(320,134,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(321,135,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(322,137,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(323,139,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(324,140,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(325,142,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(326,147,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(327,148,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(328,149,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(329,151,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(330,152,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(331,153,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(332,154,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(333,156,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(334,158,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(335,159,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(336,165,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(337,166,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(338,167,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(339,168,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(340,169,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(341,170,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(342,171,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(343,172,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(344,173,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(345,175,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(346,176,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(347,177,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(348,181,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(349,196,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(350,210,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(351,211,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(352,213,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(353,214,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(354,218,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(355,219,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(356,220,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(357,223,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(358,225,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(359,226,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(360,227,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(361,228,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(362,229,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(363,230,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(364,231,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(365,232,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(366,233,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(367,234,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(368,235,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(369,236,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(370,239,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(371,248,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(372,254,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(373,266,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(374,287,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(375,293,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(376,294,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(377,295,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(378,304,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(379,305,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(380,306,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(381,307,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(382,314,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(383,318,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(384,319,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(385,322,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(386,335,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(387,339,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(388,340,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(389,342,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(390,343,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(391,345,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(392,353,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(393,356,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(394,365,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(395,366,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(396,368,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(397,371,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(398,372,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(399,375,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(400,376,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(401,377,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(402,378,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(403,379,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(404,381,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(405,387,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(406,390,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(407,392,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(408,393,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(409,394,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(410,396,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(411,397,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(412,404,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(413,405,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(414,406,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(415,407,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(416,411,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(417,412,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(418,415,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(419,416,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(420,417,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(421,419,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(422,420,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(423,421,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(424,422,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(425,423,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(426,424,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(427,425,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(428,426,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(429,427,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(430,428,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(431,431,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(432,432,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(433,433,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(434,434,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(435,435,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(436,436,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(437,437,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(438,438,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(439,440,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(440,441,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(441,442,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(442,443,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(443,444,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(444,445,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(445,446,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(446,447,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(447,448,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(448,449,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(449,451,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(450,452,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(451,453,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(452,454,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(453,455,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(454,456,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(455,457,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(456,458,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(457,459,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(458,460,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(459,461,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(460,462,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(461,463,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(462,464,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(463,466,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(464,467,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(465,468,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(466,469,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(467,470,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(468,471,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(469,474,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(470,475,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(471,480,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(472,481,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(473,483,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(474,485,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(475,486,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(476,492,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(477,493,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(478,495,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(479,498,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(480,499,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(481,502,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(482,503,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(483,504,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(484,505,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(485,506,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(486,507,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(487,508,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(488,509,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(489,513,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(490,514,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(491,516,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(492,517,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(493,519,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(494,524,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(495,525,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(496,526,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(497,527,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(498,531,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(499,532,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(500,533,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(501,538,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(502,539,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(503,540,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(504,541,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(505,544,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(506,545,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(507,546,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(508,548,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(509,552,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(510,559,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(511,560,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(512,561,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(513,562,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(514,563,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(515,564,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(516,556,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,NULL,NULL,NULL,NULL),
(517,184,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,24,NULL,NULL,NULL,NULL),
(520,190,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(521,191,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,NULL,NULL,NULL,NULL),
(522,180,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(523,193,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(524,164,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(525,217,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(526,263,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(527,187,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(528,194,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(529,188,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(530,189,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(531,216,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(532,327,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(533,330,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(534,180,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(535,193,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(536,164,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(537,217,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(538,263,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,NULL,NULL,NULL,NULL),
(540,189,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(541,216,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(542,327,209,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(545,189,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(546,216,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(547,327,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(548,330,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(550,189,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(551,216,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(552,327,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(554,187,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(555,194,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(556,187,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(557,194,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(558,187,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(559,194,216,NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,NULL,NULL,NULL,NULL),
(560,188,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(561,189,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(562,216,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(563,327,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(564,330,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(565,188,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(566,189,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(567,216,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(568,327,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(569,330,211,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(570,189,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(571,216,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(572,327,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(573,330,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(574,184,100,NULL,NULL,NULL,NULL,NULL,NULL,NULL,24,NULL,NULL,NULL,NULL),
(575,182,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(576,183,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(577,205,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(579,328,106,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(580,328,105,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(581,328,204,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(582,328,210,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(583,328,207,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(585,328,212,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(586,328,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(588,328,102,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(589,328,214,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(591,328,208,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(592,328,202,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(593,328,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,NULL,NULL,NULL,NULL),
(600,182,213,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(602,205,213,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(604,182,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(606,205,203,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(611,205,205,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(615,205,206,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(617,182,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(619,205,201,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(622,189,213,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(623,216,213,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(624,327,213,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(625,330,213,NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,NULL,NULL,NULL,NULL),
(628,205,100,NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,NULL,NULL,NULL,NULL),
(630,184,101,NULL,NULL,NULL,NULL,NULL,NULL,NULL,24,NULL,NULL,NULL,NULL),
(634,185,208,'2023-11-30 09:19:33.000000','Admin',1,'2023-11-30 09:19:33.000000',1,'Admin','2023-11-30 09:19:33.000000',NULL,NULL,NULL,NULL,NULL),
(635,185,207,'2023-11-30 09:21:02.000000','Admin',1,'2023-11-30 09:21:02.000000',1,'Admin','2023-11-30 09:21:02.000000',NULL,NULL,NULL,NULL,NULL),
(637,330,220,'2023-11-30 10:18:25.000000','Hou Admin',160,'2023-11-30 10:18:25.000000',160,'Hou Admin','2023-11-30 10:18:25.000000',NULL,NULL,NULL,NULL,NULL),
(638,188,220,'2023-11-30 10:19:28.000000','Hou Admin',160,'2023-11-30 10:19:28.000000',160,'Hou Admin','2023-11-30 10:19:28.000000',NULL,NULL,NULL,NULL,NULL),
(644,183,204,'2023-12-02 08:31:05.000000','Hou Admin',160,'2023-12-02 08:31:05.000000',160,'Hou Admin','2023-12-02 08:31:05.000000',NULL,NULL,NULL,NULL,NULL),
(645,183,219,'2023-12-02 08:31:56.000000','Hou Admin',160,'2023-12-02 08:31:56.000000',160,'Hou Admin','2023-12-02 08:31:56.000000',NULL,NULL,NULL,NULL,NULL),
(646,580,207,'2023-12-04 08:06:12.000000','Admin',1,'2023-12-04 08:06:12.000000',1,'Admin','2023-12-04 08:06:12.000000',NULL,NULL,NULL,NULL,NULL),
(651,580,218,'2023-12-08 10:08:01.000000','Hou Admin',160,'2023-12-08 10:08:01.000000',160,'Hou Admin','2023-12-08 10:08:01.000000',NULL,NULL,NULL,NULL,NULL),
(653,330,212,'2023-12-08 10:09:58.000000','Hou Admin',160,'2023-12-08 10:09:58.000000',160,'Hou Admin','2023-12-08 10:09:58.000000',NULL,NULL,NULL,NULL,NULL),
(654,328,213,'2023-12-08 10:12:00.000000','Hou Admin',160,'2023-12-08 10:12:00.000000',160,'Hou Admin','2023-12-08 10:12:00.000000',NULL,NULL,NULL,NULL,NULL),
(655,328,218,'2023-12-08 10:12:06.000000','Hou Admin',160,'2023-12-08 10:12:06.000000',160,'Hou Admin','2023-12-08 10:12:06.000000',NULL,NULL,NULL,NULL,NULL),
(656,328,216,'2023-12-08 10:12:08.000000','Hou Admin',160,'2023-12-08 10:12:08.000000',160,'Hou Admin','2023-12-08 10:12:08.000000',NULL,NULL,NULL,NULL,NULL),
(660,188,209,'2023-12-08 16:01:16.000000','Admin',1,'2023-12-08 16:01:16.000000',1,'Admin','2023-12-08 16:01:16.000000',NULL,NULL,NULL,NULL,NULL),
(663,330,209,'2023-12-11 18:11:08.000000','Hou Admin',160,'2023-12-11 18:11:08.000000',160,'Hou Admin','2023-12-11 18:11:08.000000',NULL,NULL,NULL,NULL,NULL),
(668,328,205,'2023-12-12 09:13:22.000000','Admin',1,'2023-12-12 09:13:22.000000',1,'Admin','2023-12-12 09:13:22.000000',NULL,NULL,NULL,NULL,NULL),
(669,328,206,'2023-12-12 09:13:23.000000','Admin',1,'2023-12-12 09:13:23.000000',1,'Admin','2023-12-12 09:13:23.000000',NULL,NULL,NULL,NULL,NULL),
(670,328,209,'2023-12-12 09:13:29.000000','Admin',1,'2023-12-12 09:13:29.000000',1,'Admin','2023-12-12 09:13:29.000000',NULL,NULL,NULL,NULL,NULL),
(671,328,211,'2023-12-12 09:13:41.000000','Admin',1,'2023-12-12 09:13:41.000000',1,'Admin','2023-12-12 09:13:41.000000',NULL,NULL,NULL,NULL,NULL),
(672,328,219,'2023-12-12 09:13:51.000000','Admin',1,'2023-12-12 09:13:51.000000',1,'Admin','2023-12-12 09:13:51.000000',NULL,NULL,NULL,NULL,NULL),
(673,328,220,'2023-12-12 09:14:02.000000','Admin',1,'2023-12-12 09:14:02.000000',1,'Admin','2023-12-12 09:14:02.000000',NULL,NULL,NULL,NULL,NULL),
(674,328,104,'2023-12-12 09:14:13.000000','Admin',1,'2023-12-12 09:14:13.000000',1,'Admin','2023-12-12 09:14:13.000000',NULL,NULL,NULL,NULL,NULL),
(675,328,103,'2023-12-12 09:14:14.000000','Admin',1,'2023-12-12 09:14:14.000000',1,'Admin','2023-12-12 09:14:14.000000',NULL,NULL,NULL,NULL,NULL),
(677,635,103,'2023-12-12 09:20:11.000000','Admin',1,'2023-12-12 09:20:11.000000',1,'Admin','2023-12-12 09:20:11.000000',NULL,NULL,NULL,NULL,NULL),
(678,635,104,'2023-12-12 09:20:23.000000','Admin',1,'2023-12-12 09:20:23.000000',1,'Admin','2023-12-12 09:20:23.000000',NULL,NULL,NULL,NULL,NULL),
(698,185,204,'2023-12-13 10:06:34.000000','Hou Admin',160,'2023-12-13 10:06:34.000000',160,'Hou Admin','2023-12-13 10:06:34.000000',NULL,NULL,NULL,NULL,NULL),
(699,185,209,'2023-12-13 10:06:39.000000','Hou Admin',160,'2023-12-13 10:06:39.000000',160,'Hou Admin','2023-12-13 10:06:39.000000',NULL,NULL,NULL,NULL,NULL),
(701,185,219,'2023-12-13 10:07:25.000000','Hou Admin',160,'2023-12-13 10:07:25.000000',160,'Hou Admin','2023-12-13 10:07:25.000000',NULL,NULL,NULL,NULL,NULL),
(702,642,201,'2023-12-14 15:45:32.000000','Hou Admin',160,'2023-12-14 15:45:32.000000',160,'Hou Admin','2023-12-14 15:45:32.000000',NULL,NULL,NULL,NULL,NULL),
(703,642,202,'2023-12-14 15:45:34.000000','Hou Admin',160,'2023-12-14 15:45:34.000000',160,'Hou Admin','2023-12-14 15:45:34.000000',NULL,NULL,NULL,NULL,NULL),
(704,642,203,'2023-12-14 15:45:39.000000','Hou Admin',160,'2023-12-14 15:45:39.000000',160,'Hou Admin','2023-12-14 15:45:39.000000',NULL,NULL,NULL,NULL,NULL),
(705,642,208,'2023-12-14 15:45:56.000000','Hou Admin',160,'2023-12-14 15:45:56.000000',160,'Hou Admin','2023-12-14 15:45:56.000000',NULL,NULL,NULL,NULL,NULL),
(706,328,100,'2023-12-14 22:40:11.000000','Admin',1,'2023-12-14 22:40:11.000000',1,'Admin','2023-12-14 22:40:11.000000',NULL,NULL,NULL,NULL,NULL),
(707,328,100,'2023-12-14 22:40:11.000000','Admin',1,'2023-12-14 22:40:11.000000',1,'Admin','2023-12-14 22:40:11.000000',NULL,NULL,NULL,NULL,NULL),
(708,642,209,'2023-12-17 12:27:27.000000','Hou Admin',160,'2023-12-17 12:27:27.000000',160,'Hou Admin','2023-12-17 12:27:27.000000',NULL,NULL,NULL,NULL,NULL),
(709,656,201,'2023-12-17 12:31:01.000000','Hou Admin',160,'2023-12-17 12:31:01.000000',160,'Hou Admin','2023-12-17 12:31:01.000000',NULL,NULL,NULL,NULL,NULL),
(710,656,202,'2023-12-17 12:31:03.000000','Hou Admin',160,'2023-12-17 12:31:03.000000',160,'Hou Admin','2023-12-17 12:31:03.000000',NULL,NULL,NULL,NULL,NULL),
(711,656,203,'2023-12-17 12:31:13.000000','Hou Admin',160,'2023-12-17 12:31:13.000000',160,'Hou Admin','2023-12-17 12:31:13.000000',NULL,NULL,NULL,NULL,NULL),
(712,656,204,'2023-12-17 12:31:14.000000','Hou Admin',160,'2023-12-17 12:31:14.000000',160,'Hou Admin','2023-12-17 12:31:14.000000',NULL,NULL,NULL,NULL,NULL),
(713,656,209,'2023-12-17 12:31:22.000000','Hou Admin',160,'2023-12-17 12:31:22.000000',160,'Hou Admin','2023-12-17 12:31:22.000000',NULL,NULL,NULL,NULL,NULL),
(714,656,210,'2023-12-17 12:31:25.000000','Hou Admin',160,'2023-12-17 12:31:25.000000',160,'Hou Admin','2023-12-17 12:31:25.000000',NULL,NULL,NULL,NULL,NULL),
(715,656,211,'2023-12-17 12:31:27.000000','Hou Admin',160,'2023-12-17 12:31:27.000000',160,'Hou Admin','2023-12-17 12:31:27.000000',NULL,NULL,NULL,NULL,NULL),
(718,635,209,'2023-12-22 11:23:44.000000','Admin',1,'2023-12-22 11:23:44.000000',1,'Admin','2023-12-22 11:23:44.000000',NULL,NULL,NULL,NULL,NULL),
(719,185,206,'2023-12-22 12:26:48.000000','Hou Admin',160,'2023-12-22 12:26:48.000000',160,'Hou Admin','2023-12-22 12:26:48.000000',NULL,NULL,NULL,NULL,NULL),
(720,1,206,'2023-12-25 12:00:18.000000','Admin',1,'2023-12-25 12:00:18.000000',1,'Admin','2023-12-25 12:00:18.000000',NULL,NULL,NULL,NULL,NULL),
(721,705,100,'2023-12-31 14:17:41.000000','Punlork',705,'2023-12-31 14:17:41.000000',705,'Punlork','2023-12-31 14:17:41.000000',NULL,NULL,NULL,NULL,NULL),
(725,330,221,'2024-01-05 15:26:33.000000','Hou Admin',160,'2024-01-05 15:26:33.000000',160,'Hou Admin','2024-01-05 15:26:33.000000',NULL,NULL,NULL,NULL,NULL),
(726,332,219,'2024-01-05 22:06:10.000000','Punlork',705,'2024-01-05 22:06:10.000000',705,'Punlork','2024-01-05 22:06:10.000000',NULL,NULL,NULL,NULL,NULL),
(728,705,203,'2024-01-11 15:31:51.000000','Punlork',705,'2024-01-11 15:31:51.000000',705,'Punlork','2024-01-11 15:31:51.000000',NULL,NULL,NULL,NULL,NULL),
(729,635,202,'2024-01-13 14:51:16.000000','Admin',1,'2024-01-13 14:51:16.000000',1,'Admin','2024-01-13 14:51:16.000000',NULL,NULL,NULL,NULL,NULL),
(731,754,201,'2024-01-13 14:55:58.000000','Admin',1,'2024-01-13 14:55:58.000000',1,'Admin','2024-01-13 14:55:58.000000',NULL,NULL,NULL,NULL,NULL),
(732,705,202,'2024-01-15 09:34:04.000000','Punlork',705,'2024-01-15 09:34:04.000000',705,'Punlork','2024-01-15 09:34:04.000000',NULL,NULL,NULL,NULL,NULL),
(733,705,206,'2024-01-15 10:03:12.000000','Punlork',705,'2024-01-15 10:03:12.000000',705,'Punlork','2024-01-15 10:03:12.000000',NULL,NULL,NULL,NULL,NULL),
(734,705,205,'2024-01-16 09:49:44.000000','Punlork',705,'2024-01-16 09:49:44.000000',705,'Punlork','2024-01-16 09:49:44.000000',NULL,NULL,NULL,NULL,NULL),
(736,767,201,'2024-01-18 14:16:25.000000','Punlork',705,'2024-01-18 14:16:25.000000',705,'Punlork','2024-01-18 14:16:25.000000',NULL,NULL,NULL,NULL,NULL),
(737,767,203,'2024-01-18 14:19:15.000000','Punlork',705,'2024-01-18 14:19:15.000000',705,'Punlork','2024-01-18 14:19:15.000000',NULL,NULL,NULL,NULL,NULL),
(738,767,204,'2024-01-18 14:19:43.000000','Punlork',705,'2024-01-18 14:19:43.000000',705,'Punlork','2024-01-18 14:19:43.000000',NULL,NULL,NULL,NULL,NULL),
(739,769,201,'2024-01-18 14:48:29.000000','Punlork',705,'2024-01-18 14:48:29.000000',705,'Punlork','2024-01-18 14:48:29.000000',NULL,NULL,NULL,NULL,NULL),
(740,769,202,'2024-01-18 14:49:20.000000','Punlork',705,'2024-01-18 14:49:20.000000',705,'Punlork','2024-01-18 14:49:20.000000',NULL,NULL,NULL,NULL,NULL),
(741,769,203,'2024-01-18 14:49:48.000000','Punlork',705,'2024-01-18 14:49:48.000000',705,'Punlork','2024-01-18 14:49:48.000000',NULL,NULL,NULL,NULL,NULL),
(742,769,204,'2024-01-18 14:50:04.000000','Punlork',705,'2024-01-18 14:50:04.000000',705,'Punlork','2024-01-18 14:50:04.000000',NULL,NULL,NULL,NULL,NULL),
(743,769,219,'2024-01-18 14:50:27.000000','Punlork',705,'2024-01-18 14:50:27.000000',705,'Punlork','2024-01-18 14:50:27.000000',NULL,NULL,NULL,NULL,NULL),
(744,769,205,'2024-01-18 14:51:37.000000','Punlork',705,'2024-01-18 14:51:37.000000',705,'Punlork','2024-01-18 14:51:37.000000',NULL,NULL,NULL,NULL,NULL),
(745,767,202,'2024-01-18 16:31:52.000000','Punlork',705,'2024-01-18 16:31:52.000000',705,'Punlork','2024-01-18 16:31:52.000000',NULL,NULL,NULL,NULL,NULL),
(746,772,201,'2024-01-18 16:41:18.000000','Punlork',705,'2024-01-18 16:41:18.000000',705,'Punlork','2024-01-18 16:41:18.000000',NULL,NULL,NULL,NULL,NULL),
(747,705,208,'2024-01-19 13:39:27.000000','Punlork',705,'2024-01-19 13:39:27.000000',705,'Punlork','2024-01-19 13:39:27.000000',NULL,NULL,NULL,NULL,NULL),
(748,705,207,'2024-01-19 13:39:28.000000','Punlork',705,'2024-01-19 13:39:28.000000',705,'Punlork','2024-01-19 13:39:28.000000',NULL,NULL,NULL,NULL,NULL),
(749,705,201,'2024-01-19 13:39:29.000000','Punlork',705,'2024-01-19 13:39:29.000000',705,'Punlork','2024-01-19 13:39:29.000000',NULL,NULL,NULL,NULL,NULL),
(751,767,209,'2024-01-27 12:40:28.000000','Hou Admin',160,'2024-01-27 12:40:28.000000',160,'Hou Admin','2024-01-27 12:40:28.000000',NULL,NULL,NULL,NULL,NULL),
(752,821,203,'2024-01-27 12:42:53.000000','Hou Admin',160,'2024-01-27 12:42:53.000000',160,'Hou Admin','2024-01-27 12:42:53.000000',NULL,NULL,NULL,NULL,NULL),
(753,821,204,'2024-01-27 12:42:54.000000','Hou Admin',160,'2024-01-27 12:42:54.000000',160,'Hou Admin','2024-01-27 12:42:54.000000',NULL,NULL,NULL,NULL,NULL),
(754,821,202,'2024-01-27 12:42:55.000000','Hou Admin',160,'2024-01-27 12:42:55.000000',160,'Hou Admin','2024-01-27 12:42:55.000000',NULL,NULL,NULL,NULL,NULL),
(755,821,201,'2024-01-27 12:43:00.000000','Hou Admin',160,'2024-01-27 12:43:00.000000',160,'Hou Admin','2024-01-27 12:43:00.000000',NULL,NULL,NULL,NULL,NULL),
(756,821,209,'2024-01-27 12:43:10.000000','Hou Admin',160,'2024-01-27 12:43:10.000000',160,'Hou Admin','2024-01-27 12:43:10.000000',NULL,NULL,NULL,NULL,NULL),
(757,330,205,'2024-01-27 12:43:36.000000','Hou Admin',160,'2024-01-27 12:43:36.000000',160,'Hou Admin','2024-01-27 12:43:36.000000',NULL,NULL,NULL,NULL,NULL),
(758,330,219,'2024-01-27 12:44:04.000000','Hou Admin',160,'2024-01-27 12:44:04.000000',160,'Hou Admin','2024-01-27 12:44:04.000000',NULL,NULL,NULL,NULL,NULL),
(759,754,203,'2024-02-03 21:56:39.000000','Punlork',705,'2024-02-03 21:56:39.000000',705,'Punlork','2024-02-03 21:56:39.000000',NULL,NULL,NULL,NULL,NULL),
(765,705,105,'2024-02-13 09:09:38.000000','Punlork',705,'2024-02-13 09:09:38.000000',705,'Punlork','2024-02-13 09:09:38.000000',NULL,NULL,NULL,NULL,NULL),
(766,705,101,'2024-02-13 09:09:54.000000','Punlork',705,'2024-02-13 09:09:54.000000',705,'Punlork','2024-02-13 09:09:54.000000',NULL,NULL,NULL,NULL,NULL),
(767,705,102,'2024-02-13 09:09:56.000000','Punlork',705,'2024-02-13 09:09:56.000000',705,'Punlork','2024-02-13 09:09:56.000000',NULL,NULL,NULL,NULL,NULL),
(768,705,106,'2024-02-13 09:09:57.000000','Punlork',705,'2024-02-13 09:09:57.000000',705,'Punlork','2024-02-13 09:09:57.000000',NULL,NULL,NULL,NULL,NULL),
(769,705,200,'2024-02-13 09:09:58.000000','Punlork',705,'2024-02-13 09:09:58.000000',705,'Punlork','2024-02-13 09:09:58.000000',NULL,NULL,NULL,NULL,NULL),
(770,705,204,'2024-02-13 09:10:00.000000','Punlork',705,'2024-02-13 09:10:00.000000',705,'Punlork','2024-02-13 09:10:00.000000',NULL,NULL,NULL,NULL,NULL),
(771,705,209,'2024-02-13 09:10:03.000000','Punlork',705,'2024-02-13 09:10:03.000000',705,'Punlork','2024-02-13 09:10:03.000000',NULL,NULL,NULL,NULL,NULL),
(772,705,210,'2024-02-13 09:10:04.000000','Punlork',705,'2024-02-13 09:10:04.000000',705,'Punlork','2024-02-13 09:10:04.000000',NULL,NULL,NULL,NULL,NULL),
(773,705,211,'2024-02-13 09:10:05.000000','Punlork',705,'2024-02-13 09:10:05.000000',705,'Punlork','2024-02-13 09:10:05.000000',NULL,NULL,NULL,NULL,NULL),
(774,705,212,'2024-02-13 09:10:06.000000','Punlork',705,'2024-02-13 09:10:06.000000',705,'Punlork','2024-02-13 09:10:06.000000',NULL,NULL,NULL,NULL,NULL),
(775,705,213,'2024-02-13 09:10:07.000000','Punlork',705,'2024-02-13 09:10:07.000000',705,'Punlork','2024-02-13 09:10:07.000000',NULL,NULL,NULL,NULL,NULL),
(776,705,214,'2024-02-13 09:10:07.000000','Punlork',705,'2024-02-13 09:10:07.000000',705,'Punlork','2024-02-13 09:10:07.000000',NULL,NULL,NULL,NULL,NULL),
(777,705,215,'2024-02-13 09:10:18.000000','Punlork',705,'2024-02-13 09:10:18.000000',705,'Punlork','2024-02-13 09:10:18.000000',NULL,NULL,NULL,NULL,NULL),
(778,705,216,'2024-02-13 09:10:18.000000','Punlork',705,'2024-02-13 09:10:18.000000',705,'Punlork','2024-02-13 09:10:18.000000',NULL,NULL,NULL,NULL,NULL),
(779,705,218,'2024-02-13 09:10:19.000000','Punlork',705,'2024-02-13 09:10:19.000000',705,'Punlork','2024-02-13 09:10:19.000000',NULL,NULL,NULL,NULL,NULL),
(780,705,219,'2024-02-13 09:10:19.000000','Punlork',705,'2024-02-13 09:10:19.000000',705,'Punlork','2024-02-13 09:10:19.000000',NULL,NULL,NULL,NULL,NULL),
(781,705,221,'2024-02-13 09:10:21.000000','Punlork',705,'2024-02-13 09:10:21.000000',705,'Punlork','2024-02-13 09:10:21.000000',NULL,NULL,NULL,NULL,NULL),
(782,705,222,'2024-02-13 09:10:21.000000','Punlork',705,'2024-02-13 09:10:21.000000',705,'Punlork','2024-02-13 09:10:21.000000',NULL,NULL,NULL,NULL,NULL),
(783,705,220,'2024-02-13 09:10:23.000000','Punlork',705,'2024-02-13 09:10:23.000000',705,'Punlork','2024-02-13 09:10:23.000000',NULL,NULL,NULL,NULL,NULL),
(784,705,223,'2024-02-13 09:10:24.000000','Punlork',705,'2024-02-13 09:10:24.000000',705,'Punlork','2024-02-13 09:10:24.000000',NULL,NULL,NULL,NULL,NULL),
(785,330,206,'2024-02-17 12:50:35.000000','Hou Admin',160,'2024-02-17 12:50:35.000000',160,'Hou Admin','2024-02-17 12:50:35.000000',NULL,NULL,NULL,NULL,NULL),
(786,330,100,'2024-02-17 13:31:42.000000','Hou Admin',160,'2024-02-17 13:31:42.000000',160,'Hou Admin','2024-02-17 13:31:42.000000',NULL,NULL,NULL,NULL,NULL),
(787,330,208,'2024-02-17 14:04:06.000000','Hou Admin',160,'2024-02-17 14:04:06.000000',160,'Hou Admin','2024-02-17 14:04:06.000000',NULL,NULL,NULL,NULL,NULL),
(788,986,201,'2024-02-28 07:37:56.000000','Pat MengEang',330,'2024-02-28 07:37:56.000000',330,'Pat MengEang','2024-02-28 07:37:56.000000',NULL,NULL,NULL,NULL,NULL),
(789,986,202,'2024-02-28 07:37:58.000000','Pat MengEang',330,'2024-02-28 07:37:58.000000',330,'Pat MengEang','2024-02-28 07:37:58.000000',NULL,NULL,NULL,NULL,NULL),
(790,986,203,'2024-02-28 07:37:59.000000','Pat MengEang',330,'2024-02-28 07:37:59.000000',330,'Pat MengEang','2024-02-28 07:37:59.000000',NULL,NULL,NULL,NULL,NULL),
(791,986,204,'2024-02-28 07:38:01.000000','Pat MengEang',330,'2024-02-28 07:38:01.000000',330,'Pat MengEang','2024-02-28 07:38:01.000000',NULL,NULL,NULL,NULL,NULL),
(794,821,213,'2024-02-28 07:55:33.000000','Pat MengEang',330,'2024-02-28 07:55:33.000000',330,'Pat MengEang','2024-02-28 07:55:33.000000',NULL,NULL,NULL,NULL,NULL),
(795,821,220,'2024-02-28 07:55:52.000000','Pat MengEang',330,'2024-02-28 07:55:52.000000',330,'Pat MengEang','2024-02-28 07:55:52.000000',NULL,NULL,NULL,NULL,NULL),
(796,190,209,'2024-03-02 09:47:20.000000','Hou Admin',160,'2024-03-02 09:47:20.000000',160,'Hou Admin','2024-03-02 09:47:20.000000',NULL,NULL,NULL,NULL,NULL),
(797,330,101,'2024-03-04 19:22:48.000000','Hou Admin',160,'2024-03-04 19:22:48.000000',160,'Hou Admin','2024-03-04 19:22:48.000000',NULL,NULL,NULL,NULL,NULL),
(798,330,105,'2024-03-04 19:22:51.000000','Hou Admin',160,'2024-03-04 19:22:51.000000',160,'Hou Admin','2024-03-04 19:22:51.000000',NULL,NULL,NULL,NULL,NULL),
(799,330,106,'2024-03-04 19:22:51.000000','Hou Admin',160,'2024-03-04 19:22:51.000000',160,'Hou Admin','2024-03-04 19:22:51.000000',NULL,NULL,NULL,NULL,NULL),
(800,330,200,'2024-03-04 19:22:52.000000','Hou Admin',160,'2024-03-04 19:22:52.000000',160,'Hou Admin','2024-03-04 19:22:52.000000',NULL,NULL,NULL,NULL,NULL),
(801,330,222,'2024-03-04 19:23:00.000000','Hou Admin',160,'2024-03-04 19:23:00.000000',160,'Hou Admin','2024-03-04 19:23:00.000000',NULL,NULL,NULL,NULL,NULL),
(802,330,223,'2024-03-04 19:23:01.000000','Hou Admin',160,'2024-03-04 19:23:01.000000',160,'Hou Admin','2024-03-04 19:23:01.000000',NULL,NULL,NULL,NULL,NULL),
(803,330,218,'2024-03-04 19:23:03.000000','Hou Admin',160,'2024-03-04 19:23:03.000000',160,'Hou Admin','2024-03-04 19:23:03.000000',NULL,NULL,NULL,NULL,NULL),
(804,330,216,'2024-03-04 19:23:04.000000','Hou Admin',160,'2024-03-04 19:23:04.000000',160,'Hou Admin','2024-03-04 19:23:04.000000',NULL,NULL,NULL,NULL,NULL),
(805,330,215,'2024-03-04 19:23:05.000000','Hou Admin',160,'2024-03-04 19:23:05.000000',160,'Hou Admin','2024-03-04 19:23:05.000000',NULL,NULL,NULL,NULL,NULL),
(806,1012,219,'2024-03-06 08:29:26.000000','Punlork',705,'2024-03-06 08:29:26.000000',705,'Punlork','2024-03-06 08:29:26.000000',NULL,NULL,NULL,NULL,NULL),
(807,1012,202,'2024-03-06 08:53:39.000000','Punlork',705,'2024-03-06 08:53:39.000000',705,'Punlork','2024-03-06 08:53:39.000000',NULL,NULL,NULL,NULL,NULL),
(809,183,205,'2024-03-07 11:39:36.000000','Pat MengEang',330,'2024-03-07 11:39:36.000000',330,'Pat MengEang','2024-03-07 11:39:36.000000',NULL,NULL,NULL,NULL,NULL),
(810,332,208,'2024-03-08 16:02:31.000000','Punlork',705,'2024-03-08 16:02:31.000000',705,'Punlork','2024-03-08 16:02:31.000000',NULL,NULL,NULL,NULL,NULL),
(811,1037,201,'2024-03-14 08:34:53.000000','Pat MengEang',330,'2024-03-14 08:34:53.000000',330,'Pat MengEang','2024-03-14 08:34:53.000000',NULL,NULL,NULL,NULL,NULL),
(812,1037,202,'2024-03-14 08:35:07.000000','Pat MengEang',330,'2024-03-14 08:35:07.000000',330,'Pat MengEang','2024-03-14 08:35:07.000000',NULL,NULL,NULL,NULL,NULL),
(813,1037,203,'2024-03-14 08:35:14.000000','Pat MengEang',330,'2024-03-14 08:35:14.000000',330,'Pat MengEang','2024-03-14 08:35:14.000000',NULL,NULL,NULL,NULL,NULL),
(814,188,219,'2024-03-20 07:43:22.000000','Pat MengEang',330,'2024-03-20 07:43:22.000000',330,'Pat MengEang','2024-03-20 07:43:22.000000',NULL,NULL,NULL,NULL,NULL),
(815,1053,201,'2024-03-22 09:03:02.000000','Punlork',705,'2024-03-22 09:03:02.000000',705,'Punlork','2024-03-22 09:03:02.000000',NULL,NULL,NULL,NULL,NULL),
(816,1053,202,'2024-03-22 09:03:19.000000','Punlork',705,'2024-03-22 09:03:19.000000',705,'Punlork','2024-03-22 09:03:19.000000',NULL,NULL,NULL,NULL,NULL),
(817,1053,203,'2024-03-22 09:03:35.000000','Punlork',705,'2024-03-22 09:03:35.000000',705,'Punlork','2024-03-22 09:03:35.000000',NULL,NULL,NULL,NULL,NULL),
(818,1062,201,'2024-03-24 08:01:42.000000','Pat MengEang',330,'2024-03-24 08:01:42.000000',330,'Pat MengEang','2024-03-24 08:01:42.000000',NULL,NULL,NULL,NULL,NULL),
(819,1062,202,'2024-03-24 08:01:43.000000','Pat MengEang',330,'2024-03-24 08:01:43.000000',330,'Pat MengEang','2024-03-24 08:01:43.000000',NULL,NULL,NULL,NULL,NULL),
(820,1062,203,'2024-03-24 08:01:44.000000','Pat MengEang',330,'2024-03-24 08:01:44.000000',330,'Pat MengEang','2024-03-24 08:01:44.000000',NULL,NULL,NULL,NULL,NULL),
(821,1062,204,'2024-03-24 08:01:45.000000','Pat MengEang',330,'2024-03-24 08:01:45.000000',330,'Pat MengEang','2024-03-24 08:01:45.000000',NULL,NULL,NULL,NULL,NULL),
(822,1062,211,'2024-03-24 08:48:50.000000','Pat MengEang',330,'2024-03-24 08:48:50.000000',330,'Pat MengEang','2024-03-24 08:48:50.000000',NULL,NULL,NULL,NULL,NULL),
(823,188,208,'2024-03-24 08:49:25.000000','Pat MengEang',330,'2024-03-24 08:49:25.000000',330,'Pat MengEang','2024-03-24 08:49:25.000000',NULL,NULL,NULL,NULL,NULL),
(824,1064,202,'2024-03-24 08:52:07.000000','Pat MengEang',330,'2024-03-24 08:52:07.000000',330,'Pat MengEang','2024-03-24 08:52:07.000000',NULL,NULL,NULL,NULL,NULL),
(826,1064,204,'2024-03-24 08:52:11.000000','Pat MengEang',330,'2024-03-24 08:52:11.000000',330,'Pat MengEang','2024-03-24 08:52:11.000000',NULL,NULL,NULL,NULL,NULL),
(827,1064,219,'2024-03-24 08:52:32.000000','Pat MengEang',330,'2024-03-24 08:52:32.000000',330,'Pat MengEang','2024-03-24 08:52:32.000000',NULL,NULL,NULL,NULL,NULL),
(828,1066,105,'2024-03-25 17:46:38.000000','Admin',1,'2024-03-25 17:46:38.000000',1,'Admin','2024-03-25 17:46:38.000000',NULL,NULL,NULL,NULL,NULL),
(829,1066,106,'2024-03-25 17:47:05.000000','Admin',1,'2024-03-25 17:47:05.000000',1,'Admin','2024-03-25 17:47:05.000000',NULL,NULL,NULL,NULL,NULL),
(830,1066,218,'2024-03-25 17:57:05.000000','Admin',1,'2024-03-25 17:57:05.000000',1,'Admin','2024-03-25 17:57:05.000000',NULL,NULL,NULL,NULL,NULL),
(832,183,213,'2024-03-28 10:24:07.000000','Punlork',705,'2024-03-28 10:24:07.000000',705,'Punlork','2024-03-28 10:24:07.000000',NULL,NULL,NULL,NULL,NULL),
(833,183,209,'2024-03-29 09:34:53.000000','Punlork',705,'2024-03-29 09:34:53.000000',705,'Punlork','2024-03-29 09:34:53.000000',NULL,NULL,NULL,NULL,NULL),
(834,187,219,'2024-03-30 08:27:11.000000','Pat MengEang',330,'2024-03-30 08:27:11.000000',330,'Pat MengEang','2024-03-30 08:27:11.000000',NULL,NULL,NULL,NULL,NULL),
(835,1072,201,'2024-03-31 07:47:09.000000','Punlork',705,'2024-03-31 07:47:09.000000',705,'Punlork','2024-03-31 07:47:09.000000',NULL,NULL,NULL,NULL,NULL),
(836,1072,203,'2024-03-31 07:47:47.000000','Punlork',705,'2024-03-31 07:47:47.000000',705,'Punlork','2024-03-31 07:47:47.000000',NULL,NULL,NULL,NULL,NULL),
(837,1072,204,'2024-03-31 07:47:57.000000','Punlork',705,'2024-03-31 07:47:57.000000',705,'Punlork','2024-03-31 07:47:57.000000',NULL,NULL,NULL,NULL,NULL),
(838,1072,209,'2024-03-31 07:51:50.000000','Punlork',705,'2024-03-31 07:51:50.000000',705,'Punlork','2024-03-31 07:51:50.000000',NULL,NULL,NULL,NULL,NULL),
(839,1072,202,'2024-03-31 08:28:56.000000','Punlork',705,'2024-03-31 08:28:56.000000',705,'Punlork','2024-03-31 08:28:56.000000',NULL,NULL,NULL,NULL,NULL),
(840,332,215,'2024-04-01 09:42:18.000000','Admin',1,'2024-04-01 09:42:18.000000',1,'Admin','2024-04-01 09:42:18.000000',NULL,NULL,NULL,NULL,NULL),
(841,332,222,'2024-04-01 09:42:24.000000','Admin',1,'2024-04-01 09:42:24.000000',1,'Admin','2024-04-01 09:42:24.000000',NULL,NULL,NULL,NULL,NULL),
(842,332,224,'2024-04-01 09:42:33.000000','Admin',1,'2024-04-01 09:42:33.000000',1,'Admin','2024-04-01 09:42:33.000000',NULL,NULL,NULL,NULL,NULL),
(843,183,206,'2024-04-02 11:56:55.000000','Punlork',705,'2024-04-02 11:56:55.000000',705,'Punlork','2024-04-02 11:56:55.000000',NULL,NULL,NULL,NULL,NULL),
(844,188,207,'2024-04-04 09:13:57.000000','Pat MengEang',330,'2024-04-04 09:13:57.000000',330,'Pat MengEang','2024-04-04 09:13:57.000000',NULL,NULL,NULL,NULL,NULL),
(845,183,207,'2024-04-04 10:33:52.000000','Hou Admin',160,'2024-04-04 10:33:52.000000',160,'Hou Admin','2024-04-04 10:33:52.000000',NULL,NULL,NULL,NULL,NULL),
(846,1066,215,'2024-04-09 17:19:38.000000','Admin',1,'2024-04-09 17:19:38.000000',1,'Admin','2024-04-09 17:19:38.000000',NULL,NULL,NULL,NULL,NULL),
(847,1066,222,'2024-04-09 17:19:41.000000','Admin',1,'2024-04-09 17:19:41.000000',1,'Admin','2024-04-09 17:19:41.000000',NULL,NULL,NULL,NULL,NULL),
(848,1066,223,'2024-04-09 17:19:43.000000','Admin',1,'2024-04-09 17:19:43.000000',1,'Admin','2024-04-09 17:19:43.000000',NULL,NULL,NULL,NULL,NULL),
(849,1066,224,'2024-04-09 17:19:44.000000','Admin',1,'2024-04-09 17:19:44.000000',1,'Admin','2024-04-09 17:19:44.000000',NULL,NULL,NULL,NULL,NULL),
(850,1094,208,'2024-04-10 16:54:19.000000','Admin',1,'2024-04-10 16:54:19.000000',1,'Admin','2024-04-10 16:54:19.000000',NULL,NULL,NULL,NULL,NULL),
(851,1095,208,'2024-04-10 17:28:22.000000','Admin',1,'2024-04-10 17:28:22.000000',1,'Admin','2024-04-10 17:28:22.000000',NULL,NULL,NULL,NULL,NULL),
(852,1095,206,'2024-04-10 17:28:33.000000','Admin',1,'2024-04-10 17:28:33.000000',1,'Admin','2024-04-10 17:28:33.000000',NULL,NULL,NULL,NULL,NULL),
(853,1095,202,'2024-04-17 19:17:26.000000','Admin',1,'2024-04-17 19:17:26.000000',1,'Admin','2024-04-17 19:17:26.000000',NULL,NULL,NULL,NULL,NULL),
(854,1095,203,'2024-04-17 19:17:30.000000','Admin',1,'2024-04-17 19:17:30.000000',1,'Admin','2024-04-17 19:17:30.000000',NULL,NULL,NULL,NULL,NULL),
(855,1100,202,'2024-04-18 11:31:26.000000','Pat MengEang',330,'2024-04-18 11:31:26.000000',330,'Pat MengEang','2024-04-18 11:31:26.000000',NULL,NULL,NULL,NULL,NULL),
(856,1100,204,'2024-04-18 11:31:28.000000','Pat MengEang',330,'2024-04-18 11:31:28.000000',330,'Pat MengEang','2024-04-18 11:31:28.000000',NULL,NULL,NULL,NULL,NULL),
(857,330,224,'2024-04-22 09:43:20.000000','Pat MengEang',330,'2024-04-22 09:43:20.000000',330,'Pat MengEang','2024-04-22 09:43:20.000000',NULL,NULL,NULL,NULL,NULL),
(858,1066,226,'2024-04-22 16:38:34.000000','Admin',1,'2024-04-22 16:38:34.000000',1,'Admin','2024-04-22 16:38:34.000000',NULL,NULL,NULL,NULL,NULL),
(859,1066,227,'2024-04-22 16:38:53.000000','Admin',1,'2024-04-22 16:38:53.000000',1,'Admin','2024-04-22 16:38:53.000000',NULL,NULL,NULL,NULL,NULL),
(860,1120,202,'2024-04-23 12:49:15.000000','Pat MengEang',330,'2024-04-23 12:49:15.000000',330,'Pat MengEang','2024-04-23 12:49:15.000000',NULL,NULL,NULL,NULL,NULL),
(862,1120,204,'2024-04-23 12:49:17.000000','Pat MengEang',330,'2024-04-23 12:49:17.000000',330,'Pat MengEang','2024-04-23 12:49:17.000000',NULL,NULL,NULL,NULL,NULL),
(863,1120,230,'2024-04-23 13:01:10.000000','Admin',1,'2024-04-23 13:01:10.000000',1,'Admin','2024-04-23 13:01:10.000000',NULL,NULL,NULL,NULL,NULL),
(864,1120,227,'2024-04-23 13:01:12.000000','Admin',1,'2024-04-23 13:01:12.000000',1,'Admin','2024-04-23 13:01:12.000000',NULL,NULL,NULL,NULL,NULL),
(865,330,226,'2024-04-27 10:11:34.000000','Pat MengEang',330,'2024-04-27 10:11:34.000000',330,'Pat MengEang','2024-04-27 10:11:34.000000',NULL,NULL,NULL,NULL,NULL),
(866,330,227,'2024-04-27 10:11:35.000000','Pat MengEang',330,'2024-04-27 10:11:35.000000',330,'Pat MengEang','2024-04-27 10:11:35.000000',NULL,NULL,NULL,NULL,NULL),
(867,330,228,'2024-04-27 10:11:36.000000','Pat MengEang',330,'2024-04-27 10:11:36.000000',330,'Pat MengEang','2024-04-27 10:11:36.000000',NULL,NULL,NULL,NULL,NULL),
(868,330,229,'2024-04-27 10:11:37.000000','Pat MengEang',330,'2024-04-27 10:11:37.000000',330,'Pat MengEang','2024-04-27 10:11:37.000000',NULL,NULL,NULL,NULL,NULL),
(869,330,230,'2024-04-27 10:11:38.000000','Pat MengEang',330,'2024-04-27 10:11:38.000000',330,'Pat MengEang','2024-04-27 10:11:38.000000',NULL,NULL,NULL,NULL,NULL),
(870,330,225,'2024-04-27 10:12:00.000000','Pat MengEang',330,'2024-04-27 10:12:00.000000',330,'Pat MengEang','2024-04-27 10:12:00.000000',NULL,NULL,NULL,NULL,NULL),
(871,1137,202,'2024-04-29 13:41:26.000000','Punlork',705,'2024-04-29 13:41:26.000000',705,'Punlork','2024-04-29 13:41:26.000000',NULL,NULL,NULL,NULL,NULL),
(872,1137,203,'2024-04-29 13:41:28.000000','Punlork',705,'2024-04-29 13:41:28.000000',705,'Punlork','2024-04-29 13:41:28.000000',NULL,NULL,NULL,NULL,NULL),
(873,1137,204,'2024-04-29 13:41:29.000000','Punlork',705,'2024-04-29 13:41:29.000000',705,'Punlork','2024-04-29 13:41:29.000000',NULL,NULL,NULL,NULL,NULL),
(874,1137,208,'2024-04-29 13:41:57.000000','Punlork',705,'2024-04-29 13:41:57.000000',705,'Punlork','2024-04-29 13:41:57.000000',NULL,NULL,NULL,NULL,NULL),
(875,1137,206,'2024-04-29 13:42:20.000000','Punlork',705,'2024-04-29 13:42:20.000000',705,'Punlork','2024-04-29 13:42:20.000000',NULL,NULL,NULL,NULL,NULL),
(876,1137,201,'2024-04-30 08:16:32.000000','Punlork',705,'2024-04-30 08:16:32.000000',705,'Punlork','2024-04-30 08:16:32.000000',NULL,NULL,NULL,NULL,NULL),
(877,1137,209,'2024-04-30 08:16:34.000000','Punlork',705,'2024-04-30 08:16:34.000000',705,'Punlork','2024-04-30 08:16:34.000000',NULL,NULL,NULL,NULL,NULL),
(878,1100,203,'2024-05-03 15:14:49.000000','Punlork',705,'2024-05-03 15:14:49.000000',705,'Punlork','2024-05-03 15:14:49.000000',NULL,NULL,NULL,NULL,NULL),
(884,772,203,'2024-05-03 15:19:03.000000','Punlork',705,'2024-05-03 15:19:03.000000',705,'Punlork','2024-05-03 15:19:03.000000',NULL,NULL,NULL,NULL,NULL),
(885,986,219,'2024-05-05 10:44:36.000000','Punlork',705,'2024-05-05 10:44:36.000000',705,'Punlork','2024-05-05 10:44:36.000000',NULL,NULL,NULL,NULL,NULL),
(886,986,205,'2024-05-05 10:45:13.000000','Punlork',705,'2024-05-05 10:45:13.000000',705,'Punlork','2024-05-05 10:45:13.000000',NULL,NULL,NULL,NULL,NULL),
(887,1163,201,'2024-05-07 13:25:25.000000','Pat MengEang',330,'2024-05-07 13:25:25.000000',330,'Pat MengEang','2024-05-07 13:25:25.000000',NULL,NULL,NULL,NULL,NULL),
(888,1163,202,'2024-05-07 13:25:26.000000','Pat MengEang',330,'2024-05-07 13:25:26.000000',330,'Pat MengEang','2024-05-07 13:25:26.000000',NULL,NULL,NULL,NULL,NULL),
(889,1163,204,'2024-05-07 13:25:28.000000','Pat MengEang',330,'2024-05-07 13:25:28.000000',330,'Pat MengEang','2024-05-07 13:25:28.000000',NULL,NULL,NULL,NULL,NULL),
(890,1163,205,'2024-05-07 13:25:31.000000','Pat MengEang',330,'2024-05-07 13:25:31.000000',330,'Pat MengEang','2024-05-07 13:25:31.000000',NULL,NULL,NULL,NULL,NULL),
(891,1163,206,'2024-05-07 13:25:32.000000','Pat MengEang',330,'2024-05-07 13:25:32.000000',330,'Pat MengEang','2024-05-07 13:25:32.000000',NULL,NULL,NULL,NULL,NULL),
(892,1163,213,'2024-05-07 13:25:35.000000','Pat MengEang',330,'2024-05-07 13:25:35.000000',330,'Pat MengEang','2024-05-07 13:25:35.000000',NULL,NULL,NULL,NULL,NULL),
(893,1163,219,'2024-05-07 13:25:45.000000','Pat MengEang',330,'2024-05-07 13:25:45.000000',330,'Pat MengEang','2024-05-07 13:25:45.000000',NULL,NULL,NULL,NULL,NULL),
(895,1164,201,'2024-05-07 14:35:57.000000','Pat MengEang',330,'2024-05-07 14:35:57.000000',330,'Pat MengEang','2024-05-07 14:35:57.000000',NULL,NULL,NULL,NULL,NULL),
(896,1164,205,'2024-05-07 14:36:11.000000','Pat MengEang',330,'2024-05-07 14:36:11.000000',330,'Pat MengEang','2024-05-07 14:36:11.000000',NULL,NULL,NULL,NULL,NULL),
(897,1164,206,'2024-05-07 14:36:12.000000','Pat MengEang',330,'2024-05-07 14:36:12.000000',330,'Pat MengEang','2024-05-07 14:36:12.000000',NULL,NULL,NULL,NULL,NULL),
(898,1164,219,'2024-05-07 14:36:36.000000','Pat MengEang',330,'2024-05-07 14:36:36.000000',330,'Pat MengEang','2024-05-07 14:36:36.000000',NULL,NULL,NULL,NULL,NULL),
(899,1164,213,'2024-05-07 14:36:44.000000','Pat MengEang',330,'2024-05-07 14:36:44.000000',330,'Pat MengEang','2024-05-07 14:36:44.000000',NULL,NULL,NULL,NULL,NULL),
(900,1053,219,'2024-05-14 13:39:09.000000','Punlork',705,'2024-05-14 13:39:09.000000',705,'Punlork','2024-05-14 13:39:09.000000',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `um_user_modules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_user_permissions`
--

DROP TABLE IF EXISTS `um_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_user_permissions` (
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `access_type` varchar(15) DEFAULT NULL COMMENT 'access_type = "role | user". If access_type = "role" means user can access the module or permission or app because he or she in particular role',
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `action_name` varchar(35) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=639 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_user_permissions`
--

LOCK TABLES `um_user_permissions` WRITE;
/*!40000 ALTER TABLE `um_user_permissions` DISABLE KEYS */;
INSERT INTO `um_user_permissions` VALUES
(1,100,NULL,'2023-11-20 02:57:34.000000','2023-11-20 02:57:34.000000',1,'Admin','2023-11-20 02:57:34.000000',1,'Admin',1,NULL,NULL,NULL,NULL,NULL),
(314,111,NULL,'2023-11-23 03:25:45.000000','2023-11-23 03:25:45.000000',314,'Lilay09','2023-11-23 03:25:45.000000',314,'Lilay09',23,NULL,NULL,NULL,NULL,NULL),
(314,100,NULL,'2023-11-23 03:27:06.000000','2023-11-23 03:27:06.000000',314,'Lilay09','2023-11-23 03:27:06.000000',314,'Lilay09',26,NULL,NULL,NULL,NULL,NULL),
(314,114,NULL,'2023-11-23 03:31:06.000000','2023-11-23 03:31:06.000000',1,'Admin','2023-11-23 03:31:06.000000',1,'Admin',27,NULL,NULL,NULL,NULL,NULL),
(314,115,NULL,'2023-11-23 03:33:54.000000','2023-11-23 03:33:54.000000',1,'Admin','2023-11-23 03:33:54.000000',1,'Admin',28,NULL,NULL,NULL,NULL,NULL),
(1231,302,42,'2024-07-13 07:13:37.000000','2024-07-13 07:13:37.000000',1,'Owner Admin','2024-07-13 07:13:37.000000',1,'Owner Admin',593,NULL,NULL,NULL,NULL,NULL),
(1233,302,42,'2024-07-13 07:13:37.000000','2024-07-13 07:13:37.000000',1,'Owner Admin','2024-07-13 07:13:37.000000',1,'Owner Admin',594,NULL,NULL,NULL,NULL,NULL),
(1231,303,42,'2024-07-13 07:30:50.000000','2024-07-13 07:30:50.000000',1,'Owner Admin','2024-07-13 07:30:50.000000',1,'Owner Admin',595,NULL,NULL,NULL,NULL,NULL),
(1233,303,42,'2024-07-13 07:30:50.000000','2024-07-13 07:30:50.000000',1,'Owner Admin','2024-07-13 07:30:50.000000',1,'Owner Admin',596,NULL,NULL,NULL,NULL,NULL),
(1231,305,42,'2024-07-13 09:51:24.000000','2024-07-13 09:51:24.000000',1231,'Chan Na Rith','2024-07-13 09:51:24.000000',1231,'Chan Na Rith',597,NULL,NULL,NULL,NULL,NULL),
(1233,305,42,'2024-07-13 09:51:24.000000','2024-07-13 09:51:24.000000',1231,'Chan Na Rith','2024-07-13 09:51:24.000000',1231,'Chan Na Rith',598,NULL,NULL,NULL,NULL,NULL),
(1231,311,42,'2024-07-13 10:54:31.000000','2024-07-13 10:54:31.000000',1,'Owner Admin','2024-07-13 10:54:31.000000',1,'Owner Admin',599,NULL,NULL,NULL,NULL,NULL),
(1233,311,42,'2024-07-13 10:54:31.000000','2024-07-13 10:54:31.000000',1,'Owner Admin','2024-07-13 10:54:31.000000',1,'Owner Admin',600,NULL,NULL,NULL,NULL,NULL),
(1231,274,42,'2024-07-13 16:24:11.000000','2024-07-13 16:24:11.000000',1,'Owner Admin','2024-07-13 16:24:11.000000',1,'Owner Admin',601,NULL,NULL,NULL,NULL,NULL),
(1233,274,42,'2024-07-13 16:24:11.000000','2024-07-13 16:24:11.000000',1,'Owner Admin','2024-07-13 16:24:11.000000',1,'Owner Admin',602,NULL,NULL,NULL,NULL,NULL),
(1231,221,42,'2024-07-13 16:24:12.000000','2024-07-13 16:24:12.000000',1,'Owner Admin','2024-07-13 16:24:12.000000',1,'Owner Admin',603,NULL,NULL,NULL,NULL,NULL),
(1233,221,42,'2024-07-13 16:24:12.000000','2024-07-13 16:24:12.000000',1,'Owner Admin','2024-07-13 16:24:12.000000',1,'Owner Admin',604,NULL,NULL,NULL,NULL,NULL),
(1231,227,42,'2024-07-13 16:24:13.000000','2024-07-13 16:24:13.000000',1,'Owner Admin','2024-07-13 16:24:13.000000',1,'Owner Admin',605,NULL,NULL,NULL,NULL,NULL),
(1233,227,42,'2024-07-13 16:24:13.000000','2024-07-13 16:24:13.000000',1,'Owner Admin','2024-07-13 16:24:13.000000',1,'Owner Admin',606,NULL,NULL,NULL,NULL,NULL),
(1231,233,42,'2024-07-13 16:24:17.000000','2024-07-13 16:24:17.000000',1,'Owner Admin','2024-07-13 16:24:17.000000',1,'Owner Admin',607,NULL,NULL,NULL,NULL,NULL),
(1233,233,42,'2024-07-13 16:24:17.000000','2024-07-13 16:24:17.000000',1,'Owner Admin','2024-07-13 16:24:17.000000',1,'Owner Admin',608,NULL,NULL,NULL,NULL,NULL),
(1231,262,42,'2024-07-14 08:52:19.000000','2024-07-14 08:52:19.000000',1,'Owner Admin','2024-07-14 08:52:19.000000',1,'Owner Admin',609,NULL,NULL,NULL,NULL,NULL),
(1233,262,42,'2024-07-14 08:52:19.000000','2024-07-14 08:52:19.000000',1,'Owner Admin','2024-07-14 08:52:19.000000',1,'Owner Admin',610,NULL,NULL,NULL,NULL,NULL),
(1231,259,42,'2024-07-14 08:52:20.000000','2024-07-14 08:52:20.000000',1,'Owner Admin','2024-07-14 08:52:20.000000',1,'Owner Admin',611,NULL,NULL,NULL,NULL,NULL),
(1233,259,42,'2024-07-14 08:52:20.000000','2024-07-14 08:52:20.000000',1,'Owner Admin','2024-07-14 08:52:20.000000',1,'Owner Admin',612,NULL,NULL,NULL,NULL,NULL),
(1231,258,42,'2024-07-14 08:52:20.000000','2024-07-14 08:52:20.000000',1,'Owner Admin','2024-07-14 08:52:20.000000',1,'Owner Admin',613,NULL,NULL,NULL,NULL,NULL),
(1233,258,42,'2024-07-14 08:52:20.000000','2024-07-14 08:52:20.000000',1,'Owner Admin','2024-07-14 08:52:20.000000',1,'Owner Admin',614,NULL,NULL,NULL,NULL,NULL),
(1,341,1,'2024-12-22 12:19:22.000000',NULL,1,'Admin',NULL,1,'Admin',615,NULL,NULL,'2024-12-22 12:19:22','2024-12-22 12:19:22','primary'),
(1,342,1,'2024-12-22 12:19:23.000000',NULL,1,'Admin',NULL,1,'Admin',616,NULL,NULL,'2024-12-22 12:19:23','2024-12-22 12:19:23','primary'),
(1,343,1,'2024-12-22 12:22:54.000000',NULL,1,'Admin',NULL,1,'Admin',617,NULL,NULL,'2024-12-22 12:22:54','2024-12-22 12:22:54','primary'),
(1,340,1,'2024-12-22 16:04:07.000000',NULL,1,'Admin',NULL,1,'Admin',618,NULL,NULL,'2024-12-22 16:04:07','2024-12-22 16:04:07','primary'),
(1,206,1,'2024-12-23 07:43:18.000000',NULL,1,'Admin',NULL,1,'Admin',620,NULL,NULL,'2024-12-23 07:43:18','2024-12-23 07:43:18','primary'),
(1,207,1,'2024-12-23 07:43:19.000000',NULL,1,'Admin',NULL,1,'Admin',621,NULL,NULL,'2024-12-23 07:43:19','2024-12-23 07:43:19','primary'),
(1,201,43,'2025-02-12 17:04:55.000000',NULL,1,'Admin',NULL,1,'Admin',622,NULL,NULL,'2025-02-12 17:04:55','2025-02-12 17:04:55','primary'),
(1234,201,43,'2025-02-12 17:04:55.000000',NULL,1,'Admin',NULL,1,'Admin',623,NULL,NULL,'2025-02-12 17:04:55','2025-02-12 17:04:55','primary'),
(1,203,43,'2025-02-12 17:04:56.000000',NULL,1,'Admin',NULL,1,'Admin',624,NULL,NULL,'2025-02-12 17:04:56','2025-02-12 17:04:56','primary'),
(1234,203,43,'2025-02-12 17:04:56.000000',NULL,1,'Admin',NULL,1,'Admin',625,NULL,NULL,'2025-02-12 17:04:56','2025-02-12 17:04:56','primary'),
(1,518,43,'2025-02-19 04:31:36.000000',NULL,1,'Admin',NULL,1,'Admin',626,NULL,NULL,'2025-02-19 04:31:36','2025-02-19 04:31:36','primary'),
(1234,518,43,'2025-02-19 04:31:36.000000',NULL,1,'Admin',NULL,1,'Admin',627,NULL,NULL,'2025-02-19 04:31:36','2025-02-19 04:31:36','primary'),
(1,522,43,'2025-02-19 04:31:38.000000',NULL,1,'Admin',NULL,1,'Admin',628,NULL,NULL,'2025-02-19 04:31:38','2025-02-19 04:31:38','primary'),
(1234,522,43,'2025-02-19 04:31:38.000000',NULL,1,'Admin',NULL,1,'Admin',629,NULL,NULL,'2025-02-19 04:31:38','2025-02-19 04:31:38','primary'),
(1,520,43,'2025-02-19 04:31:41.000000',NULL,1,'Admin',NULL,1,'Admin',630,NULL,NULL,'2025-02-19 04:31:41','2025-02-19 04:31:41','print'),
(1234,520,43,'2025-02-19 04:31:41.000000',NULL,1,'Admin',NULL,1,'Admin',631,NULL,NULL,'2025-02-19 04:31:41','2025-02-19 04:31:41','print'),
(1,523,43,'2025-02-19 04:39:56.000000',NULL,1,'Admin',NULL,1,'Admin',632,NULL,NULL,'2025-02-19 04:39:56','2025-02-19 04:39:56','primary'),
(1234,523,43,'2025-02-19 04:39:56.000000',NULL,1,'Admin',NULL,1,'Admin',633,NULL,NULL,'2025-02-19 04:39:56','2025-02-19 04:39:56','primary'),
(1,519,43,'2025-02-19 04:39:57.000000',NULL,1,'Admin',NULL,1,'Admin',634,NULL,NULL,'2025-02-19 04:39:57','2025-02-19 04:39:57','primary'),
(1234,519,43,'2025-02-19 04:39:57.000000',NULL,1,'Admin',NULL,1,'Admin',635,NULL,NULL,'2025-02-19 04:39:57','2025-02-19 04:39:57','primary'),
(1,524,43,'2025-02-19 04:39:58.000000',NULL,1,'Admin',NULL,1,'Admin',636,NULL,NULL,'2025-02-19 04:39:58','2025-02-19 04:39:58','primary'),
(1234,524,43,'2025-02-19 04:39:58.000000',NULL,1,'Admin',NULL,1,'Admin',637,NULL,NULL,'2025-02-19 04:39:58','2025-02-19 04:39:58','primary'),
(1,521,1,'2025-02-21 06:24:47.000000',NULL,1,'Admin',NULL,1,'Admin',638,NULL,NULL,'2025-02-21 06:24:47','2025-02-21 06:24:47','primary');
/*!40000 ALTER TABLE `um_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_user_roles`
--

DROP TABLE IF EXISTS `um_user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_user_roles` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `is_primary_role` tinyint(4) NOT NULL DEFAULT 0,
  `start_date` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(150) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `update_date` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_role_user` (`role_id`,`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_user_roles`
--

LOCK TABLES `um_user_roles` WRITE;
/*!40000 ALTER TABLE `um_user_roles` DISABLE KEYS */;
INSERT INTO `um_user_roles` VALUES
(1,1,0,'2024-08-07 15:02:23',1,'Admin','2024-08-04 04:23:50',NULL,12,NULL,1,'Admin',NULL,'2024-08-07 15:02:23'),
(1,43,1,'2024-08-12 04:23:31',1,'Admin','2024-08-12 04:20:44',NULL,13,NULL,1,'Admin',NULL,'2024-08-12 04:23:31');
/*!40000 ALTER TABLE `um_user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_user_sessions`
--

DROP TABLE IF EXISTS `um_user_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_user_sessions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) DEFAULT NULL,
  `app_id` varchar(50) NOT NULL,
  `login_name` varchar(255) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `last_active_time` timestamp NULL DEFAULT NULL,
  `session_id` varchar(150) DEFAULT NULL,
  `csrf_code` varchar(150) DEFAULT NULL,
  `access_token` varchar(800) DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL COMMENT 'status={online,offline',
  `lang` varchar(50) DEFAULT 'en',
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_user_sessions`
--

LOCK TABLES `um_user_sessions` WRITE;
/*!40000 ALTER TABLE `um_user_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `um_user_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_users`
--

DROP TABLE IF EXISTS `um_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `login_name` varchar(50) NOT NULL,
  `phone_number` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `hpwd` varchar(150) DEFAULT NULL,
  `last_login_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `branch_id` int(11) DEFAULT NULL,
  `previlege_type` varchar(20) NOT NULL DEFAULT 'standard' COMMENT 'previlege_type ={standard,admin}',
  `is_locked` tinyint(4) NOT NULL DEFAULT 0,
  `status` varchar(15) NOT NULL DEFAULT 'active' COMMENT 'status ={active,inactive}',
  `full_name` varchar(50) NOT NULL,
  `official_id` int(11) DEFAULT NULL COMMENT 'official_id is the ID value that is used to link to more meaningful details table such as Employees, Students,Parents,Viewers, Customers etc. ',
  `user_class` varchar(25) NOT NULL COMMENT 'user_class { whatever classification that fits each application context }. Example. user_class = {staff,student,parent,customer,...} ',
  `create_user` varchar(35) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `official_code` varchar(35) DEFAULT NULL,
  `work_location_id` int(11) DEFAULT NULL,
  `otp_code` varchar(15) DEFAULT NULL,
  `lang` varchar(15) DEFAULT 'en',
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `photo_file_name` varchar(150) DEFAULT NULL,
  `deleted` int(11) DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `is_master_account` int(11) DEFAULT 0,
  `subs_id` binary(16) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1235 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_users`
--

LOCK TABLES `um_users` WRITE;
/*!40000 ALTER TABLE `um_users` DISABLE KEYS */;
INSERT INTO `um_users` VALUES
(1,'admin',NULL,NULL,'$2y$10$nrr/WsHVK4o/Zl4qCr1ucuOn4jRoynaq2q3EEmQMIHgLMZX5pN0Vy','2025-06-03 03:26:26.000000',NULL,'standard',0,'Active','Admin',NULL,'Admin',NULL,NULL,NULL,NULL,NULL,NULL,'en',NULL,NULL,'2024-07-21 15:00:52','2024-07-21 15:00:52',NULL,0,NULL,1,'p÷’çIH4’Øƒ8Ìwá',NULL);
/*!40000 ALTER TABLE `um_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `um_worklocations`
--

DROP TABLE IF EXISTS `um_worklocations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `um_worklocations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` int(11) NOT NULL,
  `company_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL COMMENT 'Location name in Latin',
  `name_native` varchar(150) NOT NULL COMMENT 'location name in Khmer',
  `location_type` varchar(35) NOT NULL DEFAULT 'branch' COMMENT 'location_type ={branch,campus,head branch}',
  `location_map` varchar(200) DEFAULT NULL COMMENT 'Google map location',
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `um_worklocations`
--

LOCK TABLES `um_worklocations` WRITE;
/*!40000 ALTER TABLE `um_worklocations` DISABLE KEYS */;
/*!40000 ALTER TABLE `um_worklocations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_branches`
--

DROP TABLE IF EXISTS `user_branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_branches` (
  `user_id` int(11) NOT NULL,
  `com_branch_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_branches`
--

LOCK TABLES `user_branches` WRITE;
/*!40000 ALTER TABLE `user_branches` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendor_types`
--

DROP TABLE IF EXISTS `vendor_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `description` varchar(100) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor_types`
--

LOCK TABLES `vendor_types` WRITE;
/*!40000 ALTER TABLE `vendor_types` DISABLE KEYS */;
INSERT INTO `vendor_types` VALUES
(1,'Local',1,'Samsethy','2024-07-27 07:21:42.610474',NULL,'2024-07-27 07:21:42.610474',NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(2,'Foreign',1,'Samsethy','2024-07-27 07:21:42.610474',NULL,'2024-07-27 07:21:42.610474',NULL,NULL,'p÷’çIH4’Øƒ8Ìwá'),
(4,'New oneDD',1,'Samsethy','2024-07-27 07:21:42.610474','Samsethy','2024-07-27 07:21:42.610474',1,1,'p÷’çIH4’Øƒ8Ìwá'),
(14,'ggg',NULL,NULL,'2024-07-27 07:21:42.610474','Samsethy','2024-07-27 07:21:42.610474',1,1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `vendor_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wallet_accounts`
--

DROP TABLE IF EXISTS `wallet_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet_accounts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `account_type` varchar(100) DEFAULT NULL,
  `account_number` varchar(100) DEFAULT NULL,
  `balance` decimal(16,2) DEFAULT 0.00,
  `last_balance_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `currency` varchar(10) DEFAULT NULL,
  `trx_id` binary(16) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallet_accounts`
--

LOCK TABLES `wallet_accounts` WRITE;
/*!40000 ALTER TABLE `wallet_accounts` DISABLE KEYS */;
INSERT INTO `wallet_accounts` VALUES
(1,1,'Wallet','00001001',4000000.00,'2024-12-04 17:00:00','KHR','W3Ñ(WNŠ‡]­:ÿĞ\"','2024-11-19 05:01:50','2024-12-13 16:57:22','2024-11-19 05:01:50','2024-11-19 05:01:50',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,2,'Wallet','00001002',0.00,'2024-12-03 17:00:00','KHR','SówĞ/ÜFe½+íğ>Ær','2024-11-19 05:05:43','2024-11-19 05:05:43','2024-11-19 05:05:43','2024-11-19 05:05:43',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,3,'Wallet','00001003',0.00,'2024-12-03 17:00:00','KHR','XÀ¹8½¢F¼E¶\\K2-÷','2024-11-19 05:05:58','2024-11-19 05:05:58','2024-11-19 05:05:58','2024-11-19 05:05:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,4,'Wallet','00001004',0.00,'2024-11-19 05:06:07','KHR',NULL,'2024-11-19 05:06:07','2024-11-19 05:06:07','2024-11-19 05:06:07','2024-11-19 05:06:07',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,5,'Wallet','00002005',1000000.00,'2024-12-04 17:00:00','KHR','B…KO)f@>‰eˆ©J','2024-11-19 05:06:21','2024-11-19 05:06:21','2024-11-19 05:06:21','2024-11-19 05:06:21',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,6,'Wallet','00001006',0.00,'2024-11-19 05:07:10','KHR',NULL,'2024-11-19 05:07:10','2024-11-19 05:07:10','2024-11-19 05:07:10','2024-11-19 05:07:10',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(7,7,'Wallet','00001007',0.00,'2024-11-19 05:07:36','KHR',NULL,'2024-11-19 05:07:36','2024-11-19 05:07:36','2024-11-19 05:07:36','2024-11-19 05:07:36',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(8,8,'Wallet','00001008',0.00,'2024-11-19 05:07:48','KHR',NULL,'2024-11-19 05:07:48','2024-11-19 05:07:48','2024-11-19 05:07:48','2024-11-19 05:07:48',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(9,9,'Wallet','00001009',0.00,'2024-11-19 05:08:03','KHR',NULL,'2024-11-19 05:08:03','2024-11-19 05:08:03','2024-11-19 05:08:03','2024-11-19 05:08:03',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(10,10,'Wallet','00001010',0.00,'2024-11-19 05:08:13','KHR',NULL,'2024-11-19 05:08:13','2024-11-19 05:08:13','2024-11-19 05:08:13','2024-11-19 05:08:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(11,11,'Wallet','00001011',0.00,'2024-11-19 05:08:24','KHR',NULL,'2024-11-19 05:08:24','2024-11-19 05:08:24','2024-11-19 05:08:24','2024-11-19 05:08:24',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(12,12,'Wallet','0000100180',0.00,'2024-11-29 02:51:58','KHR',NULL,'2024-11-29 02:51:58','2024-11-29 02:51:58','2024-11-29 02:51:58','2024-11-29 02:51:58',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `wallet_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `warning_types`
--

DROP TABLE IF EXISTS `warning_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `warning_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warning_types`
--

LOCK TABLES `warning_types` WRITE;
/*!40000 ALTER TABLE `warning_types` DISABLE KEYS */;
INSERT INTO `warning_types` VALUES
(1,'First Warning'),
(2,'Second Warning');
/*!40000 ALTER TABLE `warning_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `warnings`
--

DROP TABLE IF EXISTS `warnings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `warnings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `emp_id` int(11) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `issues` varchar(250) DEFAULT NULL,
  `promises` varchar(100) DEFAULT NULL,
  `warning` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `action_id` int(11) DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `permission_details` varchar(255) DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warnings`
--

LOCK TABLES `warnings` WRITE;
/*!40000 ALTER TABLE `warnings` DISABLE KEYS */;
INSERT INTO `warnings` VALUES
(1,1,'1','Come to work late every day','dont come late again','1','2024-10-08 04:32:26','2024-10-08 04:32:26','2024-10-08 04:32:26','2024-10-08 04:32:26',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(2,2,'2','waste time','must change this habit','1','2024-10-08 04:33:10','2024-10-08 04:33:10','2024-10-08 04:33:10','2024-10-08 04:33:10',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(3,3,'3','sleep during working','dont sleep during working again','1','2024-10-08 04:33:47','2024-10-08 04:33:47','2024-10-08 04:33:47','2024-10-08 04:33:47',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(4,4,'4','dont listen to other','improve this habit','1','2024-10-08 04:34:59','2024-10-08 04:34:59','2024-10-08 04:34:59','2024-10-08 04:34:59',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(5,5,'5','sleep during working','dont come late again','1','2024-10-08 04:35:43','2024-10-08 04:35:43','2024-10-08 04:35:43','2024-10-08 04:35:43',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(6,6,'6','dont listen to other','must listen to other','1','2024-10-08 04:36:14','2024-10-08 04:36:14','2024-10-08 04:36:14','2024-10-08 04:36:14',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(7,7,'7','sleep during working','dont sleep during working','1','2024-10-08 04:37:05','2024-10-08 04:37:05','2024-10-08 04:37:05','2024-10-08 04:37:05',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(8,8,'8','sleep during working times','dont do like this again','1','2024-10-08 04:37:56','2024-10-08 04:37:56','2024-10-08 04:37:56','2024-10-08 04:37:56',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL),
(9,9,'2','low time management','improve it','1','2024-10-08 04:39:26','2024-10-08 04:39:26','2024-10-08 04:39:26','2024-10-08 04:39:26',NULL,NULL,NULL,NULL,NULL,'p÷’çIH4’Øƒ8Ìwá',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `warnings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_shifts`
--

DROP TABLE IF EXISTS `work_shifts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_shifts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_shifts`
--

LOCK TABLES `work_shifts` WRITE;
/*!40000 ALTER TABLE `work_shifts` DISABLE KEYS */;
INSERT INTO `work_shifts` VALUES
(1,'Shift_A','2024-11-20 06:06:56','2024-11-20 06:06:56','2024-11-20 06:06:56','2024-11-20 06:06:56',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(2,'Shift_B','2024-11-20 06:07:04','2024-11-20 06:07:04','2024-11-20 06:07:04','2024-11-20 06:07:04',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(3,'Shift_C','2024-11-20 06:07:13','2024-11-20 06:07:13','2024-11-20 06:07:13','2024-11-20 06:07:13',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(4,'Shift_D','2024-11-20 06:07:19','2024-11-20 06:07:19','2024-11-20 06:07:19','2024-11-20 06:07:19',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(5,'Shift_E','2024-11-20 09:19:07','2024-11-20 09:19:07','2024-11-20 09:19:07','2024-11-20 09:19:07',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(6,'Shift_F','2024-11-21 03:07:20','2024-11-21 03:07:40','2024-11-21 03:07:20','2024-11-21 03:07:20',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá'),
(7,'we_','2024-11-25 03:31:28','2024-11-25 03:31:28','2024-11-25 03:31:28','2024-11-25 03:31:28',1,1,'Admin','Admin',1,'p÷’çIH4’Øƒ8Ìwá');
/*!40000 ALTER TABLE `work_shifts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'hr_db'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `displayMoney` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `displayMoney`(`amt` DECIMAL(10,2), `ccode` VARCHAR(10)) RETURNS varchar(100) CHARSET utf8mb4 COLLATE utf8mb4_general_ci
    DETERMINISTIC
BEGIN
  declare sym varchar(15);
  declare symbol_after int;
  declare dec_points int;
  declare val varchar(100);
  if (amt IS null) then
    set amt =0;
  end if;
 
  SELECT c.symbol, c.symbol_after, c.decimal_points INTO sym, symbol_after,dec_points FROM currencies as c WHERE c.code =ccode limit 1;
  IF (symbol_after =1) THEN
    set val = concat(amt,sym);
  ELSE set val= concat(sym,amt); 
  END IF;
  return val; 
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `formatDate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `formatDate`(`mDate` DATE) RETURNS varchar(50) CHARSET utf8mb4 COLLATE utf8mb4_general_ci
    DETERMINISTIC
BEGIN
  return DATE_FORMAT(mDate,'%d %b %Y');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `formatDateSign` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `formatDateSign`(`mDate` DATE, `mSign` CHAR) RETURNS varchar(50) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci
    DETERMINISTIC
BEGIN
  RETURN CONCAT(DATE_FORMAT(mDate, '%d'),mSign,DATE_FORMAT(mDate, '%b'),mSign,DATE_FORMAT(mDate, '%Y'));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `formatDateTime` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `formatDateTime`(`mDate` DATE) RETURNS varchar(50) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci
    DETERMINISTIC
BEGIN
  return DATE_FORMAT(mDate,'%d %b %Y %H:%i');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `formatNumber` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `formatNumber`(`inputNumber` INT, `len` INT) RETURNS varchar(30) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci
BEGIN
    DECLARE formattedNumber VARCHAR(30);
    SET formattedNumber = LPAD(inputNumber, len, '0');

    RETURN formattedNumber;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `formatTime` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `formatTime`(`x_time` VARCHAR(100)) RETURNS varchar(100) CHARSET utf8mb3 COLLATE utf8mb3_general_ci
BEGIN
   DECLARE mtime VARCHAR(100);
   SET mtime = DATE_FORMAT(x_time, '%d %b %Y %H:%i');
   RETURN mtime;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `getParentLoginInfo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `getParentLoginInfo`(`familyCode` VARCHAR(250)) RETURNS varchar(350) CHARSET utf8mb4 COLLATE utf8mb4_general_ci
BEGIN
   DECLARE login_name VARCHAR(100);
   DECLARE acc_status VARCHAR(15);
   DECLARE user_id INT;
   DECLARE parent_id INT;
   DECLARE info VARCHAR(350);

   SELECT u.login_name, u.official_id,CASE u.is_locked WHEN 1 THEN 'Locked' ELSE u.status END, u.id
   INTO login_name, parent_id,acc_status, user_id
   FROM guardians AS g
   INNER JOIN student_guardians AS sg ON g.id = sg.guardian_id
   INNER JOIN um_users AS u ON u.official_id = g.id
   WHERE sg.family_code =familyCode
   LIMIT 1;

   SET info = CONCAT('{"user_id":"', user_id, '","login_name":"', login_name, '","account_status":"', acc_status, '","parent_id":"',parent_id,'"}');
   
   RETURN info;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `getPK` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `getPK`(`pkvalue` BINARY(16)) RETURNS varchar(38) CHARSET utf8mb4 COLLATE utf8mb4_general_ci
BEGIN
  declare p varchar(38);
  set p = HEX(UUID_TO_BIN(@pkvalue));
  return p;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `has_prn` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `has_prn`(`roleid` INT, `prnid` INT) RETURNS tinyint(4)
    DETERMINISTIC
BEGIN
  IF EXISTS(SELECT rp.permission_id FROM um_role_permissions as rp WHERE rp.role_id =roleid and rp.permission_id = prnid limit 1) THEN 
      return 1;
  ELSE return 0;
  end if;  

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `is_read` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `is_read`(`id` INT, `userid` INT) RETURNS tinyint(4)
    DETERMINISTIC
BEGIN 
  return exists(SELECT id FROM notification_reads WHERE user_id =userid AND notif_id = id LIMIT 1);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `mod_access` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `mod_access`(`modid` INT, `roleid` INT) RETURNS tinyint(4)
    DETERMINISTIC
BEGIN
  DECLARE test_id TINYINT;
  SET test_id= (select id from um_role_modules where role_id =roleid AND module_id =modid LIMIT 1);
  IF (test_id>0) THEN
    return 1;
  else return 0;
  end if; 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `subStringExceptFirst` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `subStringExceptFirst`(`str` VARCHAR(150), `skip_chars` INT) RETURNS varchar(150) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci
BEGIN
    IF LENGTH(str) <= skip_chars THEN
        RETURN str;
    END IF;

    RETURN SUBSTRING(str, skip_chars + 1);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-06-04 11:53:56
