CREATE DATABASE  IF NOT EXISTS `shoe_store` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `shoe_store`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: shoe_store
-- ------------------------------------------------------
-- Server version	8.0.19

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
-- Table structure for table `manufacturers`
--

DROP TABLE IF EXISTS `manufacturers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manufacturers` (
  `manufacturer_id` int NOT NULL AUTO_INCREMENT,
  `manufacturer_name` text NOT NULL,
  PRIMARY KEY (`manufacturer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manufacturers`
--

LOCK TABLES `manufacturers` WRITE;
/*!40000 ALTER TABLE `manufacturers` DISABLE KEYS */;
INSERT INTO `manufacturers` VALUES (1,'Kari'),(2,'Marco Tozzi'),(3,'Рос'),(4,'Rieker'),(5,'Alessio Nesca'),(6,'CROSBY');
/*!40000 ALTER TABLE `manufacturers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_has_products`
--

DROP TABLE IF EXISTS `order_has_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_has_products` (
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `amount` int NOT NULL,
  PRIMARY KEY (`order_id`,`product_id`),
  KEY `fk_order_has_products_products1_idx` (`product_id`),
  CONSTRAINT `fk_order_has_products_orders1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `fk_order_has_products_products1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_has_products`
--

LOCK TABLES `order_has_products` WRITE;
/*!40000 ALTER TABLE `order_has_products` DISABLE KEYS */;
INSERT INTO `order_has_products` VALUES (1,1,2),(1,2,2),(2,3,1),(2,4,1),(3,5,10),(3,6,10),(4,7,5),(4,8,4),(5,1,2),(5,2,2),(6,3,1),(6,4,1),(7,5,10),(7,6,10),(8,7,5),(8,8,4),(9,9,5),(9,10,1),(10,11,5),(10,12,5);
/*!40000 ALTER TABLE `order_has_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `order_date` text NOT NULL,
  `delivery_date` text NOT NULL,
  `pick_up_point_id` int NOT NULL,
  `user_id` int NOT NULL,
  `code` int NOT NULL,
  `status` text NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `fk_orders_pick_up_points1_idx` (`pick_up_point_id`),
  KEY `fk_orders_users1_idx` (`user_id`),
  CONSTRAINT `fk_orders_pick_up_points1` FOREIGN KEY (`pick_up_point_id`) REFERENCES `pick_up_points` (`pick_up_point_id`),
  CONSTRAINT `fk_orders_users1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'27.02.2025','20.04.2025',1,4,901,'Завершен'),(2,'28.09.2022','21.04.2025',11,1,902,'Завершен'),(3,'21.03.2025','22.04.2025',2,2,903,'Завершен'),(4,'20.02.2025','23.04.2025',11,3,904,'Завершен'),(5,'17.03.2025','24.04.2025',2,4,905,'Завершен'),(6,'01.03.2025','25.04.2025',15,1,906,'Завершен'),(7,'28.02.2025','26.04.2025',3,2,907,'Завершен'),(8,'31.03.2025','27.04.2025',19,3,908,'Новый '),(9,'02.04.2025','28.04.2025',5,4,909,'Новый '),(10,'03.04.2025','29.04.2025',19,4,910,'Новый ');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pick_up_points`
--

DROP TABLE IF EXISTS `pick_up_points`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pick_up_points` (
  `pick_up_point_id` int NOT NULL AUTO_INCREMENT,
  `pick_up_point_name` text NOT NULL,
  PRIMARY KEY (`pick_up_point_id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pick_up_points`
--

LOCK TABLES `pick_up_points` WRITE;
/*!40000 ALTER TABLE `pick_up_points` DISABLE KEYS */;
INSERT INTO `pick_up_points` VALUES (1,'420151, г. Лесной, ул. Вишневая, 32'),(2,'125061, г. Лесной, ул. Подгорная, 8'),(3,'630370, г. Лесной, ул. Шоссейная, 24'),(4,'400562, г. Лесной, ул. Зеленая, 32'),(5,'614510, г. Лесной, ул. Маяковского, 47'),(6,'410542, г. Лесной, ул. Светлая, 46'),(7,'620839, г. Лесной, ул. Цветочная, 8'),(8,'443890, г. Лесной, ул. Коммунистическая, 1'),(9,'603379, г. Лесной, ул. Спортивная, 46'),(10,'603721, г. Лесной, ул. Гоголя, 41'),(11,'410172, г. Лесной, ул. Северная, 13'),(12,'614611, г. Лесной, ул. Молодежная, 50'),(13,'454311, г.Лесной, ул. Новая, 19'),(14,'660007, г.Лесной, ул. Октябрьская, 19'),(15,'603036, г. Лесной, ул. Садовая, 4'),(16,'394060, г.Лесной, ул. Фрунзе, 43'),(17,'410661, г. Лесной, ул. Школьная, 50'),(18,'625590, г. Лесной, ул. Коммунистическая, 20'),(19,'625683, г. Лесной, ул. 8 Марта'),(20,'450983, г.Лесной, ул. Комсомольская, 26'),(21,'394782, г. Лесной, ул. Чехова, 3'),(22,'603002, г. Лесной, ул. Дзержинского, 28'),(23,'450558, г. Лесной, ул. Набережная, 30'),(24,'344288, г. Лесной, ул. Чехова, 1'),(25,'614164, г.Лесной,  ул. Степная, 30'),(26,'394242, г. Лесной, ул. Коммунистическая, 43'),(27,'660540, г. Лесной, ул. Солнечная, 25'),(28,'125837, г. Лесной, ул. Шоссейная, 40'),(29,'125703, г. Лесной, ул. Партизанская, 49'),(30,'625283, г. Лесной, ул. Победы, 46'),(31,'614753, г. Лесной, ул. Полевая, 35'),(32,'426030, г. Лесной, ул. Маяковского, 44'),(33,'450375, г. Лесной ул. Клубная, 44'),(34,'625560, г. Лесной, ул. Некрасова, 12'),(35,'630201, г. Лесной, ул. Комсомольская, 17'),(36,'190949, г. Лесной, ул. Мичурина, 26');
/*!40000 ALTER TABLE `pick_up_points` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `article` text NOT NULL,
  `name` text NOT NULL,
  `unit` text NOT NULL,
  `price` int NOT NULL,
  `supplier_id` int NOT NULL,
  `manufacturer_id` int NOT NULL,
  `category` text NOT NULL,
  `current_discount` int NOT NULL,
  `amount` int NOT NULL,
  `description` text,
  `photo` text,
  PRIMARY KEY (`product_id`),
  KEY `fk_products_manufacturers_idx` (`manufacturer_id`),
  KEY `fk_suppliers_idx` (`supplier_id`),
  CONSTRAINT `fk_products_manufacturers` FOREIGN KEY (`manufacturer_id`) REFERENCES `manufacturers` (`manufacturer_id`),
  CONSTRAINT `fk_suppliers` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'А112Т4','Ботинки','шт.',4990,1,1,'Женская обувь',3,6,'Женские Ботинки демисезонные kari','1.jpg'),(2,'F635R4','Ботинки','шт.',3244,2,2,'Женская обувь',2,13,'Ботинки Marco Tozzi женские демисезонные, размер 39, цвет бежевый','2.jpg'),(3,'H782T5','Туфли','шт.',4499,1,1,'Мужская обувь',4,5,'Туфли kari мужские классика MYZ21AW-450A, размер 43, цвет: черный','3.jpg'),(4,'G783F5','Ботинки','шт.',5900,1,3,'Мужская обувь',2,8,'Мужские ботинки Рос-Обувь кожаные с натуральным мехом','4.jpg'),(5,'J384T6','Ботинки','шт.',3800,2,4,'Мужская обувь',2,16,'B3430/14 Полуботинки мужские Rieker','5.jpg'),(6,'D572U8','Кроссовки','шт.',4100,2,3,'Мужская обувь',3,6,'129615-4 Кроссовки мужские','6.jpg'),(7,'F572H7','Туфли','шт.',2700,1,2,'Женская обувь',2,14,'Туфли Marco Tozzi женские летние, размер 39, цвет черный','7.jpg'),(8,'D329H3','Полуботинки','шт.',1890,2,5,'Женская обувь',4,4,'Полуботинки Alessio Nesca женские 3-30797-47, размер 37, цвет: бордовый','8.jpg'),(9,'B320R5','Туфли','шт.',4300,1,4,'Женская обувь',2,6,'Туфли Rieker женские демисезонные, размер 41, цвет коричневый','9.jpg'),(10,'G432E4','Туфли','шт.',2800,1,1,'Женская обувь',3,15,'Туфли kari женские TR-YR-413017, размер 37, цвет: черный','10.jpg'),(11,'S213E3','Полуботинки','шт.',2156,2,6,'Мужская обувь',3,6,'407700/01-01 Полуботинки мужские CROSBY',''),(12,'E482R4','Полуботинки','шт.',1800,1,1,'Женская обувь',2,14,'Полуботинки kari женские MYZ20S-149, размер 41, цвет: черный',''),(13,'S634B5','Кеды','шт.',5500,2,6,'Мужская обувь',3,0,'Кеды Caprice мужские демисезонные, размер 42, цвет черный',''),(14,'K345R4','Полуботинки','шт.',2100,2,6,'Мужская обувь',2,3,'407700/01-02 Полуботинки мужские CROSBY',''),(15,'O754F4','Туфли','шт.',5400,2,4,'Женская обувь',4,18,'Туфли женские демисезонные Rieker артикул 55073-68/37',''),(16,'G531F4','Ботинки','шт.',6600,1,1,'Женская обувь',12,9,'Ботинки женские зимние ROMER арт. 893167-01 Черный',''),(17,'J542F5','Тапочки','шт.',500,1,1,'Мужская обувь',13,0,'Тапочки мужские Арт.70701-55-67син р.41',''),(18,'B431R5','Ботинки','шт.',2700,2,4,'Мужская обувь',2,5,'Мужские кожаные ботинки/мужские ботинки',''),(19,'P764G4','Туфли','шт.',6800,1,6,'Женская обувь',15,15,'Туфли женские, ARGO, размер 38',''),(20,'C436G5','Ботинки','шт.',10200,1,5,'Женская обувь',15,9,'Ботинки женские, ARGO, размер 40',''),(21,'F427R5','Ботинки','шт.',11800,2,4,'Женская обувь',15,11,'Ботинки на молнии с декоративной пряжкой FRAU',''),(22,'N457T5','Полуботинки','шт.',4600,1,6,'Женская обувь',3,13,'Полуботинки Ботинки черные зимние, мех',''),(23,'D364R4','Туфли','шт.',12400,1,1,'Женская обувь',16,5,'Туфли Luiza Belly женские Kate-lazo черные из натуральной замши',''),(24,'S326R5','Тапочки','шт.',9900,2,6,'Мужская обувь',17,15,'Мужские кожаные тапочки \"Профиль С.Дали\"\" \"',''),(25,'L754R4','Полуботинки','шт.',1700,1,1,'Женская обувь',2,7,'Полуботинки kari женские WB2020SS-26, размер 38, цвет: черный',''),(26,'M542T5','Кроссовки','шт.',2800,2,4,'Мужская обувь',18,3,'Кроссовки мужские TOFA',''),(27,'D268G5','Туфли','шт.',4399,2,4,'Женская обувь',3,12,'Туфли Rieker женские демисезонные, размер 36, цвет коричневый',''),(28,'T324F5','Сапоги','шт.',4699,1,6,'Женская обувь',2,5,'Сапоги замша Цвет: синий',''),(29,'K358H6','Тапочки','шт.',599,1,4,'Мужская обувь',20,2,'Тапочки мужские син р.41',''),(30,'H535R5','Ботинки','шт.',2300,2,4,'Женская обувь',2,7,'Женские Ботинки демисезонные','');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` int NOT NULL,
  `role_name` text NOT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Администратор'),(2,'Менеджер'),(3,'Авторизированный клиент');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` text NOT NULL,
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'Kari'),(2,'Обувь для вас');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `full_name` text NOT NULL,
  `login` text NOT NULL,
  `password` text NOT NULL,
  PRIMARY KEY (`user_id`),
  KEY `fk_users_roles1_idx` (`role_id`),
  CONSTRAINT `fk_users_roles1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,1,'Никифорова Весения Николаевна','94d5ous@gmail.com','uzWC67'),(2,1,'Сазонов Руслан Германович','uth4iz@mail.com','2L6KZG'),(3,1,'Одинцов Серафим Артёмович','yzls62@outlook.com','JlFRCZ'),(4,2,'Степанов Михаил Артёмович','1diph5e@tutanota.com','8ntwUp'),(5,2,'Ворсин Петр Евгеньевич','tjde7c@yahoo.com','YOyhfR'),(6,2,'Старикова Елена Павловна','wpmrc3do@tutanota.com','RSbvHv'),(7,3,'Михайлюк Анна Вячеславовна','5d4zbu@tutanota.com','rwVDh9'),(8,3,'Ситдикова Елена Анатольевна','ptec8ym@yahoo.com','LdNyos'),(9,3,'Ворсин Петр Евгеньевич','1qz4kw@mail.com','gynQMT'),(10,3,'Старикова Елена Павловна','4np6se@mail.com','AtnDjr');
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

-- Dump completed on 2026-02-12 22:49:58
