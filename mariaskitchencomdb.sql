-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: mariaskitchencomdb
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `acc_account_name`
--

DROP TABLE IF EXISTS `acc_account_name`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_account_name` (
  `account_id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_name` varchar(255) NOT NULL,
  `account_type` int NOT NULL,
  PRIMARY KEY (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_account_name`
--

LOCK TABLES `acc_account_name` WRITE;
/*!40000 ALTER TABLE `acc_account_name` DISABLE KEYS */;
/*!40000 ALTER TABLE `acc_account_name` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_coa`
--

DROP TABLE IF EXISTS `acc_coa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_coa` (
  `HeadCode` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `HeadName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `PHeadName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `HeadLevel` int NOT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `IsTransaction` tinyint(1) NOT NULL,
  `IsGL` tinyint(1) NOT NULL,
  `HeadType` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `IsBudget` tinyint(1) NOT NULL,
  `IsDepreciation` tinyint(1) NOT NULL,
  `DepreciationRate` decimal(18,2) NOT NULL,
  `CreateBy` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `CreateDate` datetime NOT NULL,
  `UpdateBy` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `UpdateDate` datetime NOT NULL,
  PRIMARY KEY (`HeadName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_coa`
--

LOCK TABLES `acc_coa` WRITE;
/*!40000 ALTER TABLE `acc_coa` DISABLE KEYS */;
INSERT INTO `acc_coa` VALUES ('102010201','Al Rajhi bank ','Cash At Bank',4,1,1,0,'A',0,0,0.00,'1','2026-02-08 01:23:34','','0000-00-00 00:00:00'),('102030101','cus-0002-Mohammed Helal','Customer Receivable',4,1,1,0,'A',0,0,0.00,'1','2026-02-04 05:55:08','','0000-00-00 00:00:00'),('102030102','cus-0003-Mohin Uddin','Customer Receivable',4,1,1,0,'A',0,0,0.00,'2','2026-02-04 14:58:16','','0000-00-00 00:00:00'),('102030103','cus-0004-Nurul Islam','Customer Receivable',4,1,1,0,'A',0,0,0.00,'1','2026-02-08 18:56:47','','0000-00-00 00:00:00'),('102030104','cus-0005-test','Customer Receivable',4,1,1,0,'A',0,0,0.00,'7','2026-02-09 07:26:41','','0000-00-00 00:00:00'),('102030105','cus-0006-Addul','Customer Receivable',4,1,1,0,'A',0,0,0.00,'8','2026-02-10 11:19:02','','0000-00-00 00:00:00'),('102030106','cus-0007-Mohammed Sohel','Customer Receivable',4,1,1,0,'A',0,0,0.00,'9','2026-02-15 01:45:54','','0000-00-00 00:00:00'),('102030107','cus-0008-Walk In Customer','Customer Receivable',4,1,1,0,'A',0,0,0.00,'1','2026-02-19 21:09:03','','2026-02-19 21:12:13'),('502020000001','E22R4WPF-Waiter','Account Payable',2,1,1,0,'L',0,0,0.00,'Maria Kitchen','2026-02-07 12:57:09','','0000-00-00 00:00:00');
/*!40000 ALTER TABLE `acc_coa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_customer_income`
--

DROP TABLE IF EXISTS `acc_customer_income`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_customer_income` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Customer_Id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `VNo` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Date` date NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_customer_income`
--

LOCK TABLES `acc_customer_income` WRITE;
/*!40000 ALTER TABLE `acc_customer_income` DISABLE KEYS */;
/*!40000 ALTER TABLE `acc_customer_income` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_glsummarybalance`
--

DROP TABLE IF EXISTS `acc_glsummarybalance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_glsummarybalance` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `COAID` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `Debit` decimal(18,2) DEFAULT NULL,
  `Credit` decimal(18,2) DEFAULT NULL,
  `FYear` int DEFAULT NULL,
  `CreateBy` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `CreateDate` datetime DEFAULT NULL,
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_glsummarybalance`
--

LOCK TABLES `acc_glsummarybalance` WRITE;
/*!40000 ALTER TABLE `acc_glsummarybalance` DISABLE KEYS */;
/*!40000 ALTER TABLE `acc_glsummarybalance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_income_expence`
--

DROP TABLE IF EXISTS `acc_income_expence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_income_expence` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `VNo` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Student_Id` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Date` date NOT NULL,
  `Paymode` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Perpose` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Narration` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `StoreID` int NOT NULL,
  `COAID` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `IsApprove` tinyint NOT NULL,
  `CreateBy` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `CreateDate` datetime NOT NULL,
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_income_expence`
--

LOCK TABLES `acc_income_expence` WRITE;
/*!40000 ALTER TABLE `acc_income_expence` DISABLE KEYS */;
/*!40000 ALTER TABLE `acc_income_expence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_temp`
--

DROP TABLE IF EXISTS `acc_temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_temp` (
  `COAID` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Debit` decimal(18,2) NOT NULL,
  `Credit` decimal(18,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_temp`
--

LOCK TABLES `acc_temp` WRITE;
/*!40000 ALTER TABLE `acc_temp` DISABLE KEYS */;
/*!40000 ALTER TABLE `acc_temp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acc_transaction`
--

DROP TABLE IF EXISTS `acc_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acc_transaction` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `VNo` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `Vtype` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `VDate` date DEFAULT NULL,
  `COAID` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Narration` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `Debit` decimal(18,2) DEFAULT NULL,
  `Credit` decimal(18,2) DEFAULT NULL,
  `StoreID` int NOT NULL,
  `IsPosted` char(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `CreateBy` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `CreateDate` datetime DEFAULT NULL,
  `UpdateBy` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `UpdateDate` datetime DEFAULT NULL,
  `IsAppove` char(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  UNIQUE KEY `ID` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=527 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acc_transaction`
--

LOCK TABLES `acc_transaction` WRITE;
/*!40000 ALTER TABLE `acc_transaction` DISABLE KEYS */;
INSERT INTO `acc_transaction` VALUES (1,'Sale0002','Sales Products','2026-02-04','1020101','Sale Income For Online payment-',43.00,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(2,'0002','CIV','2026-02-04','10107','Inventory Credit for Product Invoice#0002',0.00,35.80,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(3,'Sale0002','Sales Products','2026-02-04','303','Sale Income For -',0.00,35.80,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(4,'Sale0004','Sales Products','2026-02-04','1020101','Sale Income For Online payment-',53.76,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(5,'0004','CIV','2026-02-04','10107','Inventory Credit for Product Invoice#0004',0.00,44.16,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(6,'Sale0004','Sales Products','2026-02-04','303','Sale Income For -',0.00,44.16,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(7,'Sale0005','Sales Products','2026-02-04','1020101','Sale Income For Online payment-',7.00,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(8,'0005','CIV','2026-02-04','10107','Inventory Credit for Product Invoice#0005',0.00,5.50,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(9,'Sale0005','Sales Products','2026-02-04','303','Sale Income For -',0.00,5.50,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(10,'Sale0006','Sales Products','2026-02-04','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',42.00,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(11,'0006','CIV','2026-02-04','102030101','Customer debit for Product Invoice#0006',35.10,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(12,'0006','CIV','2026-02-04','10107','Inventory Credit for Product Invoice#0006',0.00,35.10,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(13,'0006','CIV','2026-02-04','102030101','Customer Credit for Product Invoice#0006',0.00,35.10,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(14,'Sale0006','Sales Products','2026-02-04','303','Sale Income For cus-0002-Mohammed Helal',0.00,35.10,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(15,'Sale0007','Sales Products','2026-02-04','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',24.00,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(16,'0007','CIV','2026-02-04','102030101','Customer debit for Product Invoice#0007',19.80,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(17,'0007','CIV','2026-02-04','10107','Inventory Credit for Product Invoice#0007',0.00,19.80,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(18,'0007','CIV','2026-02-04','102030101','Customer Credit for Product Invoice#0007',0.00,19.80,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(19,'Sale0007','Sales Products','2026-02-04','303','Sale Income For cus-0002-Mohammed Helal',0.00,19.80,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(20,'Sale0009','Sales Products','2026-02-04','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',45.50,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(21,'0009','CIV','2026-02-04','102030101','Customer debit for Product Invoice#0009',35.75,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(22,'0009','CIV','2026-02-04','10107','Inventory Credit for Product Invoice#0009',0.00,35.75,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(23,'0009','CIV','2026-02-04','102030101','Customer Credit for Product Invoice#0009',0.00,35.75,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(24,'Sale0009','Sales Products','2026-02-04','303','Sale Income For cus-0002-Mohammed Helal',0.00,35.75,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(25,'Sale0010','Sales Products','2026-02-04','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',17.50,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(26,'0010','CIV','2026-02-04','102030101','Customer debit for Product Invoice#0010',13.75,0.00,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(27,'0010','CIV','2026-02-04','10107','Inventory Credit for Product Invoice#0010',0.00,13.75,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(28,'0010','CIV','2026-02-04','102030101','Customer Credit for Product Invoice#0010',0.00,13.75,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(29,'Sale0010','Sales Products','2026-02-04','303','Sale Income For cus-0002-Mohammed Helal',0.00,13.75,0,'1','1','2026-02-04 00:00:00',NULL,NULL,'1'),(30,'Sale0011','Sales Products','2026-02-05','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',15.40,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(31,'0011','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0011',12.10,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(32,'0011','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0011',0.00,12.10,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(33,'0011','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0011',0.00,12.10,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(34,'Sale0011','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,12.10,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(35,'Sale0013','Sales Products','2026-02-05','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.00,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(36,'0013','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0013',5.50,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(37,'0013','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0013',0.00,5.50,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(38,'0013','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0013',0.00,5.50,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(39,'Sale0013','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.50,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(40,'0015','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0015',11.00,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(41,'0015','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0015',0.00,11.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(42,'0015','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0015',0.00,11.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(43,'Sale0015','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,11.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(44,'Sale0016','Sales Products','2026-02-05','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',62.30,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(45,'0016','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0016',48.95,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(46,'0016','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0016',0.00,48.95,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(47,'0016','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0016',0.00,48.95,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(48,'Sale0016','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,48.95,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(49,'Sale0017','Sales Products','2026-02-05','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',5.60,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(50,'0017','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0017',4.40,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(51,'0017','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0017',0.00,4.40,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(52,'0017','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0017',0.00,4.40,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(53,'Sale0017','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,4.40,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(54,'Sale0018','Sales Products','2026-02-05','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',13.30,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(55,'0018','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0018',10.45,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(56,'0018','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0018',0.00,10.45,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(57,'0018','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0018',0.00,10.45,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(58,'Sale0018','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,10.45,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(59,'Sale0019','Sales Products','2026-02-05','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.00,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(60,'0019','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0019',5.50,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(61,'0019','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0019',0.00,5.50,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(62,'0019','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0019',0.00,5.50,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(63,'Sale0019','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.50,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(64,'Sale0020','Sales Products','2026-02-05','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',28.00,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(65,'0020','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0020',22.00,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(66,'0020','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0020',0.00,22.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(67,'0020','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0020',0.00,22.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(68,'Sale0020','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,22.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(69,'Sale0021','Sales Products','2026-02-05','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',23.80,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(70,'0021','CIV','2026-02-05','102030101','Customer debit for Product Invoice#0021',18.70,0.00,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(71,'0021','CIV','2026-02-05','10107','Inventory Credit for Product Invoice#0021',0.00,18.70,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(72,'0021','CIV','2026-02-05','102030101','Customer Credit for Product Invoice#0021',0.00,18.70,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(73,'Sale0021','Sales Products','2026-02-05','303','Sale Income For cus-0002-Mohammed Helal',0.00,18.70,0,'1','1','2026-02-05 00:00:00',NULL,NULL,'1'),(74,'Sale0023','Sales Products','2026-02-06','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',10.50,0.00,0,'1','1','2026-02-06 00:00:00',NULL,NULL,'1'),(75,'0023','CIV','2026-02-06','102030101','Customer debit for Product Invoice#0023',8.25,0.00,0,'1','1','2026-02-06 00:00:00',NULL,NULL,'1'),(76,'0023','CIV','2026-02-06','10107','Inventory Credit for Product Invoice#0023',0.00,8.25,0,'1','1','2026-02-06 00:00:00',NULL,NULL,'1'),(77,'0023','CIV','2026-02-06','102030101','Customer Credit for Product Invoice#0023',0.00,8.25,0,'1','1','2026-02-06 00:00:00',NULL,NULL,'1'),(78,'Sale0023','Sales Products','2026-02-06','303','Sale Income For cus-0002-Mohammed Helal',0.00,8.25,0,'1','1','2026-02-06 00:00:00',NULL,NULL,'1'),(79,'Sale0024','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',60.90,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(80,'0024','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0024',47.85,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(81,'0024','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0024',0.00,47.85,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(82,'0024','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0024',0.00,47.85,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(83,'Sale0024','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,47.85,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(84,'Sale0025','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(85,'0025','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0025',2.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(86,'0025','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0025',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(87,'0025','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0025',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(88,'Sale0025','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(89,'Sale0026','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',10.50,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(90,'0026','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0026',8.25,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(91,'0026','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0026',0.00,8.25,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(92,'0026','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0026',0.00,8.25,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(93,'Sale0026','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,8.25,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(94,'Sale0028','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(95,'0028','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0028',2.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(96,'0028','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0028',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(97,'0028','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0028',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(98,'Sale0028','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(99,'Sale0029','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.00,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(100,'0029','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0029',5.50,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(101,'0029','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0029',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(102,'0029','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0029',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(103,'Sale0029','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(104,'Sale0030','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(105,'0030','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0030',2.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(106,'0030','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0030',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(107,'0030','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0030',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(108,'Sale0030','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(109,'Sale0031','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(110,'0031','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0031',3.30,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(111,'0031','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0031',0.00,3.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(112,'0031','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0031',0.00,3.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(113,'Sale0031','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(114,'Sale0032','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(115,'0032','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0032',2.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(116,'0032','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0032',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(117,'0032','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0032',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(118,'Sale0032','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(119,'Sale0033','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(120,'0033','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0033',3.30,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(121,'0033','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0033',0.00,3.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(122,'0033','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0033',0.00,3.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(123,'Sale0033','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(124,'Sale0034','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(125,'0034','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0034',2.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(126,'0034','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0034',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(127,'0034','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0034',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(128,'Sale0034','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(129,'Sale0035','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.00,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(130,'0035','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0035',5.50,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(131,'0035','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0035',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(132,'0035','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0035',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(133,'Sale0035','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(134,'Sale0036','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.00,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(135,'0036','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0036',5.50,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(136,'0036','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0036',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(137,'0036','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0036',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(138,'Sale0036','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.50,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(139,'Sale0037','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(140,'0037','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0037',2.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(141,'0037','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0037',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(142,'0037','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0037',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(143,'Sale0037','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(144,'Sale0039','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(145,'0039','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0039',2.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(146,'0039','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0039',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(147,'0039','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0039',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(148,'Sale0039','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(149,'Sale0040','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(150,'0040','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0040',2.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(151,'0040','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0040',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(152,'0040','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0040',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(153,'Sale0040','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(154,'Sale0041','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',42.00,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(155,'0041','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0041',33.45,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(156,'0041','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0041',0.00,33.45,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(157,'0041','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0041',0.00,33.45,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(158,'Sale0041','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,33.45,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(159,'Sale0042','Sales Products','2026-02-07','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',18.20,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(160,'0042','CIV','2026-02-07','102030101','Customer debit for Product Invoice#0042',14.30,0.00,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(161,'0042','CIV','2026-02-07','10107','Inventory Credit for Product Invoice#0042',0.00,14.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(162,'0042','CIV','2026-02-07','102030101','Customer Credit for Product Invoice#0042',0.00,14.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(163,'Sale0042','Sales Products','2026-02-07','303','Sale Income For cus-0002-Mohammed Helal',0.00,14.30,0,'1','1','2026-02-07 00:00:00',NULL,NULL,'1'),(164,'5','PO','2025-09-13','10107','PO Receive Receive No 20260208021815',2000.00,0.00,0,'1','1','2025-09-13 00:00:00',NULL,NULL,'1'),(165,'5','Purchase','2025-09-13','407','Company Credit For  ',2000.00,0.00,0,'1','1','2025-09-13 00:00:00',NULL,NULL,'1'),(166,'5','PO','2025-09-13','1020101','Paid For PO No.5 Receive No.20260208021815',0.00,2000.00,0,'1','1','2025-09-13 00:00:00',NULL,NULL,'1'),(167,'Sale0043','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(168,'0043','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0043',2.20,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(169,'0043','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0043',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(170,'0043','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0043',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(171,'Sale0043','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(172,'Sale0044','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(173,'0044','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0044',2.20,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(174,'0044','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0044',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(175,'0044','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0044',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(176,'Sale0044','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(177,'Sale0045','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(178,'0045','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0045',2.20,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(179,'0045','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0045',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(180,'0045','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0045',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(181,'Sale0045','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(182,'Sale0046','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.20,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(183,'0046','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0046',3.30,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(184,'0046','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0046',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(185,'0046','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0046',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(186,'Sale0046','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(187,'Sale0048','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','2','2026-02-08 00:00:00',NULL,NULL,'1'),(188,'0048','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0048',2.20,0.00,0,'1','2','2026-02-08 00:00:00',NULL,NULL,'1'),(189,'0048','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0048',0.00,2.20,0,'1','2','2026-02-08 00:00:00',NULL,NULL,'1'),(190,'0048','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0048',0.00,2.20,0,'1','2','2026-02-08 00:00:00',NULL,NULL,'1'),(191,'Sale0048','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','2','2026-02-08 00:00:00',NULL,NULL,'1'),(192,'Sale0049','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0004-Nurul Islam',61.00,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(193,'0049','CIV','2026-02-08','102030103','Customer debit for Product Invoice#0049',47.65,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(194,'0049','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0049',0.00,47.65,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(195,'0049','CIV','2026-02-08','102030103','Customer Credit for Product Invoice#0049',0.00,47.65,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(196,'Sale0049','Sales Products','2026-02-08','303','Sale Income For cus-0004-Nurul Islam',0.00,47.65,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(197,'Sale0050','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',15.50,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(198,'0050','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0050',12.20,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(199,'0050','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0050',0.00,12.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(200,'0050','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0050',0.00,12.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(201,'Sale0050','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,12.20,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(202,'Sale0051','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.20,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(203,'0051','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0051',3.30,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(204,'0051','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0051',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(205,'0051','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0051',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(206,'Sale0051','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(207,'Sale0052','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.20,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(208,'0052','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0052',3.30,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(209,'0052','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0052',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(210,'0052','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0052',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(211,'Sale0052','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.30,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(212,'Sale0054','Sales Products','2026-02-08','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',63.00,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(213,'0054','CIV','2026-02-08','102030101','Customer debit for Product Invoice#0054',49.50,0.00,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(214,'0054','CIV','2026-02-08','10107','Inventory Credit for Product Invoice#0054',0.00,49.50,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(215,'0054','CIV','2026-02-08','102030101','Customer Credit for Product Invoice#0054',0.00,49.50,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(216,'Sale0054','Sales Products','2026-02-08','303','Sale Income For cus-0002-Mohammed Helal',0.00,49.50,0,'1','1','2026-02-08 00:00:00',NULL,NULL,'1'),(217,'Sale0057','Sales Products','2026-02-09','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',8.82,0.00,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(218,'0057','CIV','2026-02-09','102030101','Customer debit for Product Invoice#0057',6.93,0.00,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(219,'0057','CIV','2026-02-09','10107','Inventory Credit for Product Invoice#0057',0.00,6.93,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(220,'0057','CIV','2026-02-09','102030101','Customer Credit for Product Invoice#0057',0.00,6.93,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(221,'Sale0057','Sales Products','2026-02-09','303','Sale Income For cus-0002-Mohammed Helal',0.00,6.93,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(222,'Sale0060','Sales Products','2026-02-09','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.20,0.00,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(223,'0060','CIV','2026-02-09','102030101','Customer debit for Product Invoice#0060',3.30,0.00,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(224,'0060','CIV','2026-02-09','10107','Inventory Credit for Product Invoice#0060',0.00,3.30,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(225,'0060','CIV','2026-02-09','102030101','Customer Credit for Product Invoice#0060',0.00,3.30,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(226,'Sale0060','Sales Products','2026-02-09','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.30,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(227,'Sale0061','Sales Products','2026-02-09','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',52.50,0.00,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(228,'0061','CIV','2026-02-09','102030101','Customer debit for Product Invoice#0061',44.63,0.00,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(229,'0061','CIV','2026-02-09','10107','Inventory Credit for Product Invoice#0061',0.00,44.63,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(230,'0061','CIV','2026-02-09','102030101','Customer Credit for Product Invoice#0061',0.00,44.63,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(231,'Sale0061','Sales Products','2026-02-09','303','Sale Income For cus-0002-Mohammed Helal',0.00,44.63,0,'1','1','2026-02-09 00:00:00',NULL,NULL,'1'),(232,'Sale0064','Sales Products','2026-02-10','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',5.60,0.00,0,'1','1','2026-02-10 00:00:00',NULL,NULL,'1'),(233,'0064','CIV','2026-02-10','102030101','Customer debit for Product Invoice#0064',4.40,0.00,0,'1','1','2026-02-10 00:00:00',NULL,NULL,'1'),(234,'0064','CIV','2026-02-10','10107','Inventory Credit for Product Invoice#0064',0.00,4.40,0,'1','1','2026-02-10 00:00:00',NULL,NULL,'1'),(235,'0064','CIV','2026-02-10','102030101','Customer Credit for Product Invoice#0064',0.00,4.40,0,'1','1','2026-02-10 00:00:00',NULL,NULL,'1'),(236,'Sale0064','Sales Products','2026-02-10','303','Sale Income For cus-0002-Mohammed Helal',0.00,4.40,0,'1','1','2026-02-10 00:00:00',NULL,NULL,'1'),(237,'Sale0067','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',21.70,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(238,'0067','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0067',17.05,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(239,'0067','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0067',0.00,17.05,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(240,'0067','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0067',0.00,17.05,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(241,'Sale0067','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,17.05,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(242,'Sale0068','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',15.40,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(243,'0068','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0068',12.10,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(244,'0068','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0068',0.00,12.10,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(245,'0068','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0068',0.00,12.10,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(246,'Sale0068','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,12.10,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(247,'Sale0069','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.80,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(248,'0069','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0069',2.20,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(249,'0069','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0069',0.00,2.20,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(250,'0069','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0069',0.00,2.20,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(251,'Sale0069','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.20,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(252,'Sale0070','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',14.00,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(253,'0070','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0070',11.15,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(254,'0070','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0070',0.00,11.15,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(255,'0070','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0070',0.00,11.15,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(256,'Sale0070','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,11.15,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(257,'Sale0071','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',14.00,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(258,'0071','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0071',11.00,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(259,'0071','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0071',0.00,11.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(260,'0071','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0071',0.00,11.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(261,'Sale0071','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,11.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(262,'Sale0072','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',14.00,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(263,'0072','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0072',11.15,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(264,'0072','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0072',0.00,11.15,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(265,'0072','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0072',0.00,11.15,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(266,'Sale0072','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,11.15,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(267,'Sale0073','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',14.06,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(268,'0073','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0073',11.21,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(269,'0073','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0073',0.00,11.21,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(270,'0073','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0073',0.00,11.21,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(271,'Sale0073','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,11.21,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(272,'Sale0074','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',8.00,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(273,'0074','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0074',6.50,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(274,'0074','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0074',0.00,6.50,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(275,'0074','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0074',0.00,6.50,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(276,'Sale0074','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,6.50,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(277,'Sale0075','Sales Products','2026-02-11','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',43.00,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(278,'0075','CIV','2026-02-11','102030101','Customer debit for Product Invoice#0075',34.30,0.00,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(279,'0075','CIV','2026-02-11','10107','Inventory Credit for Product Invoice#0075',0.00,34.30,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(280,'0075','CIV','2026-02-11','102030101','Customer Credit for Product Invoice#0075',0.00,34.30,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(281,'Sale0075','Sales Products','2026-02-11','303','Sale Income For cus-0002-Mohammed Helal',0.00,34.30,0,'1','1','2026-02-11 00:00:00',NULL,NULL,'1'),(282,'Sale0076','Sales Products','2026-02-12','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',18.00,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(283,'0076','CIV','2026-02-12','102030101','Customer debit for Product Invoice#0076',14.25,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(284,'0076','CIV','2026-02-12','10107','Inventory Credit for Product Invoice#0076',0.00,14.25,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(285,'0076','CIV','2026-02-12','102030101','Customer Credit for Product Invoice#0076',0.00,14.25,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(286,'Sale0076','Sales Products','2026-02-12','303','Sale Income For cus-0002-Mohammed Helal',0.00,14.25,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(287,'Sale0077','Sales Products','2026-02-12','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',21.00,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(288,'0077','CIV','2026-02-12','102030101','Customer debit for Product Invoice#0077',16.50,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(289,'0077','CIV','2026-02-12','10107','Inventory Credit for Product Invoice#0077',0.00,16.50,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(290,'0077','CIV','2026-02-12','102030101','Customer Credit for Product Invoice#0077',0.00,16.50,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(291,'Sale0077','Sales Products','2026-02-12','303','Sale Income For cus-0002-Mohammed Helal',0.00,16.50,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(292,'Sale0078','Sales Products','2026-02-12','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.00,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(293,'0078','CIV','2026-02-12','102030101','Customer debit for Product Invoice#0078',5.50,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(294,'0078','CIV','2026-02-12','10107','Inventory Credit for Product Invoice#0078',0.00,5.50,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(295,'0078','CIV','2026-02-12','102030101','Customer Credit for Product Invoice#0078',0.00,5.50,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(296,'Sale0078','Sales Products','2026-02-12','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.50,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(297,'Sale0079','Sales Products','2026-02-12','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',5.90,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(298,'0079','CIV','2026-02-12','102030101','Customer debit for Product Invoice#0079',4.70,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(299,'0079','CIV','2026-02-12','10107','Inventory Credit for Product Invoice#0079',0.00,4.70,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(300,'0079','CIV','2026-02-12','102030101','Customer Credit for Product Invoice#0079',0.00,4.70,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(301,'Sale0079','Sales Products','2026-02-12','303','Sale Income For cus-0002-Mohammed Helal',0.00,4.70,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(302,'Sale0080','Sales Products','2026-02-12','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',14.00,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(303,'0080','CIV','2026-02-12','102030101','Customer debit for Product Invoice#0080',11.00,0.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(304,'0080','CIV','2026-02-12','10107','Inventory Credit for Product Invoice#0080',0.00,11.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(305,'0080','CIV','2026-02-12','102030101','Customer Credit for Product Invoice#0080',0.00,11.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(306,'Sale0080','Sales Products','2026-02-12','303','Sale Income For cus-0002-Mohammed Helal',0.00,11.00,0,'1','1','2026-02-12 00:00:00',NULL,NULL,'1'),(307,'Sale0081','Sales Products','2026-02-13','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',19.90,0.00,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(308,'0081','CIV','2026-02-13','102030101','Customer debit for Product Invoice#0081',15.85,0.00,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(309,'0081','CIV','2026-02-13','10107','Inventory Credit for Product Invoice#0081',0.00,15.85,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(310,'0081','CIV','2026-02-13','102030101','Customer Credit for Product Invoice#0081',0.00,15.85,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(311,'Sale0081','Sales Products','2026-02-13','303','Sale Income For cus-0002-Mohammed Helal',0.00,15.85,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(312,'Sale0082','Sales Products','2026-02-13','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',29.48,0.00,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(313,'0082','CIV','2026-02-13','102030101','Customer debit for Product Invoice#0082',23.48,0.00,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(314,'0082','CIV','2026-02-13','10107','Inventory Credit for Product Invoice#0082',0.00,23.48,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(315,'0082','CIV','2026-02-13','102030101','Customer Credit for Product Invoice#0082',0.00,23.48,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(316,'Sale0082','Sales Products','2026-02-13','303','Sale Income For cus-0002-Mohammed Helal',0.00,23.48,0,'1','1','2026-02-13 00:00:00',NULL,NULL,'1'),(317,'Sale0085','Sales Products','2026-02-14','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',14.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(318,'0085','CIV','2026-02-14','102030101','Customer debit for Product Invoice#0085',11.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(319,'0085','CIV','2026-02-14','10107','Inventory Credit for Product Invoice#0085',0.00,11.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(320,'0085','CIV','2026-02-14','102030101','Customer Credit for Product Invoice#0085',0.00,11.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(321,'Sale0085','Sales Products','2026-02-14','303','Sale Income For cus-0002-Mohammed Helal',0.00,11.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(322,'Sale0086','Sales Products','2026-02-14','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',5.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(323,'0086','CIV','2026-02-14','102030101','Customer debit for Product Invoice#0086',4.10,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(324,'0086','CIV','2026-02-14','10107','Inventory Credit for Product Invoice#0086',0.00,4.10,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(325,'0086','CIV','2026-02-14','102030101','Customer Credit for Product Invoice#0086',0.00,4.10,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(326,'Sale0086','Sales Products','2026-02-14','303','Sale Income For cus-0002-Mohammed Helal',0.00,4.10,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(327,'Sale0088','Sales Products','2026-02-14','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',38.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(328,'0088','CIV','2026-02-14','102030101','Customer debit for Product Invoice#0088',30.05,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(329,'0088','CIV','2026-02-14','10107','Inventory Credit for Product Invoice#0088',0.00,30.05,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(330,'0088','CIV','2026-02-14','102030101','Customer Credit for Product Invoice#0088',0.00,30.05,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(331,'Sale0088','Sales Products','2026-02-14','303','Sale Income For cus-0002-Mohammed Helal',0.00,30.05,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(332,'Sale0089','Sales Products','2026-02-14','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',81.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(333,'0089','CIV','2026-02-14','102030101','Customer debit for Product Invoice#0089',64.20,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(334,'0089','CIV','2026-02-14','10107','Inventory Credit for Product Invoice#0089',0.00,64.20,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(335,'0089','CIV','2026-02-14','102030101','Customer Credit for Product Invoice#0089',0.00,64.20,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(336,'Sale0089','Sales Products','2026-02-14','303','Sale Income For cus-0002-Mohammed Helal',0.00,64.20,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(337,'Sale0090','Sales Products','2026-02-14','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',21.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(338,'0090','CIV','2026-02-14','102030101','Customer debit for Product Invoice#0090',16.50,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(339,'0090','CIV','2026-02-14','10107','Inventory Credit for Product Invoice#0090',0.00,16.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(340,'0090','CIV','2026-02-14','102030101','Customer Credit for Product Invoice#0090',0.00,16.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(341,'Sale0090','Sales Products','2026-02-14','303','Sale Income For cus-0002-Mohammed Helal',0.00,16.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(342,'Sale0091','Sales Products','2026-02-14','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',35.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(343,'0091','CIV','2026-02-14','102030101','Customer debit for Product Invoice#0091',27.50,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(344,'0091','CIV','2026-02-14','10107','Inventory Credit for Product Invoice#0091',0.00,27.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(345,'0091','CIV','2026-02-14','102030101','Customer Credit for Product Invoice#0091',0.00,27.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(346,'Sale0091','Sales Products','2026-02-14','303','Sale Income For cus-0002-Mohammed Helal',0.00,27.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(347,'Sale0092','Sales Products','2026-02-14','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(348,'0092','CIV','2026-02-14','102030101','Customer debit for Product Invoice#0092',5.50,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(349,'0092','CIV','2026-02-14','10107','Inventory Credit for Product Invoice#0092',0.00,5.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(350,'0092','CIV','2026-02-14','102030101','Customer Credit for Product Invoice#0092',0.00,5.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(351,'Sale0092','Sales Products','2026-02-14','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.50,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(352,'Sale0093','Sales Products','2026-02-14','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.00,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(353,'0093','CIV','2026-02-14','102030101','Customer debit for Product Invoice#0093',1.70,0.00,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(354,'0093','CIV','2026-02-14','10107','Inventory Credit for Product Invoice#0093',0.00,1.70,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(355,'0093','CIV','2026-02-14','102030101','Customer Credit for Product Invoice#0093',0.00,1.70,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(356,'Sale0093','Sales Products','2026-02-14','303','Sale Income For cus-0002-Mohammed Helal',0.00,1.70,0,'1','1','2026-02-14 00:00:00',NULL,NULL,'1'),(357,'Sale0094','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',19.00,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(358,'0094','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0094',15.40,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(359,'0094','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0094',0.00,15.40,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(360,'0094','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0094',0.00,15.40,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(361,'Sale0094','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,15.40,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(362,'Sale0096','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',47.97,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(363,'0096','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0096',38.22,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(364,'0096','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0096',0.00,38.22,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(365,'0096','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0096',0.00,38.22,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(366,'Sale0096','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,38.22,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(367,'Sale0097','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',5.90,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(368,'0097','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0097',4.70,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(369,'0097','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0097',0.00,4.70,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(370,'0097','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0097',0.00,4.70,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(371,'Sale0097','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,4.70,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(372,'Sale0098','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',22.14,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(373,'0098','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0098',17.64,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(374,'0098','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0098',0.00,17.64,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(375,'0098','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0098',0.00,17.64,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(376,'Sale0098','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,17.64,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(377,'Sale0099','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',35.42,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(378,'0099','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0099',28.22,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(379,'0099','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0099',0.00,28.22,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(380,'0099','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0099',0.00,28.22,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(381,'Sale0099','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,28.22,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(382,'Sale0100','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.38,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(383,'0100','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0100',5.88,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(384,'0100','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0100',0.00,5.88,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(385,'0100','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0100',0.00,5.88,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(386,'Sale0100','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.88,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(387,'Sale0101','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',7.38,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(388,'0101','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0101',5.88,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(389,'0101','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0101',0.00,5.88,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(390,'0101','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0101',0.00,5.88,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(391,'Sale0101','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,5.88,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(392,'Sale0102','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.43,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(393,'0102','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0102',3.53,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(394,'0102','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0102',0.00,3.53,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(395,'0102','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0102',0.00,3.53,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(396,'Sale0102','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.53,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(397,'0103','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0103',22.15,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(398,'0103','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0103',0.00,22.15,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(399,'0103','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0103',0.00,22.15,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(400,'Sale0103','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,22.15,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(401,'Sale0104','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',13.00,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(402,'0104','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0104',10.30,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(403,'0104','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0104',0.00,10.30,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(404,'0104','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0104',0.00,10.30,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(405,'Sale0104','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,10.30,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(406,'Sale0105','Sales Products','2026-02-15','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.43,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(407,'0105','CIV','2026-02-15','102030101','Customer debit for Product Invoice#0105',3.53,0.00,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(408,'0105','CIV','2026-02-15','10107','Inventory Credit for Product Invoice#0105',0.00,3.53,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(409,'0105','CIV','2026-02-15','102030101','Customer Credit for Product Invoice#0105',0.00,3.53,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(410,'Sale0105','Sales Products','2026-02-15','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.53,0,'1','1','2026-02-15 00:00:00',NULL,NULL,'1'),(411,'Sale0107','Sales Products','2026-02-17','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',5.92,0.00,0,'1','1','2026-02-17 00:00:00',NULL,NULL,'1'),(412,'0107','CIV','2026-02-17','102030101','Customer debit for Product Invoice#0107',4.72,0.00,0,'1','1','2026-02-17 00:00:00',NULL,NULL,'1'),(413,'0107','CIV','2026-02-17','10107','Inventory Credit for Product Invoice#0107',0.00,4.72,0,'1','1','2026-02-17 00:00:00',NULL,NULL,'1'),(414,'0107','CIV','2026-02-17','102030101','Customer Credit for Product Invoice#0107',0.00,4.72,0,'1','1','2026-02-17 00:00:00',NULL,NULL,'1'),(415,'Sale0107','Sales Products','2026-02-17','303','Sale Income For cus-0002-Mohammed Helal',0.00,4.72,0,'1','1','2026-02-17 00:00:00',NULL,NULL,'1'),(416,'Sale0111','Sales Products','2026-02-18','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.43,0.00,0,'1','1','2026-02-18 00:00:00',NULL,NULL,'1'),(417,'0111','CIV','2026-02-18','102030101','Customer debit for Product Invoice#0111',3.53,0.00,0,'1','1','2026-02-18 00:00:00',NULL,NULL,'1'),(418,'0111','CIV','2026-02-18','10107','Inventory Credit for Product Invoice#0111',0.00,3.53,0,'1','1','2026-02-18 00:00:00',NULL,NULL,'1'),(419,'0111','CIV','2026-02-18','102030101','Customer Credit for Product Invoice#0111',0.00,3.53,0,'1','1','2026-02-18 00:00:00',NULL,NULL,'1'),(420,'Sale0111','Sales Products','2026-02-18','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.53,0,'1','1','2026-02-18 00:00:00',NULL,NULL,'1'),(421,'Sale0112','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(422,'0112','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0112',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(423,'0112','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0112',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(424,'0112','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0112',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(425,'Sale0112','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(426,'Sale0115','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(427,'0115','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0115',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(428,'0115','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0115',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(429,'0115','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0115',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(430,'Sale0115','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(431,'Sale0118','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.43,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(432,'0118','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0118',3.53,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(433,'0118','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0118',0.00,3.53,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(434,'0118','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0118',0.00,3.53,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(435,'Sale0118','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.53,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(436,'Sale0120','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(437,'0120','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0120',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(438,'0120','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0120',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(439,'0120','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0120',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(440,'Sale0120','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(441,'Sale0121','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(442,'0121','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0121',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(443,'0121','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0121',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(444,'0121','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0121',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(445,'Sale0121','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(446,'Sale0122','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(447,'0122','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0122',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(448,'0122','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0122',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(449,'0122','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0122',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(450,'Sale0122','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(451,'Sale0123','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',4.43,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(452,'0123','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0123',3.53,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(453,'0123','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0123',0.00,3.53,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(454,'0123','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0123',0.00,3.53,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(455,'Sale0123','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,3.53,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(456,'Sale0124','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(457,'0124','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0124',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(458,'0124','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0124',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(459,'0124','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0124',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(460,'Sale0124','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(461,'Sale0125','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(462,'0125','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0125',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(463,'0125','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0125',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(464,'0125','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0125',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(465,'Sale0125','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(466,'Sale0126','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(467,'0126','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0126',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(468,'0126','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0126',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(469,'0126','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0126',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(470,'Sale0126','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(471,'Sale0127','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(472,'0127','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0127',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(473,'0127','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0127',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(474,'0127','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0127',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(475,'Sale0127','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(476,'Sale0128','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(477,'0128','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0128',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(478,'0128','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0128',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(479,'0128','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0128',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(480,'Sale0128','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(481,'Sale0129','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(482,'0129','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0129',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(483,'0129','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0129',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(484,'0129','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0129',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(485,'Sale0129','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(486,'Sale0130','Sales Products','2026-02-19','1020101','Sale Income For Online paymentcus-0002-Mohammed Helal',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(487,'0130','CIV','2026-02-19','102030101','Customer debit for Product Invoice#0130',2.35,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(488,'0130','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0130',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(489,'0130','CIV','2026-02-19','102030101','Customer Credit for Product Invoice#0130',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(490,'Sale0130','Sales Products','2026-02-19','303','Sale Income For cus-0002-Mohammed Helal',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(491,'Sale0131','Sales Products','2026-02-19','1020101','Sale Income For Online payment-',5.90,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(492,'0131','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0131',0.00,4.70,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(493,'Sale0131','Sales Products','2026-02-19','303','Sale Income For -',0.00,4.70,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(494,'Sale0132','Sales Products','2026-02-19','1020101','Sale Income For Online payment-',2.95,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(495,'0132','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0132',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(496,'Sale0132','Sales Products','2026-02-19','303','Sale Income For -',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(497,'Sale0133','Sales Products','2026-02-19','1020101','Sale Income For Online payment-',1.00,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(498,'0133','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0133',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(499,'Sale0133','Sales Products','2026-02-19','303','Sale Income For -',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(500,'Sale0134','Sales Products','2026-02-19','1020101','Sale Income For Online payment-',1.00,0.00,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(501,'0134','CIV','2026-02-19','10107','Inventory Credit for Product Invoice#0134',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(502,'Sale0134','Sales Products','2026-02-19','303','Sale Income For -',0.00,2.35,0,'1','1','2026-02-19 00:00:00',NULL,NULL,'1'),(503,'Sale0135','Sales Products','2026-02-20','1020101','Sale Income For Online payment-',2.00,0.00,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(504,'0135','CIV','2026-02-20','10107','Inventory Credit for Product Invoice#0135',0.00,4.70,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(505,'Sale0135','Sales Products','2026-02-20','303','Sale Income For -',0.00,4.70,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(506,'Sale0136','Sales Products','2026-02-20','1020101','Sale Income For Online payment-',4.43,0.00,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(507,'0136','CIV','2026-02-20','10107','Inventory Credit for Product Invoice#0136',0.00,3.53,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(508,'Sale0136','Sales Products','2026-02-20','303','Sale Income For -',0.00,3.53,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(509,'Sale0137','Sales Products','2026-02-20','1020101','Sale Income For Online payment-',2.95,0.00,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(510,'0137','CIV','2026-02-20','10107','Inventory Credit for Product Invoice#0137',0.00,2.35,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(511,'Sale0137','Sales Products','2026-02-20','303','Sale Income For -',0.00,2.35,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(512,'Sale0138','Sales Products','2026-02-20','1020101','Sale Income For Online payment-',2.95,0.00,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(513,'0138','CIV','2026-02-20','10107','Inventory Credit for Product Invoice#0138',0.00,2.35,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(514,'Sale0138','Sales Products','2026-02-20','303','Sale Income For -',0.00,2.35,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(515,'Sale0141','Sales Products','2026-02-20','1020101','Sale Income For Online payment-',2.00,0.00,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(516,'0141','CIV','2026-02-20','10107','Inventory Credit for Product Invoice#0141',0.00,3.53,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(517,'Sale0141','Sales Products','2026-02-20','303','Sale Income For -',0.00,3.53,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(518,'Sale0139','Sales Products','2026-02-20','1020101','Sale Income For Online payment-',2.95,0.00,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(519,'0139','CIV','2026-02-20','10107','Inventory Credit for Product Invoice#0139',0.00,2.35,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(520,'Sale0139','Sales Products','2026-02-20','303','Sale Income For -',0.00,2.35,0,'1','1','2026-02-20 00:00:00',NULL,NULL,'1'),(521,'Sale0144','Sales Products','2026-02-21','1020101','Sale Income For Online payment-',25.09,0.00,0,'1','1','2026-02-21 00:00:00',NULL,NULL,'1'),(522,'0144','CIV','2026-02-21','10107','Inventory Credit for Product Invoice#0144',0.00,19.99,0,'1','1','2026-02-21 00:00:00',NULL,NULL,'1'),(523,'Sale0144','Sales Products','2026-02-21','303','Sale Income For -',0.00,19.99,0,'1','1','2026-02-21 00:00:00',NULL,NULL,'1'),(524,'Sale0146','Sales Products','2026-02-26','1020101','Sale Income For Online payment-',14.02,0.00,0,'1','1','2026-02-26 00:00:00',NULL,NULL,'1'),(525,'0146','CIV','2026-02-26','10107','Inventory Credit for Product Invoice#0146',0.00,11.17,0,'1','1','2026-02-26 00:00:00',NULL,NULL,'1'),(526,'Sale0146','Sales Products','2026-02-26','303','Sale Income For -',0.00,11.17,0,'1','1','2026-02-26 00:00:00',NULL,NULL,'1');
/*!40000 ALTER TABLE `acc_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accesslog`
--

DROP TABLE IF EXISTS `accesslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accesslog` (
  `sl_no` bigint NOT NULL AUTO_INCREMENT,
  `action_page` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `action_done` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `remarks` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `user_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `entry_date` datetime DEFAULT NULL,
  PRIMARY KEY (`sl_no`)
) ENGINE=InnoDB AUTO_INCREMENT=1301 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accesslog`
--

LOCK TABLES `accesslog` WRITE;
/*!40000 ALTER TABLE `accesslog` DISABLE KEYS */;
INSERT INTO `accesslog` VALUES (1,'Kitchen List','Delete Data','Kitchen Deleted','Kanak Cafe','2026-01-07 16:35:42'),(2,'Kitchen List','Delete Data','Kitchen Deleted','Kanak Cafe','2026-01-07 16:35:45'),(3,'City List','Delete Data','City Deleted','Maria Kitchen','2026-01-07 17:12:39'),(4,'City List','Delete Data','City Deleted','Maria Kitchen','2026-01-07 17:12:43'),(5,'City List','Delete Data','City Deleted','Maria Kitchen','2026-01-07 17:12:49'),(6,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-02 19:30:12'),(7,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-02 19:32:22'),(8,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-02 19:34:04'),(9,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-02 19:35:07'),(10,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-02 19:36:06'),(11,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-02 19:37:42'),(12,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-02 19:38:48'),(13,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-02 19:39:13'),(14,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-02 19:47:31'),(15,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:15:30'),(16,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:15:38'),(17,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:15:40'),(18,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:15:43'),(19,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:17:35'),(20,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:23:41'),(21,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:23:47'),(22,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:23:52'),(23,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:23:54'),(24,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:23:57'),(25,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:29:46'),(26,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:29:52'),(27,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:29:56'),(28,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:00'),(29,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:03'),(30,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:07'),(31,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:10'),(32,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:13'),(33,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:17'),(34,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:20'),(35,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:23'),(36,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:29'),(37,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:33'),(38,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:37'),(39,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:40'),(40,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:43'),(41,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:46'),(42,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:50'),(43,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:30:59'),(44,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:04'),(45,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:08'),(46,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:12'),(47,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:16'),(48,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:20'),(49,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:26'),(50,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:29'),(51,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:33'),(52,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:36'),(53,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:40'),(54,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:44'),(55,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:48'),(56,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:52'),(57,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:31:59'),(58,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:05'),(59,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:10'),(60,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:14'),(61,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:17'),(62,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:20'),(63,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:23'),(64,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:27'),(65,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:30'),(66,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:33'),(67,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:36'),(68,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:39'),(69,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:43'),(70,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:46'),(71,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:50'),(72,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:53'),(73,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:56'),(74,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:32:58'),(75,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:33:02'),(76,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:33:05'),(77,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:33:08'),(78,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:33:12'),(79,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:33:15'),(80,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:33:19'),(81,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:33:22'),(82,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 11:33:26'),(83,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:33:38'),(84,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:33:41'),(85,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:33:44'),(86,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:33:47'),(87,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:33:50'),(88,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:33:53'),(89,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:33:56'),(90,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:33:59'),(91,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:02'),(92,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:06'),(93,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:09'),(94,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:13'),(95,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:17'),(96,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:20'),(97,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:23'),(98,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:26'),(99,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:29'),(100,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:32'),(101,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:34:36'),(102,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:42:50'),(103,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:42:53'),(104,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:42:57'),(105,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:43:00'),(106,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 11:43:05'),(107,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:27'),(108,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:31'),(109,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:34'),(110,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:37'),(111,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:40'),(112,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:43'),(113,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:47'),(114,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:53'),(115,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:52:56'),(116,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:53:01'),(117,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:53:07'),(118,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:53:10'),(119,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:53:14'),(120,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 12:53:17'),(121,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:24'),(122,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:28'),(123,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:31'),(124,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:34'),(125,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:37'),(126,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:40'),(127,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:43'),(128,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:46'),(129,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:49'),(130,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:52'),(131,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:55'),(132,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:32:58'),(133,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:33:02'),(134,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:33:07'),(135,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:33:10'),(136,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:33:16'),(137,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:33:19'),(138,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:33:22'),(139,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 16:33:26'),(140,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:43:43'),(141,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:43:47'),(142,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:43:50'),(143,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:43:54'),(144,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:43:56'),(145,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:00'),(146,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:03'),(147,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:07'),(148,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:10'),(149,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:13'),(150,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:15'),(151,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:18'),(152,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:21'),(153,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:24'),(154,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:27'),(155,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:30'),(156,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:34'),(157,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:36'),(158,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:44:39'),(159,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:47:25'),(160,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:47:46'),(161,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:47:49'),(162,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:47:52'),(163,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:47:55'),(164,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:47:58'),(165,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:01'),(166,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:04'),(167,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:07'),(168,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:10'),(169,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:13'),(170,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:17'),(171,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:23'),(172,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:27'),(173,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:30'),(174,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:33'),(175,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:37'),(176,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:40'),(177,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:43'),(178,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:46'),(179,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:49'),(180,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:52'),(181,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:55'),(182,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:48:59'),(183,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:49:04'),(184,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:49:07'),(185,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:49:16'),(186,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:49:19'),(187,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:49:22'),(188,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:49:25'),(189,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-03 16:49:28'),(190,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:12:57'),(191,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:01'),(192,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:05'),(193,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:08'),(194,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:11'),(195,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:14'),(196,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:18'),(197,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:27'),(198,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:30'),(199,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:33'),(200,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:36'),(201,'Category List','Delete Data','Category Deleted','Maria Kitchen','2026-02-03 17:13:40'),(202,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-03 17:15:26'),(203,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-03 17:15:57'),(204,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-03 17:16:53'),(205,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-03 17:17:31'),(206,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-03 17:19:17'),(207,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:21:48'),(208,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:21:52'),(209,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:21:55'),(210,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:21:58'),(211,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:01'),(212,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:05'),(213,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:08'),(214,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:11'),(215,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:14'),(216,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:18'),(217,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:22'),(218,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:25'),(219,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:28'),(220,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:31'),(221,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:34'),(222,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:37'),(223,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:40'),(224,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:44'),(225,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:47'),(226,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:51'),(227,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:53'),(228,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:57'),(229,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:22:59'),(230,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:02'),(231,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:05'),(232,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:08'),(233,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:11'),(234,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:15'),(235,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:18'),(236,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:22'),(237,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:25'),(238,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:29'),(239,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:32'),(240,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:35'),(241,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:38'),(242,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:42'),(243,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:46'),(244,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:50'),(245,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:53'),(246,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:56'),(247,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:23:59'),(248,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:02'),(249,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:06'),(250,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:09'),(251,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:12'),(252,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:16'),(253,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:19'),(254,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:23'),(255,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:27'),(256,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:30'),(257,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:34'),(258,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:38'),(259,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:41'),(260,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:45'),(261,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:48'),(262,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:51'),(263,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:24:57'),(264,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:25:01'),(265,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:25:05'),(266,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:25:08'),(267,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:25:11'),(268,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:26:55'),(269,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:03'),(270,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:06'),(271,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:10'),(272,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:13'),(273,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:17'),(274,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:21'),(275,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:24'),(276,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:28'),(277,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:31'),(278,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:34'),(279,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:37'),(280,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:40'),(281,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:43'),(282,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:46'),(283,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:49'),(284,'Kitchen List','Delete Data','Kitchen Deleted','Maria Kitchen','2026-02-03 17:27:52'),(285,'Kitchen List','Insert Data','New Kitchen Created','Maria Kitchen','2026-02-03 17:34:29'),(286,'Kitchen List','Insert Data','New Kitchen Created','Maria Kitchen','2026-02-03 17:34:51'),(287,'Kitchen List','Insert Data','New Kitchen Created','Maria Kitchen','2026-02-03 17:35:02'),(288,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 17:43:54'),(289,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 17:45:29'),(290,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 17:47:11'),(291,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 17:47:48'),(292,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 17:50:36'),(293,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 17:53:34'),(294,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 17:55:07'),(295,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:02:25'),(296,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:04:20'),(297,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:06:10'),(298,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:07:44'),(299,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:10:50'),(300,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:16:46'),(301,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:18:25'),(302,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:26:27'),(303,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:27:41'),(304,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:29:09'),(305,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:30:33'),(306,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:32:06'),(307,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:33:34'),(308,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:35:09'),(309,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:37:28'),(310,'Kitchen List','Insert Data','New Kitchen Created','Maria Kitchen','2026-02-03 18:53:01'),(311,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 18:58:57'),(312,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:03:16'),(313,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:04:07'),(314,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:04:46'),(315,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:05:18'),(316,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:06:07'),(317,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:06:52'),(318,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:08:13'),(319,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:08:42'),(320,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:09:54'),(321,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:10:27'),(322,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-03 19:11:05'),(323,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:13:12'),(324,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:14:12'),(325,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:14:53'),(326,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:15:26'),(327,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:16:21'),(328,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:17:12'),(329,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:18:21'),(330,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:18:58'),(331,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:19:33'),(332,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:20:07'),(333,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:21:10'),(334,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-03 19:21:52'),(335,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:24:02'),(336,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:27:10'),(337,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:31:48'),(338,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:32:06'),(339,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:32:26'),(340,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:32:44'),(341,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:33:08'),(342,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:33:27'),(343,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:33:43'),(344,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:34:03'),(345,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:34:21'),(346,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:41:20'),(347,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:41:45'),(348,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:42:10'),(349,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:42:24'),(350,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:42:51'),(351,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:43:06'),(352,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:43:29'),(353,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:43:43'),(354,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:44:06'),(355,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:44:22'),(356,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:44:37'),(357,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:44:49'),(358,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:45:11'),(359,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:45:24'),(360,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:45:44'),(361,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:45:55'),(362,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:46:07'),(363,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:46:20'),(364,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:46:32'),(365,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-03 19:46:47'),(366,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:47:24'),(367,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:47:39'),(368,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:49:52'),(369,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:50:54'),(370,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-03 19:51:14'),(371,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-03 23:21:13'),(372,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 00:39:51'),(373,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-04 00:40:54'),(374,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 01:52:18'),(375,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 02:20:29'),(376,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-04 02:23:18'),(377,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 02:49:04'),(378,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-04 02:49:25'),(379,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 11:44:54'),(380,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 11:45:26'),(381,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 11:45:42'),(382,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 11:45:58'),(383,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:01:43'),(384,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:02:07'),(385,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:02:39'),(386,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:03:10'),(387,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:03:44'),(388,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:03:57'),(389,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:04:22'),(390,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:04:50'),(391,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:05:18'),(392,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:06:28'),(393,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 12:06:50'),(394,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-04 12:28:43'),(395,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-04 12:29:47'),(396,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-04 12:30:32'),(397,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-04 12:31:33'),(398,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-04 12:33:08'),(399,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-04 12:34:02'),(400,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 12:35:09'),(401,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 12:35:11'),(402,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 12:37:09'),(403,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 13:11:29'),(404,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 13:22:17'),(405,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:29:12'),(406,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:29:19'),(407,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 13:32:23'),(408,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:33:23'),(409,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:33:36'),(410,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:33:42'),(411,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:38:39'),(412,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 13:41:19'),(413,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:42:03'),(414,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 13:45:17'),(415,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:48:55'),(416,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:49:39'),(417,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 13:53:29'),(418,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 13:55:53'),(419,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 13:57:41'),(420,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:59:05'),(421,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 13:59:46'),(422,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 14:00:31'),(423,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 14:01:02'),(424,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:07:40'),(425,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:11:19'),(426,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:11:32'),(427,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:11:57'),(428,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:12:13'),(429,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-04 14:12:31'),(430,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-04 14:12:45'),(431,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:13:32'),(432,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:14:00'),(433,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:14:17'),(434,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:15:22'),(435,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:15:53'),(436,'Varient List','Delete Data','Varient Deleted','Maria Kitchen','2026-02-04 14:16:55'),(437,'Varient List','Delete Data','Varient Deleted','Maria Kitchen','2026-02-04 14:17:01'),(438,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-04 14:18:27'),(439,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:19:00'),(440,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-04 14:19:43'),(441,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:20:23'),(442,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:21:34'),(443,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:22:17'),(444,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:22:49'),(445,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:23:18'),(446,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:23:35'),(447,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:24:31'),(448,'Varient List','Delete Data','Varient Deleted','Maria Kitchen','2026-02-04 14:27:43'),(449,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-04 14:28:10'),(450,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:29:01'),(451,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:29:26'),(452,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-04 14:30:08'),(453,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-04 14:35:30'),(454,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-04 14:37:14'),(455,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-04 14:37:42'),(456,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 14:40:31'),(457,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 15:34:14'),(458,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 15:39:27'),(459,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 15:52:59'),(460,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 15:56:44'),(461,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 15:58:28'),(462,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 16:03:42'),(463,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 16:03:59'),(464,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 18:06:39'),(465,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-04 18:10:06'),(466,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-04 18:10:39'),(467,'Currency List','Delete Data','Currency Deleted','Maria Kitchen','2026-02-04 18:12:27'),(468,'Currency List','Delete Data','Currency Deleted','Maria Kitchen','2026-02-04 18:12:35'),(469,'Currency List','Delete Data','Currency Deleted','Maria Kitchen','2026-02-04 18:12:40'),(470,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 14:07:00'),(471,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-04 14:07:32'),(472,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 14:09:03'),(473,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-04 14:09:16'),(474,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 18:00:50'),(475,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 19:19:44'),(476,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-04 19:20:14'),(477,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-04 19:53:00'),(478,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-04 19:53:08'),(479,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-05 06:32:09'),(480,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-05 06:37:19'),(481,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-05 06:45:31'),(482,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-05 06:45:51'),(483,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-05 07:06:40'),(484,'Varient List','Delete Data','Varient Deleted','Maria Kitchen','2026-02-05 07:07:07'),(485,'Varient List','Delete Data','Varient Deleted','Maria Kitchen','2026-02-05 07:07:55'),(486,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 13:13:53'),(487,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 13:14:02'),(488,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 13:18:10'),(489,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 13:18:43'),(490,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 13:18:59'),(491,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 13:23:31'),(492,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 15:08:03'),(493,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 15:08:18'),(494,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 17:37:01'),(495,'Pending Order','Insert Data','Pending Order is Update','Maria Kitchen','2026-02-05 17:38:03'),(496,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 17:38:30'),(497,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 18:38:21'),(498,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 18:38:40'),(499,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 18:57:03'),(500,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 18:57:26'),(501,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 20:08:51'),(502,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 20:08:58'),(503,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 20:15:09'),(504,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 20:15:54'),(505,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-05 20:44:00'),(506,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-05 20:45:03'),(507,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-06 08:04:50'),(508,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-06 08:05:07'),(509,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-06 08:05:11'),(510,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 05:14:25'),(511,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 05:16:19'),(512,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 05:20:55'),(513,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 05:24:36'),(514,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 05:28:36'),(515,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 06:29:37'),(516,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 06:30:14'),(517,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 06:31:45'),(518,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 06:41:09'),(519,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 06:42:28'),(520,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 06:43:01'),(521,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 06:43:39'),(522,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 07:15:01'),(523,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 07:15:46'),(524,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 07:16:25'),(525,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 07:17:11'),(526,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 07:19:02'),(527,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 07:20:26'),(528,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:17:38'),(529,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:18:10'),(530,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:19:03'),(531,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:21:29'),(532,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:22:21'),(533,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:22:59'),(534,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:24:54'),(535,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:25:49'),(536,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:27:22'),(537,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:29:19'),(538,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:29:53'),(539,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:34:33'),(540,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:35:31'),(541,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:37:10'),(542,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:38:08'),(543,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:40:11'),(544,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:40:26'),(545,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:42:50'),(546,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:43:20'),(547,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:45:37'),(548,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:46:31'),(549,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:47:27'),(550,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:48:05'),(551,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:48:28'),(552,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:50:20'),(553,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:52:32'),(554,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 09:54:00'),(555,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:44:06'),(556,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:44:27'),(557,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:45:12'),(558,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:45:32'),(559,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:46:22'),(560,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:46:47'),(561,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:48:34'),(562,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:49:08'),(563,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:50:07'),(564,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 10:51:08'),(565,'reservation List','Delete Data','reservation Deleted','Maria Kitchen','2026-02-07 11:24:58'),(566,'Reservation unavailablity','Insert Data','New Reservation unavailablity Created','Maria Kitchen','2026-02-07 11:25:48'),(567,'Reservation unavailablity','Update Data','Reservation unavailablity Updated','Maria Kitchen','2026-02-07 11:27:59'),(568,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 12:45:36'),(569,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 12:45:51'),(570,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 12:50:27'),(571,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 12:50:32'),(572,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 12:50:42'),(573,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 12:50:46'),(574,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 12:51:41'),(575,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 12:53:51'),(576,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 12:53:55'),(577,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 12:57:32'),(578,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 12:57:35'),(579,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 12:58:59'),(580,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 12:59:05'),(581,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 13:01:49'),(582,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 13:01:59'),(583,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 13:03:05'),(584,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 13:03:09'),(585,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 13:03:49'),(586,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 13:03:53'),(587,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 13:08:36'),(588,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 13:08:42'),(589,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 13:18:14'),(590,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 13:18:19'),(591,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 13:31:56'),(592,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 13:32:00'),(593,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 13:37:03'),(594,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 13:37:08'),(595,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 13:39:48'),(596,'Reservation List','Insert Data','New Reservation Created','Maria Kitchen','2026-02-07 13:54:23'),(597,'reservation List','Delete Data','reservation Deleted','Maria Kitchen','2026-02-07 13:54:34'),(598,'Reservation List','Insert Data','New Reservation Created','Maria Kitchen','2026-02-07 13:56:13'),(599,'Reservation List','Update Data','Reservation Updated','Maria Kitchen','2026-02-07 13:56:33'),(600,'reservation List','Delete Data','reservation Deleted','Maria Kitchen','2026-02-07 13:56:39'),(601,'Reservation List','Insert Data','New Reservation Created','Maria Kitchen','2026-02-07 13:57:42'),(602,'Add Add-ons','Insert Data','New Add-ons is Created','Maria Kitchen','2026-02-07 14:05:21'),(603,'Add-ons List','Delete Data','Add-ons Deleted','Maria Kitchen','2026-02-07 14:06:05'),(604,'Food Availablity','Insert Data','New Food Availablity Created','Maria Kitchen','2026-02-07 14:11:23'),(605,'Food Availablity','Update Data','Food Availablity Updated','Maria Kitchen','2026-02-07 14:11:47'),(606,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 14:12:14'),(607,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 14:12:18'),(608,'Food Availablity','Update Data','Food Availablity Updated','Maria Kitchen','2026-02-07 14:12:47'),(609,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 14:12:59'),(610,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 14:13:03'),(611,'Menu type List','Delete Data','Menu type Deleted','Maria Kitchen','2026-02-07 14:14:35'),(612,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 15:55:02'),(613,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 15:56:56'),(614,'Add Add-ons','Insert Data','New Add-ons is Created','Maria Kitchen','2026-02-07 17:57:44'),(615,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-07 18:00:58'),(616,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-07 18:01:14'),(617,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-07 18:01:21'),(618,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-07 18:12:10'),(619,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-07 18:15:33'),(620,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 18:15:54'),(621,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 18:16:33'),(622,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 18:18:24'),(623,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 18:20:01'),(624,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 18:28:19'),(625,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 18:28:46'),(626,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-07 18:35:39'),(627,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 18:36:23'),(628,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 18:37:07'),(629,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 18:42:01'),(630,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-07 18:44:59'),(631,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-07 18:45:23'),(632,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-07 20:51:16'),(633,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-07 20:52:40'),(634,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 20:54:18'),(635,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 20:54:41'),(636,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 20:59:33'),(637,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 21:00:26'),(638,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 21:01:17'),(639,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 21:01:50'),(640,'Food List','Delete Data','Food Deleted','Maria Kitchen','2026-02-07 21:03:01'),(641,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 21:04:44'),(642,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 21:05:13'),(643,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 21:06:10'),(644,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 21:06:34'),(645,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-07 21:12:34'),(646,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-07 21:14:50'),(647,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-07 21:20:03'),(648,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-07 21:25:16'),(649,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-07 21:27:16'),(650,'Menu type List','Update Data','Menu type Updated','Maria Kitchen','2026-02-07 21:29:02'),(651,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-07 21:34:00'),(652,'Menu type List','Update Data','Menu type Updated','Maria Kitchen','2026-02-07 21:34:20'),(653,'Menu type List','Update Data','Menu type Updated','Maria Kitchen','2026-02-07 21:35:30'),(654,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-07 21:40:33'),(655,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-07 21:41:21'),(656,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 21:43:07'),(657,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 21:44:03'),(658,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 21:44:37'),(659,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-07 22:05:05'),(660,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 22:14:13'),(661,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 22:15:36'),(662,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 22:16:55'),(663,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 22:17:38'),(664,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:21:22'),(665,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:22:31'),(666,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:22:53'),(667,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:23:11'),(668,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:33:32'),(669,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 22:34:59'),(670,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:36:35'),(671,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:37:53'),(672,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:38:11'),(673,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:42:54'),(674,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:43:42'),(675,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:44:27'),(676,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:45:55'),(677,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 22:46:32'),(678,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:49:55'),(679,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:50:38'),(680,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:51:18'),(681,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 22:51:39'),(682,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 23:02:08'),(683,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 23:02:49'),(684,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 23:03:13'),(685,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-07 23:11:36'),(686,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-07 23:13:48'),(687,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 23:19:48'),(688,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 23:21:30'),(689,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:26:47'),(690,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:27:27'),(691,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:27:50'),(692,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:28:39'),(693,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:29:00'),(694,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:29:21'),(695,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:29:58'),(696,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:30:20'),(697,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:31:07'),(698,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:31:30'),(699,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 23:38:25'),(700,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-07 23:40:12'),(701,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-07 23:43:05'),(702,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-07 23:45:11'),(703,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 00:00:34'),(704,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 00:01:13'),(705,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:03:24'),(706,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:04:00'),(707,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 00:09:09'),(708,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 00:11:06'),(709,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:12:09'),(710,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:12:52'),(711,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:15:47'),(712,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-08 00:17:33'),(713,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:18:40'),(714,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:19:19'),(715,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:31:36'),(716,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:32:19'),(717,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-08 00:37:23'),(718,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 00:38:40'),(719,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:42:30'),(720,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:42:57'),(721,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:43:36'),(722,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 00:45:08'),(723,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 00:45:22'),(724,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 00:45:43'),(725,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:46:33'),(726,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 00:46:53'),(727,'Bank List','Insert Data','New Bank Created','Maria Kitchen','2026-02-08 01:23:34'),(728,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 01:27:21'),(729,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 01:27:30'),(730,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 01:27:35'),(731,'Token List','Update Data','Token Updated','Maria Kitchen','2026-02-08 02:16:09'),(732,'Update Purchase','Update Data','Item Purchase Updated','Maria Kitchen','2026-02-08 02:18:15'),(733,'Payment Method List','Update Data','Payment Method Updated','Maria Kitchen','2026-02-08 02:59:57'),(734,'Payment Method List','Update Data','Payment Method Updated','Maria Kitchen','2026-02-08 03:00:07'),(735,'Customer Type List','Update Data','Customer Type Updated','Maria Kitchen','2026-02-08 03:03:27'),(736,'Customer Type List','Update Data','Customer Type Updated','Maria Kitchen','2026-02-08 03:04:02'),(737,'Customer Type List','Update Data','Customer Type Updated','Maria Kitchen','2026-02-08 03:04:18'),(738,'Customer Type List','Update Data','Customer Type Updated','Maria Kitchen','2026-02-08 03:04:27'),(739,'Third-party Customer List','Insert Data','New Third-party Customer Created','Maria Kitchen','2026-02-08 03:05:31'),(740,'Third-party Customer List','Insert Data','New Third-party Customer Created','Maria Kitchen','2026-02-08 03:05:54'),(741,'Third-party Customer List','Insert Data','New Third-party Customer Created','Maria Kitchen','2026-02-08 03:06:30'),(742,'Third-party Customer List','Insert Data','New Third-party Customer Created','Maria Kitchen','2026-02-08 03:07:08'),(743,'Third-party Customer List','Insert Data','New Third-party Customer Created','Maria Kitchen','2026-02-08 03:08:11'),(744,'Card Terminal List','Insert Data','New Card Terminal Created','Maria Kitchen','2026-02-08 03:09:35'),(745,'Card Terminal List','Insert Data','New Card Terminal Created','Maria Kitchen','2026-02-08 03:09:58'),(746,'Card Terminal List','Insert Data','New Card Terminal Created','Maria Kitchen','2026-02-08 03:10:21'),(747,'Card Terminal List','Update Data','Card Terminal Updated','Maria Kitchen','2026-02-08 03:10:37'),(748,'Card Terminal List','Update Data','Card Terminal Updated','Maria Kitchen','2026-02-08 03:10:48'),(749,'Card Terminal List','Insert Data','New Card Terminal Created','Maria Kitchen','2026-02-08 03:11:20'),(750,'Card Terminal List','Update Data','Card Terminal Updated','Maria Kitchen','2026-02-08 03:11:30'),(751,'Card Terminal List','Insert Data','New Card Terminal Created','Maria Kitchen','2026-02-08 03:13:13'),(752,'Card Terminal List','Insert Data','New Card Terminal Created','Maria Kitchen','2026-02-08 03:13:49'),(753,'Customer List','Update Data','Customer Updated','Maria Kitchen','2026-02-08 03:15:44'),(754,'Kitchen List','Update Data','Kitchen Updated','Maria Kitchen','2026-02-08 03:17:12'),(755,'Kitchen List','Update Data','Kitchen Updated','Maria Kitchen','2026-02-08 03:17:23'),(756,'Kitchen List','Update Data','Kitchen Updated','Maria Kitchen','2026-02-08 03:17:36'),(757,'Kitchen List','Update Data','Kitchen Updated','Maria Kitchen','2026-02-08 03:17:47'),(758,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 07:26:58'),(759,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 07:27:02'),(760,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 13:30:28'),(761,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 13:30:33'),(762,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 13:38:36'),(763,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 13:38:39'),(764,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 14:53:43'),(765,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 14:53:46'),(766,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 14:54:29'),(767,'Add New Order','Insert Data','Item New Order Created','Projukti Sheba','2026-02-08 15:19:22'),(768,'Order List','Insert Data','Order is Update','Projukti Sheba','2026-02-08 15:19:26'),(769,'Add Customer','Insert Data','Customer is Created','Maria Kitchen','2026-02-08 18:56:47'),(770,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 18:58:07'),(771,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 18:58:44'),(772,'Pending Order','Insert Data','Pending Order is Update','Maria Kitchen','2026-02-08 19:02:15'),(773,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 13:34:51'),(774,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 13:35:10'),(775,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 13:35:35'),(776,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 13:48:15'),(777,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 13:49:35'),(778,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:08:17'),(779,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:08:33'),(780,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:08:52'),(781,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:09:14'),(782,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:09:39'),(783,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:10:12'),(784,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:10:53'),(785,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:11:07'),(786,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-08 14:11:19'),(787,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 15:13:39'),(788,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 15:13:42'),(789,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 15:19:47'),(790,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 15:19:49'),(791,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-08 17:44:27'),(792,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 17:45:10'),(793,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 17:47:33'),(794,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 17:47:48'),(795,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 17:49:17'),(796,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 17:53:29'),(797,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 17:53:58'),(798,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-08 18:02:20'),(799,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 18:03:31'),(800,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 18:03:52'),(801,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 18:04:12'),(802,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 18:12:15'),(803,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 18:16:40'),(804,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 18:28:52'),(805,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 18:32:15'),(806,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 18:33:29'),(807,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 18:34:11'),(808,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 18:35:03'),(809,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-08 18:39:40'),(810,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 18:41:39'),(811,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 18:42:15'),(812,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 18:54:58'),(813,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 18:58:38'),(814,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 19:03:43'),(815,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 19:12:58'),(816,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 19:23:11'),(817,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 19:24:20'),(818,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 19:25:23'),(819,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 19:29:45'),(820,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 19:38:20'),(821,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 19:41:19'),(822,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 19:42:48'),(823,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 19:49:59'),(824,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 19:56:47'),(825,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 19:57:16'),(826,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-08 19:59:55'),(827,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 20:00:33'),(828,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 20:06:45'),(829,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 20:13:02'),(830,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-08 20:14:17'),(831,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-08 20:14:40'),(832,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 22:10:15'),(833,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-08 22:19:06'),(834,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 22:20:20'),(835,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 22:20:48'),(836,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 22:24:59'),(837,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 22:28:27'),(838,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-08 22:32:41'),(839,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 22:47:14'),(840,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-08 22:47:22'),(841,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-08 22:58:07'),(842,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-08 23:01:59'),(843,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-08 23:13:11'),(844,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 23:14:35'),(845,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 23:14:58'),(846,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 23:15:22'),(847,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-08 23:15:40'),(848,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-08 23:17:12'),(849,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:26:41'),(850,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:26:45'),(851,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:26:49'),(852,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:26:53'),(853,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:26:57'),(854,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:01'),(855,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:05'),(856,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:09'),(857,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:13'),(858,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:17'),(859,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:21'),(860,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:25'),(861,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:38'),(862,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:44'),(863,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:49'),(864,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:27:56'),(865,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:28:01'),(866,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:28:07'),(867,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:28:12'),(868,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:28:16'),(869,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:28:21'),(870,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:28:26'),(871,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-08 14:28:31'),(872,'State List','Insert Data','New State Created','Maria Kitchen','2026-02-08 14:29:08'),(873,'State List','Insert Data','New State Created','Maria Kitchen','2026-02-08 14:29:21'),(874,'State List','Insert Data','New State Created','Maria Kitchen','2026-02-08 14:30:14'),(875,'City List','Insert Data','New City Created','Maria Kitchen','2026-02-08 14:31:25'),(876,'State List','Insert Data','New State Created','Maria Kitchen','2026-02-08 14:32:04'),(877,'City List','Insert Data','New City Created','Maria Kitchen','2026-02-08 14:32:27'),(878,'City List','Insert Data','New City Created','Maria Kitchen','2026-02-08 14:32:54'),(879,'City List','Insert Data','New City Created','Maria Kitchen','2026-02-08 14:33:09'),(880,'Token List','Update Data','Token Updated','Maria Kitchen','2026-02-09 00:08:21'),(881,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-09 00:17:53'),(882,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 00:18:40'),(883,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-09 00:20:09'),(884,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-09 00:21:00'),(885,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-09 00:21:48'),(886,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-09 00:22:28'),(887,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-09 00:22:41'),(888,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-09 00:22:52'),(889,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-09 00:24:51'),(890,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 00:25:49'),(891,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-09 00:26:51'),(892,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-09 00:29:25'),(893,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 01:56:41'),(894,'Food Availablity','Update Data','Food Availablity Updated','Maria Kitchen','2026-02-09 07:47:55'),(895,'Food Availablity','Update Data','Food Availablity Updated','Maria Kitchen','2026-02-09 07:48:37'),(896,'Food Availablity','Update Data','Food Availablity Updated','Maria Kitchen','2026-02-09 07:49:28'),(897,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-09 07:50:14'),(898,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-09 14:19:35'),(899,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-09 14:19:44'),(900,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-09 14:20:19'),(901,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-09 14:21:23'),(902,'reservation List','Delete Data','reservation Deleted','Maria Kitchen','2026-02-09 14:28:19'),(903,'Food Availablity','Update Data','Food Availablity Updated','Maria Kitchen','2026-02-09 15:32:12'),(904,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-09 15:33:32'),(905,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-09 15:33:38'),(906,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-09 17:42:27'),(907,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-09 20:04:03'),(908,'Pending Order','Insert Data','Pending Order is Update','Maria Kitchen','2026-02-09 20:05:59'),(909,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-09 20:06:35'),(910,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 21:47:30'),(911,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 21:47:59'),(912,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 21:48:34'),(913,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 21:49:10'),(914,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 21:50:15'),(915,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 21:51:17'),(916,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 22:20:22'),(917,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 22:42:31'),(918,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 22:43:34'),(919,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 22:44:08'),(920,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-09 22:45:35'),(921,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 03:53:31'),(922,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 03:56:20'),(923,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 03:57:25'),(924,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:01:00'),(925,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:04:27'),(926,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:04:28'),(927,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:07:27'),(928,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:08:47'),(929,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:09:47'),(930,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:09:47'),(931,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:10:36'),(932,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:11:10'),(933,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:12:16'),(934,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:12:44'),(935,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:15:30'),(936,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:16:56'),(937,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:19:30'),(938,'Category List','Update Data','Category Updated','Maria Kitchen','2026-02-10 04:20:07'),(939,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:23:03'),(940,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-10 04:23:28'),(941,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:25:09'),(942,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:26:56'),(943,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:29:23'),(944,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:30:11'),(945,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:31:12'),(946,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:32:05'),(947,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-10 04:32:39'),(948,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:33:10'),(949,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:34:13'),(950,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:35:15'),(951,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:36:31'),(952,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:37:20'),(953,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:38:52'),(954,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:39:39'),(955,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:39:50'),(956,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:40:46'),(957,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:41:18'),(958,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:41:58'),(959,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:44:56'),(960,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:46:37'),(961,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:48:15'),(962,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:49:05'),(963,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:49:58'),(964,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:50:03'),(965,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:51:11'),(966,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:52:02'),(967,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:52:46'),(968,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:54:18'),(969,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:55:03'),(970,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:56:39'),(971,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 04:57:53'),(972,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 05:15:45'),(973,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 05:18:38'),(974,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 05:19:41'),(975,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 05:51:17'),(976,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-10 18:40:37'),(977,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-10 18:41:07'),(978,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-10 18:41:59'),(979,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 18:43:39'),(980,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 18:43:59'),(981,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 18:44:21'),(982,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 18:45:17'),(983,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-10 18:45:54'),(984,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-10 18:47:49'),(985,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-11 19:17:23'),(986,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-11 19:18:43'),(987,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-11 19:24:32'),(988,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-11 19:25:13'),(989,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-11 19:31:59'),(990,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-11 19:32:08'),(991,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-11 19:33:19'),(992,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-11 19:33:23'),(993,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-11 23:55:31'),(994,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-11 23:56:46'),(995,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-12 00:02:52'),(996,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-12 00:03:44'),(997,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-11 21:08:05'),(998,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-11 21:09:16'),(999,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-11 21:10:50'),(1000,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-11 21:11:21'),(1001,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-11 21:26:34'),(1002,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-11 21:27:14'),(1003,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:29:59'),(1004,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:30:25'),(1005,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:30:55'),(1006,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:31:25'),(1007,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:31:44'),(1008,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:32:12'),(1009,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:33:05'),(1010,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:34:58'),(1011,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:35:25'),(1012,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:36:10'),(1013,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:37:01'),(1014,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:38:02'),(1015,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:38:29'),(1016,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:38:43'),(1017,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:38:56'),(1018,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:39:13'),(1019,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:39:32'),(1020,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:39:48'),(1021,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:40:03'),(1022,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:40:41'),(1023,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:40:58'),(1024,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:41:13'),(1025,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:41:40'),(1026,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:43:32'),(1027,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:44:00'),(1028,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:44:31'),(1029,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:45:16'),(1030,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:45:30'),(1031,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:45:44'),(1032,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:46:07'),(1033,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:46:21'),(1034,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:46:34'),(1035,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:46:48'),(1036,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:48:02'),(1037,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-11 21:49:31'),(1038,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-11 21:51:02'),(1039,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:52:45'),(1040,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-11 21:54:44'),(1041,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-11 21:57:02'),(1042,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-11 22:03:00'),(1043,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-12 01:17:22'),(1044,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-12 01:17:49'),(1045,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-12 01:51:50'),(1046,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-12 01:52:11'),(1047,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-12 01:53:05'),(1048,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-12 01:53:22'),(1049,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-12 02:29:05'),(1050,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-12 02:31:02'),(1051,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-12 22:40:32'),(1052,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-12 22:40:37'),(1053,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-13 00:32:38'),(1054,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-13 00:33:31'),(1055,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-13 01:25:10'),(1056,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-13 01:25:14'),(1057,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-13 18:13:57'),(1058,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-13 18:14:04'),(1059,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 16:34:11'),(1060,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 16:40:58'),(1061,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 16:41:37'),(1062,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-14 16:42:23'),(1063,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 16:43:42'),(1064,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-14 16:44:13'),(1065,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 16:46:39'),(1066,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 17:38:26'),(1067,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-14 17:39:37'),(1068,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 18:38:20'),(1069,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 18:39:57'),(1070,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 18:54:45'),(1071,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 18:55:50'),(1072,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 18:59:02'),(1073,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:00:45'),(1074,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:07:55'),(1075,'Menu type List','Insert Data','New Menu type Created','Maria Kitchen','2026-02-14 19:08:53'),(1076,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:09:54'),(1077,'Menu type List','Update Data','Menu type Updated','Maria Kitchen','2026-02-14 19:10:15'),(1078,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:17:10'),(1079,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:18:07'),(1080,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:19:19'),(1081,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:22:32'),(1082,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:23:37'),(1083,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:24:41'),(1084,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:31:36'),(1085,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:32:26'),(1086,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:32:42'),(1087,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:34:16'),(1088,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:35:18'),(1089,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:36:20'),(1090,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:36:57'),(1091,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:38:14'),(1092,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:39:11'),(1093,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:41:11'),(1094,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:41:48'),(1095,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:42:41'),(1096,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:47:44'),(1097,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:49:46'),(1098,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 19:55:03'),(1099,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 20:31:07'),(1100,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 20:32:08'),(1101,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 20:43:26'),(1102,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-14 20:45:07'),(1103,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 20:45:51'),(1104,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-14 20:46:33'),(1105,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 20:48:33'),(1106,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 20:50:44'),(1107,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 20:52:50'),(1108,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:20:50'),(1109,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:21:52'),(1110,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:22:25'),(1111,'Varient List','Delete Data','Varient Deleted','Maria Kitchen','2026-02-14 21:23:36'),(1112,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 21:35:40'),(1113,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:36:05'),(1114,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:36:36'),(1115,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:37:29'),(1116,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 21:41:10'),(1117,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 21:42:08'),(1118,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 21:44:01'),(1119,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-14 21:44:44'),(1120,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:46:30'),(1121,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:47:07'),(1122,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:48:04'),(1123,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:48:34'),(1124,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:52:44'),(1125,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:53:05'),(1126,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:53:37'),(1127,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:55:35'),(1128,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:56:05'),(1129,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:56:36'),(1130,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:57:34'),(1131,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:59:37'),(1132,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 21:59:56'),(1133,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 22:00:15'),(1134,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 22:00:32'),(1135,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 22:00:58'),(1136,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 22:01:18'),(1137,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-14 22:06:33'),(1138,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-14 22:18:10'),(1139,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-14 22:28:36'),(1140,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 22:54:17'),(1141,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-14 22:54:46'),(1142,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-14 22:57:07'),(1143,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-14 22:57:32'),(1144,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 00:14:31'),(1145,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 00:14:50'),(1146,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 00:15:23'),(1147,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 00:15:34'),(1148,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:35:21'),(1149,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:35:42'),(1150,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 00:36:30'),(1151,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 00:37:00'),(1152,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:42:24'),(1153,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:42:46'),(1154,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:44:59'),(1155,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:45:21'),(1156,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:46:05'),(1157,'Varient List','Delete Data','Varient Deleted','Maria Kitchen','2026-02-15 00:48:15'),(1158,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:49:50'),(1159,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:50:21'),(1160,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:52:42'),(1161,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:54:07'),(1162,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:55:56'),(1163,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:56:28'),(1164,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:56:57'),(1165,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 00:57:20'),(1166,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:00:04'),(1167,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:00:31'),(1168,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:00:55'),(1169,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:01:20'),(1170,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:01:52'),(1171,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:02:21'),(1172,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:03:06'),(1173,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:04:24'),(1174,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:04:49'),(1175,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:05:18'),(1176,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:05:42'),(1177,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:06:15'),(1178,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 01:07:33'),(1179,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:08:51'),(1180,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:09:10'),(1181,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:09:24'),(1182,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:09:43'),(1183,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:09:58'),(1184,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:10:13'),(1185,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:10:28'),(1186,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:10:43'),(1187,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:11:41'),(1188,'Varient List','Update Data','Varient Updated','Maria Kitchen','2026-02-15 01:12:39'),(1189,'Food List','Update Data','Food Updated','Maria Kitchen','2026-02-15 01:27:37'),(1190,'Add Category','Insert Data','Category is Created','Maria Kitchen','2026-02-15 01:31:54'),(1191,'Add Food','Insert Data','New Food Added','Maria Kitchen','2026-02-15 01:34:35'),(1192,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-15 01:36:37'),(1193,'Varient List','Insert Data','New Varient Created','Maria Kitchen','2026-02-15 01:38:36'),(1194,'Currency List','Update Data','Currency Updated','Maria Kitchen','2026-02-15 01:56:56'),(1195,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-15 01:57:35'),(1196,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-15 01:57:44'),(1197,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-15 01:57:51'),(1198,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-15 01:58:00'),(1199,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-15 01:58:07'),(1200,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-15 01:58:13'),(1201,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-15 01:58:29'),(1202,'Country List','Delete Data','Country Deleted','Maria Kitchen','2026-02-15 01:58:37'),(1203,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 19:56:45'),(1204,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 19:56:51'),(1205,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 21:36:37'),(1206,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 21:36:40'),(1207,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 21:45:40'),(1208,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 21:45:43'),(1209,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 22:01:35'),(1210,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 22:01:39'),(1211,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 22:52:01'),(1212,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 22:52:03'),(1213,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 22:54:06'),(1214,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 22:54:09'),(1215,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-15 23:42:08'),(1216,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-15 23:42:12'),(1217,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-16 00:19:29'),(1218,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-16 00:20:14'),(1219,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-16 00:24:14'),(1220,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-16 00:24:43'),(1221,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-16 00:48:01'),(1222,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-16 00:48:04'),(1223,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-16 00:48:33'),(1224,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-17 09:36:53'),(1225,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-17 09:38:04'),(1226,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-17 09:38:21'),(1227,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-17 09:39:09'),(1228,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-17 09:40:48'),(1229,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-18 16:49:48'),(1230,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-18 16:51:15'),(1231,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 07:03:17'),(1232,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 07:03:22'),(1233,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 10:01:47'),(1234,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 10:02:03'),(1235,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 19:34:38'),(1236,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 19:34:43'),(1237,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:08:05'),(1238,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:13:02'),(1239,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:13:15'),(1240,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:13:18'),(1241,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:25:07'),(1242,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:27:25'),(1243,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:27:33'),(1244,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:30:26'),(1245,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:30:30'),(1246,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:31:42'),(1247,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:31:45'),(1248,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:34:14'),(1249,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:34:17'),(1250,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:42:45'),(1251,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:42:48'),(1252,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:51:17'),(1253,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:51:23'),(1254,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:53:30'),(1255,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:53:34'),(1256,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:53:59'),(1257,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:54:02'),(1258,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 20:54:31'),(1259,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 20:54:33'),(1260,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 21:00:46'),(1261,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 21:00:50'),(1262,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 21:02:29'),(1263,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 21:02:32'),(1264,'Add Customer','Insert Data','Customer is Created','Maria Kitchen','2026-02-19 21:09:03'),(1265,'Customer List','Update Data','Customer Updated','Maria Kitchen','2026-02-19 21:12:13'),(1266,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 21:16:49'),(1267,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 21:16:54'),(1268,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 21:36:52'),(1269,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 21:36:56'),(1270,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 21:45:38'),(1271,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 21:46:18'),(1272,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-19 21:46:32'),(1273,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-19 21:47:00'),(1274,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-20 06:40:48'),(1275,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-20 06:41:44'),(1276,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-20 06:43:58'),(1277,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-20 06:44:02'),(1278,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-20 11:34:55'),(1279,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-20 11:35:00'),(1280,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-20 11:37:41'),(1281,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-20 11:37:46'),(1282,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-20 11:37:54'),(1283,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-20 13:20:41'),(1284,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-20 13:21:30'),(1285,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-20 13:21:53'),(1286,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-21 13:42:49'),(1287,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-21 13:45:07'),(1288,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-21 13:45:57'),(1289,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-21 13:46:39'),(1290,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-21 13:46:44'),(1291,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-21 13:50:53'),(1292,'Payment Method List','Update Data','Payment Method Updated','Maria Kitchen','2026-02-21 14:42:59'),(1293,'Payment Method List','Update Data','Payment Method Updated','Maria Kitchen','2026-02-21 14:43:18'),(1294,'Payment Method List','Update Data','Payment Method Updated','Maria Kitchen','2026-02-21 14:43:30'),(1295,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-21 14:46:21'),(1296,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-21 14:46:37'),(1297,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-21 14:46:51'),(1298,'Table List','Update Data','Table Updated','Maria Kitchen','2026-02-21 14:47:24'),(1299,'Add New Order','Insert Data','Item New Order Created','Maria Kitchen','2026-02-26 15:01:19'),(1300,'Order List','Insert Data','Order is Update','Maria Kitchen','2026-02-26 15:01:54');
/*!40000 ALTER TABLE `accesslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acn_account_transaction`
--

DROP TABLE IF EXISTS `acn_account_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acn_account_transaction` (
  `account_tran_id` int unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int NOT NULL,
  `transaction_description` varchar(255) NOT NULL,
  `amount` varchar(25) NOT NULL,
  `tran_date` date NOT NULL,
  `payment_id` int NOT NULL,
  `create_by_id` varchar(25) NOT NULL,
  PRIMARY KEY (`account_tran_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acn_account_transaction`
--

LOCK TABLES `acn_account_transaction` WRITE;
/*!40000 ALTER TABLE `acn_account_transaction` DISABLE KEYS */;
/*!40000 ALTER TABLE `acn_account_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `add_ons`
--

DROP TABLE IF EXISTS `add_ons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `add_ons` (
  `add_on_id` int NOT NULL AUTO_INCREMENT,
  `add_on_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `is_active` tinyint NOT NULL,
  PRIMARY KEY (`add_on_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `add_ons`
--

LOCK TABLES `add_ons` WRITE;
/*!40000 ALTER TABLE `add_ons` DISABLE KEYS */;
INSERT INTO `add_ons` VALUES (2,'Cheese',2.00,1);
/*!40000 ALTER TABLE `add_ons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `award`
--

DROP TABLE IF EXISTS `award`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `award` (
  `award_id` int NOT NULL AUTO_INCREMENT,
  `award_name` varchar(50) NOT NULL,
  `aw_description` varchar(200) NOT NULL,
  `awr_gift_item` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `employee_id` varchar(30) NOT NULL,
  `awarded_by` varchar(30) NOT NULL,
  PRIMARY KEY (`award_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `award`
--

LOCK TABLES `award` WRITE;
/*!40000 ALTER TABLE `award` DISABLE KEYS */;
/*!40000 ALTER TABLE `award` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bank_summary`
--

DROP TABLE IF EXISTS `bank_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_summary` (
  `bank_id` varchar(250) DEFAULT NULL,
  `description` text,
  `deposite_id` varchar(250) DEFAULT NULL,
  `date` varchar(250) DEFAULT NULL,
  `ac_type` varchar(50) DEFAULT NULL,
  `dr` float DEFAULT NULL,
  `cr` float DEFAULT NULL,
  `ammount` float DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bank_summary`
--

LOCK TABLES `bank_summary` WRITE;
/*!40000 ALTER TABLE `bank_summary` DISABLE KEYS */;
/*!40000 ALTER TABLE `bank_summary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bill`
--

DROP TABLE IF EXISTS `bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill` (
  `bill_id` bigint NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `order_id` bigint NOT NULL,
  `total_amount` float NOT NULL,
  `discount` float NOT NULL,
  `service_charge` float NOT NULL,
  `shipping_type` int DEFAULT NULL COMMENT '1=home,2=pickup,3=none',
  `delivarydate` datetime DEFAULT NULL,
  `VAT` float NOT NULL,
  `bill_amount` float NOT NULL,
  `bill_date` date NOT NULL,
  `bill_time` time NOT NULL,
  `create_at` datetime DEFAULT '1970-01-01 01:01:01',
  `bill_status` tinyint(1) NOT NULL COMMENT '0=unpaid, 1=paid',
  `payment_method_id` tinyint NOT NULL,
  `create_by` int NOT NULL,
  `create_date` date NOT NULL,
  `update_by` int NOT NULL,
  `update_date` date NOT NULL,
  PRIMARY KEY (`bill_id`),
  KEY `order_id` (`order_id`),
  KEY `customer_id` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill`
--

LOCK TABLES `bill` WRITE;
/*!40000 ALTER TABLE `bill` DISABLE KEYS */;
INSERT INTO `bill` VALUES (1,0,1,10,0,0,NULL,NULL,1.5,10,'2026-02-03','23:21:13','1970-01-01 01:01:01',0,4,1,'2026-02-03',0,'0000-00-00'),(2,0,2,48,5,0,NULL,NULL,7.2,43,'2026-02-04','00:39:52','2026-02-04 00:40:54',1,4,1,'2026-02-04',0,'0000-00-00'),(3,0,3,38,0,0,NULL,NULL,5.7,38,'2026-02-04','01:52:18','1970-01-01 01:01:01',0,4,1,'2026-02-04',0,'0000-00-00'),(4,0,4,64,10.24,0,NULL,NULL,9.6,53.76,'2026-02-04','02:20:29','2026-02-04 02:23:18',1,4,1,'2026-02-04',0,'0000-00-00'),(5,0,5,10,3,0,NULL,NULL,1.5,7,'2026-02-04','02:49:04','2026-02-04 02:49:25',1,4,1,'2026-02-04',0,'0000-00-00'),(6,1,6,46,4,0,NULL,NULL,6.9,42,'2026-02-04','14:07:00','2026-02-04 14:07:32',1,4,1,'2026-02-04',0,'0000-00-00'),(7,1,7,28,4,0,NULL,NULL,4.2,24,'2026-02-04','14:09:03','2026-02-04 14:09:16',1,4,1,'2026-02-04',0,'0000-00-00'),(8,1,8,15,0,0,NULL,NULL,2.25,15,'2026-02-04','18:00:50','1970-01-01 01:01:01',0,4,1,'2026-02-04',0,'0000-00-00'),(9,1,9,65,19.5,0,NULL,NULL,9.75,45.5,'2026-02-04','19:19:45','2026-02-04 19:20:14',1,4,1,'2026-02-04',0,'0000-00-00'),(10,1,10,25,7.5,0,NULL,NULL,3.75,17.5,'2026-02-04','19:53:01','2026-02-04 19:53:08',1,4,1,'2026-02-04',0,'0000-00-00'),(11,1,11,22,6.6,0,NULL,NULL,3.3,15.4,'2026-02-05','13:13:54','2026-02-05 13:14:02',1,4,1,'2026-02-05',0,'0000-00-00'),(12,1,12,4,0,0,NULL,NULL,0.6,4,'2026-02-05','13:18:10','1970-01-01 01:01:01',0,4,1,'2026-02-05',0,'0000-00-00'),(13,1,13,10,3,0,NULL,NULL,1.5,7,'2026-02-05','13:18:43','2026-02-05 13:23:30',1,4,1,'2026-02-05',0,'0000-00-00'),(14,1,14,22,0,0,NULL,NULL,3.3,22,'2026-02-05','13:18:59','1970-01-01 01:01:01',0,4,1,'2026-02-05',0,'0000-00-00'),(15,1,15,20,6,0,NULL,NULL,3,14,'2026-02-05','15:08:03','2026-02-05 15:08:18',1,1,1,'2026-02-05',0,'0000-00-00'),(16,1,16,89,26.7,0,NULL,NULL,13.35,62.3,'2026-02-05','17:37:01','2026-02-05 17:38:30',1,4,1,'2026-02-05',0,'0000-00-00'),(17,1,17,8,2.4,0,NULL,NULL,1.2,5.6,'2026-02-05','18:38:21','2026-02-05 18:38:40',1,4,1,'2026-02-05',0,'0000-00-00'),(18,1,18,19,5.7,0,NULL,NULL,2.85,13.3,'2026-02-05','18:57:03','2026-02-05 18:57:26',1,4,1,'2026-02-05',0,'0000-00-00'),(19,1,19,10,3,0,NULL,NULL,1.5,7,'2026-02-05','20:08:52','2026-02-05 20:08:58',1,4,1,'2026-02-05',0,'0000-00-00'),(20,1,20,40,12,0,NULL,NULL,6,28,'2026-02-05','20:15:10','2026-02-05 20:15:54',1,4,1,'2026-02-05',0,'0000-00-00'),(21,1,21,34,10.2,0,NULL,NULL,5.1,23.8,'2026-02-05','20:44:00','2026-02-05 20:45:03',1,4,1,'2026-02-05',0,'0000-00-00'),(22,1,22,6,0,0,NULL,NULL,0.9,6,'2026-02-06','08:04:50','1970-01-01 01:01:01',0,4,1,'2026-02-06',0,'0000-00-00'),(23,1,23,15,4.5,0,NULL,NULL,2.25,10.5,'2026-02-06','08:05:07','2026-02-06 08:05:11',1,4,1,'2026-02-06',0,'0000-00-00'),(24,1,24,87,26.1,0,NULL,NULL,13.05,60.9,'2026-02-07','12:45:36','2026-02-07 12:45:51',1,4,1,'2026-02-07',0,'0000-00-00'),(25,1,25,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-07','12:50:27','2026-02-07 12:50:32',1,4,1,'2026-02-07',0,'0000-00-00'),(26,1,26,15,4.5,0,NULL,NULL,2.25,10.5,'2026-02-07','12:50:43','2026-02-07 12:50:46',1,4,1,'2026-02-07',0,'0000-00-00'),(27,1,27,6,0,0,NULL,NULL,0.9,6,'2026-02-07','12:51:41','1970-01-01 01:01:01',0,4,1,'2026-02-07',0,'0000-00-00'),(28,1,28,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-07','12:53:51','2026-02-07 12:53:55',1,4,1,'2026-02-07',0,'0000-00-00'),(29,1,29,10,3,0,NULL,NULL,1.5,7,'2026-02-07','12:57:32','2026-02-07 12:57:35',1,4,1,'2026-02-07',0,'0000-00-00'),(30,1,30,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-07','12:59:00','2026-02-07 12:59:05',1,4,1,'2026-02-07',0,'0000-00-00'),(31,1,31,6,1.8,0,NULL,NULL,0.9,4.2,'2026-02-07','13:01:49','2026-02-07 13:01:59',1,4,1,'2026-02-07',0,'0000-00-00'),(32,1,32,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-07','13:03:05','2026-02-07 13:03:09',1,4,1,'2026-02-07',0,'0000-00-00'),(33,1,33,6,1.8,0,NULL,NULL,0.9,4.2,'2026-02-07','13:03:49','2026-02-07 13:03:53',1,4,1,'2026-02-07',0,'0000-00-00'),(34,1,34,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-07','13:08:36','2026-02-07 13:08:42',1,4,1,'2026-02-07',0,'0000-00-00'),(35,1,35,10,3,0,NULL,NULL,1.5,7,'2026-02-07','13:18:15','2026-02-07 13:18:19',1,4,1,'2026-02-07',0,'0000-00-00'),(36,1,36,10,3,0,NULL,NULL,1.5,7,'2026-02-07','13:31:56','2026-02-07 13:32:00',1,4,1,'2026-02-07',0,'0000-00-00'),(37,1,37,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-07','13:37:03','2026-02-07 13:37:08',1,4,1,'2026-02-07',0,'0000-00-00'),(38,1,38,6,0,0,NULL,NULL,0.9,6,'2026-02-07','13:39:48','1970-01-01 01:01:01',0,4,1,'2026-02-07',0,'0000-00-00'),(39,1,39,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-07','14:12:14','2026-02-07 14:12:18',1,4,1,'2026-02-07',0,'0000-00-00'),(40,1,40,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-07','14:13:00','2026-02-07 14:13:03',1,4,1,'2026-02-07',0,'0000-00-00'),(41,1,41,57,15,0,NULL,NULL,8.55,42,'2026-02-07','15:55:02','2026-02-07 15:56:56',1,4,1,'2026-02-07',0,'0000-00-00'),(42,1,42,26,7.8,0,NULL,NULL,3.9,18.2,'2026-02-07','18:45:00','2026-02-07 18:45:23',1,4,1,'2026-02-07',0,'0000-00-00'),(43,1,43,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-08','07:26:59','2026-02-08 07:27:02',1,4,1,'2026-02-08',0,'0000-00-00'),(44,1,44,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-08','13:30:29','2026-02-08 13:30:33',1,4,1,'2026-02-08',0,'0000-00-00'),(45,1,45,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-08','13:38:36','2026-02-08 13:38:39',1,4,1,'2026-02-08',0,'0000-00-00'),(46,1,46,6,1.8,0,NULL,NULL,0.9,4.2,'2026-02-08','14:53:43','2026-02-08 14:53:46',1,4,1,'2026-02-08',0,'0000-00-00'),(47,1,47,10,0,0,NULL,NULL,1.5,10,'2026-02-08','14:54:29','1970-01-01 01:01:01',0,4,1,'2026-02-08',0,'0000-00-00'),(48,1,48,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-08','15:19:22','2026-02-08 15:19:26',1,4,2,'2026-02-08',0,'0000-00-00'),(49,6,49,89,0,0,NULL,NULL,13.35,89,'2026-02-08','18:58:07','2026-02-08 18:58:44',1,4,1,'2026-02-08',0,'0000-00-00'),(50,1,50,22,6.5,0,NULL,NULL,3.3,15.5,'2026-02-08','13:48:16','2026-02-08 13:49:35',1,4,1,'2026-02-08',0,'0000-00-00'),(51,1,51,6,1.8,0,NULL,NULL,0.9,4.2,'2026-02-08','15:13:39','2026-02-08 15:13:42',1,4,1,'2026-02-08',0,'0000-00-00'),(52,1,52,6,1.8,0,NULL,NULL,0.9,4.2,'2026-02-08','15:19:47','2026-02-08 15:19:49',1,4,1,'2026-02-08',0,'0000-00-00'),(53,1,53,46,13.8,0,NULL,NULL,4.83,32.2,'2026-02-08','18:16:40','1970-01-01 01:01:01',0,4,1,'2026-02-08',0,'0000-00-00'),(54,1,54,96,33,0,NULL,NULL,13.5,63,'2026-02-08','22:47:15','2026-02-08 22:47:22',1,4,1,'2026-02-08',0,'0000-00-00'),(55,1,55,8,2.4,0,NULL,NULL,0.84,5.6,'2026-02-08','23:17:12','1970-01-01 01:01:01',0,4,1,'2026-02-08',0,'0000-00-00'),(56,1,56,6,0,0,NULL,NULL,0.9,6,'2026-02-09','07:50:14','1970-01-01 01:01:01',0,4,1,'2026-02-09',0,'0000-00-00'),(57,1,57,18,9.18,0,NULL,NULL,1.89,8.82,'2026-02-09','14:19:36','2026-02-09 14:19:44',1,4,1,'2026-02-09',0,'0000-00-00'),(58,1,58,4,0,0,NULL,NULL,0.6,4,'2026-02-09','14:20:19','1970-01-01 01:01:01',0,4,1,'2026-02-09',0,'0000-00-00'),(59,1,59,4,0,0,NULL,NULL,0.6,4,'2026-02-09','14:21:23','1970-01-01 01:01:01',0,4,1,'2026-02-09',0,'0000-00-00'),(60,1,60,6,1.8,0,NULL,NULL,0.9,4.2,'2026-02-09','15:33:33','2026-02-09 15:33:38',1,4,1,'2026-02-09',0,'0000-00-00'),(61,1,61,75,22.5,0,NULL,NULL,7.875,52.5,'2026-02-09','20:04:03','2026-02-09 20:06:35',1,4,1,'2026-02-09',0,'0000-00-00'),(62,1,62,8,2.4,0,NULL,NULL,0.84,5.6,'2026-02-10','04:23:29','1970-01-01 01:01:01',0,4,1,'2026-02-10',0,'0000-00-00'),(63,1,63,15,0,0,NULL,NULL,2.25,15,'2026-02-10','04:32:40','1970-01-01 01:01:01',0,4,1,'2026-02-10',0,'0000-00-00'),(64,1,64,8,2.4,0,NULL,NULL,1.2,5.6,'2026-02-10','18:40:37','2026-02-10 18:41:07',1,4,1,'2026-02-10',0,'0000-00-00'),(65,1,65,8,2.4,0,NULL,NULL,0.84,5.6,'2026-02-10','18:41:59','1970-01-01 01:01:01',0,4,1,'2026-02-10',0,'0000-00-00'),(66,1,66,8,0,0,NULL,NULL,1.2,8,'2026-02-10','18:47:50','1970-01-01 01:01:01',0,4,1,'2026-02-10',0,'0000-00-00'),(67,1,67,31,9.3,0,NULL,NULL,4.65,21.7,'2026-02-11','19:24:33','2026-02-11 19:25:13',1,4,1,'2026-02-11',0,'0000-00-00'),(68,1,68,22,6.6,0,NULL,NULL,3.3,15.4,'2026-02-11','19:32:00','2026-02-11 19:32:08',1,4,1,'2026-02-11',0,'0000-00-00'),(69,1,69,4,1.2,0,NULL,NULL,0.6,2.8,'2026-02-11','19:33:20','2026-02-11 19:33:23',1,4,1,'2026-02-11',0,'0000-00-00'),(70,1,70,19,5,0,NULL,NULL,2.85,14,'2026-02-11','23:55:31','2026-02-11 23:56:46',1,4,1,'2026-02-11',0,'0000-00-00'),(71,1,71,20,6,0,NULL,NULL,3,14,'2026-02-11','00:02:52','2026-02-12 00:03:44',1,4,1,'2026-02-12',0,'0000-00-00'),(72,1,72,19,5,0,NULL,NULL,2.85,14,'2026-02-11','21:08:05','2026-02-11 21:09:16',1,4,1,'2026-02-11',0,'0000-00-00'),(73,1,73,19,4.94,0,NULL,NULL,2.85,14.06,'2026-02-11','21:10:50','2026-02-11 21:11:21',1,4,1,'2026-02-11',0,'0000-00-00'),(74,1,74,10,2,0,NULL,NULL,1.5,8,'2026-02-11','21:26:34','2026-02-11 21:27:14',1,4,1,'2026-02-11',0,'0000-00-00'),(75,1,75,58,15,0,NULL,NULL,8.7,43,'2026-02-11','21:49:31','2026-02-11 21:51:02',1,4,1,'2026-02-11',0,'0000-00-00'),(76,1,76,25,7,0,NULL,NULL,3.75,18,'2026-02-12','01:17:22','2026-02-12 01:17:49',1,4,1,'2026-02-12',0,'0000-00-00'),(77,1,77,30,9,0,NULL,NULL,4.5,21,'2026-02-12','01:51:50','2026-02-12 01:52:11',1,4,1,'2026-02-12',0,'0000-00-00'),(78,1,78,10,3,0,NULL,NULL,1.5,7,'2026-02-12','01:53:05','2026-02-12 01:53:22',1,4,1,'2026-02-12',0,'0000-00-00'),(79,1,79,8,2.1032,0,NULL,NULL,1.2,5.8968,'2026-02-12','22:40:32','2026-02-12 22:40:37',1,4,1,'2026-02-12',0,'0000-00-00'),(80,1,80,20,6,0,NULL,NULL,3,14,'2026-02-12','00:32:38','2026-02-13 00:33:31',1,4,1,'2026-02-13',0,'0000-00-00'),(81,1,81,27,7.0983,0,NULL,NULL,4.05,19.9017,'2026-02-13','01:25:10','2026-02-13 01:25:14',1,4,1,'2026-02-13',0,'0000-00-00'),(82,1,82,40,10.516,0,NULL,NULL,6,29.484,'2026-02-13','18:13:57','2026-02-13 18:14:04',1,4,1,'2026-02-13',0,'0000-00-00'),(83,1,83,20,0,0,NULL,NULL,3,20,'2026-02-14','16:34:11','1970-01-01 01:01:01',0,4,1,'2026-02-14',0,'0000-00-00'),(84,1,84,20,0,0,NULL,NULL,3,20,'2026-02-14','16:40:59','1970-01-01 01:01:01',0,4,1,'2026-02-14',0,'0000-00-00'),(85,1,85,20,6,0,NULL,NULL,3,14,'2026-02-14','16:41:37','2026-02-14 16:42:23',1,4,1,'2026-02-14',0,'0000-00-00'),(86,1,86,6,1,0,NULL,NULL,0.9,5,'2026-02-14','16:43:42','2026-02-14 16:44:13',1,4,1,'2026-02-14',0,'0000-00-00'),(87,1,87,6,0,0,NULL,NULL,0.9,6,'2026-02-14','16:46:39','1970-01-01 01:01:01',0,4,1,'2026-02-14',0,'0000-00-00'),(88,1,88,53,15,0,NULL,NULL,7.95,38,'2026-02-14','17:38:27','2026-02-14 17:39:37',1,4,1,'2026-02-14',0,'0000-00-00'),(89,1,89,112,31,0,NULL,NULL,16.8,81,'2026-02-14','20:45:51','2026-02-14 20:46:33',1,4,1,'2026-02-14',0,'0000-00-00'),(90,1,90,30,9,0,NULL,NULL,4.5,21,'2026-02-14','22:54:17','2026-02-14 22:54:46',1,4,1,'2026-02-14',0,'0000-00-00'),(91,1,91,50,15,0,NULL,NULL,7.5,35,'2026-02-14','22:57:08','2026-02-14 22:57:32',1,4,1,'2026-02-14',0,'0000-00-00'),(92,1,92,10,3,0,NULL,NULL,1.5,7,'2026-02-14','00:14:32','2026-02-15 00:14:50',1,4,1,'2026-02-15',0,'0000-00-00'),(93,1,93,2,0,0,NULL,NULL,0.3,2,'2026-02-14','00:15:23','2026-02-15 00:15:34',1,4,1,'2026-02-15',0,'0000-00-00'),(94,1,94,24,5,0,NULL,NULL,3.6,19,'2026-02-15','00:36:30','2026-02-15 00:37:00',1,4,1,'2026-02-15',0,'0000-00-00'),(95,1,95,22,0,0,NULL,NULL,3.3,22,'2026-02-15','01:07:34','1970-01-01 01:01:01',0,4,1,'2026-02-15',0,'0000-00-00'),(96,1,96,65,17.03,0,NULL,NULL,9.75,47.97,'2026-02-15','19:56:45','2026-02-15 19:56:51',1,4,1,'2026-02-15',0,'0000-00-00'),(97,1,97,8,2.096,0,NULL,NULL,1.2,5.904,'2026-02-15','21:36:37','2026-02-15 21:36:40',1,4,1,'2026-02-15',0,'0000-00-00'),(98,1,98,30,7.86,0,NULL,NULL,4.5,22.14,'2026-02-15','21:45:40','2026-02-15 21:45:43',1,4,1,'2026-02-15',0,'0000-00-00'),(99,1,99,48,12.576,0,NULL,NULL,7.2,35.424,'2026-02-15','22:01:35','2026-02-15 22:01:39',1,4,1,'2026-02-15',0,'0000-00-00'),(100,1,100,10,2.62,0,NULL,NULL,1.5,7.38,'2026-02-15','22:52:01','2026-02-15 22:52:03',1,4,1,'2026-02-15',0,'0000-00-00'),(101,1,101,10,2.62,0,NULL,NULL,1.5,7.38,'2026-02-15','22:54:06','2026-02-15 22:54:09',1,4,1,'2026-02-15',0,'0000-00-00'),(102,1,102,6,1.572,0,NULL,NULL,0.9,4.428,'2026-02-15','23:42:09','2026-02-15 23:42:12',1,4,1,'2026-02-15',0,'0000-00-00'),(103,1,103,39,11,0,NULL,NULL,5.85,28,'2026-02-15','00:19:30','2026-02-16 00:20:14',1,1,1,'2026-02-16',0,'0000-00-00'),(104,1,104,18,5,0,NULL,NULL,2.7,13,'2026-02-15','00:24:14','2026-02-16 00:24:43',1,4,1,'2026-02-16',0,'0000-00-00'),(105,1,105,6,1.572,0,NULL,NULL,0.9,4.428,'2026-02-15','00:48:01','2026-02-16 00:48:04',1,4,1,'2026-02-16',0,'0000-00-00'),(106,1,106,8,0,0,NULL,NULL,1.2,8,'2026-02-15','00:48:33','1970-01-01 01:01:01',0,4,1,'2026-02-16',0,'0000-00-00'),(107,1,107,8,2.08,0,NULL,NULL,1.2,5.92,'2026-02-17','09:36:53','2026-02-17 09:38:04',1,4,1,'2026-02-17',0,'0000-00-00'),(108,1,108,15,0,0,NULL,NULL,2.25,15,'2026-02-17','09:38:21','1970-01-01 01:01:01',0,4,1,'2026-02-17',0,'0000-00-00'),(109,1,109,15,0,0,NULL,NULL,2.25,15,'2026-02-17','09:39:09','1970-01-01 01:01:01',0,4,1,'2026-02-17',0,'0000-00-00'),(110,1,110,14,0,0,NULL,NULL,2.1,14,'2026-02-17','09:40:48','1970-01-01 01:01:01',0,4,1,'2026-02-17',0,'0000-00-00'),(111,1,111,6,1.572,0,NULL,NULL,0.9,4.428,'2026-02-18','16:49:49','2026-02-18 16:51:15',1,3,1,'2026-02-18',0,'0000-00-00'),(112,1,112,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','07:03:17','2026-02-19 07:03:22',1,4,1,'2026-02-19',0,'0000-00-00'),(113,1,113,4,0,0,NULL,NULL,0.6,4,'2026-02-19','10:01:47','1970-01-01 01:01:01',0,4,1,'2026-02-19',0,'0000-00-00'),(114,1,114,4,0,0,NULL,NULL,0.6,4,'2026-02-19','10:02:03','1970-01-01 01:01:01',0,4,1,'2026-02-19',0,'0000-00-00'),(115,1,115,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','19:34:38','2026-02-19 19:34:43',1,4,1,'2026-02-19',0,'0000-00-00'),(116,1,116,4,0,0,NULL,NULL,0.6,4,'2026-02-19','20:08:06','1970-01-01 01:01:01',0,4,1,'2026-02-19',0,'0000-00-00'),(117,1,117,4,0,0,NULL,NULL,0.6,4,'2026-02-19','20:13:02','1970-01-01 01:01:01',0,4,1,'2026-02-19',0,'0000-00-00'),(118,1,118,6,1.572,0,NULL,NULL,0.9,4.428,'2026-02-19','20:13:15','2026-02-19 20:13:18',1,4,1,'2026-02-19',0,'0000-00-00'),(119,1,119,4,0,0,NULL,NULL,0.6,4,'2026-02-19','20:25:07','1970-01-01 01:01:01',0,4,1,'2026-02-19',0,'0000-00-00'),(120,1,120,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','20:27:25','2026-02-19 20:27:33',1,4,1,'2026-02-19',0,'0000-00-00'),(121,1,121,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','20:30:26','2026-02-19 20:30:30',1,4,1,'2026-02-19',0,'0000-00-00'),(122,1,122,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','20:31:42','2026-02-19 20:31:45',1,4,1,'2026-02-19',0,'0000-00-00'),(123,1,123,6,1.572,0,NULL,NULL,0.9,4.428,'2026-02-19','20:34:14','2026-02-19 20:34:17',1,4,1,'2026-02-19',0,'0000-00-00'),(124,1,124,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','20:42:46','2026-02-19 20:42:48',1,4,1,'2026-02-19',0,'0000-00-00'),(125,1,125,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','20:51:17','2026-02-19 20:51:23',1,4,1,'2026-02-19',0,'0000-00-00'),(126,1,126,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','20:53:30','2026-02-19 20:53:34',1,4,1,'2026-02-19',0,'0000-00-00'),(127,1,127,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','20:53:59','2026-02-19 20:54:02',1,4,1,'2026-02-19',0,'0000-00-00'),(128,1,128,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','20:54:31','2026-02-19 20:54:33',1,4,1,'2026-02-19',0,'0000-00-00'),(129,1,129,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','21:00:46','2026-02-19 21:00:50',1,4,1,'2026-02-19',0,'0000-00-00'),(130,1,130,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','21:02:29','2026-02-19 21:02:32',1,4,1,'2026-02-19',0,'0000-00-00'),(131,0,131,8,2.096,0,NULL,NULL,1.2,5.904,'2026-02-19','21:16:49','2026-02-19 21:16:54',1,4,1,'2026-02-19',0,'0000-00-00'),(132,0,132,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','21:36:53','2026-02-19 21:36:56',1,4,1,'2026-02-19',0,'0000-00-00'),(133,0,133,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','21:45:38','2026-02-19 21:46:18',1,4,1,'2026-02-19',0,'0000-00-00'),(134,0,134,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-19','21:46:32','2026-02-19 21:47:00',1,4,1,'2026-02-19',0,'0000-00-00'),(135,0,135,8,2.096,0,NULL,NULL,1.2,5.904,'2026-02-20','06:40:48','2026-02-20 06:41:44',1,4,1,'2026-02-20',0,'0000-00-00'),(136,0,136,6,1.572,0,NULL,NULL,0.9,4.428,'2026-02-20','06:43:58','2026-02-20 06:44:02',1,4,1,'2026-02-20',0,'0000-00-00'),(137,0,137,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-20','11:34:55','2026-02-20 11:35:00',1,4,1,'2026-02-20',0,'0000-00-00'),(138,0,138,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-20','11:37:41','2026-02-20 11:37:46',1,4,1,'2026-02-20',0,'0000-00-00'),(139,0,139,4,1.048,0,NULL,NULL,0.6,2.952,'2026-02-20','11:37:55','2026-02-21 13:42:49',1,4,1,'2026-02-20',0,'0000-00-00'),(140,0,140,8,0,0,NULL,NULL,1.2,8,'2026-02-20','13:20:41','1970-01-01 01:01:01',0,4,1,'2026-02-20',0,'0000-00-00'),(141,0,141,6,1.572,0,NULL,NULL,0.9,4.428,'2026-02-20','13:21:30','2026-02-20 13:21:53',1,4,1,'2026-02-20',0,'0000-00-00'),(142,0,142,15,0,0,NULL,NULL,2.25,15,'2026-02-21','13:45:08','1970-01-01 01:01:01',0,4,1,'2026-02-21',0,'0000-00-00'),(143,0,143,4,0,0,NULL,NULL,0.6,4,'2026-02-21','13:45:57','1970-01-01 01:01:01',0,4,1,'2026-02-21',0,'0000-00-00'),(144,0,144,34,8.908,0,NULL,NULL,5.1,25.092,'2026-02-21','13:46:39','2026-02-21 13:46:44',1,4,1,'2026-02-21',0,'0000-00-00'),(145,0,145,20,0,0,NULL,NULL,3,20,'2026-02-21','13:50:53','1970-01-01 01:01:01',0,4,1,'2026-02-21',0,'0000-00-00'),(146,0,146,19,4.978,0,NULL,NULL,2.85,14.022,'2026-02-26','15:01:19','2026-02-26 15:01:54',1,4,1,'2026-02-26',0,'0000-00-00');
/*!40000 ALTER TABLE `bill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bill_card_payment`
--

DROP TABLE IF EXISTS `bill_card_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill_card_payment` (
  `row_id` bigint NOT NULL AUTO_INCREMENT,
  `bill_id` bigint NOT NULL,
  `multipay_id` int DEFAULT NULL,
  `card_no` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `terminal_name` int NOT NULL,
  `bank_name` int DEFAULT NULL,
  PRIMARY KEY (`row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill_card_payment`
--

LOCK TABLES `bill_card_payment` WRITE;
/*!40000 ALTER TABLE `bill_card_payment` DISABLE KEYS */;
INSERT INTO `bill_card_payment` VALUES (1,15,74,'',0,0),(2,103,145,'',0,0);
/*!40000 ALTER TABLE `bill_card_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `candidate_basic_info`
--

DROP TABLE IF EXISTS `candidate_basic_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_basic_info` (
  `can_id` varchar(20) NOT NULL,
  `first_name` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `last_name` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `email` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `alter_phone` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `present_address` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `parmanent_address` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `picture` text,
  `ssn` varchar(50) NOT NULL,
  `state` varchar(30) NOT NULL,
  `city` varchar(30) NOT NULL,
  `zip` int NOT NULL,
  PRIMARY KEY (`can_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidate_basic_info`
--

LOCK TABLES `candidate_basic_info` WRITE;
/*!40000 ALTER TABLE `candidate_basic_info` DISABLE KEYS */;
/*!40000 ALTER TABLE `candidate_basic_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `candidate_education_info`
--

DROP TABLE IF EXISTS `candidate_education_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_education_info` (
  `can_edu_id` int NOT NULL AUTO_INCREMENT,
  `can_id` varchar(30) NOT NULL,
  `degree_name` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `university_name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `cgp` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `comments` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `sequencee` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`can_edu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidate_education_info`
--

LOCK TABLES `candidate_education_info` WRITE;
/*!40000 ALTER TABLE `candidate_education_info` DISABLE KEYS */;
/*!40000 ALTER TABLE `candidate_education_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `candidate_interview`
--

DROP TABLE IF EXISTS `candidate_interview`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_interview` (
  `can_int_id` int NOT NULL AUTO_INCREMENT,
  `can_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `job_adv_id` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `interview_date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `interviewer_id` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `interview_marks` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `written_total_marks` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `mcq_total_marks` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `total_marks` varchar(30) NOT NULL,
  `recommandation` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `selection` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `details` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`can_int_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidate_interview`
--

LOCK TABLES `candidate_interview` WRITE;
/*!40000 ALTER TABLE `candidate_interview` DISABLE KEYS */;
/*!40000 ALTER TABLE `candidate_interview` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `candidate_selection`
--

DROP TABLE IF EXISTS `candidate_selection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_selection` (
  `can_sel_id` int NOT NULL AUTO_INCREMENT,
  `can_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `employee_id` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `pos_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `selection_terms` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`can_sel_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidate_selection`
--

LOCK TABLES `candidate_selection` WRITE;
/*!40000 ALTER TABLE `candidate_selection` DISABLE KEYS */;
/*!40000 ALTER TABLE `candidate_selection` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `candidate_shortlist`
--

DROP TABLE IF EXISTS `candidate_shortlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_shortlist` (
  `can_short_id` int NOT NULL AUTO_INCREMENT,
  `can_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `job_adv_id` int NOT NULL,
  `date_of_shortlist` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `interview_date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`can_short_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidate_shortlist`
--

LOCK TABLES `candidate_shortlist` WRITE;
/*!40000 ALTER TABLE `candidate_shortlist` DISABLE KEYS */;
/*!40000 ALTER TABLE `candidate_shortlist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `candidate_workexperience`
--

DROP TABLE IF EXISTS `candidate_workexperience`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidate_workexperience` (
  `can_workexp_id` int NOT NULL AUTO_INCREMENT,
  `can_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `company_name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `working_period` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `duties` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `supervisor` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `sequencee` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`can_workexp_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidate_workexperience`
--

LOCK TABLES `candidate_workexperience` WRITE;
/*!40000 ALTER TABLE `candidate_workexperience` DISABLE KEYS */;
/*!40000 ALTER TABLE `candidate_workexperience` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `check_addones`
--

DROP TABLE IF EXISTS `check_addones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `check_addones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_menuid` int NOT NULL,
  `sub_order_id` int NOT NULL,
  `status` tinyint DEFAULT NULL COMMENT '1=insert, 0=notinserted',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `check_addones`
--

LOCK TABLES `check_addones` WRITE;
/*!40000 ALTER TABLE `check_addones` DISABLE KEYS */;
/*!40000 ALTER TABLE `check_addones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `common_setting`
--

DROP TABLE IF EXISTS `common_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `common_setting` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` text,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `phone_optional` varchar(30) DEFAULT NULL,
  `logo` varchar(50) DEFAULT NULL,
  `logo_footer` varchar(255) DEFAULT NULL,
  `ismembership` int NOT NULL DEFAULT '0' COMMENT '1=enable,0=disable',
  `powerbytxt` text,
  `web_onoff` int DEFAULT '1' COMMENT '1=enable,0=disable',
  `backgroundcolorweb` varchar(30) DEFAULT NULL,
  `webheaderfontcolor` varchar(20) DEFAULT NULL,
  `backgroundcolorqr` varchar(30) DEFAULT NULL,
  `qrheaderfontcolor` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `common_setting`
--

LOCK TABLES `common_setting` WRITE;
/*!40000 ALTER TABLE `common_setting` DISABLE KEYS */;
INSERT INTO `common_setting` VALUES (1,'<p>Prince Muqrin Bin Abdulaziz, Mudhainib, Badrani, Madinah, Saudi Arabia </p>','sales@maria-skitchen.com','+966 555080341','+966582405045 ','assets/img/2026-02-17/L.png','assets/img/2026-02-17/L1.png',1,'Â©  All Right Reserved by Projukti Sheba\r\n',1,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `common_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currency`
--

DROP TABLE IF EXISTS `currency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currency` (
  `currencyid` int NOT NULL AUTO_INCREMENT,
  `currencyname` varchar(50) NOT NULL,
  `curr_icon` varchar(50) NOT NULL,
  `position` int NOT NULL DEFAULT '1' COMMENT '1=left.2=right',
  `curr_rate` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`currencyid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currency`
--

LOCK TABLES `currency` WRITE;
/*!40000 ALTER TABLE `currency` DISABLE KEYS */;
INSERT INTO `currency` VALUES (4,'Saudi riyal','SAR',1,32.50);
/*!40000 ALTER TABLE `currency` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_table`
--

DROP TABLE IF EXISTS `custom_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_table` (
  `custom_id` int NOT NULL AUTO_INCREMENT,
  `custom_field` varchar(100) NOT NULL,
  `custom_data_type` int NOT NULL,
  `custom_data` text NOT NULL,
  `employee_id` varchar(20) NOT NULL,
  PRIMARY KEY (`custom_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_table`
--

LOCK TABLES `custom_table` WRITE;
/*!40000 ALTER TABLE `custom_table` DISABLE KEYS */;
INSERT INTO `custom_table` VALUES (52,'Chinese Cuisine',1,'coffee roastery located on a busy corner site in Farringdon\'s Exmouth Market. With glazed frontage on two sides ','EU3APTYY'),(54,'French Suicine',1,'coffee roastery located on a busy corner site in Farringdon\'s Exmouth Market. With glazed frontage on two sides ','EXL9WSCL'),(55,'Chinese Cuisine',1,'coffee roastery located on a busy corner site in Farringdon\'s Exmouth Market. With glazed frontage on two sides ','E3Y1WJMB'),(56,'Kitchen Lead',1,'coffee roastery located on a busy corner site in Farringdon\'s Exmouth Market. With glazed frontage on two sides ','EBK2UPRA');
/*!40000 ALTER TABLE `custom_table` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_info`
--

DROP TABLE IF EXISTS `customer_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_info` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `cuntomer_no` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `facebook_id` varchar(100) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `membership_type` int DEFAULT NULL COMMENT '1=bronze,2=silver,3=gold,4=platinum,5vip',
  `customer_name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `customer_email` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `customer_token` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `customer_address` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `customer_phone` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `customer_picture` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `favorite_delivery_address` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `crdate` date DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_info`
--

LOCK TABLES `customer_info` WRITE;
/*!40000 ALTER TABLE `customer_info` DISABLE KEYS */;
INSERT INTO `customer_info` VALUES (1,'cus-0002',NULL,0,'Mohammed Helal','helal0560015511@gmail.com','2c11867c72f3362f8c15743d5ac4d919',NULL,'Madina','0560015511','assets/img/user/1576742989_1770162908',NULL,'2026-02-04',1),(2,'cus-0003',NULL,0,'Mohin Uddin','mohin4106@gmail.com','77d22671ff416389879c672cd9c18918',NULL,'Madina','0544190793','assets/img/user/1789930684_1770217096',NULL,'2026-02-04',1),(3,'',NULL,NULL,'Rohim','dafas@gmail.com',NULL,NULL,'t','987484',NULL,'t',NULL,1),(4,'',NULL,NULL,'sfsdf','fadf@gmail.com',NULL,NULL,'t','546451',NULL,'t',NULL,1),(5,'',NULL,NULL,'Sahadat','mhnbf@gmail.com','',NULL,'Madina ','0552423773',NULL,'t',NULL,0),(6,'cus-0004',NULL,0,'Nurul Islam','mariaskitchenksa@gmail.com',NULL,NULL,'','0560727093',NULL,'',NULL,1),(7,'cus-0005',NULL,0,'test','test@gmail.com','1aedb8d9dc4751e229a335e371db8058',NULL,'','015682229693','assets/img/user/383703990_1770622001',NULL,'2026-02-09',1),(8,'cus-0006',NULL,0,'Addul','kaniji8513@2insp.com','827ccb0eea8a706c4c34a16891f84e7b',NULL,'','36535465+','assets/img/user/776294009_1770700742',NULL,'2026-02-10',1),(9,'cus-0007',NULL,0,'Mohammed Sohel','sohelawani217@gmail.com','afdd0b4ad2ec172c586e2150770fbf9e',NULL,'Madinah','0506918217','assets/img/user/938302422_1771109154',NULL,'2026-02-15',1),(10,'cus-0008',NULL,0,'Walk In Customer','walkin@gmail.com','',NULL,'','01455854584',NULL,'',NULL,0);
/*!40000 ALTER TABLE `customer_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_membership_map`
--

DROP TABLE IF EXISTS `customer_membership_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_membership_map` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `membership_id` int NOT NULL,
  `active_date` date NOT NULL,
  `active_by` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_membership_map`
--

LOCK TABLES `customer_membership_map` WRITE;
/*!40000 ALTER TABLE `customer_membership_map` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer_membership_map` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_order`
--

DROP TABLE IF EXISTS `customer_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_order` (
  `order_id` bigint NOT NULL AUTO_INCREMENT,
  `saleinvoice` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `marge_order_id` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `customer_id` int NOT NULL,
  `cutomertype` int NOT NULL,
  `isthirdparty` int NOT NULL DEFAULT '0' COMMENT '0=normal,1>all Third Party',
  `thirdpartyinvoiceid` int DEFAULT NULL,
  `waiter_id` int DEFAULT NULL,
  `kitchen` int DEFAULT NULL,
  `order_date` date NOT NULL,
  `order_time` time NOT NULL,
  `cookedtime` time NOT NULL DEFAULT '00:15:00',
  `table_no` int DEFAULT NULL,
  `tokenno` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `totalamount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `customerpaid` decimal(10,2) DEFAULT '0.00',
  `customer_note` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `anyreason` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `order_status` tinyint(1) NOT NULL COMMENT '1=Pending, 2=Processing, 3=Ready, 4=Served,5=Cancel',
  `nofification` int NOT NULL DEFAULT '0' COMMENT '0=unseen,1=seen',
  `orderacceptreject` int DEFAULT NULL,
  `splitpay_status` tinyint NOT NULL DEFAULT '0' COMMENT '0=no split,1=split',
  `isupdate` int DEFAULT NULL,
  `shipping_date` datetime DEFAULT '1790-01-01 01:01:01',
  `tokenprint` int NOT NULL DEFAULT '0' COMMENT '1=print done,0=not done',
  `invoiceprint` int DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  KEY `cutomertype` (`cutomertype`),
  KEY `waiter_id` (`waiter_id`),
  KEY `kitchen` (`kitchen`),
  KEY `thirdpartyinvoiceid` (`thirdpartyinvoiceid`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_order`
--

LOCK TABLES `customer_order` WRITE;
/*!40000 ALTER TABLE `customer_order` DISABLE KEYS */;
INSERT INTO `customer_order` VALUES (1,'0001',NULL,0,1,0,NULL,0,NULL,'2026-02-03','23:21:13','00:15:00',0,'01',10.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(2,'0002',NULL,0,1,0,NULL,0,NULL,'2026-02-04','00:39:51','00:15:00',0,'01',43.00,43.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(3,'0003',NULL,0,1,0,NULL,0,NULL,'2026-02-04','01:52:18','00:15:00',0,'02',38.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(4,'0004',NULL,0,1,0,NULL,0,NULL,'2026-02-04','02:20:29','00:15:00',0,'03',53.76,53.76,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(5,'0005',NULL,0,1,0,NULL,0,NULL,'2026-02-04','02:49:04','00:15:00',0,'04',7.00,7.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(6,'0006',NULL,1,1,0,NULL,0,NULL,'2026-02-04','14:07:00','00:15:00',0,'05',42.00,42.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(7,'0007',NULL,1,1,0,NULL,0,NULL,'2026-02-04','14:09:03','00:15:00',0,'06',24.00,24.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(8,'0008',NULL,1,1,0,NULL,0,NULL,'2026-02-04','18:00:50','00:15:00',0,'07',15.00,0.00,'','saa',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(9,'0009',NULL,1,1,0,NULL,0,NULL,'2026-02-04','19:19:44','00:15:00',0,'08',45.50,45.50,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(10,'0010',NULL,1,1,0,NULL,0,NULL,'2026-02-04','19:53:00','00:15:00',0,'09',17.50,17.50,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(11,'0011',NULL,1,1,0,NULL,0,NULL,'2026-02-05','13:13:53','00:15:00',0,'01',15.40,15.40,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(12,'0012',NULL,1,1,0,NULL,0,NULL,'2026-02-05','13:18:10','00:15:00',0,'02',4.00,0.00,'','ghg',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(13,'0013',NULL,1,1,0,NULL,0,NULL,'2026-02-05','13:18:43','00:15:00',2,'03',7.00,7.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(14,'0014',NULL,1,1,0,NULL,0,NULL,'2026-02-05','13:18:59','00:15:00',0,'04',22.00,0.00,'',NULL,1,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(15,'0015',NULL,1,1,0,NULL,0,NULL,'2026-02-05','15:08:03','00:15:00',0,'05',14.00,14.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(16,'0016',NULL,1,1,0,NULL,NULL,NULL,'2026-02-05','17:37:01','00:15:00',NULL,'06',62.30,62.30,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(17,'0017',NULL,1,1,0,NULL,0,NULL,'2026-02-05','18:38:21','00:15:00',0,'07',5.60,5.60,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(18,'0018',NULL,1,1,0,NULL,0,NULL,'2026-02-05','18:57:03','00:15:00',0,'08',13.30,13.30,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(19,'0019',NULL,1,1,0,NULL,0,NULL,'2026-02-05','20:08:51','00:15:00',0,'09',7.00,7.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(20,'0020',NULL,1,1,0,NULL,0,NULL,'2026-02-05','20:15:09','00:15:00',0,'10',28.00,28.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(21,'0021',NULL,1,1,0,NULL,0,NULL,'2026-02-05','20:44:00','00:15:00',0,'11',23.80,23.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(22,'0022',NULL,1,1,0,NULL,0,NULL,'2026-02-06','08:04:50','00:15:00',0,'01',6.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(23,'0023',NULL,1,1,0,NULL,0,NULL,'2026-02-06','08:05:07','00:15:00',0,'02',10.50,10.50,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(24,'0024',NULL,1,1,0,NULL,0,NULL,'2026-02-07','12:45:36','00:15:00',0,'01',60.90,60.90,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(25,'0025',NULL,1,1,0,NULL,0,NULL,'2026-02-07','12:50:27','00:15:00',0,'02',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(26,'0026',NULL,1,1,0,NULL,0,NULL,'2026-02-07','12:50:42','00:15:00',0,'03',10.50,10.50,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(27,'0027',NULL,1,1,0,NULL,0,NULL,'2026-02-07','12:51:41','00:15:00',0,'04',6.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(28,'0028',NULL,1,1,0,NULL,0,NULL,'2026-02-07','12:53:51','00:15:00',2,'05',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(29,'0029',NULL,1,1,0,NULL,1,NULL,'2026-02-07','12:57:32','00:15:00',2,'06',7.00,7.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(30,'0030',NULL,1,1,0,NULL,1,NULL,'2026-02-07','12:58:59','00:15:00',2,'07',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(31,'0031',NULL,1,1,0,NULL,1,NULL,'2026-02-07','13:01:49','00:15:00',0,'08',4.20,4.20,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(32,'0032',NULL,1,1,0,NULL,1,NULL,'2026-02-07','13:03:05','00:15:00',2,'09',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(33,'0033',NULL,1,1,0,NULL,1,NULL,'2026-02-07','13:03:49','00:15:00',2,'10',4.20,4.20,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(34,'0034',NULL,1,1,0,NULL,1,NULL,'2026-02-07','13:08:36','00:15:00',2,'11',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(35,'0035',NULL,1,1,0,NULL,1,NULL,'2026-02-07','13:18:14','00:15:00',2,'12',7.00,7.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(36,'0036',NULL,1,1,0,NULL,1,NULL,'2026-02-07','13:31:56','00:15:00',0,'13',7.00,7.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(37,'0037',NULL,1,1,0,NULL,1,NULL,'2026-02-07','13:37:03','00:15:00',2,'14',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(38,'0038',NULL,1,1,0,NULL,1,NULL,'2026-02-07','13:39:48','00:15:00',2,'15',6.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(39,'0039',NULL,1,1,0,NULL,1,NULL,'2026-02-07','14:12:14','00:15:00',0,'16',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(40,'0040',NULL,1,1,0,NULL,1,NULL,'2026-02-07','14:12:59','00:15:00',0,'17',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(41,'0041',NULL,1,1,0,NULL,1,NULL,'2026-02-07','15:55:02','00:15:00',0,'18',42.00,42.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(42,'0042',NULL,1,1,0,NULL,1,NULL,'2026-02-07','18:44:59','00:15:00',0,'19',18.20,18.20,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(43,'0043',NULL,1,1,0,NULL,1,NULL,'2026-02-08','07:26:58','00:15:00',2,'01',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(44,'0044',NULL,1,1,0,NULL,1,NULL,'2026-02-08','13:30:28','00:15:00',3,'02',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(45,'0045',NULL,1,1,0,NULL,1,NULL,'2026-02-08','13:38:36','00:15:00',2,'03',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(46,'0046',NULL,1,1,0,NULL,1,NULL,'2026-02-08','14:53:43','00:15:00',2,'04',4.20,4.20,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(47,'0047',NULL,1,1,0,NULL,1,NULL,'2026-02-08','14:54:29','00:15:00',3,'05',10.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(48,'0048',NULL,1,1,0,NULL,1,NULL,'2026-02-08','15:19:22','00:15:00',2,'06',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(49,'0049',NULL,6,1,0,NULL,1,NULL,'2026-02-08','18:58:07','00:15:00',2,'07',89.00,61.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(50,'0050',NULL,1,1,0,NULL,1,NULL,'2026-02-08','13:48:15','00:15:00',2,'08',15.50,15.50,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(51,'0051',NULL,1,1,0,NULL,1,NULL,'2026-02-08','15:13:39','00:15:00',2,'09',4.20,4.20,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(52,'0052',NULL,1,1,0,NULL,1,NULL,'2026-02-08','15:19:47','00:15:00',2,'10',4.20,4.20,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(53,'0053',NULL,1,4,0,NULL,1,NULL,'2026-02-08','18:16:40','00:15:00',0,'11',32.20,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(54,'0054',NULL,1,4,0,NULL,1,NULL,'2026-02-08','22:47:14','00:15:00',0,'12',63.00,63.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(55,'0055',NULL,1,4,0,NULL,1,NULL,'2026-02-08','23:17:12','00:15:00',0,'13',5.60,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(56,'0056',NULL,1,1,0,NULL,1,NULL,'2026-02-09','07:50:14','00:15:00',2,'01',6.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(57,'0057',NULL,1,1,0,NULL,1,NULL,'2026-02-09','14:19:35','00:15:00',2,'02',8.82,8.82,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(58,'0058',NULL,1,1,0,NULL,1,NULL,'2026-02-09','14:20:19','00:15:00',2,'03',4.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(59,'0059',NULL,1,1,0,NULL,1,NULL,'2026-02-09','14:21:23','00:15:00',2,'04',4.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(60,'0060',NULL,1,1,0,NULL,1,NULL,'2026-02-09','15:33:32','00:15:00',2,'05',4.20,4.20,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(61,'0061',NULL,1,4,0,NULL,1,NULL,'2026-02-09','20:04:03','00:15:00',NULL,'06',52.50,52.50,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(62,'0062',NULL,1,4,0,NULL,1,NULL,'2026-02-10','04:23:28','00:15:00',0,'01',5.60,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(63,'0063',NULL,1,4,0,NULL,1,NULL,'2026-02-10','04:32:39','00:15:00',0,'02',15.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(64,'0064',NULL,1,4,0,NULL,1,NULL,'2026-02-10','18:40:37','00:15:00',0,'03',5.60,5.60,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(65,'0065',NULL,1,4,0,NULL,1,NULL,'2026-02-10','18:41:59','00:15:00',0,'04',5.60,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(66,'0066',NULL,1,4,0,NULL,1,NULL,'2026-02-10','18:47:49','00:15:00',0,'05',8.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(67,'0067',NULL,1,4,0,NULL,1,NULL,'2026-02-11','19:24:32','00:15:00',0,'01',21.70,21.70,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(68,'0068',NULL,1,4,0,NULL,1,NULL,'2026-02-11','19:31:59','00:15:00',0,'02',15.40,15.40,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(69,'0069',NULL,1,4,0,NULL,1,NULL,'2026-02-11','19:33:19','00:15:00',0,'03',2.80,2.80,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(70,'0070',NULL,1,4,0,NULL,1,NULL,'2026-02-11','23:55:31','00:20:00',0,'04',14.00,14.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(71,'0071',NULL,1,4,0,NULL,1,NULL,'2026-02-11','00:02:52','00:20:00',0,'01',14.00,14.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(72,'0072',NULL,1,4,0,NULL,1,NULL,'2026-02-11','21:08:05','00:20:00',0,'02',14.00,14.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(73,'0073',NULL,1,4,0,NULL,1,NULL,'2026-02-11','21:10:50','00:20:00',0,'03',14.06,14.06,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(74,'0074',NULL,1,4,0,NULL,1,NULL,'2026-02-11','21:26:34','00:20:00',0,'04',8.00,8.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(75,'0075',NULL,1,4,0,NULL,1,NULL,'2026-02-11','21:49:31','00:20:00',0,'05',43.00,43.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(76,'0076',NULL,1,4,0,NULL,1,NULL,'2026-02-12','01:17:22','00:15:00',0,'01',18.00,18.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(77,'0077',NULL,1,4,0,NULL,1,NULL,'2026-02-12','01:51:50','00:10:00',0,'02',21.00,21.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(78,'0078',NULL,1,4,0,NULL,1,NULL,'2026-02-12','01:53:05','00:10:00',0,'03',7.00,7.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(79,'0079',NULL,1,4,0,NULL,1,NULL,'2026-02-12','22:40:32','00:15:00',0,'04',5.90,5.90,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(80,'0080',NULL,1,4,0,NULL,1,NULL,'2026-02-12','00:32:38','00:15:00',0,'01',14.00,14.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(81,'0081',NULL,1,4,0,NULL,1,NULL,'2026-02-13','01:25:10','00:15:00',0,'01',19.90,19.90,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(82,'0082',NULL,1,4,0,NULL,1,NULL,'2026-02-13','18:13:57','00:15:00',0,'02',29.48,29.48,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(83,'0083',NULL,1,4,0,NULL,1,NULL,'2026-02-14','16:34:11','00:15:00',0,'01',20.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(84,'0084',NULL,1,4,0,NULL,1,NULL,'2026-02-14','16:40:58','00:15:00',0,'02',20.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(85,'0085',NULL,1,4,0,NULL,1,NULL,'2026-02-14','16:41:37','00:15:00',0,'03',14.00,14.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(86,'0086',NULL,1,4,0,NULL,1,NULL,'2026-02-14','16:43:42','00:15:00',0,'04',5.00,5.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(87,'0087',NULL,1,4,0,NULL,1,NULL,'2026-02-14','16:46:39','00:15:00',0,'05',6.00,0.00,'',NULL,2,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(88,'0088',NULL,1,4,0,NULL,1,NULL,'2026-02-14','17:38:26','00:10:00',0,'06',38.00,38.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(89,'0089',NULL,1,4,0,NULL,1,NULL,'2026-02-14','20:45:51','00:10:00',0,'07',81.00,81.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(90,'0090',NULL,1,1,0,NULL,1,NULL,'2026-02-14','22:54:17','00:15:00',0,'08',21.00,21.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(91,'0091',NULL,1,1,0,NULL,0,NULL,'2026-02-14','22:57:07','00:15:00',0,'09',35.00,35.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(92,'0092',NULL,1,1,0,NULL,0,NULL,'2026-02-14','00:14:31','00:15:00',0,'01',7.00,7.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(93,'0093',NULL,1,1,0,NULL,0,NULL,'2026-02-14','00:15:23','00:15:00',0,'01',2.00,2.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(94,'0094',NULL,1,1,0,NULL,1,NULL,'2026-02-15','00:36:30','00:15:00',0,'01',19.00,19.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(95,'0095',NULL,1,1,0,NULL,1,NULL,'2026-02-15','01:07:33','00:15:00',0,'02',22.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(96,'0096',NULL,1,4,0,NULL,1,NULL,'2026-02-15','19:56:45','00:15:00',0,'03',47.97,47.97,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(97,'0097',NULL,1,4,0,NULL,0,NULL,'2026-02-15','21:36:37','00:15:00',0,'04',5.90,5.90,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(98,'0098',NULL,1,4,0,NULL,0,NULL,'2026-02-15','21:45:40','00:15:00',0,'05',22.14,22.14,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(99,'0099',NULL,1,4,0,NULL,0,NULL,'2026-02-15','22:01:35','00:15:00',0,'06',35.42,35.42,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(100,'0100',NULL,1,4,0,NULL,0,NULL,'2026-02-15','22:52:01','00:15:00',0,'07',7.38,7.38,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(101,'0101',NULL,1,4,0,NULL,0,NULL,'2026-02-15','22:54:06','00:15:00',0,'08',7.38,7.38,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(102,'0102',NULL,1,4,0,NULL,0,NULL,'2026-02-15','23:42:08','00:15:00',0,'09',4.43,4.43,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(103,'0103',NULL,1,4,0,NULL,0,NULL,'2026-02-15','00:19:29','00:15:00',0,'01',28.00,28.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(104,'0104',NULL,1,4,0,NULL,0,NULL,'2026-02-15','00:24:14','00:15:00',0,'01',13.00,13.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(105,'0105',NULL,1,4,0,NULL,0,NULL,'2026-02-15','00:48:01','00:15:00',0,'01',4.43,4.43,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(106,'0106',NULL,1,4,0,NULL,0,NULL,'2026-02-15','00:48:33','00:15:00',0,'01',8.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(107,'0107',NULL,1,1,0,NULL,1,NULL,'2026-02-17','09:36:53','00:15:00',0,'01',5.92,5.92,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(108,'0108',NULL,1,1,0,NULL,0,NULL,'2026-02-17','09:38:21','00:15:00',0,'02',15.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(109,'0109',NULL,1,1,0,NULL,0,NULL,'2026-02-17','09:39:09','00:15:00',0,'03',15.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(110,'0110',NULL,1,1,0,NULL,1,NULL,'2026-02-17','09:40:48','00:15:00',0,'04',14.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(111,'0111',NULL,1,1,0,NULL,1,NULL,'2026-02-18','16:49:48','00:15:00',0,'01',4.43,4.43,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(112,'0112',NULL,1,1,0,NULL,1,NULL,'2026-02-19','07:03:17','00:15:00',0,'01',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(113,'0113',NULL,1,1,0,NULL,1,NULL,'2026-02-19','10:01:47','00:15:00',2,'02',4.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(114,'0114',NULL,1,1,0,NULL,0,NULL,'2026-02-19','10:02:03','00:15:00',0,'03',4.00,0.00,'',NULL,1,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(115,'0115',NULL,1,1,0,NULL,1,NULL,'2026-02-19','19:34:38','00:15:00',2,'04',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(116,'0116',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:08:05','00:15:00',0,'05',4.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(117,'0117',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:13:02','00:15:00',0,'06',4.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(118,'0118',NULL,1,1,0,NULL,0,NULL,'2026-02-19','20:13:15','00:15:00',0,'07',4.43,4.43,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(119,'0119',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:25:07','00:15:00',0,'08',4.00,0.00,'',NULL,1,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(120,'0120',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:27:25','00:15:00',0,'09',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(121,'0121',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:30:26','00:15:00',0,'10',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(122,'0122',NULL,1,1,0,NULL,0,NULL,'2026-02-19','20:31:42','00:15:00',0,'11',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(123,'0123',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:34:14','00:15:00',0,'12',4.43,4.43,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(124,'0124',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:42:45','00:15:00',0,'13',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(125,'0125',NULL,1,1,0,NULL,0,NULL,'2026-02-19','20:51:17','00:15:00',0,'14',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(126,'0126',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:53:30','00:15:00',0,'15',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(127,'0127',NULL,1,1,0,NULL,1,NULL,'2026-02-19','20:53:59','00:15:00',0,'16',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(128,'0128',NULL,1,1,0,NULL,0,NULL,'2026-02-19','20:54:31','00:15:00',0,'17',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(129,'0129',NULL,1,1,0,NULL,1,NULL,'2026-02-19','21:00:46','00:15:00',0,'18',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(130,'0130',NULL,1,1,0,NULL,1,NULL,'2026-02-19','21:02:29','00:15:00',0,'19',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(131,'0131',NULL,0,1,0,NULL,1,NULL,'2026-02-19','21:16:49','00:15:00',0,'20',5.90,5.90,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(132,'0132',NULL,0,1,0,NULL,1,NULL,'2026-02-19','21:36:52','00:15:00',0,'21',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(133,'0133',NULL,0,1,0,NULL,1,NULL,'2026-02-19','21:45:38','00:15:00',0,'22',2.95,6.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(134,'0134',NULL,0,1,0,NULL,0,NULL,'2026-02-19','21:46:32','00:15:00',0,'23',2.95,6.00,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(135,'0135',NULL,0,1,0,NULL,1,NULL,'2026-02-20','06:40:48','00:15:00',0,'01',5.90,5.90,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(136,'0136',NULL,0,1,0,NULL,0,NULL,'2026-02-20','06:43:58','00:15:00',0,'02',4.43,4.43,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(137,'0137',NULL,0,1,0,NULL,1,NULL,'2026-02-20','11:34:55','00:15:00',0,'03',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(138,'0138',NULL,0,1,0,NULL,0,NULL,'2026-02-20','11:37:41','00:15:00',0,'04',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(139,'0139',NULL,0,1,0,NULL,0,NULL,'2026-02-20','11:37:54','00:15:00',0,'05',2.95,2.95,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(140,'0140',NULL,0,1,0,NULL,1,NULL,'2026-02-20','13:20:41','00:15:00',0,'06',8.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(141,'0141',NULL,0,1,0,NULL,0,NULL,'2026-02-20','13:21:30','00:15:00',0,'07',4.43,4.43,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(142,'0142',NULL,0,4,0,NULL,0,NULL,'2026-02-21','13:45:07','00:15:00',0,'01',15.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(143,'0143',NULL,0,4,0,NULL,0,NULL,'2026-02-21','13:45:57','00:15:00',0,'02',4.00,0.00,'','',5,1,0,0,NULL,'1790-01-01 01:01:01',0,NULL),(144,'0144',NULL,0,4,0,NULL,0,NULL,'2026-02-21','13:46:39','00:15:00',0,'03',25.09,25.09,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(145,'0145',NULL,0,1,0,NULL,1,NULL,'2026-02-21','13:50:53','00:15:00',0,'04',20.00,0.00,'',NULL,1,0,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL),(146,'0146',NULL,0,1,0,NULL,1,NULL,'2026-02-26','15:01:19','00:15:00',0,'01',14.02,14.02,'',NULL,4,1,NULL,0,NULL,'1790-01-01 01:01:01',0,NULL);
/*!40000 ALTER TABLE `customer_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_type`
--

DROP TABLE IF EXISTS `customer_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_type` (
  `customer_type_id` int NOT NULL AUTO_INCREMENT,
  `customer_type` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `ordering` int DEFAULT '0',
  PRIMARY KEY (`customer_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_type`
--

LOCK TABLES `customer_type` WRITE;
/*!40000 ALTER TABLE `customer_type` DISABLE KEYS */;
INSERT INTO `customer_type` VALUES (1,'Walk In Customer',0),(2,'Online Customer',0),(3,'Third_party_coustomer',0),(4,'Take Way',0),(99,'Dine-in Customers',0);
/*!40000 ALTER TABLE `customer_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `dept_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `parent_id` int NOT NULL,
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (8,'ACCOUNTING',0),(9,'Human Resource',0),(10,'Delivery department',0),(11,'Garage and Parking',0),(12,'Manager',0),(13,'Restaurant',0),(14,'Waiter',13),(15,'Senior Accountant',8),(16,'Kitchen Manager',12),(17,'Chef',13),(18,'Sales Manager',12);
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `duty_type`
--

DROP TABLE IF EXISTS `duty_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `duty_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `duty_type`
--

LOCK TABLES `duty_type` WRITE;
/*!40000 ALTER TABLE `duty_type` DISABLE KEYS */;
INSERT INTO `duty_type` VALUES (1,'Full Time'),(2,'Part Time'),(3,'Contructual'),(4,'Other');
/*!40000 ALTER TABLE `duty_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_config`
--

DROP TABLE IF EXISTS `email_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_config` (
  `email_config_id` int NOT NULL AUTO_INCREMENT,
  `smtp_host` varchar(200) DEFAULT NULL,
  `smtp_port` varchar(200) DEFAULT NULL,
  `smtp_password` varchar(200) DEFAULT NULL,
  `protocol` text NOT NULL,
  `mailpath` text NOT NULL,
  `mailtype` text NOT NULL,
  `sender` text NOT NULL,
  `api_key` varchar(250) DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`email_config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_config`
--

LOCK TABLES `email_config` WRITE;
/*!40000 ALTER TABLE `email_config` DISABLE KEYS */;
INSERT INTO `email_config` VALUES (1,'ssl://smtp.googlemail.com','465','123456','SMTP','/usr/sbin/sendmail','html','ainalcse@gmail.com','22c4c92a-e5a8-4293-b64c-befc9248521e',1);
/*!40000 ALTER TABLE `email_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_attendance`
--

DROP TABLE IF EXISTS `emp_attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_attendance` (
  `att_id` int unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `sign_in` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `sign_out` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `staytime` time DEFAULT NULL,
  PRIMARY KEY (`att_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_attendance`
--

LOCK TABLES `emp_attendance` WRITE;
/*!40000 ALTER TABLE `emp_attendance` DISABLE KEYS */;
/*!40000 ALTER TABLE `emp_attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_benifit`
--

DROP TABLE IF EXISTS `employee_benifit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_benifit` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bnf_cl_code` varchar(100) NOT NULL,
  `bnf_cl_code_des` varchar(250) NOT NULL,
  `bnff_acural_date` date NOT NULL,
  `bnf_status` tinyint NOT NULL,
  `employee_id` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_benifit`
--

LOCK TABLES `employee_benifit` WRITE;
/*!40000 ALTER TABLE `employee_benifit` DISABLE KEYS */;
/*!40000 ALTER TABLE `employee_benifit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_history`
--

DROP TABLE IF EXISTS `employee_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_history` (
  `emp_his_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(30) NOT NULL,
  `pos_id` varchar(30) NOT NULL,
  `first_name` varchar(30) NOT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(30) NOT NULL,
  `email` varchar(32) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `alter_phone` varchar(30) DEFAULT NULL,
  `present_address` varchar(100) DEFAULT NULL,
  `parmanent_address` varchar(100) DEFAULT NULL,
  `picture` text,
  `degree_name` varchar(30) DEFAULT NULL,
  `university_name` varchar(50) DEFAULT NULL,
  `cgp` varchar(30) DEFAULT NULL,
  `passing_year` varchar(30) DEFAULT NULL,
  `company_name` varchar(30) DEFAULT NULL,
  `working_period` varchar(30) DEFAULT NULL,
  `duties` varchar(30) DEFAULT NULL,
  `supervisor` varchar(30) DEFAULT NULL,
  `signature` text,
  `is_admin` int NOT NULL DEFAULT '0',
  `dept_id` int DEFAULT NULL,
  `division_id` int NOT NULL,
  `maiden_name` varchar(50) DEFAULT NULL,
  `state` varchar(30) NOT NULL,
  `city` varchar(30) NOT NULL,
  `zip` int NOT NULL,
  `citizenship` int NOT NULL,
  `duty_type` int NOT NULL,
  `hire_date` date NOT NULL,
  `original_hire_date` date NOT NULL,
  `termination_date` date NOT NULL,
  `termination_reason` text NOT NULL,
  `voluntary_termination` int NOT NULL,
  `rehire_date` date NOT NULL,
  `rate_type` int NOT NULL,
  `rate` float NOT NULL,
  `pay_frequency` int NOT NULL,
  `pay_frequency_txt` varchar(50) NOT NULL,
  `hourly_rate2` float NOT NULL,
  `hourly_rate3` float NOT NULL,
  `home_department` varchar(100) NOT NULL,
  `department_text` varchar(100) NOT NULL,
  `class_code` varchar(50) DEFAULT NULL,
  `class_code_desc` varchar(100) DEFAULT NULL,
  `class_acc_date` date DEFAULT NULL,
  `class_status` tinyint DEFAULT NULL,
  `is_super_visor` int DEFAULT NULL,
  `super_visor_id` varchar(30) NOT NULL,
  `supervisor_report` text NOT NULL,
  `dob` date NOT NULL,
  `gender` int NOT NULL,
  `country` varchar(120) DEFAULT NULL,
  `marital_status` int NOT NULL,
  `ethnic_group` varchar(100) NOT NULL,
  `eeo_class_gp` varchar(100) NOT NULL,
  `ssn` varchar(50) DEFAULT NULL,
  `work_in_state` int NOT NULL,
  `live_in_state` int NOT NULL,
  `home_email` varchar(50) NOT NULL,
  `business_email` varchar(50) NOT NULL,
  `home_phone` varchar(30) NOT NULL,
  `business_phone` varchar(30) NOT NULL,
  `cell_phone` varchar(30) NOT NULL,
  `emerg_contct` varchar(30) NOT NULL,
  `emrg_h_phone` varchar(30) NOT NULL,
  `emrg_w_phone` varchar(30) NOT NULL,
  `emgr_contct_relation` varchar(50) NOT NULL,
  `alt_em_contct` varchar(30) NOT NULL,
  `alt_emg_h_phone` varchar(30) NOT NULL,
  `alt_emg_w_phone` varchar(30) NOT NULL,
  PRIMARY KEY (`emp_his_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_history`
--

LOCK TABLES `employee_history` WRITE;
/*!40000 ALTER TABLE `employee_history` DISABLE KEYS */;
INSERT INTO `employee_history` VALUES (1,'E22R4WPF','6','Waiter',NULL,'','waiter@gmail.com','01700000000',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,14,0,NULL,'0','',0,1,1,'2026-02-06','2026-02-07','2026-02-07','',1,'2026-02-07',2,5000,4,'',0,0,'','',NULL,NULL,NULL,NULL,NULL,'1','','2026-02-01',1,'Bangladesh',1,'','','',1,1,'','','01700000000','','01700000000','01700000000','01700000000','01700000000','','','','');
/*!40000 ALTER TABLE `employee_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_performance`
--

DROP TABLE IF EXISTS `employee_performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_performance` (
  `emp_per_id` int unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `note` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `date` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `note_by` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `number_of_star` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `updated_by` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`emp_per_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_performance`
--

LOCK TABLES `employee_performance` WRITE;
/*!40000 ALTER TABLE `employee_performance` DISABLE KEYS */;
/*!40000 ALTER TABLE `employee_performance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_sal_pay_type`
--

DROP TABLE IF EXISTS `employee_sal_pay_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_sal_pay_type` (
  `emp_sal_pay_type_id` int unsigned NOT NULL,
  `payment_period` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_sal_pay_type`
--

LOCK TABLES `employee_sal_pay_type` WRITE;
/*!40000 ALTER TABLE `employee_sal_pay_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `employee_sal_pay_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_salary_payment`
--

DROP TABLE IF EXISTS `employee_salary_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_salary_payment` (
  `emp_sal_pay_id` int unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `total_salary` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `total_working_minutes` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `working_period` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `payment_due` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `payment_date` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `paid_by` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`emp_sal_pay_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_salary_payment`
--

LOCK TABLES `employee_salary_payment` WRITE;
/*!40000 ALTER TABLE `employee_salary_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `employee_salary_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_salary_setup`
--

DROP TABLE IF EXISTS `employee_salary_setup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_salary_setup` (
  `e_s_s_id` int unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `sal_type` varchar(30) NOT NULL,
  `salary_type_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `amount` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `create_date` date DEFAULT NULL,
  `update_date` datetime(6) DEFAULT NULL,
  `update_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `gross_salary` float NOT NULL,
  PRIMARY KEY (`e_s_s_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_salary_setup`
--

LOCK TABLES `employee_salary_setup` WRITE;
/*!40000 ALTER TABLE `employee_salary_setup` DISABLE KEYS */;
/*!40000 ALTER TABLE `employee_salary_setup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expense`
--

DROP TABLE IF EXISTS `expense`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expense` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `type` varchar(100) NOT NULL,
  `voucher_no` varchar(50) NOT NULL,
  `amount` float NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expense`
--

LOCK TABLES `expense` WRITE;
/*!40000 ALTER TABLE `expense` DISABLE KEYS */;
/*!40000 ALTER TABLE `expense` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expense_item`
--

DROP TABLE IF EXISTS `expense_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expense_item` (
  `id` int NOT NULL AUTO_INCREMENT,
  `expense_item_name` varchar(200) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expense_item`
--

LOCK TABLES `expense_item` WRITE;
/*!40000 ALTER TABLE `expense_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `expense_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facebook_settings`
--

DROP TABLE IF EXISTS `facebook_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facebook_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_id` varchar(100) DEFAULT NULL,
  `app_secret` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facebook_settings`
--

LOCK TABLES `facebook_settings` WRITE;
/*!40000 ALTER TABLE `facebook_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `facebook_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `foodvariable`
--

DROP TABLE IF EXISTS `foodvariable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `foodvariable` (
  `availableID` int NOT NULL AUTO_INCREMENT,
  `foodid` int NOT NULL,
  `availtime` varchar(50) NOT NULL,
  `availday` varchar(30) NOT NULL,
  `is_active` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`availableID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `foodvariable`
--

LOCK TABLES `foodvariable` WRITE;
/*!40000 ALTER TABLE `foodvariable` DISABLE KEYS */;
INSERT INTO `foodvariable` VALUES (1,100,'09:00:00-10:00:00','Monday',0);
/*!40000 ALTER TABLE `foodvariable` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gender`
--

DROP TABLE IF EXISTS `gender`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gender` (
  `id` int NOT NULL AUTO_INCREMENT,
  `gender_name` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gender`
--

LOCK TABLES `gender` WRITE;
/*!40000 ALTER TABLE `gender` DISABLE KEYS */;
INSERT INTO `gender` VALUES (1,'Male'),(2,'Female'),(3,'Other');
/*!40000 ALTER TABLE `gender` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grand_loan`
--

DROP TABLE IF EXISTS `grand_loan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grand_loan` (
  `loan_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `permission_by` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `loan_details` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `amount` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `interest_rate` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `installment` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `installment_period` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `repayment_amount` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `date_of_approve` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `repayment_start_date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_by` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `updated_by` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `loan_status` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`loan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grand_loan`
--

LOCK TABLES `grand_loan` WRITE;
/*!40000 ALTER TABLE `grand_loan` DISABLE KEYS */;
/*!40000 ALTER TABLE `grand_loan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredients`
--

DROP TABLE IF EXISTS `ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ingredient_name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `uom_id` int NOT NULL,
  `stock_qty` decimal(10,2) NOT NULL DEFAULT '0.00',
  `min_stock` decimal(10,2) NOT NULL DEFAULT '1.00',
  `status` int NOT NULL DEFAULT '0' COMMENT '0=kitchenitems,1=otheritems',
  `is_active` tinyint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredients`
--

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_category`
--

DROP TABLE IF EXISTS `item_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_category` (
  `CategoryID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) DEFAULT NULL,
  `CategoryImage` varchar(255) DEFAULT NULL,
  `Position` int DEFAULT NULL,
  `CategoryIsActive` int DEFAULT NULL,
  `offerstartdate` date DEFAULT '0000-00-00',
  `offerendate` date NOT NULL DEFAULT '0000-00-00',
  `isoffer` int DEFAULT '0',
  `parentid` int DEFAULT '0',
  `UserIDInserted` int NOT NULL DEFAULT '0',
  `UserIDUpdated` int NOT NULL DEFAULT '0',
  `UserIDLocked` int NOT NULL DEFAULT '0',
  `DateInserted` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `DateUpdated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `DateLocked` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`CategoryID`)
) ENGINE=MyISAM AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_category`
--

LOCK TABLES `item_category` WRITE;
/*!40000 ALTER TABLE `item_category` DISABLE KEYS */;
INSERT INTO `item_category` VALUES (90,'Sandwiches & Platers ساندوتس صحن','./application/modules/itemmanage/assets/images/2026-02-03/C.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-03 17:15:26','2026-02-10 04:20:07','2026-02-03 17:15:26'),(91,'Hot Beverages مشروبات ساخنة','./application/modules/itemmanage/assets/images/2026-02-03/a.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-03 17:15:57','2026-02-10 04:16:56','2026-02-03 17:15:57'),(92,'Fresh Juices عصيرات طازجة','./application/modules/itemmanage/assets/images/2026-02-03/i.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-03 17:16:53','2026-02-10 04:15:30','2026-02-03 17:16:53'),(93,'Maria\'s Kitchen مارباز كيتشن','./application/modules/itemmanage/assets/images/2026-02-03/i1.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-03 17:19:17','2026-02-10 04:12:44','2026-02-03 17:19:17'),(94,'Pizza بيتزا','./application/modules/itemmanage/assets/images/2026-02-04/2.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-04 12:28:43','2026-02-10 04:11:10','2026-02-04 12:28:43'),(95,'Broast بروست','./application/modules/itemmanage/assets/images/2026-02-04/n.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-04 12:29:47','2026-02-10 04:10:36','2026-02-04 12:29:47'),(96,'Shawarma Items أصناف الشاورما','./application/modules/itemmanage/assets/images/2026-02-04/5.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-04 12:30:32','2026-02-10 04:09:47','2026-02-04 12:30:32'),(97,'Box Meals وجبات بوكس','./application/modules/itemmanage/assets/images/2026-02-04/i.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-04 12:31:33','2026-02-10 04:07:27','2026-02-04 12:31:33'),(98,'Roll & Sandwich Meals وجبة ساندوتش رول','./application/modules/itemmanage/assets/images/2026-02-04/i1.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-04 12:33:08','2026-02-10 04:04:28','2026-02-04 12:33:08'),(99,'Burgers برغر','./application/modules/itemmanage/assets/images/2026-02-04/M.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-04 12:34:02','2026-02-10 03:57:25','2026-02-04 12:34:02'),(100,'Side Dishes أطباق جانبية','./application/modules/itemmanage/assets/images/2026-02-04/v.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-04 14:37:14','2026-02-10 03:56:20','2026-02-04 14:37:14'),(101,'Cold Beverages المشروبات الباردة ','./application/modules/itemmanage/assets/images/2026-02-07/k.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-07 18:12:10','2026-02-09 00:29:25','2026-02-07 18:12:10'),(102,'Nuggets ناجتس','./application/modules/itemmanage/assets/images/2026-02-07/A.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-07 21:40:33','2026-02-09 00:26:51','2026-02-07 21:40:33'),(103,'Mixed Juice عصير الخلطات ','./application/modules/itemmanage/assets/images/2026-02-08/i.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-08 22:58:07','2026-02-10 03:53:31','2026-02-08 22:58:07'),(104,'Water مياه','./application/modules/itemmanage/assets/images/2026-02-15/G.jpg',NULL,1,'0000-00-00','0000-00-00',0,0,1,1,1,'2026-02-15 01:31:54','2026-02-15 01:31:54','2026-02-15 01:31:54');
/*!40000 ALTER TABLE `item_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_foods`
--

DROP TABLE IF EXISTS `item_foods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_foods` (
  `ProductsID` int NOT NULL AUTO_INCREMENT,
  `CategoryID` int NOT NULL,
  `ProductName` varchar(255) DEFAULT NULL,
  `ProductImage` varchar(200) DEFAULT NULL,
  `bigthumb` varchar(255) NOT NULL,
  `medium_thumb` varchar(255) NOT NULL,
  `small_thumb` varchar(255) NOT NULL,
  `component` text,
  `descrip` text,
  `itemnotes` varchar(255) DEFAULT NULL,
  `menutype` varchar(25) DEFAULT NULL,
  `productvat` decimal(10,3) DEFAULT '0.000',
  `special` int NOT NULL DEFAULT '0',
  `OffersRate` int NOT NULL DEFAULT '0' COMMENT '1=offer rate',
  `offerIsavailable` int NOT NULL DEFAULT '0' COMMENT '1=offer available,0=No Offer',
  `offerstartdate` date DEFAULT '0000-00-00',
  `offerendate` date DEFAULT '0000-00-00',
  `Position` int DEFAULT NULL,
  `kitchenid` int NOT NULL,
  `isgroup` int DEFAULT NULL,
  `is_customqty` int DEFAULT '0',
  `cookedtime` time NOT NULL DEFAULT '00:00:00',
  `ProductsIsActive` int DEFAULT NULL,
  `UserIDInserted` int NOT NULL DEFAULT '0',
  `UserIDUpdated` int NOT NULL DEFAULT '0',
  `UserIDLocked` int NOT NULL DEFAULT '0',
  `DateInserted` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `DateUpdated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `DateLocked` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `tax0` text,
  `tax1` text,
  PRIMARY KEY (`ProductsID`)
) ENGINE=InnoDB AUTO_INCREMENT=163 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_foods`
--

LOCK TABLES `item_foods` WRITE;
/*!40000 ALTER TABLE `item_foods` DISABLE KEYS */;
INSERT INTO `item_foods` VALUES (99,90,'TAMIYA طعمية','application/modules/itemmanage/assets/images/maxresdefault1.jpg','application/modules/itemmanage/assets/images/big/maxresdefault1.jpg','application/modules/itemmanage/assets/images/medium/maxresdefault1.jpg','application/modules/itemmanage/assets/images/small/maxresdefault1.jpg','Falafel, Bread, Tomatoes, Lettuce, Tahini Sauce','TAMIYA is a classic falafel sandwich made with fresh vegetables and a choice of sauces for a fulfilling meal.','Vegan, Can be served with extra sauces','19',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,90,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-03 17:43:54','2026-02-14 21:44:44','2026-02-03 17:43:54',NULL,NULL),(100,90,'TAMIYA WITH EGG طعمية مع البيض','application/modules/itemmanage/assets/images/photo.jpg','application/modules/itemmanage/assets/images/big/photo.jpg','application/modules/itemmanage/assets/images/medium/photo.jpg','application/modules/itemmanage/assets/images/small/photo.jpg','Falafel, Bread, Tomatoes, Lettuce, Tahini Sauce, Egg','A delicious sandwich with falafel, eggs, and fresh vegetables.','Vegan option not available','19',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,90,NULL,NULL,'00:08:00',1,1,1,1,'2026-02-03 17:45:29','2026-02-14 21:44:01','2026-02-03 17:45:29',NULL,NULL),(101,90,'BIG NUGGETS SANDWICH ساندوتش ناجتس كبير','application/modules/itemmanage/assets/images/images_(6)1.jpg','application/modules/itemmanage/assets/images/big/images_(6)1.jpg','application/modules/itemmanage/assets/images/medium/images_(6)1.jpg','application/modules/itemmanage/assets/images/small/images_(6)1.jpg','Chicken Nuggets, Bread, Lettuce, Tomatoes, Sauce','A big sandwich with crispy chicken nuggets and fresh veggies.','Can be served with extra sauce','19',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,90,NULL,NULL,'00:07:00',1,1,1,1,'2026-02-03 17:47:11','2026-02-14 20:43:26','2026-02-03 17:47:11',NULL,NULL),(102,100,'MOZZARELLA STICKS أصابع جبنة','application/modules/itemmanage/assets/images/Homemade-Mozzarella-Sticks-Recipe-1-of-1.jpg','application/modules/itemmanage/assets/images/big/Homemade-Mozzarella-Sticks-Recipe-1-of-1.jpg','application/modules/itemmanage/assets/images/medium/Homemade-Mozzarella-Sticks-Recipe-1-of-1.jpg','application/modules/itemmanage/assets/images/small/Homemade-Mozzarella-Sticks-Recipe-1-of-1.jpg','Mozzarella Cheese, Bread, Marinara Sauce','Crispy mozzarella sticks with marinara dipping sauce.','Can be served with extra cheese','19',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-03 17:50:36','2026-02-14 20:32:08','2026-02-03 17:50:36',NULL,NULL),(103,90,'EGG ROLL (Fry+Boil) بيض (مسلوق-مقلي)','application/modules/itemmanage/assets/images/arabic-chicken-shawarma-sandwich-recipe-1747792750.jpg','application/modules/itemmanage/assets/images/big/arabic-chicken-shawarma-sandwich-recipe-1747792750.jpg','application/modules/itemmanage/assets/images/medium/arabic-chicken-shawarma-sandwich-recipe-1747792750.jpg','application/modules/itemmanage/assets/images/small/arabic-chicken-shawarma-sandwich-recipe-1747792750.jpg','Egg, Bread, Lettuce, Sauce','A roll with a fried or boiled egg, served with fresh veggies.','Vegetarian','19',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,90,NULL,NULL,'00:08:00',1,1,1,1,'2026-02-03 17:53:34','2026-02-14 20:31:07','2026-02-03 17:53:34',NULL,NULL),(104,90,'TOONA SANDWICH ساندوتش تونا','application/modules/itemmanage/assets/images/sddefault.jpg','application/modules/itemmanage/assets/images/big/sddefault.jpg','application/modules/itemmanage/assets/images/medium/sddefault.jpg','application/modules/itemmanage/assets/images/small/sddefault.jpg','Tuna, Bread, Lettuce, Tomatoes, Mayo','A sandwich made with fresh tuna and vegetables.','Non-Vegan','19',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,90,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-03 17:55:07','2026-02-14 19:55:03','2026-02-03 17:55:07',NULL,NULL),(105,91,'Coffee قهوة','application/modules/itemmanage/assets/images/istockphoto-505168330-612x6121.jpg','application/modules/itemmanage/assets/images/big/istockphoto-505168330-612x6121.jpg','application/modules/itemmanage/assets/images/medium/istockphoto-505168330-612x6121.jpg','application/modules/itemmanage/assets/images/small/istockphoto-505168330-612x6121.jpg','Coffee','A rich, aromatic coffee to energize your day.','Classic coffee','4',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,91,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:02:25','2026-02-14 19:49:46','2026-02-03 18:02:25',NULL,NULL),(106,91,'Ice Coffee قهوة مثلجة','application/modules/itemmanage/assets/images/istockphoto-505168330-612x612.jpg','application/modules/itemmanage/assets/images/big/istockphoto-505168330-612x612.jpg','application/modules/itemmanage/assets/images/medium/istockphoto-505168330-612x612.jpg','application/modules/itemmanage/assets/images/small/istockphoto-505168330-612x612.jpg','Coffee, Ice, Milk','Cold, refreshing ice coffee perfect for hot days.','Can be served with sugar or no sugar','4',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,91,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:04:20','2026-02-14 19:47:44','2026-02-03 18:04:20',NULL,NULL),(107,91,'Cappuccino كابتشينو','application/modules/itemmanage/assets/images/stock-of-mix-a-cup-coffee-latte-more-motive-top-view-foodgraphy-generative-ai-photo.jpg','application/modules/itemmanage/assets/images/big/stock-of-mix-a-cup-coffee-latte-more-motive-top-view-foodgraphy-generative-ai-photo.jpg','application/modules/itemmanage/assets/images/medium/stock-of-mix-a-cup-coffee-latte-more-motive-top-view-foodgraphy-generative-ai-photo.jpg','application/modules/itemmanage/assets/images/small/stock-of-mix-a-cup-coffee-latte-more-motive-top-view-foodgraphy-generative-ai-photo.jpg','Coffee, Milk, Foam','A creamy cappuccino with rich foam and coffee.','Can be served with extra foam','4',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,91,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-03 18:06:10','2026-02-14 19:42:41','2026-02-03 18:06:10',NULL,NULL),(108,91,'Ice Cappuccino آيس كابتشينو','application/modules/itemmanage/assets/images/images_(2).jpg','application/modules/itemmanage/assets/images/big/images_(2).jpg','application/modules/itemmanage/assets/images/medium/images_(2).jpg','application/modules/itemmanage/assets/images/small/images_(2).jpg','Coffee, Ice, Milk, Foam','A cold cappuccino with rich foam.','Can be served with extra foam','4',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,91,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-03 18:07:44','2026-02-14 19:41:48','2026-02-03 18:07:44',NULL,NULL),(109,91,'Karak Tea شاي كرك','application/modules/itemmanage/assets/images/Karak-Chai-4.jpg','application/modules/itemmanage/assets/images/big/Karak-Chai-4.jpg','application/modules/itemmanage/assets/images/medium/Karak-Chai-4.jpg','application/modules/itemmanage/assets/images/small/Karak-Chai-4.jpg','Tea, Milk, Spices','A spiced tea served with milk for a unique flavor.','Sweetened or unsweetened','9',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,91,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-03 18:10:50','2026-02-14 19:39:11','2026-02-03 18:10:50',NULL,NULL),(110,92,'Pineapple عصير الاناناس','application/modules/itemmanage/assets/images/refreshing-pineapple-juice-with-ice-on-wooden-table-outdoors-photo.jpg','application/modules/itemmanage/assets/images/big/refreshing-pineapple-juice-with-ice-on-wooden-table-outdoors-photo.jpg','application/modules/itemmanage/assets/images/medium/refreshing-pineapple-juice-with-ice-on-wooden-table-outdoors-photo.jpg','application/modules/itemmanage/assets/images/small/refreshing-pineapple-juice-with-ice-on-wooden-table-outdoors-photo.jpg','Pineapple','Refreshing pineapple juice to start your day.','Freshly squeezed','15',0.000,0,0,1,'2026-02-09','2026-03-18',NULL,92,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-03 18:16:46','2026-02-14 19:38:14','2026-02-03 18:16:46',NULL,NULL),(111,92,'Pomegranate عصير الرمان','application/modules/itemmanage/assets/images/images_(2)n.jpg','application/modules/itemmanage/assets/images/big/images_(2)n.jpg','application/modules/itemmanage/assets/images/medium/images_(2)n.jpg','application/modules/itemmanage/assets/images/small/images_(2)n.jpg','Freshly squeezed','A rich, antioxidant-packed pomegranate juice.','Freshly squeezed','15',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,92,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-03 18:18:25','2026-02-14 19:36:57','2026-02-03 18:18:25',NULL,NULL),(112,92,'Orange عصير البرتقال','application/modules/itemmanage/assets/images/images_(4).jpg','application/modules/itemmanage/assets/images/big/images_(4).jpg','application/modules/itemmanage/assets/images/medium/images_(4).jpg','application/modules/itemmanage/assets/images/small/images_(4).jpg','Freshly squeezed','Classic refreshing orange juice.','Freshly squeezed','15',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,92,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:26:27','2026-02-14 19:35:18','2026-02-03 18:26:27',NULL,NULL),(113,92,'Mango عصير مانجو','application/modules/itemmanage/assets/images/mango-juice-recipe.jpg','application/modules/itemmanage/assets/images/big/mango-juice-recipe.jpg','application/modules/itemmanage/assets/images/medium/mango-juice-recipe.jpg','application/modules/itemmanage/assets/images/small/mango-juice-recipe.jpg','Mango','A tropical, sweet mango juice.','Freshly squeezed','15',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,92,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:27:41','2026-02-14 19:34:16','2026-02-03 18:27:41',NULL,NULL),(114,92,'Melon عصير شمام','application/modules/itemmanage/assets/images/images_(5).jpg','application/modules/itemmanage/assets/images/big/images_(5).jpg','application/modules/itemmanage/assets/images/medium/images_(5).jpg','application/modules/itemmanage/assets/images/small/images_(5).jpg','Melon','A refreshing melon juice perfect for hot days.','Freshly squeezed','15',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,92,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:29:09','2026-02-14 19:31:36','2026-02-03 18:29:09',NULL,NULL),(115,92,'Watermelon عصير بطيخ','application/modules/itemmanage/assets/images/watermelon-pineapple-juice.jpg','application/modules/itemmanage/assets/images/big/watermelon-pineapple-juice.jpg','application/modules/itemmanage/assets/images/medium/watermelon-pineapple-juice.jpg','application/modules/itemmanage/assets/images/small/watermelon-pineapple-juice.jpg','Watermelon','A hydrating watermelon juice.','Freshly squeezed','15',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,92,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:30:33','2026-02-14 19:23:37','2026-02-03 18:30:33',NULL,NULL),(116,92,'Avocado عصير أفوكادو','application/modules/itemmanage/assets/images/images_(6).jpg','application/modules/itemmanage/assets/images/big/images_(6).jpg','application/modules/itemmanage/assets/images/medium/images_(6).jpg','application/modules/itemmanage/assets/images/small/images_(6).jpg','Avocado','A creamy avocado juice for a rich taste.','Freshly squeezed','15',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,92,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:32:06','2026-02-14 19:22:32','2026-02-03 18:32:06',NULL,NULL),(117,92,'Guava عصير الجوافة','application/modules/itemmanage/assets/images/images_(7)1.jpg','application/modules/itemmanage/assets/images/big/images_(7)1.jpg','application/modules/itemmanage/assets/images/medium/images_(7)1.jpg','application/modules/itemmanage/assets/images/small/images_(7)1.jpg','Guava','A tangy guava juice for a fresh start.','Freshly squeezed','15',0.000,1,0,1,'2026-02-09','2026-03-18',NULL,92,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-03 18:33:34','2026-02-14 19:19:19','2026-02-03 18:33:34',NULL,NULL),(118,92,'Apple عصير التفاح','application/modules/itemmanage/assets/images/images_(1)1.jpg','application/modules/itemmanage/assets/images/big/images_(1)1.jpg','application/modules/itemmanage/assets/images/medium/images_(1)1.jpg','application/modules/itemmanage/assets/images/small/images_(1)1.jpg','Apple','A sweet, healthy apple juice.','Freshly squeezed','15',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,92,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:35:09','2026-02-14 19:18:07','2026-02-03 18:35:09',NULL,NULL),(119,92,'Cocktail عصير المشكل','application/modules/itemmanage/assets/images/mixed-berries-smoothie_1339-4207.jpg','application/modules/itemmanage/assets/images/big/mixed-berries-smoothie_1339-4207.jpg','application/modules/itemmanage/assets/images/medium/mixed-berries-smoothie_1339-4207.jpg','application/modules/itemmanage/assets/images/small/mixed-berries-smoothie_1339-4207.jpg','Various fruits','A tropical cocktail juice made with various fruits.','Freshly squeezed','15',0.000,1,0,1,'2026-02-09','2026-03-18',NULL,92,NULL,1,'00:05:00',1,1,1,1,'2026-02-03 18:37:28','2026-02-14 21:35:40','2026-02-03 18:37:28',NULL,NULL),(120,95,'Broast Chicken بروست الدجاج','application/modules/itemmanage/assets/images/images_(10).jpg','application/modules/itemmanage/assets/images/big/images_(10).jpg','application/modules/itemmanage/assets/images/medium/images_(10).jpg','application/modules/itemmanage/assets/images/small/images_(10).jpg','Chicken','Fried chicken pieces','Crispy fried chicken','22',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,NULL,'00:12:00',1,1,1,1,'2026-02-03 18:58:57','2026-02-14 19:09:54','2026-02-03 18:58:57',NULL,NULL),(121,94,'Chicken Pizza بيتزا الدجاج','application/modules/itemmanage/assets/images/AR-24878-bbq-chicken-pizza-beauty-4x3-39cd80585ad04941914dca4bd82eae3d.jpg','application/modules/itemmanage/assets/images/big/AR-24878-bbq-chicken-pizza-beauty-4x3-39cd80585ad04941914dca4bd82eae3d.jpg','application/modules/itemmanage/assets/images/medium/AR-24878-bbq-chicken-pizza-beauty-4x3-39cd80585ad04941914dca4bd82eae3d.jpg','application/modules/itemmanage/assets/images/small/AR-24878-bbq-chicken-pizza-beauty-4x3-39cd80585ad04941914dca4bd82eae3d.jpg','Chicken, Dough, Tomato Sauce, Cheese','A delicious pizza with chicken topping','Served with extra cheese','17',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,1,'00:10:00',1,1,1,1,'2026-02-03 19:03:16','2026-02-14 18:59:02','2026-02-03 19:03:16',NULL,NULL),(122,94,'Beef Pizza بيتزا اللحم','application/modules/itemmanage/assets/images/beef-pepper-and-onion-pizza-square.jpg','application/modules/itemmanage/assets/images/big/beef-pepper-and-onion-pizza-square.jpg','application/modules/itemmanage/assets/images/medium/beef-pepper-and-onion-pizza-square.jpg','application/modules/itemmanage/assets/images/small/beef-pepper-and-onion-pizza-square.jpg','Beef, Dough, Tomato Sauce, Cheese','A pizza with juicy beef topping','Served with extra cheese','17',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,1,'00:10:00',1,1,1,1,'2026-02-03 19:04:07','2026-02-14 18:55:50','2026-02-03 19:04:07',NULL,NULL),(126,98,'Beef Kabab Roll Meal وجبة كباب لحم رول','application/modules/itemmanage/assets/images/images_(1)n.jpg','application/modules/itemmanage/assets/images/big/images_(1)n.jpg','application/modules/itemmanage/assets/images/medium/images_(1)n.jpg','application/modules/itemmanage/assets/images/small/images_(1)n.jpg','Beef Kabab, Bread, Salad','Roll with beef kabab and fresh veggies','Add extra beef','21',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,1,'00:10:00',1,1,1,1,'2026-02-03 19:06:52','2026-02-14 18:54:45','2026-02-03 19:06:52',NULL,NULL),(127,97,'Shrimpy Box جمبري بوكس','application/modules/itemmanage/assets/images/ShrimpBox.jpg','application/modules/itemmanage/assets/images/big/ShrimpBox.jpg','application/modules/itemmanage/assets/images/medium/ShrimpBox.jpg','application/modules/itemmanage/assets/images/small/ShrimpBox.jpg','Shrimp, Fries, Sauce','Crispy shrimp served with fries','Can be served with extra sauce','21',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,1,'00:10:00',1,1,1,1,'2026-02-03 19:08:13','2026-02-14 18:39:57','2026-02-03 19:08:13',NULL,NULL),(128,97,'Strips Box استرب بوكس','application/modules/itemmanage/assets/images/unPLX4l7f7G0ToOqrlMxyrbgW.jpg','application/modules/itemmanage/assets/images/big/unPLX4l7f7G0ToOqrlMxyrbgW.jpg','application/modules/itemmanage/assets/images/medium/unPLX4l7f7G0ToOqrlMxyrbgW.jpg','application/modules/itemmanage/assets/images/small/unPLX4l7f7G0ToOqrlMxyrbgW.jpg','Chicken Strips, Fries, Sauce','Chicken strips served with fries','Can be served with extra sauce','21',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-03 19:08:42','2026-02-14 18:38:20','2026-02-03 19:08:42',NULL,NULL),(129,98,'Strips Roll Meal وجبة استربس رول','application/modules/itemmanage/assets/images/r7.jpg','application/modules/itemmanage/assets/images/big/r7.jpg','application/modules/itemmanage/assets/images/medium/r7.jpg','application/modules/itemmanage/assets/images/small/r7.jpg','Chicken Strips, Bread, Salad','Chicken strips rolled with salad and sauce','Extra sauce','21',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,1,'00:10:00',1,1,1,1,'2026-02-03 19:09:54','2026-02-15 01:27:37','2026-02-03 19:09:54',NULL,NULL),(130,98,'Fish Nuggets Meal وجبة ناجتس سمك','application/modules/itemmanage/assets/images/homemade_basa_fish_nuggets-ace7c87549d73a7a7fa89d6b4f7333d0.jpeg','application/modules/itemmanage/assets/images/big/homemade_basa_fish_nuggets-ace7c87549d73a7a7fa89d6b4f7333d0.jpeg','application/modules/itemmanage/assets/images/medium/homemade_basa_fish_nuggets-ace7c87549d73a7a7fa89d6b4f7333d0.jpeg','application/modules/itemmanage/assets/images/small/homemade_basa_fish_nuggets-ace7c87549d73a7a7fa89d6b4f7333d0.jpeg','Fish Nuggets, Fries','Fish nuggets served with fries','Can be served with extra sauce','16',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-03 19:10:27','2026-02-11 22:03:00','2026-02-03 19:10:27',NULL,NULL),(131,99,'Zinger Burger Meal وجبة برجر زنجر','application/modules/itemmanage/assets/images/KFC4507~44122_W5_24_ZINGER_BURGER_MEAL_1200x800.jpg','application/modules/itemmanage/assets/images/big/KFC4507~44122_W5_24_ZINGER_BURGER_MEAL_1200x800.jpg','application/modules/itemmanage/assets/images/medium/KFC4507~44122_W5_24_ZINGER_BURGER_MEAL_1200x800.jpg','application/modules/itemmanage/assets/images/small/KFC4507~44122_W5_24_ZINGER_BURGER_MEAL_1200x800.jpg','Chicken/Beef, Bun, Salad','Zinger burger with crispy chicken or beef patty','On Charcoal','14',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,1,'00:10:00',1,1,1,1,'2026-02-03 19:11:05','2026-02-11 21:57:02','2026-02-03 19:11:05',NULL,NULL),(132,102,'Chicken Nuggets ناجتس الدجاج','application/modules/itemmanage/assets/images/AR-8849-HomemadeChickenNuggets-beauty-4x3-ca915ee936054272af1b506181923c7f.jpg','application/modules/itemmanage/assets/images/big/AR-8849-HomemadeChickenNuggets-beauty-4x3-ca915ee936054272af1b506181923c7f.jpg','application/modules/itemmanage/assets/images/medium/AR-8849-HomemadeChickenNuggets-beauty-4x3-ca915ee936054272af1b506181923c7f.jpg','application/modules/itemmanage/assets/images/small/AR-8849-HomemadeChickenNuggets-beauty-4x3-ca915ee936054272af1b506181923c7f.jpg','Chicken, Coating (flour, spices), Oil for frying','Crispy fried chicken nuggets, perfect for a snack or part of a meal. Served with a choice of sauces for dipping.','Can be served with dipping sauces (e.g., BBQ, Ketchup, Garlic Sauce)','16',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-04 13:11:29','2026-02-10 05:51:17','2026-02-04 13:11:29',NULL,NULL),(133,102,'Nuggets Fish ناجتس السمك','application/modules/itemmanage/assets/images/fishnugg1.jpg','application/modules/itemmanage/assets/images/big/fishnugg1.jpg','application/modules/itemmanage/assets/images/medium/fishnugg1.jpg','application/modules/itemmanage/assets/images/small/fishnugg1.jpg','Fish fillet (typically white fish like cod or haddock), Coating (flour, spices), Oil for frying','Crispy golden fish nuggets made with tender fish fillet, coated in a crunchy layer, and deep-fried to perfection. A great option for seafood lovers.','Served with a side of dipping sauces (e.g., Tartare Sauce, Ketchup)','16',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-04 13:22:17','2026-02-10 05:18:38','2026-02-04 13:22:17',NULL,NULL),(134,96,'Shawarma Sandwich Meal وجبة شاورما ساندويتش','application/modules/itemmanage/assets/images/images_(9).jpg','application/modules/itemmanage/assets/images/big/images_(9).jpg','application/modules/itemmanage/assets/images/medium/images_(9).jpg','application/modules/itemmanage/assets/images/small/images_(9).jpg','Fresh Salad (Tomatoes, Cucumbers, Lettuce, Onions)','A flavorful shawarma sandwich filled with tender, spiced meat (chicken or beef), wrapped in soft pita bread with fresh veggies and your choice of sauce. The meal option comes with a side of crispy fries or a fresh salad, making it a hearty and satisfying choice.','Can be customized with different sauces.','13',0.000,0,0,1,'2026-02-09','2026-03-18',NULL,90,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-04 13:32:23','2026-02-10 04:57:53','2026-02-04 13:32:23',NULL,NULL),(135,98,'Shrimp Sandwich Meal وجبة ساندويتش الروبيان','application/modules/itemmanage/assets/images/Simply-Recipes-Shrimp-Po-Boy-LEAD-22-33ab39c8d49249d688918b1039f72468.jpg','application/modules/itemmanage/assets/images/big/Simply-Recipes-Shrimp-Po-Boy-LEAD-22-33ab39c8d49249d688918b1039f72468.jpg','application/modules/itemmanage/assets/images/medium/Simply-Recipes-Shrimp-Po-Boy-LEAD-22-33ab39c8d49249d688918b1039f72468.jpg','application/modules/itemmanage/assets/images/small/Simply-Recipes-Shrimp-Po-Boy-LEAD-22-33ab39c8d49249d688918b1039f72468.jpg','Fresh Salad (Lettuce, Tomatoes, Onions, Cucumber)','A delightful shrimp sandwich filled with plump, juicy shrimp, perfectly seasoned and served in soft pita or bread. The sandwich is complemented with fresh veggies and a choice of sauce. The meal version includes a side of crispy fries or a fresh salad, making it a complete and satisfying dish.','Can be served with different sauces like garlic, mayo, or spicy sauce.','19',0.000,0,0,1,'2026-02-10','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-04 13:41:19','2026-02-10 04:56:39','2026-02-04 13:41:19',NULL,NULL),(136,97,'Meat Kabab Meal وجبة كباب اللحم','application/modules/itemmanage/assets/images/وجبة_كباب_636591419213065233.jpg','application/modules/itemmanage/assets/images/big/وجبة_كباب_636591419213065233.jpg','application/modules/itemmanage/assets/images/medium/وجبة_كباب_636591419213065233.jpg','application/modules/itemmanage/assets/images/small/وجبة_كباب_636591419213065233.jpg','Meat (Beef or Lamb Kababs, seasoned with spices)','A delicious and hearty meat kabab meal, featuring tender skewers of seasoned beef or lamb kababs, grilled to perfection. Served with a side of fluffy rice, soft flatbread, and fresh salad, topped with a choice of sauce for extra flavor. Optional crispy fries are also included in the meal for a satisfying finish.','Can be served with beef or lamb kababs.','20',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-04 13:45:17','2026-02-10 04:55:03','2026-02-04 13:45:17',NULL,NULL),(137,99,'Beef Burger برجر لحم بقري','application/modules/itemmanage/assets/images/TheUltimateBurgerwBacon_RecipePic.jpg','application/modules/itemmanage/assets/images/big/TheUltimateBurgerwBacon_RecipePic.jpg','application/modules/itemmanage/assets/images/medium/TheUltimateBurgerwBacon_RecipePic.jpg','application/modules/itemmanage/assets/images/small/TheUltimateBurgerwBacon_RecipePic.jpg','Fresh Salad (Lettuce, Tomatoes, Onions, Pickles)','A classic, juicy beef patty grilled to perfection, topped with fresh lettuce, tomatoes, onions, and pickles, all served in a soft, toasted bun. Choose your favorite sauce and add a slice of cheese for extra flavor. The meal option includes a side of crispy fries for a complete and satisfying experience.','Can be served with or without cheese.','14',0.000,0,0,1,'2026-02-10','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-04 13:53:29','2026-02-10 04:54:18','2026-02-04 13:53:29',NULL,NULL),(138,99,'Chicken Burger برجر دجاج','application/modules/itemmanage/assets/images/chicken-burgers-5-of-14.jpg','application/modules/itemmanage/assets/images/big/chicken-burgers-5-of-14.jpg','application/modules/itemmanage/assets/images/medium/chicken-burgers-5-of-14.jpg','application/modules/itemmanage/assets/images/small/chicken-burgers-5-of-14.jpg','Fresh Salad (Lettuce, Tomatoes, Onions, Pickles)','A tender, juicy chicken fillet (grilled or fried) served on a soft, toasted bun with fresh vegetables like lettuce, tomatoes, and pickles. Add your choice of sauce and a slice of cheese for extra flavor. The meal option includes a side of crispy fries, making it a hearty and satisfying choice.','Can be served with grilled or fried chicken fillet.','14',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-04 13:55:53','2026-02-10 04:52:46','2026-02-04 13:55:53',NULL,NULL),(139,99,'Burger Meal وجبة برجر','application/modules/itemmanage/assets/images/f64099b7-8996-4013-bde1-778a9a2603a9.jpg','application/modules/itemmanage/assets/images/big/f64099b7-8996-4013-bde1-778a9a2603a9.jpg','application/modules/itemmanage/assets/images/medium/f64099b7-8996-4013-bde1-778a9a2603a9.jpg','application/modules/itemmanage/assets/images/small/f64099b7-8996-4013-bde1-778a9a2603a9.jpg','Fresh Salad (Lettuce, Tomatoes, Onions, Pickles)','A delicious burger featuring your choice of chicken, beef, or veggie patty, grilled or fried to perfection, and served on a soft, toasted bun. Topped with fresh lettuce, tomatoes, onions, and pickles, and a choice of sauce. The meal includes a side of crispy fries, and you can add a drink for a complete meal experience.','Can be served with kinza and fries','14',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,1,'00:10:00',1,1,1,1,'2026-02-04 13:57:41','2026-02-10 04:52:02','2026-02-04 13:57:41',NULL,NULL),(140,90,'Falafel Plater طبق فلافل','application/modules/itemmanage/assets/images/1671-p-sideboard-platter-a04-w-pop.jpg','application/modules/itemmanage/assets/images/big/1671-p-sideboard-platter-a04-w-pop.jpg','application/modules/itemmanage/assets/images/medium/1671-p-sideboard-platter-a04-w-pop.jpg','application/modules/itemmanage/assets/images/small/1671-p-sideboard-platter-a04-w-pop.jpg','Fresh Salad (Lettuce, Tomatoes, Cucumbers, Onions)','A plate of crispy, golden falafel served with a fresh side salad, soft pita bread, and your choice of dipping sauce. A great vegetarian option for a healthy and filling meal.','Can be served with different sauces.','19',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,90,NULL,1,'00:10:00',1,1,1,1,'2026-02-04 14:40:31','2026-02-10 04:51:11','2026-02-04 14:40:31',NULL,NULL),(141,90,'Cheese & Jam الجبن والمربى','application/modules/itemmanage/assets/images/Pump_Up_the_Jam_and_Cheese.jpg','application/modules/itemmanage/assets/images/big/Pump_Up_the_Jam_and_Cheese.jpg','application/modules/itemmanage/assets/images/medium/Pump_Up_the_Jam_and_Cheese.jpg','application/modules/itemmanage/assets/images/small/Pump_Up_the_Jam_and_Cheese.jpg','Jam (sweet fruit jam, such as strawberry or apricot)','A unique sandwich made with smooth cheese paired with sweet fruit jam, served on soft or toasted bread. The combination of savory cheese and sweet jam creates a delightful contrast of flavors.','A sweet and savory combination of cheese and jam.','19',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,90,NULL,1,'00:10:00',1,1,1,1,'2026-02-04 15:34:14','2026-02-10 04:50:03','2026-02-04 15:34:14',NULL,NULL),(142,90,'Liver Sandwich ساندويتش الكبدة','application/modules/itemmanage/assets/images/images1.jpg','application/modules/itemmanage/assets/images/big/images1.jpg','application/modules/itemmanage/assets/images/medium/images1.jpg','application/modules/itemmanage/assets/images/small/images1.jpg','Fresh Salad (Lettuce, Tomatoes, Onions)','A delicious sandwich made with cooked liver, typically either beef or chicken, and served on soft or toasted bread. The sandwich is complemented by fresh veggies and your choice of sauce, creating a hearty and savory meal.','A rich and savory option, made with tender liver.','19',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,90,NULL,1,'00:10:00',1,1,1,1,'2026-02-04 15:39:27','2026-02-10 04:49:05','2026-02-04 15:39:27',NULL,NULL),(143,90,'Qeema Sandwich ساندوتش القيمه','application/modules/itemmanage/assets/images/maxresdefault.jpg','application/modules/itemmanage/assets/images/big/maxresdefault.jpg','application/modules/itemmanage/assets/images/medium/maxresdefault.jpg','application/modules/itemmanage/assets/images/small/maxresdefault.jpg','Sauce (Garlic Sauce, Tahini, or Chili Sauce)','A savory sandwich filled with seasoned minced meat, typically beef or lamb, served with fresh veggies like lettuce, tomatoes, and onions. The sandwich can be complemented with your choice of sauce, making it a flavorful and filling meal.','Made with flavorful minced meat, cooked with spices.','19',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,90,NULL,NULL,'00:00:00',1,1,1,1,'2026-02-04 15:52:59','2026-02-10 04:46:37','2026-02-04 15:52:59',NULL,NULL),(144,100,'Fries بطاطا مقلية','application/modules/itemmanage/assets/images/50223-homemade-crispy-seasoned-french-fries-VAT-Beauty-4x3-789ecb2eaed34d6e879b9a93dd56a50a.jpg','application/modules/itemmanage/assets/images/big/50223-homemade-crispy-seasoned-french-fries-VAT-Beauty-4x3-789ecb2eaed34d6e879b9a93dd56a50a.jpg','application/modules/itemmanage/assets/images/medium/50223-homemade-crispy-seasoned-french-fries-VAT-Beauty-4x3-789ecb2eaed34d6e879b9a93dd56a50a.jpg','application/modules/itemmanage/assets/images/small/50223-homemade-crispy-seasoned-french-fries-VAT-Beauty-4x3-789ecb2eaed34d6e879b9a93dd56a50a.jpg','Potatoes (sliced into strips)','Crispy, golden fries made from fresh potatoes, seasoned with salt, and fried to perfection. A perfect side dish to complement burgers, sandwiches, or meals.','Can be served with ketchup, mayo, or other dipping sauces.','',0.000,1,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,1,'00:10:00',1,1,1,1,'2026-02-04 15:56:44','2026-02-10 04:41:58','2026-02-04 15:56:44',NULL,NULL),(145,100,'Cheese Fries بطاطا بالجبنة','application/modules/itemmanage/assets/images/1200x1200px_Cheesy_Fries.png','application/modules/itemmanage/assets/images/big/1200x1200px_Cheesy_Fries.png','application/modules/itemmanage/assets/images/medium/1200x1200px_Cheesy_Fries.png','application/modules/itemmanage/assets/images/small/1200x1200px_Cheesy_Fries.png','Melted Cheese (cheddar or processed cheese)','Crispy, golden fries smothered in melted cheese, creating a deliciously cheesy and savory snack. Perfect as a side or a standalone treat for cheese lovers.','Can be served with a variety of cheese sauces.','18',0.000,1,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-04 15:58:28','2026-02-10 04:41:18','2026-02-04 15:58:28',NULL,NULL),(146,91,'Milk Tea / Black Tea / Masala Tea شاي بالحليب / شاي أسود / شاي ماسالا','application/modules/itemmanage/assets/images/a4b613fd5e5be680e407a2b84a396f00.jpg','application/modules/itemmanage/assets/images/big/a4b613fd5e5be680e407a2b84a396f00.jpg','application/modules/itemmanage/assets/images/medium/a4b613fd5e5be680e407a2b84a396f00.jpg','application/modules/itemmanage/assets/images/small/a4b613fd5e5be680e407a2b84a396f00.jpg','Tea Leaves, Milk, Sugar (optional)','Milk Tea is a rich, comforting drink made by brewing strong tea with milk, offering a smooth and creamy texture.  Black Tea is a bold and full-flavored tea, typically served without milk, perfect for those who enjoy a stronger tea taste.  Masala Tea is a spiced tea with flavors of cardamom, cinnamon, and ginger, making it a warming and aromatic beverage for any time of the day.','All these teas are brewed with a selection of high-quality tea leaves, and can be served sweetened or unsweetened. Milk tea is creamy, black tea is bold and robust, and masala tea offers a spiced aromatic blend.','',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,91,NULL,NULL,'00:00:00',1,1,1,1,'2026-02-04 18:06:39','2026-02-10 04:39:50','2026-02-04 18:06:39',NULL,NULL),(147,91,'Ice Milk Tea شاي بالحليب المثلج','application/modules/itemmanage/assets/images/How-to-make-Tea-SQ-480x270.jpg','application/modules/itemmanage/assets/images/big/How-to-make-Tea-SQ-480x270.jpg','application/modules/itemmanage/assets/images/medium/How-to-make-Tea-SQ-480x270.jpg','application/modules/itemmanage/assets/images/small/How-to-make-Tea-SQ-480x270.jpg','Tea (usually black or green), Milk (dairy or plant-based options),Ice,Sugar (optional)','A cool and refreshing iced version of milk tea, made by brewing strong tea and mixing it with milk and ice. It’s a sweet, creamy beverage that’s perfect for hot days, offering the same comfort as traditional milk tea but with a chilled twist.','A refreshing chilled version of milk tea, perfect for hot weather.','',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,91,NULL,NULL,'00:00:00',1,1,1,1,'2026-02-04 18:10:06','2026-02-10 04:38:52','2026-02-04 18:10:06',NULL,NULL),(148,101,'Cold Drinks Pepsi Company مشروبات باردة من شركة بيبسي','application/modules/itemmanage/assets/images/images_(2)1.jpg','application/modules/itemmanage/assets/images/big/images_(2)1.jpg','application/modules/itemmanage/assets/images/medium/images_(2)1.jpg','application/modules/itemmanage/assets/images/small/images_(2)1.jpg','','','','11',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,NULL,'00:00:00',1,1,1,1,'2026-02-07 18:15:33','2026-02-10 04:36:31','2026-02-07 18:15:33',NULL,NULL),(150,96,'Shawarma Plater Arabic صحن شاورما عربي','application/modules/itemmanage/assets/images/images_marias_kitchen_pic.jpg','application/modules/itemmanage/assets/images/big/images_marias_kitchen_pic.jpg','application/modules/itemmanage/assets/images/medium/images_marias_kitchen_pic.jpg','application/modules/itemmanage/assets/images/small/images_marias_kitchen_pic.jpg','','','','13',0.000,0,0,1,'2026-02-07','2026-03-18',NULL,93,NULL,NULL,'00:12:00',1,1,1,1,'2026-02-07 20:51:16','2026-02-10 04:35:15','2026-02-07 20:51:16',NULL,NULL),(151,96,'Shawarma Family Box علبة شاورما عائلية','application/modules/itemmanage/assets/images/images_(1)2.jpg','application/modules/itemmanage/assets/images/big/images_(1)2.jpg','application/modules/itemmanage/assets/images/medium/images_(1)2.jpg','application/modules/itemmanage/assets/images/small/images_(1)2.jpg','','','','13',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:12:00',1,1,1,1,'2026-02-07 22:05:05','2026-02-10 04:34:13','2026-02-07 22:05:05',NULL,NULL),(152,94,'Vegetable Pizza بيتزا خضار','application/modules/itemmanage/assets/images/imagesjjj.jpg','application/modules/itemmanage/assets/images/big/imagesjjj.jpg','application/modules/itemmanage/assets/images/medium/imagesjjj.jpg','application/modules/itemmanage/assets/images/small/imagesjjj.jpg','','','','17',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:12:00',1,1,1,1,'2026-02-07 23:13:48','2026-02-10 04:33:10','2026-02-07 23:13:48',NULL,NULL),(153,101,'Cold Drinks Kinza Company شركة كينزا للمشروبات الباردة','application/modules/itemmanage/assets/images/kinza_185ml_1714055607.jpg','application/modules/itemmanage/assets/images/big/kinza_185ml_1714055607.jpg','application/modules/itemmanage/assets/images/medium/kinza_185ml_1714055607.jpg','application/modules/itemmanage/assets/images/small/kinza_185ml_1714055607.jpg','','','','11',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,92,NULL,NULL,'00:00:00',1,1,1,1,'2026-02-08 00:17:33','2026-02-10 04:31:12','2026-02-08 00:17:33',NULL,NULL),(154,96,'Shawarma With Tortilla شاورما مع تورتيلا','application/modules/itemmanage/assets/images/images2.jpg','application/modules/itemmanage/assets/images/big/images2.jpg','application/modules/itemmanage/assets/images/medium/images2.jpg','application/modules/itemmanage/assets/images/small/images2.jpg','','','','13',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-08 17:44:27','2026-02-10 04:30:11','2026-02-08 17:44:27',NULL,NULL),(155,96,'Shawarma With Samoli شاورما مع سامولي','application/modules/itemmanage/assets/images/images_(4)1.jpg','application/modules/itemmanage/assets/images/big/images_(4)1.jpg','application/modules/itemmanage/assets/images/medium/images_(4)1.jpg','application/modules/itemmanage/assets/images/small/images_(4)1.jpg','','','','13',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-08 18:02:20','2026-02-10 04:29:23','2026-02-08 18:02:20',NULL,NULL),(156,96,'Box Shawarma Burger برجر شاورما بوكس','application/modules/itemmanage/assets/images/images_(5)1.jpg','application/modules/itemmanage/assets/images/big/images_(5)1.jpg','application/modules/itemmanage/assets/images/medium/images_(5)1.jpg','application/modules/itemmanage/assets/images/small/images_(5)1.jpg','','','','13',0.000,0,0,1,'2026-02-08','2026-03-18',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-08 18:39:40','2026-02-10 04:26:56','2026-02-08 18:39:40',NULL,NULL),(157,92,'Juices Bottle عصير جالون','application/modules/itemmanage/assets/images/fishnugg1mmmm.jpg','application/modules/itemmanage/assets/images/big/fishnugg1mmmm.jpg','application/modules/itemmanage/assets/images/medium/fishnugg1mmmm.jpg','application/modules/itemmanage/assets/images/small/fishnugg1mmmm.jpg','','','','15',0.000,0,0,1,'2026-02-09','2026-03-18',NULL,92,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-08 22:19:06','2026-02-09 21:49:10','2026-02-08 22:19:06',NULL,NULL),(158,103,'Watercress Mine لغم الجرجير','application/modules/itemmanage/assets/images/تنزيل_copy.jpg','application/modules/itemmanage/assets/images/big/تنزيل_copy.jpg','application/modules/itemmanage/assets/images/medium/تنزيل_copy.jpg','application/modules/itemmanage/assets/images/small/تنزيل_copy.jpg','','أفكادو ,تمر,جرجير,مكسرات مع حليب','','15',0.000,0,0,1,'2026-02-09','2026-03-18',NULL,92,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-08 23:01:59','2026-02-10 04:25:09','2026-02-08 23:01:59',NULL,NULL),(159,103,'Isfahani أصفهاني','application/modules/itemmanage/assets/images/طريقة_عمل_عصير_مانجا_بالحليب.jpg','application/modules/itemmanage/assets/images/big/طريقة_عمل_عصير_مانجا_بالحليب.jpg','application/modules/itemmanage/assets/images/medium/طريقة_عمل_عصير_مانجا_بالحليب.jpg','application/modules/itemmanage/assets/images/small/طريقة_عمل_عصير_مانجا_بالحليب.jpg','','منجو,موز مع حليب','','15',0.000,0,0,1,'2026-02-09','2026-03-18',NULL,92,NULL,NULL,'00:05:00',1,1,1,1,'2026-02-08 23:13:11','2026-02-10 04:23:03','2026-02-08 23:13:11',NULL,NULL),(160,94,'Cheese Pizza بيتزا جبنة','application/modules/itemmanage/assets/images/cheese-pizza_2295.jpg','application/modules/itemmanage/assets/images/big/cheese-pizza_2295.jpg','application/modules/itemmanage/assets/images/medium/cheese-pizza_2295.jpg','application/modules/itemmanage/assets/images/small/cheese-pizza_2295.jpg','','made with cheese','','17',0.000,0,0,1,'2026-02-09','2026-03-18',NULL,93,NULL,NULL,'00:00:00',1,1,1,1,'2026-02-09 00:17:53','2026-02-09 21:47:30','2026-02-09 00:17:53',NULL,NULL),(161,99,'ZINGER BURGER  زنجر برجر','application/modules/itemmanage/assets/images/zinger-burger.jpg','application/modules/itemmanage/assets/images/big/zinger-burger.jpg','application/modules/itemmanage/assets/images/medium/zinger-burger.jpg','application/modules/itemmanage/assets/images/small/zinger-burger.jpg','','','','14',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,93,NULL,NULL,'00:10:00',1,1,1,1,'2026-02-14 22:06:33','2026-02-14 22:06:33','2026-02-14 22:06:33',NULL,NULL),(162,104,'Water مياه','application/modules/itemmanage/assets/images/GettyImages-488636063-5ab2dbd8a8ff48049cfd36e8ad841ae5.jpg','application/modules/itemmanage/assets/images/big/GettyImages-488636063-5ab2dbd8a8ff48049cfd36e8ad841ae5.jpg','application/modules/itemmanage/assets/images/medium/GettyImages-488636063-5ab2dbd8a8ff48049cfd36e8ad841ae5.jpg','application/modules/itemmanage/assets/images/small/GettyImages-488636063-5ab2dbd8a8ff48049cfd36e8ad841ae5.jpg','','','','11',0.000,0,0,0,'0000-00-00','0000-00-00',NULL,92,NULL,NULL,'00:00:00',1,1,1,1,'2026-02-15 01:34:35','2026-02-15 01:34:35','2026-02-15 01:34:35',NULL,NULL);
/*!40000 ALTER TABLE `item_foods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_advertisement`
--

DROP TABLE IF EXISTS `job_advertisement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_advertisement` (
  `job_adv_id` int unsigned NOT NULL,
  `pos_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `adv_circular_date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `circular_dadeline` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `adv_file` tinytext CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `adv_details` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_advertisement`
--

LOCK TABLES `job_advertisement` WRITE;
/*!40000 ALTER TABLE `job_advertisement` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_advertisement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `language`
--

DROP TABLE IF EXISTS `language`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `language` (
  `id` int NOT NULL AUTO_INCREMENT,
  `phrase` varchar(100) NOT NULL,
  `english` varchar(255) NOT NULL,
  `arabic` text,
  `bangla` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `phrase` (`phrase`)
) ENGINE=InnoDB AUTO_INCREMENT=2347 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `language`
--

LOCK TABLES `language` WRITE;
/*!40000 ALTER TABLE `language` DISABLE KEYS */;
INSERT INTO `language` VALUES (2,'login','Login','تسجيل الدخول','লগইন'),(3,'email','Email Address','البريد الإلكتروني','ইমেইল ঠিকানা'),(4,'password','Password','كلمة المرور','পাসওয়ার্ড'),(5,'reset','Reset','إعادة تعيين','রিসেট'),(6,'dashboard','Dashboard','لوحة التحكم','ড্যাশবোর্ড'),(7,'home','Home','الرئيسية','হোম'),(8,'profile','Profile','الملف الشخصي','প্রোফাইল'),(9,'profile_setting','Profile Setting','إعدادات الملف الشخصي','প্রোফাইল সেটিং'),(10,'firstname','First Name','الاسم الأول','নামের প্রথম অংশ'),(11,'lastname','Last Name','اسم العائلة','নামের শেষ অংশ'),(12,'about','About','حول','সম্পর্কে'),(13,'preview','Preview','معاينة','প্রিভিউ'),(14,'image','Image','صورة','ছবি'),(15,'save','Save','حفظ','সংরক্ষণ'),(16,'upload_successfully','Upload Successfully!','تم الرفع بنجاح','সফলভাবে আপলোড হয়েছে!'),(17,'user_added_successfully','User Added Successfully!','تمت إضافة المستخدم بنجاح','ব্যবহারকারী সফলভাবে যোগ হয়েছে!'),(18,'please_try_again','Please Try Again...','يرجى المحاولة مرة أخرى','অনুগ্রহ করে আবার চেষ্টা করুন...'),(19,'inbox_message','Inbox Messages','الرسائل الواردة','ইনবক্স বার্তা'),(20,'sent_message','Sent Message','الرسائل المرسلة','প্রেরিত বার্তা'),(21,'message_details','Message Details','تفاصيل الرسالة','বার্তার বিস্তারিত'),(22,'new_message','New Message','رسالة جديدة','নতুন বার্তা'),(23,'receiver_name','Receiver Name','اسم المستلم','প্রাপকের নাম'),(24,'sender_name','Sender Name','اسم المرسل','প্রেরকের নাম'),(25,'subject','Subject','الموضوع','বিষয়'),(26,'message','Message','رسالة','বার্তা'),(27,'message_sent','Message Sent!','تم إرسال الرسالة','বার্তা পাঠানো হয়েছে!'),(28,'ip_address','IP Address','عنوان IP','আইপি ঠিকানা'),(29,'last_login','Last Login','آخر تسجيل دخول','সর্বশেষ লগইন'),(30,'last_logout','Last Logout','آخر تسجيل خروج','সর্বশেষ লগআউট'),(31,'status','Status','الحالة','স্ট্যাটাস'),(33,'send','Send','إرسال','পাঠান'),(34,'date','Date','التاريخ','তারিখ'),(35,'action','Action','إجراء','অ্যাকশন'),(36,'sl_no','SL No.','رقم تسلسلي','ক্রমিক নং'),(37,'are_you_sure','Are You Sure ? ','هل أنت متأكد؟','আপনি কি নিশ্চিত?'),(38,'application_setting','Application Setting','إعدادات التطبيق','অ্যাপ্লিকেশন সেটিং'),(39,'application_title','Application Title','عنوان التطبيق','অ্যাপ্লিকেশনের শিরোনাম'),(41,'phone','Phone','الهاتف','ফোন'),(42,'favicon','Favicon','أيقونة الموقع','ফ্যাভিকন'),(43,'logo','Logo','الشعار','লোগো'),(44,'language','Language','اللغة','ভাষা'),(45,'left_to_right','Left To Right','من اليسار إلى اليمين','বাম থেকে ডানে'),(46,'right_to_left','Right To Left','من اليمين إلى اليسار','ডান থেকে বামে'),(47,'footer_text','Footer Text','نص التذييل','ফুটার টেক্সট'),(48,'site_align','Application Alignment','محاذاة التطبيق','অ্যাপ্লিকেশন এলাইনমেন্ট'),(49,'welcome_back','Welcome Back!','مرحبًا بعودتك!','স্বাগতম আবার!'),(50,'please_contact_with_admin','Please Contact With Admin','يرجى التواصل مع المسؤول','অনুগ্রহ করে অ্যাডমিনের সাথে যোগাযোগ করুন'),(51,'incorrect_email_or_password','Incorrect Email/Password','البريد الإلكتروني أو كلمة المرور غير صحيحة','ইমেইল বা পাসওয়ার্ড ভুল'),(52,'select_option','Select Option','اختر خيار','অপশন নির্বাচন করুন'),(53,'ftp_setting','Data Synchronize [FTP Setting]','مزامنة البيانات [إعدادات FTP]','ডাটা সিঙ্ক্রোনাইজ [FTP সেটিং]'),(54,'hostname','Host Name','اسم المضيف','হোস্ট নাম'),(55,'username','User Name','اسم المستخدم','ইউজার নাম'),(56,'ftp_port','FTP Port','منفذ FTP','FTP পোর্ট'),(57,'ftp_debug','FTP Debug','تصحيح FTP','FTP ডিবাগ'),(58,'project_root','Project Root','جذر المشروع','প্রজেক্ট রুট'),(59,'update_successfully','Update Successfully','تم التحديث بنجاح','সফলভাবে আপডেট হয়েছে'),(60,'save_successfully','Save Successfully!','تم الحفظ بنجاح','সফলভাবে সংরক্ষণ হয়েছে!'),(61,'delete_successfully','Delete Successfully!','تم الحذف بنجاح','সফলভাবে মুছে ফেলা হয়েছে!'),(62,'internet_connection','Internet Connection','اتصال الإنترنت','ইন্টারনেট সংযোগ'),(63,'ok','Okay','حسنًا','ঠিক আছে'),(64,'not_available','Not Available','غير متوفر','উপলব্ধ নয়'),(65,'available','Available','متوفر','উপলব্ধ'),(66,'outgoing_file','Outgoing File','ملف صادر','আউটগোয়িং ফাইল'),(67,'incoming_file','Incoming File','ملف وارد','ইনকামিং ফাইল'),(68,'data_synchronize','Data Synchronize','مزامنة البيانات','ডাটা সিঙ্ক্রোনাইজ'),(69,'unable_to_upload_file_please_check_configuration','Unable to upload file! please check configuration','تعذر رفع الملف! يرجى التحقق من الإعدادات','ফাইল আপলোড করা যায়নি! কনফিগারেশন চেক করুন'),(70,'please_configure_synchronizer_settings','Please configure synchronizer settings','يرجى تكوين إعدادات المزامنة','সিঙ্ক্রোনাইজার সেটিং কনফিগার করুন'),(71,'download_successfully','Download Successfully','تم التنزيل بنجاح','সফলভাবে ডাউনলোড হয়েছে'),(72,'unable_to_download_file_please_check_configuration','Unable to download file! please check configuration','تعذر تنزيل الملف! يرجى التحقق من الإعدادات','ফাইল ডাউনলোড করা যায়নি! কনফিগারেশন চেক করুন'),(73,'data_import_first','Data Import First','استيراد البيانات أولاً','প্রথমে ডাটা ইমপোর্ট করুন'),(74,'data_import_successfully','Data Import Successfully!','تم استيراد البيانات بنجاح','ডাটা সফলভাবে ইমপোর্ট হয়েছে!'),(75,'unable_to_import_data_please_check_config_or_sql_file','Unable to Import Data! Please Check Configuration / SQL File.','تعذر استيراد البيانات! يرجى التحقق من الإعدادات أو ملف SQL','ডাটা ইমপোর্ট করা যায়নি! কনফিগারেশন বা SQL ফাইল চেক করুন'),(76,'download_data_from_server','Download Data from Server','تنزيل البيانات من الخادم','সার্ভার থেকে ডাটা ডাউনলোড করুন'),(77,'data_import_to_database','Data Import To Database','استيراد البيانات إلى قاعدة البيانات','ডাটাবেজে ডাটা ইমপোর্ট করুন'),(79,'data_upload_to_server','Data Upload to Server','رفع البيانات إلى الخادم','সার্ভারে ডাটা আপলোড করুন'),(81,'ooops_something_went_wrong',' Ops Something Went Wrong...','عذرًا حدث خطأ ما','উফ! কিছু ভুল হয়েছে...'),(82,'module_permission_list','Module Permission List','قائمة أذونات الوحدة','মডিউল পারমিশন তালিকা'),(83,'user_permission','User Permission','أذونات المستخدم','ইউজার পারমিশন'),(84,'add_module_permission','Add Module Permission','إضافة إذن وحدة','মডিউল পারমিশন যোগ করুন'),(85,'module_permission_added_successfully','Module Permission Added Successfully!','تمت إضافة إذن الوحدة بنجاح','মডিউল পারমিশন সফলভাবে যোগ হয়েছে!'),(86,'update_module_permission','Update Module Permission','تحديث إذن الوحدة','মডিউল পারমিশন আপডেট করুন'),(87,'download','Download','تنزيل','ডাউনলোড'),(88,'module_name','Module Name','اسم الوحدة','মডিউলের নাম'),(89,'create','Create','إنشاء','তৈরি'),(90,'read','Read','قراءة','পড়ুন'),(91,'update','Update','تحديث','আপডেট'),(92,'delete','Delete','حذف','মুছুন'),(93,'module_list','Module List','قائمة الوحدات','মডিউল তালিকা'),(94,'add_module','Add Module','إضافة وحدة','মডিউল যোগ করুন'),(95,'directory','Module Directory','دليل الوحدة','মডিউল ডিরেক্টরি'),(96,'description','Description','الوصف','বর্ণনা'),(97,'image_upload_successfully','Image Upload Successfully!','تم رفع الصورة بنجاح','ছবি সফলভাবে আপলোড হয়েছে!'),(98,'module_added_successfully','Module Added Successfully','تمت إضافة الوحدة بنجاح','মডিউল সফলভাবে যোগ হয়েছে'),(99,'inactive','Inactive','غير نشط','নিষ্ক্রিয়'),(100,'active','Active','نشط','সক্রিয়'),(101,'user_list','User List','قائمة المستخدمين','ব্যবহারকারী তালিকা'),(102,'see_all_message','See All Messages','عرض جميع الرسائل','সব বার্তা দেখুন'),(103,'setting','Setting','الإعدادات','সেটিং'),(104,'logout','Logout','تسجيل الخروج','লগআউট'),(105,'admin','Admin','مسؤول','অ্যাডমিন'),(106,'add_user','Add User','إضافة مستخدم','ব্যবহারকারী যোগ করুন'),(107,'user','User','مستخدم','ব্যবহারকারী'),(108,'module','Module','وحدة','মডিউল'),(109,'new','New','جديد','নতুন'),(110,'inbox','Inbox','الوارد','ইনবক্স'),(111,'sent','Sent','المرسل','প্রেরিত'),(112,'synchronize','Synchronize','مزامنة','সিঙ্ক্রোনাইজ'),(113,'data_synchronizer','Data Synchronizer','مزامن البيانات','ডাটা সিঙ্ক্রোনাইজার'),(114,'module_permission','Module Permission','إذن الوحدة','মডিউল পারমিশন'),(115,'backup_now','Backup Now!','نسخ احتياطي الآن','এখনই ব্যাকআপ নিন'),(116,'restore_now','Restore Now!','استعادة الآن','এখনই রিস্টোর করুন'),(117,'backup_and_restore','Backup and Restore','النسخ الاحتياطي والاستعادة','ব্যাকআপ এবং রিস্টোর'),(118,'captcha','Captcha Word','كلمة التحقق','ক্যাপচা শব্দ'),(119,'database_backup','Database Backup','نسخ احتياطي لقاعدة البيانات','ডাটাবেজ ব্যাকআপ'),(120,'restore_successfully','Restore Successfully','تمت الاستعادة بنجاح','সফলভাবে রিস্টোর হয়েছে'),(121,'backup_successfully','Backup Successfully','تم النسخ الاحتياطي بنجاح','সফলভাবে ব্যাকআপ হয়েছে'),(122,'filename','File Name','اسم الملف','ফাইলের নাম'),(123,'file_information','File Information','معلومات الملف','ফাইলের তথ্য'),(125,'backup_date','Backup Date','تاريخ النسخ الاحتياطي','ব্যাকআপের তারিখ'),(126,'overwrite','Overwrite','الكتابة فوق','ওভাররাইট'),(127,'invalid_file','Invalid File!','ملف غير صالح','অবৈধ ফাইল'),(128,'invalid_module','Invalid Module','وحدة غير صالحة','অবৈধ মডিউল'),(129,'remove_successfully','Remove Successfully!','تمت الإزالة بنجاح','সফলভাবে অপসারণ হয়েছে'),(130,'install','Install','تثبيت','ইনস্টল'),(131,'uninstall','Uninstall','إلغاء التثبيت','আনইনস্টল'),(132,'tables_are_not_available_in_database','Tables are not available in database.sql','الجداول غير متوفرة في database.sql','database.sql এ টেবিল পাওয়া যায়নি'),(133,'no_tables_are_registered_in_config','No tables are registered in config.php','لا توجد جداول مسجلة في config.php','config.php তে কোনো টেবিল নিবন্ধিত নেই'),(134,'enquiry','Enquiry','استفسار','জিজ্ঞাসা'),(135,'read_unread','Read/Unread','مقروء/غير مقروء','পড়া/না পড়া'),(136,'enquiry_information','Enquiry Information','معلومات الاستفسار','জিজ্ঞাসার তথ্য'),(137,'user_agent','User Agent','وكيل المستخدم','ইউজার এজেন্ট'),(138,'checked_by','Checked By','تم التحقق بواسطة','যাচাই করেছেন'),(139,'new_enquiry','New Enquiry','استفسار جديد','নতুন জিজ্ঞাসা'),(140,'crud','Crud','عمليات CRUD','ক্রাড অপারেশন'),(141,'view','View','عرض','দেখুন'),(144,'ph','Phone','هاتف','ফোন'),(145,'cid','SL No','رقم تسلسلي','ক্রমিক নং'),(146,'view_atn','Attendance View','عرض الحضور','উপস্থিতি দেখুন'),(147,'mang','Employee Management','إدارة الموظفين','কর্মচারী ব্যবস্থাপনা'),(148,'designation','Designation','المسمى الوظيفي','পদবী'),(149,'test','Test','اختبار','টেস্ট'),(150,'sl','SL','رقم','ক্রমিক'),(151,'bdtask','BDTASK','BDTASK','বিডিটাস্ক'),(152,'practice','Practice','ممارسة','অনুশীলন'),(153,'branch_name','Branch Name','اسم الفرع','শাখার নাম'),(154,'chairman_name','Chairman','رئيس مجلس الإدارة','চেয়ারম্যান'),(155,'b_photo','Photo','صورة','ছবি'),(156,'b_address','Address','العنوان','ঠিকানা'),(157,'position','Designation','المنصب','পদবী'),(158,'advertisement','Advertisement','إعلان','বিজ্ঞাপন'),(159,'position_name','Position','المنصب','পদ'),(160,'position_details','Details','تفاصيل','বিস্তারিত'),(161,'circularprocess','Recruitment','التوظيف','নিয়োগ'),(162,'pos_id','Position','المنصب','পদ'),(163,'adv_circular_date','Publish Date','تاريخ النشر','প্রকাশের তারিখ'),(164,'circular_dadeline','Deadline','الموعد النهائي','শেষ তারিখ'),(165,'adv_file','Documents','مستندات','ডকুমেন্ট'),(166,'adv_details','Details','تفاصيل','বিস্তারিত'),(167,'attendance','Attendance','الحضور','উপস্থিতি'),(168,'employee','Employee','موظف','কর্মচারী'),(169,'emp_id','Employee Name','اسم الموظف','কর্মচারীর নাম'),(170,'sign_in','Sign In','تسجيل الدخول','সাইন ইন'),(171,'sign_out','Sign Out','تسجيل الخروج','সাইন আউট'),(172,'staytime','Stay Time','مدة البقاء','অবস্থানের সময়'),(173,'abc','abc','abc','abc'),(174,'first_name','First Name','الاسم الأول','নামের প্রথম অংশ'),(175,'last_name','Last Name','اسم العائلة','নামের শেষ অংশ'),(176,'alter_phone','Alternative Phone','هاتف بديل','বিকল্প ফোন'),(177,'present_address','Present Address','العنوان الحالي','বর্তমান ঠিকানা'),(178,'parmanent_address','Permanent Address','العنوان الدائم','স্থায়ী ঠিকানা'),(179,'candidateinfo','Candidate Info','معلومات المرشح','প্রার্থীর তথ্য'),(180,'add_advertisement','Add Advertisement','إضافة إعلان','বিজ্ঞাপন যোগ করুন'),(181,'advertisement_list','Manage Advertisement ','إدارة الإعلانات','বিজ্ঞাপন পরিচালনা'),(182,'candidate_basic_info','Candidate Information','معلومات المرشح','প্রার্থীর তথ্য'),(183,'can_basicinfo_list','Manage Candidate','إدارة المرشحين','প্রার্থী পরিচালনা'),(184,'add_canbasic_info','Add New Candidate','إضافة مرشح جديد','নতুন প্রার্থী যোগ করুন'),(185,'candidate_education_info','Candidate Educational Info','المعلومات التعليمية للمرشح','প্রার্থীর শিক্ষাগত তথ্য'),(186,'can_educationinfo_list','Candidate Edu Info List','قائمة تعليم المرشح','প্রার্থীর শিক্ষা তালিকা'),(187,'add_edu_info','Add Educational Info','إضافة معلومات تعليمية','শিক্ষাগত তথ্য যোগ করুন'),(188,'can_id','Candidate Id','معرف المرشح','প্রার্থীর আইডি'),(189,'degree_name','Obtained Degree','الدرجة العلمية','প্রাপ্ত ডিগ্রি'),(190,'university_name','University','الجامعة','বিশ্ববিদ্যালয়'),(191,'cgp','CGPA','المعدل التراكمي','সিজিপিএ'),(192,'comments','Comments','تعليقات','মন্তব্য'),(193,'signature','Signature','التوقيع','স্বাক্ষর'),(194,'candidate_workexperience','Candidate Work Experience','خبرة العمل للمرشح','প্রার্থীর কাজের অভিজ্ঞতা'),(195,'can_workexperience_list','Work Experience List','قائمة الخبرات','কাজের অভিজ্ঞতার তালিকা'),(196,'add_can_experience','Add Work Experience','إضافة خبرة عمل','কাজের অভিজ্ঞতা যোগ করুন'),(197,'company_name','Company Name','اسم الشركة','কোম্পানির নাম'),(198,'working_period','Working Period','فترة العمل','কাজের সময়কাল'),(199,'duties','Duties','المهام','দায়িত্ব'),(200,'supervisor','Supervisor','المشرف','সুপারভাইজার'),(201,'candidate_workexpe','Candidate Work Experience','خبرة عمل المرشح','প্রার্থীর কাজের অভিজ্ঞতা'),(202,'candidate_shortlist','Candidate Shortlist','قائمة المرشحين المختصرة','প্রার্থীর সংক্ষিপ্ত তালিকা'),(203,'shortlist_view','Manage Shortlist','إدارة القائمة المختصرة','সংক্ষিপ্ত তালিকা পরিচালনা'),(204,'add_shortlist','Add Shortlist','إضافة إلى القائمة المختصرة','সংক্ষিপ্ত তালিকায় যোগ করুন'),(205,'date_of_shortlist','Shortlist Date','تاريخ القائمة المختصرة','সংক্ষিপ্ত তালিকার তারিখ'),(206,'interview_date','Interview Date','تاريخ المقابلة','সাক্ষাৎকারের তারিখ'),(207,'submit','Submit','إرسال','জমা দিন'),(208,'candidate_id','Your ID','هويتك','আপনার আইডি'),(209,'job_adv_id','Job Position','المسمى الوظيفي','চাকরির পদ'),(210,'sequence','Sequence','تسلسل','ক্রম'),(211,'candidate_interview','Interview','مقابلة','সাক্ষাৎকার'),(212,'interview_list','Interview list','قائمة المقابلات','সাক্ষাৎকারের তালিকা'),(213,'add_interview','Add interview','إضافة مقابلة','সাক্ষাৎকার যোগ করুন'),(214,'interviewer_id','Interviewer','المجري للمقابلة','সাক্ষাৎকার গ্রহণকারী'),(215,'interview_marks','Viva Marks','درجات المقابلة الشفهية','ভাইভা নম্বর'),(216,'written_total_marks','Written Total Marks','إجمالي درجات الاختبار التحريري','লিখিত মোট নম্বর'),(217,'mcq_total_marks','MCQ Total Marks','إجمالي درجات الاختيار من متعدد','MCQ মোট নম্বর'),(218,'recommandation','Recommendation','توصية','সুপারিশ'),(219,'selection','Selection','اختيار','নির্বাচন'),(220,'details','Details','تفاصيل','বিস্তারিত'),(221,'candidate_selection','Candidate Selection','اختيار المرشحين','প্রার্থী নির্বাচন'),(222,'selection_list','Selection List','قائمة الاختيار','নির্বাচন তালিকা'),(223,'add_selection','Add Selection','إضافة اختيار','নির্বাচন যোগ করুন'),(224,'employee_id','Employee Id','رقم الموظف','কর্মচারী আইডি'),(225,'position_id','1','1','১'),(226,'selection_terms','Selection Terms','شروط الاختيار','নির্বাচনের শর্তাবলী'),(227,'total_marks','Total Marks','إجمالي الدرجات','মোট নম্বর'),(228,'photo','Picture','صورة','ছবি'),(229,'your_id','Your ID','هويتك','আপনার আইডি'),(230,'change_image','Change Photo','تغيير الصورة','ছবি পরিবর্তন করুন'),(231,'picture','Photograph','صورة فوتوغرافية','আলোকচিত্র'),(232,'ad','Add','إضافة','যোগ করুন'),(233,'write_y_p_info','Write Your Personal Information','اكتب معلوماتك الشخصية','আপনার ব্যক্তিগত তথ্য লিখুন'),(234,'emp_position','Employee Position','منصب الموظف','কর্মচারীর পদ'),(235,'add_pos','Add Position','إضافة منصب','পদ যোগ করুন'),(236,'list_pos','List of Position','قائمة المناصب','পদের তালিকা'),(237,'emp_salary_stup','Employee Salary Setup','إعداد راتب الموظف','কর্মচারীর বেতন সেটআপ'),(238,'add_salary_stup','Add Salary Setup','إضافة إعداد راتب','বেতন সেটআপ যোগ করুন'),(239,'list_salarystup','List of Salary Setup','قائمة إعدادات الرواتب','বেতন সেটআপের তালিকা'),(240,'emp_sal_name','Salary Name','اسم الراتب','বেতনের নাম'),(241,'emp_sal_type','Salary Type','نوع الراتب','বেতনের ধরন'),(242,'emp_performance','Employee Performance','أداء الموظف','কর্মচারীর দক্ষতা'),(243,'add_performance','Add Performance','إضافة أداء','দক্ষতা যোগ করুন'),(244,'list_performance','List of Performance','قائمة الأداء','দক্ষতার তালিকা'),(245,'note','Note','ملاحظة','নোট'),(246,'note_by','Note By','ملاحظة من قبل','নোট দিয়েছেন'),(247,'number_of_star','Number of Star','عدد النجوم','তারকা সংখ্যা'),(248,'updated_by','Updated By','تم التحديث بواسطة','হালনাগাদ করেছেন'),(249,'emp_sal_payment','Manage Employee Salary','إدارة رواتب الموظفين','কর্মচারীর বেতন পরিচালনা'),(250,'add_payment','Add Payment','إضافة دفع','পেমেন্ট যোগ করুন'),(251,'list_payment','List of payment','قائمة المدفوعات','পেমেন্ট তালিকা'),(252,'total_salary','Total Salary','إجمالي الراتب','মোট বেতন'),(253,'total_working_minutes','Working Hour','ساعات العمل','কাজের সময়'),(254,'payment_due','Payment Type','نوع الدفع','পেমেন্টের ধরন'),(255,'payment_date','Date','تاريخ','তারিখ'),(256,'paid_by','Paid By','دفع بواسطة','পরিশোধ করেছেন'),(257,'view_employee_payment','Employee Payment List','قائمة مدفوعات الموظفين','কর্মচারীর পেমেন্ট তালিকা'),(258,'sal_payment_type','Salary Payment Type','نوع دفع الراتب','বেতন পেমেন্টের ধরন'),(259,'add_payment_type','Add Payment Type','إضافة نوع دفع','পেমেন্টের ধরন যোগ করুন'),(260,'list_payment_type','List of Payment Type','قائمة أنواع الدفع','পেমেন্টের ধরনের তালিকা'),(261,'payment_period','Payment Period','فترة الدفع','পেমেন্টের সময়কাল'),(262,'payment_type','Payment Type','نوع الدفع','পেমেন্টের ধরন'),(263,'time','Punch Time','وقت تسجيل الدخول','পাঞ্চ টাইম'),(264,'shift','Shift','مناوبة','শিফট'),(265,'location','Location','موقع','অবস্থান'),(266,'logtype','Log Type','نوع السجل','লগ টাইপ'),(267,'branch','Location','فرع / موقع','শাখা / অবস্থান'),(268,'student','Students','طلاب','ছাত্রছাত্রী'),(269,'csv','CSV','CSV','CSV'),(270,'save_successfull','Your Data Save Successfully','تم حفظ بياناتك بنجاح','আপনার তথ্য সফলভাবে সংরক্ষিত হয়েছে'),(271,'successfully_updated','Your Data Successfully Updated','تم تحديث بياناتك بنجاح','আপনার তথ্য সফলভাবে হালনাগাদ হয়েছে'),(272,'atn_form','Attendance Form','نموذج الحضور','উপস্থিতি ফরম'),(273,'atn_report','Attendance Report','تقرير الحضور','উপস্থিতি রিপোর্ট'),(274,'end_date','To','إلى','পর্যন্ত'),(275,'start_date','From','من','থেকে'),(276,'done','Done','تم','সম্পন্ন'),(277,'employee_id_se','Write Employee Id or name here ','اكتب رقم الموظف أو اسمه هنا','এখানে কর্মচারীর আইডি বা নাম লিখুন'),(278,'attendance_repor','Attendance Report','تقرير الحضور','উপস্থিতি রিপোর্ট'),(279,'e_time','End Time','وقت الانتهاء','শেষ সময়'),(280,'s_time','Start Time','وقت البدء','শুরুর সময়'),(281,'atn_datewiserer','Date Wise Report','تقرير حسب التاريخ','তারিখ অনুযায়ী রিপোর্ট'),(282,'atn_report_id','Date And Id base Report','تقرير حسب التاريخ والرقم','তারিখ ও আইডি ভিত্তিক রিপোর্ট'),(283,'atn_report_time','Date And Time report','تقرير حسب التاريخ والوقت','তারিখ ও সময় রিপোর্ট'),(284,'payroll','Payroll','كشف الرواتب','পে-রোল'),(285,'loan','Loan','قرض','ঋণ'),(286,'loan_grand','Grant Loan','منح قرض','ঋণ প্রদান'),(287,'add_loan','Add Loan','إضافة قرض','ঋণ যোগ করুন'),(288,'loan_list','List of Loan','قائمة القروض','ঋণের তালিকা'),(289,'loan_details','Loan Details','تفاصيل القرض','ঋণের বিস্তারিত'),(290,'amount','Amount','مبلغ','পরিমাণ'),(291,'interest_rate','Interest Percentage','نسبة الفائدة','সুদের হার'),(292,'installment_period','Installment Period','فترة التقسيط','কিস্তির সময়কাল'),(293,'repayment_amount','Repayment Total','إجمالي السداد','মোট পরিশোধের পরিমাণ'),(294,'date_of_approve','Approved Date','تاريخ الموافقة','অনুমোদনের তারিখ'),(295,'repayment_start_date','Repayment From','بداية السداد من','পরিশোধ শুরুর তারিখ'),(296,'permission_by','Permitted By','مسموح به من قبل','অনুমতি দিয়েছেন'),(297,'grand','Grand','منح','প্রদান'),(298,'installment','Installment','قسط','কিস্তি'),(299,'loan_status','Status','حالة','অবস্থা'),(300,'installment_period_m','Installment Period in Month','فترة التقسيط بالشهور','মাসে কিস্তির সময়কাল'),(301,'successfully_inserted','Your loan Successfully Granted','تم منح قرضك بنجاح','আপনার ঋণ সফলভাবে অনুমোদিত হয়েছে'),(302,'loan_installment','Loan Installment','قسط القرض','ঋণের কিস্তি'),(303,'add_installment','Add Installment','إضافة قسط','কিস্তি যোগ করুন'),(304,'installment_list','List of Installment','قائمة الأقساط','কিস্তির তালিকা'),(305,'loan_id','Loan No','رقم القرض','ঋণ নম্বর'),(306,'installment_amount','Installment Amount','مبلغ القسط','কিস্তির পরিমাণ'),(307,'payment','Payment','دفع','পেমেন্ট'),(308,'received_by','Receiver','المستلم','গ্রহীতা'),(309,'installment_no','Install No','رقم القسط','কিস্তি নম্বর'),(310,'notes','Notes','ملاحظات','নোটসমূহ'),(311,'paid','Paid','مدفوع','পরিশোধিত'),(312,'loan_report','Loan Report','تقرير القرض','ঋণ রিপোর্ট'),(313,'e_r_id','Enter Your Employee ID','أدخل رقم الموظف الخاص بك','আপনার কর্মচারী আইডি লিখুন'),(314,'leave','Leave','إجازة','ছুটি'),(315,'add_leave','Add Leave','إضافة إجازة','ছুটি যোগ করুন'),(316,'list_leave','List of Leave','قائمة الإجازات','ছুটির তালিকা'),(317,'dayname','Weekly Leave Day','يوم الإجازة الأسبوعية','সাপ্তাহিক ছুটির দিন'),(318,'holiday','Holiday','عطلة','ছুটি/বন্ধের দিন'),(319,'list_holiday','List of Holidays','قائمة العطلات','ছুটির তালিকা'),(320,'no_of_days','Number of Days','عدد الأيام','দিনের সংখ্যা'),(321,'holiday_name','Holiday Name','اسم العطلة','ছুটির নাম'),(322,'set','Set','تعيين','সেট করুন'),(323,'tax','Tax','ضريبة','ট্যাক্স/কর'),(324,'tax_setup','Tax Setup','إعداد الضريبة','ট্যাক্স সেটআপ'),(325,'add_tax_setup','Add Tax Setup','إضافة إعداد ضريبة','ট্যাক্স সেটআপ যোগ করুন'),(326,'list_tax_setup','List of Tax setup','قائمة إعدادات الضرائب','ট্যাক্স সেটআপের তালিকা'),(327,'tax_collection','Tax collection','تحصيل الضرائب','ট্যাক্স সংগ্রহ'),(328,'start_amount','Start Amount','المبلغ الابتدائي','শুরুর পরিমাণ'),(329,'end_amount','End Amount','المبلغ النهائي','শেষ পরিমাণ'),(330,'rate','Tax Rate','معدل الضريبة','ট্যাক্সের হার'),(331,'date_start','Date Start','تاريخ البدء','শুরুর তারিখ'),(332,'amount_tax','Tax Amount','مبلغ الضريبة','ট্যাক্সের পরিমাণ'),(333,'collection_by','Collection By','تحصيل بواسطة','সংগ্রহ করেছেন'),(334,'date_end','Date End','تاريخ الانتهاء','শেষ তারিখ'),(335,'income_net_period','Income Net period','صافي فترة الدخل','নিট আয়ের সময়কাল'),(336,'default_amount','Default Amount','المبلغ الافتراضي','ডিফল্ট পরিমাণ'),(337,'add_sal_type','Add Salary Type','إضافة نوع راتب','বেতনের ধরন যোগ করুন'),(338,'list_sal_type','Salary Type List','قائمة أنواع الرواتب','বেতনের ধরনের তালিকা'),(339,'salary_type_setup','Salary Type Setup','إعداد نوع الراتب','বেতনের ধরন সেটআপ'),(340,'salary_setup','Salary Setup','إعداد الراتب','বেতন সেটআপ'),(341,'add_sal_setup','Add Salary Setup','إضافة إعداد راتب','বেতন সেটআপ যোগ করুন'),(342,'list_sal_setup','Salary Setup List','قائمة إعدادات الرواتب','বেতন সেটআপের তালিকা'),(343,'salary_type_id','Salary Type','نوع الراتب','বেতনের ধরন'),(344,'salary_generate','Salary Generate','توليد الرواتب','বেতন জেনারেট'),(345,'add_sal_generate','Generate Now','توليد الآن','এখনই জেনারেট করুন'),(346,'list_sal_generate','Generated Salary List','قائمة الرواتب المولدة','জেনারেট করা বেতনের তালিকা'),(347,'gdate','Generate Date','تاريخ التوليد','জেনারেট করার তারিখ'),(348,'start_dates','Start Date','تاريخ البدء','শুরুর তারিখ'),(349,'generate','Generate ','توليد','জেনারেট করুন'),(350,'successfully_saved_saletup',' Set up Successful','تم الإعداد بنجاح','সেটআপ সফল হয়েছে'),(351,'s_date','Start Date','تاريخ البدء','শুরুর তারিখ'),(352,'e_date','End Date','تاريخ الانتهاء','শেষ তারিখ'),(353,'salary_payable','Payable Salary','الراتب المستحق الدفع','প্রদেয় বেতন'),(354,'tax_manager','Tax','مدير الضرائب','ট্যাক্স'),(355,'generate_by','Generated By','تم التوليد بواسطة','জেনারেট করেছেন'),(356,'successfully_paid','Successfully Paid','تم الدفع بنجاح','সফলভাবে পরিশোধিত'),(357,'direct_empl',' Employee','موظف','কর্মচারী'),(358,'add_emp_info','Add New Employee','إضافة موظف جديد','নতুন কর্মচারী যোগ করুন'),(359,'new_empl_pos','Add New Employee Position','إضافة منصب موظف جديد','নতুন কর্মচারীর পদ যোগ করুন'),(360,'manage','Manage Designation','إدارة المسمى الوظيفي','পদবি পরিচালনা'),(361,'ad_advertisement','ADD POSITION','إضافة منصب','পদ যোগ করুন'),(362,'moduless','Modules','نماذج / موديولات','মডিউল সমূহ'),(363,'next','Next','التالي','পরবর্তী'),(364,'finish','Finish','إنهاء','শেষ করুন'),(365,'request','Request','طلب','অনুরোধ'),(366,'successfully_saved','Your Data Successfully Saved','تم حفظ بياناتك بنجاح','আপনার তথ্য সফলভাবে সংরক্ষিত হয়েছে'),(367,'sal_type','Salary Type','نوع الراتب','বেতনের ধরন'),(368,'sal_name','Salary Name','اسم الراتب','বেতনের নাম'),(369,'leave_application','Leave Application','طلب إجازة','ছুটির আবেদন'),(370,'apply_strt_date','Application Start Date','تاريخ بدء الطلب','আবেদন শুরুর তারিখ'),(371,'apply_end_date','Application End date','تاريخ انتهاء الطلب','আবেদন শেষের তারিখ'),(372,'leave_aprv_strt_date','Approved Start Date','تاريخ البدء المعتمد','অনুমোদিত শুরুর তারিখ'),(373,'leave_aprv_end_date','Approved End Date','تاريخ الانتهاء المعتمد','অনুমোদিত শেষ তারিখ'),(374,'num_aprv_day','Approved Day','الأيام المعتمدة','অনুমোদিত দিন'),(375,'reason','Reason','السبب','কারণ'),(376,'approve_date','Approved Date','تاريخ الموافقة','অনুমোদনের তারিখ'),(377,'leave_type','Leave Type','نوع الإجازة','ছুটির ধরন'),(378,'apply_hard_copy','Application Hard Copy','نسخة ورقية من الطلب','আবেদনের হার্ড কপি'),(379,'approved_by','Approved By','تمت الموافقة من قبل','অনুমোদন দিয়েছেন'),(380,'notice','Notice Board','لوحة الإعلانات','নোটিশ বোর্ড'),(381,'noticeboard','Notice Board','لوحة الإعلانات','নোটিশ বোর্ড'),(382,'notice_descriptiion','Description','الوصف','বর্ণনা'),(383,'notice_date','Notice Date','تاريخ الإعلان','নোটিশের তারিখ'),(384,'notice_type','Notice Type','نوع الإعلان','নোটিশের ধরন'),(385,'notice_by','Notice By','إعلان من قبل','নোটিশ দিয়েছেন'),(386,'notice_attachment','Attachment','مرفق','সংযুক্তি'),(387,'account_name','Account Name','اسم الحساب','অ্যাকাউন্টের নাম'),(388,'account_type','Account Type','نوع الحساب','অ্যাকাউন্টের ধরন'),(389,'account_id','Account Name','اسم الحساب','অ্যাকাউন্টের নাম'),(390,'transaction_description','Description','الوصف','বর্ণনা'),(391,'payment_id','Payment','دفع','পেমেন্ট'),(392,'create_by_id','Created By','تم الإنشاء بواسطة','তৈরি করেছেন'),(393,'account','Account','حساب','অ্যাকাউন্ট'),(394,'account_add','Add Account','إضافة حساب','অ্যাকাউন্ট যোগ করুন'),(395,'account_transaction','Transaction','معاملة','লেনদেন'),(396,'award','Award','جائزة','পুরস্কার'),(397,'new_award','New Award','جائزة جديدة','নতুন পুরস্কার'),(398,'award_name','Award Name','اسم الجائزة','পুরস্কারের নাম'),(399,'aw_description','Award Description','وصف الجائزة','পুরস্কারের বর্ণনা'),(400,'awr_gift_item','Gift Item','هدية','উপহারের সামগ্রী'),(401,'awarded_by','Award By','منح من قبل','পুরস্কার প্রদানকারী'),(402,'employee_name','Employee Name','اسم الموظف','কর্মচারীর নাম'),(403,'employee_list','Atn List','قائمة الحضور','উপস্থিতি তালিকা'),(404,'department','Department','القسم','বিভাগ'),(405,'department_name','Department Name ','اسم القسم','বিভাগের নাম'),(406,'clockout','Clock Out','تسجيل الخروج','ক্লক আউট'),(407,'se_account_id','Select Account Name','اختر اسم الحساب','অ্যাকাউন্টের নাম নির্বাচন করুন'),(408,'division','Division','الشعبة / المنطقة','বিভাগ (Division)'),(409,'add_division','Add Division','إضافة شعبة','বিভাগ যোগ করুন'),(410,'update_division','Update Division','تحديث الشعبة','বিভাগ আপডেট করুন'),(411,'division_name','Division Name','اسم الشعبة','বিভাগের নাম'),(412,'division_list','Manage Division ','إدارة الشعب','বিভাগ পরিচালনা'),(413,'designation_list','Designation List','قائمة المسميات الوظيفية','পদবি তালিকা'),(414,'manage_designation','Manage Designation','إدارة المسميات الوظيفية','পদবি পরিচালনা'),(415,'add_designation','Add Designation','إضافة مسمى وظيفي','পদবি যোগ করুন'),(416,'select_division','Select Division','اختر الشعبة','বিভাগ নির্বাচন করুন'),(417,'select_designation','Select Designation','اختر المسمى الوظيفي','পদবি নির্বাচন করুন'),(418,'asset','Asset','الأصول / الممتلكات','সম্পদ (Asset)'),(419,'asset_type','Asset Type','نوع الأصول','সম্পদের ধরন'),(420,'add_type','Add Type','إضافة نوع','ধরন যোগ করুন'),(421,'type_list','Type List','قائمة الأنواع','ধরন তালিকা'),(422,'type_name','Type Name','اسم النوع','ধরনের নাম'),(423,'select_type','Select Type','اختر النوع','ধরন নির্বাচন করুন'),(424,'equipment_name','Equipment Name','اسم المعدات','সরঞ্জামের নাম'),(425,'model','Model','الموديل','মডেল'),(426,'serial_no','Serial No','الرقم التسلسلي','সিরিয়াল নম্বর'),(427,'equipment','Equipment','المعدات','সরঞ্জাম'),(428,'add_equipment','Add Equipment','إضافة معدات','সরঞ্জাম যোগ করুন'),(429,'equipment_list','Equipment List','قائمة المعدات','সরঞ্জাম তালিকা'),(430,'type','Type','النوع','ধরন'),(431,'equipment_maping','Equipment Mapping','تخطيط المعدات','সরঞ্জাম ম্যাপিং'),(432,'add_maping','Add Mapping','إضافة تخطيط','ম্যাপিং যোগ করুন'),(433,'maping_list','Mapping List','قائمة التخطيط','ম্যাপিং তালিকা'),(434,'update_equipment','Update Equipment','تحديث المعدات','সরঞ্জাম আপডেট করুন'),(435,'select_employee','Select Employee','اختر الموظف','কর্মচারী নির্বাচন করুন'),(436,'select_equipment','Select Equipment','اختر المعدات','সরঞ্জাম নির্বাচন করুন'),(437,'basic_info','Basic Information','معلومات أساسية','প্রাথমিক তথ্য'),(438,'middle_name','Middle Name','الاسم الأوسط','মধ্য নাম'),(441,'zip_code','Zip Code','الرمز البريدي','জিপ কোড'),(442,'maiden_name','Maiden Name','اسم العائلة الأصلي','বিবাহপূর্ব নাম'),(443,'add_employee','Add Employee','إضافة موظف','কর্মচারী যোগ করুন'),(444,'manage_employee','Manage Employee','إدارة الموظفين','কর্মচারী পরিচালনা'),(445,'employee_update_form','Employee Update Form','نموذج تحديث الموظف','কর্মচারী আপডেট ফরম'),(446,'what_you_search','What You Search','ما الذي تبحث عنه','আপনি কী খুঁজছেন'),(448,'duty_type','Duty Type','نوع الدوام','ডিউটির ধরন'),(449,'hire_date','Hire Date','تاريخ التوظيف','নিয়োগের তারিখ'),(450,'original_h_date','Original Hire Date','تاريخ التوظيف الأصلي','আসল নিয়োগের তারিখ'),(451,'voluntary_termination','Voluntary Termination','استقالة طوعية','স্বেচ্ছায় পদত্যাগ'),(452,'termination_reason','Termination Reason','سبب الإنهاء','চাকরিচ্যুতির কারণ'),(453,'termination_date','Termination Date','تاريخ الإنهاء','চাকরিচ্যুতির তারিখ'),(454,'re_hire_date','Re Hire Date','تاريخ إعادة التوظيف','পুনরায় নিয়োগের তারিখ'),(455,'rate_type','Rate Type','نوع المعدل','রেট এর ধরন'),(456,'pay_frequency','Pay Frequency','وتيرة الدفع','পেমেন্টের ফ্রিকোয়েন্সি'),(457,'pay_frequency_txt','Pay Frequency Text','نص وتيرة الدفع','পেমেন্ট ফ্রিকোয়েন্সি টেক্সট'),(458,'hourly_rate2','Hourly Rate2','معدل الساعة 2','ঘণ্টাপ্রতি রেট ২'),(459,'hourly_rate3','Hourly Rate3','معدل الساعة 3','ঘণ্টাপ্রতি রেট ৩'),(460,'home_department','Home Department','القسم التابع له','নিজ বিভাগ'),(461,'department_text','Department Text','نص القسم','বিভাগ টেক্সট'),(462,'benifit_class_code','Benefit Class code','رمز فئة المزايا','সুবিধা ক্লাস কোড'),(463,'benifit_desc','Benefit Description','وصف المزايا','সুবিধার বর্ণনা'),(464,'benifit_acc_date','Benefit Accrual Date','تاريخ استحقاق المزايا','সুবিধা জমার তারিখ'),(465,'benifit_sta','Benefit Status','حالة المزايا','সুবিধার অবস্থা'),(466,'super_visor_name','Supervisor Name','اسم المشرف','সুপারভাইজারের নাম'),(467,'is_super_visor','Is Supervisor','هل هو مشرف؟','তিনি কি সুপারভাইজার?'),(468,'supervisor_report','Supervisor Report','تقرير المشرف','সুপারভাইজার রিপোর্ট'),(469,'dob','Date of Birth','تاريخ الميلاد','জন্ম তারিখ'),(470,'gender','Gender','الجنس','লিঙ্গ'),(471,'marital_stats','Marital Status','الحالة الاجتماعية','বৈবাহিক অবস্থা'),(472,'ethnic_group','Ethnic Group','المجموعة العرقية','জাতিগত গোষ্ঠী'),(473,'eeo_class_gp','EEO Class','فئة تكافؤ الفرص','EEO ক্লাস'),(474,'ssn','SSN','رقم الضمان الاجتماعي','SSN (সামাজিক নিরাপত্তা নম্বর)'),(475,'work_in_state','Work in State','العمل في الولاية / المحافظة','কর্মরত রাজ্য/অঞ্চল'),(476,'live_in_state','Live in State','الإقامة في الولاية / المحافظة','বসবাসরত রাজ্য/অঞ্চল'),(477,'home_email','Home Email','البريد الإلكتروني الشخصي','ব্যক্তিগত ইমেইল'),(478,'business_email','Business Email','البريد الإلكتروني للعمل','ব্যবসায়িক ইমেইল'),(479,'home_phone','Home Phone','هاتف المنزل','বাসার ফোন'),(480,'business_phone','Business Phone','هاتف العمل','অফিসের ফোন'),(481,'cell_phone','Cell Phone','الهاتف المحمول','মোবাইল ফোন'),(482,'emerg_contct','Emergency Contact','جهة اتصال الطوارئ','জরুরি যোগাযোগ'),(483,'emerg_home_phone','Emergency Home Phone','هاتف منزل للطوارئ','জরুরি বাসার ফোন'),(484,'emrg_w_phone','Emergency Work Phone','هاتف عمل للطوارئ','জরুরি অফিসের ফোন'),(485,'emer_con_rela','Emergency Contact Relation','صلة قرابة جهة الطوارئ','জরুরি যোগাযোগের সম্পর্ক'),(486,'alt_em_contct','Alter Emergency Contact','جهة اتصال طوارئ بديلة','বিকল্প জরুরি যোগাযোগ'),(487,'alt_emg_h_phone','Alt Emergency Home Phone','هاتف منزل طوارئ بديل','বিকল্প জরুরি বাসার ফোন'),(488,'alt_emg_w_phone','Alt Emergency  Work Phone','هاتف عمل طوارئ بديل','বিকল্প জরুরি অফিসের ফোন'),(489,'reports','Reports','التقارير','রিপোর্টসমূহ'),(490,'employee_reports','Employee Reports','تقارير الموظفين','কর্মচারী রিপোর্টসমূহ'),(491,'demographic_report','Demographic Report','التقرير الديموغرافي','জনতাত্ত্বিক রিপোর্ট'),(492,'posting_report','Positional Report','التقرير الوظيفي','পদভিত্তিক রিপোর্ট'),(493,'custom_report','Custom Report','تقرير مخصص','কাস্টম রিপোর্ট'),(494,'benifit_report','Benefit Report','تقرير المزايا','সুবিধা রিপোর্ট'),(495,'demographic_info','Demographical Information','معلومات ديموغرافية','জনতাত্ত্বিক তথ্য'),(496,'positional_info','Positional Info','معلومات الوظيفة','পদভিত্তিক তথ্য'),(497,'assets_info','Assets Information','معلومات الأصول','সম্পদ সংক্রান্ত তথ্য'),(498,'custom_field','Custom Field','حقل مخصص','কাস্টম ফিল্ড'),(499,'custom_value','Custom Data','بيانات مخصصة','কাস্টম ডাটা'),(500,'adhoc_report','Adhoc Report','تقرير فوري (Adhoc)','অ্যাডহক রিপোর্ট'),(501,'asset_assignment','Asset Assignment','تخصيص الأصول','সম্পদ বরাদ্দ'),(502,'assign_asset','Assign Assets','تخصيص أصول','সম্পদ বরাদ্দ করুন'),(503,'assign_list','Assign List','قائمة التخصيص','বরাদ্দ তালিকা'),(504,'update_assign','Update Assign','تحديث التخصيص','বরাদ্দ আপডেট করুন'),(505,'citizenship','Citizenship','الجنسية','নাগরিকত্ব'),(506,'class_sta','Class status','حالة الفئة','ক্লাস স্ট্যাটাস'),(507,'class_acc_date','Class Accrual date','تاريخ استحقاق الفئة','ক্লাস জমার তারিখ'),(508,'class_descript','Class Description','وصف الفئة','ক্লাস বর্ণনা'),(509,'class_code','Class Code','رمز الفئة','ক্লাস কোড'),(510,'return_asset','Return Assets','إرجاع الأصول','সম্পদ ফেরত'),(511,'dept_id','Department ID','رقم القسم','বিভাগ আইডি'),(512,'parent_id','Parent ID','رقم المعرف الأب','প্যারেন্ট আইডি'),(513,'equipment_id','Equipment ID','رقم المعدات','সরঞ্জাম আইডি'),(514,'issue_date','Issue Date','تاريخ الإصدار','প্রদানের তারিখ'),(515,'damarage_desc','Damarage Description','وصف التلفيات','ক্ষয়ক্ষতির বর্ণনা'),(516,'return_date','Return Date','تاريخ الإرجاع','ফেরত প্রদানের তারিখ'),(517,'is_assign','Is Assign','تم التخصيص','বরাদ্দ করা হয়েছে?'),(518,'emp_his_id','Employee History ID','رقم سجل الموظف','কর্মচারী ইতিহাস আইডি'),(519,'damarage_descript','Damage Description','وصف الضرر','ক্ষতির বর্ণনা'),(520,'return','Return','إرجاع','ফেরত দিন'),(521,'return_successfull','Return Successful','تم الإرجاع بنجاح','সফলভাবে ফেরত দেওয়া হয়েছে'),(522,'return_list','Return List','قائمة المرتجعات','ফেরত তালিকা'),(523,'custom_data','Custom Data','بيانات مخصصة','কাস্টম ডাটা'),(524,'passing_year','Passing Year','سنة التخرج','পাশের বছর'),(525,'is_admin','Is Admin','هل هو مدير؟','তিনি কি অ্যাডমিন?'),(526,'zip','Zip Code','الرمز البريدي','জিপ কোড'),(527,'original_hire_date','Original Hire Date','تاريخ التوظيف الأصلي','আসল নিয়োগের তারিখ'),(528,'rehire_date','Rehire Date','تاريخ إعادة التوظيف','পুনরায় নিয়োগের তারিখ'),(529,'class_code_desc','Class Code Description','وصف رمز الفئة','ক্লাস কোড বর্ণনা'),(530,'class_status','Class Status','حالة الفئة','ক্লাস স্ট্যাটাস'),(531,'super_visor_id','Supervisor ID','رقم المشرف','সুপারভাইজার আইডি'),(532,'marital_status','Marital Status','الحالة الاجتماعية','বৈবাহিক অবস্থা'),(533,'emrg_h_phone','Emergency Home Phone','هاتف المنزل للطوارئ','জরুরি বাসার ফোন'),(534,'emgr_contct_relation','Emergency Contact Relation','صلة قرابة جهة الطوارئ','জরুরি যোগাযোগের সম্পর্ক'),(535,'id','ID','المعرف','আইডি'),(536,'type_id','Equipment Type','نوع المعدات','সরঞ্জামের ধরন'),(537,'custom_id','Custom ID','معرف مخصص','কাস্টম আইডি'),(538,'custom_data_type','Custom Data Type','نوع البيانات المخصصة','কাস্টম ডাটা টাইপ'),(539,'role_permission','Role Permission','صلاحيات الدور','রোল পারমিশন'),(540,'permission_setup','Permission Setup','إعداد الصلاحيات','পারমিশন সেটআপ'),(541,'add_role','Add Role','إضافة دور','রোল যোগ করুন'),(542,'role_list','Role List','قائمة الأدوار','রোল তালিকা'),(543,'user_access_role','User Access Role','دور وصول المستخدم','ইউজার অ্যাক্সেস রোল'),(544,'menu_item_list','Menu Item List','قائمة عناصر القائمة','মেনু আইটেম তালিকা'),(545,'ins_menu_for_application','Ins Menu For Application','قائمة إدراج التطبيق','অ্যাপ্লিকেশন মেনু ইনসার্ট'),(547,'page_url','Page URL','رابط الصفحة','পেজ ইউআরএল'),(549,'role','Role','الدور','রোল'),(550,'role_name','Role Name','اسم الدور','রোলের নাম'),(551,'single_checkin','Single Check In','تسجيل دخول فردي','একক চেক ইন'),(552,'bulk_checkin','Bulk Check In','تسجيل دخول جماعي','বাল্ক চেক ইন'),(553,'manage_attendance','Manage Attendance','إدارة الحضور','উপস্থিতি পরিচালনা'),(554,'attendance_list','Attendance List','قائمة الحضور','উপস্থিতি তালিকা'),(557,'stay','Stay','البقاء / الإقامة','অবস্থানকাল'),(558,'attendance_report','Attendance Report','تقرير الحضور','উপস্থিতি রিপোর্ট'),(559,'work_hour','Work Hour','ساعة عمل','কাজের ঘণ্টা'),(560,'cancel','Cancel','إلغاء','বাতিল'),(561,'confirm_clock','Confirm Checkout','تأكيد الخروج','চেক আউট নিশ্চিত করুন'),(562,'add_attendance','Add Attendance','إضافة حضور','উপস্থিতি যোগ করুন'),(563,'upload_csv','Upload CSV','رفع ملف CSV','CSV আপলোড করুন'),(564,'import_attendance','Import Attendance','استيراد الحضور','উপস্থিতি ইম্পোর্ট করুন'),(565,'manage_account','Manage Account','إدارة الحساب','অ্যাকাউন্ট পরিচালনা'),(566,'add_account','Add Account','إضافة حساب','অ্যাকাউন্ট যোগ করুন'),(567,'add_new_account','Add New Account','إضافة حساب جديد','নতুন অ্যাকাউন্ট যোগ করুন'),(568,'account_details','Account Details','تفاصيل الحساب','অ্যাকাউন্টের বিস্তারিত'),(569,'manage_transaction','Manage Transaction','إدارة المعاملات','লেনদেন পরিচালনা'),(570,'add_expence','Add Experience','إضافة خبرة','অভিজ্ঞতা যোগ করুন'),(571,'add_income','Add Income','إضافة دخل','আয় যোগ করুন'),(572,'return_now','Return Now !!','إرجاع الآن !!','এখনই ফেরত দিন !!'),(573,'manage_award','Manage Award','إدارة الجوائز','পুরস্কার পরিচালনা'),(574,'add_new_award','Add New Award','إضافة جائزة جديدة','নতুন পুরস্কার যোগ করুন'),(575,'personal_information','Personal Information','معلومات شخصية','ব্যক্তিগত তথ্য'),(576,'educational_information','Educational Information','معلومات تعليمية','শিক্ষাগত তথ্য'),(577,'past_experience','Past Experience','خبرة سابقة','অতীত অভিজ্ঞতা'),(578,'basic_information','Basic Information','معلومات أساسية','প্রাথমিক তথ্য'),(579,'result','Result','النتيجة','ফলাফল'),(580,'institute_name','Institute Name','اسم المؤسسة','শিক্ষা প্রতিষ্ঠানের নাম'),(581,'education','Education','التعليم','শিক্ষা'),(582,'manage_shortlist','Manage Short List','إدارة القائمة المختصرة','সংক্ষিপ্ত তালিকা পরিচালনা'),(583,'manage_interview','Manage Interview','إدارة المقابلات','সাক্ষাৎকার পরিচালনা'),(584,'manage_selection','Manage Selection','إدارة الاختيارات','নির্বাচন পরিচালনা'),(585,'add_new_dept','Add New Department','إضافة قسم جديد','নতুন বিভাগ যোগ করুন'),(586,'manage_dept','Manage Department','إدارة الأقسام','বিভাগ পরিচালনা'),(587,'successfully_checkout','Checkout Successful !','تم تسجيل الخروج بنجاح!','সফলভাবে চেক আউট হয়েছে!'),(588,'grant_loan','Grant Loan','منح قرض','ঋণ মঞ্জুর'),(589,'successfully_installed','Successfully Installed','تم التثبيت بنجاح','সফলভাবে ইনস্টল করা হয়েছে'),(590,'total_loan','Total Loan','إجمالي القروض','মোট ঋণ'),(591,'total_amount','Total Amount','المبلغ الإجمالي','মোট পরিমাণ'),(592,'filter','Filter','تصفية','ফিল্টার'),(593,'weekly_holiday','Weekly Holiday','عطلة أسبوعية','সাপ্তাহিক ছুটি'),(594,'manage_application','Manage Application','إدارة الطلبات','আবেদন পরিচালনা'),(595,'add_application','Add Application','إضافة طلب','আবেদন যোগ করুন'),(596,'manage_holiday','Manage Holiday','إدارة العطلات','ছুটি পরিচালনা'),(597,'add_more_holiday','Add More Holiday','إضافة مزيد من العطلات','আরও ছুটি যোগ করুন'),(598,'manage_weekly_holiday','Manage Weekly Holiday','إدارة العطلة الأسبوعية','সাপ্তাহিক ছুটি পরিচালনা'),(599,'add_weekly_holiday','Add Weekly Holiday','إضافة عطلة أسبوعية','সাপ্তাহিক ছুটি যোগ করুন'),(600,'manage_granted_loan','Manage Granted Loan','إدارة القروض الممنوحة','মঞ্জুর করা ঋণ পরিচালনা'),(601,'manage_installment','Manage Installment','إدارة الأقساط','কিস্তি পরিচালনা'),(602,'add_new_notice','Add New Notice','إضافة إشعار جديد','নতুন নোটিশ যোগ করুন'),(603,'manage_notice','Manage Notice','إدارة الإشعارات','নোটিশ পরিচালনা'),(604,'salary_type','Salary Type','نوع الراتب','বেতনের ধরন'),(605,'manage_salary_generate','Manage Salary Generate','إدارة توليد الرواتب','বেতন জেনারেট পরিচালনা'),(606,'generate_now','Generate Now','توليد الآن','এখনই জেনারেট করুন'),(607,'add_salary_setup','Add Salary Setup','إضافة إعداد الراتب','বেতন সেটআপ যোগ করুন'),(608,'manage_salary_setup','Manage Salary Setup','إدارة إعدادات الرواتب','বেতন সেটআপ পরিচালনা'),(609,'add_salary_type','Add Salary Type','إضافة نوع راتب','বেতনের ধরন যোগ করুন'),(610,'manage_salary_type','Manage Salary Type','إدارة أنواع الرواتب','বেতনের ধরন পরিচালনা'),(611,'manage_tax_setup','Manage Tax Setup','إدارة إعدادات الضريبة','ট্যাক্স সেটআপ পরিচালনা'),(612,'setup_tax','Setup Tax','إعداد الضريبة','ট্যাক্স সেটআপ'),(613,'add_more','Add More','أضف المزيد','আরও যোগ করুন'),(614,'tax_rate','Tax Rate','معدل الضريبة','ট্যাক্সের হার'),(615,'no','No','لا / رقم','না / নম্বর'),(616,'setup','Setup','إعداد','সেটআপ'),(617,'biographicalinfo','Bio-Graphical Information','معلومات السيرة الذاتية','জীবনীসংক্রান্ত তথ্য'),(618,'positional_information','Positional Information','معلومات المسمى الوظيفي','পদবি সংক্রান্ত তথ্য'),(620,'benifits','Benefits','المزايا / الفوائد','সুবিধাসমূহ'),(621,'others_leave_application','Others Leave','إجازات أخرى','অন্যান্য ছুটি'),(622,'add_leave_type','Add Leave Type','إضافة نوع إجازة','ছুটির ধরন যোগ করুন'),(623,'others_leave','Apply Leave','تقديم طلب إجازة','ছুটির আবেদন'),(624,'number_of_leave_days','Number of Leave Days','عدد أيام الإجازة','ছুটির দিনের সংখ্যা'),(627,'add_category','Add Category','إضافة فئة','ক্যাটাগরি যোগ করুন'),(630,'add_food','Add Food','إضافة طعام','খাবার যোগ করুন'),(634,'category_subtitle','Category Subtitle','عنوان فرعي للفئة','ক্যাটাগরি সাবটাইটেল'),(635,'update_category','Update Category','تحديث الفئة','ক্যাটাগরি আপডেট করুন'),(636,'update_fooditem','Update Food Item','تحديث عنصر الطعام','খাবার আপডেট করুন'),(713,'food_list','Food List','قائمة الطعام','খাবারের তালিকা'),(717,'category_name','Category Name','اسم الفئة','ক্যাটাগরির নাম'),(718,'category_list','Category List','قائمة الفئات','ক্যাটাগরি তালিকা'),(719,'itemmanage','Food Management','إدارة الطعام','খাদ্য ব্যবস্থাপনা'),(720,'manage_category','Manage Category','إدارة الفئات','ক্যাটাগরি পরিচালনা'),(721,'manage_food','Manage Food','إدارة الطعام','খাবার পরিচালনা'),(722,'offerdate','Offer Start Date','تاريخ بدء العرض','অফারের শুরুর তারিখ'),(723,'manage_addons','Manage Add-ons','إدارة الإضافات','অ্যাড-অনস পরিচালনা'),(724,'add_adons','Add Add-ons','إضافة إضافات','অ্যাড-অনস যোগ করুন'),(725,'menu_addons','Add-ons Menu','قائمة الإضافات','অ্যাড-অনস মেনু'),(726,'addons_list','Add-ons List','قائمة الإضافات','অ্যাড-অনস তালিকা'),(727,'assign_adons','Add-ons Assign','تعيين الإضافات','অ্যাড-অনস বরাদ্দ'),(728,'assign_adons_list','Add-ons Assign List','قائمة تعيين الإضافات','অ্যাড-অনস বরাদ্দ তালিকা'),(729,'update_adons','Update Add-ons','تحديث الإضافات','অ্যাড-অনস আপডেট করুন'),(730,'item_name','Food Name','اسم الطعام','খাবারের নাম'),(731,'price','Price','السعر','মূল্য'),(732,'offerenddate','Offer End Date','تاريخ انتهاء العرض','অফার শেষের তারিখ'),(733,'units','Unit and Ingredients','الوحدات والمكونات','ইউনিট এবং উপকরণ'),(734,'manage_unitmeasurement','Unit Measurement','قياس الوحدات','ইউনিট পরিমাপ'),(735,'unit_list','Unit Measurement List','قائمة قياس الوحدات','ইউনিট পরিমাপ তালিকা'),(736,'unit_add','Add Unit','إضافة وحدة','ইউনিট যোগ করুন'),(737,'unit_update','Unit Update','تحديث الوحدة','ইউনিট আপডেট'),(738,'unit_name','Unit Name','اسم الوحدة','ইউনিটের নাম'),(739,'manage_ingradient','Manage Ingredients','إدارة المكونات','উপকরণ পরিচালনা'),(740,'ingradient_list','Ingredient List','قائمة المكونات','উপকরণের তালিকা'),(741,'add_ingredient','Add Ingredient','إضافة مكون','উপকরণ যোগ করুন'),(742,'ingredient_name','Ingredient Name','اسم المكون','উপকরণের নাম'),(743,'unit_short_name','Short Name','الاسم المختصر','সংক্ষিপ্ত নাম'),(744,'update_ingredient','Update Ingredient','تحديث المكون','উপকরণ আপডেট করুন'),(745,'component','Components','المكونات / العناصر','উপাদানসমূহ'),(746,'vat_tax','Vat','ضريبة القيمة المضافة','ভ্যাট'),(748,'food_varient','Food Variant','خيارات الطعام','খাবারের ভেরিয়েন্ট'),(749,'food_availablity','Food Availability','توفر الطعام','খাবারের প্রাপ্যতা'),(750,'add_varient','Add Variant','إضافة خيار/نوع','ভেরিয়েন্ট যোগ করুন'),(751,'varient_name','Variant Name','اسم الخيار','ভেরিয়েন্টের নাম'),(752,'variant_list','Variant List','قائمة الخيارات','ভেরিয়েন্ট তালিকা'),(753,'variant_edit','Update Variant','تحديث الخيار','ভেরিয়েন্ট আপডেট করুন'),(754,'food_availablelist','Food Available List','قائمة الطعام المتوفر','প্রাপ্য খাবারের তালিকা'),(755,'add_availablity','Add Available Day & Time','إضافة أيام وأوقات التوفر','প্রাপ্য দিন ও সময় যোগ করুন'),(756,'edit_availablity','Update Available Day & Time','تحديث أيام وأوقات التوفر','প্রাপ্য দিন ও সময় আপডেট করুন'),(757,'available_day','Available Day','اليوم المتوفر','প্রাপ্য দিন'),(758,'available_time','Available Time','الوقت المتوفر','প্রাপ্য সময়'),(759,'membership_management','Membership Management','إدارة العضوية','মেম্বারশিপ পরিচালনা'),(760,'membership_list','Membership List','قائمة الأعضاء','মেম্বারশিপ তালিকা'),(761,'membership_name','Membership Name','اسم العضوية','মেম্বারশিপের নাম'),(762,'discount','Discount','خصم','ছাড়'),(763,'other_facilities','Other Facilities','مرافق أخرى','অন্যান্য সুবিধা'),(764,'membership_add','Add Membership','إضافة عضوية','মেম্বারশিপ যোগ করুন'),(765,'membership_edit','Update Membership','تحديث العضوية','মেম্বারশিপ আপডেট করুন'),(766,'payment_setting','Payment Method Setting','إعداد طرق الدفع','পেমেন্ট মেথড সেটআপ'),(767,'paymentmethod_list','Payment Method List','قائمة طرق الدفع','পেমেন্ট মেথড তালিকা'),(768,'payment_add','Add Payment Method','إضافة طريقة دفع','পেমেন্ট মেথড যোগ করুন'),(769,'payment_edit','Update Payment Method','تحديث طريقة الدفع','পেমেন্ট মেথড আপডেট করুন'),(770,'payment_name','Payment Method Name','اسم طريقة الدفع','পেমেন্ট মেথডের নাম'),(771,'shipping_setting','Shipping Method Setting','إعداد طرق الشحن','শিপিং মেথড সেটআপ'),(772,'shipping_list','Shipping Method List','قائمة طرق الشحن','শিপিং মেথড তালিকা'),(773,'shipping_name','Shipping Method Name','اسم طريقة الشحن','শিপিং মেথডের নাম'),(774,'shipping_add','Add Shipping Method','إضافة طريقة شحن','শিপিং মেথড যোগ করুন'),(775,'shipping_edit','Update Shipping Method','تحديث طريقة الشحن','শিপিং মেথড আপডেট করুন'),(776,'shippingrate','Shipping Rate','سعر الشحن','শিপিং রেট'),(777,'supplier_manage','Supplier Manage','إدارة الموردين','সরবরাহকারী পরিচালনা'),(778,'supplier_name','Supplier Name','اسم المورد','সরবরাহকারীর নাম'),(779,'supplier_list','Supplier List','قائمة الموردين','সরবরাহকারী তালিকা'),(780,'mobile','Mobile','جوال','মোবাইল'),(781,'address','Address','العنوان','ঠিকানা'),(782,'supplier_add','Add Supplier','إضافة مورد','সরবরাহকারী যোগ করুন'),(783,'supplier_edit','Update Supplier','تحديث المورد','সরবরাহকারী আপডেট করুন'),(784,'purchase_item','Purchase Item','عنصر الشراء','ক্রয়কৃত সামগ্রী'),(785,'purchase','Purchase Manage','إدارة المشتريات','ক্রয় পরিচালনা'),(786,'purchase_list','Purchase List','قائمة المشتريات','ক্রয় তালিকা'),(787,'purchase_add','Add Purchase','إضافة عملية شراء','ক্রয় যোগ করুন'),(788,'purchase_edit','Update Purchase','تحديث الشراء','ক্রয় আপডেট করুন'),(789,'quantity','Quantity','الكمية','পরিমাণ'),(790,'supplier_information','Supplier Information','معلومات المورد','সরবরাহকারীর তথ্য'),(791,'add_new_order','Add New Order','إضافة طلب جديد','নতুন অর্ডার যোগ করুন'),(792,'pending_order','Pending Order','طلب معلق','পেন্ডিং অর্ডার'),(793,'processing_order','Processing Order','طلب قيد التنفيذ','প্রসেসিং অর্ডার'),(794,'cancel_order','Cancel Order','إلغاء الطلب','অর্ডার বাতিল করুন'),(795,'complete_order','Complete Order','طلب مكتمل','কমপ্লিট অর্ডার'),(796,'pos_invoice','POS Invoice','فاتورة نقطة البيع (POS)','পিওএস ইনভয়েস'),(797,'ordermanage','Manage Order','إدارة الطلبات','অর্ডার পরিচালনা'),(798,'table_manage','Manage Table','إدارة الطاولات','টেবিল পরিচালনা'),(799,'table_edit','Update Table','تحديث الطاولة','টেবিল আপডেট করুন'),(800,'table_list','Table List','قائمة الطاولات','টেবিল তালিকা'),(801,'table_name','Table Name','اسم الطاولة','টেবিলের নাম'),(802,'customer_type','Customer Type','نوع العميل','গ্রাহকের ধরন'),(803,'customertype_list','Customer Type List','قائمة أنواع العملاء','গ্রাহকের ধরনের তালিকা'),(804,'production','Production','الإنتاج','উৎপাদন'),(805,'add_table','Table Add','إضافة طاولة','টেবিল যোগ'),(806,'table_add','Add Table','إضافة طاولة','টেবিল যোগ করুন'),(807,'add_new_table','Add Table','إضافة طاولة','টেবিল যোগ করুন'),(808,'order_list','Order List','قائمة الطلبات','অর্ডার তালিকা'),(809,'currency','Currency','العملة','মুদ্রা'),(810,'currency_list','Currency List','قائمة العملات','মুদ্রার তালিকা'),(811,'currency_name','Currency Name','اسم العملة','মুদ্রার নাম'),(812,'currency_add','Add Currency','إضافة عملة','মুদ্রা যোগ করুন'),(813,'currency_edit','Update Currency','تحديث العملة','মুদ্রা আপডেট করুন'),(814,'currency_icon','Currency Icon','أيقونة العملة','মুদ্রার আইকন'),(815,'currency_rate','Conversion Rate','سعر التحويل','কনভার্সন রেট'),(816,'report','Report','تقرير','রিপোর্ট'),(817,'purchase_report','Purchase Report','تقرير المشتريات','ক্রয় রিপোর্ট'),(818,'purchase_report_ingredient','Stock Report (Kitchen)','تقرير المخزون (المطبخ)','স্টক রিপোর্ট (রান্নাঘর)'),(819,'stock_report','Stock Report','تقرير المخزون','স্টক রিপোর্ট'),(820,'sell_report','Sales Report','تقرير المبيعات','বিক্রয় রিপোর্ট'),(821,'stock_report_product_wise','Stock Report (Food Items)','تقرير المخزون (أصناف الطعام)','স্টক রিপোর্ট (খাবার অনুযায়ী)'),(822,'accounts','Accounts','الحسابات','হিসাবসমূহ (Accounts)'),(823,'c_o_a','Chart of Accounts','دليل الحسابات','চার্ট অফ অ্যাকাউন্টস'),(824,'debit_voucher','Debit Voucher','سند صرف (مدين)','ডেবিট ভাউচার'),(825,'credit_voucher','Credit Voucher','سند قبض (دائن)','ক্রেডিট ভাউচার'),(826,'contra_voucher','Contra Voucher','سند تحويل','কন্ট্রা ভাউচার'),(827,'journal_voucher','Journal Voucher','سند يومية','জার্নাল ভাউচার'),(828,'voucher_approval','Voucher Approval','الموافقة على السندات','ভাউচার অনুমোদন'),(829,'account_report','Accounts Report','تقرير الحسابات','অ্যাকাউন্টস রিপোর্ট'),(830,'voucher_report','Voucher Report','تقرير السندات','ভাউচার রিপোর্ট'),(831,'cash_book','Cash Book','دفتر الصندوق','ক্যাশ বুক'),(832,'bank_book','Bank Book','دفتر البنك','ব্যাংক বুক'),(833,'general_ledger','General Ledger','دفتر الأستاذ العام','লেজার (General Ledger)'),(834,'trial_balance','Trial Balance','ميزان المراجعة','ট্রায়াল ব্যালেন্স'),(835,'profit_loss','Profit Loss','الأرباح والخسائر','লাভ-ক্ষতি'),(836,'cash_flow','Cash Flow','التدفقات النقدية','ক্যাশ ফ্লো'),(837,'coa_print','COA Print','طباعة دليل الحسابات','COA প্রিন্ট'),(838,'in_quantity','In Quantity','الكمية الواردة','ইন কোয়ান্টিটি'),(839,'out_quantity','Out Quantity','الكمية الصادرة','আউট কোয়ান্টিটি'),(840,'stock','Stock','المخزون','স্টক'),(841,'find','Find','بحث','খুঁজুন'),(842,'from_date','From','من تاريخ','হতে'),(843,'to_date','To','إلى تاريخ','পর্যন্ত'),(844,'approved','Approved','موافق عليه','অনুমোদিত'),(845,'total_ammount','Total Amount','المبلغ الإجمالي','মোট পরিমাণ'),(846,'total_purchase','Total Purchase','إجمالي المشتريات','মোট ক্রয়'),(847,'total_sale','Total Sale','إجمالي المبيعات','মোট বিক্রয়'),(848,'csv_file_informaion','CSV File Information','معلومات ملف CSV','CSV ফাইলের তথ্য'),(849,'import_product_csv','Import product (CSV)','استيرাদ منتجات (CSV)','পণ্য ইম্পোর্ট (CSV)'),(851,'production_set_list','Production Set List','قائمة مجموعات الإنتاج','উৎপাদন সেট তালিকা'),(852,'production_add','Add Production','إضافة إنتاج','উৎপাদন যোগ করুন'),(853,'production_list','Production List','قائمة الإنتاج','উৎপাদন তালিকা'),(854,'billing_from','Billing From','الفوترة من','বিলিং ফ্রম'),(855,'invoice','Invoice','فاتورة','ইনভয়েস'),(856,'invoice_no','Invoice No','رقم الفاتورة','ইনভয়েস নম্বর'),(857,'billing_date','Billing Date','تاريخ الفاتورة','বিলিং তারিখ'),(858,'billing_to','Billing To','الفوترة إلى','বিলিং টু'),(859,'reservation','Reservation','حجز','রিজার্ভেশন'),(860,'take_reservation','Take A Reservation','إجراء حجز','রিজার্ভেশন নিন'),(861,'update_table','Table Update','تحديث الطاولة','টেবিল আপডেট'),(862,'reserve_time','Reservation Table','طاولة الحجز','রিজার্ভেশন টেবিল'),(863,'reservation_table','Add Booking','إضافة حجز','বুকিং যোগ করুন'),(864,'table_setting','Table Setting','إعداد الطاولات','টেবিল সেটআপ'),(865,'capacity','Capacity','السعة','ক্ষমতা (Capacity)'),(866,'icon','Icon','أيقونة','আইকন'),(867,'purchase_return','Purchase Return','إرجاع المشتريات','ক্রয় ফেরত'),(868,'purchase_qty','Purchase Qty','كمية الشراء','ক্রয়কৃত পরিমাণ'),(869,'return_qty','Return Qty','الكمية المرتجعة','ফেরতকৃত পরিমাণ'),(870,'total','Total','الإجمالي','মোট'),(871,'select','Select','اختر','নির্বাচন করুন'),(872,'return_invoice','Return Invoice','فاتورة المرتجعات','রিটার্ন ইনভয়েস'),(873,'invoice_view','View Invoice','عرض الفاتورة','ইনভয়েস দেখুন'),(874,'grand_total','Grand Total','المجموع الكلي','সর্বমোট'),(875,'supplier','Supplier','مورد','সরবরাহকারী'),(876,'po_no','Invoice No','رقم الفاتورة','ইনভয়েস নম্বর'),(877,'grant','Grant','منح / إجمالي','প্রদান/মোট'),(878,'hrm','Human Resource','الموارد البشرية','মানব সম্পদ ব্যবস্থাপনা'),(879,'departmentfrm','Add Department','إضافة قسم','বিভাগ যোগ করুন'),(880,'benefits','Benefits','المزايا','সুবিধাসমূহ'),(881,'class','Class','فئة / درجة','শ্রেণী'),(882,'biographical_info','Biographical Info','معلومات شخصية / سيرة','ব্যক্তিগত তথ্য'),(883,'additional_address','Additional Address','عنوان إضافي','অতিরিক্ত ঠিকানা'),(884,'custom','Custom','مخصص','কাস্টম'),(885,'pay_now','Pay Now ??','ادفع الآن؟','এখনই পরিশোধ করবেন?'),(886,'paymentmethod_setup','Payment Setup','إعداد الدفع','পেমেন্ট সেটআপ'),(887,'add_paymentsetup','Add New Payment Setup','إضافة إعداد دفع جديد','নতুন পেমেন্ট সেটআপ যোগ করুন'),(888,'edit_setup','Update Setup','تحديث الإعداد','সেটআপ আপডেট করুন'),(889,'marchantid','Marchant ID','معرف التاجر','মার্চেন্ট আইডি'),(890,'order_successfully','Your Payment was Completed!!!.','تمت عملية الدفع بنجاح!','আপনার পেমেন্ট সফলভাবে সম্পন্ন হয়েছে!'),(891,'order_fail','Payment Incomplete!!!','عملية الدفع غير مكتملة!!!','পেমেন্ট অসম্পূর্ণ!!!'),(892,'voucher_no','Voucher No','رقم السند','ভাউচার নম্বর'),(893,'remark','Remark','ملاحظة','মন্তব্য'),(894,'code','Code','رمز','কোড'),(895,'debit','Debit','مدين','ডেবিট'),(896,'credit','Credit','دائن','ক্রেডিট'),(897,'template_name','Template Name ','اسم النموذج','টেমপ্লেট নাম'),(898,'sms_template','SMS Template','نموذج رسالة SMS','এসএমএস টেমপ্লেট'),(899,'sms_template_warning','Please Use ','يرجى استخدام','অনুগ্রহ করে ব্যবহার করুন'),(900,'userid','User ID','معرف المستخدم','ইউজার আইডি'),(901,'from','From','من','হতে'),(902,'opening_cash_and_equivalent','Opening Cash & Equivalent','النقدية الافتتاحية وما يعادلها','প্রারম্ভিক নগদ ও সমতুল্য'),(903,'amount_in_Dollar','Amount In Dollar','المبلغ بالدولار','ডলারে পরিমাণ'),(904,'pre_balance','Pre Balance','الرصيد السابق','পূর্ববর্তী ব্যালেন্স'),(905,'current_balance','Current Balance','الرصيد الحالي','বর্তমান ব্যালেন্স'),(906,'with_details','With Details','مع التفاصيل','বিস্তারিতসহ'),(907,'credit_account_head','Credit Account Head','رأس حساب الدائن','ক্রেডিট অ্যাকাউন্ট হেড'),(908,'gl_head','GL Head','رأس دفتر الأستاذ العام','জিএল হেড'),(909,'transaction_head','Transaction Head','رأس المعاملة','লেনদেন হেড'),(910,'confirm','Confirm','تأكيد','নিশ্চিত করুন'),(911,'s_rate','Rate','المعدل / السعر','রেট'),(912,'web_setting','Web Setting','إعدادات الموقع','ওয়েব সেটিং'),(913,'banner_setting','Banner Setting','إعدادات البانر','ব্যানার সেটিং'),(914,'menu_setting','Menu Setting','إعدادات القائمة','মেনু সেটিং'),(915,'widget_setting','Widget Setting','إعدادات الودجت','উইজেট সেটিং'),(916,'add_banner','Add Banner','إضافة بانر','ব্যানার যোগ করুন'),(917,'bannertype','Add Banner Type','إضافة نوع البانر','ব্যানারের ধরন যোগ করুন'),(918,'banner_list','Banner List','قائمة البانرات','ব্যানার তালিকা'),(919,'title','Title','العنوان','শিরোনাম'),(920,'subtitle','Sub Title','عنوان فرعي','উপ-শিরোনাম'),(921,'banner_type','Banner Type','نوع البانر','ব্যানারের ধরন'),(922,'link_url','Link URL','رابط الوصلة','লিঙ্ক ইউআরএল'),(923,'banner_edit','Banner Update','تحديث البانر','ব্যানার আপডেট'),(924,'menu_name','Menu Name','اسم القائمة','মেনুর নাম'),(925,'menu_url','Menu Slug','رابط القائمة المختصر','মেনু স্লাগ'),(926,'sub_menu','Sub Menu','قائمة فرعية','সাব মেনু'),(927,'add_menu','Add Menu','إضافة قائمة','মেনু যোগ করুন'),(928,'parent_menu','Parent Menu','القائمة الأصلية','প্যারেন্ট মেনু'),(929,'widget_name','Widget Name','اسم الودجت','উইজেটের নাম'),(930,'widget_title','Widget Title','عنوان الودجت','উইজেট শিরোনাম'),(931,'widget_desc','Description','الوصف','বর্ণনা'),(932,'add_widget','Add New','إضافة جديد','নতুন যোগ করুন'),(933,'common_setting','Common Setting','إعدادات عامة','সাধারণ সেটিংস'),(934,'bannersize','Banner Size','حجم البانر','ব্যানারের সাইজ'),(936,'height','Height','الارتفاع','উচ্চতা'),(937,'exclusive','Exclusive','حصري','এক্সক্লুসিভ'),(938,'best_Offers','Best Offer','أفضل عرض','সেরা অফার'),(939,'invalid_size','Invalid Size','حجم غير صالح','অকার্যকর সাইজ'),(940,'confirm_reservation','Confirm Reservation','تأكيد الحجز','রিজার্ভেশন নিশ্চিত করুন'),(941,'food_details','Food Details','تفاصيل الطعام','খাবারের বিস্তারিত'),(942,'email_setting','Email Setting','إعدادات البريد الإلكتروني','ইমেইল সেটিং'),(943,'contact_email_list','Contact List','قائمة الاتصال','যোগাযোগের তালিকা'),(944,'subscribelist','Subscribe List','قائمة المشتركين','সাবস্ক্রাইব তালিকা'),(945,'contact_send','Your Contact Information Send Successfully.','تم إرسال معلومات الاتصال الخاصة بك بنجاح.','আপনার যোগাযোগের তথ্য সফলভাবে পাঠানো হয়েছে।'),(946,'couponlist','Coupon List','قائمة الكوبونات','কুপন তালিকা'),(947,'add_coupon','Add Coupon','إضافة كوبون','কুপন যোগ করুন'),(948,'coupon_Code','Coupon Code','رمز الكوبون','কুপন কোড'),(949,'coupon_rate','Coupon Value','قيمة الكوبون','কুপনের মান'),(950,'coupon_startdate','Start Date','تاريخ البدء','শুরুর তারিখ'),(951,'coupon_enddate','End Date','تاريخ الانتهاء','শেষের তারিখ'),(952,'coupon_edit','Update Coupon','تحديث الكوبون','কুপন আপডেট করুন'),(953,'rating','Rating ','التقييم','রেটিং'),(954,'add_rating','Add Rating','إضافة تقييم','রেটিং যোগ করুন'),(955,'reviewtxt','Review Text','نص المراجعة','রিভিউ টেক্সট'),(956,'rating_edit','Rating Update','تحديث التقييم','রেটিং আপডেট'),(957,'customer_rating','Customer Rating','تقييم العملاء','গ্রাহকের রেটিং'),(958,'country_list','Country List','قائمة الدول','দেশের তালিকা'),(959,'countryname','Country Name','اسم الدولة','দেশের নাম'),(960,'add_country','Add Country','إضافة دولة','দেশ যোগ করুন'),(961,'edit_country','Update Country','تحديث الدولة','দেশ আপডেট করুন'),(962,'add_state','Add State','إضافة ولاية/محافظة','রাজ্য/বিভাগ যোগ করুন'),(963,'edit_state','State Update','تحديث الولاية/المحافظة','রাজ্য/বিভাগ আপডেট'),(964,'state','State','الولاية/المحافظة','রাজ্য/বিভাগ'),(965,'city','City','المدينة','শহর'),(966,'add_city','Add City','إضافة مدينة','শহর যোগ করুন'),(967,'edit_city','City Update','تحديث المدينة','শহর আপডেট'),(968,'country','Country','الدولة','দেশ'),(969,'state_list','State List','قائمة الولايات/المحافظات','রাজ্য/বিভাগের তালিকা'),(970,'city_list','All City','كل المدن','সব শহর'),(971,'server_setting','App Setting','إعدادات التطبيق','অ্যাপ সেটিং'),(972,'netip','Your Local Host Full URL','رابط المضيف المحلي الكامل','লোকাল হোস্ট ফুল ইউআরএল'),(974,'onlinebdname','Online Database Name','اسم قاعدة البيانات الأونلاين','অনলাইন ডাটাবেস নাম'),(975,'dbuser','Database User','مستخدم قاعدة البيانات','ডাটাবেস ইউজার'),(976,'dbpassword','Database Password','كلمة مرور قاعدة البيانات','ডাটাবেস পাসওয়ার্ড'),(977,'dbhost','Database Host Name','اسم مضيف قاعدة البيانات','ডাটাবেস হোস্ট নাম'),(978,'social_setting','Social Setting','إعدادات التواصل الاجتماعي','সোশ্যাল সেটিং'),(979,'url_link','URL','رابط URL','ইউআরএল'),(980,'sicon','Select Icon','اختر أيقونة','আইকন নির্বাচন করুন'),(981,'ord_failed','Order Failed!!!','فشل الطلب!!!','অর্ডার ব্যর্থ হয়েছে!!!'),(982,'failed_msg','Order not placed due to some reason. Please Try Again!!!. Thank You !!!','لم يتم إتمام الطلب لسبب ما. يرجى المحاولة مرة أخرى!!! شكراً لك!!!','কিছু সমস্যার কারণে অর্ডারটি করা যায়নি। অনুগ্রহ করে আবার চেষ্টা করুন!!! ধন্যবাদ!!!'),(983,'ord_succ','Order Placed Successfully!!!','تم تقديم الطلب بنجاح!!!','অর্ডার সফলভাবে সম্পন্ন হয়েছে!!!'),(984,'succ_smg','Are you Sure to Print This Invoice????','هل أنت متأكد من طباعة هذه الفاتورة؟؟؟؟','আপনি কি নিশ্চিত যে এই ইনভয়েসটি প্রিন্ট করবেন????'),(985,'no_order_run','No Order Running','لا توجد طلبات جارية','কোনো অর্ডার রানিং নেই'),(986,'thirdpartycustomer_list','Third-Party Customers','عملاء الطرف الثالث','থার্ড-পার্টি কাস্টমার'),(987,'3rd_customer_list','Third-Party Customers List','قائمة عملاء الطرف الثالث','থার্ড-পার্টি কাস্টমার তালিকা'),(988,'3rdcompany_name','Company Name','اسم الشركة','কোম্পানির নাম'),(989,'add_3rdparty_comapny','Add New Company','إضافة شركة جديدة','নতুন কোম্পানি যোগ করুন'),(990,'update_3rdparty','Update Company','تحديث الشركة','কোম্পানি আপডেট করুন'),(991,'commision','Commission','عمولة','কমিশন'),(992,'list_of_card_terminal','Card Terminal List','قائمة أجهزة نقاط البيع','কার্ড টার্মিনাল তালিকা'),(993,'add_new_terminal','Add New Terminal','إضافة جهاز جديد','নতুন টার্মিনাল যোগ করুন'),(994,'update_terminal','Update Terminal','تحديث الجهاز','টার্মিনাল আপডেট করুন'),(995,'card_terminal_name','Card Terminal Name','اسم جهاز نقطة البيع','কার্ড টার্মিনাল নাম'),(996,'list_of_bank','Bank List','قائمة البنوك','ব্যাংক তালিকা'),(997,'add_bank','Add New Bank','إضافة بنك جديد','নতুন ব্যাংক যোগ করুন'),(998,'update_bank','Update Bank','تحديث البنك','ব্যাংক আপডেট করুন'),(999,'bank_name','Bank Name','اسم البنك','ব্যাংকের নাম'),(1000,'sell_report_filter','Sale Report Filtering','تصفية تقرير المبيعات','বিক্রয় রিপোর্ট ফিল্টারিং'),(1001,'sms_setting','SMS Setting','إعدادات الرسائل SMS','এসএমএস সেটিং'),(1002,'sms_configuration','SMS Configuration','تهيئة رسائل SMS','এসএমএস কনফিগারেশন'),(1003,'sms_temp','SMS Template','نموذج رسالة SMS','এসএমএস টেমপ্লেট'),(1004,'candidate_name','Candidate Name','اسم المرشح','প্রার্থীর নাম'),(1005,'assign1_role','Assign Role','تعيين دور','রোল বরাদ্দ করুন'),(1006,'customer_list','Customer List','قائمة العملاء','গ্রাহক তালিকা'),(1007,'customer_name','Customer Name','اسم العميل','গ্রাহকের নাম'),(1008,'update_ord','Update Order','تحديث الطلب','অর্ডার আপডেট করুন'),(1009,'final_report','Final Report','التقرير النهائي','চূড়ান্ত রিপোর্ট'),(1010,'ehrm','HRM','إدارة الموارد البشرية','এইচআরএম'),(1011,'add_expense_item','Add Expense Item','إضافة بند مصروفات','ব্যয় আইটেম যোগ করুন'),(1012,'manage_expense_item','Manage Expense Item','إدارة بنود المصروفات','ব্যয় আইটেম পরিচালনা'),(1013,'add_expense','Add Expense','إضافة مصروف','ব্যয় যোগ করুন'),(1014,'manage_expense','Manage Expense','إدارة المصروفات','ব্যয় পরিচালনা'),(1015,'expense_statement','Expense Statement','كشف المصروفات','ব্যয় বিবরণী'),(1016,'expense_type','Expense Type','نوع المصروف','ব্যয়ের ধরন'),(1017,'expense_item_name','Expense Item Name','اسم بند المصروف','ব্যয় আইটেমের নাম'),(1018,'expense','Expense','مصروف','ব্যয়'),(1020,'signature_pic','Signature Picture','صورة التوقيع','স্বাক্ষরের ছবি'),(1021,'branch1','Branch','فرع','শাখা'),(1022,'ac_no','A/C Number','رقم الحساب','অ্যাকাউন্ট নম্বর'),(1023,'ac_name','A/C Name','اسم الحساب','অ্যাকাউন্টের নাম'),(1024,'bank_transaction','Bank Transaction','معاملات بنكية','ব্যাংক লেনদেন'),(1025,'bank','Bank','بنك','ব্যাংক'),(1027,'bank_ledger','Bank Ledger','دفتر أستاذ البنك','ব্যাংক লেজার'),(1028,'note_name','Note Name','اسم الملاحظة','নোটের নাম'),(1029,'balance','Balance','الرصيد','ব্যালেন্স'),(1030,'previous_balance','Previous Credit Balance','الرصيد الدائن السابق','পূর্ববর্তী ক্রেডিট ব্যালেন্স'),(1031,'manage_supplier_ledger','Manage supplier Ledger','إدارة دفتر أستاذ المورد','সরবরাহকারী লেজার পরিচালনা'),(1032,'supplier_ledger','Supplier Ledger','دفتر أستاذ المورد','সরবরাহকারী লেজার'),(1033,'print','Print','طباعة','প্রিন্ট'),(1034,'select_supplier','Select Supplier','اختر المورد','সরবরাহকারী নির্বাচন করুন'),(1035,'deposite_id','Deposit ID','معرف الإيداع','ডিপোজিট আইডি'),(1036,'print_date','Print Date','تاريخ الطباعة','প্রিন্টের তারিখ'),(1037,'manage_bank','Manage Bank','إدارة البنك','ব্যাংক পরিচালনা'),(1038,'add_new_bank','Add New Bank','إضافة بنك جديد','নতুন ব্যাংক যোগ করুন'),(1039,'bank_list','Bank List','قائمة البنوك','ব্যাংক তালিকা'),(1040,'bank_edit','Bank Edit','تعديل البنك','ব্যাংক এডিট'),(1041,'debit_plus','Debit (+)','مدين (+)','ডেবিট (+)'),(1042,'credit_minus','Credit (-)','دائن (-)','ক্রেডিট (-)'),(1043,'withdraw_deposite_id','Withdraw / Deposit ID','معرف السحب / الإيداع','উত্তোলন / ডিপোজিট আইডি'),(1044,'cash_adjustment','Cash Adjustment','تسوية نقدية','ক্যাশ অ্যাডজাস্টমেন্ট'),(1045,'adjustment_type','Adjustment Type','نوع التسوية','অ্যাডজাস্টমেন্টের ধরন'),(1046,'supplier_payment','Supplier Payment','دفع للمورد','সরবরাহকারী পেমেন্ট'),(1047,'prepared_by','Prepared By','أعده','প্রস্তুতকারী'),(1048,'authorized_signature','Authorized Signature','توقيع معتمد','অনুমোদিত স্বাক্ষর'),(1049,'chairman','Chairman','رئيس المجلس','চেয়ারম্যান'),(1050,'kitchen_dashboard','Kitchen Dashboard','لوحة تحكم المطبخ','রান্নাঘর ড্যাশবোর্ড'),(1051,'counter_dashboard','Counter Dashboard','لوحة تحكم الكاونটার','কাউন্টার ড্যাশবোর্ড'),(1052,'nw_order','New Order','طلب جديد','নতুন অর্ডার'),(1053,'ongoingorder','On Going Order','طلب جاري','চলমান অর্ডার'),(1054,'tdayorder','Today Order','طلب اليوم','আজকের অর্ডার'),(1055,'onlineord','Online Order ','طلب أونلاين','অনলাইন অর্ডার'),(1056,'table','Table','طاولة','টেবিল'),(1057,'waiter','Waiter','نادل','ওয়েটার'),(1058,'del_company','Delivery Company','شركة توصيل','ডেলিভারি কোম্পানি'),(1059,'cookedtime','Cooking Time','وقت الطبخ','রান্নার সময়'),(1060,'ord_num','Order Number','رقم الطلب','অর্ডার নম্বর'),(1061,'cmplt','Complete','مكتمل','সম্পন্ন'),(1062,'sl_payment','Select Your Payment Method','اختر طريقة الدفع الخاصة بك','আপনার পেমেন্ট মেথড নির্বাচন করুন'),(1063,'paymd','Payment Method','طريقة الدفع','পেমেন্ট মেথড'),(1064,'crd_terminal','Card Terminal','جهاز بطاقات','কার্ড টার্মিনাল'),(1065,'sl_bank','Select Bank','اختر البنك','ব্যাংক নির্বাচন করুন'),(1066,'lstdigit','Last 4 Digit','آخر 4 أرقام','শেষ 8 ডিজিট'),(1067,'cuspayment','Customer Payment','دفع العميل','গ্রাহক পেমেন্ট'),(1068,'cng_amount','Changes Amount','مبلغ الباقي','পরিবর্তিত পরিমাণ (বাকি টাকা)'),(1069,'pay_print','Pay Now & Print Invoice','ادفع الآن واطبع الفاتورة','এখনই পেমেন্ট করুন এবং ইনভয়েস প্রিন্ট করুন'),(1070,'payn','Pay Now','ادفع الآن','এখনই পেমেন্ট করুন'),(1071,'ordid','Order ID','معرف الطلب','অর্ডার আইডি'),(1072,'can_reason','Cancel Reason','سبب الإلغاء','বাতিলের কারণ'),(1073,'can_ord','Cancel Order','إلغاء الطلب','অর্ডার বাতিল করুন'),(1074,'close','Close','إغلاق','বন্ধ করুন'),(1075,'add_customer','Add Customer','إضافة عميل','গ্রাহক যোগ করুন'),(1076,'fav_addesrr','Favorite Address','العنوان المفضل','প্রিয় ঠিকানা'),(1077,'tabltno','Table No','رقم الطاولة','টেবিল নম্বর'),(1078,'ordate','Order Date','تاريخ الطلب','অর্ডারের তারিখ'),(1079,'payment_status','Payment Status','حالة الدفع','পেমেন্ট স্ট্যাটাস'),(1080,'ordtcoun','Order Time Countdown Board','لوحة العد التنازلي لوقت الطلب','অর্ডার টাইম কাউন্টডাউন বোর্ড'),(1081,'remtime','Remaining Time','الوقت المتبقي','অবশিষ্ট সময়'),(1082,'ordtime','Order Time','وقت الطلب','অর্ডারের সময়'),(1083,'ord','Order','طلب','অর্ডার'),(1084,'tok','Token','رمز / توكن','টোকেন'),(1085,'view_ord','View Order','عرض الطلب','অর্ডার দেখুন'),(1086,'fdready','Food Ready','الطعام جاهز','খাবার তৈরি'),(1087,'fdnready','Food Not Ready','الطعام غير جاهز','খাবার তৈরি হয়নি'),(1088,'foodrfs','Food is Ready for Served!!','الطعام جاهز للتقديم!!','খাবার পরিবেশনের জন্য তৈরি!!'),(1089,'foodnrfs','Food Not Ready for Served','الطعام غير جاهজ للتقديم','খাবার পরিবেশনের জন্য তৈরি হয়নি'),(1090,'ordready','Order Ready','الطلب جاهز','অর্ডার তৈরি'),(1091,'sele_by_date','Sale By Date','المبيعات حسب التاريخ','তারিখ অনুযায়ী বিক্রয়'),(1092,'withdetails','With Details','مع التفاصيل','বিস্তারিতসহ'),(1093,'topeneqv','Total Opening Cash & Cash Equivalent','إجمالي النقدية الافتتاحية وما يعادلها','মোট প্রারম্ভিক নগদ ও নগদ সমতুল্য'),(1094,'cashopen','Cashflow from Operating Activities','التدفقات النقدية من الأنشطة التشغيلية','পরিচালন কার্যক্রম থেকে নগদ প্রবাহ'),(1095,'payact','Payment for Other Operating Activities','مدفوعات للأنشطة التشغيلية الأخرى','অন্যান্য পরিচালনা কার্যক্রমের জন্য পেমেন্ট'),(1096,'cash_gand_lie','Cash generated from Operating Activities before Changing in Operating Assets & Liabilities','النقد المتولد من الأنشطة التشغيلية قبل التغير في الأصول والالتزامات التشغيلية','পরিচালন সম্পদ ও দায় পরিবর্তনের পূর্বে পরিচালন কার্যক্রম থেকে উৎপন্ন নগদ'),(1097,'casfactive','Cashflow from Non Operating Activities','التدفقات النقدية من الأنشطة غير التشغيلية','অ-পরিচালন কার্যক্রম থেকে নগদ প্রবাহ'),(1098,'cashnonlia','Cash generated from Non Operating Activities before Changing in Operating Assets & Liabilities','النقد المتولد من الأنشطة غير التشغيلية قبل التغير في الأصول والالتزامات التشغيلية','অ-পরিচালন সম্পদ ও দায় পরিবর্তনের পূর্বে অ-পরিচালন কার্যক্রম থেকে উৎপন্ন নগদ'),(1099,'incdre','Increase/Decrease in Operating Assets & Liabilities','الزيادة/النقص في الأصول والالتزامات التشغيلية','পরিচালন সম্পদ ও দায়ের বৃদ্ধি/হ্রাস'),(1100,'Tincdre','Total Increase/Decrease','إجمالي الزيادة/النقص','মোট বৃদ্ধি/হ্রাস'),(1101,'netopenactv','Net Cash From Operating/Non Operating Activities','صافي النقد من الأنشطة التشغيلية وغير التشغيلية','পরিচালন/অ-পরিচালন কার্যক্রম থেকে নিট নগদ'),(1102,'cfact','Cash Flow from Investing Activities','التدفقات النقدية من الأنشطة الاستثمارية','বিনিয়োগ কার্যক্রম থেকে নগদ প্রবাহ'),(1103,'ncuia','Net Cash Used Investing Activities','صافي النقد المستخدم في الأنشطة الاستثمارية','বিনিয়োগ কার্যক্রমে ব্যবহৃত নিট নগদ'),(1104,'cfffa','Cash Flow from Financing Activities','التدفقات النقدية من الأنشطة التمويلية','অর্থায়ন কার্যক্রম থেকে নগদ প্রবাহ'),(1105,'netcufa','Net  Cash Used Financing Activities','صافي النقد المستخدم في الأنشطة التمويلية','অর্থায়ন কার্যক্রমে ব্যবহৃত নিট নগদ'),(1106,'ncio','Net Cash Inflow/Outflow','صافي التدفقات النقدية الداخلة/الخارجة','নিট নগদ অন্তপ্রবাহ/বহিঃপ্রবাহ'),(1107,'pflos','Profit Loss','الأرباح والخسائر','লাভ-ক্ষতি'),(1108,'clcEq','Closing Cash & Cash Equivalent:','النقدية الختامية وما يعادلها:','সমাপনী নগদ ও সমতুল্য:'),(1109,'TcccE','Total Closing Cash & Cash Equivalent','إجمالي النقدية الختامية وما يعادلها','মোট সমাপনী নগদ ও সমতুল্য'),(1110,'pp_by','Prepared By','أعده','প্রস্তুতকারী'),(1111,'act','Accounts','الحسابات','হিসাবসমূহ'),(1112,'ausig','Authorized Signature','توقيع معتمد','অনুমোদিত স্বাক্ষর'),(1113,'particls','Particulars','التفاصيل / البيانات','বিবরণ'),(1114,'back','Back','رجوع','পিছনে'),(1115,'bk_vouchar','Bank Book Voucher','سند دفتر البنك','ব্যাংক বুক ভাউচার'),(1116,'errorajdata','Error get data from ajax','خطأ في جلب البيانات من ajax','ajax থেকে তথ্য পেতে সমস্যা হয়েছে'),(1117,'reach_limit','You have reached the limit of adding','لقد وصلت إلى الحد الأقصى للإضافة','আপনি যোগ করার সীমা অতিক্রম করেছেন'),(1118,'inpt','inputs','المدخلات','ইনপুটসমূহ'),(1119,'cantdel','There only one row you can\'t delete.','توجد صف واحد فقط، لا يمكنك حذفه.','এখানে মাত্র একটি রো আছে যা আপনি মুছতে পারবেন না।'),(1120,'slsuplier','Select Supplier','اختر المورد','সরবরাহকারী নির্বাচন করুন'),(1121,'ptype','Payment Type','نوع الدفع','পেমেন্ট ধরণ'),(1122,'casp','Cash Payment','الدفع نقداً','নগদ পেমেন্ট'),(1123,'bnkp','Bank Payment','الدفع البنكي','ব্যাংক পেমেন্ট'),(1124,'slbank','Select Bank','اختر البنك','ব্যাংক নির্বাচন করুন'),(1125,'cscrv','Cash Credit Voucher','سند قبض نقدي','ক্যাশ ক্রেডিট ভাউচার'),(1126,'ac_code','Account Code','كود الحساب','অ্যাকাউন্ট কোড'),(1127,'ac_head','Account Head','رأس الحساب','অ্যাকাউন্ট হেড'),(1128,'iword','In word','بالكلمات','কথায় (In word)'),(1129,'ac_office','Accounts Officer','مسؤول حسابات','হিসাব কর্মকর্তা'),(1130,'latestv','Latest version','أحدث إصدار','সর্বশেষ সংস্করণ'),(1131,'after19','Auto Update Feature working On  after 1.9','ميزة التحديث التلقائي تعمل بعد الإصدار 1.9','অটো আপডেট ফিচার ১.৯ সংস্করণের পর থেকে কাজ করবে'),(1132,'crver','Current version','الإصدار الحالي','বর্তমান সংস্করণ'),(1133,'notesupdate','note: strongly recommended to backup your <b>SOURCE FILE</b> and <b>DATABASE</b> before update.','ملاحظة: يوصى بشدة بعمل نسخة احتياطية من <b>ملف المصدر</b> و <b>قاعدة البيانات</b> قبل التحديث.','দ্রষ্টব্য: আপডেটের আগে আপনার <b>সোর্স ফাইল</b> এবং <b>ডাটাবেস</b> ব্যাকআপ নেওয়ার পরামর্শ দেওয়া হচ্ছে।'),(1134,'noupdates','No Update available','لا توجد تحديثات متاحة','কোন আপডেট নেই'),(1135,'lic_pur_key','License/Purchase key','مفتاح الترخيص/الشراء','লাইসেন্স/পারচেজ কি'),(1136,'lifeord','Lifetime Orders','إجمالي الطلبات مدى الحياة','লাইফটাইম অর্ডার'),(1137,'tdaysell','Today Sale','مبيعات اليوم','আজকের বিক্রয়'),(1138,'tcustomer','Total Customer','إجمالي العملاء','মোট গ্রাহক'),(1139,'tdeliv','Total Delivered','إجمالي ما تم تسليمه','মোট ডেলিভারি'),(1140,'treserv','Total Reservation','إجمالي الحجوزات','মোট রিজার্ভেশন'),(1141,'latestord','Latest Order','أحدث الطلبات','সর্বশেষ অর্ডার'),(1142,'latest_reser','Latest Reservation','أحدث الحجوزات','সর্বশেষ রিজার্ভেশন'),(1143,'ord_number','Order No.','رقم الطلب','অর্ডার নম্বর'),(1144,'latestolorder','Latest Online Order','أحدث الطلبات عبر الإنترنت','সর্বশেষ অনলাইন অর্ডার'),(1145,'monsalamntorder','Monthly Sales Amount and Order','كمية المبيعات والطلبات الشهرية','মাসিক বিক্রয়ের পরিমাণ ও অর্ডার'),(1146,'onlineofline','Online Vs Offline Order & Sales','الطلبات والمبيعات (أونلاين مقابل أوفلاين)','অনলাইন বনাম অফলাইন অর্ডার ও বিক্রয়'),(1147,'pending_ord','Pending Order','طلب معلق','পেন্ডিং অর্ডার'),(1148,'onlinesamnt','Online Sale Amount','مبلغ مبيعات الأونلاين','অনলাইন বিক্রয়ের পরিমাণ'),(1149,'onlineordnum','Online Order Number','عدد طلبات الأونلاين','অনলাইন অর্ডারের সংখ্যা'),(1150,'offsalamnt','Offline Sale Amount','مبلغ مبيعات الأوفلاين','অফলাইন বিক্রয়ের পরিমাণ'),(1151,'offlordnum','Offline Order Number','عدد طلبات الأوفلاين','অফলাইন অর্ডারের সংখ্যা'),(1152,'saleamnt','Sale Amount','مبلغ البيع','বিক্রয়ের পরিমাণ'),(1153,'ordnumb','Order Number','رقم الطلب','অর্ডার নম্বর'),(1154,'store_name','Store Name','اسم المتجر','স্টোরের নাম'),(1155,'opent','Available On','متاح في','উপলব্ধ'),(1156,'closeTime','Closing Time','وقت الإغلاق','বন্ধের সময়'),(1157,'sldistype','Select Discount Type','اختر نوع الخصم','ডিসকাউন্ট ধরণ নির্বাচন করুন'),(1158,'distype','Discount Type','نوع الخصم','ডিসকাউন্টের ধরণ'),(1159,'percent','Percent','نسبة مئوية','শতকরা (Percent)'),(1160,'sl_se_ch_ty','Select Service Charge Type','اختر نوع رسوم الخدمة','সার্ভিস চার্জের ধরণ নির্বাচন করুন'),(1161,'vatset','VAT Setting(%)','إعداد ضريبة القيمة المضافة (%)','ভ্যাট সেটআপ (%)'),(1162,'mindeltime','Min. Delivery Time','أقل وقت للتوصيل','ন্যূনতম ডেলিভারি সময়'),(1163,'dateformat','Date Format','تنسيق التاريخ','তারিখের ফরম্যাট'),(1164,'sedateformat','Seletet Date Format','اختر تنسيق التاريخ','তারিখের ফরম্যাট নির্বাচন করুন'),(1165,'add_menu_item','Add Menu Item','إضافة عنصر للقائمة','মেনু আইটেম যোগ করুন'),(1166,'menu_title','Menu Title','عنوان القائمة','মেনুর শিরোনাম'),(1167,'can_create','Can Create','يمكنه الإضافة','তৈরি করতে পারবে'),(1168,'can_read','Can Read','يمكنه القراءة','দেখতে পারবে'),(1169,'can_edit','Can Edit','يمكنه التعديل','এডিট করতে পারবে'),(1170,'can_delete','Can Delete','يمكنه الحذف','মুছতে পারবে'),(1171,'smsrankgateway','To get <b>50</b> free SMS from smsrank.com click','للحصول على <b>50</b> رسالة مجانية من smsrank.com اضغط','smsrank.com থেকে <b>৫০টি</b> ফ্রি এসএমএস পেতে ক্লিক করুন'),(1172,'ranktext',' and register in registration section click Already Envato user and put your envato purchase key and product id  after registration put your username and password into the password and user name field this form.',' وسجل في قسم التسجيل اضغط على مستخدم Envato وضع مفتاح الشراء ومعرف المنتج وبعد التسجيل ضع اسم المستخدم وكلمة المرور في الحقول المخصصة.',' এবং রেজিস্ট্রেশন সেকশনে \"Already Envato user\" ক্লিক করে আপনার পারচেজ কি ও প্রোডাক্ট আইডি দিন। রেজিস্ট্রেশনের পর এই ফর্মের ইউজার নেম ও পাসওয়ার্ড ফিল্ডে তথ্য দিন।'),(1173,'managementsection','This Section is Use Only for Store Management.','هذا القسم مخصص لإدارة المتجر فقط.','এই বিভাগটি শুধুমাত্র স্টোর ম্যানেজমেন্টের জন্য।'),(1174,'width','Width','العرض','প্রস্থ'),(1175,'protocal','Protocol','البروتوكول','প্রটোকল'),(1176,'mailpath','Mail Path','مسار البريد','মেইল পাথ'),(1177,'Mail_type','Mail Type','نوع البريد','মেইলের ধরণ'),(1178,'smtp_host','SMTP Host','مضيف SMTP','SMTP হোস্ট'),(1179,'smtp_post','SMTP Port','منفذ SMTP','SMTP পোর্ট'),(1180,'sender_email','Sender Email','بريد المرسل','প্রেরকের ইমেইল'),(1181,'smtp_password','SMTP Password','كلمة مرور SMTP','SMTP পাসওয়ার্ড'),(1183,'powered_by','Powered By Text','نص الحقوق (Powered By)','পাওয়ার্ড বাই টেক্সট'),(1184,'item_information','Item Information','معلومات الصنف','আইটেমের তথ্য'),(1185,'size','Size','الحجم','সাইজ'),(1186,'qty','Quantity','الكمية','পরিমাণ'),(1187,'addons_name','Add-ons Name ','اسم الإضافات','অ্যাড-অনস এর নাম'),(1188,'addons_qty','Add-ons Qty','كمية الإضافات','অ্যাড-অনস এর পরিমাণ'),(1190,'item','Item','الصنف','আইটেম'),(1191,'unit_price','Unit Price','سعر الوحدة','ইউনিট মূল্য'),(1192,'total_price','Total Price','إجمالي السعر','মোট মূল্য'),(1193,'order_status','Order Status','حالة الطلب','অর্ডারের অবস্থা'),(1194,'served','Served','تم التقديم','পরিবেশন করা হয়েছে'),(1195,'cancel_reason','Cancel Reason','سبب الإلغاء','বাতিলের কারণ'),(1196,'customer_order','Customer Notes','ملاحظات العميل','গ্রাহকের নোট'),(1197,'customerpicktime','Customer Pick-up Date and time','تاريخ ووقت استلام العميل','গ্রাহকের পিক-আপ এর তারিখ ও সময়'),(1199,'service_chrg','Service Charge','رسوم الخدمة','সার্ভিস চার্জ'),(1200,'customer_paid_amount','Customer Paid Amount','المبلغ المدفوع من العميل','গ্রাহকের প্রদানকৃত টাকা'),(1201,'change_due','Change Due','الباقي / الفكة','ফেরতযোগ্য টাকা (Change Due)'),(1202,'total_due','Total Due','إجمالي المستحق','মোট বকেয়া'),(1203,'powerbybdtask','Powered  By: Projuktisheba, https://Projuktisheba.com','مشغل بواسطة: Projuktisheba, https://Projuktisheba.com','পাওয়ার্ড বাই: বিডিটাস্ক, https://Projuktisheba.com'),(1204,'recept','Receipt  No','رقم الإيصال','রশিদ নং'),(1205,'orderno','Order No.','رقم الطلب','অর্ডার নম্বর'),(1206,'ref_page','Refresh Page','تحديث الصفحة','পেজ রিফ্রেশ করুন'),(1207,'orderid','Order ID','معرف الطلب','অর্ডার আইডি'),(1208,'all','All','الكل','সব'),(1209,'vat_tax1','Vat/Tax','الضريبة','ভ্যাট/ট্যাক্স'),(1210,'ord_uodate_success','Order Update Successfully!!!','تم تحديث الطلب بنجاح!!!','অর্ডার সফলভাবে আপডেট হয়েছে!!!'),(1211,'do_print_token','Do you Want to Print Token No.???','هل تريد طباعة رقم التوكن؟','আপনি কি টোকেন নম্বর প্রিন্ট করতে চান?'),(1212,'req_failed','Request Failed, Please check your code and try again!','فشل الطلب، يرجى التحقق من الكود والمحاولة مرة أخرى!','অনুরোধ ব্যর্থ হয়েছে, কোড চেক করে আবার চেষ্টা করুন!'),(1213,'ord_places','Order Placed Successfully','تم تقديم الطلب بنجاح','অর্ডার সফলভাবে সম্পন্ন হয়েছে'),(1214,'do_print_in','Do you Want to Print Invoice???','هل تريد طباعة الفاتورة؟','আপনি কি ইনভয়েস প্রিন্ট করতে চান?'),(1215,'ord_complte','Order Completed','اكتمل الطلب','অর্ডার সম্পন্ন'),(1216,'ord_com_sucs','Order Completed Successfully','تم اكتمال الطلب بنجاح','অর্ডার সফলভাবে সম্পন্ন হয়েছে'),(1217,'token_no','Token NO','رقم التوكن','টোকেন নম্বর'),(1218,'qr-order','QR Order','طلب QR','কিউআর অর্ডার'),(1219,'cuschange','Customer Change','باقي العميل','গ্রাহকের পাওনা'),(1220,'order_successfully_placed','Order Has Been Placed Successfully!','تم تقديم الطلب بنجاح!','অর্ডারটি সফলভাবে গ্রহণ করা হয়েছে!'),(1221,'kitchen_setting','kitchen Setting','إعدادات المطبخ','রান্নাঘর সেটিং'),(1222,'kitchen_name','Kitchen Name','اسم المطبخ','রান্নাঘরের নাম'),(1223,'kitchen_user_assign','Assign Kitchen User','تعيين مستخدم للمطبخ','রান্নাঘর ইউজার এসাইন'),(1224,'kitchen_list','Kitchen List','قائمة المطابخ','রান্নাঘরের তালিকা'),(1225,'add_kitchen','Add Kitchen','إضافة مطبخ','রান্নাঘর যোগ করুন'),(1226,'kitchen_assign','Kitchen Assign','تعيين مطبخ','রান্নাঘর বরাদ্দ'),(1227,'kitchen_edit','Kitchen Edit','تعديل المطبخ','রান্নাঘর এডিট'),(1228,'please_try_again_userassign','This user is already assign in this kitchen','هذا المستخدم معين بالفعل في هذا المطبخ','এই ব্যবহারকারী ইতিমধ্যে এই রান্নাঘরে এসাইন করা হয়েছে'),(1229,'select_kitchen','Select Kitchen','اختر المطبخ','রান্নাঘর নির্বাচন করুন'),(1230,'memberid','Member ID','معرف العضو','মেম্বার আইডি'),(1231,'member_name','Member Name','اسم العضو','মেম্বারের নাম'),(1232,'add_member','Add New Member','إضافة عضو جديد','নতুন মেম্বার যোগ করুন'),(1233,'update_member','Update Member','تحديث العضو','মেম্বার আপডেট করুন'),(1234,'member_list','Member List','قائمة الأعضاء','মেম্বার তালিকা'),(1236,'meminfo','Member Manage','إدارة الأعضاء','মেম্বার ম্যানেজমেন্ট'),(1237,'blocked','Blocked','محظور','ব্লকড'),(1238,'memberid_exist','Member ID Already Exists. Please Try Another.','معرف العضو موجود بالفعل. يرجى تجربة واحد آخر.','এই মেম্বার আইডি ইতিমধ্যে আছে। অন্যটি চেষ্টা করুন।'),(1239,'add_new_payment_type','Add New Payment Method','إضافة طريقة دفع جديدة','নতুন পেমেন্ট মেথড যোগ করুন'),(1240,'sell_report_items','Items Sales Report','تقرير مبيعات الأصناف','আইটেম বিক্রয় রিপোর্ট'),(1241,'sell_report_waiters','Waiters Sales Report','تقرير مبيعات النادلين','ওয়েটার বিক্রয় রিপোর্ট'),(1242,'sell_report_delvirytype','Delivery Type Sales Report','تقرير مبيعات أنواع التوصيل','ডেলিভারি টাইপ বিক্রয় রিপোর্ট'),(1243,'sell_report_casher','Sale Report Cashier','تقرير مبيعات الكاشير','ক্যাশিয়ার বিক্রয় রিপোর্ট'),(1244,'ready_all_ietm','All Item Ready','كل الأصناف جاهزة','সব আইটেম তৈরি'),(1245,'unpaid_sell','Unpaid Sale','مبيعات غير مدفوعة','অপরিশোধিত বিক্রয়'),(1246,'kitchen_sell','Kitchen Sales Report','تقرير مবিعات المطبخ','রান্নাঘর বিক্রয় রিপোর্ট'),(1247,'order_total','Total Order ','إجمالي الطلبات','মোট অর্ডার'),(1248,'scharge_report','Service Charge Report ','تقرير رسوم الخدمة','সার্ভিস চার্জ রিপোর্ট'),(1249,'seo_setting','SEO Setting','إعدادات SEO','এসইও সেটিং'),(1250,'seo_title','Title','عنوان SEO','শিরোনাম'),(1251,'seo_keyword','Keyword','الكلمات المفتاحية','কি-ওয়ার্ড'),(1252,'seo_description','Description','الوصف','বর্ণনা'),(1257,'buy_now','Buy Now','اشترِ الآن','এখনই কিনুন'),(1264,'purchase_key','Purchase Key','مفتاح الشراء','পারচেজ কি'),(1271,'kitchen_status','Kitchen Status','حالة المطبخ','রান্নাঘরের অবস্থা'),(1278,'habittrack','Customer Habit List','قائمة عادات العملاء','গ্রাহকের অভ্যাসের তালিকা'),(1279,'review_rating','Review & Rating','المراجعات والتقييمات','রিভিউ ও রেটিং'),(1280,'pos_setting','POS Setting','إعدادات نقطة البيع','পিওএস সেটিং'),(1286,'month','Month','شهر','মাস'),(1287,'sl_option','Select Option','اختر خياراً','অপশন নির্বাচন করুন'),(1288,'sl_product','Search Product','البحث عن منتج','পণ্য খুঁজুন'),(1289,'quickorder','Quick Order','طلب سريع','দ্রুত অর্ডার'),(1290,'placeorder','Place Order','تقديم الطلب','অর্ডার করুন'),(1291,'type_slorder','Type and Select Order','اكتب واختر الطلب','টাইপ করুন এবং অর্ডার বেছে নিন'),(1292,'mergeord','Merge Order','دمج الطلبات','অর্ডার মার্জ করুন'),(1293,'Processingod','Processing...','جاري التنفيذ...','প্রসেসিং...'),(1294,'sLengthMenu','Display _MENU_ records per page','عرض _MENU_ سجلات لكل صفحة','প্রতি পৃষ্ঠায় _MENU_ রেকর্ড দেখান'),(1295,'sInfo','Showing _START_ to _END_ of _TOTAL_ entries','عرض من _START_ إلى _END_ من أصل _TOTAL_ مدخلات','_TOTAL_ এর মধ্যে _START_ থেকে _END_ রেকর্ড দেখানো হচ্ছে'),(1296,'sInfoEmpty','Showing 0 to 0 of 0 entries','عرض 0 إلى 0 من أصل 0 مدخلات','০ থেকে ০ এর মধ্যে ০ রেকর্ড দেখানো হচ্ছে'),(1297,'sInfoFiltered','(Filtered from _MAX_ Total Records)','(تصفية من إجمالي _MAX_ سجلات)','(_MAX_ মোট রেকর্ড থেকে ফিল্টার করা হয়েছে)'),(1298,'sLoadingRecords','Loading...','جاري التحميل...','লোড হচ্ছে...'),(1299,'sZeroRecords','Nothing found - sorry','لم يتم العثور على نتائج','দুঃখিত, কোনো তথ্য পাওয়া যায়নি'),(1300,'sEmptyTable','No Data Available in Table','لا توجد بيانات متاحة في الجدول','টেবিলে কোনো তথ্য নেই'),(1301,'sFirst','First','الأول','প্রথম'),(1302,'sLast','Last','الأخير','শেষ'),(1303,'sPrevious','Previous','السابق','পূর্ববর্তী'),(1304,'sNext','Next','التالي','পরবর্তী'),(1305,'sSortAscending','Activate to sort column ascending','تفعيل لفرز العمود تصاعدياً','কলাম ছোট থেকে বড় সাজাতে ক্লিক করুন'),(1306,'sSortDescending','Activate to Sort Column Descending','تفعيل لفرز العمود تنازلياً','কলাম বড় থেকে ছোট সাজাতে ক্লিক করুন'),(1307,'_sign','Show %d Rows','عرض %d صفوف','%d টি রো দেখান'),(1308,'_0sign','No Row Selected','لم يتم اختيار أي صف','কোনো রো নির্বাচন করা হয়নি'),(1309,'_1sign','1 Line Selected','تم اختيار سطر واحد','১টি লাইন নির্বাচিত'),(1310,'copy','Copy','نسخ','কপি'),(1312,'excel','Excel','إكسيل','এক্সেল'),(1313,'pdf','Pdf','بي دي إف','পিডিএফ'),(1314,'colvis','Column Visibility','رؤية الأعمدة','কলাম দৃশ্যমানতা'),(1316,'no_orderfound','No Order Found!!!','لم يتم العثور على طلبات!!!','কোনো অর্ডার পাওয়া যায়নি!!!'),(1317,'prepared','Prepared','تم التحضير','প্রস্তুতকৃত'),(1318,'accept','Accept','قبول','গ্রহণ করুন'),(1319,'reject','Reject','رفض','প্রত্যাখ্যান করুন'),(1320,'ready','Ready','جاهز','তৈরি'),(1321,'processing','Processing','جاري التحضير','প্রসেসিং'),(1322,'kitnotacpt','Kitchen Not Accept','المطبخ لم يقبل','রান্নাঘর গ্রহণ করেনি'),(1425,'person','Person','شخص','ব্যক্তি'),(1426,'before_time','Running Time','وقت التشغيل','চলমান সময়'),(1427,'select_this_table','Select This Table','اختر هذه الطاولة','এই টেবিলটি নির্বাচন করুন'),(1428,'seat','Seat','مقعد','আসন'),(1429,'seat_time','Time','وقت','সময়'),(1430,'+','Add','إضافة','যোগ করুন'),(1431,'clear','Clear','مسح','পরিষ্কার করুন'),(1432,'no_customer','No Customer','لا يوجد عميل','কোনো গ্রাহক নেই'),(1433,'table_map','Table Map','خريطة الطاولات','টেবিল ম্যাপ'),(1434,'add','Add','إضافة','যোগ করুন'),(1435,'itemsincart','Item(s) in Cart','الأصناف في العربة','কার্টে থাকা আইটেম'),(1436,'view_cart','View Cart','عرض العربة','কার্ট দেখুন'),(1437,'morderlist','My Order List','قائمة طلباتي','আমার অর্ডারের তালিকা'),(1438,'edit','Edit','تعديل','এডিট'),(1439,'foodde','Food Details','تفاصيل الطعام','খাবারের বিবরণ'),(1440,'cartlist','Cart List','قائمة العربة','কার্ট তালিকা'),(1441,'subtotal','Subtotal','المجموع الفرعي','সাবটোটাল'),(1442,'ordnote','Order Notes','ملاحظات الطلب','অর্ডার নোট'),(1443,'upsummery','Update Summery','تحديث الملخص','সারাংশ আপডেট'),(1444,'upsumlist','Update Summery List','تحديث قائمة الملخص','সারাংশ তালিকা আপডেট'),(1445,'mkpayment','Make Payment','إجراء الدفع','পেমেন্ট করুন'),(1446,'foodnote','Food Note','ملاحظة الطعام','খাবারের নোট'),(1447,'addnotesi','Add Note','إضافة ملاحظة','নোট যোগ করুন'),(1448,'thirdparty_orderid','Third-party Order ID','معرف طلب الطرف الثالث','থার্ড-পার্টি অর্ডার আইডি'),(1456,'themes','Themes','القوالب / الثيمات','থিমস'),(1457,'menu_type','Menu Type','نوع القائمة','মেনুর ধরন'),(1458,'add_menu_type','Add Menu Type','إضافة نوع قائمة','মেনুর ধরন যোগ করুন'),(1459,'menutype_edit','Menu Type Edit','تعديل نوع القائمة','মেনুর ধরন এডিট'),(1460,'menu_type_name','Menu Type','نوع القائمة','মেনুর ধরন'),(1461,'storetime','Manage Store Time','إدارة وقت المتجر','স্টোরের সময় পরিচালনা'),(1462,'day_name','Day','اليوم','দিন'),(1463,'saturday','Saturday','السبت','শনিবার'),(1464,'sunday','Sunday','الأحد','রবিবার'),(1465,'monday','Monday','الاثنين','সোমবার'),(1466,'tuesday','Tuesday','الثلاثاء','মঙ্গলবার'),(1467,'wednesday','Wednesday','الأربعاء','বুধবার'),(1468,'thursday','Thursday','الخميس','বৃহস্পতিবার'),(1469,'friday','Friday','الجمعة','শুক্রবার'),(1470,'footer_logo','Footer Logo','شعار التذييل','ফুটার লোগো'),(1471,'contact_us','Contact Us','اتصل بنا','যোগাযোগ করুন'),(1472,'opening_time','Available On','متاح في','উপলব্ধ'),(1473,'ourstore','Our Store','متجرنا','আমাদের স্টোর'),(1474,'call_reservation','Call for Reservations','اتصل للحجز','রিজার্ভেশনের জন্য কল করুন'),(1475,'item_available','Items Available','الأصناف المتاحة','আইটেম উপলব্ধ'),(1479,'membership_card','Bar Code','باركود','বার কোড'),(1480,'barcode_start','From Barcode','من باركود','বারকোড হতে'),(1481,'barcode_end','To Barcode','إلى باركود','বারকোড পর্যন্ত'),(1494,'commission','Commission','عمولة','কমিশন'),(1495,'sale_by_table','Sale By Table','المبيعات حسب الطاولة','টেবিল অনুযায়ী বিক্রয়'),(1496,'stock_limit','Re-Stock Level','مستوى إعادة التخزين','রিস্টক লেভেল'),(1497,'ingredients','Ingredients','المكونات','উপকরণ'),(1498,'stock_out_ingredients','Stock Out Ingredients','مكونات نفدت من المخزن','স্টক আউট উপকরণ'),(1499,'office_addres1','Office Address','عنوان المكتب','অফিসের ঠিকানা'),(1500,'call_us','Call Us','اتصل بنا','আমাদের কল করুন'),(1501,'email_us','Email Us','راسلنا بريدياً','আমাদের ইমেইল করুন'),(1502,'upload_theme','Upload Theme','رفع القالب','থিম আপলোড'),(1503,'discount_type','Discount Type','نوع الخصم','ডিসকাউন্টের ধরন'),(1504,'confirm_password','Confirm Password','تأكيد كلمة المرور','পাসওয়ার্ড নিশ্চিত করুন'),(1559,'wastemangment','Waste Management','إدارة النفايات','বর্জ্য ব্যবস্থাপনা'),(1590,'add_group_item','Add Group Item','إضافة صنف مجموعة','গ্রুপ আইটেম যোগ করুন'),(1591,'update_group_item','Update Group Item','تحديث صنف مجموعة','গ্রুপ আইটেম আপডেট'),(1592,'production_setting','Production Setting','إعدادات الإنتاج','উৎপাদন সেটিং'),(1593,'select_auto','Select auto Production','اختر الإنتاج التلقائي','অটো প্রোডাকশন নির্বাচন করুন'),(1594,'split','Split','تقسيم','বিভাজন (Split)'),(1595,'tinvat','TIN OR VAT NUM.','رقم التسجيل الضريبي أو القيمة المضافة','টিন বা ভ্যাট নম্বর'),(1596,'bill','Bill','فاتورة','বিল'),(1597,'checkin','Check In','تسجيل الدخول','চেক ইন'),(1598,'checkout','Check Out','تسجيل الخروج','চেক আউট'),(1599,'totalpayment','Total payment','إجمالي الدفع','মোট পেমেন্ট'),(1600,'thanssuport','Thank You for Your Support','شكراً لدعمكم','আপনার সমর্থনের জন্য ধন্যবাদ'),(1601,'thanks_you','Thank you very much','شكراً جزيلاً لك','আপনাকে অনেক ধন্যবাদ'),(1602,'opening_balance','Opening Balance','رصيد الافتتاح','প্রারম্ভিক ব্যালেন্স'),(1603,'transaction_date','Date','التاريخ','তারিখ'),(1604,'voucher_type','Voucher Type','نوع السند','ভাউচারের ধরন'),(1605,'particulars','Head Name','اسم البند','হেড নেম'),(1606,'total_empolyee','Total Employee','إجمالي الموظفين','মোট কর্মচারী'),(1607,'apply_day','Days','الأيام','দিনসমূহ'),(1608,'loan_no','Loan No.','رقم القرض','লোন নম্বর'),(1609,'add_floor','Add Floor','إضافة طابق','ফ্লোর যোগ করুন'),(1610,'floor_name','Floor Name','اسم الطابق','ফ্লোরের নাম'),(1611,'edit_floor','Edit Floor','تعديل الطابق','ফ্লোর এডিট'),(1612,'floor_list','Floor List','قائمة الطوابق','ফ্লোর তালিকা'),(1613,'floor_select','Floor Select','اختر الطابق','ফ্লোর নির্বাচন'),(1614,'add_to_cart_more','Add Multiple Variant','إضافة متغيرات متعددة','একাধিক ভ্যারিয়েন্ট যোগ করুন'),(1615,'kitchen_printers','Kitchen printer Setting','إعداد طابعة المطبخ','রান্নাঘর প্রিন্টার সেটিং'),(1616,'printer_list','Printer List','قائمة الطابعات','প্রিন্টার তালিকা'),(1617,'add_printer','Add Printer','إضافة طابعة','প্রিন্টার যোগ করুন'),(1618,'ip_port','Your Online URL','رابطك الإلكتروني','অনলাইন ইউআরএল'),(1625,'counter_list','Counter List','قائمة الكاونتر','কাউন্টার তালিকা'),(1626,'add_counter','Add Counter','إضافة كاونتر','কাউন্টার যোগ করুন'),(1627,'edit_counter','Edit Counter','تعديل الكاونتر','কাউন্টার এডিট'),(1628,'counter_no','Counter Number','رقم الكاونتر','কাউন্টার নম্বর'),(1629,'add_opening_balance','Add Opening Balance','إضافة رصيد افتتاحي','প্রারম্ভিক ব্যালেন্স যোগ করুন'),(1630,'add_closing_balance','Add Closing Balance','إضافة رصيد ختامي','সমাপনী ব্যালেন্স যোগ করুন'),(1632,'sell_report_cashregister','Cash Register Report','تقرير سجل النقدية','ক্যাশ রেজিস্টার রিপোর্ট'),(1633,'closing_balance','Closing Balance','رصيد الإغلاق','সমাপনী ব্যালেন্স'),(1634,'factory_reset','Factory Reset','إعادة ضبط المصنع','ফ্যাক্টরি রিসেট'),(1635,'fresettext','Note: Strongly recommended to backup your SOURCE file and DATABASE before resetting because all transactional data will be cleared after running the factory reset.','ملاحظة: يوصى بشدة بعمل نسخة احتياطية من ملف المصدر وقاعدة البيانات قبل إعادة الضبط لأنه سيتم مسح كافة البيانات.','দ্রষ্টব্য: রিসেট করার আগে সোর্স ফাইল এবং ডাটাবেস ব্যাকআপ নেওয়ার পরামর্শ দেওয়া হচ্ছে কারণ সমস্ত লেনদেনের তথ্য মুছে যাবে।'),(1636,'bill_by','Bill By','الفاتورة بواسطة','বিল প্রদানকারী'),(1640,'type_table','Type and Select Table','اكتب واختر الطاولة','টাইপ করুন এবং টেবিল নির্বাচন করুন'),(1648,'sound_setting','Sound Setting','إعدادات الصوت','সাউন্ড সেটিং'),(1649,'is_sound','Is Sound Enable','تمكين الصوت','সাউন্ড সক্রিয় কি না'),(1650,'upload_notify','Upload Notification Sound','رفع صوت التنبيه','নোটিফিকেশন সাউন্ড আপলোড'),(1651,'upload_order','Upload order Add Sound','رفع صوت إضافة طلب','অর্ডার যোগ করার সাউন্ড আপলোড'),(1655,'room_list','Room List','قائمة الغرف','রুম তালিকা'),(1656,'add_room','Add Room','إضافة غرفة','রুম যোগ করুন'),(1657,'room_no','Room No','رقم الغرفة','রুম নম্বর'),(1658,'room_qr','All Room QR','كود QR لجميع الغرف','সব রুমের কিউআর কোড'),(1659,'restaurant_closed','Restaurant is Closed!!','المطعم مغلق!!','রেস্টুরেন্ট বন্ধ!!'),(1660,'closed_msg','You order Only when restaurant is open. Our opening and closing Time is:','يمكنك الطلب فقط عندما يكون المطعم مفتوحاً. أوقاتنا هي:','রেস্টুরেন্ট খোলা থাকলেই কেবল অর্ডার করা যাবে। আমাদের সময়সূচী হলো:'),(1661,'privactp','Privacy Policy','سياسة الخصوصية','প্রাইভেসি পলিসি'),(1662,'terms_condition','Terms & conditions','الشروط والأحكام','শর্তাবলী'),(1663,'refundp','Refund Policies','سياسات الاسترداد','রিফান্ড পলিসি'),(1664,'reservation_on_off','Reservation On Off','تشغيل/إيقاف الحجز','রিজার্ভেশন অন/অফ'),(1665,'unavailable_day','Unavailable Day','يوم غير متاح','অনুপলব্ধ দিন'),(1666,'unavaildate','Unavailable Date','تاريخ غير متاح','অনুপলব্ধ তারিখ'),(1667,'add_unavailablity','Add Unavailability','إضافة عدم الإتاحة','অনুপলব্ধতা যোগ করুন'),(1668,'edit_unavailablity','Edit Unavailability','تعديل عدم الإتاحة','অনুপলব্ধতা এডিট'),(1669,'unavailable_time','Unavailable Time','وقت غير متاح','অনুপলব্ধ সময়'),(1670,'max_reserveperson','Max Reserve Person','أقصى عدد للأشخاص المحجوز لهم','সর্বোচ্চ রিজার্ভেশন সংখ্যা'),(1671,'reservasetting','Reservation Setting','إعدادات الحجز','রিজার্ভেশন সেটিং'),(1672,'webon','Website ON','الموقع يعمل','ওয়েবসাইট চালু'),(1673,'weboff','Website Off','الموقع متوقف','ওয়েবসাইট বন্ধ'),(1674,'webdisable','Web site ON/Off','تشغيل/إيقاف الموقع','ওয়েবসাইট অন/অফ'),(1675,'placr_setting','Place order Setting','إعدادات تقديم الطلب','অর্ডার প্লেস সেটিং'),(1676,'quick_ord','Quick Order Setting','إعدادات الطلب السريع','কুইক অর্ডার সেটিং'),(1677,'shippingtime','Shipping Date & Time','تاريخ ووقت الشحن','শিপিংয়ের তারিখ ও সময়'),(1678,'search_food_item','Search Food Item','البحث عن صنف طعام','খাবার খুঁজুন'),(1679,'search_category','Search Category','البحث عن فئة','ক্যাটাগরি খুঁজুন'),(1680,'check_availablity','Check Availability','التحقق من الإتاحة','উপলব্ধতা যাচাই করুন'),(1681,'subscribe_paragraph','Subscribe to Receive Our Weekly Promotion','اشترك للحصول على عروضنا الأسبوعية','সাপ্তাহিক প্রমোশন পেতে সাবস্ক্রাইব করুন'),(1682,'shipping_method','Shipping Method','طريقة الشحن','শিপিং পদ্ধতি'),(1683,'please_select_shipping_method','Please Select Shipping Method','يرجى اختيار طريقة الشحن','অনুগ্রহ করে শিপিং পদ্ধতি নির্বাচন করুন'),(1684,'autoupdate','Auto Update','تحديث تلقائي','অটো আপডেট'),(1685,'coa_head','COA Head','رأس شجرة الحسابات','সিওএ হেড'),(1686,'apps_addons','Apps Add-ons','إضافات التطبيقات','অ্যাপস অ্যাড-অনস'),(1687,'download_apps_playstore','Please Download Apps on Playstore','يرجى تحميل التطبيقات من Playstore','প্লে-স্টোর থেকে অ্যাপস ডাউনলোড করুন'),(1688,'kitchen_app','Kitchen App','تطبيق المطبخ','কিচেন অ্যাপ'),(1689,'waiter_app','Waiter App','تطبيق النادل','ওয়েটার অ্যাপ'),(1690,'customer_app','Customer App','تطبيق العملاء','কাস্টমার অ্যাপ'),(1691,'if_you_need_the_above_all_apps','If you need the above all apps, please feel free to contact us.','إذا كنت بحاجة إلى جميع التطبيقات المذكورة، يرجى الاتصال بنا.','উপরের সব অ্যাপের প্রয়োজন হলে আমাদের সাথে যোগাযোগ করুন।'),(1692,'do_you_want_proceed','Do You Want to Proceed?','هل تريد الاستمرار؟','আপনি কি এগিয়ে যেতে চান?'),(1693,'is_offer','Offer','عرض','অফার'),(1694,'is_special','Special','خاص','স্পেশাল'),(1695,'is_custome_quantity','Custom Quantity','كمية مخصصة','কাস্টম পরিমাণ'),(1696,'kitchenitemsell','Kitchen Sell','مبيعات المطبخ','রান্নাঘর বিক্রয়'),(1697,'due_marge','Due Merge','دمج المستحقات','বকেয়া সমন্বয় (Merge)'),(1698,'book_table','Book Table','حجز طاولة','টেবিল বুক করুন'),(1699,'reserve_table','Reserve Table','حجز طاولة','টেবিল রিজার্ভ করুন'),(1700,'see_more','See More','شاهد المزيد','আরও দেখুন'),(1701,'food_name','Food Name','اسم الطعام','খাবারের নাম'),(1702,'category','Category','الفئة','ক্যাটাগরি'),(1703,'search','Search','بحث','অনুসন্ধান'),(1704,'read_more','Read more','اقرأ المزيد','আরও পড়ুন'),(1705,'item_has_been_successfully_added','Item has been successfully added','تم إضافة الصنف بنجاح','আইটেমটি সফলভাবে যোগ করা হয়েছে'),(1706,'add_to_cart','add to cart','إضافة إلى العربة','কার্টে যোগ করুন'),(1707,'view_full_menu','View Full Menu','عرض القائمة الكاملة','সম্পূর্ণ মেনু দেখুন'),(1709,'subscribe_to_newsletter','Subscribe to Newsletter','اشترك في النشرة البريدية','নিউজলেটার সাবস্ক্রাইব করুন'),(1710,'subscribe','subscribe','اشتراك','সাবস্ক্রাইব'),(1711,'get_directions','Get Directions','احصل على الاتجاهات','দিকনির্দেশ পান'),(1712,'teams_of_use','Teams of use','شروط الاستخدام','ব্যবহারের শর্তাবলী'),(1713,'privacy_policy','Privacy Policy','سياسة الخصوصية','প্রাইভেসি পলিসি'),(1714,'contact','Contact','اتصال','যোগাযোগ'),(1715,'please_enter_your_email','Please Enter Your email !!','يرجى إدخال بريدك الإلكتروني !!','অনুগ্রহ করে আপনার ইমেইল দিন!!'),(1716,'please_enter_valid_email','Please enter a valid Email','يرجى إدخال بريد إلكتروني صحيح','সঠিক ইমেইল দিন'),(1717,'thanks_for_subscription','Thanks for Subscription','شكراً للاشتراك','সাবস্ক্রাইব করার জন্য ধন্যবাদ'),(1718,'note_added','Note Added','تم إضافة الملاحظة','নোট যোগ করা হয়েছে'),(1719,'posting_failed','Posting failed','فشل النشر','পোস্টিং ব্যর্থ হয়েছে'),(1720,'our_service_is_closed_on_this_date_and_time','Our service is Closed on this date and time !!!','خدمتنا مغلقة في هذا التاريخ والوقت !!!','এই তারিখে ও সময়ে আমাদের সার্ভিস বন্ধ রয়েছে!!!'),(1721,'reservation_time_closed_try_later','Reservation Time is closed!! Please try later.','وقت الحجز مغلق!! يرجى المحاولة لاحقاً.','রিজার্ভেশনের সময় শেষ!! পরে চেষ্টা করুন।'),(1722,'select_date','Please select date','يرجى اختيار التاريخ','তারিখ নির্বাচন করুন'),(1723,'select_time','Please select Time','يرجى اختيار الوقت','সময় নির্বাচন করুন'),(1724,'enter_number_of_people','Please enter the number of people','يرجى إدخাল عدد الأشخاص','জনসংখ্যা লিখুন'),(1725,'select_after_hour_current_time','Please select after 1 hour to Current time','يرجى الاختيار بعد ساعة واحدة من الوقت الحالي','বর্তমান সময়ের অন্তত ১ ঘণ্টা পরের সময় নির্বাচন করুন'),(1726,'no_free_seat_to_the_reservation','Currently, there is no free seat to the reservation','حالياً، لا توجد مقاعد شاغرة للحجز','বর্তমানে রিজার্ভেশনের জন্য কোনো সিট খালি নেই'),(1727,'search_topics_or_keywords','Search topics or keywords','البحث عن مواضيع أو كلمات مفتاحية','টপিক বা কি-ওয়ার্ড দিয়ে খুঁজুন'),(1728,'no_data_found','No Data Found','لم يتم العثور على بيانات','কোনো তথ্য পাওয়া যায়নি'),(1729,'please_wait','Please Wait','يرجى الانتظار','অনুগ্রহ করে অপেক্ষা করুন'),(1730,'reservation_contact','Contact No.','رقم الاتصال','যোগাযোগ নম্বর'),(1731,'reservation_time','Expected Time','الوقت المتوقع','প্রত্যাশিত সময়'),(1732,'reservation_date','Expected Date','التاريخ المتوقع','প্রত্যাশিত তারিখ'),(1733,'reservation_person','Total Person','إجمالي الأشخاص','মোট ব্যক্তি'),(1734,'deal_of_the_day','Deal of the day','عرض اليوم','আজকের সেরা ডিল'),(1735,'cart','Cart','العربة','কার্ট'),(1736,'unavailable','Unavailable','غير متاح','অনুপলব্ধ'),(1737,'write_comments','Write Your Comments','اكتب تعليقاتك','আপনার মন্তব্য লিখুন'),(1738,'get_in_touch','Get In Touch','تواصل معنا','আমাদের সাথে যোগাযোগ করুন'),(1739,'forgot_password','Forgot Password','نسيت كلمة المرور','পাসওয়ার্ড ভুলে গেছেন?'),(1740,'shopping_details_information_msg','If you have shopped with us before, please enter your details in the boxes below.','إذا قمت بالتسوق معنا من قبل، يرجى إدخাল بياناتك.','আগে আমাদের থেকে শপিং করে থাকলে আপনার তথ্য দিন।'),(1741,'remember_me','Remember Me','تذكرني','মনে রাখুন'),(1742,'or','OR','أو','অথবা'),(1743,'register','Register','تسجيل','রেজিস্টার'),(1744,'enter_your_phone_or_email','Please enter your Phone or Email.','يرجى إدخال الهاتف أو البريد الإلكتروني.','ফোন বা ইমেইল দিন।'),(1745,'password_not_empty','Password Not Empty.','كلمة المرور لا يمكن أن تكون فارغة.','পাসওয়ার্ড খালি রাখা যাবে না।'),(1746,'failed_login_msg','Failed Login: Check your Email and password!','فشل تسجيل الدخول: تحقق من البريد وكلمة المرور!','লগইন ব্যর্থ: ইমেইল ও পাসওয়ার্ড চেক করুন!'),(1747,'email_not_registered_msg','Failed: Email has not been registered yet.!!!','فشل: البريد الإلكتروني غير مسجل بعد.!!!','ব্যর্থ: এই ইমেইলটি এখনো রেজিস্টার করা হয়নি!!!'),(1748,'have_been_sent_email','Success: We have been sent an email to this','نجاح: تم إرسال بريد إلكتروني إلى','সফল: আমরা একটি ইমেইল পাঠিয়েছি'),(1749,'check_your_new_password','Email Address. Please check your New Password..!!!','عنوان البريد. يرجى التحقق من كلمة المرور الجديدة..!!!','ইমেইল চেক করে আপনার নতুন পাসওয়ার্ড দেখুন..!!!'),(1750,'profile_picture','Profile Picture','صورة الملف الشخصي','প্রোফাইল পিকচার'),(1751,'my_profile','My Profile','ملفي الشخصي','আমার প্রোফাইল'),(1752,'my_reservation','My Reservation','حجوزاتي','আমার রিজার্ভেশন'),(1753,'profile_update','Profile Update','تحديث الملف الشخصي','প্রোফাইল আপডেট'),(1754,'name','Name','الاسم','নাম'),(1755,'returning_customer','Returning customer?','هل أنت عميل سابق؟','আপনি কি আগে অর্ডার করেছেন?'),(1756,'click_login','Click here to login','اضغط هنا لتسجيل الدخول','লগইন করতে এখানে ক্লিক করুন'),(1757,'checkout_msg','If you have shopped with us before, please enter your details in the boxes below. If you are a new customer, please proceed to the Billing & Shipping section.','إذا تسوقت معنا من قبل، أدخل بياناتك. إذا كنت جديداً، توجه لقسم الشحن.','আগে শপিং করে থাকলে তথ্য দিন, আর নতুন হলে শিপিং সেকশনে যান।'),(1758,'username_or_email','Username or Email','اسم المستخدم أو البريد الإلكتروني','ইউজারনেম বা ইমেইল'),(1759,'billing_address','Billing Address','عنوان الفواتير','বিলিং ঠিকানা'),(1760,'select_country','Select Country','اختر الدولة','দেশ নির্বাচন করুন'),(1761,'select_state','Select State','اختر الولاية/المحافظة','বিভাগ/স্টেট নির্বাচন করুন'),(1762,'town_city','Town / City','المدينة / البلدة','শহর / নগর'),(1763,'select_city','Select City','اختر المدينة','শহর নির্বাচন করুন'),(1764,'street_address','Street Address','عنوان الشارع','রাস্তার ঠিকানা'),(1765,'postcode_zip','Postcode / ZIP','الرمز البريدي','পোস্ট কোড / জিপ'),(1766,'create_account','Create an Account?','إنشاء حساب؟','অ্যাকাউন্ট তৈরি করবেন?'),(1767,'create_account_password','Create account password','إنشاء كلمة مرور للحساب','অ্যাকাউন্ট পাসওয়ার্ড তৈরি করুন'),(1768,'shipping_different_address','Ship to a Different Address?','الشحن إلى عنوان مختلف؟','অন্য ঠিকানায় শিপিং করবেন?'),(1769,'your_order','Your Order','طلبك','আপনার অর্ডার'),(1770,'product','Product','المنتج','পণ্য'),(1771,'total_vat','Total VAT','إجمالي ضريبة القيمة المضافة','মোট ভ্যাট'),(1772,'coupon_discount','Coupon Discount','خصم الكوبون','কুপন ডিসকাউন্ট'),(1773,'service','Service','الخدمة','সার্ভিস'),(1774,'tag','Tag','وسم','ট্যাগ'),(1775,'review','Review','تقييم / مراجعة','রিভিউ'),(1776,'average_user_rating','Average User Rating','متوسط تقييم المستخدمين','গড় ইউজার রেটিং'),(1777,'rating_breakdown','Rating Breakdown','تفاصيل التقييمات','রেটিং ব্রেকডাউন'),(1778,'complete_success','100% Complete (success)','تم بنسبة 100% (نجاح)','১০০% সম্পন্ন (সফল)'),(1779,'80_complete_primary','80% Complete (primary)','تم بنسبة 80% (أساسي)','৮০% সম্পন্ন'),(1780,'60_complete_info','60% Complete (info)','تم بنسبة 60% (معلومات)','৬০% সম্পন্ন'),(1781,'40_complete_warning','40% Complete (warning)','تم بنسبة 40% (تحذير)','৪০% সম্পন্ন'),(1782,'20_complete_danger','20% Complete (danger)','تم بنسبة 20% (خطر)','২০% সম্পন্ন'),(1783,'rate_it','Rate It','قيمها','রেটিং দিন'),(1784,'french_chicken_burger_tomato_sauce','French Chicken Burger With Hot tomato Sauce','برجر دجاج فرنسي مع صلصة طماطم حارة','হট টমেটো সস দিয়ে ফ্রেঞ্চ চিকেন বার্গার'),(1785,'review_submit','Review Submit','إرسال التقييم','রিভিউ জমা দিন'),(1786,'related_items','Related Items','أصناف ذات صلة','সম্পর্কিত আইটেম'),(1787,'pickup','Pickup','استلام','পিকআপ'),(1788,'dine_in','Dine-in','تناول في المطعم','ডাইন-ইন'),(1789,'enter_coupon_code','Enter coupon code','أدخل رمز الكوبون','কুপন কোড দিন'),(1790,'00_15_min','00:15 MIN','15 دقيقة','১৫ মিনিট'),(1791,'go_to_checkout','Go to Checkout','الذهاب للدفع','চেকআউটে যান'),(1798,'timezone','Time Zome','المنطقة الزمنية','টাইম জোন'),(1799,'discountrate','Discount Rate','نسبة الخصم','ডিসকাউন্ট রেট'),(1800,'vat','Vat','الضريبة','ভ্যাট'),(1801,'loan_issue_id','Loan Issue ID','معرف إصدار القرض','লোন ইস্যু আইডি'),(1802,'repayment','Re-payment','إعادة الدفع','পুনরায় পরিশোধ'),(1803,'loan_report_details','Loan Details','تفاصيل القرض','লোনের বিস্তারিত'),(1804,'balance_sheet','Balance Sheet','الميزانية العمومية','ব্যালেন্স শিট'),(1813,'purdate','Purchase Date','تاريخ الشراء','ক্রয় তারিখ'),(1814,'expdate','Expiry Date','تاريخ الانتهاء','মেয়াদ শেষ হওয়ার তারিখ'),(1815,'parent_cat','Parent Category','الفئة الأم','প্যারেন্ট ক্যাটাগরি'),(1816,'set_productioncost','Set Production Cost Per Unit','تحديد تكلفة الإنتاج للوحدة','প্রতি ইউনিটের উৎপাদন খরচ'),(1817,'set_productionunit','Set Production Unit','تحديد وحدة الإنتاج','উৎপাদন ইউনিট সেট করুন'),(1818,'production_set','Production Set','مجموعة الإنتاج','উৎপাদন সেট'),(1819,'production_set_for','Production Set For','مجموعة الإنتاج لـ','যার জন্য উৎপাদন সেট'),(1820,'serving_unit','Serving Unit','وحدة التقديم','সার্ভিং ইউনিট'),(1821,'kit_dashoard_setting','Kitchen Dashboard Setting','إعدادات لوحة تحكم المطبخ','রান্নাঘর ড্যাশবোর্ড সেটিং'),(1822,'kot_reftime','Kitchen Refresh time In Second','وقت تحديث المطبخ بالثواني','রান্নাঘর রিফ্রেশ টাইম (সেকেন্ড)'),(1823,'bulk_upload','Bulk Upload','تحميل جماعي','বাল্ক আপলোড'),(1824,'upload_food_csv','Upload Food Item csv','تحميل أصناف الطعام (CSV)','ফুড আইটেম CSV আপলোড করুন'),(2202,'appcartempty','Your Cart is empty!!!.Please add some food.','عربة التسوق فارغة! يرجى إضافة بعض الطعام.','আপনার কার্ট খালি! অনুগ্রহ করে কিছু খাবার যোগ করুন।'),(2203,'apporderempty','You Order List is empty!!! Please Place A Order First!!!','قائمة طلباتك فارغة! يرجى تقديم طلب أولاً.','আপনার অর্ডারের তালিকা খালি! আগে একটি অর্ডার করুন।'),(2244,'topselleingitem','Top selling Item','الأصناف الأكثر مبيعاً','শীর্ষ বিক্রিত আইটেম'),(2252,'logininfo','Login Info','معلومات تسجيل الدخول','লগইন তথ্য'),(2253,'newuser','New User','مستخدم جديد','নতুন ব্যবহারকারী'),(2254,'orloginwith','or login with','أو تسجيل الدخول بواسطة','অথবা লগইন করুন'),(2255,'registerinfo','Registration Info','معلومات التسجيل','রেজিস্ট্রেশন তথ্য'),(2256,'register_txt','If you have shopped with us before, please enter your details in the boxes below.','إذا تسوقت معنا من قبل، يرجى إدخال بياناتك في الصناديق أدناه.','আপনি আগে আমাদের থেকে কেনাকাটা করলে নিচের বক্সে তথ্য দিন।'),(2257,'customerinfo','Customer Info','معلومات العميل','গ্রাহকের তথ্য'),(2258,'delvtype','Delivery Type','نوع التوصيل','ডেলিভারির ধরন'),(2259,'delv_date','Delivery Date','تاريخ التوصيل','ডেলিভারির তারিখ'),(2260,'delvtime','Delivery Time','وقت التوصيل','ডেলিভারির সময়'),(2261,'yourcart','Your Cart','عربتك','আপনার কার্ট'),(2262,'items','items','الأصناف','আইটেম'),(2263,'delivarycrg','Delivery charge','رسوم التوصيل','ডেলিভারি চার্জ'),(2264,'offercodegift','Offer code / gift card code','رمز العرض / رمز بطاقة الهدايا','অফার কোড / গিফট কার্ড কোড'),(2265,'apply','Apply','تطبيق','প্রয়োগ করুন'),(2266,'proceedtocart','Proceed to Checkout','المتابعة للدفع','চেকআউটে এগিয়ে যান'),(2267,'delv_address','Delivary address List','قائمة عناوين التوصيل','ডেলিভারি ঠিকানার তালিকা'),(2268,'create_address','Create Address','إنشاء عنوان','ঠিকানা তৈরি করুন'),(2269,'seeallmenu','See all menu','مشاهدة القائمة الكاملة','সব মেনু দেখুন'),(2270,'sendymsg','Send Your Message','أرسل رسالتك','আপনার বার্তা পাঠান'),(2271,'send_us','Send Us Message','راسلنا','আমাদের বার্তা পাঠান'),(2297,'number_of_tax','Number of tax','عدد الضرائب','ট্যাক্সের সংখ্যা'),(2300,'tax_name','Tax Name','اسم الضريبة','ট্যাক্সের নাম'),(2302,'closing_note','Closing Note','ملاحظة الإغلاق','সমাপনী নোট'),(2304,'close_resister_and_print_summery','Close Resister and print Summery','إغلاق السجل وطباعة الملخص','রেজিস্টার বন্ধ করুন এবং সারাংশ প্রিন্ট করুন'),(2305,'previous','Previous','السابق','পূর্ববর্তী'),(2306,'unpaid','Unpaid','غير مدفوع','অপরিশোধিত'),(2307,'check_item','Check Item','تحقق من الصنف','আইটেম চেক করুন'),(2308,'check_item_message','Please check at least one item!!','يرجى تحديد صنف واحد على الأقل!','অনুগ্রহ করে অন্তত একটি আইটেম চেক করুন!'),(2309,'yes','Yes','نعم','হ্যাঁ'),(2311,'time_over','Time Over','انتهى الوقت','সময় শেষ'),(2312,'add_phrase','Add Phrase','إضافة عبارة','নতুন শব্দগুচ্ছ যোগ করুন'),(2313,'crd_terminal_message','Please Select Card Terminal!!!','يرجى اختيار جهاز الدفع بالبطاقة!','অনুগ্রহ করে কার্ড টার্মিনাল নির্বাচন করুন!'),(2314,'language_list','Language List','قائمة اللغات','ভাষার তালিকা'),(2315,'commission_setting','Commission Setting','إعدادات العمولة','কমিশন সেটিং'),(2316,'pending','Pending','معلق','পেন্ডিং'),(2317,'current_register','Current Register','السجل الحالي','বর্তমান রেজিস্টার'),(2318,'due','Due','مستحق / بكيّة','বকেয়া'),(2319,'due_invoice','Due Invoice','الفاتورة المستحقة','বকেয়া ইনভয়েস'),(2320,'payable_amount','Payable Amount','المبلغ المستحق للدفع','প্রদেয় পরিমাণ'),(2321,'isinclusivetax','Is Tax Inclusive?','هل شامل الضريبة؟','ট্যাক্স অন্তর্ভুক্ত কি না?'),(2322,'showhidevattin','Show/Hide(VAT/TIN)','إظهار/إخفاء (الضريبة/رقم التسجيل)','ভ্যাট/টিন দেখান/লুকান'),(2323,'custfldname','Custom Field Name','اسم الحقل المخصص','কাস্টম ফিল্ডের নাম'),(2324,'custfldtype','Custom Field Type','نوع الحقل المخصص','কাস্টম ফিল্ডের ধরন'),(2325,'customvalue','Custom Value','القيمة المخصصة','কাস্টম ভ্যালু'),(2326,'cash_in_hand','Cash In Hand','النقد المتوفر','হাতে নগদ টাকা'),(2327,'booked','Booked','محجوز','বুকড'),(2328,'realease','Release','تحرير / إفراج','রিলিজ'),(2329,'liveortest','Live Or Test','مباشر أم تجريبي','লাইভ নাকি টেস্ট'),(2330,'live','Live Mode','الوضع المباشر','লাইভ মোড'),(2331,'test_mode','Test Mode','الوضع التجريبي','টেস্ট মোড'),(2340,'facebooklogin','Facebook Login','تسجيل الدخول بالفيسبوك','ফেসবুক লগইন'),(2341,'add_facebook_app','Facebook Setting','إعدادات الفيسبوك','ফেসবুক সেটিং'),(2342,'api_key','Api Key','مفتاح API','এপিআই কি'),(2343,'secret_key','Secret Key','المفتاح السري','সিক্রেট কি'),(2344,'facebook_api','Facebook Api','API فيسبوك','ফেসবুক এপিআই'),(2345,'facebook_login','Facebook Login','تسجيل الدخول بالفيسبوك','ফেসবুক লগইন'),(2346,'arabic','Arabic','العربية','আরবি');
/*!40000 ALTER TABLE `language` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_apply`
--

DROP TABLE IF EXISTS `leave_apply`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_apply` (
  `leave_appl_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(20) NOT NULL,
  `leave_type_id` int NOT NULL,
  `apply_strt_date` varchar(20) NOT NULL,
  `apply_end_date` varchar(20) NOT NULL,
  `apply_day` int NOT NULL,
  `leave_aprv_strt_date` varchar(20) NOT NULL,
  `leave_aprv_end_date` varchar(20) NOT NULL,
  `num_aprv_day` varchar(15) NOT NULL,
  `reason` varchar(100) NOT NULL,
  `apply_hard_copy` text,
  `apply_date` varchar(20) NOT NULL,
  `approve_date` varchar(20) NOT NULL,
  `approved_by` varchar(30) NOT NULL,
  `leave_type` varchar(50) NOT NULL,
  PRIMARY KEY (`leave_appl_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_apply`
--

LOCK TABLES `leave_apply` WRITE;
/*!40000 ALTER TABLE `leave_apply` DISABLE KEYS */;
/*!40000 ALTER TABLE `leave_apply` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_type`
--

DROP TABLE IF EXISTS `leave_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_type` (
  `leave_type_id` int NOT NULL AUTO_INCREMENT,
  `leave_type` varchar(50) NOT NULL,
  `leave_days` int NOT NULL,
  PRIMARY KEY (`leave_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_type`
--

LOCK TABLES `leave_type` WRITE;
/*!40000 ALTER TABLE `leave_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `leave_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_installment`
--

DROP TABLE IF EXISTS `loan_installment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loan_installment` (
  `loan_inst_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(21) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `loan_id` varchar(21) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `installment_amount` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `payment` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `date` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `received_by` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `installment_no` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '1',
  `notes` varchar(80) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`loan_inst_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_installment`
--

LOCK TABLES `loan_installment` WRITE;
/*!40000 ALTER TABLE `loan_installment` DISABLE KEYS */;
/*!40000 ALTER TABLE `loan_installment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marital_info`
--

DROP TABLE IF EXISTS `marital_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marital_info` (
  `id` int NOT NULL AUTO_INCREMENT,
  `marital_sta` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marital_info`
--

LOCK TABLES `marital_info` WRITE;
/*!40000 ALTER TABLE `marital_info` DISABLE KEYS */;
INSERT INTO `marital_info` VALUES (1,'Single'),(2,'Married'),(3,'Divorced'),(4,'Widowed'),(5,'Other');
/*!40000 ALTER TABLE `marital_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membership`
--

DROP TABLE IF EXISTS `membership`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membership` (
  `id` int NOT NULL AUTO_INCREMENT,
  `membership_name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `discount` float NOT NULL,
  `other_facilities` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `create_by` int NOT NULL,
  `create_date` date NOT NULL,
  `update_by` int NOT NULL,
  `update_date` date NOT NULL,
  `startpoint` int NOT NULL,
  `endpoint` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membership`
--

LOCK TABLES `membership` WRITE;
/*!40000 ALTER TABLE `membership` DISABLE KEYS */;
/*!40000 ALTER TABLE `membership` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_add_on`
--

DROP TABLE IF EXISTS `menu_add_on`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_add_on` (
  `row_id` bigint NOT NULL AUTO_INCREMENT,
  `menu_id` int NOT NULL,
  `add_on_id` int NOT NULL,
  `is_active` tinyint NOT NULL,
  PRIMARY KEY (`row_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_add_on`
--

LOCK TABLES `menu_add_on` WRITE;
/*!40000 ALTER TABLE `menu_add_on` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_add_on` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `message`
--

DROP TABLE IF EXISTS `message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `message` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `datetime` datetime NOT NULL,
  `sender_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0=unseen, 1=seen, 2=delete',
  `receiver_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0=unseen, 1=seen, 2=delete',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `message`
--

LOCK TABLES `message` WRITE;
/*!40000 ALTER TABLE `message` DISABLE KEYS */;
/*!40000 ALTER TABLE `message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `module`
--

DROP TABLE IF EXISTS `module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `module` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `description` text,
  `image` varchar(255) NOT NULL,
  `directory` varchar(100) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `module`
--

LOCK TABLES `module` WRITE;
/*!40000 ALTER TABLE `module` DISABLE KEYS */;
INSERT INTO `module` VALUES (1,'Facebook login customer','Facebook login customer','application/modules/facebooklogin/assets/images/thumbnail.jpg','facebooklogin',1);
/*!40000 ALTER TABLE `module` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `module_permission`
--

DROP TABLE IF EXISTS `module_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `module_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fk_module_id` int NOT NULL,
  `fk_user_id` int NOT NULL,
  `create` tinyint(1) DEFAULT NULL,
  `read` tinyint(1) DEFAULT NULL,
  `update` tinyint(1) DEFAULT NULL,
  `delete` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_module_id` (`fk_module_id`),
  KEY `fk_user_id` (`fk_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `module_permission`
--

LOCK TABLES `module_permission` WRITE;
/*!40000 ALTER TABLE `module_permission` DISABLE KEYS */;
/*!40000 ALTER TABLE `module_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `module_purchase_key`
--

DROP TABLE IF EXISTS `module_purchase_key`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `module_purchase_key` (
  `id` int NOT NULL AUTO_INCREMENT,
  `identity` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `purchase_key` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `module_purchase_key`
--

LOCK TABLES `module_purchase_key` WRITE;
/*!40000 ALTER TABLE `module_purchase_key` DISABLE KEYS */;
/*!40000 ALTER TABLE `module_purchase_key` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `multipay_bill`
--

DROP TABLE IF EXISTS `multipay_bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `multipay_bill` (
  `multipay_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `multipayid` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `payment_type_id` int NOT NULL,
  `amount` float NOT NULL,
  PRIMARY KEY (`multipay_id`)
) ENGINE=InnoDB AUTO_INCREMENT=183 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `multipay_bill`
--

LOCK TABLES `multipay_bill` WRITE;
/*!40000 ALTER TABLE `multipay_bill` DISABLE KEYS */;
INSERT INTO `multipay_bill` VALUES (1,4,NULL,4,11.4),(2,3,NULL,4,26.8),(3,5,NULL,4,11.4),(4,6,NULL,4,124.26),(5,7,NULL,4,9.12),(6,14,NULL,4,9.12),(7,15,NULL,4,47.88),(8,16,NULL,4,38.76),(9,17,NULL,4,25.08),(10,20,NULL,4,12),(11,21,NULL,4,14.4),(12,24,NULL,4,22.8),(13,25,NULL,4,15.6),(14,26,NULL,4,15.6),(15,27,NULL,4,15.6),(16,28,NULL,4,15.6),(17,30,NULL,4,11.4),(18,31,NULL,4,25.08),(19,32,NULL,4,14.82),(20,33,NULL,4,25.08),(21,34,NULL,4,25.08),(22,35,NULL,4,13.68),(23,36,NULL,4,14.82),(24,38,NULL,4,69.6),(25,39,NULL,4,11.4),(26,40,NULL,4,14.4),(27,41,NULL,4,14.4),(28,42,NULL,4,12),(29,37,NULL,4,62.4),(30,18,NULL,4,14.4),(31,46,NULL,4,23),(32,47,NULL,4,10),(33,48,NULL,4,5),(34,52,NULL,4,10),(35,53,NULL,4,12),(36,54,NULL,4,10),(37,56,NULL,4,12),(38,60,NULL,4,12),(39,61,NULL,4,8),(40,62,NULL,4,10),(41,65,NULL,4,12),(42,66,NULL,4,12),(43,67,NULL,4,10),(44,68,NULL,4,12),(45,69,NULL,4,12),(46,70,NULL,4,12),(47,71,NULL,4,8),(48,72,NULL,4,12),(49,73,NULL,4,12),(50,74,NULL,4,12),(51,79,NULL,4,15),(52,81,NULL,4,22),(53,81,NULL,0,3),(54,82,NULL,4,50),(55,83,NULL,4,22),(56,84,NULL,4,30),(57,89,NULL,4,22),(58,92,NULL,4,54),(59,93,NULL,4,13),(60,96,NULL,4,15),(61,111,NULL,4,24),(62,113,NULL,4,40),(63,114,NULL,4,30),(64,115,NULL,4,12),(65,2,NULL,4,43),(66,4,NULL,4,53.76),(67,5,NULL,4,7),(68,6,NULL,4,42),(69,7,NULL,4,24),(70,9,NULL,4,45.5),(71,10,NULL,4,17.5),(72,11,NULL,4,15.4),(73,13,NULL,4,7),(74,15,NULL,1,14),(75,16,NULL,4,62.3),(76,17,NULL,4,5.6),(77,18,NULL,4,13.3),(78,19,NULL,4,7),(79,20,NULL,4,28),(80,21,NULL,4,23.8),(81,23,NULL,4,10.5),(82,24,NULL,4,60.9),(83,25,NULL,4,2.8),(84,26,NULL,4,10.5),(85,28,NULL,4,2.8),(86,29,NULL,4,7),(87,30,NULL,4,2.8),(88,31,NULL,4,4.2),(89,32,NULL,4,2.8),(90,33,NULL,4,4.2),(91,34,NULL,4,2.8),(92,35,NULL,4,7),(93,36,NULL,4,7),(94,37,NULL,4,2.8),(95,39,NULL,4,2.8),(96,40,NULL,4,2.8),(97,41,NULL,4,42),(98,42,NULL,4,18.2),(99,43,NULL,4,2.8),(100,44,NULL,4,2.8),(101,45,NULL,4,2.8),(102,46,NULL,4,4.2),(103,48,NULL,4,2.8),(104,49,NULL,4,61),(105,50,NULL,4,15.5),(106,51,NULL,4,4.2),(107,52,NULL,4,4.2),(108,54,NULL,4,63),(109,57,NULL,4,8.82),(110,60,NULL,4,4.2),(111,61,NULL,4,52.5),(112,64,NULL,4,5.6),(113,67,NULL,4,21.7),(114,68,NULL,4,15.4),(115,69,NULL,4,2.8),(116,70,NULL,4,14),(117,71,NULL,4,14),(118,72,NULL,4,14),(119,73,NULL,4,14.06),(120,74,NULL,4,8),(121,75,NULL,4,43),(122,76,NULL,4,18),(123,77,NULL,4,21),(124,78,NULL,4,7),(125,79,NULL,4,5.8968),(126,80,NULL,4,14),(127,81,NULL,4,19.9017),(128,82,NULL,4,29.484),(129,85,NULL,4,14),(130,86,NULL,4,5),(131,88,NULL,4,38),(132,89,NULL,4,81),(133,90,NULL,4,21),(134,91,NULL,4,35),(135,92,NULL,4,7),(136,93,NULL,4,2),(137,94,NULL,4,19),(138,96,NULL,4,47.97),(139,97,NULL,4,5.904),(140,98,NULL,4,22.14),(141,99,NULL,4,35.424),(142,100,NULL,4,7.38),(143,101,NULL,4,7.38),(144,102,NULL,4,4.428),(145,103,NULL,1,28),(146,104,NULL,4,13),(147,105,NULL,4,4.428),(148,107,NULL,4,5.92),(149,111,NULL,3,2),(150,111,NULL,4,2.428),(151,112,NULL,4,2.952),(152,115,NULL,4,2.952),(153,118,NULL,4,4.428),(154,120,NULL,4,2.952),(155,121,NULL,4,2.952),(156,122,NULL,4,2.952),(157,123,NULL,4,4.428),(158,124,NULL,4,2.952),(159,125,NULL,4,2.952),(160,126,NULL,4,2.952),(161,127,NULL,4,2.952),(162,128,NULL,4,2.952),(163,129,NULL,4,2.952),(164,130,NULL,4,2.952),(165,131,NULL,4,5.904),(166,132,NULL,4,2.952),(167,133,NULL,4,1),(168,133,NULL,9,5),(169,134,NULL,4,1),(170,134,NULL,2,5),(171,135,NULL,4,2),(172,135,NULL,3,1.904),(173,135,NULL,2,2),(174,136,NULL,4,4.428),(175,137,NULL,4,2.952),(176,138,NULL,4,2.952),(177,141,NULL,4,2),(178,141,NULL,3,1),(179,141,NULL,0,1.428),(180,139,NULL,4,2.952),(181,144,NULL,4,25.092),(182,146,NULL,4,14.022);
/*!40000 ALTER TABLE `multipay_bill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_menu`
--

DROP TABLE IF EXISTS `order_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_menu` (
  `row_id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `menu_id` int NOT NULL,
  `price` decimal(19,3) DEFAULT '0.000',
  `groupmid` int DEFAULT '0',
  `notes` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `menuqty` float NOT NULL,
  `add_on_id` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `addonsqty` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `varientid` int NOT NULL,
  `groupvarient` int DEFAULT NULL,
  `addonsuid` int DEFAULT NULL,
  `qroupqty` int DEFAULT NULL,
  `isgroup` int DEFAULT '0',
  `food_status` int DEFAULT '0',
  `allfoodready` int DEFAULT NULL,
  `isupdate` int DEFAULT NULL,
  PRIMARY KEY (`row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=188 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_menu`
--

LOCK TABLES `order_menu` WRITE;
/*!40000 ALTER TABLE `order_menu` DISABLE KEYS */;
INSERT INTO `order_menu` VALUES (1,1,113,10.000,0,'',1,'','',27,NULL,11327,NULL,0,0,NULL,NULL),(2,2,120,10.000,0,'',4,'','',41,NULL,12041,NULL,0,1,1,NULL),(3,2,116,8.000,0,'',1,'','',32,NULL,11632,NULL,0,1,1,NULL),(4,3,120,10.000,0,'',3,'','',41,NULL,12041,NULL,0,0,NULL,NULL),(5,3,117,8.000,0,'',1,'','',34,NULL,11734,NULL,0,0,NULL,NULL),(6,4,120,10.000,0,'',4,'','',41,NULL,12041,NULL,0,1,1,NULL),(7,4,113,8.000,0,'',3,'','',26,NULL,11326,NULL,0,1,1,NULL),(8,5,119,10.000,0,'',1,'','',39,NULL,11939,NULL,0,1,1,NULL),(9,6,120,10.000,0,'',3,'','',41,NULL,12041,NULL,0,1,1,NULL),(10,6,114,8.000,0,'',2,'','',28,NULL,11428,NULL,0,1,1,NULL),(11,7,120,10.000,0,'',2,'','',41,NULL,12041,NULL,0,1,1,NULL),(12,7,113,8.000,0,'',1,'','',26,NULL,11326,NULL,0,1,1,NULL),(13,8,132,15.000,0,'',1,'','',67,NULL,13267,NULL,0,0,NULL,NULL),(14,9,123,20.000,0,'',1,'','',47,NULL,12347,NULL,0,1,1,NULL),(15,9,123,25.000,0,'',1,'','',69,NULL,12369,NULL,0,1,1,NULL),(16,9,124,10.000,0,'',2,'','',49,NULL,12449,NULL,0,1,1,NULL),(17,10,127,25.000,0,'',1,'','',73,NULL,12773,NULL,0,1,1,NULL),(18,11,129,22.000,0,'',1,'','',55,NULL,12955,NULL,0,1,1,NULL),(19,12,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,0,NULL,NULL),(20,13,101,10.000,0,'',1,'','',11,NULL,10111,NULL,0,1,1,NULL),(21,14,129,22.000,0,'',1,'','',55,NULL,12955,NULL,0,0,NULL,NULL),(22,15,124,10.000,0,'',1,'','',49,NULL,12449,NULL,0,1,1,NULL),(23,15,119,10.000,0,'',1,'','',39,NULL,11939,NULL,0,1,1,NULL),(24,16,124,10.000,0,'',2,'','',49,NULL,12449,NULL,0,1,1,NULL),(25,16,124,6.000,0,'',1,'','',70,NULL,12470,NULL,0,1,1,NULL),(26,16,120,38.000,0,'',1,'','',65,NULL,12065,NULL,0,1,1,NULL),(27,16,127,25.000,0,'',1,'','',52,NULL,12752,NULL,0,1,1,NULL),(28,17,124,8.000,0,'',1,'','',48,NULL,12448,NULL,0,1,1,NULL),(29,18,120,19.000,0,'',1,'','',66,NULL,12066,NULL,0,1,1,NULL),(30,19,124,10.000,0,'',1,'','',49,NULL,12449,NULL,0,1,1,NULL),(31,20,124,10.000,0,'',4,'','',49,NULL,12449,NULL,0,1,1,NULL),(32,21,120,19.000,0,'',1,'','',66,NULL,12066,NULL,0,1,1,NULL),(33,21,132,15.000,0,'',1,'','',67,NULL,13267,NULL,0,1,1,NULL),(34,22,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,0,NULL,NULL),(35,23,138,15.000,0,'',1,'','',78,NULL,13878,NULL,0,1,1,NULL),(36,24,120,19.000,0,'',3,'','',66,NULL,12066,NULL,0,1,1,NULL),(37,24,113,10.000,0,'',3,'','',27,NULL,11327,NULL,0,1,1,NULL),(38,25,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(39,26,102,15.000,0,'',1,'','',12,NULL,10212,NULL,0,1,1,NULL),(40,27,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,0,NULL,NULL),(41,28,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(42,29,101,10.000,0,'',1,'','',11,NULL,10111,NULL,0,1,1,NULL),(43,30,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(44,31,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(45,32,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(46,33,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(47,34,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(48,35,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(49,35,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(50,36,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(51,36,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(52,37,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(53,38,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,0,NULL,NULL),(54,39,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(55,40,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(56,41,120,19.000,0,'',3,'','',66,NULL,12066,NULL,0,1,1,NULL),(57,42,149,14.000,0,'',1,'','',81,NULL,14981,NULL,0,1,1,NULL),(58,42,149,12.000,0,'',1,'','',82,NULL,14982,NULL,0,1,1,NULL),(59,43,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(60,44,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(61,45,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(62,46,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(63,47,101,10.000,0,'',1,'','',11,NULL,10111,NULL,0,0,NULL,NULL),(64,48,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(65,49,120,19.000,0,'',1,'','',66,NULL,12066,NULL,0,1,1,NULL),(66,49,120,38.000,0,'',1,'','',94,NULL,12094,NULL,0,1,1,NULL),(67,49,112,8.000,0,'',4,'','',24,NULL,11224,NULL,0,1,1,NULL),(68,50,129,22.000,0,'',1,'','',55,NULL,12955,NULL,0,1,1,NULL),(69,51,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(70,52,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(71,53,154,10.000,0,'',1,'','',125,NULL,154125,NULL,0,0,NULL,NULL),(72,53,139,12.000,0,'',3,'','',79,NULL,13979,NULL,0,0,NULL,NULL),(73,54,120,38.000,0,'',2,'','',94,NULL,12094,NULL,0,1,1,NULL),(74,54,157,20.000,0,'',1,'','',134,NULL,157134,NULL,0,1,1,NULL),(75,55,159,8.000,0,'',1,'','',138,NULL,159138,NULL,0,0,NULL,NULL),(76,56,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,0,NULL,NULL),(77,57,156,18.000,0,'',1,'','',131,NULL,156131,NULL,0,1,1,NULL),(78,58,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,0,NULL,NULL),(79,59,103,4.000,0,'',1,'','',13,NULL,10313,NULL,0,0,NULL,NULL),(80,60,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(81,61,136,25.000,0,'',3,'','',72,NULL,13672,NULL,0,1,1,NULL),(82,62,101,8.000,0,'',1,'','',11,NULL,10111,NULL,0,0,NULL,NULL),(83,63,152,15.000,0,'',1,'','',120,NULL,152120,NULL,0,0,NULL,NULL),(84,64,116,8.000,0,'',1,'','',32,NULL,11632,NULL,0,1,1,NULL),(85,65,117,8.000,0,'',1,'','',34,NULL,11734,NULL,0,0,NULL,NULL),(86,66,117,8.000,0,'',1,'','',34,NULL,11734,NULL,0,0,NULL,NULL),(87,67,137,12.000,0,'',2,'','',77,NULL,13777,NULL,0,1,1,NULL),(88,67,144,5.000,0,'',1,'','',115,NULL,144115,NULL,0,1,1,NULL),(89,67,148,2.000,0,'',1,'','',107,NULL,148107,NULL,0,1,1,NULL),(90,68,103,4.000,0,'',1,'','',13,NULL,10313,NULL,0,1,1,NULL),(91,68,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(92,68,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(93,68,101,8.000,0,'',1,'','',11,NULL,10111,NULL,0,1,1,NULL),(94,69,104,4.000,0,'',1,'','',14,NULL,10414,NULL,0,1,1,NULL),(95,70,120,19.000,0,'',1,'','',66,NULL,12066,NULL,0,1,1,NULL),(96,71,120,10.000,0,'',2,'','',41,NULL,12041,NULL,0,1,1,NULL),(97,72,120,19.000,0,'',1,'','',66,NULL,12066,NULL,0,1,1,NULL),(98,73,120,19.000,0,'',1,'','',66,NULL,12066,NULL,0,1,1,NULL),(99,74,113,10.000,0,'',1,'','',27,NULL,11327,NULL,0,1,1,NULL),(100,75,120,38.000,0,'',1,'','',94,NULL,12094,NULL,0,1,1,NULL),(101,75,119,10.000,0,'',2,'','',39,NULL,11939,NULL,0,1,1,NULL),(102,76,121,25.000,0,'',1,'','',60,NULL,12160,NULL,0,1,1,NULL),(103,77,120,10.000,0,'',3,'','',41,NULL,12041,NULL,0,1,1,NULL),(104,78,120,10.000,0,'',1,'','',64,NULL,12064,NULL,0,1,1,NULL),(105,79,154,6.000,0,'',1,'','',123,NULL,154123,NULL,0,1,1,NULL),(106,79,148,2.000,0,'',1,'','',80,NULL,14880,NULL,0,1,1,NULL),(107,80,120,10.000,0,'',2,'','',64,NULL,12064,NULL,0,1,1,NULL),(108,81,120,19.000,0,'',1,'','',65,NULL,12065,NULL,0,1,1,NULL),(109,81,113,8.000,0,'',1,'','',26,NULL,11326,NULL,0,1,1,NULL),(110,82,120,10.000,0,'',4,'','',64,NULL,12064,NULL,0,1,1,NULL),(111,83,122,20.000,0,'',1,'','',44,NULL,12244,NULL,0,0,NULL,NULL),(112,84,120,10.000,0,'',2,'','',64,NULL,12064,NULL,0,0,NULL,NULL),(113,85,120,10.000,0,'',2,'','',64,NULL,12064,NULL,0,1,1,NULL),(114,86,154,6.000,0,'',1,'','',123,NULL,154123,NULL,0,1,1,NULL),(115,87,154,6.000,0,'',1,'','',123,NULL,154123,NULL,0,0,NULL,NULL),(116,88,120,38.000,0,'',1,'','',94,NULL,12094,NULL,0,1,1,NULL),(117,88,102,15.000,0,'',1,'','',12,NULL,10212,NULL,0,1,1,NULL),(118,89,151,45.000,0,'',2,'','',91,NULL,15191,NULL,0,1,1,NULL),(119,89,148,2.000,0,'',2,'','',107,NULL,148107,NULL,0,1,1,NULL),(120,89,148,2.000,0,'',1,'','',109,NULL,148109,NULL,0,1,1,NULL),(121,89,119,8.000,0,'',2,'','',143,NULL,119143,NULL,0,1,1,NULL),(122,90,154,10.000,0,'',3,'','',125,NULL,154125,NULL,0,1,1,NULL),(123,91,151,50.000,0,'',1,'','',92,NULL,15192,NULL,0,1,1,NULL),(124,92,120,10.000,0,'',1,'','',41,NULL,12041,NULL,0,1,1,NULL),(125,93,148,2.000,0,'',1,'','',80,NULL,14880,NULL,0,1,1,NULL),(126,94,138,12.000,0,'',2,'','',78,NULL,13878,NULL,0,1,1,NULL),(127,95,120,19.000,0,'',1,'','',66,NULL,12066,NULL,0,0,NULL,NULL),(128,95,153,1.500,0,'',2,'','',113,NULL,153113,NULL,0,0,NULL,NULL),(129,96,157,25.000,0,'',1,'','',135,NULL,157135,NULL,0,1,1,NULL),(130,96,151,30.000,0,'',1,'','',90,NULL,15190,NULL,0,1,1,NULL),(131,96,120,10.000,0,'',1,'','',64,NULL,12064,NULL,0,1,1,NULL),(132,97,154,8.000,0,'',1,'','',124,NULL,154124,NULL,0,1,1,NULL),(133,98,154,10.000,0,'',1,'','',125,NULL,154125,NULL,0,1,1,NULL),(134,98,150,20.000,0,'',1,'','',83,NULL,15083,NULL,0,1,1,NULL),(135,99,120,38.000,0,'',1,'','',93,NULL,12093,NULL,0,1,1,NULL),(136,99,116,10.000,0,'',1,'','',32,NULL,11632,NULL,0,1,1,NULL),(137,100,120,10.000,0,'',1,'','',64,NULL,12064,NULL,0,1,1,NULL),(138,101,120,10.000,0,'',1,'','',64,NULL,12064,NULL,0,1,1,NULL),(139,102,154,6.000,0,'',1,'','',123,NULL,154123,NULL,0,1,1,NULL),(140,103,120,10.000,0,'',2,'','',41,NULL,12041,NULL,0,1,1,NULL),(141,103,120,19.000,0,'',1,'','',65,NULL,12065,NULL,0,1,1,NULL),(142,104,154,10.000,0,'',1,'','',125,NULL,154125,NULL,0,1,1,NULL),(143,104,154,8.000,0,'',1,'','',124,NULL,154124,NULL,0,1,1,NULL),(144,105,154,6.000,0,'',1,'','',123,NULL,154123,NULL,0,1,1,NULL),(145,106,154,8.000,0,'',1,'','',124,NULL,154124,NULL,0,0,NULL,NULL),(146,107,101,8.000,0,'',1,'','',11,NULL,10111,NULL,0,1,1,NULL),(147,108,102,15.000,0,'',1,'','',12,NULL,10212,NULL,0,0,NULL,NULL),(148,109,102,15.000,0,'',1,'','',12,NULL,10212,NULL,0,0,NULL,NULL),(149,110,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,0,NULL,NULL),(150,110,101,8.000,0,'',1,'','',11,NULL,10111,NULL,0,0,NULL,NULL),(151,111,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(152,112,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(153,113,103,4.000,0,'',1,'','',13,NULL,10313,NULL,0,0,NULL,NULL),(154,114,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,0,NULL,NULL),(155,115,103,4.000,0,'',1,'','',13,NULL,10313,NULL,0,1,1,NULL),(156,116,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,0,NULL,NULL),(157,117,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,0,NULL,NULL),(158,118,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(159,119,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,0,NULL,NULL),(160,120,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(161,121,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(162,122,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(163,123,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(164,124,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(165,125,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(166,126,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(167,127,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(168,128,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(169,129,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(170,130,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(171,131,99,4.000,0,'',2,'','',9,NULL,999,NULL,0,1,1,NULL),(172,132,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(173,133,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(174,134,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(175,135,101,8.000,0,'',1,'','',11,NULL,10111,NULL,0,1,1,NULL),(176,136,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(177,137,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(178,138,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(179,139,99,4.000,0,'',1,'','',9,NULL,999,NULL,0,1,1,NULL),(180,140,101,8.000,0,'',1,'','',11,NULL,10111,NULL,0,0,NULL,NULL),(181,141,100,6.000,0,'',1,'','',10,NULL,10010,NULL,0,1,1,NULL),(182,142,102,15.000,0,'',1,'','',12,NULL,10212,NULL,0,0,NULL,NULL),(183,143,103,4.000,0,'',1,'','',13,NULL,10313,NULL,0,0,NULL,NULL),(184,144,103,4.000,0,'',1,'','',13,NULL,10313,NULL,0,1,1,NULL),(185,144,122,30.000,0,'',1,'','',62,NULL,12262,NULL,0,1,1,NULL),(186,145,122,20.000,0,'',1,'','',44,NULL,12244,NULL,0,0,NULL,NULL),(187,146,120,19.000,0,'',1,'','',66,NULL,12066,NULL,0,1,1,NULL);
/*!40000 ALTER TABLE `order_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pay_frequency`
--

DROP TABLE IF EXISTS `pay_frequency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pay_frequency` (
  `id` int NOT NULL AUTO_INCREMENT,
  `frequency_name` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pay_frequency`
--

LOCK TABLES `pay_frequency` WRITE;
/*!40000 ALTER TABLE `pay_frequency` DISABLE KEYS */;
INSERT INTO `pay_frequency` VALUES (1,'Weekly'),(2,'Biweekly'),(3,'Annual'),(4,'Monthly');
/*!40000 ALTER TABLE `pay_frequency` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_method`
--

DROP TABLE IF EXISTS `payment_method`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_method` (
  `payment_method_id` tinyint NOT NULL AUTO_INCREMENT,
  `payment_method` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `modulename` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_estonian_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`payment_method_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_method`
--

LOCK TABLES `payment_method` WRITE;
/*!40000 ALTER TABLE `payment_method` DISABLE KEYS */;
INSERT INTO `payment_method` VALUES (1,'Card Payment',1,''),(2,'Two Checkout',1,''),(3,'Paypal',1,''),(4,'Cash Payment',1,''),(5,'SSLCommerz',1,''),(6,'SIPS Office',1,''),(7,'RMA PAYMENT GATEWAY',1,''),(8,'Square Payments',0,''),(9,'Stripe Payment',1,''),(10,'Paystack Payments',0,''),(11,'Paytm Payments',0,''),(12,'Orange Money payment',0,''),(13,'iyzico',0,'');
/*!40000 ALTER TABLE `payment_method` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paymentsetup`
--

DROP TABLE IF EXISTS `paymentsetup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paymentsetup` (
  `setupid` int NOT NULL AUTO_INCREMENT,
  `paymentid` int NOT NULL,
  `marchantid` varchar(255) DEFAULT NULL,
  `password` varchar(120) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `currency` varchar(20) NOT NULL,
  `Islive` int NOT NULL,
  `status` int NOT NULL,
  `edit_url` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`setupid`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paymentsetup`
--

LOCK TABLES `paymentsetup` WRITE;
/*!40000 ALTER TABLE `paymentsetup` DISABLE KEYS */;
INSERT INTO `paymentsetup` VALUES (1,5,'bdtas5e772deb8ff87','bdtas5e772deb8ff87@ssl','ainalcse@gmail.com','BDT',1,1,NULL),(2,3,'','','tareq7500personal2@gmail.com','USD',0,1,NULL),(3,2,'901400787','','ainalcse@gmail.com','USD',0,1,NULL),(4,6,'002020000000001','002020000000001_KEY1','1','',0,1,NULL),(5,7,'BE10000072','BE10000072','karmadorji@gmail.com','BTN',0,1,NULL),(6,8,'sandbox-sq0idb-ShIOgPUIHSXxsjCPG4oh_A','EAAAEE3gxSvOVaHIq-5A5P_yFkUbkAfUM2-JiQju2FTxQ4n7epxmvKpaOhECxHcN','5SNY8GNKAZM00','AUD',0,1,NULL),(7,9,'sk_test_ol4WUcbGsqxNJItpeOi1ecDT00k5mDyC2G','pk_test_TrVFpmZBkgasCE6WTPkZgMPr00UzVVOqgp','ainalcse@gmail.com','USD',0,1,NULL),(8,10,'sk_test_71353c2613675acb967ea532f4c4c8105ea175b8','pk_test_328da55755b88b1aaed96c5cda215b2fd887edb9','ainalcse@gmail.com','NGN',0,1,NULL),(9,11,NULL,'','','',0,0,NULL),(10,12,'7BUkXCbuHDcx1ZyQqmcKVtsLnFxF0r3f','vmUIfeoHXpZSKc20Wt50d6hqeIY5FcWtFR6prg0Ubak8IvmmZEFDDpQr5ZMEdnoS','','XAF',0,1,NULL),(12,13,'sandbox-5rd4uUC2yAz7LWDaalyJAOEsH2rxrqVB','sandbox-FsKRCZpk0BpdUss3wVsNLhvs5Ty5PSpi','','BDT',0,1,NULL);
/*!40000 ALTER TABLE `paymentsetup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll_commission_setting`
--

DROP TABLE IF EXISTS `payroll_commission_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll_commission_setting` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pos_id` int NOT NULL,
  `rate` int NOT NULL,
  `create_by` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll_commission_setting`
--

LOCK TABLES `payroll_commission_setting` WRITE;
/*!40000 ALTER TABLE `payroll_commission_setting` DISABLE KEYS */;
INSERT INTO `payroll_commission_setting` VALUES (1,6,5,NULL);
/*!40000 ALTER TABLE `payroll_commission_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll_holiday`
--

DROP TABLE IF EXISTS `payroll_holiday`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll_holiday` (
  `payrl_holi_id` int unsigned NOT NULL AUTO_INCREMENT,
  `holiday_name` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `start_date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `end_date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `no_of_days` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_by` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `updated_by` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`payrl_holi_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll_holiday`
--

LOCK TABLES `payroll_holiday` WRITE;
/*!40000 ALTER TABLE `payroll_holiday` DISABLE KEYS */;
/*!40000 ALTER TABLE `payroll_holiday` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll_tax_setup`
--

DROP TABLE IF EXISTS `payroll_tax_setup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll_tax_setup` (
  `tax_setup_id` int unsigned NOT NULL AUTO_INCREMENT,
  `start_amount` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `end_amount` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `rate` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`tax_setup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll_tax_setup`
--

LOCK TABLES `payroll_tax_setup` WRITE;
/*!40000 ALTER TABLE `payroll_tax_setup` DISABLE KEYS */;
/*!40000 ALTER TABLE `payroll_tax_setup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `position`
--

DROP TABLE IF EXISTS `position`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `position` (
  `pos_id` int unsigned NOT NULL AUTO_INCREMENT,
  `position_name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `position_details` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`pos_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `position`
--

LOCK TABLES `position` WRITE;
/*!40000 ALTER TABLE `position` DISABLE KEYS */;
INSERT INTO `position` VALUES (1,'chef','Responsible for the pastry shop in a foodservice establishment. Ensures that the products produced in the pastry shop meet the quality standards in conjunction with the executive chef.'),(2,'HRM','Recruits and hires qualified employees, creates in-house job-training programs, and assists employees with their career needs.'),(3,'Kitchen manager','Supervises and coordinates activities concerning all back-of-the-house operations and personnel, including food preparation, kitchen and storeroom areas.'),(4,'Counter server','Responsible for providing quick and efficient service to customers. Greets customers, takes their food and beverage orders, rings orders into register, and prepares and serves hot and cold drinks.'),(6,'Waiter','Most waiters and waitresses, also called servers, work in full-service restaurants. They greet customers, take food orders, bring food and drinks to the tables and take payment and make change.'),(7,'Accounts','Play a key role in every restaurant. '),(8,'Salesman','A salesman is someone who works in sales, with the main function of selling products or services to others either by visiting locations');
/*!40000 ALTER TABLE `position` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `production`
--

DROP TABLE IF EXISTS `production`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `production` (
  `productionid` int NOT NULL AUTO_INCREMENT,
  `itemid` int NOT NULL,
  `itemvid` int DEFAULT NULL,
  `itemquantity` int NOT NULL,
  `savedby` int NOT NULL,
  `saveddate` date NOT NULL,
  `productionexpiredate` date NOT NULL,
  PRIMARY KEY (`productionid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `production`
--

LOCK TABLES `production` WRITE;
/*!40000 ALTER TABLE `production` DISABLE KEYS */;
/*!40000 ALTER TABLE `production` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `production_details`
--

DROP TABLE IF EXISTS `production_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `production_details` (
  `pro_detailsid` int NOT NULL AUTO_INCREMENT,
  `foodid` int NOT NULL,
  `pvarientid` int DEFAULT NULL,
  `ingredientid` int NOT NULL,
  `qty` decimal(10,2) NOT NULL DEFAULT '0.00',
  `unitname` varchar(100) NOT NULL,
  `createdby` int NOT NULL,
  `created_date` date NOT NULL,
  PRIMARY KEY (`pro_detailsid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `production_details`
--

LOCK TABLES `production_details` WRITE;
/*!40000 ALTER TABLE `production_details` DISABLE KEYS */;
INSERT INTO `production_details` VALUES (1,3,2,1,0.50,'',2,'2025-09-14'),(3,68,67,6,1.00,'',2,'2025-09-14'),(4,68,67,7,5.00,'',2,'2025-09-14');
/*!40000 ALTER TABLE `production_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_details`
--

DROP TABLE IF EXISTS `purchase_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_details` (
  `detailsid` int NOT NULL AUTO_INCREMENT,
  `purchaseid` int NOT NULL,
  `indredientid` int NOT NULL,
  `quantity` decimal(19,3) NOT NULL DEFAULT '0.000',
  `unitname` varchar(80) NOT NULL,
  `price` decimal(19,3) NOT NULL DEFAULT '0.000',
  `totalprice` decimal(19,3) NOT NULL DEFAULT '0.000',
  `purchaseby` int NOT NULL,
  `purchasedate` date NOT NULL,
  `purchaseexpiredate` date NOT NULL,
  PRIMARY KEY (`detailsid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_details`
--

LOCK TABLES `purchase_details` WRITE;
/*!40000 ALTER TABLE `purchase_details` DISABLE KEYS */;
INSERT INTO `purchase_details` VALUES (1,1,0,10.000,'',20.000,200.000,2,'2025-09-12','2025-09-12'),(2,2,1,20.000,'',100.000,2000.000,2,'2025-09-13','2025-09-13'),(3,3,4,20.000,'',80.000,1600.000,2,'2025-09-14','2025-09-14'),(4,4,6,1000.000,'',0.100,100.000,2,'2025-09-14','2025-09-14'),(5,5,7,1000.000,'',0.100,100.000,2,'2025-09-14','2025-09-14');
/*!40000 ALTER TABLE `purchase_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_return`
--

DROP TABLE IF EXISTS `purchase_return`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_return` (
  `preturn_id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `po_no` varchar(120) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `return_date` date NOT NULL,
  `totalamount` float NOT NULL,
  `totaldiscount` float NOT NULL,
  `return_reason` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `createby` int NOT NULL,
  `createdate` datetime NOT NULL,
  `updateby` int NOT NULL,
  `updatedate` datetime NOT NULL,
  PRIMARY KEY (`preturn_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_return`
--

LOCK TABLES `purchase_return` WRITE;
/*!40000 ALTER TABLE `purchase_return` DISABLE KEYS */;
INSERT INTO `purchase_return` VALUES (1,1,'coffee1','2025-09-12',0,0,'',2,'2025-09-12 19:40:49',0,'0000-00-00 00:00:00');
/*!40000 ALTER TABLE `purchase_return` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_return_details`
--

DROP TABLE IF EXISTS `purchase_return_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_return_details` (
  `preturn_id` int NOT NULL,
  `product_id` bigint NOT NULL,
  `qty` int NOT NULL,
  `product_rate` float NOT NULL,
  `store_id` int NOT NULL,
  `discount` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_return_details`
--

LOCK TABLES `purchase_return_details` WRITE;
/*!40000 ALTER TABLE `purchase_return_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `purchase_return_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchaseitem`
--

DROP TABLE IF EXISTS `purchaseitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchaseitem` (
  `purID` int NOT NULL AUTO_INCREMENT,
  `invoiceid` varchar(50) DEFAULT NULL,
  `suplierID` int NOT NULL,
  `paymenttype` int DEFAULT NULL,
  `bankid` int DEFAULT NULL,
  `total_price` decimal(19,3) NOT NULL DEFAULT '0.000',
  `paid_amount` decimal(19,3) DEFAULT '0.000',
  `details` text,
  `purchasedate` date NOT NULL,
  `purchaseexpiredate` date NOT NULL,
  `savedby` int NOT NULL,
  PRIMARY KEY (`purID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchaseitem`
--

LOCK TABLES `purchaseitem` WRITE;
/*!40000 ALTER TABLE `purchaseitem` DISABLE KEYS */;
INSERT INTO `purchaseitem` VALUES (1,'coffee1',1,1,0,200.000,200.000,'','2025-09-12','2025-09-12',2),(2,'5',0,1,0,2000.000,2000.000,'','2025-09-13','2025-09-13',1),(3,'1',2,1,0,1600.000,1600.000,'','2025-09-14','2025-09-14',2),(4,'1',2,1,0,100.000,100.000,'','2025-09-14','2025-09-14',2),(5,'1',2,1,0,100.000,100.000,'','2025-09-14','2025-09-14',2);
/*!40000 ALTER TABLE `purchaseitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rate_type`
--

DROP TABLE IF EXISTS `rate_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rate_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `r_type_name` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rate_type`
--

LOCK TABLES `rate_type` WRITE;
/*!40000 ALTER TABLE `rate_type` DISABLE KEYS */;
INSERT INTO `rate_type` VALUES (1,'Hourly'),(2,'Salary');
/*!40000 ALTER TABLE `rate_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservationofday`
--

DROP TABLE IF EXISTS `reservationofday`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservationofday` (
  `offdayid` int NOT NULL AUTO_INCREMENT,
  `offdaydate` date NOT NULL,
  `availtime` varchar(50) NOT NULL,
  `is_active` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`offdayid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservationofday`
--

LOCK TABLES `reservationofday` WRITE;
/*!40000 ALTER TABLE `reservationofday` DISABLE KEYS */;
INSERT INTO `reservationofday` VALUES (1,'2026-02-08','09:00:00-23:00:00',1);
/*!40000 ALTER TABLE `reservationofday` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rest_table`
--

DROP TABLE IF EXISTS `rest_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rest_table` (
  `tableid` int NOT NULL AUTO_INCREMENT,
  `tablename` varchar(50) NOT NULL,
  `person_capicity` int NOT NULL,
  `table_icon` varchar(255) NOT NULL,
  `floor` int DEFAULT '0',
  `status` int NOT NULL DEFAULT '0' COMMENT '1=booked,0=free',
  PRIMARY KEY (`tableid`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rest_table`
--

LOCK TABLES `rest_table` WRITE;
/*!40000 ALTER TABLE `rest_table` DISABLE KEYS */;
INSERT INTO `rest_table` VALUES (1,'8',2,'assets/img/icons/resttable/1.png',3,0),(2,'7',4,'assets/img/icons/resttable/4.png',1,0),(3,'6',2,'assets/img/icons/resttable/2.png',1,0),(6,'5',3,'assets/img/icons/resttable/3.png',1,0),(7,'4',8,'assets/img/icons/resttable/8.png',1,0),(8,'3',4,'assets/img/icons/resttable/4.png',3,0),(9,'2',3,'assets/img/icons/resttable/3.png',1,0),(10,'1',8,'assets/img/icons/resttable/7.png',1,0);
/*!40000 ALTER TABLE `rest_table` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permission`
--

DROP TABLE IF EXISTS `role_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fk_module_id` int NOT NULL,
  `role_id` int NOT NULL,
  `create` tinyint(1) DEFAULT NULL,
  `read` tinyint(1) DEFAULT NULL,
  `update` tinyint(1) DEFAULT NULL,
  `delete` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_module_id` (`fk_module_id`),
  KEY `fk_user_id` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permission`
--

LOCK TABLES `role_permission` WRITE;
/*!40000 ALTER TABLE `role_permission` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salary_setup_header`
--

DROP TABLE IF EXISTS `salary_setup_header`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salary_setup_header` (
  `s_s_h_id` int unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `salary_payable` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `absent_deduct` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `tax_manager` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`s_s_h_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary_setup_header`
--

LOCK TABLES `salary_setup_header` WRITE;
/*!40000 ALTER TABLE `salary_setup_header` DISABLE KEYS */;
/*!40000 ALTER TABLE `salary_setup_header` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salary_sheet_generate`
--

DROP TABLE IF EXISTS `salary_sheet_generate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salary_sheet_generate` (
  `ssg_id` int unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(20) NOT NULL,
  `name` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `gdate` varchar(20) DEFAULT NULL,
  `start_date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `end_date` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `generate_by` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`ssg_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary_sheet_generate`
--

LOCK TABLES `salary_sheet_generate` WRITE;
/*!40000 ALTER TABLE `salary_sheet_generate` DISABLE KEYS */;
/*!40000 ALTER TABLE `salary_sheet_generate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salary_type`
--

DROP TABLE IF EXISTS `salary_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salary_type` (
  `salary_type_id` int unsigned NOT NULL AUTO_INCREMENT,
  `sal_name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `emp_sal_type` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `default_amount` varchar(30) NOT NULL,
  `status` varchar(50) NOT NULL,
  PRIMARY KEY (`salary_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary_type`
--

LOCK TABLES `salary_type` WRITE;
/*!40000 ALTER TABLE `salary_type` DISABLE KEYS */;
INSERT INTO `salary_type` VALUES (1,'House Rent','1','',''),(2,'Medical','1','','');
/*!40000 ALTER TABLE `salary_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sec_menu_item`
--

DROP TABLE IF EXISTS `sec_menu_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sec_menu_item` (
  `menu_id` int NOT NULL AUTO_INCREMENT,
  `menu_title` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `page_url` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `module` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `parent_menu` int DEFAULT NULL,
  `is_report` tinyint(1) DEFAULT NULL,
  `createby` int NOT NULL,
  `createdate` datetime NOT NULL,
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sec_menu_item`
--

LOCK TABLES `sec_menu_item` WRITE;
/*!40000 ALTER TABLE `sec_menu_item` DISABLE KEYS */;
INSERT INTO `sec_menu_item` VALUES (1,'add_facebook_app','facebookloginback','facebooklogin',0,0,3,'2020-12-03 00:00:00'),(2,'facebook_api','showsetting','facebooklogin',1,0,3,'2020-12-03 00:00:00');
/*!40000 ALTER TABLE `sec_menu_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sec_role_permission`
--

DROP TABLE IF EXISTS `sec_role_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sec_role_permission` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `menu_id` int NOT NULL,
  `can_access` tinyint(1) NOT NULL,
  `can_create` tinyint(1) NOT NULL,
  `can_edit` tinyint(1) NOT NULL,
  `can_delete` tinyint(1) NOT NULL,
  `createby` int NOT NULL,
  `createdate` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=860 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sec_role_permission`
--

LOCK TABLES `sec_role_permission` WRITE;
/*!40000 ALTER TABLE `sec_role_permission` DISABLE KEYS */;
INSERT INTO `sec_role_permission` VALUES (520,3,53,0,0,0,0,2,'2021-09-02 05:42:45'),(521,3,54,0,0,0,0,2,'2021-09-02 05:42:45'),(522,3,55,0,0,0,0,2,'2021-09-02 05:42:45'),(523,3,56,0,0,0,0,2,'2021-09-02 05:42:45'),(524,3,57,0,0,0,0,2,'2021-09-02 05:42:45'),(525,3,58,0,0,0,0,2,'2021-09-02 05:42:45'),(526,3,59,0,0,0,0,2,'2021-09-02 05:42:45'),(527,3,60,0,0,0,0,2,'2021-09-02 05:42:45'),(528,3,61,0,0,0,0,2,'2021-09-02 05:42:45'),(529,3,62,0,0,0,0,2,'2021-09-02 05:42:45'),(530,3,63,0,0,0,0,2,'2021-09-02 05:42:45'),(531,3,64,0,0,0,0,2,'2021-09-02 05:42:45'),(532,3,65,0,0,0,0,2,'2021-09-02 05:42:45'),(533,3,66,0,0,0,0,2,'2021-09-02 05:42:45'),(534,3,67,0,0,0,0,2,'2021-09-02 05:42:45'),(535,3,221,0,0,0,0,2,'2021-09-02 05:42:45'),(536,3,222,0,0,0,0,2,'2021-09-02 05:42:45'),(537,3,223,0,0,0,0,2,'2021-09-02 05:42:45'),(538,3,1388,1,1,1,1,2,'2021-09-02 05:42:45'),(539,3,68,0,0,0,0,2,'2021-09-02 05:42:45'),(540,3,69,0,0,0,0,2,'2021-09-02 05:42:45'),(541,3,70,0,0,0,0,2,'2021-09-02 05:42:45'),(542,3,71,0,0,0,0,2,'2021-09-02 05:42:45'),(543,3,72,0,0,0,0,2,'2021-09-02 05:42:45'),(544,3,73,0,0,0,0,2,'2021-09-02 05:42:45'),(545,3,74,0,0,0,0,2,'2021-09-02 05:42:45'),(546,3,75,0,0,0,0,2,'2021-09-02 05:42:45'),(547,3,76,0,0,0,0,2,'2021-09-02 05:42:45'),(548,3,77,0,0,0,0,2,'2021-09-02 05:42:45'),(549,3,78,0,0,0,0,2,'2021-09-02 05:42:45'),(550,3,79,0,0,0,0,2,'2021-09-02 05:42:45'),(551,3,80,0,0,0,0,2,'2021-09-02 05:42:45'),(552,3,81,0,0,0,0,2,'2021-09-02 05:42:45'),(553,3,82,0,0,0,0,2,'2021-09-02 05:42:45'),(554,3,83,0,0,0,0,2,'2021-09-02 05:42:45'),(555,3,84,0,0,0,0,2,'2021-09-02 05:42:45'),(556,3,85,0,0,0,0,2,'2021-09-02 05:42:45'),(557,3,86,0,0,0,0,2,'2021-09-02 05:42:45'),(558,3,87,0,0,0,0,2,'2021-09-02 05:42:45'),(559,3,88,0,0,0,0,2,'2021-09-02 05:42:45'),(560,3,89,0,0,0,0,2,'2021-09-02 05:42:45'),(561,3,90,0,0,0,0,2,'2021-09-02 05:42:45'),(562,3,91,0,0,0,0,2,'2021-09-02 05:42:45'),(563,3,92,0,0,0,0,2,'2021-09-02 05:42:45'),(564,3,93,0,0,0,0,2,'2021-09-02 05:42:45'),(565,3,94,0,0,0,0,2,'2021-09-02 05:42:45'),(566,3,95,0,0,0,0,2,'2021-09-02 05:42:45'),(567,3,96,0,0,0,0,2,'2021-09-02 05:42:45'),(568,3,97,0,0,0,0,2,'2021-09-02 05:42:45'),(569,3,98,0,0,0,0,2,'2021-09-02 05:42:45'),(570,3,99,0,0,0,0,2,'2021-09-02 05:42:45'),(571,3,100,0,0,0,0,2,'2021-09-02 05:42:45'),(572,3,101,0,0,0,0,2,'2021-09-02 05:42:45'),(573,3,102,0,0,0,0,2,'2021-09-02 05:42:45'),(574,3,103,0,0,0,0,2,'2021-09-02 05:42:45'),(575,3,104,0,0,0,0,2,'2021-09-02 05:42:45'),(576,3,105,0,0,0,0,2,'2021-09-02 05:42:45'),(577,3,106,0,0,0,0,2,'2021-09-02 05:42:45'),(578,3,107,0,0,0,0,2,'2021-09-02 05:42:45'),(579,3,108,0,0,0,0,2,'2021-09-02 05:42:45'),(580,3,109,0,0,0,0,2,'2021-09-02 05:42:45'),(581,3,110,0,0,0,0,2,'2021-09-02 05:42:45'),(582,3,224,0,0,0,0,2,'2021-09-02 05:42:45'),(583,3,1,1,1,1,1,2,'2021-09-02 05:42:45'),(584,3,2,1,1,1,1,2,'2021-09-02 05:42:45'),(585,3,3,1,1,1,1,2,'2021-09-02 05:42:45'),(586,3,4,1,1,1,1,2,'2021-09-02 05:42:45'),(587,3,5,0,0,0,0,2,'2021-09-02 05:42:45'),(588,3,6,1,1,0,0,2,'2021-09-02 05:42:45'),(589,3,7,1,1,0,0,2,'2021-09-02 05:42:45'),(590,3,8,1,1,0,0,2,'2021-09-02 05:42:45'),(591,3,9,1,1,0,0,2,'2021-09-02 05:42:45'),(592,3,10,1,1,0,0,2,'2021-09-02 05:42:45'),(593,3,11,1,1,0,0,2,'2021-09-02 05:42:45'),(594,3,12,1,1,0,0,2,'2021-09-02 05:42:45'),(595,3,13,1,1,0,0,2,'2021-09-02 05:42:45'),(596,3,20,1,1,0,0,2,'2021-09-02 05:42:45'),(597,3,21,1,1,0,0,2,'2021-09-02 05:42:45'),(598,3,1382,0,0,0,0,2,'2021-09-02 05:42:45'),(599,3,1383,0,0,0,0,2,'2021-09-02 05:42:45'),(600,3,1384,0,0,0,0,2,'2021-09-02 05:42:45'),(601,3,1385,0,0,0,0,2,'2021-09-02 05:42:45'),(602,3,1386,0,0,0,0,2,'2021-09-02 05:42:45'),(603,3,1387,0,0,0,0,2,'2021-09-02 05:42:45'),(604,3,45,1,1,1,0,2,'2021-09-02 05:42:45'),(605,3,46,1,1,1,0,2,'2021-09-02 05:42:45'),(606,3,47,1,1,1,0,2,'2021-09-02 05:42:45'),(607,3,48,1,1,1,0,2,'2021-09-02 05:42:45'),(608,3,49,1,1,1,0,2,'2021-09-02 05:42:45'),(609,3,50,1,1,1,0,2,'2021-09-02 05:42:45'),(610,3,51,1,1,1,0,2,'2021-09-02 05:42:45'),(611,3,52,1,1,1,0,2,'2021-09-02 05:42:45'),(612,3,132,1,1,1,0,2,'2021-09-02 05:42:45'),(613,3,133,1,1,1,0,2,'2021-09-02 05:42:45'),(614,3,134,1,1,1,0,2,'2021-09-02 05:42:45'),(615,3,191,1,1,1,0,2,'2021-09-02 05:42:45'),(616,3,192,1,1,1,0,2,'2021-09-02 05:42:45'),(617,3,193,1,1,1,0,2,'2021-09-02 05:42:45'),(618,3,125,0,0,0,0,2,'2021-09-02 05:42:45'),(619,3,126,0,0,0,0,2,'2021-09-02 05:42:45'),(620,3,127,0,0,0,0,2,'2021-09-02 05:42:45'),(621,3,128,0,0,0,0,2,'2021-09-02 05:42:45'),(622,3,129,0,0,0,0,2,'2021-09-02 05:42:45'),(623,3,205,0,0,0,0,2,'2021-09-02 05:42:45'),(624,3,40,1,1,0,0,2,'2021-09-02 05:42:45'),(625,3,41,1,1,0,0,2,'2021-09-02 05:42:45'),(626,3,111,1,1,0,0,2,'2021-09-02 05:42:45'),(627,3,112,1,1,0,0,2,'2021-09-02 05:42:45'),(628,3,194,1,1,0,0,2,'2021-09-02 05:42:45'),(629,3,195,1,1,0,0,2,'2021-09-02 05:42:45'),(630,3,227,0,0,0,0,2,'2021-09-02 05:42:45'),(631,3,228,0,0,0,0,2,'2021-09-02 05:42:45'),(632,3,229,0,0,0,0,2,'2021-09-02 05:42:45'),(633,3,113,0,0,0,0,2,'2021-09-02 05:42:45'),(634,3,114,0,0,0,0,2,'2021-09-02 05:42:45'),(635,3,115,0,0,0,0,2,'2021-09-02 05:42:45'),(636,3,116,0,0,0,0,2,'2021-09-02 05:42:45'),(637,3,117,0,0,0,0,2,'2021-09-02 05:42:45'),(638,3,196,0,0,0,0,2,'2021-09-02 05:42:45'),(639,3,197,0,0,0,0,2,'2021-09-02 05:42:45'),(640,3,198,0,0,0,0,2,'2021-09-02 05:42:45'),(641,3,199,0,0,0,0,2,'2021-09-02 05:42:45'),(642,3,200,0,0,0,0,2,'2021-09-02 05:42:45'),(643,3,201,0,0,0,0,2,'2021-09-02 05:42:45'),(644,3,202,0,0,0,0,2,'2021-09-02 05:42:45'),(645,3,203,0,0,0,0,2,'2021-09-02 05:42:45'),(646,3,204,0,0,0,0,2,'2021-09-02 05:42:45'),(647,3,130,0,0,0,0,2,'2021-09-02 05:42:45'),(648,3,131,0,0,0,0,2,'2021-09-02 05:42:45'),(649,3,225,0,0,0,0,2,'2021-09-02 05:42:45'),(650,3,226,0,0,0,0,2,'2021-09-02 05:42:45'),(651,3,28,0,0,0,0,2,'2021-09-02 05:42:45'),(652,3,29,0,0,0,0,2,'2021-09-02 05:42:45'),(653,3,30,0,0,0,0,2,'2021-09-02 05:42:45'),(654,3,31,0,0,0,0,2,'2021-09-02 05:42:45'),(655,3,32,0,0,0,0,2,'2021-09-02 05:42:45'),(656,3,33,0,0,0,0,2,'2021-09-02 05:42:45'),(657,3,34,0,0,0,0,2,'2021-09-02 05:42:45'),(658,3,35,0,0,0,0,2,'2021-09-02 05:42:45'),(659,3,36,0,0,0,0,2,'2021-09-02 05:42:45'),(660,3,37,0,0,0,0,2,'2021-09-02 05:42:45'),(661,3,38,0,0,0,0,2,'2021-09-02 05:42:45'),(662,3,39,0,0,0,0,2,'2021-09-02 05:42:45'),(663,3,42,0,0,0,0,2,'2021-09-02 05:42:45'),(664,3,43,0,0,0,0,2,'2021-09-02 05:42:45'),(665,3,44,0,0,0,0,2,'2021-09-02 05:42:45'),(666,3,118,0,0,0,0,2,'2021-09-02 05:42:45'),(667,3,119,0,0,0,0,2,'2021-09-02 05:42:45'),(668,3,120,0,0,0,0,2,'2021-09-02 05:42:45'),(669,3,121,0,0,0,0,2,'2021-09-02 05:42:45'),(670,3,122,0,0,0,0,2,'2021-09-02 05:42:45'),(671,3,123,0,0,0,0,2,'2021-09-02 05:42:45'),(672,3,124,0,0,0,0,2,'2021-09-02 05:42:45'),(673,3,206,0,0,0,0,2,'2021-09-02 05:42:45'),(674,3,207,0,0,0,0,2,'2021-09-02 05:42:45'),(675,3,208,0,0,0,0,2,'2021-09-02 05:42:45'),(676,3,209,0,0,0,0,2,'2021-09-02 05:42:45'),(677,3,210,0,0,0,0,2,'2021-09-02 05:42:45'),(678,3,211,0,0,0,0,2,'2021-09-02 05:42:45'),(679,3,212,0,0,0,0,2,'2021-09-02 05:42:45'),(680,3,213,0,0,0,0,2,'2021-09-02 05:42:45'),(681,3,214,0,0,0,0,2,'2021-09-02 05:42:45'),(682,3,215,0,0,0,0,2,'2021-09-02 05:42:45'),(683,3,216,0,0,0,0,2,'2021-09-02 05:42:45'),(684,3,217,0,0,0,0,2,'2021-09-02 05:42:45'),(685,3,218,0,0,0,0,2,'2021-09-02 05:42:45'),(686,3,219,0,0,0,0,2,'2021-09-02 05:42:45'),(687,3,220,0,0,0,0,2,'2021-09-02 05:42:45'),(688,3,14,0,0,0,0,2,'2021-09-02 05:42:45'),(689,3,15,0,0,0,0,2,'2021-09-02 05:42:45'),(690,3,16,0,0,0,0,2,'2021-09-02 05:42:45'),(691,3,17,0,0,0,0,2,'2021-09-02 05:42:45'),(692,3,18,0,0,0,0,2,'2021-09-02 05:42:45'),(693,3,19,0,0,0,0,2,'2021-09-02 05:42:45'),(694,3,230,0,0,0,0,2,'2021-09-02 05:42:45'),(695,3,231,0,0,0,0,2,'2021-09-02 05:42:45');
/*!40000 ALTER TABLE `sec_role_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sec_role_tbl`
--

DROP TABLE IF EXISTS `sec_role_tbl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sec_role_tbl` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` text NOT NULL,
  `role_description` text NOT NULL,
  `create_by` int DEFAULT NULL,
  `date_time` datetime DEFAULT NULL,
  `role_status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sec_role_tbl`
--

LOCK TABLES `sec_role_tbl` WRITE;
/*!40000 ALTER TABLE `sec_role_tbl` DISABLE KEYS */;
INSERT INTO `sec_role_tbl` VALUES (1,'kitchen','manage kitchen',2,'2020-10-12 10:27:03',1),(2,'Counter','Display Order timing',2,'2020-10-12 10:27:45',1),(3,'Waiter','Order Taken and served food',2,'2020-10-12 10:29:13',1);
/*!40000 ALTER TABLE `sec_role_tbl` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sec_user_access_tbl`
--

DROP TABLE IF EXISTS `sec_user_access_tbl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sec_user_access_tbl` (
  `role_acc_id` int NOT NULL AUTO_INCREMENT,
  `fk_role_id` int NOT NULL,
  `fk_user_id` int NOT NULL,
  PRIMARY KEY (`role_acc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sec_user_access_tbl`
--

LOCK TABLES `sec_user_access_tbl` WRITE;
/*!40000 ALTER TABLE `sec_user_access_tbl` DISABLE KEYS */;
INSERT INTO `sec_user_access_tbl` VALUES (1,3,172),(3,1,3);
/*!40000 ALTER TABLE `sec_user_access_tbl` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `setting`
--

DROP TABLE IF EXISTS `setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `setting` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `storename` varchar(100) DEFAULT NULL,
  `address` text,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `logo` varchar(50) DEFAULT NULL,
  `logoweb` varchar(255) DEFAULT NULL,
  `favicon` varchar(100) DEFAULT NULL,
  `opentime` varchar(255) DEFAULT NULL,
  `closetime` varchar(255) DEFAULT NULL,
  `vat` decimal(10,2) NOT NULL DEFAULT '0.00',
  `isvatnumshow` int DEFAULT '0',
  `vattinno` varchar(30) DEFAULT NULL,
  `isvatinclusive` int NOT NULL DEFAULT '0',
  `discount_type` int NOT NULL DEFAULT '0' COMMENT '0=amount,1=percent',
  `discountrate` decimal(19,3) DEFAULT '0.000',
  `servicecharge` decimal(10,0) NOT NULL DEFAULT '0',
  `service_chargeType` int NOT NULL DEFAULT '0' COMMENT '0=amount,1=percent',
  `currency` int DEFAULT '0',
  `min_prepare_time` varchar(50) DEFAULT NULL,
  `language` varchar(100) DEFAULT NULL,
  `timezone` varchar(150) NOT NULL,
  `dateformat` text NOT NULL,
  `site_align` varchar(50) DEFAULT NULL,
  `kitchenrefreshtime` int DEFAULT '5',
  `powerbytxt` text,
  `footer_text` varchar(255) DEFAULT NULL,
  `reservation_open` varchar(30) DEFAULT NULL,
  `reservation_close` varchar(30) DEFAULT NULL,
  `maxreserveperson` int DEFAULT NULL,
  `printtype` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `setting`
--

LOCK TABLES `setting` WRITE;
/*!40000 ALTER TABLE `setting` DISABLE KEYS */;
INSERT INTO `setting` VALUES (2,'Maria\'s Kitchen','Maria\'s kitchen مارياز كيتشن','الأمير مقرن بن عبد العزيز,مذينب,42369,المدينة المنورة','mariaskitchenksa@gmail.com','+966 555080341','assets/img/icons/2026-02-17/L2.png',NULL,'assets/img/icons/2026-02-17/L3.png','3:30PM','04:30AM',15.00,1,'312456118400003',1,1,26.200,0,1,4,'20 Minute','english','Asia/Riyadh','d/m/Y','LTR',15,'Powered By: BDTASK, www.bdtask.com\r\n','شكرا لزيارتكم و نأمل بزيارتنا قريبا \r\nThank you for your visit,come again \r\nWhatsapp: 0555080341','09:30:00','18:00:00',500,2);
/*!40000 ALTER TABLE `setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipping_method`
--

DROP TABLE IF EXISTS `shipping_method`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipping_method` (
  `ship_id` int NOT NULL AUTO_INCREMENT,
  `shipping_method` varchar(150) NOT NULL,
  `shippingrate` decimal(10,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(255) DEFAULT NULL,
  `is_active` int NOT NULL DEFAULT '0',
  `shiptype` int DEFAULT NULL COMMENT '1=dinein,2=pickup,3=home',
  PRIMARY KEY (`ship_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipping_method`
--

LOCK TABLES `shipping_method` WRITE;
/*!40000 ALTER TABLE `shipping_method` DISABLE KEYS */;
INSERT INTO `shipping_method` VALUES (1,'Home Delivary',10.00,'9, 8, 5, 4, 3, 1',1,3),(2,'Pickup',0.00,'4, 3, 1',1,2),(3,'Dine-in',0.00,'9, 8, 5, 4, 3',1,1);
/*!40000 ALTER TABLE `shipping_method` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_configuration`
--

DROP TABLE IF EXISTS `sms_configuration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_configuration` (
  `id` int NOT NULL AUTO_INCREMENT,
  `link` text NOT NULL,
  `gateway` varchar(200) NOT NULL,
  `user_name` varchar(200) NOT NULL,
  `password` varchar(255) NOT NULL,
  `sms_from` varchar(200) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_configuration`
--

LOCK TABLES `sms_configuration` WRITE;
/*!40000 ALTER TABLE `sms_configuration` DISABLE KEYS */;
INSERT INTO `sms_configuration` VALUES (1,'http://smsrank.com/','SMS Rank','rabbani','123456','smsrank','',1),(2,'https://www.nexmo.com/','nexmo','50489b88','z1cBmtrDeQrOaqhg','restaurant','',0),(3,'https://www.budgetsms.net/','budgetsms','user1','1e753da74','budgetsms','21547',0);
/*!40000 ALTER TABLE `sms_configuration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_template`
--

DROP TABLE IF EXISTS `sms_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_template` (
  `id` int NOT NULL AUTO_INCREMENT,
  `template_name` varchar(255) NOT NULL,
  `message` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `default_status` tinyint NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_template`
--

LOCK TABLES `sms_template` WRITE;
/*!40000 ALTER TABLE `sms_template` DISABLE KEYS */;
INSERT INTO `sms_template` VALUES (1,'one','your Order {id} is cancel for some reason.','Cancel',0,0,'2018-12-30 12:08:07','0000-00-00 00:00:00'),(2,'two','your order {id} is completed','CompleteOrder',0,1,'2018-12-30 13:58:19','0000-00-00 00:00:00'),(3,'three','your order {id} is processing','Processing',0,1,'2018-11-06 12:00:46','0000-00-00 00:00:00'),(8,'four','Your Order Has been Placed Successfully.','Neworder',1,0,'2018-12-30 13:59:32','0000-00-00 00:00:00');
/*!40000 ALTER TABLE `sms_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sub_order`
--

DROP TABLE IF EXISTS `sub_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sub_order` (
  `sub_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `customer_id` int DEFAULT NULL,
  `vat` float DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT '0.00',
  `s_charge` float DEFAULT NULL,
  `total_price` float DEFAULT NULL,
  `status` int NOT NULL DEFAULT '0' COMMENT '0=unpaid,1=paid',
  `order_menu_id` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `adons_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `adons_qty` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `invoiceprint` int DEFAULT NULL,
  PRIMARY KEY (`sub_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sub_order`
--

LOCK TABLES `sub_order` WRITE;
/*!40000 ALTER TABLE `sub_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `sub_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subscribe_emaillist`
--

DROP TABLE IF EXISTS `subscribe_emaillist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscribe_emaillist` (
  `emailid` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `dateinsert` datetime NOT NULL,
  PRIMARY KEY (`emailid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscribe_emaillist`
--

LOCK TABLES `subscribe_emaillist` WRITE;
/*!40000 ALTER TABLE `subscribe_emaillist` DISABLE KEYS */;
INSERT INTO `subscribe_emaillist` VALUES (1,'moshiurrahmandeap@gmail.com','2025-09-14 17:53:09');
/*!40000 ALTER TABLE `subscribe_emaillist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `supid` int NOT NULL AUTO_INCREMENT,
  `suplier_code` varchar(255) NOT NULL,
  `supName` varchar(100) NOT NULL,
  `supEmail` varchar(100) NOT NULL,
  `supMobile` varchar(50) NOT NULL,
  `supAddress` text NOT NULL,
  PRIMARY KEY (`supid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier`
--

LOCK TABLES `supplier` WRITE;
/*!40000 ALTER TABLE `supplier` DISABLE KEYS */;
/*!40000 ALTER TABLE `supplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier_ledger`
--

DROP TABLE IF EXISTS `supplier_ledger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_ledger` (
  `id` int NOT NULL AUTO_INCREMENT,
  `transaction_id` varchar(100) NOT NULL,
  `supplier_id` bigint DEFAULT NULL,
  `chalan_no` varchar(100) DEFAULT NULL,
  `deposit_no` varchar(50) DEFAULT NULL,
  `amount` decimal(19,3) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `payment_type` varchar(255) DEFAULT NULL,
  `cheque_no` varchar(255) DEFAULT NULL,
  `date` varchar(50) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `d_c` varchar(10) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier_ledger`
--

LOCK TABLES `supplier_ledger` WRITE;
/*!40000 ALTER TABLE `supplier_ledger` DISABLE KEYS */;
INSERT INTO `supplier_ledger` VALUES (1,'5',0,'5',NULL,2000.000,'',NULL,NULL,'2025-09-13',1,'c'),(2,'5',0,'5',NULL,2000.000,'Purchase From Supplier. ',NULL,NULL,'2025-09-13',1,'d');
/*!40000 ALTER TABLE `supplier_ledger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `synchronizer_setting`
--

DROP TABLE IF EXISTS `synchronizer_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `synchronizer_setting` (
  `id` int NOT NULL AUTO_INCREMENT,
  `hostname` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `port` varchar(10) NOT NULL,
  `debug` varchar(10) NOT NULL,
  `project_root` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `synchronizer_setting`
--

LOCK TABLES `synchronizer_setting` WRITE;
/*!40000 ALTER TABLE `synchronizer_setting` DISABLE KEYS */;
INSERT INTO `synchronizer_setting` VALUES (8,'70.35.198.244','softest3bdtask','Ux5O~MBJ#odK','21','true','./public_html/');
/*!40000 ALTER TABLE `synchronizer_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `table_details`
--

DROP TABLE IF EXISTS `table_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `table_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_id` int NOT NULL,
  `customer_id` int DEFAULT NULL,
  `order_id` int NOT NULL,
  `time_enter` time NOT NULL,
  `total_people` int NOT NULL,
  `delete_at` int NOT NULL DEFAULT '0',
  `created_at` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=295 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `table_details`
--

LOCK TABLES `table_details` WRITE;
/*!40000 ALTER TABLE `table_details` DISABLE KEYS */;
INSERT INTO `table_details` VALUES (14,7,1,8,'19:15:45',0,0,'2025-09-13'),(15,9,1,8,'19:15:45',0,0,'2025-09-13'),(31,0,1,12,'23:53:43',0,0,'2025-09-13'),(97,2,1,58,'04:52:16',0,0,'2025-09-18'),(100,7,1,58,'04:52:16',0,0,'2025-09-18'),(101,9,1,58,'04:52:16',0,0,'2025-09-18'),(102,2,1,59,'05:00:15',0,0,'2025-09-18'),(106,0,1,63,'15:02:01',0,0,'2025-09-18'),(134,0,1,87,'16:50:38',0,0,'2025-09-23'),(142,0,1,95,'23:07:24',0,0,'2025-09-24'),(153,0,1,106,'21:42:10',0,0,'2025-09-25'),(155,0,1,108,'23:18:28',0,0,'2025-09-25'),(156,0,1,109,'23:41:33',0,0,'2025-09-25'),(157,0,1,110,'23:52:25',0,0,'2025-09-25'),(163,0,0,1,'23:21:13',0,0,'2026-02-03'),(165,0,0,3,'01:52:18',0,0,'2026-02-04'),(170,0,1,8,'18:00:50',0,0,'2026-02-04'),(174,0,1,12,'13:18:10',0,0,'2026-02-05'),(180,0,1,14,'13:18:59',0,0,'2026-02-05'),(188,0,1,22,'08:04:50',0,0,'2026-02-06'),(193,0,1,27,'12:51:41',0,0,'2026-02-07'),(204,2,1,38,'13:39:48',0,0,'2026-02-07'),(234,2,1,58,'14:20:19',0,0,'2026-02-09'),(240,2,1,59,'14:21:23',0,0,'2026-02-09'),(257,0,1,95,'01:07:33',0,0,'2026-02-15'),(259,0,1,108,'09:38:21',0,0,'2026-02-17'),(260,0,1,109,'09:39:09',0,0,'2026-02-17'),(261,0,1,110,'09:40:48',0,0,'2026-02-17'),(264,2,1,113,'10:01:47',0,0,'2026-02-19'),(265,0,1,114,'10:02:03',0,0,'2026-02-19'),(267,0,1,116,'20:08:05',0,0,'2026-02-19'),(268,0,1,117,'20:13:02',0,0,'2026-02-19'),(270,0,1,119,'20:25:07',0,0,'2026-02-19'),(291,0,0,140,'13:20:41',0,0,'2026-02-20'),(293,0,0,145,'13:50:53',0,0,'2026-02-21');
/*!40000 ALTER TABLE `table_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `table_setting`
--

DROP TABLE IF EXISTS `table_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `table_setting` (
  `settingid` int NOT NULL AUTO_INCREMENT,
  `tableid` int NOT NULL,
  `iconpos` text NOT NULL,
  PRIMARY KEY (`settingid`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `table_setting`
--

LOCK TABLES `table_setting` WRITE;
/*!40000 ALTER TABLE `table_setting` DISABLE KEYS */;
INSERT INTO `table_setting` VALUES (1,2,'position: relative; left: 186px; top: 231px;'),(2,4,'position: relative; left: 87px; top: 17px;'),(3,3,'position: relative; left: -126px; top: 129px;'),(4,1,'position: relative; left: 14px; top: 124px;'),(5,8,'position: relative; left: -336px; top: 224px;'),(6,6,'position: relative; left: -187px; top: 44px;'),(7,5,'position: relative; left: -153px; top: 85px;'),(8,7,'position: relative; left: -376px; top: 224px;'),(9,9,'position: relative; left: -744px; top: 14px;'),(10,10,'position: relative; left: -448px; top: 226px;');
/*!40000 ALTER TABLE `table_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_assign_kitchen`
--

DROP TABLE IF EXISTS `tbl_assign_kitchen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_assign_kitchen` (
  `assignid` int NOT NULL AUTO_INCREMENT,
  `kitchen_id` int NOT NULL,
  `userid` int NOT NULL,
  PRIMARY KEY (`assignid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_assign_kitchen`
--

LOCK TABLES `tbl_assign_kitchen` WRITE;
/*!40000 ALTER TABLE `tbl_assign_kitchen` DISABLE KEYS */;
INSERT INTO `tbl_assign_kitchen` VALUES (2,1,177);
/*!40000 ALTER TABLE `tbl_assign_kitchen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_bank`
--

DROP TABLE IF EXISTS `tbl_bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_bank` (
  `bankid` int NOT NULL AUTO_INCREMENT,
  `bank_name` varchar(255) NOT NULL,
  `ac_name` varchar(200) DEFAULT NULL,
  `ac_number` varchar(200) DEFAULT NULL,
  `branch` varchar(200) DEFAULT NULL,
  `signature_pic` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`bankid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_bank`
--

LOCK TABLES `tbl_bank` WRITE;
/*!40000 ALTER TABLE `tbl_bank` DISABLE KEYS */;
INSERT INTO `tbl_bank` VALUES (1,'Al Rajhi bank ','333000010006084048498','333000010006084048498','Madina ',NULL);
/*!40000 ALTER TABLE `tbl_bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_billingaddress`
--

DROP TABLE IF EXISTS `tbl_billingaddress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_billingaddress` (
  `billaddressid` int NOT NULL AUTO_INCREMENT,
  `orderid` int NOT NULL,
  `firstname` varchar(100) DEFAULT NULL,
  `lastname` varchar(100) DEFAULT NULL,
  `companyname` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `city` varchar(70) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `country` varchar(150) DEFAULT NULL,
  `zip` varchar(50) DEFAULT NULL,
  `address` text,
  `address2` text,
  `DateInserted` datetime NOT NULL DEFAULT '1970-01-01 01:01:01',
  PRIMARY KEY (`billaddressid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_billingaddress`
--

LOCK TABLES `tbl_billingaddress` WRITE;
/*!40000 ALTER TABLE `tbl_billingaddress` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_billingaddress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_cancelitem`
--

DROP TABLE IF EXISTS `tbl_cancelitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_cancelitem` (
  `cancelid` int NOT NULL AUTO_INCREMENT,
  `orderid` int NOT NULL,
  `foodid` int NOT NULL,
  `varientid` int NOT NULL,
  `quantity` decimal(19,3) NOT NULL DEFAULT '0.000',
  PRIMARY KEY (`cancelid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_cancelitem`
--

LOCK TABLES `tbl_cancelitem` WRITE;
/*!40000 ALTER TABLE `tbl_cancelitem` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_cancelitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_card_terminal`
--

DROP TABLE IF EXISTS `tbl_card_terminal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_card_terminal` (
  `card_terminalid` int NOT NULL AUTO_INCREMENT,
  `terminal_name` varchar(255) NOT NULL,
  PRIMARY KEY (`card_terminalid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_card_terminal`
--

LOCK TABLES `tbl_card_terminal` WRITE;
/*!40000 ALTER TABLE `tbl_card_terminal` DISABLE KEYS */;
INSERT INTO `tbl_card_terminal` VALUES (1,'STC PAY'),(2,'MOBILY PAY '),(3,'APPLE PAY'),(4,'MADA PAY '),(5,'GOOGLE PAY '),(6,'VISA ');
/*!40000 ALTER TABLE `tbl_card_terminal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_cashcounter`
--

DROP TABLE IF EXISTS `tbl_cashcounter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_cashcounter` (
  `ccid` int NOT NULL AUTO_INCREMENT,
  `counterno` int NOT NULL,
  PRIMARY KEY (`ccid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_cashcounter`
--

LOCK TABLES `tbl_cashcounter` WRITE;
/*!40000 ALTER TABLE `tbl_cashcounter` DISABLE KEYS */;
INSERT INTO `tbl_cashcounter` VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `tbl_cashcounter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_cashregister`
--

DROP TABLE IF EXISTS `tbl_cashregister`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_cashregister` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userid` int NOT NULL,
  `counter_no` int NOT NULL,
  `opening_balance` decimal(19,3) NOT NULL DEFAULT '0.000',
  `closing_balance` decimal(19,3) NOT NULL DEFAULT '0.000',
  `openclosedate` date NOT NULL,
  `opendate` datetime DEFAULT '1970-01-01 01:01:01',
  `closedate` datetime DEFAULT '1970-01-01 01:01:01',
  `status` int NOT NULL DEFAULT '0',
  `openingnote` text,
  `closing_note` text,
  PRIMARY KEY (`id`),
  KEY `userid` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_cashregister`
--

LOCK TABLES `tbl_cashregister` WRITE;
/*!40000 ALTER TABLE `tbl_cashregister` DISABLE KEYS */;
INSERT INTO `tbl_cashregister` VALUES (1,2,1,20000.000,0.000,'2025-09-13','2025-09-13 13:06:25','1970-01-01 00:00:00',0,'',''),(2,1,2,2.000,0.000,'2026-02-02','2026-02-02 20:32:15','1970-01-01 00:00:00',0,'','');
/*!40000 ALTER TABLE `tbl_cashregister` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_city`
--

DROP TABLE IF EXISTS `tbl_city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_city` (
  `cityid` int NOT NULL AUTO_INCREMENT,
  `countryid` int NOT NULL,
  `stateid` int NOT NULL,
  `cityname` varchar(100) NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`cityid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_city`
--

LOCK TABLES `tbl_city` WRITE;
/*!40000 ALTER TABLE `tbl_city` DISABLE KEYS */;
INSERT INTO `tbl_city` VALUES (6,6,32,'Madina ',1),(7,6,35,'Jeddah',1),(8,6,34,'Riyadh',1),(9,6,35,'Makka ',1);
/*!40000 ALTER TABLE `tbl_city` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_country`
--

DROP TABLE IF EXISTS `tbl_country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_country` (
  `countryid` int NOT NULL AUTO_INCREMENT,
  `countryname` varchar(70) NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`countryid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_country`
--

LOCK TABLES `tbl_country` WRITE;
/*!40000 ALTER TABLE `tbl_country` DISABLE KEYS */;
INSERT INTO `tbl_country` VALUES (6,'Saudi Arabia',1);
/*!40000 ALTER TABLE `tbl_country` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_delivaritime`
--

DROP TABLE IF EXISTS `tbl_delivaritime`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_delivaritime` (
  `dtimeid` int NOT NULL AUTO_INCREMENT,
  `deltime` varchar(255) NOT NULL,
  PRIMARY KEY (`dtimeid`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_delivaritime`
--

LOCK TABLES `tbl_delivaritime` WRITE;
/*!40000 ALTER TABLE `tbl_delivaritime` DISABLE KEYS */;
INSERT INTO `tbl_delivaritime` VALUES (1,'10:00-10:30'),(2,'10:30-11:00'),(3,'11:00-11:30'),(4,'11:30-12:00'),(5,'12:00-12:30'),(6,'12:30-13:00'),(7,'13:00-13:30'),(8,'13:30-14:00'),(9,'14:00-14:30'),(10,'14:30-15:00'),(11,'15:00-15:30'),(12,'15:30-16:00'),(13,'16:00-16:30'),(14,'16:30-17:00'),(15,'17:00-17:30'),(16,'17:30-18:00'),(17,'18:00-18:30'),(18,'18:30-19:00'),(19,'19:00-19:30'),(20,'19:30-20:00'),(21,'20:00-20:30'),(22,'20:30-21:00');
/*!40000 ALTER TABLE `tbl_delivaritime` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_delivaryaddress`
--

DROP TABLE IF EXISTS `tbl_delivaryaddress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_delivaryaddress` (
  `delivaryid` int NOT NULL AUTO_INCREMENT,
  `deladdress` text NOT NULL,
  PRIMARY KEY (`delivaryid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_delivaryaddress`
--

LOCK TABLES `tbl_delivaryaddress` WRITE;
/*!40000 ALTER TABLE `tbl_delivaryaddress` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_delivaryaddress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_generatedreport`
--

DROP TABLE IF EXISTS `tbl_generatedreport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_generatedreport` (
  `generateid` int NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `saleinvoice` varchar(100) NOT NULL,
  `customer_id` int NOT NULL,
  `cutomertype` int NOT NULL,
  `isthirdparty` int NOT NULL DEFAULT '0',
  `waiter_id` int DEFAULT NULL,
  `kitchen` int DEFAULT NULL,
  `order_date` date NOT NULL,
  `order_time` time NOT NULL,
  `table_no` int DEFAULT NULL,
  `tokenno` varchar(30) DEFAULT NULL,
  `totalamount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `customerpaid` decimal(10,2) DEFAULT '0.00',
  `customer_note` text,
  `anyreason` text,
  `order_status` tinyint NOT NULL,
  `nofification` int NOT NULL,
  `orderacceptreject` int DEFAULT NULL,
  `reportDate` date NOT NULL,
  PRIMARY KEY (`generateid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_generatedreport`
--

LOCK TABLES `tbl_generatedreport` WRITE;
/*!40000 ALTER TABLE `tbl_generatedreport` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_generatedreport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_groupitems`
--

DROP TABLE IF EXISTS `tbl_groupitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_groupitems` (
  `groupid` int NOT NULL AUTO_INCREMENT,
  `gitemid` int NOT NULL,
  `items` int NOT NULL,
  `item_qty` decimal(10,2) NOT NULL DEFAULT '0.00',
  `varientid` int NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`groupid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_groupitems`
--

LOCK TABLES `tbl_groupitems` WRITE;
/*!40000 ALTER TABLE `tbl_groupitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_groupitems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_itemaccepted`
--

DROP TABLE IF EXISTS `tbl_itemaccepted`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_itemaccepted` (
  `acid` int NOT NULL AUTO_INCREMENT,
  `orderid` int NOT NULL,
  `menuid` int NOT NULL,
  `varient` int NOT NULL,
  `accepttime` datetime NOT NULL DEFAULT '1970-01-01 01:01:01',
  PRIMARY KEY (`acid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_itemaccepted`
--

LOCK TABLES `tbl_itemaccepted` WRITE;
/*!40000 ALTER TABLE `tbl_itemaccepted` DISABLE KEYS */;
INSERT INTO `tbl_itemaccepted` VALUES (1,1,113,27,'2026-02-03 23:22:47'),(2,1,0,0,'2026-02-03 23:22:47'),(3,3,117,34,'2026-02-04 03:06:21'),(4,3,120,41,'2026-02-04 03:06:38'),(5,83,122,44,'2026-02-14 22:51:30'),(6,83,0,0,'2026-02-14 22:51:30'),(7,84,120,64,'2026-02-14 22:51:34'),(8,87,154,123,'2026-02-14 22:51:44'),(9,87,0,0,'2026-02-14 22:51:44');
/*!40000 ALTER TABLE `tbl_itemaccepted` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_kitchen`
--

DROP TABLE IF EXISTS `tbl_kitchen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_kitchen` (
  `kitchenid` int NOT NULL AUTO_INCREMENT,
  `kitchen_name` varchar(100) NOT NULL,
  `ip` varchar(255) DEFAULT NULL,
  `port` varchar(10) DEFAULT NULL,
  `status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`kitchenid`)
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_kitchen`
--

LOCK TABLES `tbl_kitchen` WRITE;
/*!40000 ALTER TABLE `tbl_kitchen` DISABLE KEYS */;
INSERT INTO `tbl_kitchen` VALUES (90,'Sandwich Kitchen',NULL,NULL,1),(91,'Hot Beverages Kitchen',NULL,NULL,1),(92,'Juices Kitchen',NULL,NULL,1),(93,'Maria\'s Kitchen',NULL,NULL,1);
/*!40000 ALTER TABLE `tbl_kitchen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_kitchen_order`
--

DROP TABLE IF EXISTS `tbl_kitchen_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_kitchen_order` (
  `ktid` int NOT NULL AUTO_INCREMENT,
  `kitchenid` int NOT NULL,
  `orderid` int NOT NULL,
  `itemid` int NOT NULL,
  `varient` int DEFAULT NULL,
  `addonsuid` int DEFAULT NULL,
  PRIMARY KEY (`ktid`)
) ENGINE=InnoDB AUTO_INCREMENT=288 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_kitchen_order`
--

LOCK TABLES `tbl_kitchen_order` WRITE;
/*!40000 ALTER TABLE `tbl_kitchen_order` DISABLE KEYS */;
INSERT INTO `tbl_kitchen_order` VALUES (1,1,4,3,2,NULL),(2,1,3,4,3,NULL),(3,1,5,3,2,NULL),(4,1,2,65,64,NULL),(5,1,2,4,3,NULL),(6,1,2,6,5,NULL),(7,1,2,8,7,NULL),(8,1,2,0,0,NULL),(9,1,1,3,2,NULL),(10,1,1,0,0,NULL),(11,1,6,4,3,NULL),(12,1,6,25,24,NULL),(13,1,6,30,29,NULL),(14,1,6,50,49,NULL),(15,1,6,51,50,NULL),(16,1,6,57,56,NULL),(17,1,6,66,65,NULL),(18,1,6,0,0,NULL),(19,1,7,6,5,NULL),(20,1,14,6,5,NULL),(21,1,15,6,5,NULL),(22,1,15,7,6,NULL),(23,1,15,5,4,NULL),(24,1,15,4,3,NULL),(25,1,16,3,2,NULL),(26,1,16,4,3,NULL),(27,1,16,5,4,NULL),(28,1,17,3,2,NULL),(29,1,17,4,3,NULL),(30,1,20,3,2,NULL),(31,1,21,5,4,NULL),(32,1,19,5,4,NULL),(33,1,24,5,4,NULL),(34,1,24,6,5,NULL),(35,1,25,66,65,NULL),(36,1,26,66,65,NULL),(37,1,27,66,65,NULL),(38,1,28,66,65,NULL),(39,1,30,3,2,NULL),(40,1,31,4,3,NULL),(41,1,31,3,2,NULL),(42,1,32,66,65,NULL),(43,1,33,3,2,NULL),(44,1,33,4,3,NULL),(45,1,23,3,2,NULL),(46,1,23,4,3,NULL),(47,1,23,0,0,NULL),(48,1,22,3,2,NULL),(49,1,29,4,3,NULL),(50,1,29,8,7,NULL),(51,1,29,0,0,NULL),(52,1,34,3,2,NULL),(53,1,34,4,3,NULL),(54,1,35,4,3,NULL),(55,1,35,0,0,NULL),(56,1,36,66,65,NULL),(57,1,38,4,3,NULL),(58,1,38,27,26,NULL),(59,1,38,28,27,NULL),(60,1,38,0,0,NULL),(61,1,39,3,2,NULL),(62,1,40,4,3,NULL),(63,1,41,5,4,NULL),(64,1,42,5,4,NULL),(65,1,37,3,2,NULL),(66,1,37,4,3,NULL),(67,1,37,25,24,NULL),(68,1,37,28,27,NULL),(69,1,18,4,3,NULL),(70,1,43,25,24,NULL),(71,1,43,27,26,NULL),(72,1,43,28,27,NULL),(73,1,43,30,29,NULL),(74,1,43,31,30,NULL),(75,1,43,0,0,NULL),(76,1,45,12,11,NULL),(77,1,45,0,0,NULL),(78,1,46,61,60,NULL),(79,12,47,67,66,NULL),(80,11,48,68,67,NULL),(81,11,49,68,67,NULL),(82,11,49,0,0,NULL),(83,11,50,68,67,NULL),(84,11,50,0,0,NULL),(85,11,51,68,67,NULL),(86,11,51,0,0,NULL),(87,1,52,3,2,NULL),(88,1,53,4,3,NULL),(89,1,44,3,2,NULL),(90,1,44,0,0,NULL),(91,1,54,3,2,NULL),(92,1,54,0,0,NULL),(93,1,56,4,3,NULL),(94,1,60,37,36,NULL),(95,1,61,6,5,NULL),(96,1,62,3,2,NULL),(97,1,65,5,4,NULL),(98,1,66,4,3,NULL),(99,1,67,7,6,NULL),(100,1,68,4,3,NULL),(101,1,69,5,4,NULL),(102,1,70,4,3,NULL),(103,1,71,6,5,NULL),(104,1,72,5,4,NULL),(105,1,73,5,4,NULL),(106,1,74,5,4,NULL),(107,1,79,59,58,NULL),(108,1,79,58,57,NULL),(109,1,81,58,57,NULL),(110,1,81,14,13,NULL),(111,1,82,14,13,NULL),(112,1,82,25,24,NULL),(113,1,82,30,29,NULL),(114,1,83,35,34,NULL),(115,1,83,36,35,NULL),(116,1,84,53,52,NULL),(117,1,84,54,53,NULL),(118,1,89,14,13,NULL),(119,1,89,35,34,NULL),(120,1,92,38,37,NULL),(121,1,92,59,58,NULL),(122,1,92,56,55,NULL),(123,1,93,61,60,NULL),(124,1,96,58,57,NULL),(125,1,111,43,42,NULL),(126,1,113,33,32,NULL),(127,1,113,56,55,NULL),(128,1,114,17,16,NULL),(129,1,114,31,30,NULL),(130,1,115,35,34,NULL),(131,92,1,113,27,NULL),(132,92,1,0,0,NULL),(133,93,2,120,41,NULL),(134,92,2,116,32,NULL),(135,93,4,120,41,NULL),(136,92,4,113,26,NULL),(137,92,5,119,39,NULL),(138,92,3,117,34,NULL),(139,93,3,120,41,NULL),(140,93,6,120,41,NULL),(141,92,6,114,28,NULL),(142,93,7,120,41,NULL),(143,92,7,113,26,NULL),(144,93,9,123,47,NULL),(145,93,9,123,69,NULL),(146,93,9,124,49,NULL),(147,93,10,127,73,NULL),(148,93,11,129,55,NULL),(149,90,13,101,11,NULL),(150,93,15,124,49,NULL),(151,92,15,119,39,NULL),(152,93,16,124,49,NULL),(153,93,16,124,70,NULL),(154,93,16,120,65,NULL),(155,93,16,127,52,NULL),(156,93,17,124,48,NULL),(157,93,18,120,66,NULL),(158,93,19,124,49,NULL),(159,93,20,124,49,NULL),(160,93,21,120,66,NULL),(161,93,21,132,67,NULL),(162,93,23,138,78,NULL),(163,93,24,120,66,NULL),(164,92,24,113,27,NULL),(165,90,25,99,9,NULL),(166,93,26,102,12,NULL),(167,90,28,99,9,NULL),(168,90,29,101,11,NULL),(169,90,30,99,9,NULL),(170,90,31,100,10,NULL),(171,90,32,99,9,NULL),(172,90,33,100,10,NULL),(173,90,34,99,9,NULL),(174,90,35,99,9,NULL),(175,90,35,100,10,NULL),(176,90,36,99,9,NULL),(177,90,36,100,10,NULL),(178,90,37,99,9,NULL),(179,90,39,99,9,NULL),(180,90,40,99,9,NULL),(181,93,41,120,66,NULL),(182,93,42,149,81,NULL),(183,93,42,149,82,NULL),(184,90,43,99,9,NULL),(185,90,44,99,9,NULL),(186,90,45,99,9,NULL),(187,90,46,100,10,NULL),(188,90,48,99,9,NULL),(189,93,49,120,66,NULL),(190,93,49,120,94,NULL),(191,92,49,112,24,NULL),(192,93,50,129,55,NULL),(193,90,51,100,10,NULL),(194,90,52,100,10,NULL),(195,93,54,120,94,NULL),(196,92,54,157,134,NULL),(197,93,57,156,131,NULL),(198,90,60,100,10,NULL),(199,93,61,136,72,NULL),(200,92,64,116,32,NULL),(201,93,67,137,77,NULL),(202,93,67,144,115,NULL),(203,93,67,148,107,NULL),(204,90,68,103,13,NULL),(205,90,68,99,9,NULL),(206,90,68,100,10,NULL),(207,90,68,101,11,NULL),(208,90,69,104,14,NULL),(209,93,70,120,66,NULL),(210,93,71,120,41,NULL),(211,93,72,120,66,NULL),(212,93,73,120,66,NULL),(213,92,74,113,27,NULL),(214,93,75,120,94,NULL),(215,92,75,119,39,NULL),(216,93,76,121,60,NULL),(217,93,77,120,41,NULL),(218,93,78,120,64,NULL),(219,93,79,154,123,NULL),(220,93,79,148,80,NULL),(221,93,80,120,64,NULL),(222,93,81,120,65,NULL),(223,92,81,113,26,NULL),(224,93,82,120,64,NULL),(225,93,85,120,64,NULL),(226,93,86,154,123,NULL),(227,93,88,120,94,NULL),(228,93,88,102,12,NULL),(229,93,89,151,91,NULL),(230,93,89,148,107,NULL),(231,93,89,148,109,NULL),(232,92,89,119,143,NULL),(233,93,83,122,44,NULL),(234,93,83,0,0,NULL),(235,93,84,120,64,NULL),(236,93,87,154,123,NULL),(237,93,87,0,0,NULL),(238,93,90,154,125,NULL),(239,93,91,151,92,NULL),(240,93,92,120,41,NULL),(241,93,93,148,80,NULL),(242,93,94,138,78,NULL),(243,92,96,157,135,NULL),(244,93,96,151,90,NULL),(245,93,96,120,64,NULL),(246,93,97,154,124,NULL),(247,93,98,154,125,NULL),(248,93,98,150,83,NULL),(249,93,99,120,93,NULL),(250,92,99,116,32,NULL),(251,93,100,120,64,NULL),(252,93,101,120,64,NULL),(253,93,102,154,123,NULL),(254,93,103,120,41,NULL),(255,93,103,120,65,NULL),(256,93,104,154,125,NULL),(257,93,104,154,124,NULL),(258,93,105,154,123,NULL),(259,90,107,101,11,NULL),(260,90,111,100,10,NULL),(261,90,112,99,9,NULL),(262,90,115,103,13,NULL),(263,90,118,100,10,NULL),(264,90,120,99,9,NULL),(265,90,121,99,9,NULL),(266,90,122,99,9,NULL),(267,90,123,100,10,NULL),(268,90,124,99,9,NULL),(269,90,125,99,9,NULL),(270,90,126,99,9,NULL),(271,90,127,99,9,NULL),(272,90,128,99,9,NULL),(273,90,129,99,9,NULL),(274,90,130,99,9,NULL),(275,90,131,99,9,NULL),(276,90,132,99,9,NULL),(277,90,133,99,9,NULL),(278,90,134,99,9,NULL),(279,90,135,101,11,NULL),(280,90,136,100,10,NULL),(281,90,137,99,9,NULL),(282,90,138,99,9,NULL),(283,90,141,100,10,NULL),(284,90,139,99,9,NULL),(285,90,144,103,13,NULL),(286,93,144,122,62,NULL),(287,93,146,120,66,NULL);
/*!40000 ALTER TABLE `tbl_kitchen_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_menutype`
--

DROP TABLE IF EXISTS `tbl_menutype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_menutype` (
  `menutypeid` int NOT NULL AUTO_INCREMENT,
  `menutype` varchar(120) NOT NULL,
  `menu_icon` varchar(150) DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`menutypeid`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_menutype`
--

LOCK TABLES `tbl_menutype` WRITE;
/*!40000 ALTER TABLE `tbl_menutype` DISABLE KEYS */;
INSERT INTO `tbl_menutype` VALUES (4,'Coffee','./application/modules/itemmanage/assets/images/2020-11-21/c.png',1),(5,'Party','./application/modules/itemmanage/assets/images/2020-11-21/p.png',0),(7,'Dev','./application/modules/itemmanage/assets/images/2025-09-12/n.png',0),(9,'Tea','./application/modules/itemmanage/assets/images/2025-09-12/c2.png',1),(10,'Desserts & Sweets','./application/modules/itemmanage/assets/images/2025-09-12/c4.png',1),(11,'Drinks','./application/modules/itemmanage/assets/images/2025-09-12/s2.png',1),(13,'Shawarma','./application/modules/itemmanage/assets/images/2026-02-07/i.jpg',1),(14,'Burgers','./application/modules/itemmanage/assets/images/2026-02-07/r.jpg',1),(15,'juices','',1),(16,'nuggets','./application/modules/itemmanage/assets/images/2026-02-07/A1.jpg',1),(17,'Pizza','./application/modules/itemmanage/assets/images/2026-02-07/i1.jpg',1),(18,'Fries','./application/modules/itemmanage/assets/images/2026-02-08/g.jpg',1),(19,'Sandwich','./application/modules/itemmanage/assets/images/2026-02-08/s.jpg',1),(20,'Kabab','./application/modules/itemmanage/assets/images/2026-02-08/?.jpg',1),(21,'Meal ','./application/modules/itemmanage/assets/images/2026-02-12/i.jpg',1),(22,'Broast ','./application/modules/itemmanage/assets/images/2026-02-14/i.jpg',1);
/*!40000 ALTER TABLE `tbl_menutype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_module_purchasekey`
--

DROP TABLE IF EXISTS `tbl_module_purchasekey`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_module_purchasekey` (
  `mpid` int NOT NULL AUTO_INCREMENT,
  `module` varchar(25) DEFAULT NULL,
  `purchasekey` varchar(55) DEFAULT NULL,
  `downloaddate` datetime NOT NULL DEFAULT '1970-01-01 01:01:01',
  `updatedate` datetime NOT NULL DEFAULT '1970-01-01 01:01:01',
  PRIMARY KEY (`mpid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_module_purchasekey`
--

LOCK TABLES `tbl_module_purchasekey` WRITE;
/*!40000 ALTER TABLE `tbl_module_purchasekey` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_module_purchasekey` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_notificationsetting`
--

DROP TABLE IF EXISTS `tbl_notificationsetting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_notificationsetting` (
  `notifid` int NOT NULL AUTO_INCREMENT,
  `firebasewaiterkitchen` text,
  `onesignalcustomer` text NOT NULL,
  `onesignal_ioswaiter` text NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`notifid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_notificationsetting`
--

LOCK TABLES `tbl_notificationsetting` WRITE;
/*!40000 ALTER TABLE `tbl_notificationsetting` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_notificationsetting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_openclose`
--

DROP TABLE IF EXISTS `tbl_openclose`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_openclose` (
  `stid` int NOT NULL AUTO_INCREMENT,
  `dayname` varchar(20) NOT NULL,
  `opentime` varchar(15) NOT NULL,
  `closetime` varchar(15) NOT NULL,
  PRIMARY KEY (`stid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_openclose`
--

LOCK TABLES `tbl_openclose` WRITE;
/*!40000 ALTER TABLE `tbl_openclose` DISABLE KEYS */;
INSERT INTO `tbl_openclose` VALUES (1,'Saturday','15:30','04:00'),(2,'Sunday','15:30','04:00'),(3,'Monday','15:30','04:30'),(4,'Tuesday','15:30','04:30'),(5,'Wednesday','15:30','04:30'),(6,'Thursday','15:30','04:30'),(7,'Friday','15:30','04:30');
/*!40000 ALTER TABLE `tbl_openclose` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_orderprepare`
--

DROP TABLE IF EXISTS `tbl_orderprepare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_orderprepare` (
  `opid` int NOT NULL AUTO_INCREMENT,
  `orderid` int NOT NULL,
  `menuid` int NOT NULL,
  `varient` int NOT NULL,
  `preparetime` datetime NOT NULL DEFAULT '1970-01-01 01:01:01',
  PRIMARY KEY (`opid`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_orderprepare`
--

LOCK TABLES `tbl_orderprepare` WRITE;
/*!40000 ALTER TABLE `tbl_orderprepare` DISABLE KEYS */;
INSERT INTO `tbl_orderprepare` VALUES (1,1,3,2,'2025-09-13 17:14:12'),(2,2,65,64,'2025-09-13 17:14:17'),(3,2,4,3,'2025-09-13 17:14:18'),(4,2,8,7,'2025-09-13 17:14:20'),(5,2,6,5,'2025-09-13 17:14:20'),(6,7,6,5,'2025-09-13 18:11:59'),(7,19,5,4,'2025-09-14 13:14:53'),(8,22,3,2,'2025-09-14 14:30:15'),(9,29,4,3,'2025-09-14 14:30:39'),(10,29,8,7,'2025-09-14 14:30:39'),(11,35,4,3,'2025-09-14 14:30:43'),(12,0,0,0,'2025-09-14 16:47:45');
/*!40000 ALTER TABLE `tbl_orderprepare` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_posetting`
--

DROP TABLE IF EXISTS `tbl_posetting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_posetting` (
  `possettingid` int NOT NULL AUTO_INCREMENT,
  `waiter` int NOT NULL DEFAULT '0' COMMENT '1=show,0=hide',
  `tableid` int NOT NULL DEFAULT '0' COMMENT '1=show,0=hide',
  `cooktime` int NOT NULL DEFAULT '0' COMMENT '1=enable,0=disable',
  `productionsetting` tinyint NOT NULL DEFAULT '0' COMMENT '0=manual,1=auto',
  `tablemaping` int NOT NULL DEFAULT '0' COMMENT '1=enable,0=disable',
  `soundenable` int DEFAULT NULL COMMENT '1=enable,0=disable',
  PRIMARY KEY (`possettingid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_posetting`
--

LOCK TABLES `tbl_posetting` WRITE;
/*!40000 ALTER TABLE `tbl_posetting` DISABLE KEYS */;
INSERT INTO `tbl_posetting` VALUES (1,0,0,1,0,0,1);
/*!40000 ALTER TABLE `tbl_posetting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_quickordersetting`
--

DROP TABLE IF EXISTS `tbl_quickordersetting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_quickordersetting` (
  `quickordid` int NOT NULL AUTO_INCREMENT,
  `waiter` int NOT NULL DEFAULT '1' COMMENT '1=show,0=hide',
  `tableid` int NOT NULL DEFAULT '1' COMMENT '1=show,0=hide',
  `cooktime` int NOT NULL DEFAULT '1' COMMENT '1=show,0=hide',
  `soundenable` int NOT NULL DEFAULT '1' COMMENT '1=enable,0=disable	',
  `tablemaping` int NOT NULL DEFAULT '1' COMMENT '1=enable,0=disable',
  PRIMARY KEY (`quickordid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_quickordersetting`
--

LOCK TABLES `tbl_quickordersetting` WRITE;
/*!40000 ALTER TABLE `tbl_quickordersetting` DISABLE KEYS */;
INSERT INTO `tbl_quickordersetting` VALUES (1,0,0,1,1,0);
/*!40000 ALTER TABLE `tbl_quickordersetting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_rating`
--

DROP TABLE IF EXISTS `tbl_rating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_rating` (
  `ratingid` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `reviewtxt` text,
  `proid` int NOT NULL,
  `rating` decimal(10,2) NOT NULL DEFAULT '0.00',
  `status` int NOT NULL DEFAULT '0',
  `email` varchar(255) NOT NULL,
  `ratetime` datetime NOT NULL,
  PRIMARY KEY (`ratingid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_rating`
--

LOCK TABLES `tbl_rating` WRITE;
/*!40000 ALTER TABLE `tbl_rating` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_rating` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_room`
--

DROP TABLE IF EXISTS `tbl_room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_room` (
  `id` int NOT NULL AUTO_INCREMENT,
  `roomno` varchar(100) NOT NULL,
  `floorno` int NOT NULL,
  `status` int NOT NULL COMMENT '1=active,0=inactive',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_room`
--

LOCK TABLES `tbl_room` WRITE;
/*!40000 ALTER TABLE `tbl_room` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_seoption`
--

DROP TABLE IF EXISTS `tbl_seoption`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_seoption` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `title_slug` varchar(255) NOT NULL,
  `keywords` text,
  `description` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_seoption`
--

LOCK TABLES `tbl_seoption` WRITE;
/*!40000 ALTER TABLE `tbl_seoption` DISABLE KEYS */;
INSERT INTO `tbl_seoption` VALUES (1,'Maria Skitchen Home page','home','restaurant,food,reservation','Best Restautant Management Software'),(3,'Menu','menu','Desert,Meet,fish,meet,bevarage','Menu Page'),(4,'Food Details','food_details','Meet,solt','Details foodÃ‚Â  information'),(5,'Reservation','reservation','Table,booking,reservation','Table Reservation'),(6,'Cart Page','cart_page','food,menu','Cart Page'),(7,'Checkout','checkout','Checkout','Checkout'),(8,'Login','login','Login','Login'),(9,'Registration','registration','Registration','Registration'),(10,'Payment information','payment_information','Online Payment information','Payment information'),(11,'Stripe Payment information','stripe_payment_information','Stripe Payment','Stripe Payment information'),(12,'About us','about_us','About restaurant','About us'),(13,'Contact Us','contact_us','Contact Us','Contact Us'),(14,'Privacy Policy','privacy_policy','privacy','Privacy Policy'),(15,'Our Terms','our_terms','Our Terms','Our Terms'),(16,'My Profile','my_profile','My Profile','My Profile'),(17,'My Order List','my_order_list','My Order List','My Order List'),(18,'View Order','view_order','View Order','View Order'),(19,'My Reservation','my_reservation','My Reservation','My Reservation');
/*!40000 ALTER TABLE `tbl_seoption` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_shippingaddress`
--

DROP TABLE IF EXISTS `tbl_shippingaddress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_shippingaddress` (
  `shipaddressid` int NOT NULL AUTO_INCREMENT,
  `orderid` int NOT NULL,
  `firstname` varchar(100) DEFAULT NULL,
  `lastname` varchar(100) DEFAULT NULL,
  `companyname` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `city` varchar(70) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `country` varchar(150) DEFAULT NULL,
  `zip` varchar(50) DEFAULT NULL,
  `address` text,
  `address2` text,
  `DateInserted` datetime NOT NULL DEFAULT '1970-01-01 01:01:01',
  PRIMARY KEY (`shipaddressid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_shippingaddress`
--

LOCK TABLES `tbl_shippingaddress` WRITE;
/*!40000 ALTER TABLE `tbl_shippingaddress` DISABLE KEYS */;
INSERT INTO `tbl_shippingaddress` VALUES (1,1,'Moshiur ','Rahman',NULL,'moshiurbhau@gmail.com','880','','','Saudi Arabia','2424','sgsg',NULL,'2025-09-13 14:28:21'),(2,46,'Moshiur','Rahman',NULL,'moshiurrahmandeap@gmail.com','1409063324','','','Saudi Arabia','2450','ECL-101 , Paikurati, Dharmapasha',NULL,'2025-09-14 16:25:51'),(3,53,'Moshiur','Rahman',NULL,'moshiurrahmandeap@gmail.com','1409063324','','','','2450','ECL-101 , Paikurati, Dharmapasha',NULL,'2025-09-14 17:11:22'),(4,54,'Moshiur','Rahman',NULL,'moshiurrahmandeap@gmail.com','1409063324','','','','2450','ECL-101 , Paikurati, Dharmapasha',NULL,'2025-09-14 17:13:11'),(5,55,'Moshiur','Rahman',NULL,'moshiurrahmandeap@gmail.com','1409063324','','','','2450','ECL-101 , Paikurati, Dharmapasha',NULL,'2025-09-14 17:25:39');
/*!40000 ALTER TABLE `tbl_shippingaddress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_slider`
--

DROP TABLE IF EXISTS `tbl_slider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_slider` (
  `slid` int NOT NULL AUTO_INCREMENT,
  `Sltypeid` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `slink` text,
  `status` int NOT NULL DEFAULT '1',
  `delation_status` int NOT NULL DEFAULT '0',
  `width` int NOT NULL DEFAULT '0',
  `height` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`slid`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_slider`
--

LOCK TABLES `tbl_slider` WRITE;
/*!40000 ALTER TABLE `tbl_slider` DISABLE KEYS */;
INSERT INTO `tbl_slider` VALUES (1,1,'Welcome To','Book <span>Your</span> Table','assets/img/banner/2026-02-14/f.jpg','https://maria-skitchen.com/menu',1,0,1920,902),(2,1,'Find Your','Best <span>Restaurant</span> Deals','assets/img/banner/2026-02-14/i.jpg','https://maria-skitchen.com/menu',1,0,1920,902),(3,1,'Exclusive','Fast Food Restaurant <span></span>','assets/img/banner/2026-02-14/3.jpg','https://maria-skitchen.com/menu#HotCoffee',1,0,1920,902),(4,2,'Discover','OUR STORY','assets/img/banner/2026-02-07/D.png','#',1,0,263,332),(5,2,'Discover','OUR STORY','assets/img/banner/2026-02-07/s.png','#',1,0,263,332),(6,3,'Discover','OUR MENU','assets/img/banner/2026-02-07/R.png','https://kanakcafeaten.online/menu',1,0,263,332),(7,3,'Discover','OUR MENU','assets/img/banner/2026-02-07/s1.png','https://kanakcafeaten.online/menu',1,0,263,332),(11,6,'Reservation','BOOK YOUR TABLE','assets/img/banner/2025-09-13/A.png','#',1,0,470,548),(12,7,'Our Gallery','CHEF SELECTION','assets/img/banner/2025-09-13/d.png','#',1,0,340,277),(13,7,'Our Gallery','CHEF SELECTION','assets/img/banner/2025-09-13/d1.png','#',1,0,340,277),(14,7,'Our Gallery','CHEF SELECTION','assets/img/banner/2025-09-13/d2.png','#',1,0,340,277),(15,7,'Our Gallery','CHEF SELECTION','assets/img/banner/2025-09-13/d3.png','#',1,0,340,277),(16,7,'Our Gallery','CHEF SELECTION','assets/img/banner/2025-09-13/d4.png','#',1,0,340,277),(17,7,'Our Gallery','CHEF SELECTION','assets/img/banner/2025-09-13/d5.png','#',1,0,340,277),(20,10,'contact us','contact','assets/img/banner/2026-02-14/.jpeg','#',1,0,475,633),(27,8,'Offer','item offer','assets/img/banner/2026-02-07/O1.png','https://maria-skitchen.com/',1,0,250,533),(28,9,'Right Banner','Right Banner','assets/img/banner/2026-02-07/R1.png','https://maria-skitchen.com/',1,0,250,533),(29,3,'Discover','OUR STORY','assets/img/banner/2026-02-07/C1.png','https://maria-skitchen.com/',1,0,263,332),(30,3,'Discover','OUR STORY','assets/img/banner/2026-02-07/i.jpg','https://maria-skitchen.com/',1,0,263,332);
/*!40000 ALTER TABLE `tbl_slider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_slider_type`
--

DROP TABLE IF EXISTS `tbl_slider_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_slider_type` (
  `stype_id` int NOT NULL AUTO_INCREMENT,
  `STypeName` varchar(255) DEFAULT NULL,
  `delation_status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`stype_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_slider_type`
--

LOCK TABLES `tbl_slider_type` WRITE;
/*!40000 ALTER TABLE `tbl_slider_type` DISABLE KEYS */;
INSERT INTO `tbl_slider_type` VALUES (1,'Home Top Slider',0),(2,'Home our story',0),(3,'Home our menu',0),(4,'Menu Page right Banner',0),(5,'Classic theme Home story',0),(6,'Classic theme Home reservation',0),(7,'Classic theme Home gallery',0),(8,'Menu Page Offer Banner Right',0),(9,'Cart Page Offer Banner Right',0),(10,'Contact Us',0);
/*!40000 ALTER TABLE `tbl_slider_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_sociallink`
--

DROP TABLE IF EXISTS `tbl_sociallink`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_sociallink` (
  `sid` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `socialurl` text,
  `icon` varchar(100) NOT NULL,
  `status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`sid`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_sociallink`
--

LOCK TABLES `tbl_sociallink` WRITE;
/*!40000 ALTER TABLE `tbl_sociallink` DISABLE KEYS */;
INSERT INTO `tbl_sociallink` VALUES (1,'Facebook','https://www.facebook.com/share/1KEf49Tgqk/','fab fa-facebook',1),(2,'Whatsapp','https://wa.me/message/PABTU6JRAWOCG1','fab fa-whatsapp',1),(10,'Instagram','https://www.instagram.com/mariaskitchenksa?igsh=MjgwcjlyemV5Nnoy','fab fa-instagram',1),(11,'Snapchat','https://www.snapchat.com/add/mariaskitchenks?share_id=nsbgXGitNlU&locale=en-US','fab fa-snapchat-ghost',1),(12,'X','https://x.com/maria_skitchen','fab fa-twitter',1);
/*!40000 ALTER TABLE `tbl_sociallink` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_soundsetting`
--

DROP TABLE IF EXISTS `tbl_soundsetting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_soundsetting` (
  `soundid` int NOT NULL AUTO_INCREMENT,
  `nofitysound` text,
  `addtocartsound` text,
  PRIMARY KEY (`soundid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_soundsetting`
--

LOCK TABLES `tbl_soundsetting` WRITE;
/*!40000 ALTER TABLE `tbl_soundsetting` DISABLE KEYS */;
INSERT INTO `tbl_soundsetting` VALUES (1,'assets/2026-02-07/u.mp3','h');
/*!40000 ALTER TABLE `tbl_soundsetting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_state`
--

DROP TABLE IF EXISTS `tbl_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_state` (
  `stateid` int NOT NULL AUTO_INCREMENT,
  `countryid` int NOT NULL,
  `statename` varchar(100) NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`stateid`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_state`
--

LOCK TABLES `tbl_state` WRITE;
/*!40000 ALTER TABLE `tbl_state` DISABLE KEYS */;
INSERT INTO `tbl_state` VALUES (32,6,'Madina ',1),(33,6,'Jeddah',1),(34,6,'Riyadh',1),(35,6,'Makka ',1);
/*!40000 ALTER TABLE `tbl_state` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_tablefloor`
--

DROP TABLE IF EXISTS `tbl_tablefloor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_tablefloor` (
  `tbfloorid` int NOT NULL AUTO_INCREMENT,
  `floorName` varchar(100) NOT NULL,
  PRIMARY KEY (`tbfloorid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_tablefloor`
--

LOCK TABLES `tbl_tablefloor` WRITE;
/*!40000 ALTER TABLE `tbl_tablefloor` DISABLE KEYS */;
INSERT INTO `tbl_tablefloor` VALUES (1,'First Floor'),(2,'VIP Floor'),(3,'Second Floor');
/*!40000 ALTER TABLE `tbl_tablefloor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_thirdparty_customer`
--

DROP TABLE IF EXISTS `tbl_thirdparty_customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_thirdparty_customer` (
  `companyId` int NOT NULL AUTO_INCREMENT,
  `company_name` varchar(150) NOT NULL,
  `address` text,
  `commision` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`companyId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_thirdparty_customer`
--

LOCK TABLES `tbl_thirdparty_customer` WRITE;
/*!40000 ALTER TABLE `tbl_thirdparty_customer` DISABLE KEYS */;
INSERT INTO `tbl_thirdparty_customer` VALUES (1,'Hunger Station ','Madina ',5.00),(2,'Keeta','Madina ',5.00),(3,'Noon Food','Madina ',5.00),(4,'Ninja ','Madina ',5.00),(5,'Cream Food Delivery ','Madina ',5.00);
/*!40000 ALTER TABLE `tbl_thirdparty_customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_token`
--

DROP TABLE IF EXISTS `tbl_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_token` (
  `tokenid` int NOT NULL AUTO_INCREMENT,
  `tokencode` varchar(50) NOT NULL,
  `tokenrate` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tokenstartdate` date NOT NULL,
  `tokenendate` date NOT NULL,
  `tokenstatus` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`tokenid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_token`
--

LOCK TABLES `tbl_token` WRITE;
/*!40000 ALTER TABLE `tbl_token` DISABLE KEYS */;
INSERT INTO `tbl_token` VALUES (1,'Maria',10.00,'2026-08-28','2026-03-18',2);
/*!40000 ALTER TABLE `tbl_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_updateitems`
--

DROP TABLE IF EXISTS `tbl_updateitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_updateitems` (
  `updateid` int NOT NULL AUTO_INCREMENT,
  `ordid` int NOT NULL,
  `menuid` int NOT NULL,
  `qty` decimal(10,3) NOT NULL DEFAULT '0.000',
  `adonsqty` varchar(50) DEFAULT NULL,
  `addonsid` varchar(50) DEFAULT NULL,
  `varientid` int NOT NULL,
  `addonsuid` int DEFAULT NULL,
  `isupdate` varchar(5) DEFAULT NULL,
  `insertdate` date DEFAULT '0000-00-00',
  PRIMARY KEY (`updateid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_updateitems`
--

LOCK TABLES `tbl_updateitems` WRITE;
/*!40000 ALTER TABLE `tbl_updateitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_updateitems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_version_checker`
--

DROP TABLE IF EXISTS `tbl_version_checker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_version_checker` (
  `vid` int NOT NULL AUTO_INCREMENT,
  `version` varchar(10) DEFAULT NULL,
  `disable` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`vid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_version_checker`
--

LOCK TABLES `tbl_version_checker` WRITE;
/*!40000 ALTER TABLE `tbl_version_checker` DISABLE KEYS */;
INSERT INTO `tbl_version_checker` VALUES (1,'2.8',0);
/*!40000 ALTER TABLE `tbl_version_checker` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_waiterappcart`
--

DROP TABLE IF EXISTS `tbl_waiterappcart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_waiterappcart` (
  `weaterappid` int NOT NULL AUTO_INCREMENT,
  `waiterid` int NOT NULL,
  `alladdOnsName` varchar(255) DEFAULT NULL,
  `total_addonsprice` decimal(10,2) DEFAULT '0.00',
  `totaladdons` int DEFAULT NULL,
  `addons_name` varchar(255) DEFAULT NULL,
  `addons_id` int DEFAULT NULL,
  `addons_price` double(10,2) DEFAULT '0.00',
  `addonsQty` int DEFAULT NULL,
  `component` varchar(255) DEFAULT NULL,
  `destcription` text,
  `itemnotes` varchar(255) DEFAULT NULL,
  `offerIsavailable` int DEFAULT '0',
  `offerstartdate` date DEFAULT '0000-00-00',
  `OffersRate` int DEFAULT NULL,
  `offerendate` date DEFAULT '0000-00-00',
  `price` decimal(10,2) DEFAULT '0.00',
  `ProductsID` int NOT NULL,
  `ProductImage` varchar(255) NOT NULL,
  `ProductName` varchar(255) NOT NULL,
  `productvat` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `variantName` varchar(255) NOT NULL,
  `variantid` int NOT NULL,
  `orderid` int DEFAULT NULL,
  PRIMARY KEY (`weaterappid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_waiterappcart`
--

LOCK TABLES `tbl_waiterappcart` WRITE;
/*!40000 ALTER TABLE `tbl_waiterappcart` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_waiterappcart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_widget`
--

DROP TABLE IF EXISTS `tbl_widget`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_widget` (
  `widgetid` int NOT NULL AUTO_INCREMENT,
  `widget_name` varchar(100) NOT NULL,
  `widget_title` varchar(150) DEFAULT NULL,
  `widget_desc` text,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`widgetid`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_widget`
--

LOCK TABLES `tbl_widget` WRITE;
/*!40000 ALTER TABLE `tbl_widget` DISABLE KEYS */;
INSERT INTO `tbl_widget` VALUES (1,'Footer left','','<p><a href=\"mailto:admin@maria-skitchen.com\">admin@maria-skitchen.com</a></p>\r\n<p>+966 555080341</p>',1),(2,'footermiddle','Available On','<p><strong>Monday - Wednesday</strong>Ã‚Â 3:30 PM - 4:30 AM</p>\r\n<p><strong>Thursday - Friday</strong>Ã‚Â 3:30 PM - 4:30 AM</p>\r\n<p><strong>Saturday</strong>Ã‚Â 3:30 PM - 4:30 AM</p>\r\n<p><strong>Sunday</strong>Ã‚Â 3:30 PM - 4:30 AM</p>',1),(3,'Footer right','Contact Us','<p><a href=\"mailto:admin@maria-skitchen.com\">admin@maria-skitchen.com</a></p>\r\n<p>+966 555080341</p>\r\n<p> </p>\r\n<div id=\"gtx-trans\"> </div>',1),(4,'Our Store','Our Store','<address><a href=\"mailto:admin@maria-skitchen.com\">admin@maria-skitchen.com</a></address><address>+966 555080341</address>',1),(6,'Reservation','BOOK YOUR TABLE','<p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.</p>',1),(7,'Our Menu text','Our Menu ','<p>Maria-skitchen is a cozy spot serving freshly brewed coffee, delightful desserts, and a warm ambiance to make every sip and bite memorable.</p>',1),(8,'Specials','FOOD MENU','<p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The</p>',1),(9,'story text','OUR STORY','<p>Maria-skitchen.com is a cozy spot serving freshly brewed coffee, delightful desserts, and a warm ambiance to make every sip and bite memorable.</p>',1),(10,'Professional','OUR EXPERT CHEFS','',1),(11,'Need Help Booking?','Need Help Booking?','<p class=\"mb-2\">Just call our customer services at any time, we are waiting 24 hours to recieve your calls.</p>\r\n<p>+966 555080341</p>',1),(12,'Privacy','Privacy Policy','<h1 data-start=\"120\" data-end=\"138\">Privacy Policy</h1>\r\n<p data-start=\"139\" data-end=\"174\"><strong data-start=\"139\" data-end=\"158\">Effective Date:</strong> January 01, 2026</p>\r\n<p data-start=\"176\" data-end=\"411\">Maria\'s kitchen (“we,” “our,” or “us”) values the trust of our customers. This Privacy Policy explains how we collect, use, disclose, and protect your information when you visit our café, website, or interact with us through our services.</p>\r\n<h2 data-start=\"413\" data-end=\"443\">1. Information We Collect</h2>\r\n<p data-start=\"444\" data-end=\"496\">We may collect the following types of information:</p>\r\n<ul data-start=\"497\" data-end=\"781\">\r\n<li data-start=\"497\" data-end=\"639\">\r\n<p data-start=\"499\" data-end=\"639\"><strong data-start=\"499\" data-end=\"524\">Personal Information:</strong> Name, email address, phone number, payment details, or delivery address when you make a purchase or reservation.</p>\r\n</li>\r\n<li data-start=\"640\" data-end=\"781\">\r\n<p data-start=\"642\" data-end=\"781\"><strong data-start=\"642\" data-end=\"671\">Non-Personal Information:</strong> Browser type, device information, cookies, and usage data when you visit our website or social media pages.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"783\" data-end=\"818\">2. How We Use Your Information</h2>\r\n<p data-start=\"819\" data-end=\"859\">We use the information we collect for:</p>\r\n<ul data-start=\"860\" data-end=\"1050\">\r\n<li data-start=\"860\" data-end=\"894\">\r\n<p data-start=\"862\" data-end=\"894\">Processing orders and payments</p>\r\n</li>\r\n<li data-start=\"895\" data-end=\"934\">\r\n<p data-start=\"897\" data-end=\"934\">Improving our products and services</p>\r\n</li>\r\n<li data-start=\"935\" data-end=\"1007\">\r\n<p data-start=\"937\" data-end=\"1007\">Sending promotional offers, updates, or newsletters (if you consent)</p>\r\n</li>\r\n<li data-start=\"1008\" data-end=\"1050\">\r\n<p data-start=\"1010\" data-end=\"1050\">Ensuring security and preventing fraud</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"1052\" data-end=\"1082\">3. Sharing of Information</h2>\r\n<p data-start=\"1083\" data-end=\"1189\">We do not sell or rent your personal information to third parties. However, we may share your data with:</p>\r\n<ul data-start=\"1190\" data-end=\"1348\">\r\n<li data-start=\"1190\" data-end=\"1265\">\r\n<p data-start=\"1192\" data-end=\"1265\"><strong data-start=\"1192\" data-end=\"1214\">Service Providers:</strong> For payment processing, delivery, or IT support.</p>\r\n</li>\r\n<li data-start=\"1266\" data-end=\"1348\">\r\n<p data-start=\"1268\" data-end=\"1348\"><strong data-start=\"1268\" data-end=\"1291\">Legal Requirements:</strong> If required by law, regulation, or government request.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"1350\" data-end=\"1371\">4. Data Security</h2>\r\n<p data-start=\"1372\" data-end=\"1587\">We take reasonable security measures to protect your information against unauthorized access, alteration, disclosure, or destruction. However, no system is 100% secure, and we cannot guarantee absolute protection.</p>\r\n<h2 data-start=\"1589\" data-end=\"1628\">5. Cookies & Tracking Technologies</h2>\r\n<p data-start=\"1629\" data-end=\"1793\">Our website may use cookies to improve user experience, analyze traffic, and personalize content. You can manage cookie preferences through your browser settings.</p>\r\n<h2 data-start=\"1795\" data-end=\"1814\">6. Your Rights</h2>\r\n<p data-start=\"1815\" data-end=\"1839\">You have the right to:</p>\r\n<ul data-start=\"1840\" data-end=\"2001\">\r\n<li data-start=\"1840\" data-end=\"1895\">\r\n<p data-start=\"1842\" data-end=\"1895\">Access, update, or delete your personal information</p>\r\n</li>\r\n<li data-start=\"1896\" data-end=\"1947\">\r\n<p data-start=\"1898\" data-end=\"1947\">Opt out of receiving promotional communications</p>\r\n</li>\r\n<li data-start=\"1948\" data-end=\"2001\">\r\n<p data-start=\"1950\" data-end=\"2001\">Request clarification about how your data is used</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"2003\" data-end=\"2029\">7. Children’s Privacy</h2>\r\n<p data-start=\"2030\" data-end=\"2156\">Our services are not directed to individuals under the age of 13, and we do not knowingly collect information from children.</p>\r\n<h2 data-start=\"2158\" data-end=\"2196\">8. Changes to This Privacy Policy</h2>\r\n<p data-start=\"2197\" data-end=\"2324\">We may update this Privacy Policy from time to time. Any changes will be posted on this page with the updated effective date.</p>\r\n<h2 data-start=\"2326\" data-end=\"2344\">9. Contact Us</h2>\r\n<p data-start=\"2345\" data-end=\"2429\">If you have questions or concerns about this Privacy Policy, please contact us at:</p>\r\n<p data-start=\"2431\" data-end=\"2510\"><strong data-start=\"2431\" data-end=\"2445\">Maria\'s Kitchen</strong><br data-start=\"2445\" data-end=\"2448\"> Email: sales@maria-skitchen.com<br data-start=\"2477\" data-end=\"2480\"> Phone: +966 58 240 5045</p>',1),(13,'termscondition','Terms of Use','<h1 data-start=\"121\" data-end=\"143\">Terms & Conditions</h1>\r\n<p data-start=\"144\" data-end=\"179\"><strong data-start=\"144\" data-end=\"163\">Effective Date:</strong> January 01, 2026</p>\r\n<p data-start=\"181\" data-end=\"370\">Welcome to M<strong>aria\'s Kitchen</strong>. By accessing or using our services—whether at our café, website, or delivery platform—you agree to be bound by these Terms & Conditions. Please read them carefully.</p>\r\n<h2 data-start=\"372\" data-end=\"387\">1. General</h2>\r\n<ul data-start=\"388\" data-end=\"585\">\r\n<li data-start=\"388\" data-end=\"471\">\r\n<p data-start=\"390\" data-end=\"471\">These Terms apply to all customers, visitors, and users of M<strong>aria\'s Kitchen</strong> services.</p>\r\n</li>\r\n<li data-start=\"472\" data-end=\"585\">\r\n<p data-start=\"474\" data-end=\"585\">By placing an order, making a reservation, or accessing our website, you confirm that you accept these Terms.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"587\" data-end=\"614\">2. Products & Services</h2>\r\n<ul data-start=\"615\" data-end=\"906\">\r\n<li data-start=\"615\" data-end=\"703\">\r\n<p data-start=\"617\" data-end=\"703\">All menu items, prices, and availability are subject to change without prior notice.</p>\r\n</li>\r\n<li data-start=\"704\" data-end=\"798\">\r\n<p data-start=\"706\" data-end=\"798\">We strive to ensure accurate descriptions of our products, but minor variations may occur.</p>\r\n</li>\r\n<li data-start=\"799\" data-end=\"906\">\r\n<p data-start=\"801\" data-end=\"906\">Food allergies and dietary concerns are the responsibility of the customer to disclose before purchase.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"908\" data-end=\"933\">3. Orders & Payments</h2>\r\n<ul data-start=\"934\" data-end=\"1159\">\r\n<li data-start=\"934\" data-end=\"1017\">\r\n<p data-start=\"936\" data-end=\"1017\">Orders must be paid in full at the time of purchase, either in-store or online.</p>\r\n</li>\r\n<li data-start=\"1018\" data-end=\"1093\">\r\n<p data-start=\"1020\" data-end=\"1093\">We accept cash, credit/debit cards, and other approved payment methods.</p>\r\n</li>\r\n<li data-start=\"1094\" data-end=\"1159\">\r\n<p data-start=\"1096\" data-end=\"1159\">In case of payment failure, your order will not be processed.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"1161\" data-end=\"1192\">4. Refunds & Cancellations</h2>\r\n<ul data-start=\"1193\" data-end=\"1492\">\r\n<li data-start=\"1193\" data-end=\"1308\">\r\n<p data-start=\"1195\" data-end=\"1308\">Refunds or replacements are only provided if the product is defective, incorrect, or not delivered as promised.</p>\r\n</li>\r\n<li data-start=\"1309\" data-end=\"1414\">\r\n<p data-start=\"1311\" data-end=\"1414\">Cancellations for pre-orders or reservations must be made within [insert time frame, e.g., 24 hours].</p>\r\n</li>\r\n<li data-start=\"1415\" data-end=\"1492\">\r\n<p data-start=\"1417\" data-end=\"1492\">We reserve the right to refuse refunds for a change of mind after purchase.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"1494\" data-end=\"1519\">5. Delivery & Pickup</h2>\r\n<ul data-start=\"1520\" data-end=\"1757\">\r\n<li data-start=\"1520\" data-end=\"1618\">\r\n<p data-start=\"1522\" data-end=\"1618\">Delivery times are estimates and may vary due to traffic, weather, or other unforeseen events.</p>\r\n</li>\r\n<li data-start=\"1619\" data-end=\"1757\">\r\n<p data-start=\"1621\" data-end=\"1757\">Customers must provide accurate delivery information. We are not responsible for delays or failed deliveries due to incorrect details.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"1759\" data-end=\"1792\">6. Customer Responsibilities</h2>\r\n<ul data-start=\"1793\" data-end=\"1940\">\r\n<li data-start=\"1793\" data-end=\"1854\">\r\n<p data-start=\"1795\" data-end=\"1854\">Customers must use our services for lawful purposes only.</p>\r\n</li>\r\n<li data-start=\"1855\" data-end=\"1940\">\r\n<p data-start=\"1857\" data-end=\"1940\">Any abusive, fraudulent, or disruptive behavior will result in denial of service.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"1942\" data-end=\"1971\">7. Intellectual Property</h2>\r\n<ul data-start=\"1972\" data-end=\"2174\">\r\n<li data-start=\"1972\" data-end=\"2092\">\r\n<p data-start=\"1974\" data-end=\"2092\">All logos, branding, menu designs, and content on our website and social media pages are the property of Maria\'s Kitchen.</p>\r\n</li>\r\n<li data-start=\"2093\" data-end=\"2174\">\r\n<p data-start=\"2095\" data-end=\"2174\">Unauthorized use, reproduction, or distribution of our content is prohibited.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"2176\" data-end=\"2207\">8. Limitation of Liability</h2>\r\n<ul data-start=\"2208\" data-end=\"2445\">\r\n<li data-start=\"2208\" data-end=\"2347\">\r\n<p data-start=\"2210\" data-end=\"2347\">Maria\'s Kitchen will not be held liable for indirect, incidental, or consequential damages arising from the use of our products or services.</p>\r\n</li>\r\n<li data-start=\"2348\" data-end=\"2445\">\r\n<p data-start=\"2350\" data-end=\"2445\">Our maximum liability will not exceed the amount paid for the product or service in question.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"2447\" data-end=\"2471\">9. Changes to Terms</h2>\r\n<ul data-start=\"2472\" data-end=\"2627\">\r\n<li data-start=\"2472\" data-end=\"2627\">\r\n<p data-start=\"2474\" data-end=\"2627\">Maria\'s Kitchen reserves the right to update or modify these Terms at any time. Updated terms will be posted on our website, effective the revised date.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"2629\" data-end=\"2657\">10. Contact Information</h2>\r\n<p data-start=\"2658\" data-end=\"2731\">For questions regarding these Terms & Conditions, please get in touch with us at:</p>\r\n<p data-start=\"2733\" data-end=\"2812\">M<strong>aria\'s Kitchen</strong><br data-start=\"2747\" data-end=\"2750\"> Email: sales@maria-skitchen.com<br data-start=\"2779\" data-end=\"2782\"> Phone: +966 555080341</p>',1),(14,'map','Google Map','',1),(15,'carousal1','carousal','<p>show</p>',1),(16,'TASTY MENU TODAY','CHEF SELECTION','',1),(17,' HISTORY','OUR AWESOME CAFE','<p class=\"mb-4\">M<strong>aria\'s Kitchen</strong> began with a passion for food and beverages, creating a cozy space for people to connect and unwind. From a small start, it has grown into a welcoming hub where every cup and treat is crafted with care, turning simple moments into warm memories.</p>\r\n<p><a class=\"simple_btn\" href=\"#\">Our Story</a></p>',1),(21,'Our Gallery','Restaurant Photo Gallery','',1),(22,'subfooter','','',1),(23,'Get In Touch','contact','<p>Reach out to Maria\'s Kitchen anytime—questions, feedback, or a friendly hello. We’re always here, just like your favorite restaurants.</p>',1),(24,'Refund Policies','Refund Policies','<h1 data-start=\"83\" data-end=\"100\">Refund Policy</h1>\r\n<p data-start=\"101\" data-end=\"136\"><strong data-start=\"101\" data-end=\"120\">Effective Date:</strong> January 01, 2026</p>\r\n<p data-start=\"138\" data-end=\"284\">At M<strong>aria\'s Kitchen</strong>, customer satisfaction is our priority. If you are not fully satisfied with your order, please review our refund guidelines below:</p>\r\n<h2 data-start=\"286\" data-end=\"316\">1. Eligibility for Refund</h2>\r\n<ul data-start=\"317\" data-end=\"560\">\r\n<li data-start=\"317\" data-end=\"386\">\r\n<p data-start=\"319\" data-end=\"386\">Refunds are available for incorrect, damaged, or defective items.</p>\r\n</li>\r\n<li data-start=\"387\" data-end=\"479\">\r\n<p data-start=\"389\" data-end=\"479\">To request a refund, you must provide proof of purchase (receipt or order confirmation).</p>\r\n</li>\r\n<li data-start=\"480\" data-end=\"560\">\r\n<p data-start=\"482\" data-end=\"560\">Requests must be made within <strong data-start=\"511\" data-end=\"545\">[X hours/days, e.g., 24 hours]</strong> of purchase.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"562\" data-end=\"590\">2. Non-Refundable Items</h2>\r\n<ul data-start=\"591\" data-end=\"714\">\r\n<li data-start=\"591\" data-end=\"644\">\r\n<p data-start=\"593\" data-end=\"644\">Consumed or partially consumed food and beverages</p>\r\n</li>\r\n<li data-start=\"645\" data-end=\"678\">\r\n<p data-start=\"647\" data-end=\"678\">Change of mind after purchase</p>\r\n</li>\r\n<li data-start=\"679\" data-end=\"714\">\r\n<p data-start=\"681\" data-end=\"714\">Discounted or promotional items</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"716\" data-end=\"738\">3. Refund Process</h2>\r\n<ul data-start=\"739\" data-end=\"985\">\r\n<li data-start=\"739\" data-end=\"815\">\r\n<p data-start=\"741\" data-end=\"815\">Approved refunds will be processed using the original method of payment.</p>\r\n</li>\r\n<li data-start=\"816\" data-end=\"902\">\r\n<p data-start=\"818\" data-end=\"902\">Refunds may take <strong data-start=\"835\" data-end=\"872\">[X business days, e.g., 3–5 days]</strong> to reflect in your account.</p>\r\n</li>\r\n<li data-start=\"903\" data-end=\"985\">\r\n<p data-start=\"905\" data-end=\"985\">In some cases, we may offer store credit or a replacement instead of a refund.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"987\" data-end=\"1008\">4. Cancellations</h2>\r\n<ul data-start=\"1009\" data-end=\"1164\">\r\n<li data-start=\"1009\" data-end=\"1111\">\r\n<p data-start=\"1011\" data-end=\"1111\">Pre-orders or reservations can be canceled within <strong data-start=\"1061\" data-end=\"1090\">[X hours, e.g., 12 hours]</strong> for a full refund.</p>\r\n</li>\r\n<li data-start=\"1112\" data-end=\"1164\">\r\n<p data-start=\"1114\" data-end=\"1164\">Late cancellations may not qualify for a refund.</p>\r\n</li>\r\n</ul>\r\n<h2 data-start=\"1166\" data-end=\"1184\">5. Contact Us</h2>\r\n<p data-start=\"1185\" data-end=\"1224\">For refund inquiries, please contact:</p>\r\n<p data-start=\"1226\" data-end=\"1305\">M<strong>aria\'s Kitchen</strong><br data-start=\"1240\" data-end=\"1243\"> Email: sales@maria-skitchen.com<br data-start=\"1272\" data-end=\"1275\"> Phone: +966 58 240 5045</p>',1);
/*!40000 ALTER TABLE `tbl_widget` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblreservation`
--

DROP TABLE IF EXISTS `tblreservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblreservation` (
  `reserveid` int NOT NULL AUTO_INCREMENT,
  `cid` int NOT NULL,
  `tableid` int NOT NULL,
  `person_capicity` int NOT NULL,
  `formtime` time NOT NULL,
  `totime` time NOT NULL,
  `reserveday` date NOT NULL,
  `customer_notes` text,
  `status` int NOT NULL COMMENT '1=free,2=booked',
  `notif` int NOT NULL DEFAULT '0' COMMENT '0=unseen,1=seen',
  PRIMARY KEY (`reserveid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblreservation`
--

LOCK TABLES `tblreservation` WRITE;
/*!40000 ALTER TABLE `tblreservation` DISABLE KEYS */;
/*!40000 ALTER TABLE `tblreservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblserver`
--

DROP TABLE IF EXISTS `tblserver`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblserver` (
  `serverid` int NOT NULL AUTO_INCREMENT,
  `localhost_url` varchar(255) NOT NULL,
  `online_url` varchar(255) NOT NULL,
  PRIMARY KEY (`serverid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblserver`
--

LOCK TABLES `tblserver` WRITE;
/*!40000 ALTER TABLE `tblserver` DISABLE KEYS */;
INSERT INTO `tblserver` VALUES (1,'https://maria-skitchen.com','https://maria-skitchen.com');
/*!40000 ALTER TABLE `tblserver` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `themes`
--

DROP TABLE IF EXISTS `themes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `themes` (
  `themeid` int NOT NULL AUTO_INCREMENT,
  `themename` varchar(100) NOT NULL,
  `theme_thumb` varchar(255) DEFAULT NULL,
  `status` int NOT NULL COMMENT '0=inactive,1=active',
  `activedate` date DEFAULT NULL,
  PRIMARY KEY (`themeid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `themes`
--

LOCK TABLES `themes` WRITE;
/*!40000 ALTER TABLE `themes` DISABLE KEYS */;
INSERT INTO `themes` VALUES (1,'defaults',NULL,0,'2020-11-19'),(3,'classic',NULL,1,NULL);
/*!40000 ALTER TABLE `themes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `top_menu`
--

DROP TABLE IF EXISTS `top_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `top_menu` (
  `menuid` int NOT NULL AUTO_INCREMENT,
  `menu_name` varchar(50) NOT NULL,
  `menu_slug` varchar(70) NOT NULL,
  `parentid` int NOT NULL,
  `entrydate` date NOT NULL,
  `isactive` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`menuid`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `top_menu`
--

LOCK TABLES `top_menu` WRITE;
/*!40000 ALTER TABLE `top_menu` DISABLE KEYS */;
INSERT INTO `top_menu` VALUES (1,'Home','home',0,'2021-09-19',1),(2,'Reservation','reservation',0,'2019-02-20',1),(3,'Menu','menu',0,'2021-10-18',1),(4,'About Us','about',0,'2019-11-25',1),(5,'Contact Us','contact',0,'2019-01-26',1),(6,'Pages','pages',0,'2019-11-28',1),(7,'Cart','cart',6,'2019-01-26',1),(8,'Details','details',7,'2020-01-15',1),(9,'Logout','hungry/logout',6,'2026-02-02',0),(10,'My Profile','myprofile',0,'2019-10-16',1);
/*!40000 ALTER TABLE `top_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unit_of_measurement`
--

DROP TABLE IF EXISTS `unit_of_measurement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unit_of_measurement` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uom_name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `uom_short_code` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unit_of_measurement`
--

LOCK TABLES `unit_of_measurement` WRITE;
/*!40000 ALTER TABLE `unit_of_measurement` DISABLE KEYS */;
INSERT INTO `unit_of_measurement` VALUES (1,'Kilogram','kg.',1),(2,'Liter','ltr.',1),(3,'Gram','grm.',1),(4,'tonne','tn.',1),(5,'milligram','mg.',1),(6,'carat','carat',1),(7,'Per Pieces','pcs',1),(8,'Per Cup','cup',1),(9,'Pound','pnd.',1),(10,'tablespoon','tspoon',1),(11,'Milliliter','ML',1);
/*!40000 ALTER TABLE `unit_of_measurement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usedcoupon`
--

DROP TABLE IF EXISTS `usedcoupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usedcoupon` (
  `cusedid` int NOT NULL AUTO_INCREMENT,
  `orderid` int NOT NULL,
  `couponcode` varchar(100) NOT NULL,
  `couponrate` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`cusedid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usedcoupon`
--

LOCK TABLES `usedcoupon` WRITE;
/*!40000 ALTER TABLE `usedcoupon` DISABLE KEYS */;
/*!40000 ALTER TABLE `usedcoupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(50) DEFAULT NULL,
  `lastname` varchar(50) DEFAULT NULL,
  `about` text,
  `waiter_kitchenToken` text,
  `email` varchar(100) NOT NULL,
  `password` varchar(32) NOT NULL,
  `password_reset_token` varchar(20) DEFAULT NULL,
  `image` varchar(100) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `last_logout` datetime DEFAULT NULL,
  `ip_address` varchar(14) DEFAULT NULL,
  `counter` int DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `is_admin` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Maria','Kitchen','','','sales@maria-skitchen.com','827ccb0eea8a706c4c34a16891f84e7b','','./assets/img/user/Logo.png','2026-02-26 15:00:35','2026-02-17 16:52:03','51.39.243.60',NULL,1,1),(3,'Main','Kitchen','',NULL,'kitchen@maria-skitchen.com','827ccb0eea8a706c4c34a16891f84e7b',NULL,'./assets/img/user/mariaskitchen1.png','2026-01-07 17:10:00','2026-01-07 17:10:10','103.99.176.73',NULL,1,0),(4,'maria\'s','kitchen juices','',NULL,'mariaskitchenksa@gmail.com','4badaee57fed5610012a296273158f5f',NULL,'./assets/img/user/fishnugg1mmmm.jpg',NULL,NULL,NULL,1,1,0);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `variant`
--

DROP TABLE IF EXISTS `variant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `variant` (
  `variantid` int NOT NULL AUTO_INCREMENT,
  `menuid` int NOT NULL,
  `variantName` varchar(120) NOT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`variantid`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `variant`
--

LOCK TABLES `variant` WRITE;
/*!40000 ALTER TABLE `variant` DISABLE KEYS */;
INSERT INTO `variant` VALUES (9,99,'Plain, with Egg عادي مع بيض',4.00),(10,100,'Plain, with Egg طعمية مع البيض',6.00),(11,101,'Regular عادي',8.00),(12,102,'Regular عادي',15.00),(13,103,'Regular عادي',4.00),(14,104,'Regular عادي',4.00),(15,105,'Regular عادي',3.00),(16,106,'Regular عادي',4.00),(17,107,'Regular عادي',8.00),(18,108,'Regular عادي',12.00),(19,109,'Regular عادي',4.00),(20,110,'Large كبير',10.00),(21,110,'Medium وسط',8.00),(22,111,'Large كبير',12.00),(23,111,'Medium وسط',10.00),(24,112,'Large كبير',10.00),(25,112,'Medium وسط',8.00),(26,113,'Large كبير',10.00),(27,113,'Medium وسط',8.00),(28,114,'Large كبير',10.00),(29,114,'Medium وسط',8.00),(30,115,'Large كبير',10.00),(31,115,'Medium وسط',8.00),(32,116,'Large كبير',10.00),(33,116,'Medium وسط',8.00),(34,117,'Large كبير',10.00),(35,117,'Medium وسط',8.00),(37,118,'Large كبير',10.00),(38,118,'Medium وسط',8.00),(40,119,'Large كبير',10.00),(41,120,'Regular 2 pieces عادي 2 قطع',10.00),(44,122,'Small صغير',20.00),(51,126,'Roll Meal وجبة رول',18.00),(52,127,'With Fries and Drink (10 pieces)',25.00),(53,127,'Plain10 Pieces عادي 10 قطع',20.00),(54,128,'4 Pieces with fries and cold drinks',14.00),(55,129,'Roll Meal وجبة رول',22.00),(56,130,'With Fries and Drink ',16.00),(58,131,'Spicy Fried Chicken Burger Meal',18.00),(59,121,'Small صغير',15.00),(60,121,'Medium وسط',25.00),(61,121,'Large كبير',30.00),(62,122,'Medium وسط',30.00),(63,122,'Large كبير',35.00),(64,120,'Spicy 2 pieces حراق 2 قطع',10.00),(65,120,' Regular 4 Pieces عادي 4 قطع',19.00),(66,120,'Spicy 4 pieces حراق 4 قطع',19.00),(67,132,'Plain 8 Pieces عادي 8 قطع',15.00),(68,133,'7 Pieces قطع 7',20.00),(71,134,'Includes Fries and Drink',15.00),(72,136,'4 Pieces with Fries & Salad and Kinza',25.00),(73,127,'10 Pieces with Fries & Salad',25.00),(74,128,'4 Pieces Plain عادي 4 قطع',10.00),(75,128,'With Fries and Cold Drinks (7 Pieces)',20.00),(76,135,'With Fries and Drink ',20.00),(77,137,'Single Sandwich',15.00),(78,138,'Single Sandwich',12.00),(79,139,'Chicken (With Fries & Drink)',12.00),(80,148,'7Up 245 ml',2.00),(83,150,'Large With Cheese  كبيرمع جبنة',20.00),(84,150,'Large Without Cheese كبير بدون جبنة',18.00),(85,150,'Medium with cheese وسط مع جبنة',18.00),(86,150,'medium without cheese وسط بدون جبنة',16.00),(87,150,'Small With Cheese صغير مع جبنة',14.00),(88,150,'Small Without Cheese صغير بدون جبنة',12.00),(89,151,'Small Without Cheese صغير بدون جبنة',27.00),(90,151,'Small With Cheese صغير مع جبنة',30.00),(91,151,'Large Without Cheese كبير بدون جبنة',45.00),(92,151,'Large With Cheese  كبيرمع جبنة',50.00),(93,120,'Reguler 8 pieces عادي 8 قطع',38.00),(94,120,'Spicy 8 pieces حراق 8 قطع',38.00),(95,111,'Small صغير',6.00),(96,110,'Small صغير',6.00),(97,112,'Small صغير',6.00),(98,113,'Small صغير',6.00),(99,114,'Small صغير',6.00),(100,115,'Small صغير',6.00),(101,116,'Small صغير',6.00),(102,117,'Small صغير',6.00),(103,118,'Small صغير',6.00),(104,119,'Small صغير',6.00),(105,139,'Beef Burger (With Fries & Drink)',15.00),(106,148,'Pepsi 245 ml',2.00),(107,148,'Mirinda Citrus 245 ml',2.00),(108,148,'Mirinda Orange 245 ml',2.00),(109,148,'Pepsi Diat 320 ml',2.00),(110,148,'Mountain Dew 245 ml',2.00),(111,153,'Kinza Cola 250 ml',1.50),(112,153,'Kinza Orange 250 ml',1.50),(113,153,'Kinza Citrus 250 ml',1.50),(114,153,'Kinza Diat 250 ml',1.50),(115,144,'Small صغير',5.00),(116,144,'Medium وسط',8.00),(117,144,'Large كبير',12.00),(118,145,'Small صغير',8.00),(119,145,'Large كبير',12.00),(120,152,'Small صغير',15.00),(121,152,'Medium وسط',20.00),(122,152,'Large كبير',25.00),(123,154,'Small صغير',6.00),(124,154,'Medium وسط',8.00),(125,154,'Large كبير',10.00),(126,155,'Small صغير',6.00),(127,155,'Medium وسط',8.00),(128,155,'Large كبير',10.00),(129,128,'Regular 7 عادي',15.00),(130,156,'Regular عادي',16.00),(131,156,'With Drinks  مع مشروب',18.00),(132,101,'Spicy حراق',8.00),(133,132,'Spicy 8 pieces حراق 8 قطع',15.00),(134,157,' Liter 1لتر ',20.00),(135,157,'Liter 1.5 لتر',25.00),(136,158,'Medium وسط',8.00),(137,158,'Large كبير',10.00),(138,159,'Medium وسط',8.00),(139,159,'Large كبير',10.00),(140,160,'Small صغير',15.00),(141,160,'Medium وسط',25.00),(142,160,'Large كبير',30.00),(143,119,'Medium وسط',8.00),(144,161,'Regular عادي',12.00),(145,162,'600 ml 1SR أبو ريال',1.00),(146,162,'330 ml 0.50 SR أبو نص ريال',0.50);
/*!40000 ALTER TABLE `variant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weekly_holiday`
--

DROP TABLE IF EXISTS `weekly_holiday`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `weekly_holiday` (
  `wk_id` int NOT NULL AUTO_INCREMENT,
  `dayname` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`wk_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weekly_holiday`
--

LOCK TABLES `weekly_holiday` WRITE;
/*!40000 ALTER TABLE `weekly_holiday` DISABLE KEYS */;
INSERT INTO `weekly_holiday` VALUES (1,'Friday,Satarday,Sunday');
/*!40000 ALTER TABLE `weekly_holiday` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-27  6:09:41
