-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: techspace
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
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `hire_date` date NOT NULL,
  `job_title` varchar(100) DEFAULT NULL,
  `salary` decimal(10,2) NOT NULL,
  `department_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `email` (`email`),
  KEY `department_id` (`department_id`),
  KEY `branch_id` (`branch_id`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`),
  CONSTRAINT `employee_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branch` (`branch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'Adam','Stone','adam@techspace.com','08023456731','2023-01-01','Software Engineer',75000.00,1,'2026-03-05 13:43:46',1),(2,'Bella','White','bella@techspace.com','08023456732','2023-01-03','HR Officer',54000.00,2,'2026-03-05 13:43:46',2),(3,'Chris','Evans','chris@techspace.com','08023456733','2023-01-05','Data Analyst',70000.00,3,'2026-03-05 13:43:46',3),(4,'Diana','Ross','diana@techspace.com','08023456734','2023-01-07','Frontend Developer',72000.00,1,'2026-03-05 13:43:46',1),(5,'Ethan','Hill','ethan@techspace.com','08023456735','2023-01-09','Backend Developer',77000.00,4,'2026-03-05 13:43:46',1),(6,'Faith','Green','faith@techspace.com','08023456736','2023-01-11','Accountant',66000.00,3,'2026-03-05 13:43:46',3),(7,'George','Brown','george@techspace.com','08023456737','2023-01-13','QA Engineer',65000.00,1,'2026-03-05 13:43:46',1),(8,'Hannah','Clark','hannah@techspace.com','08023456738','2023-01-15','HR Manager',68000.00,2,'2026-03-05 13:43:46',2),(9,'Ian','Lewis','ian@techspace.com','08023456739','2023-01-17','System Admin',69000.00,1,'2026-03-05 13:43:46',1),(10,'Jane','Adams','jane@techspace.com','08023456740','2023-01-19','UI Designer',62000.00,4,'2026-03-05 13:43:46',1),(11,'Kevin','Scott','kevin@techspace.com','08023456741','2023-01-21','DevOps Engineer',81000.00,1,'2026-03-05 13:43:46',1),(12,'Laura','Hall','laura@techspace.com','08023456742','2023-01-23','Recruiter',56000.00,2,'2026-03-05 13:43:46',2),(13,'Martin','Young','martin@techspace.com','08023456743','2023-01-25','Finance Analyst',67000.00,3,'2026-03-05 13:43:46',3),(14,'Nina','King','nina@techspace.com','08023456744','2023-01-27','Security Engineer',74000.00,1,'2026-03-05 13:43:46',1),(15,'Oscar','Wright','oscar@techspace.com','08023456745','2023-01-29','Database Admin',85000.00,4,'2026-03-05 13:43:46',NULL),(16,'Paula','Lopez','paula@techspace.com','08023456746','2023-02-01','Payroll Officer',60000.00,3,'2026-03-05 13:43:46',3),(17,'Quinn','Hill','quinn@techspace.com','08023456747','2023-02-03','Network Engineer',72000.00,1,'2026-03-05 13:43:46',1),(18,'Rachel','Baker','rachel@techspace.com','08023456748','2023-02-05','HR Specialist',61000.00,2,'2026-03-05 13:43:46',2),(19,'Samuel','Cruz','samuel@techspace.com','08023456749','2023-02-07','Data Scientist',82000.00,3,'2026-03-05 13:43:46',3),(20,'Tina','Perry','tina@techspace.com','08023456750','2023-02-09','UX Designer',64000.00,1,'2026-03-05 13:43:46',1),(21,'Uche','Okoro','uche@techspace.com','08023456751','2023-02-11','Mobile Developer',76000.00,4,'2026-03-05 13:43:46',2),(22,'Victor','James','victor@techspace.com','08023456752','2023-02-13','Cloud Engineer',83000.00,4,'2026-03-05 13:43:46',1),(23,'Wendy','Cole','wendy@techspace.com','08023456753','2023-02-15','Finance Manager',92000.00,3,'2026-03-05 13:43:46',3),(24,'Xavier','Ward','xavier@techspace.com','08023456754','2023-02-17','Product Manager',88000.00,1,'2026-03-05 13:43:46',1),(25,'Yvonne','Reed','yvonne@techspace.com','08023456755','2023-02-19','HR Assistant',52000.00,2,'2026-03-05 13:43:46',2),(26,'Zack','Cooper','zack@techspace.com','08023456756','2023-02-21','IT Support',58000.00,1,'2026-03-05 13:43:46',1),(27,'Brian','Morgan','brian@techspace.com','08023456757','2023-02-23','Data Engineer',79000.00,3,'2026-03-05 13:43:46',3),(28,'Clara','Peterson','clara@techspace.com','08023456758','2023-02-25','Business Analyst',71000.00,3,'2026-03-05 13:43:46',3),(29,'Dennis','Howard','dennis@techspace.com','08023456759','2023-02-27','System Analyst',73000.00,1,'2026-03-05 13:43:46',1),(30,'Ella','Gray','ella@techspace.com','08023456760','2023-03-01','HR Coordinator',55000.00,2,'2026-03-05 13:43:46',2),(31,'John','Smith','john@techspace.com','08023456701','2023-01-10','Software Engineer',75000.00,1,'2026-03-05 13:38:46',1),(32,'Mary','Brown','mary@techspace.com','08023456702','2023-02-14','HR Manager',65000.00,2,'2026-03-05 13:38:46',2),(33,'Daniel','Adams','daniel@techspace.com','08023456703','2023-03-05','Data Analyst',70000.00,3,'2026-03-05 13:38:46',3),(34,'Sarah','Johnson','sarah@techspace.com','08023456704','2023-01-20','UI Designer',62000.00,1,'2026-03-05 13:38:46',1),(35,'Michael','Lee','michael@techspace.com','08023456705','2022-11-12','IT Manager',90000.00,1,'2026-03-05 13:38:46',1),(36,'Grace','Wilson','grace@techspace.com','08023456706','2023-04-02','Accountant',68000.00,3,'2026-03-05 13:38:46',3),(37,'David','Clark','david@techspace.com','08023456707','2023-05-01','Backend Developer',77000.00,1,'2026-03-05 13:38:46',1),(38,'Linda','Walker','linda@techspace.com','08023456708','2023-02-18','HR Officer',54000.00,2,'2026-03-05 13:38:46',2),(39,'James','Hall','james@techspace.com','08023456709','2023-06-11','Data Scientist',82000.00,3,'2026-03-05 13:38:46',3),(40,'Patricia','Allen','patricia@techspace.com','08023456710','2023-03-22','Frontend Developer',73000.00,1,'2026-03-05 13:38:46',1),(41,'Robert','Young','robert@techspace.com','08023456711','2023-04-15','System Admin',69000.00,1,'2026-03-05 13:38:46',1),(42,'Jennifer','King','jennifer@techspace.com','08023456712','2023-05-17','Recruiter',56000.00,2,'2026-03-05 13:38:46',2),(43,'William','Scott','william@techspace.com','08023456713','2023-01-30','DevOps Engineer',81000.00,1,'2026-03-05 13:38:46',1),(44,'Elizabeth','Green','elizabeth@techspace.com','08023456714','2023-02-25','Finance Analyst',67000.00,3,'2026-03-05 13:38:46',3),(45,'Joseph','Baker','joseph@techspace.com','08023456715','2023-06-01','Security Engineer',74000.00,1,'2026-03-05 13:38:46',1),(46,'Susan','Nelson','susan@techspace.com','08023456716','2023-01-12','Payroll Officer',60000.00,3,'2026-03-05 13:38:46',3),(47,'Thomas','Carter','thomas@techspace.com','08023456717','2023-02-07','QA Engineer',66000.00,1,'2026-03-05 13:38:46',1),(48,'Jessica','Mitchell','jessica@techspace.com','08023456718','2023-03-10','Product Manager',88000.00,1,'2026-03-05 13:38:46',1),(49,'Charles','Perez','charles@techspace.com','08023456719','2023-04-19','Data Engineer',79000.00,3,'2026-03-05 13:38:46',3),(50,'Karen','Roberts','karen@techspace.com','08023456720','2023-05-13','HR Assistant',52000.00,2,'2026-03-05 13:38:46',2),(51,'Matthew','Turner','matthew@techspace.com','08023456721','2023-06-09','Cloud Engineer',83000.00,1,'2026-03-05 13:38:46',1),(52,'Nancy','Phillips','nancy@techspace.com','08023456722','2023-02-16','Finance Manager',92000.00,3,'2026-03-05 13:38:46',3),(53,'Anthony','Campbell','anthony@techspace.com','08023456723','2023-03-27','Mobile Developer',76000.00,1,'2026-03-05 13:38:46',1),(54,'Lisa','Parker','lisa@techspace.com','08023456724','2023-01-29','HR Coordinator',55000.00,2,'2026-03-05 13:38:46',2),(55,'Mark','Evans','mark@techspace.com','08023456725','2023-04-06','Database Admin',85000.00,1,'2026-03-05 13:38:46',1),(56,'Sandra','Edwards','sandra@techspace.com','08023456726','2023-05-30','Accountant',69000.00,3,'2026-03-05 13:38:46',3),(57,'Steven','Collins','steven@techspace.com','08023456727','2023-02-21','Network Engineer',72000.00,1,'2026-03-05 13:38:46',1),(58,'Donna','Stewart','donna@techspace.com','08023456728','2023-03-18','HR Specialist',61000.00,2,'2026-03-05 13:38:46',2),(59,'Andrew','Sanchez','andrew@techspace.com','08023456729','2023-06-03','Data Analyst',70000.00,3,'2026-03-05 13:38:46',3),(60,'Michelle','Morris','michelle@techspace.com','08023456730','2023-04-11','UX Designer',64000.00,1,'2026-03-05 13:38:46',1);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-09 14:40:56
