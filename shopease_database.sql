-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: shopease
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Electronics','Electronic devices and accessories'),(2,'Clothing','Clothes and fashion products'),(3,'Footwear','Shoes and footwear'),(4,'Home & Living','Furniture and household products'),(5,'Accessories','Everyday accessories');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Rahul Sharma','rahul@gmail.com','9876543210','2026-12-14 12:28:37'),(2,'Aisha Khan','aisha@gmail.com','9876543211','2026-12-14 12:28:37'),(3,'Priya Verma','priya@gmail.com','9876543212','2026-12-14 12:28:37'),(4,'Arjun Mehta','arjun@gmail.com','9876543213','2026-12-14 12:28:37'),(5,'Sana Ali','sana@gmail.com','9876543214','2026-12-14 12:28:37'),(6,'Rohan Das','rohan@gmail.com','9876543215','2026-12-14 12:28:37'),(7,'Neha Singh','neha@gmail.com','9876543216','2026-12-14 12:28:37'),(8,'Kabir Patel','kabir@gmail.com','9876543217','2026-12-14 12:28:37'),(9,'Ananya Roy','ananya@gmail.com','9876543218','2026-12-14 12:28:37'),(10,'Zoya Ahmed','zoya@gmail.com','9876543219','2026-12-14 12:28:37');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `order_items_chk_1` CHECK ((`quantity` > 0)),
  CONSTRAINT `order_items_chk_2` CHECK ((`unit_price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,1,55000.00),(2,1,2,2,800.00),(3,2,6,1,30000.00),(4,2,7,1,900.00),(5,3,11,2,700.00),(6,3,12,1,1600.00),(7,4,4,1,12000.00),(8,4,3,1,1500.00),(9,5,5,2,2500.00),(10,6,8,1,22000.00),(11,6,2,1,800.00),(12,7,13,1,3200.00),(13,7,10,1,1800.00),(14,8,9,1,8500.00),(15,8,15,2,500.00),(16,9,1,1,55000.00),(17,10,6,1,30000.00),(18,10,5,1,2500.00),(19,11,12,2,1600.00),(20,12,4,2,12000.00),(21,13,3,1,1500.00),(22,13,2,1,800.00),(23,14,14,1,4500.00),(24,14,15,1,500.00),(25,15,8,1,22000.00),(26,16,11,3,700.00),(27,16,13,1,3200.00),(28,17,7,2,900.00),(29,18,9,1,8500.00),(30,18,10,1,1800.00),(31,19,6,2,30000.00),(32,20,5,1,2500.00),(33,20,3,1,1500.00),(34,21,1,1,55000.00),(35,21,4,1,12000.00),(36,22,12,1,1600.00),(37,22,11,1,700.00),(38,23,14,2,4500.00),(39,24,8,1,22000.00),(40,24,7,1,900.00),(41,25,13,2,3200.00),(42,26,2,3,800.00),(43,26,3,1,1500.00),(44,27,9,1,8500.00),(45,28,6,1,30000.00),(46,28,10,1,1800.00),(47,29,15,4,500.00),(48,30,1,1,55000.00),(49,30,5,1,2500.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `order_status` varchar(30) NOT NULL DEFAULT 'pending',
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'2026-10-01 10:30:00','Delivered'),(2,2,'2026-10-02 11:15:00','Delivered'),(3,3,'2026-10-03 09:20:00','Delivered'),(4,4,'2026-10-04 14:10:00','Shipped'),(5,5,'2026-10-05 16:45:00','Delivered'),(6,6,'2026-10-06 12:00:00','Pending'),(7,7,'2026-10-07 13:30:00','Delivered'),(8,8,'2026-10-08 15:00:00','Shipped'),(9,9,'2026-10-09 10:00:00','Cancelled'),(10,10,'2026-10-10 17:20:00','Delivered'),(11,1,'2026-10-11 11:00:00','Delivered'),(12,2,'2026-10-12 12:30:00','Pending'),(13,3,'2026-10-13 14:00:00','Delivered'),(14,4,'2026-10-14 09:45:00','Shipped'),(15,5,'2026-10-15 16:10:00','Delivered'),(16,6,'2026-10-16 10:20:00','Delivered'),(17,7,'2026-10-17 13:15:00','Cancelled'),(18,8,'2026-10-18 15:40:00','Delivered'),(19,9,'2026-10-19 11:25:00','Pending'),(20,10,'2026-10-20 12:50:00','Delivered'),(21,1,'2026-10-21 09:10:00','Shipped'),(22,2,'2026-10-22 14:30:00','Delivered'),(23,3,'2026-10-23 16:00:00','Delivered'),(24,4,'2026-10-24 10:45:00','Pending'),(25,5,'2026-10-25 13:20:00','Delivered'),(26,6,'2026-10-26 11:35:00','Shipped'),(27,7,'2026-10-27 15:15:00','Delivered'),(28,8,'2026-10-28 12:10:00','Delivered'),(29,9,'2026-10-29 17:00:00','Pending'),(30,10,'2026-10-30 10:30:00','Delivered');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `payment_method` varchar(30) NOT NULL,
  `payment_status` varchar(30) NOT NULL DEFAULT 'Pending',
  `amount` decimal(10,2) NOT NULL,
  `payment_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `payments_chk_1` CHECK ((`amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'UPI','Successful',56600.00,'2026-12-14 13:00:12'),(2,2,'Card','Successful',30900.00,'2026-12-14 13:00:12'),(3,3,'UPI','Successful',3000.00,'2026-12-14 13:00:12'),(4,4,'Card','Successful',13500.00,'2026-12-14 13:00:12'),(5,5,'UPI','Successful',5000.00,'2026-12-14 13:00:12'),(6,6,'UPI','Pending',22800.00,'2026-12-14 13:00:12'),(7,7,'Cash','Successful',5000.00,'2026-12-14 13:00:12'),(8,8,'Card','Successful',9500.00,'2026-12-14 13:00:12'),(9,9,'Card','Refunded',55000.00,'2026-12-14 13:00:12'),(10,10,'UPI','Successful',32500.00,'2026-12-14 13:00:12'),(11,11,'UPI','Successful',3200.00,'2026-12-14 13:00:12'),(12,12,'Card','Pending',24000.00,'2026-12-14 13:00:12'),(13,13,'Cash','Successful',2300.00,'2026-12-14 13:00:12'),(14,14,'UPI','Successful',5000.00,'2026-12-14 13:00:12'),(15,15,'Card','Successful',22000.00,'2026-12-14 13:00:12'),(16,16,'UPI','Successful',5300.00,'2026-12-14 13:00:12'),(17,17,'UPI','Failed',1800.00,'2026-12-14 13:00:12'),(18,18,'Card','Successful',10300.00,'2026-12-14 13:00:12'),(19,19,'UPI','Pending',60000.00,'2026-12-14 13:00:12'),(20,20,'Cash','Successful',4000.00,'2026-12-14 13:00:12'),(21,21,'Card','Successful',67000.00,'2026-12-14 13:00:12'),(22,22,'UPI','Successful',2300.00,'2026-12-14 13:00:12'),(23,23,'Card','Successful',9000.00,'2026-12-14 13:00:12'),(24,24,'UPI','Pending',22900.00,'2026-12-14 13:00:12'),(25,25,'Cash','Successful',6400.00,'2026-12-14 13:00:12'),(26,26,'UPI','Successful',3900.00,'2026-12-14 13:00:12'),(27,27,'Card','Successful',8500.00,'2026-12-14 13:00:12'),(28,28,'UPI','Successful',31800.00,'2026-12-14 13:00:12'),(29,29,'Card','Pending',2000.00,'2026-12-14 13:00:12'),(30,30,'Card','Successful',57500.00,'2026-12-14 13:00:12');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(150) NOT NULL,
  `category_id` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`product_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `products_chk_1` CHECK ((`price` > 0)),
  CONSTRAINT `products_chk_2` CHECK ((`stock_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Laptop',1,55000.00,20),(2,'Wireless Mouse',1,800.00,100),(3,'Keyboard',1,1500.00,60),(4,'Monitor',1,12000.00,25),(5,'Headphones',1,2500.00,50),(6,'Smartphone',1,30000.00,30),(7,'Charger',1,900.00,80),(8,'Tablet',1,22000.00,15),(9,'Desk Chair',4,8500.00,12),(10,'Backpack',5,1800.00,40),(11,'T-Shirt',2,700.00,100),(12,'Jeans',2,1600.00,70),(13,'Running Shoes',3,3200.00,35),(14,'Wrist Watch',5,4500.00,20),(15,'Water Bottle',5,500.00,90);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 22:55:02
