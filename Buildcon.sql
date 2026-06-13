-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: buildcon_erp
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin_users`
--

DROP TABLE IF EXISTS `admin_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_cp8822350s9vtyww7xdbgeuvu` (`email`),
  UNIQUE KEY `UK_3fgxk4ewgaxgtgvqwb1jjudj6` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_users`
--

LOCK TABLES `admin_users` WRITE;
/*!40000 ALTER TABLE `admin_users` DISABLE KEYS */;
INSERT INTO `admin_users` VALUES (1,'zenelaitinfotech@gmail.com','admin','$2a$10$DGVbDUCFiFquf.dWgqVzNuFmfC4HMHOwbDi.WjZ.wFidXARQlK38K','ROLE_ADMIN');
/*!40000 ALTER TABLE `admin_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `business_directors`
--

DROP TABLE IF EXISTS `business_directors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `business_directors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_e1ofctdg657ahmb2gnvdp24of` (`email`),
  UNIQUE KEY `UK_igpp0riqilwra67ahnajm0pkr` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `business_directors`
--

LOCK TABLES `business_directors` WRITE;
/*!40000 ALTER TABLE `business_directors` DISABLE KEYS */;
/*!40000 ALTER TABLE `business_directors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chairmen`
--

DROP TABLE IF EXISTS `chairmen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chairmen` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chairman_role` varchar(50) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_dxlbjt5uqvueudn5iok06v3b5` (`email`),
  UNIQUE KEY `UK_exv07xc4e4gtixnahwgdnaf41` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chairmen`
--

LOCK TABLES `chairmen` WRITE;
/*!40000 ALTER TABLE `chairmen` DISABLE KEYS */;
INSERT INTO `chairmen` VALUES (1,'ROLE_CHAIRMAN','zenelait@buildcon.com','zenelait','$2a$10$CFqDPJAUi..0oqaAS6388.5MyTHYD5y8Gsp352Wb.9MN6OcjH4R5.',4),(2,'ROLE_CHAIRMAN','anu@gmail.com','anu','$2a$10$BHJIhrS9wqJndiO2aIjyCudIwi8AHzGafkKMdwQX1d4y/4gzFVW.O',5),(3,'ROLE_CHAIRMAN','rahul@gmail.com','rahul','$2a$10$CFqDPJAUi..0oqaAS6388.5MyTHYD5y8Gsp352Wb.9MN6OcjH4R5.',6);
/*!40000 ALTER TABLE `chairmen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `construction_managers`
--

DROP TABLE IF EXISTS `construction_managers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `construction_managers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_rluwmkivrwq35g7vxc4ayipff` (`email`),
  UNIQUE KEY `UK_ixej3jbi4yyrf7jp9uijy411x` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `construction_managers`
--

LOCK TABLES `construction_managers` WRITE;
/*!40000 ALTER TABLE `construction_managers` DISABLE KEYS */;
/*!40000 ALTER TABLE `construction_managers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cube_test_logs`
--

DROP TABLE IF EXISTS `cube_test_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cube_test_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `strength_28_days` double DEFAULT NULL,
  `strength_7_days` double DEFAULT NULL,
  `grade` varchar(20) DEFAULT NULL,
  `logged_by` varchar(50) DEFAULT NULL,
  `project_id` bigint NOT NULL,
  `sample_date` date DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cube_test_logs`
--

LOCK TABLES `cube_test_logs` WRITE;
/*!40000 ALTER TABLE `cube_test_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `cube_test_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `digital_marketing_executives`
--

DROP TABLE IF EXISTS `digital_marketing_executives`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `digital_marketing_executives` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_2ln46xuu6kdipotd4rphpv8sd` (`email`),
  UNIQUE KEY `UK_l0tp1ok997el4xl81b1pscwtg` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digital_marketing_executives`
--

LOCK TABLES `digital_marketing_executives` WRITE;
/*!40000 ALTER TABLE `digital_marketing_executives` DISABLE KEYS */;
/*!40000 ALTER TABLE `digital_marketing_executives` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `digital_marketing_tls`
--

DROP TABLE IF EXISTS `digital_marketing_tls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `digital_marketing_tls` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_13t162l800b93p1gc49ljxwxm` (`email`),
  UNIQUE KEY `UK_3wh7tx44ixpbuf7dq17605wdr` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `digital_marketing_tls`
--

LOCK TABLES `digital_marketing_tls` WRITE;
/*!40000 ALTER TABLE `digital_marketing_tls` DISABLE KEYS */;
/*!40000 ALTER TABLE `digital_marketing_tls` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `directors`
--

DROP TABLE IF EXISTS `directors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `directors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `director_role` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_9h7s4exxfod5gi12xluhnvh` (`email`),
  UNIQUE KEY `UK_auyyj0ununshnuc6bpupnaons` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `directors`
--

LOCK TABLES `directors` WRITE;
/*!40000 ALTER TABLE `directors` DISABLE KEYS */;
/*!40000 ALTER TABLE `directors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `finance_accounts`
--

DROP TABLE IF EXISTS `finance_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `finance_accounts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_lr2x5u6s11sc5qsb5oy8u6d4w` (`email`),
  UNIQUE KEY `UK_h26oqly7xjek4v47n70mh9mr7` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `finance_accounts`
--

LOCK TABLES `finance_accounts` WRITE;
/*!40000 ALTER TABLE `finance_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `finance_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `finance_directors`
--

DROP TABLE IF EXISTS `finance_directors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `finance_directors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_6cctv67u05meewa1cig4w0fnl` (`email`),
  UNIQUE KEY `UK_kosujao7h7qbam05vswqdoko` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `finance_directors`
--

LOCK TABLES `finance_directors` WRITE;
/*!40000 ALTER TABLE `finance_directors` DISABLE KEYS */;
/*!40000 ALTER TABLE `finance_directors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hr_managers`
--

DROP TABLE IF EXISTS `hr_managers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hr_managers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_svgb495kgnrarexga8am264lw` (`email`),
  UNIQUE KEY `UK_1988qhl5oc5gh1tbuomj60618` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hr_managers`
--

LOCK TABLES `hr_managers` WRITE;
/*!40000 ALTER TABLE `hr_managers` DISABLE KEYS */;
INSERT INTO `hr_managers` VALUES (4,'doe@gmail.com','doe','$2a$10$irX0OMVwaG/33JIDHrKSAODxdn1rMsA9L.acBcycYmLXLWdQiBjzC','ROLE_HR_MANAGER',4);
/*!40000 ALTER TABLE `hr_managers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_items`
--

DROP TABLE IF EXISTS `inventory_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `last_updated` date DEFAULT NULL,
  `low_stock_threshold` double DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `project_id` bigint DEFAULT NULL,
  `quantity` double DEFAULT NULL,
  `unit` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_items`
--

LOCK TABLES `inventory_items` WRITE;
/*!40000 ALTER TABLE `inventory_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `managing_directors`
--

DROP TABLE IF EXISTS `managing_directors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `managing_directors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_i4jv8m17kcmeacquoup01ctv2` (`email`),
  UNIQUE KEY `UK_o8r1wr4i8tk50lme2rb9d2u9b` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `managing_directors`
--

LOCK TABLES `managing_directors` WRITE;
/*!40000 ALTER TABLE `managing_directors` DISABLE KEYS */;
/*!40000 ALTER TABLE `managing_directors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marketing_managers`
--

DROP TABLE IF EXISTS `marketing_managers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marketing_managers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_su493sa4sdhqqquflfe1yh7fh` (`email`),
  UNIQUE KEY `UK_8ve3xe28971ymh0p5st8p9emx` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marketing_managers`
--

LOCK TABLES `marketing_managers` WRITE;
/*!40000 ALTER TABLE `marketing_managers` DISABLE KEYS */;
/*!40000 ALTER TABLE `marketing_managers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organizations`
--

DROP TABLE IF EXISTS `organizations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organizations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `domain` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `subscription_tier` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_p9pbw3flq9hkay8hdx3ypsldy` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organizations`
--

LOCK TABLES `organizations` WRITE;
/*!40000 ALTER TABLE `organizations` DISABLE KEYS */;
INSERT INTO `organizations` VALUES (4,'Chennai, India','buildcon.com','info@buildcon.com','BuildWell Constructions Ltd','+91 99999 88888','Active','Enterprise'),(5,'chennai','anubuilding@gmail.com','anu@gmail.com','Anu constructions','9874239874','Active','Growth'),(6,'chennai','atilier@gmail.com','rahul@gmail.com','rahul Atilier','9874322423','Active','Premium');
/*!40000 ALTER TABLE `organizations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `procurement_managers`
--

DROP TABLE IF EXISTS `procurement_managers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `procurement_managers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_cup1lbcc1ip258tx68y2dki94` (`email`),
  UNIQUE KEY `UK_pq5vm27fq821s3j9g73j1euoj` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `procurement_managers`
--

LOCK TABLES `procurement_managers` WRITE;
/*!40000 ALTER TABLE `procurement_managers` DISABLE KEYS */;
/*!40000 ALTER TABLE `procurement_managers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `progress_claims`
--

DROP TABLE IF EXISTS `progress_claims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progress_claims` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount_requested` double NOT NULL,
  `approved_date` date DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `payment_reference` varchar(100) DEFAULT NULL,
  `project_id` bigint NOT NULL,
  `status` varchar(30) DEFAULT NULL,
  `subcontractor_id` bigint NOT NULL,
  `submitted_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `progress_claims`
--

LOCK TABLES `progress_claims` WRITE;
/*!40000 ALTER TABLE `progress_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `progress_claims` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_directors`
--

DROP TABLE IF EXISTS `project_directors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_directors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_cbktipvl2p2vcbw89r79cigwt` (`email`),
  UNIQUE KEY `UK_djifusa1yqx3j94c7i2l51uco` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_directors`
--

LOCK TABLES `project_directors` WRITE;
/*!40000 ALTER TABLE `project_directors` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_directors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_managers`
--

DROP TABLE IF EXISTS `project_managers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_managers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_c2hwf3l3m2vf37vt5s5db2tq7` (`email`),
  UNIQUE KEY `UK_avm73ma29qx7a3i9f31mm9nf5` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_managers`
--

LOCK TABLES `project_managers` WRITE;
/*!40000 ALTER TABLE `project_managers` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_managers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projects` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `budget` double DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `organization_id` bigint DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quantity_surveyors`
--

DROP TABLE IF EXISTS `quantity_surveyors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quantity_surveyors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_6n3haefjwdido3bxduitvobmr` (`email`),
  UNIQUE KEY `UK_i1ui2mpwbq0ygbaljkiwipnvl` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quantity_surveyors`
--

LOCK TABLES `quantity_surveyors` WRITE;
/*!40000 ALTER TABLE `quantity_surveyors` DISABLE KEYS */;
/*!40000 ALTER TABLE `quantity_surveyors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` enum('ROLE_ADMIN','ROLE_SUPER_ADMIN','ROLE_USER','ROLE_CHAIRMAN','ROLE_MD','ROLE_PROJECT_DIRECTOR','ROLE_BUSINESS_DIRECTOR','ROLE_FINANCE_DIRECTOR','ROLE_CONSTRUCTION_MANAGER','ROLE_PROJECT_MANAGER','ROLE_QUANTITY_SURVEYOR','ROLE_PROCUREMENT_MANAGER','ROLE_FINANCE_ACCOUNTS','ROLE_SITE_MANAGEMENT','ROLE_WORKFORCE_MANAGER','ROLE_SUBCONTRACTOR','ROLE_SENIOR_SITE_ENGINEER','ROLE_DIGITAL_MARKETING_TL','ROLE_DIGITAL_MARKETING_EXECUTIVE','ROLE_SALES_EXECUTIVE','ROLE_MARKETING_MANAGER','ROLE_HR_MANAGER') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_ofx66keruapi6vyqpv6f2or37` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ROLE_ADMIN'),(2,'ROLE_SUPER_ADMIN'),(3,'ROLE_USER'),(4,'ROLE_CHAIRMAN'),(5,'ROLE_MD'),(6,'ROLE_PROJECT_DIRECTOR'),(7,'ROLE_BUSINESS_DIRECTOR'),(8,'ROLE_FINANCE_DIRECTOR'),(9,'ROLE_CONSTRUCTION_MANAGER'),(10,'ROLE_PROJECT_MANAGER'),(11,'ROLE_QUANTITY_SURVEYOR'),(12,'ROLE_PROCUREMENT_MANAGER'),(13,'ROLE_FINANCE_ACCOUNTS'),(14,'ROLE_SITE_MANAGEMENT'),(15,'ROLE_WORKFORCE_MANAGER'),(16,'ROLE_SUBCONTRACTOR'),(17,'ROLE_SENIOR_SITE_ENGINEER'),(18,'ROLE_DIGITAL_MARKETING_TL'),(19,'ROLE_DIGITAL_MARKETING_EXECUTIVE'),(20,'ROLE_SALES_EXECUTIVE'),(21,'ROLE_MARKETING_MANAGER'),(22,'ROLE_HR_MANAGER');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_executives`
--

DROP TABLE IF EXISTS `sales_executives`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_executives` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_sxe4icedel4b17d703nnwn77f` (`email`),
  UNIQUE KEY `UK_4plkw1u7wtlcengaexsyn6pv0` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_executives`
--

LOCK TABLES `sales_executives` WRITE;
/*!40000 ALTER TABLE `sales_executives` DISABLE KEYS */;
/*!40000 ALTER TABLE `sales_executives` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `senior_site_engineers`
--

DROP TABLE IF EXISTS `senior_site_engineers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `senior_site_engineers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_smhhqeyerhapu0i8ju5pf6lyn` (`email`),
  UNIQUE KEY `UK_gfkrrq80t0ja9wp11sxveu5vf` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `senior_site_engineers`
--

LOCK TABLES `senior_site_engineers` WRITE;
/*!40000 ALTER TABLE `senior_site_engineers` DISABLE KEYS */;
/*!40000 ALTER TABLE `senior_site_engineers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `site_managements`
--

DROP TABLE IF EXISTS `site_managements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_managements` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_bljfinlhl9ym54mrk8i900c0a` (`email`),
  UNIQUE KEY `UK_b9n1qwcxtptt2cnv6dlgk75gd` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_managements`
--

LOCK TABLES `site_managements` WRITE;
/*!40000 ALTER TABLE `site_managements` DISABLE KEYS */;
/*!40000 ALTER TABLE `site_managements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staffs`
--

DROP TABLE IF EXISTS `staffs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staffs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `staff_role` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_ikcos5mg2rbdhyg1v5dbyu5is` (`email`),
  UNIQUE KEY `UK_qg61c9nc6gdr0nvteu2bl9o7o` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staffs`
--

LOCK TABLES `staffs` WRITE;
/*!40000 ALTER TABLE `staffs` DISABLE KEYS */;
/*!40000 ALTER TABLE `staffs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcontractors`
--

DROP TABLE IF EXISTS `subcontractors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subcontractors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_451y3u2aryro5hdcp23g1ntqk` (`email`),
  UNIQUE KEY `UK_moktv09y9pudhus1nodtiqfoy` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcontractors`
--

LOCK TABLES `subcontractors` WRITE;
/*!40000 ALTER TABLE `subcontractors` DISABLE KEYS */;
/*!40000 ALTER TABLE `subcontractors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `role_id` int NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `FKhfh9dx7w3ubf1co1vdev94g3f` (`user_id`),
  CONSTRAINT `FKh8ciramu9cc9q3qcqiv4ue8a6` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `password` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKr43af9ap4edm43mmtq01oddj6` (`username`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workforce_managers`
--

DROP TABLE IF EXISTS `workforce_managers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workforce_managers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(120) NOT NULL,
  `role_name` varchar(255) DEFAULT NULL,
  `organization_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_rtn46npwp1nromhi855ub1hsa` (`email`),
  UNIQUE KEY `UK_5yjfqqhfa9ttfdv5y1d353viu` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workforce_managers`
--

LOCK TABLES `workforce_managers` WRITE;
/*!40000 ALTER TABLE `workforce_managers` DISABLE KEYS */;
/*!40000 ALTER TABLE `workforce_managers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-13 13:23:28
