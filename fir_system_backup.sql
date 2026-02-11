-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: fir_system
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `firs`
--

DROP TABLE IF EXISTS `firs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `firs` (
  `fir_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `description` text,
  `audio_filename` varchar(255) DEFAULT NULL,
  `date_reported` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(50) DEFAULT 'Pending',
  `officer_id` int DEFAULT NULL,
  `synced` tinyint DEFAULT '0',
  PRIMARY KEY (`fir_id`),
  KEY `user_id` (`user_id`),
  KEY `officer_id` (`officer_id`),
  CONSTRAINT `firs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `firs_ibfk_2` FOREIGN KEY (`officer_id`) REFERENCES `officers` (`officer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `firs`
--

LOCK TABLES `firs` WRITE;
/*!40000 ALTER TABLE `firs` DISABLE KEYS */;
INSERT INTO `firs` VALUES (1,1,'missing daughter','i lost my daughter','recording.wav','2025-04-08 23:08:43','Pending',2,0),(2,2,'Missing daughter','Hello I am missing','recording.wav','2025-04-08 23:14:16','Pending',1,0),(3,3,'Missing Ear buds','I lost my earbuds in the toilet','recording.wav','2025-04-09 00:52:39','Pending',2,0),(4,4,'baby missing','my daughter went missing from karunya university','recording.wav','2025-04-09 00:59:02','Pending',1,0),(5,4,'baby missing','ygiugq','recording.wav','2025-04-09 01:48:04','Pending',1,0),(6,4,'baby missing','ayyo','recording.wav','2025-04-09 05:52:58','Pending',1,0),(7,5,'Murder at Hotel','I witnessed a treacherous murder in front of my hotel','recording.wav','2025-04-09 06:01:07','Pending',1,0),(8,1,'Our friend went missing from Karunya Institute of Technology and Sciences','On 09th of April 2025,Wednesday at 6:OO am, our friend Aalkha K P went missing from the EVR girls Hostel.','recording.wav','2025-04-09 07:02:26','Pending',6,0),(9,6,'Stolen watch','I lost my watch at the mall','recording.wav','2025-04-09 08:04:41','Pending',8,0),(10,6,'Stolen watch','I lost my watch at the mall',NULL,'2025-04-09 08:04:51','Pending',8,0);
/*!40000 ALTER TABLE `firs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `officers`
--

DROP TABLE IF EXISTS `officers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `officers` (
  `officer_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `badge_number` varchar(50) NOT NULL,
  `rank` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`officer_id`),
  UNIQUE KEY `badge_number` (`badge_number`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `officers`
--

LOCK TABLES `officers` WRITE;
/*!40000 ALTER TABLE `officers` DISABLE KEYS */;
INSERT INTO `officers` VALUES (1,'Officer Ravi Kumar','BN001','Inspector','ravi.k@police.in','9876543210'),(2,'Officer Meena Iyer','BN002','Sub-Inspector','meena.i@police.in','9876543211'),(3,'Officer Sunil Verma','BN003','Inspector','sunil.v@police.in','9876543212'),(4,'Officer Anjali Desai','BN004','Sub-Inspector','anjali.d@police.in','9876543213'),(5,'Officer Rajesh Singh','BN005','Head Constable','rajesh.s@police.in','9876543214'),(6,'Officer Priya Nair','BN006','Inspector','priya.n@police.in','9876543215'),(7,'Officer Akash Malhotra','BN007','Constable','akash.m@police.in','9876543216'),(8,'Officer Sneha Roy','BN008','Sub-Inspector','sneha.r@police.in','9876543217'),(9,'Officer Deepak Sharma','BN009','Inspector','deepak.s@police.in','9876543218'),(10,'Officer Kavita Joshi','BN010','Head Constable','kavita.j@police.in','9876543219');
/*!40000 ALTER TABLE `officers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Mallika','mallikaregulla@karunya.edu.in','07702822547'),(2,'Aalkhi','patient@example.com','873609092'),(3,'Grace','maria@gmail.com','7646827193'),(4,'Hima','seb@gmail.com','8921879022'),(5,'Hema','diana@gmail.com','57467465'),(6,'Amrutha','amrutha@gmail.com','673685239');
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

-- Dump completed on 2025-04-09  8:05:15
