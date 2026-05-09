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
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `order_date` datetime NOT NULL,
  `order_status` varchar(30) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `shipping_address` varchar(255) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `fk_orders_users` (`user_id`),
  CONSTRAINT `fk_orders_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'2025-02-01 10:30:00','Delivered',129.99,'15 Unity Road, Ikeja, Lagos','Credit Card',1),(2,'2025-02-15 14:45:00','Shipped',79.98,'15 Unity Road, Ikeja, Lagos','PayPal',1),(3,'2025-02-20 09:15:00','Processing',45.50,'15 Unity Road, Ikeja, Lagos','Credit Card',1),(4,'2025-02-02 11:20:00','Delivered',179.98,'7 Independence Avenue, Abuja','Bank Transfer',2),(5,'2025-02-18 16:30:00','Delivered',89.99,'15 Unity Road, Ikeja, Lagos','Credit Card',2),(8,'2025-02-05 09:30:00','Delivered',149.99,'89 Peace Avenue, Kano','Bank Transfer',4),(9,'2025-02-06 15:10:00','Shipped',79.99,'23 Main Street, Lagos','Credit Card',5),(10,'2025-02-21 12:30:00','Processing',45.99,'23 Main Street, Lagos','PayPal',5),(11,'2025-02-07 08:45:00','Delivered',399.98,'12 Marina Road, Lagos','Credit Card',6),(12,'2025-02-08 17:20:00','Cancelled',99.99,'5 Church Street, Abeokuta','Bank Transfer',7),(13,'2025-02-19 11:15:00','Shipped',59.99,'5 Church Street, Abeokuta','Credit Card',7),(14,'2025-02-09 14:00:00','Delivered',599.99,'34 Garden Avenue, Enugu','Credit Card',8),(15,'2025-02-23 09:45:00','Processing',129.99,'34 Garden Avenue, Enugu','PayPal',8),(16,'2025-02-10 12:30:00','Delivered',89.99,'56 Market Road, Onitsha','Bank Transfer',9),(17,'2025-02-11 10:15:00','Shipped',79.99,'78 Peace Avenue, Port Harcourt','Cash',10),(18,'2025-02-24 15:20:00','Pending',34.99,'78 Peace Avenue, Port Harcourt','Credit Card',10),(19,'2025-02-12 16:45:00','Delivered',249.99,'15B Corporate Drive, Lagos','Credit Card',11),(20,'2025-02-13 09:00:00','Shipped',89.99,'22 Kingsway Road, Abuja','Bank Transfer',12),(21,'2025-02-14 13:30:00','Processing',159.98,'7 Queens Street, Ibadan','PayPal',13),(22,'2025-02-16 11:20:00','Delivered',77.94,'19 Palm Avenue, Lagos','Credit Card',14),(23,'2025-02-17 14:50:00','Delivered',44.97,'3 Church Street, Abeokuta','Cash',15),(24,'2025-02-18 10:15:00','Shipped',129.99,'45 Market Street, Kumasi','Mobile Money',16),(25,'2025-02-25 16:30:00','Processing',79.99,'45 Market Street, Kumasi','Credit Card',16),(26,'2025-02-19 09:45:00','Delivered',299.99,'8 Broad Street, Lagos','Bank Transfer',17),(27,'2025-02-20 14:20:00','Shipped',189.99,'12 Airport Road, Abuja','PayPal',18),(28,'2025-02-21 11:30:00','Delivered',59.99,'33 Ekiti Street, Lagos','Cash',19),(29,'2025-02-22 15:45:00','Processing',349.99,'27 Calabar Road, Port Harcourt','Credit Card',20),(30,'2025-02-23 10:00:00','Shipped',129.99,'15 Independence Avenue, Accra','Mobile Money',21),(31,'2025-02-24 13:15:00','Delivered',79.99,'42 Liberty Road, Ibadan','Bank Transfer',22),(32,'2025-02-25 09:30:00','Processing',249.99,'7 Unity Road, Enugu','Credit Card',23),(33,'2025-03-01 11:45:00','Pending',89.99,'7 Unity Road, Enugu','PayPal',23),(34,'2025-02-26 14:50:00','Shipped',159.99,'23 Peace Avenue, Owerri','Cash',24),(35,'2025-02-27 16:20:00','Delivered',79.99,'56 Market Road, Kano','Bank Transfer',25),(36,'2025-02-28 10:10:00','Processing',129.99,'34 Garden Street, Lagos','Credit Card',26),(37,'2025-03-01 12:30:00','Shipped',89.99,'8 Broad Street, Ibadan','PayPal',27),(38,'2025-03-02 09:45:00','Delivered',199.99,'15 Marina Road, Lagos','Mobile Money',28),(39,'2025-03-02 15:15:00','Pending',59.99,'22 Airport Road, Abuja','Cash',29),(40,'2025-03-03 11:00:00','Processing',149.99,'45 Peace Avenue, Lagos','Credit Card',30),(41,'2025-03-03 14:30:00','Shipped',79.99,'7 Unity Road, Abeokuta','Bank Transfer',31),(42,'2025-02-05 10:30:00','Delivered',179.99,'15 Unity Road, Ikeja, Lagos','Credit Card',32),(43,'2025-02-19 15:45:00','Shipped',89.99,'15 Unity Road, Ikeja, Lagos','PayPal',32),(44,'2025-02-08 13:20:00','Delivered',499.99,'7 Independence Avenue, Abuja','Bank Transfer',33),(45,'2025-02-10 09:15:00','Processing',129.99,'42 Liberty Boulevard, Ibadan','Credit Card',34),(46,'2025-02-12 16:40:00','Shipped',79.99,'89 Peace Avenue, Kano','PayPal',35),(47,'2025-02-26 11:30:00','Delivered',149.99,'89 Peace Avenue, Kano','Cash',35),(48,'2025-02-14 14:15:00','Delivered',79.99,'23 Main Street, Lagos','Credit Card',36),(49,'2025-02-17 10:45:00','Shipped',45.99,'12 Marina Road, Lagos','Bank Transfer',37),(50,'2025-02-20 13:30:00','Processing',399.98,'5 Church Street, Abeokuta','PayPal',38),(51,'2025-02-22 09:00:00','Delivered',99.99,'34 Garden Avenue, Enugu','Mobile Money',39),(52,'2025-02-24 15:20:00','Shipped',59.99,'56 Market Road, Onitsha','Cash',40),(53,'2025-02-27 12:10:00','Pending',89.99,'78 Peace Avenue, Port Harcourt','Credit Card',41),(54,'2025-03-04 10:30:00','Processing',79.99,'15 Unity Road, Ikeja, Lagos','PayPal',1),(56,'2025-03-05 09:15:00','Pending',49.99,'5 Church Street, Abeokuta','Bank Transfer',7),(57,'2025-03-05 13:30:00','Processing',199.99,'15B Corporate Drive, Lagos','Mobile Money',11),(58,'2025-03-06 11:00:00','Shipped',89.99,'45 Market Street, Kumasi','Cash',16),(59,'2025-03-06 15:45:00','Delivered',149.99,'15 Independence Avenue, Accra','Credit Card',21),(60,'2025-03-07 10:20:00','Processing',79.99,'34 Garden Street, Lagos','PayPal',26);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-09 14:40:55
