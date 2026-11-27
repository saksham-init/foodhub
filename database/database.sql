-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: foodhub
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `name` varchar(20) NOT NULL,
  `password` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES ('admin','789');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `uc_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (101,'Joy','joy@mail.com','123abc'),(127,'pawan','pawan@mail.com','123'),(129,'Rajesh','rajesh@mail.com','2345'),(131,'Keshav Jha','keshav@hotmail.com','123abc'),(133,'Purav Bedi','bedi@mail.in','1234'),(134,'Raghu Dev','raghu@mail.com','1231'),(135,'shailesh kumar','skyyadav529@gmail.com','shailesh@'),(136,'shailesh kumar','shailu@mail.com','nirbhay');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `food`
--

DROP TABLE IF EXISTS `food`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food` (
  `food_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `restaurant_id` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`food_id`),
  KEY `restaurant_id` (`restaurant_id`),
  CONSTRAINT `food_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food`
--

LOCK TABLES `food` WRITE;
/*!40000 ALTER TABLE `food` DISABLE KEYS */;
INSERT INTO `food` VALUES (1,'Burger',201,122.00),(2,'Pizza',201,250.00),(3,'Fries',201,80.00),(5,'coke',201,20.00),(6,'Pasta',201,75.00),(7,'Paneer Butter Masala',205,220.00),(8,'Veg Biryani',205,180.00),(9,'Dal Makhani',205,190.00),(10,'Butter Naan',205,40.00),(11,'Malai Kofta',205,210.00),(12,'Chole Bhature',205,140.00),(13,'Veg Fried Rice',205,160.00),(14,'Shahi Paneer',205,230.00),(15,'Masala Dosa',205,120.00),(16,'Gulab Jamun',205,60.00),(17,'Chicken Biryani',206,250.00),(18,'Mutton Curry',206,320.00),(19,'Chicken Tikka',206,280.00),(20,'Butter Chicken',206,290.00),(21,'Garlic Naan',206,50.00),(22,'Chicken Kebab',206,220.00),(23,'Egg Curry',206,160.00),(24,'Jeera Rice',206,130.00),(25,'Mutton Biryani',206,340.00),(26,'Rasmalai',206,80.00),(27,'Veg Burger',207,100.00),(28,'Cheese Sandwich',207,120.00),(29,'French Fries',207,90.00),(30,'Paneer Wrap',207,150.00),(31,'Margherita Pizza',207,180.00),(32,'White Sauce Pasta',207,190.00),(33,'Peri Peri Fries',207,120.00),(34,'Chicken Burger',207,170.00),(35,'Chocolate Brownie',207,100.00),(36,'Cold Coffee',207,90.00),(37,'Veg Thali',208,180.00),(38,'Special Punjabi Thali',208,250.00),(39,'Kadai Paneer',208,220.00),(40,'Mix Veg',208,170.00),(41,'Dal Tadka',208,150.00),(42,'Paneer Tikka',208,210.00),(43,'Tandoori Roti',208,25.00),(44,'Veg Pulao',208,160.00),(45,'Aloo Paratha',208,90.00),(46,'Kheer',208,70.00),(47,'Crispy Veg Burger',209,110.00),(48,'Cheese Pizza',209,220.00),(49,'Onion Rings',209,100.00),(50,'Crispy Paneer Bites',209,160.00),(51,'Veg Momos',209,100.00),(52,'Spring Rolls',209,120.00),(53,'Cheese Garlic Bread',209,130.00),(54,'Chilli Potato',209,140.00),(55,'Chocolate Shake',209,120.00),(56,'Vanilla Ice Cream',209,70.00),(57,'Tandoori Chicken',210,280.00),(58,'Chicken Malai Tikka',210,260.00),(59,'Paneer Tikka',210,210.00),(60,'Tandoori Mushroom',210,180.00),(61,'Chicken Seekh Kebab',210,240.00),(62,'Hara Bhara Kebab',210,160.00),(63,'Afghani Chicken',210,300.00),(64,'Tandoori Roti',210,25.00),(65,'Laccha Paratha',210,45.00),(66,'Mint Chutney',210,30.00),(67,'Veg Hakka Noodles',211,150.00),(68,'Chicken Hakka Noodles',211,190.00),(69,'Schezwan Noodles',211,170.00),(70,'Veg Manchurian',211,160.00),(71,'Chilli Paneer',211,190.00),(72,'Chicken Manchurian',211,220.00),(73,'Veg Spring Rolls',211,120.00),(74,'Schezwan Fried Rice',211,180.00),(75,'Mushroom Noodles',211,170.00),(76,'Hot and Sour Soup',211,100.00),(77,'Chocolate Brownie',212,100.00),(78,'Red Velvet Cake',212,150.00),(79,'Chocolate Pastry',212,90.00),(80,'Strawberry Cheesecake',212,180.00),(81,'Vanilla Cupcake',212,70.00),(82,'Chocolate Donut',212,80.00),(83,'Oreo Milkshake',212,130.00),(84,'Belgian Waffle',212,160.00),(85,'Chocolate Ice Cream',212,90.00),(86,'Blueberry Muffin',212,100.00),(87,'Grilled Chicken Sandwich',213,180.00),(88,'Chicken Steak',213,320.00),(89,'Grilled Paneer Sandwich',213,160.00),(90,'BBQ Chicken Wings',213,240.00),(91,'Veg Cheese Sandwich',213,130.00),(92,'Grilled Fish',213,350.00),(93,'Chicken Wrap',213,170.00),(94,'Peri Peri Chicken',213,280.00),(95,'Grilled Corn',213,80.00),(96,'Lemon Iced Tea',213,70.00),(97,'Cappuccino',214,120.00),(98,'Cafe Latte',214,130.00),(99,'Cold Coffee',214,110.00),(100,'Espresso',214,90.00),(101,'Hot Chocolate',214,140.00),(102,'Veg Club Sandwich',214,160.00),(103,'Cheese Garlic Toast',214,120.00),(104,'Pesto Pasta',214,220.00),(105,'Chocolate Croissant',214,130.00),(106,'Blueberry Cheesecake',214,180.00);
/*!40000 ALTER TABLE `food` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `food_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `item_price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`),
  KEY `food_id` (`food_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`food_id`) REFERENCES `food` (`food_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (3,1,1,2,120.00),(4,1,2,1,250.00),(5,3,1,5,120.00),(6,3,2,66,250.00),(7,4,2,1,250.00),(8,5,3,1,80.00),(9,6,3,3,80.00),(10,7,1,1,120.00),(11,8,1,1,121.00),(12,8,5,1,20.00),(13,9,3,1,80.00),(14,10,51,1,100.00),(15,11,1,1,122.00);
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
  `customer_id` int DEFAULT NULL,
  `order_date` datetime DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,101,'2026-11-01 18:00:00',490.00),(2,101,'2026-11-04 13:05:56',17100.00),(3,101,'2026-11-04 13:07:02',17100.00),(4,127,'2026-11-04 13:14:05',250.00),(5,127,'2026-11-04 13:36:55',80.00),(6,127,'2026-11-04 13:46:15',240.00),(7,127,'2026-11-04 13:46:37',120.00),(8,131,'2026-11-04 19:06:15',141.00),(9,131,'2026-11-04 19:06:37',80.00),(10,127,'2026-11-06 12:04:58',100.00),(11,136,'2026-11-27 12:49:38',122.00);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurants`
--

DROP TABLE IF EXISTS `restaurants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurants` (
  `restaurant_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=215 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurants`
--

LOCK TABLES `restaurants` WRITE;
/*!40000 ALTER TABLE `restaurants` DISABLE KEYS */;
INSERT INTO `restaurants` VALUES (201,'Foodcorner','Jamnagar'),(203,'KingCross','London'),(204,'bunnyball','Rosealian Streets ,Chicago'),(205,'Flavour Factory','14 Amber Street, Newtown'),(206,'Royal Spice Kitchen','28 Pearl Avenue, Silver Heights'),(207,'Midnight Munchies','7 Moonlight Road, Star Colony'),(208,'The Golden Platter','36 Crown Boulevard, Royal Enclave'),(209,'Crispy Corner','19 Willow Street, Green Meadows'),(210,'Tandoori Trails','52 Ember Lane, Sunrise City'),(211,'Noodle Nest','11 Bamboo Avenue, Crystal Town'),(212,'The Dessert Dock','43 Sugar Street, Blossom Gardens'),(213,'Grill & Chill','25 Flame Road, Maple Residency'),(214,'Brewberry Cafe','8 Coffee Avenue, Lakewood');
/*!40000 ALTER TABLE `restaurants` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 20:21:03
