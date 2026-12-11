-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: bank_db
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `account_number` varchar(30) NOT NULL,
  `customer_id` bigint DEFAULT NULL,
  `customer_name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `account_type` enum('SAVINGS','CURRENT') NOT NULL DEFAULT 'SAVINGS',
  `balance` decimal(15,2) NOT NULL DEFAULT '0.00',
  `status` enum('ACTIVE','INACTIVE','CLOSED') NOT NULL DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`account_number`),
  KEY `fk_accounts_customer` (`customer_id`),
  CONSTRAINT `fk_accounts_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON DELETE SET NULL,
  CONSTRAINT `chk_positive_balance` CHECK ((`balance` >= 0.00))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES ('ACC-09081C894770',14,'honey','h@gmail.com','9126163229','SAVINGS',0.00,'ACTIVE','2026-11-18 01:31:35'),('ACC-1001',1,'Aarav Sharma','aarav.sharma@apexbank.in','9876543210','SAVINGS',91000.00,'ACTIVE','2026-08-15 05:00:00'),('ACC-1002',2,'Ananya Reddy','ananya.reddy@apexbank.in','9876543211','CURRENT',247000.00,'ACTIVE','2026-08-28 05:45:00'),('ACC-1003',3,'Rahul Varma','rahul.varma@apexbank.in','9876543212','SAVINGS',66300.50,'ACTIVE','2026-09-05 04:15:00'),('ACC-1004',4,'Priya Nair','priya.nair@apexbank.in','9876543213','SAVINGS',115400.75,'ACTIVE','2026-09-18 08:50:00'),('ACC-1005',5,'Arjun Mehta','arjun.mehta@apexbank.in','9876543214','CURRENT',310000.00,'ACTIVE','2026-10-02 06:30:00'),('ACC-1006',6,'Sneha Rao','sneha.rao@apexbank.in','9876543215','SAVINGS',28500.00,'INACTIVE','2026-10-15 11:00:00'),('ACC-1007',7,'Karthik Iyer','karthik.iyer@apexbank.in','9876543216','SAVINGS',74800.00,'ACTIVE','2026-10-25 04:30:00'),('ACC-1008',8,'Divya Sharma','divya.sharma@apexbank.in','9876543217','CURRENT',180000.00,'ACTIVE','2026-11-02 09:40:00'),('ACC-2EE246BF2727',13,'madhu','madhu@gmail.com','659562541','SAVINGS',50000.00,'ACTIVE','2026-11-18 00:39:17'),('ACC-A839A0325E33',15,'Sneha Rao Test','sneha.test.06907fab-d7dd-4207-82c1-6052739b198e@apexbank.in','9939095376','SAVINGS',15000.00,'ACTIVE','2026-11-18 05:20:10'),('ACC-B84096CC6266',12,'anni','anni@gmail.com','9856745986','SAVINGS',60000.00,'ACTIVE','2026-11-17 23:41:16'),('ACC-C62854B22F8B',16,'Rohan Deshmukh','rohan.deshmukh.872292fc-eb1f-4f2c-8d5f-ba1174dd21e8@apexbank.in','9872292fce','SAVINGS',25000.00,'ACTIVE','2026-11-18 05:20:12'),('ACC-FF86B55EEE59',11,'nani','nani@gmail.com','9856741479','SAVINGS',5800.00,'ACTIVE','2026-11-17 23:15:35');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Aarav Sharma','aarav.sharma@apexbank.in','9876543210','42 MG Road, Bengaluru, Karnataka','2026-11-18 04:24:51'),(2,'Ananya Reddy','ananya.reddy@apexbank.in','9876543211','15 Jubilee Hills, Hyderabad, Telangana','2026-11-18 04:24:51'),(3,'Rahul Varma','rahul.varma@apexbank.in','9876543212','88 Bandra West, Mumbai, Maharashtra','2026-11-18 04:24:51'),(4,'Priya Nair','priya.nair@apexbank.in','9876543213','24 Marine Drive, Kochi, Kerala','2026-11-18 04:24:51'),(5,'Arjun Mehta','arjun.mehta@apexbank.in','9876543214','7 Park Street, Kolkata, West Bengal','2026-11-18 04:24:51'),(6,'Sneha Rao','sneha.rao@apexbank.in','9876543215','120 Anna Nagar, Chennai, Tamil Nadu','2026-11-18 04:24:51'),(7,'Karthik Iyer','karthik.iyer@apexbank.in','9876543216','33 Koregaon Park, Pune, Maharashtra','2026-11-18 04:24:51'),(8,'Divya Sharma','divya.sharma@apexbank.in','9876543217','55 Civil Lines, Jaipur, Rajasthan','2026-11-18 04:24:51'),(11,'nani','nani@gmail.com','9856741479','','2026-11-17 23:15:35'),(12,'anni','anni@gmail.com','9856745986','','2026-11-17 23:41:16'),(13,'madhu','madhu@gmail.com','659562541','','2026-11-18 00:39:17'),(14,'honey','h@gmail.com','9126163229','','2026-11-18 01:31:35'),(15,'Sneha Rao Test','sneha.test.06907fab-d7dd-4207-82c1-6052739b198e@apexbank.in','9939095376','','2026-11-18 05:20:10'),(16,'Rohan Deshmukh','rohan.deshmukh.872292fc-eb1f-4f2c-8d5f-ba1174dd21e8@apexbank.in','9872292fce','','2026-11-18 05:20:12');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transaction_id` bigint NOT NULL AUTO_INCREMENT,
  `transaction_type` enum('DEPOSIT','WITHDRAWAL','TRANSFER') NOT NULL,
  `source_account` varchar(30) NOT NULL,
  `destination_account` varchar(30) DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `balance_after` decimal(15,2) NOT NULL,
  `description` varchar(255) DEFAULT '',
  `timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`transaction_id`),
  KEY `fk_tx_source` (`source_account`),
  KEY `fk_tx_dest` (`destination_account`),
  CONSTRAINT `fk_tx_dest` FOREIGN KEY (`destination_account`) REFERENCES `accounts` (`account_number`) ON DELETE RESTRICT,
  CONSTRAINT `fk_tx_source` FOREIGN KEY (`source_account`) REFERENCES `accounts` (`account_number`) ON DELETE RESTRICT,
  CONSTRAINT `chk_positive_amount` CHECK ((`amount` > 0.00))
) ENGINE=InnoDB AUTO_INCREMENT=5025 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (5001,'DEPOSIT','ACC-1001',NULL,50000.00,50000.00,'Initial Account Opening Deposit','2026-08-15 05:05:00'),(5002,'DEPOSIT','ACC-1002',NULL,200000.00,270000.00,'Working Capital Deposit','2026-08-28 05:50:00'),(5003,'DEPOSIT','ACC-1003',NULL,40000.00,72300.50,'Salary Direct Credit','2026-09-05 04:30:00'),(5004,'TRANSFER','ACC-1001','ACC-1004',15000.00,70500.00,'Consulting Remittance','2026-09-20 09:00:00'),(5005,'WITHDRAWAL','ACC-1002',NULL,25000.00,245000.00,'Branch Cash Withdrawal','2026-09-29 10:45:00'),(5006,'DEPOSIT','ACC-1005',NULL,310000.00,310000.00,'Commercial Client Deposit','2026-10-02 06:45:00'),(5007,'WITHDRAWAL','ACC-1003',NULL,10000.00,62300.50,'ATM Cash Withdrawal','2026-10-18 06:15:00'),(5008,'TRANSFER','ACC-1005','ACC-1007',25000.00,285000.00,'Vendor Payment Transfer','2026-10-28 10:00:00'),(5009,'DEPOSIT','ACC-1008',NULL,180000.00,180000.00,'Business Proceeds Deposit','2026-11-02 09:50:00'),(5010,'WITHDRAWAL','ACC-1004',NULL,8000.00,115400.75,'Utility & Merchant Payment','2026-11-06 07:40:00'),(5011,'DEPOSIT','ACC-1001',NULL,15000.00,85500.00,'Cheque Clearance Deposit','2026-11-09 04:45:00'),(5012,'DEPOSIT','ACC-FF86B55EEE59',NULL,5800.00,5800.00,'Initial account deposit','2026-11-17 23:15:35'),(5013,'DEPOSIT','ACC-B84096CC6266',NULL,60000.00,60000.00,'Initial account deposit','2026-11-17 23:41:16'),(5014,'DEPOSIT','ACC-1001',NULL,5500.00,91000.00,'Cash Deposit','2026-11-17 23:43:33'),(5015,'WITHDRAWAL','ACC-1001',NULL,1000.00,90000.00,'Cash Withdrawal','2026-11-17 23:45:30'),(5016,'TRANSFER','ACC-1001','ACC-1002',500.00,89500.00,'Account-to-Account Transfer','2026-11-17 23:45:51'),(5017,'DEPOSIT','ACC-2EE246BF2727',NULL,50000.00,50000.00,'Initial account deposit','2026-11-18 00:39:17'),(5018,'DEPOSIT','ACC-1001',NULL,5000.00,94500.00,'Automated Test Deposit','2026-11-18 05:20:10'),(5019,'WITHDRAWAL','ACC-1001',NULL,2000.00,92500.00,'Automated Test Withdrawal','2026-11-18 05:20:10'),(5020,'TRANSFER','ACC-1001','ACC-1002',1500.00,91000.00,'Automated Test Transfer','2026-11-18 05:20:10'),(5021,'DEPOSIT','ACC-A839A0325E33',NULL,15000.00,15000.00,'Initial account deposit','2026-11-18 05:20:10'),(5022,'DEPOSIT','ACC-C62854B22F8B',NULL,25000.00,25000.00,'Initial account deposit','2026-11-18 05:20:12'),(5023,'DEPOSIT','ACC-1003',NULL,7500.00,69800.50,'Stabilisation Test Deposit','2026-11-18 05:20:12'),(5024,'WITHDRAWAL','ACC-1003',NULL,3500.00,66300.50,'Stabilisation Test Withdrawal','2026-11-18 05:20:12');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('ADMIN','TELLER','MANAGER') NOT NULL DEFAULT 'TELLER',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','PBKDF2$210000$frIYRfbPjBBJQyI396l9SQ$B7Z8a83rgSmAa+NbyCAP+V9jlgRUuVGCJMj4luPJfcI','System Administrator','ADMIN',1,'2026-11-18 04:57:14');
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

-- Dump completed on 2026-11-18 16:28:11
