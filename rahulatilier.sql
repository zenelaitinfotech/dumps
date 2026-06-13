-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: atelier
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
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_messages` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `status` enum('NEW','READ','REPLIED') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
INSERT INTO `contact_messages` VALUES (1,'2026-03-09 11:30:50.608114','sathiyaseelan1603@gmail.com','call me to discuss about the bussiness','sathiyaseelan','91 8056989375','NEW'),(2,'2026-03-09 11:32:03.928982','sathiyaseelan1603@gmail.com','call me to discuss about the bussiness','sathiyaseelan','91 8056989375','NEW'),(3,'2026-03-09 11:37:44.087681','sathiyaseelan1603@gmail.com','hii contact me','sathiyaseelan','91 8056989375','NEW'),(4,'2026-03-09 11:42:02.908870','sathiyaseelan1603@gmail.com','hii contact me','sathiyaseelan','91 8056989375','READ'),(5,'2026-03-09 11:47:28.736650','sathiyaseelan1603@gmail.com','hii contact me','sathiyaseelan','91 8056989375','NEW');
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portfolio`
--

DROP TABLE IF EXISTS `portfolio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portfolio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `description` text,
  `image_url` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portfolio`
--

LOCK TABLES `portfolio` WRITE;
/*!40000 ALTER TABLE `portfolio` DISABLE KEYS */;
INSERT INTO `portfolio` VALUES (3,'Residential','2026-03-10 12:18:23.000000','A sprawling modern estate designed for luxury living with open plan spaces.','/uploads/portfolio-1.jpg','Coimbatore, Tamil Nadu','Modern Estate'),(4,'Residential','2026-03-10 12:18:23.000000','A hillside home blending natural materials with modern design sensibilities.','https://jooinn.com/images/building-107.jpg','Ooty, Tamil Nadu','Hillside Residence'),(5,'Commercial','2026-03-10 12:18:23.000000','A landmark corporate tower with innovative facade design and smart office spaces.','https://tse4.mm.bing.net/th/id/OIP.NDjVtGgnn9TYScslRIG4CgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3','Bangalore, Karnataka','Corporate Tower'),(6,'Commercial','2026-03-10 12:18:23.000000','A dynamic tech office space designed to inspire creativity and collaboration.','https://toppng.com/uploads/preview/real-building-11563136473f0lk60c0rx.png','Mumbai, Maharashtra','Tech Hub Office'),(7,'Commercial','2026-03-10 12:18:23.000000','A premium business center with flexible workspaces and state-of-the-art facilities.','https://img.freepik.com/premium-psd/3d-real-estate-building-modern-luxury-house-minimal-without-backgorund-transparent-image_725102-5595.jpg?w=740','Chennai, Tamil Nadu','Business Center'),(8,'Interiors','2026-03-10 12:18:23.000000','An opulent penthouse interior featuring bespoke furniture and curated art pieces.','https://tse2.mm.bing.net/th/id/OIP.hrl0yR8vMq1i9JTVab17YQHaHa?w=626&h=626&rs=1&pid=ImgDetMain&o=7&rm=3','Delhi, NCR','Luxury Penthouse'),(9,'Interiors','2026-03-10 12:18:23.000000','A sleek modern apartment interior with clean lines and a neutral palette.','https://tse2.mm.bing.net/th/id/OIP.kCGiy5U5ze8MpMajrQJsPAHaHa?w=626&h=626&rs=1&pid=ImgDetMain&o=7&rm=3','Pune, Maharashtra','Modern Apartment'),(10,'Interiors','2026-03-10 12:18:23.000000','An industrial-style loft transformed into a refined contemporary living space.','https://img.freepik.com/premium-psd/tall-office-building-realistic-image-isolated-transparent-background_1301680-42.jpg','Hyderabad, Telangana','Contemporary Loft'),(11,'Hospitality','2026-03-10 12:18:23.000000','A boutique hotel design blending coastal aesthetics with luxury hospitality.','https://tse3.mm.bing.net/th/id/OIP.EUvLbvQ8lA9rPcSohmS8KAHaHa?w=996&h=996&rs=1&pid=ImgDetMain&o=7&rm=3','Goa, India','Boutique Hotel'),(12,'Hospitality','2026-03-10 12:18:23.000000','A serene luxury resort designed to harmonize with the surrounding natural landscape.','https://img.freepik.com/premium-psd/3d-render-office-building-isolated-transparent-background_1195761-41615.jpg?w=996','Kerala, India','Luxury Resort'),(13,'Hospitality','2026-03-10 12:18:23.000000','A heritage property restored and redesigned to celebrate Rajasthani architecture.','https://tse4.mm.bing.net/th/id/OIP.32z7iK4aPYWDSh82iASrqQHaHa?w=2000&h=2000&rs=1&pid=ImgDetMain&o=7&rm=3','Jaipur, Rajasthan','Heritage Hotel');
/*!40000 ALTER TABLE `portfolio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `processes`
--

DROP TABLE IF EXISTS `processes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `processes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `description` text,
  `icon` varchar(255) DEFAULT NULL,
  `step_number` int NOT NULL,
  `title` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `processes`
--

LOCK TABLES `processes` WRITE;
/*!40000 ALTER TABLE `processes` DISABLE KEYS */;
INSERT INTO `processes` VALUES (3,'2026-03-10 12:19:24.000000','Our team develops initial design concepts and mood boards that capture the essence of your desired space.','✏️',1,'Concept Design'),(4,'2026-03-10 12:19:24.000000','Concepts are refined into detailed designs with 2D floor plan, 3D visualizations and material selections.','?',2,'Design Development'),(5,'2026-03-10 12:19:24.000000','Complete technical drawings and specifications are prepared for all contractors and vendors.','?',3,'Documentation'),(6,'2026-03-10 12:19:24.000000','Our team oversees the construction and installation process ensuring every detail matches the approved design.','?️',4,'Execution'),(7,'2026-03-10 12:19:24.000000','Final walkthrough, quality checks and project handover with complete documentation and after-support.','?',5,'Handover');
/*!40000 ALTER TABLE `processes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_packages`
--

DROP TABLE IF EXISTS `service_packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_packages` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `description` text,
  `features` text,
  `name` varchar(255) NOT NULL,
  `popular` bit(1) NOT NULL,
  `price` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_packages`
--

LOCK TABLES `service_packages` WRITE;
/*!40000 ALTER TABLE `service_packages` DISABLE KEYS */;
INSERT INTO `service_packages` VALUES (2,'2026-03-10 12:19:18.000000','2 BHK','Initial Consultation,Concept Design,2D Floor Plans,Material Selection,Project Timeline,2 Revision Rounds','Essential',_binary '\0','₹3L to ₹3.5L'),(3,'2026-03-10 12:19:18.000000','3 BHK','Everything in Essential,3D Visualization,Detailed Drawings,Furniture Selection,Lighting Design,On-site Supervision,5 Revision Rounds','Premium',_binary '','₹3.5L to ₹4L'),(4,'2026-03-10 12:19:18.000000','upto','Everything in Premium,Complete Execution,Landscape Design,Smart Home Integration,Custom Furniture Design,Art Curation,Unlimited Revisions,Post-Project Support','Luxury',_binary '\0',' ₹3 Crores');
/*!40000 ALTER TABLE `service_packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testimonials` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `client_name` varchar(255) NOT NULL,
  `client_role` varchar(255) DEFAULT NULL,
  `content` text NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `rating` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonials`
--

LOCK TABLES `testimonials` WRITE;
/*!40000 ALTER TABLE `testimonials` DISABLE KEYS */;
INSERT INTO `testimonials` VALUES (1,'jones','sale force','I\'m very happy to share the benefits for your company this make me for pricous environment','2026-03-10 06:35:05.206104',5),(2,'Arjun Mehta','CEO, TechVentures','Raahul and his team transformed our office into an inspiring workspace. The attention to detail and understanding of our brand identity was exceptional. Highly recommend.','2026-03-10 12:19:45.000000',5),(3,'Priya Sharma','Homeowner, Chennai','Our home renovation exceeded all expectations. The team was professional, creative and delivered on time. The 3D visualizations helped us understand exactly what to expect.','2026-03-10 12:19:45.000000',5),(4,'Vikram Nair','Director, Hospitality Group','The boutique hotel design by Raahul\'s Atelier has received rave reviews from our guests. They perfectly captured the luxury coastal vibe we were aiming for.','2026-03-10 12:19:45.000000',5);
/*!40000 ALTER TABLE `testimonials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(255) NOT NULL,
  `is_admin` bit(1) NOT NULL,
  `password` varchar(255) NOT NULL,
  `username` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`),
  UNIQUE KEY `UKr43af9ap4edm43mmtq01oddj6` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-03-10 05:15:48.632131','harish@gmail.com',_binary '\0','$2a$10$V92f4fUefFsUjYEsGfhOf.1Byo5VljqFmFHzBsdMFcZ48X8UGiQda','harish'),(2,'2026-03-10 05:47:25.088261','harishkkkannan@gmail.com',_binary '','$2a$10$jxjksaR6TbC7awTFcALK5OZTGOCFFPWW.7emML33r/Xcs7.j0osHy','magam'),(3,'2026-03-10 06:16:58.942650','sathiyaseelan1234@gmail.com',_binary '','$2a$10$qJknUcI/WwRsNS9IX1XPQeppkiR18xWBTYTSeCkQtZmzZ7uqRV5da','sathiyaseelanK'),(4,'2026-03-10 06:24:35.090971','najith@gmail.com',_binary '\0','$2a$10$.rwc.THJTO9Url7yemh1buXlZHOtZ6j4h294b.ZrHZ1vz6ou2P1fG','najith'),(5,'2026-03-30 07:00:43.747757','tamizh@gmail.com',_binary '','$2a$12$6fOOA6QXFFIdLYalYZ7z0Ox2upEQy314LsbWsgUJxH1C5qonStT1q','thamizh'),(6,'2026-03-30 07:04:19.195047','tamizhs@gmail.com',_binary '\0','$2a$12$6fOOA6QXFFIdLYalYZ7z0Ox2upEQy314LsbWsgUJxH1C5qonStT1q','thamizhs');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-29 16:20:55
