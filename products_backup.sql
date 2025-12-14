-- MySQL dump 10.13  Distrib 8.0.44, for Linux (x86_64)
--
-- Host: localhost    Database: revcart_products
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `active` bit(1) DEFAULT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `current_stock` int DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `initial_stock` int DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `price` decimal(38,2) NOT NULL,
  `rating` decimal(38,2) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,_binary '','Apple','Electronics','2025-12-13 10:32:53.459410',50,'Latest Apple smartphone with A17 Pro chip','https://m.media-amazon.com/images/I/81SigpJN1KL._AC_SL1500_.jpg',50,'iPhone 15 Pro',999.99,4.80,50,NULL),(2,_binary '','Samsung','Electronics','2025-12-13 10:32:53.803700',45,'Flagship Android phone with AI features','https://m.media-amazon.com/images/I/71h2wOQ0r5L._AC_SL1500_.jpg',45,'Samsung Galaxy S24',899.99,4.70,45,NULL),(3,_binary '','Google','Electronics','2025-12-13 10:32:53.835265',40,'Pure Android experience with best camera','https://m.media-amazon.com/images/I/71fJI+AvqBL._AC_SL1500_.jpg',40,'Google Pixel 8',699.99,4.60,40,NULL),(4,_binary '','Apple','Electronics','2025-12-13 10:32:53.867230',30,'Powerful laptop with M3 chip','https://m.media-amazon.com/images/I/61aUBxqc5PL._AC_SL1500_.jpg',30,'MacBook Pro 16',2499.99,4.90,30,NULL),(5,_binary '','Dell','Electronics','2025-12-13 10:32:53.899562',35,'Premium Windows laptop for professionals','https://m.media-amazon.com/images/I/71TlKbH-8PL._AC_SL1500_.jpg',35,'Dell XPS 15',1799.99,4.70,35,NULL),(6,_binary '','HP','Electronics','2025-12-13 10:32:53.933398',25,'Convertible laptop with touchscreen','https://m.media-amazon.com/images/I/71YcP7RLJyL._AC_SL1500_.jpg',25,'HP Spectre x360',1499.99,4.50,25,NULL),(7,_binary '','Sony','Electronics','2025-12-13 10:32:53.969342',60,'Premium noise cancelling headphones','https://m.media-amazon.com/images/I/61vEu+q+hfL._AC_SL1500_.jpg',60,'Sony WH-1000XM5',399.99,4.80,60,NULL),(8,_binary '','Apple','Electronics','2025-12-13 10:32:53.998801',80,'Apple wireless earbuds with ANC','https://m.media-amazon.com/images/I/61SUj2aKoEL._AC_SL1500_.jpg',80,'AirPods Pro',249.99,4.70,80,NULL),(9,_binary '','Generic','Fashion','2025-12-13 10:32:54.024984',100,'Cotton blend casual shirt','https://m.media-amazon.com/images/I/71VVs9p7SQL._AC_UY879_.jpg',100,'Men\'s Casual Shirt',49.99,4.30,100,NULL),(10,_binary '','Levi\'s','Fashion','2025-12-13 10:32:54.069072',80,'Classic fit blue jeans','https://m.media-amazon.com/images/I/71YKpoO6AQL._AC_UY879_.jpg',80,'Men\'s Denim Jeans',79.99,4.50,80,NULL),(11,_binary '','Generic','Fashion','2025-12-13 10:32:54.100248',30,'Genuine leather biker jacket','https://m.media-amazon.com/images/I/71pGufWYHxL._AC_UY879_.jpg',30,'Men\'s Leather Jacket',299.99,4.60,30,NULL),(12,_binary '','Generic','Fashion','2025-12-13 10:32:54.133644',70,'Floral print summer dress','https://m.media-amazon.com/images/I/71jWkM8HPSL._AC_UY879_.jpg',70,'Women\'s Summer Dress',69.99,4.40,70,NULL),(13,_binary '','Generic','Fashion','2025-12-13 10:32:54.161497',40,'Designer leather handbag','https://m.media-amazon.com/images/I/81hCJZj5SQL._AC_UY879_.jpg',40,'Women\'s Handbag',199.99,4.70,40,NULL),(14,_binary '','Generic','Home & Kitchen','2025-12-13 10:32:54.192219',50,'Programmable drip coffee maker','https://m.media-amazon.com/images/I/71zny7ql-UL._AC_SL1500_.jpg',50,'Coffee Maker',89.99,4.40,50,NULL),(15,_binary '','Generic','Home & Kitchen','2025-12-13 10:32:54.223998',45,'High-speed blender for smoothies','https://m.media-amazon.com/images/I/71JWx7LRyJL._AC_SL1500_.jpg',45,'Blender',129.99,4.50,45,NULL),(16,_binary '','Generic','Home & Kitchen','2025-12-13 10:32:54.263637',55,'Digital air fryer with 8 presets','https://m.media-amazon.com/images/I/71NzNXzDGrL._AC_SL1500_.jpg',55,'Air Fryer',149.99,4.60,55,NULL),(17,_binary '','Generic','Sports','2025-12-13 10:32:54.298007',100,'Non-slip exercise yoga mat','https://m.media-amazon.com/images/I/81-Gu+QHVUL._AC_SL1500_.jpg',100,'Yoga Mat',29.99,4.50,100,NULL),(18,_binary '','Generic','Sports','2025-12-13 10:32:54.333716',40,'Adjustable dumbbell set 20kg','https://m.media-amazon.com/images/I/71qU+HdZ5LL._AC_SL1500_.jpg',40,'Dumbbell Set',199.99,4.60,40,NULL),(19,_binary '','Nike','Sports','2025-12-13 10:32:54.366743',70,'Lightweight running shoes','https://m.media-amazon.com/images/I/61N4DP6snBL._AC_UY695_.jpg',70,'Running Shoes',119.99,4.70,70,NULL),(20,_binary '','Generic','Books','2025-12-13 10:32:54.396552',150,'Bestselling fiction book','https://m.media-amazon.com/images/I/81QuEGw8VPL._SL1500_.jpg',150,'The Great Novel',19.99,4.50,150,NULL),(21,_binary '','Generic','Books','2025-12-13 10:32:54.424400',80,'Complete programming reference','https://m.media-amazon.com/images/I/71m1wiFhfkL._SL1360_.jpg',80,'Programming Guide',49.99,4.80,80,NULL),(22,_binary '','Generic','Food','2025-12-13 10:32:54.449739',200,'Roasted and salted peanuts 500g','https://m.media-amazon.com/images/I/81xnWVLhOyL._SL1500_.jpg',200,'Salted Peanuts',5.99,4.30,200,NULL),(23,_binary '','Generic','Food','2025-12-13 10:32:54.478451',150,'Butter flavored microwave popcorn','https://m.media-amazon.com/images/I/81QpkRbBvyL._SL1500_.jpg',150,'Popcorn',4.99,4.40,150,NULL),(24,_binary '','Generic','Food','2025-12-13 10:32:54.507105',100,'Premium roasted cashews 400g','https://m.media-amazon.com/images/I/81J7eXQGZyL._SL1500_.jpg',100,'Salted Cashews',12.99,4.60,100,NULL),(25,_binary '','Generic','Food','2025-12-13 10:32:54.537184',180,'Crispy wheat rusk biscuits','https://m.media-amazon.com/images/I/71vqHWKJOyL._SL1500_.jpg',180,'Rusk',3.99,4.20,180,NULL),(26,_binary '','Generic','Seafood','2025-12-13 10:32:54.566607',50,'Fresh rohu fish 1kg','https://m.media-amazon.com/images/I/71KqVZ8XJSL._SL1500_.jpg',50,'Rohu Fish',8.99,4.50,50,NULL),(27,_binary '','Generic','Seafood','2025-12-13 10:32:54.594195',60,'Premium smoked salmon 200g','https://m.media-amazon.com/images/I/81rqVvhN8LL._SL1500_.jpg',60,'Smoked Salmon',15.99,4.70,60,NULL),(28,_binary '','Generic','Seafood','2025-12-13 10:32:54.627991',40,'Fresh jumbo shrimp 500g','https://m.media-amazon.com/images/I/71xZnZWLjyL._SL1500_.jpg',40,'Shrimp',18.99,4.60,40,NULL),(29,_binary '','Generic','Dairy','2025-12-13 10:32:54.661262',120,'Low-fat skim milk 1 liter','https://m.media-amazon.com/images/I/61hL3AWJdyL._SL1500_.jpg',120,'Skim Milk',2.99,4.40,120,NULL);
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

-- Dump completed on 2025-12-13 16:52:19
