-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce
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
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'John','Doe','john.doe@email.com','hashed_password_123','2026-02-26 11:37:54','2026-02-26 11:37:54','2025-02-26 09:30:00'),(2,'Chidi','Okonkwo','chidi.okonkwo@email.com','hash_chidi_123','2026-02-26 11:42:48','2026-02-26 11:42:48','2025-02-26 08:15:00'),(4,'Femi','Adebayo','femi.adebayo@email.com','hash_femi_789','2026-02-26 11:42:48','2026-02-26 11:42:48','2025-02-24 10:45:00'),(5,'Zainab','Abubakar','zainab.abubakar@email.com','hash_zainab_321','2026-02-26 11:42:48','2026-02-26 11:42:48','2025-02-26 07:20:00'),(6,'Kenji','Tanaka','kenji.tanaka@email.com','hash_kenji_555','2026-02-26 11:42:48','2026-02-26 11:42:48','2025-02-23 15:10:00'),(7,'Amara','Okafor','john.doe.updated@email.com','hash_amara_777','2026-02-26 11:42:48','2026-03-04 15:33:03',NULL),(8,'Thabo','Mbeki','thabo.mbeki@email.com','hash_thabo_999','2026-02-26 11:42:48','2026-02-26 11:42:48','2025-02-25 17:45:00'),(9,'Mei','Wong','mei.wong@email.com','hash_mei_444','2026-02-26 11:42:48','2026-02-26 11:42:48','2025-02-26 06:30:00'),(10,'Olu','Salami','olu.salami@email.com','hash_olu_666','2026-02-26 11:42:48','2026-02-26 11:42:48',NULL),(11,'Ife','Oluwaseun','ife.oluwaseun@email.com','hash_ife_888','2026-02-26 11:42:48','2026-02-26 11:42:48','2025-02-24 19:15:00'),(12,'Fatima','Usman','fatima.usman@email.com','hash_fatima_222','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(13,'Jide','Ogunleye','jide.ogunleye@email.com','hash_jide_333','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(14,'Ngozi','Eze','ngozi.eze@email.com','hash_ngozi_444','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(15,'Musa','Bello','musa.bello@email.com','hash_musa_555','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(16,'Yaa','Asantewaa','yaa.asantewaa@email.com','hash_yaa_666','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(17,'Tunde','Bakare','tunde.bakare@email.com','hash_tunde_777','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(18,'Chioma','Okeke','chioma.okeke@email.com','hash_chioma_888','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(19,'Sefu','Okafor','sefu.okafor@email.com','hash_sefu_999','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(20,'Adaeze','Igwe','adaeze.igwe@email.com','hash_adaeze_000','2026-03-03 11:58:01','2026-03-03 11:58:01',NULL),(21,'Kwame','Nkrumah','kwame.nkrumah@email.com','hash_kwame_111','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(22,'Folake','Akinade','folake.akinade@email.com','hash_folake_222','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(23,'Emeka','Okafor','emeka.okafor@email.com','hash_emeka_333','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(24,'Nneka','Eze','nneka.eze@email.com','hash_nneka_444','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(25,'Tajudeen','Bello','tajudeen.bello@email.com','hash_tajudeen_555','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(26,'ChiChi','Okafor','chichi.okafor@email.com','hash_chichi_666','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(27,'Bayo','Adeleke','bayo.adeleke@email.com','hash_bayo_777','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(28,'Kemi','Adesina','kemi.adesina@email.com','hash_kemi_888','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(29,'Obinna','Okeke','obinna.okeke@email.com','hash_obinna_999','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(30,'Simi','Oluwaseun','simi.oluwaseun@email.com','hash_simi_101','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(31,'Tunde','Olawale','tunde.olawale@email.com','hash_tunde_202','2026-03-03 12:01:46','2026-03-03 12:01:46',NULL),(32,'Chidi','Okonkwo','chidi.okonkwo2@email.com','hash_chidi_456','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-26 09:30:00'),(33,'Chidi','Okonkwo','chidi.okonkwo3@email.com','hash_chidi_789','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-26 10:45:00'),(34,'Amina','Mohammed','amina.mohammed2@email.com','hash_amina_789','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-25 15:20:00'),(35,'Amina','Mohammed','amina.mohammed3@email.com','hash_amina_999','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-26 08:30:00'),(36,'Femi','Adebayo','femi.adebayo2@email.com','hash_femi_123','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-24 13:15:00'),(37,'Femi','Adebayo','femi.adebayo3@email.com','hash_femi_456','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-25 09:00:00'),(38,'Zainab','Abubakar','zainab.abubakar2@email.com','hash_zainab_654','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-26 12:45:00'),(39,'Kenji','Tanaka','kenji.tanaka2@email.com','hash_kenji_777','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-24 18:30:00'),(40,'Amara','Okafor','amara.okafor2@email.com','hash_amara_222','2026-02-26 12:09:00','2026-02-26 12:09:00',NULL),(41,'Amara','Okafor','amara.okafor3@email.com','hash_amara_333','2026-02-26 12:09:00','2026-02-26 12:09:00','2025-02-26 07:15:00');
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

-- Dump completed on 2026-05-09 14:40:54
