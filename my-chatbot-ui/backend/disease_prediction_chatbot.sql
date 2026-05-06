-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: disease_pred_chatbot
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'tisha','tisha@gmail.com','$2b$10$tvC.mbhion3wOlYg.tk./umiuclnDtcjFoJ6ZVIfL5Ux0QjeRJoF2','2026-02-13 06:46:47');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_email` varchar(200) NOT NULL,
  `doctor_id` int NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `symptoms` text,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `doctor_note` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_email` (`user_email`),
  KEY `idx_doctor_date` (`doctor_id`,`appointment_date`),
  KEY `idx_status` (`status`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (2,'ts@gmail.com',4,'2026-03-19','21:00:00',NULL,'rejected','no','2026-03-18 17:06:06','2026-03-18 17:06:56'),(5,'sahil@gmail.com',9,'2026-03-26','13:24:00','i have fever\n','pending',NULL,'2026-03-19 17:52:48','2026-03-19 17:52:48');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_messages`
--

DROP TABLE IF EXISTS `chat_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_email` varchar(200) DEFAULT NULL,
  `sender` varchar(10) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `session_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_user_email` (`user_email`),
  KEY `fk_session` (`session_id`),
  CONSTRAINT `fk_session` FOREIGN KEY (`session_id`) REFERENCES `chat_sessions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=294 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_messages`
--

LOCK TABLES `chat_messages` WRITE;
/*!40000 ALTER TABLE `chat_messages` DISABLE KEYS */;
INSERT INTO `chat_messages` VALUES (219,'ts@gmail.com','user','hello','2026-03-19 02:23:59',145),(220,'ts@gmail.com','bot','Hello ? I’m here to help. Please share your symptoms so I can assist you better.','2026-03-19 02:23:59',145),(221,'ts@gmail.com','user','how are you','2026-03-19 02:24:07',145),(222,'ts@gmail.com','bot','I\'m doing great ? I\'m here to help you with your health concerns.','2026-03-19 02:24:07',145),(223,'ts@gmail.com','user','i have headache','2026-03-19 02:24:20',145),(224,'ts@gmail.com','bot','Do you also have: fever, muscle pain, nausea, diarrhea, cough? If not, say \'no\'.','2026-03-19 02:24:32',145),(225,'ts@gmail.com','user','i have nausea, diarrhea and cough','2026-03-19 02:24:51',145),(226,'ts@gmail.com','bot','Do you also have: fever, muscle pain? If not, say \'no\'.','2026-03-19 02:25:06',145),(227,'ts@gmail.com','user','no','2026-03-19 02:25:08',145),(228,'ts@gmail.com','bot','There is a high possibility of typhoid. I strongly recommend consulting a doctor immediately.','2026-03-19 02:25:08',145),(236,'diza@gmail.com','user','hello','2026-03-22 16:07:54',148),(237,'diza@gmail.com','bot','Hello ? I’m here to help. Please share your symptoms so I can assist you better.','2026-03-22 16:07:54',148),(238,'diza@gmail.com','user','i have fever and cough','2026-03-22 16:08:02',148),(239,'diza@gmail.com','bot','You mentioned fever. Is it low, medium, or high?','2026-03-22 16:08:16',148),(240,'diza@gmail.com','user','low','2026-03-22 16:26:18',148),(241,'diza@gmail.com','bot','Thank you. Noted. Please tell me if you have other symptoms.','2026-03-22 16:26:18',148),(242,'diza@gmail.com','user','no','2026-03-22 16:26:22',148),(243,'diza@gmail.com','bot','Do you also have: headache, muscle pain, nausea, diarrhea? If not, say \'no\'.','2026-03-22 16:26:51',148),(244,'diza@gmail.com','user','no','2026-03-22 16:26:55',148),(245,'diza@gmail.com','bot','There is a low possibility of typhoid. Monitor your health and consult a doctor if symptoms persist.','2026-03-22 16:26:55',148),(246,'diza@gmail.com','user','what is typhoid','2026-03-22 16:33:52',148),(247,'diza@gmail.com','bot','Typhoid is a bacterial infection caused by Salmonella Typhi, usually spread through contaminated food or water. Common symptoms include prolonged fever, headache, weakness, stomach pain, diarrhea or constipation, and loss of appetite. It is treated with prescribed antibiotics, rest, and hydration. To prevent typhoid, drink safe water, maintain hand hygiene, eat properly cooked food, and consider vaccination in higher-risk areas.','2026-03-22 16:33:52',148),(248,'diza@gmail.com','user','how to prevent it','2026-03-22 16:34:00',148),(249,'diza@gmail.com','bot',' To prevent the occurrence or spread of an illness, follow these precautions:\n\n1. Drink clean water that has been properly filtered or boiled.\n2. Maintain personal hygiene by washing hands regularly with soap and water for at least 20 seconds, especially after using the restroom, before eating, and after coughing, sneezing, or blowing your nose.\n3. Keep surfaces clean and disinfected, particularly in high-touch areas such as doorknobs, faucets, and countertops.\n4. Cover your mouth and nose with a tissue when coughing or sneezing, then dispose of the used tissue immediately. If a tissue is not available, cough or sneeze into your elbow, not your hand.\n5. Avoid close contact with people who are sick.\n6. If symptoms persist (such as fever, persistent cough, or difficulty breathing), consult a doctor for proper diagnosis and treatment.','2026-03-22 16:34:37',148),(250,'diza@gmail.com','user','okay thankyou','2026-03-22 16:34:52',148),(251,'diza@gmail.com','bot','You\'re welcome ? Stay healthy!','2026-03-22 16:34:52',148),(252,'diza@gmail.com','user','btw how are you','2026-03-22 16:35:06',148),(253,'diza@gmail.com','bot','I\'m doing great ? I\'m here to help you with your health concerns.','2026-03-22 16:35:06',148),(254,'diza@gmail.com','user','okay thankyou','2026-03-22 16:35:13',148),(255,'diza@gmail.com','bot','You\'re welcome ? Stay healthy!','2026-03-22 16:35:13',148),(256,'sp@gmail.com','user','i have cough and cold','2026-03-22 16:49:32',149),(257,'sp@gmail.com','bot','Do you also have: fever, headache, muscle pain, nausea, diarrhea? If not, say \'no\'.','2026-03-22 16:49:52',149),(258,'sp@gmail.com','user','i  have headache','2026-03-22 16:50:01',149),(259,'sp@gmail.com','bot','Do you also have: fever, muscle pain, nausea, diarrhea? If not, say \'no\'.','2026-03-22 16:50:13',149),(260,'sp@gmail.com','user','no','2026-03-22 16:50:16',149),(261,'sp@gmail.com','bot','There is a low possibility of typhoid. Monitor your health and consult a doctor if symptoms persist.','2026-03-22 16:50:16',149),(262,'sp@gmail.com','user','i have fever','2026-03-22 16:50:28',149),(263,'sp@gmail.com','bot','You mentioned fever. Is it low, medium, or high?','2026-03-22 16:50:39',149),(264,'sp@gmail.com','user','high','2026-03-22 16:50:44',149),(265,'sp@gmail.com','bot','Thank you. Noted. Please tell me if you have other symptoms.','2026-03-22 16:50:44',149),(266,'sp@gmail.com','user','no','2026-03-22 16:50:47',149),(267,'sp@gmail.com','bot','Do you also have: headache, muscle pain, nausea, diarrhea, cough? If not, say \'no\'.','2026-03-22 16:50:58',149),(268,'sp@gmail.com','user','cough and headache','2026-03-22 16:51:12',149),(269,'sp@gmail.com','bot','Do you also have: muscle pain, nausea, diarrhea? If not, say \'no\'.','2026-03-22 16:51:23',149),(270,'sp@gmail.com','user','no','2026-03-22 16:51:26',149),(271,'sp@gmail.com','bot','There is a high possibility of typhoid. I strongly recommend consulting a doctor immediately.','2026-03-22 16:51:26',149),(272,'ts@gmail.com','user','hello','2026-03-27 02:21:35',150),(273,'ts@gmail.com','bot','Hello ? I’m here to help. Please share your symptoms so I can assist you better.','2026-03-27 02:21:35',150),(274,'ts@gmail.com','user','i have headache fever cough ','2026-03-27 02:23:07',150),(275,'ts@gmail.com','bot','You mentioned fever. Is it low, medium, or high?','2026-03-27 02:23:27',150),(276,'ts@gmail.com','user','low','2026-03-27 02:23:33',150),(277,'ts@gmail.com','bot','Thank you. Noted. Please tell me if you have other symptoms.','2026-03-27 02:23:33',150),(278,'ts@gmail.com','user','ok','2026-03-27 02:23:38',150),(279,'ts@gmail.com','bot','Do you also have: muscle pain, nausea, diarrhea? If not, say \'no\'.','2026-03-27 02:24:14',150),(280,'ts@gmail.com','user','nausea','2026-03-27 02:24:23',150),(281,'ts@gmail.com','bot','Do you also have: muscle pain, diarrhea? If not, say \'no\'.','2026-03-27 02:24:43',150),(282,'ts@gmail.com','user','no','2026-03-27 02:24:45',150),(283,'ts@gmail.com','bot','There is a moderate possibility of typhoid. Please consult a medical professional for confirmation.','2026-03-27 02:24:45',150),(284,'ts@gmail.com','user','hello','2026-03-27 18:42:20',151),(285,'ts@gmail.com','bot','Hello ? I’m here to help. Please share your symptoms so I can assist you better.','2026-03-27 18:42:20',151),(286,'ts@gmail.com','user','i have cough','2026-03-27 18:42:27',151),(287,'ts@gmail.com','bot','Do you also have: fever, headache, muscle pain, nausea, diarrhea? If not, say \'no\'.','2026-03-27 18:42:55',151),(288,'ts@gmail.com','user','no','2026-03-27 18:43:05',151),(289,'ts@gmail.com','bot','There is a low possibility of typhoid. Monitor your health and consult a doctor if symptoms persist.','2026-03-27 18:43:05',151),(290,'ts@gmail.com','user','how was your day testerday','2026-03-27 18:49:10',151),(291,'ts@gmail.com','bot',' Based on the provided context which mentions symptoms like abdominal pain, diarrhea, loss of appetite, prolonged fever, headache, and fatigue, it is implied that the person being addressed might not have had a good day due to these health issues. However, since I\'m an AI and don\'t actually experience days or physical symptoms, I can\'t provide a personal response about my own day. My role is to help generate text based on the context provided.','2026-03-27 18:49:49',151),(292,'ts@gmail.com','user','whats your name','2026-03-27 18:50:50',151),(293,'ts@gmail.com','bot','Do you also have: fever, headache, muscle pain, nausea, diarrhea, cough? If not, say \'no\'.','2026-03-27 18:51:12',151);
/*!40000 ALTER TABLE `chat_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_sessions`
--

DROP TABLE IF EXISTS `chat_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_email` varchar(200) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_email` (`user_email`),
  CONSTRAINT `chat_sessions_ibfk_1` FOREIGN KEY (`user_email`) REFERENCES `users` (`email`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=152 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_sessions`
--

LOCK TABLES `chat_sessions` WRITE;
/*!40000 ALTER TABLE `chat_sessions` DISABLE KEYS */;
INSERT INTO `chat_sessions` VALUES (145,'ts@gmail.com','High chance of typhoid (82.38%)','2026-03-19 02:23:59'),(148,'diza@gmail.com','Low possibility of typhoid','2026-03-22 16:07:54'),(149,'sp@gmail.com','High possibility of typhoid','2026-03-22 16:49:32'),(150,'ts@gmail.com','Medium possibility of typhoid','2026-03-27 02:21:35'),(151,'ts@gmail.com','Low possibility of typhoid','2026-03-27 18:42:20');
/*!40000 ALTER TABLE `chat_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_accounts`
--

DROP TABLE IF EXISTS `doctor_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_accounts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `doctor_id` int NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `doctor_accounts_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_accounts`
--

LOCK TABLES `doctor_accounts` WRITE;
/*!40000 ALTER TABLE `doctor_accounts` DISABLE KEYS */;
INSERT INTO `doctor_accounts` VALUES (1,1,'mehta1@gmail.com','mehta@123','2026-03-18 15:52:59'),(2,2,'shah2@gmail.com','shah@123','2026-03-18 15:52:59'),(3,3,'rao3@gmail.com','rao@123','2026-03-18 15:52:59'),(4,4,'jaimin4@gmail.com','jaimin@123','2026-03-18 15:52:59'),(5,5,'parmar5@gmail.com','parmar@123','2026-03-18 15:52:59'),(6,6,'shah6@gmail.com','shah@123','2026-03-18 15:52:59'),(7,7,'patel7@gmail.com','patel@123','2026-03-18 15:52:59'),(8,8,'rao8@gmail.com','rao@123','2026-03-18 15:52:59'),(9,9,'desai9@gmail.com','desai@123','2026-03-18 15:52:59'),(10,10,'joshi10@gmail.com','joshi@123','2026-03-18 15:52:59'),(11,11,'trivedi11@gmail.com','trivedi@123','2026-03-18 15:52:59'),(12,12,'amin12@gmail.com','amin@123','2026-03-18 15:52:59'),(13,13,'sandip13@gmail.com','sandip@123','2026-03-18 15:52:59'),(14,14,'bhatt14@gmail.com','bhatt@123','2026-03-18 15:52:59'),(15,15,'parmar15@gmail.com','parmar@123','2026-03-18 15:52:59'),(16,16,'shah16@gmail.com','shah@123','2026-03-18 15:52:59'),(17,17,'gandhi17@gmail.com','gandhi@123','2026-03-18 15:52:59'),(18,18,'mehul18@gmail.com','mehul@123','2026-03-18 15:52:59'),(19,19,'raval19@gmail.com','raval@123','2026-03-18 15:52:59'),(20,20,'solanki20@gmail.com','solanki@123','2026-03-18 15:52:59'),(21,21,'chauhan21@gmail.com','chauhan@123','2026-03-18 15:52:59'),(22,22,'thakor22@gmail.com','thakor@123','2026-03-18 15:52:59');
/*!40000 ALTER TABLE `doctor_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `hospital` varchar(200) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Dr. Mehta','City Hospital','General Physician','Ahmedabad','9876543210','2026-03-18 15:49:32'),(2,'Dr. Shah','Apollo Clinic','Infectious Disease','Surat','9876541111','2026-03-18 15:49:32'),(3,'Dr. Rao','Metro Hospital','General Medicine','Ahmedabad','9876542222','2026-03-18 15:49:32'),(4,'Dr. Jaimin','Bankers','General Physician','Vadodara','9876545463','2026-03-18 15:49:32'),(5,'Dr. Parmar','City Hospital','General Physician','Ahmedabad','9876543210','2026-03-18 15:49:32'),(6,'Dr. Shah','Apollo Clinic','Infectious Disease','Ahmedabad','9876541111','2026-03-18 15:49:32'),(7,'Dr. Patel','Sterling Hospital','General Medicine','Ahmedabad','9876542222','2026-03-18 15:49:32'),(8,'Dr. Rao','Sunshine Hospital','General Physician','Surat','9876500001','2026-03-18 15:49:32'),(9,'Dr. Desai','Apollo Surat','Internal Medicine','Surat','9876500002','2026-03-18 15:49:32'),(10,'Dr. Joshi','Care Hospital','Infectious Disease','Surat','9876500003','2026-03-18 15:49:32'),(11,'Dr. Trivedi','Baroda Hospital','General Physician','Vadodara','9876510001','2026-03-18 15:49:32'),(12,'Dr. Amin','Sterling Vadodara','Internal Medicine','Vadodara','9876510002','2026-03-18 15:49:32'),(13,'Dr. Sandip','Metro Hospital','General Medicine','Vadodara','9876510003','2026-03-18 15:49:32'),(14,'Dr. Bhatt','Anand Hospital','General Physician','Anand','9876520001','2026-03-18 15:49:32'),(15,'Dr. Parmar','Charotar Clinic','Internal Medicine','Anand','9876520002','2026-03-18 15:49:32'),(16,'Dr. Shah','Shree Hospital','Infectious Disease','Anand','9876520003','2026-03-18 15:49:32'),(17,'Dr. Gandhi','Nadiad Hospital','General Physician','Nadiad','9876530001','2026-03-18 15:49:32'),(18,'Dr. Mehul','Care Nadiad','Internal Medicine','Nadiad','9876530002','2026-03-18 15:49:32'),(19,'Dr. Raval','Metro Nadiad','General Medicine','Nadiad','9876530003','2026-03-18 15:49:32'),(20,'Dr. Solanki','Petlad General Hospital','General Physician','Petlad','9876540001','2026-03-18 15:49:32'),(21,'Dr. Chauhan','Charotar Medical Center','Internal Medicine','Petlad','9876540002','2026-03-18 15:49:32'),(22,'Dr. Thakor','Shivam Hospital','General Medicine','Petlad','9876540003','2026-03-18 15:49:32');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(255) NOT NULL,
  `region` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `uq_users_phone` (`phone`),
  UNIQUE KEY `uq_users_name_phone` (`name`,`phone`),
  CONSTRAINT `chk_users_age` CHECK (((`age` >= 1) and (`age` <= 120)))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Tisha','ts@gmail.com','$2b$10$n4kBArTFNKUFoUddpNQBZ.6eWUrnxAhhuHsvr8xkTdehwSJSb9pi6','Vadodara','9409828111',20,1,'2026-02-13 10:11:44'),(2,'Selin','sp@gmail.com','$2b$10$06iqgmy/sCyUoDDK9EUZDObaCuhzBPGs6tT4BOSCnT.QVnstRpZ6S','Surat','1234567890',20,1,'2026-02-27 07:35:41'),(4,'Diza','diza@gmail.com','$2b$10$yDXOndX/SehvPonE3DZbC.kEWXS/ml6cAUu2cdXztGVM0mqhtFHru','Surat','5369874562',15,1,'2026-03-22 16:07:08');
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

-- Dump completed on 2026-04-07 21:20:14
