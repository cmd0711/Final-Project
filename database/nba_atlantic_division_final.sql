-- MySQL dump 10.13  Distrib 26.10.0, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: nba_atlantic_division
-- ------------------------------------------------------
-- Server version	26.10.0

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
-- Current Database: `nba_atlantic_division`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `nba_atlantic_division` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `nba_atlantic_division`;

--
-- Table structure for table `player_stats`
--

DROP TABLE IF EXISTS `player_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_stats` (
  `stat_id` int NOT NULL AUTO_INCREMENT,
  `roster_id` int NOT NULL,
  `games_played` int NOT NULL,
  `points_per_game` decimal(5,1) NOT NULL,
  `rebounds_per_game` decimal(5,1) NOT NULL,
  `assists_per_game` decimal(5,1) NOT NULL,
  `steals_per_game` decimal(5,1) NOT NULL,
  `blocks_per_game` decimal(5,1) NOT NULL,
  PRIMARY KEY (`stat_id`),
  UNIQUE KEY `roster_id` (`roster_id`),
  CONSTRAINT `fk_stats_roster` FOREIGN KEY (`roster_id`) REFERENCES `team_rosters` (`roster_id`),
  CONSTRAINT `chk_assists` CHECK ((`assists_per_game` >= 0)),
  CONSTRAINT `chk_blocks` CHECK ((`blocks_per_game` >= 0)),
  CONSTRAINT `chk_games_played` CHECK ((`games_played` >= 0)),
  CONSTRAINT `chk_points` CHECK ((`points_per_game` >= 0)),
  CONSTRAINT `chk_rebounds` CHECK ((`rebounds_per_game` >= 0)),
  CONSTRAINT `chk_steals` CHECK ((`steals_per_game` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=133 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_stats`
--

LOCK TABLES `player_stats` WRITE;
/*!40000 ALTER TABLE `player_stats` DISABLE KEYS */;
INSERT INTO `player_stats` VALUES (1,1,16,21.8,10.0,5.3,1.4,0.2),(2,2,52,24.2,7.1,3.0,1.1,0.3),(3,3,74,26.0,3.3,6.8,0.8,0.1),(4,4,70,28.3,4.1,6.6,1.9,0.8),(5,5,80,18.1,7.5,5.9,1.4,1.5),(6,6,71,28.7,6.9,5.1,1.0,0.4),(7,7,38,26.9,7.7,3.9,0.6,1.2),(8,8,77,21.5,5.6,3.7,0.8,0.7),(9,9,75,20.1,11.9,3.0,0.9,0.5),(10,10,57,19.3,5.3,3.3,0.7,0.3),(11,11,37,17.3,5.3,3.6,1.7,0.4),(12,12,79,17.0,3.9,5.2,0.7,0.1),(13,13,67,16.7,5.2,2.2,1.6,0.7),(14,14,77,16.5,4.4,5.4,1.1,1.3),(15,15,70,16.4,4.0,5.9,1.3,0.1),(16,16,75,16.0,5.6,4.2,1.4,0.5),(17,17,82,14.4,3.8,3.7,1.3,0.8),(18,18,50,14.1,5.0,1.6,1.4,0.5),(19,19,75,13.4,3.6,3.3,0.9,0.4),(20,20,66,12.3,4.1,1.6,0.8,0.7),(21,21,66,12.0,7.4,4.8,1.1,0.3),(22,22,41,12.0,2.4,2.6,0.9,0.2),(23,23,69,11.7,6.9,3.7,0.7,1.1),(24,24,80,11.2,4.9,1.9,0.8,0.5),(25,25,46,10.7,7.0,2.0,0.9,0.7),(26,26,52,10.3,3.2,3.3,0.8,0.3),(27,27,56,10.2,2.4,1.1,1.4,0.4),(28,28,76,10.2,8.4,1.7,0.8,1.3),(29,29,16,9.7,6.6,2.0,0.4,0.6),(30,30,51,9.3,1.8,1.4,0.6,0.2),(31,31,78,9.2,3.8,1.5,0.5,0.3),(32,32,57,8.9,4.9,2.2,0.5,0.6),(33,33,56,8.9,1.8,3.8,0.8,0.4),(34,34,62,8.7,6.7,2.3,1.1,0.4),(35,35,72,8.6,1.8,1.3,0.4,0.1),(36,36,57,8.5,5.0,1.9,0.9,0.9),(37,37,15,8.3,3.4,3.3,0.8,0.3),(38,38,17,8.2,4.6,2.1,0.9,0.5),(39,39,69,8.1,4.1,1.0,0.4,0.4),(40,40,6,8.0,5.2,1.7,1.3,0.8),(41,41,24,7.9,1.1,1.7,0.5,0.0),(42,42,71,7.7,4.8,1.2,0.9,0.7),(43,43,44,7.5,2.1,3.3,0.9,0.2),(44,44,72,7.5,2.6,1.2,1.0,0.2),(45,45,49,7.4,3.2,0.9,0.9,0.5),(46,46,22,7.4,2.0,2.6,1.1,0.3),(47,47,63,7.2,3.2,3.0,0.7,0.2),(48,48,14,6.8,2.3,1.1,0.6,0.3),(49,49,82,6.6,1.7,5.4,0.9,0.2),(50,50,28,6.6,2.0,3.8,1.0,0.1),(51,51,53,6.5,3.3,2.5,0.3,0.4),(52,52,63,6.5,1.8,1.4,0.6,0.2),(53,53,63,6.4,8.4,1.3,0.6,0.8),(54,54,54,6.4,2.1,0.9,0.4,0.0),(55,55,46,6.3,2.5,1.7,0.5,0.1),(56,56,64,6.0,1.5,1.3,0.8,0.2),(57,57,76,6.0,1.9,0.7,0.6,0.1),(58,58,60,5.7,8.8,0.9,0.9,1.2),(59,59,26,5.7,2.7,0.9,0.2,0.4),(60,60,77,5.5,3.5,1.5,0.5,0.1),(61,61,6,5.5,0.3,0.5,0.7,0.2),(62,62,68,5.4,4.0,0.8,0.7,0.5),(63,63,62,5.1,2.3,0.8,0.4,0.3),(64,64,71,4.8,4.3,0.5,0.4,1.2),(65,65,62,4.4,1.6,2.7,0.4,0.1),(66,66,64,4.3,3.0,0.5,0.4,0.2),(67,67,4,4.3,1.5,1.3,0.3,1.3),(68,68,29,4.2,1.7,0.8,0.3,0.3),(69,69,24,4.2,1.8,0.3,0.5,0.2),(70,70,14,4.1,1.6,1.6,0.5,0.3),(71,71,74,3.9,3.3,0.5,0.6,0.3),(72,72,69,3.6,1.4,0.8,0.2,0.1),(73,73,61,3.1,1.5,0.4,0.1,0.0),(74,74,16,2.8,2.1,0.8,0.4,0.1),(75,75,6,2.5,1.0,0.3,0.3,0.0),(76,76,21,2.4,1.3,1.0,0.4,0.0),(77,77,9,2.3,2.0,0.3,0.6,0.8),(78,78,23,2.2,0.9,0.5,0.3,0.2),(79,79,54,2.2,2.9,0.5,0.2,0.5),(80,80,17,1.8,1.9,0.4,0.2,0.3),(81,81,29,1.7,0.9,0.4,0.1,0.0),(82,82,40,1.5,1.7,0.6,0.3,0.2),(83,83,4,1.5,1.0,2.3,0.3,1.3),(84,84,22,1.4,1.8,0.5,0.1,0.5),(85,85,7,1.3,1.0,0.6,0.4,0.0),(86,86,14,1.2,0.6,0.8,0.1,0.1),(87,87,7,1.0,0.1,0.6,0.0,0.1),(88,88,13,1.0,1.4,0.4,0.1,0.2),(89,89,11,0.9,1.5,0.4,0.3,0.2),(90,90,5,0.8,0.2,1.6,0.4,0.0),(91,91,22,0.8,0.4,0.4,0.2,0.1),(92,92,11,0.6,0.5,0.2,0.1,0.0),(93,93,2,0.0,0.5,1.0,0.5,0.0);
/*!40000 ALTER TABLE `player_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `players` (
  `player_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `position` varchar(10) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  PRIMARY KEY (`player_id`)
) ENGINE=InnoDB AUTO_INCREMENT=133 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES (1,'Jayson','Tatum','SF','1998-03-03'),(2,'Michael','Porter Jr.','SF','1998-06-29'),(3,'Jalen','Brunson','PG','1996-08-31'),(4,'Tyrese','Maxey','PG','2000-11-04'),(5,'Scottie','Barnes','PF','2001-08-01'),(6,'Jaylen','Brown',NULL,NULL),(7,'Joel','Embiid',NULL,NULL),(8,'Brandon','Ingram',NULL,NULL),(9,'Karl-Anthony','Towns',NULL,NULL),(10,'RJ','Barrett',NULL,NULL),(11,'Paul','George',NULL,NULL),(12,'Payton','Pritchard',NULL,NULL),(13,'OG','Anunoby',NULL,NULL),(14,'Derrick','White',NULL,NULL),(15,'Immanuel','Quickley',NULL,NULL),(16,'VJ','Edgecombe',NULL,NULL),(17,'Mikal','Bridges',NULL,NULL),(18,'Kelly','Oubre Jr.',NULL,NULL),(19,'Quentin','Grimes',NULL,NULL),(20,'Noah','Clowney',NULL,NULL),(21,'Josh','Hart',NULL,NULL),(22,'Miles','McBride',NULL,NULL),(23,'Nic','Claxton',NULL,NULL),(24,'Sandro','Mamukelashvili',NULL,NULL),(25,'Jakob','Poeltl',NULL,NULL),(26,'Egor','Dëmin',NULL,NULL),(27,'Ziaire','Williams',NULL,NULL),(28,'Neemias','Queta',NULL,NULL),(29,'Nikola','Vučević',NULL,NULL),(30,'Landry','Shamet',NULL,NULL),(31,'Sam','Hauser',NULL,NULL),(32,'Danny','Wolf',NULL,NULL),(33,'Nolan','Traore',NULL,NULL),(34,'Day\'Ron','Sharpe',NULL,NULL),(35,'Jordan','Clarkson',NULL,NULL),(36,'Collin','Murray-Boyles',NULL,NULL),(37,'Malachi','Smith',NULL,NULL),(38,'Chaney','Johnson',NULL,NULL),(39,'Luka','Garza',NULL,NULL),(40,'Trevon','Scott',NULL,NULL),(41,'Tyson','Etienne',NULL,NULL),(42,'Dominick','Barlow',NULL,NULL),(43,'Ben','Saraf',NULL,NULL),(44,'Ja\'Kobe','Walter',NULL,NULL),(45,'Josh','Minott',NULL,NULL),(46,'Cameron','Payne',NULL,NULL),(47,'Terance','Mann',NULL,NULL),(48,'MarJon','Beauchamp',NULL,NULL),(49,'Jamal','Shead',NULL,NULL),(50,'Jose','Alvarado',NULL,NULL),(51,'Trendon','Watford',NULL,NULL),(52,'Drake','Powell',NULL,NULL),(53,'Andre','Drummond',NULL,NULL),(54,'Jalen','Wilson',NULL,NULL),(55,'Tyrese','Martin',NULL,NULL),(56,'Justin','Edwards',NULL,NULL),(57,'Gradey','Dick',NULL,NULL),(58,'Mitchell','Robinson',NULL,NULL),(59,'E.J.','Liddell',NULL,NULL),(60,'Baylor','Scheierman',NULL,NULL),(61,'Eric','Gordon',NULL,NULL),(62,'Jordan','Walsh',NULL,NULL),(63,'Ochai','Agbaji',NULL,NULL),(64,'Adem','Bona',NULL,NULL),(65,'Tyler','Kolek',NULL,NULL),(66,'Jabari','Walker',NULL,NULL),(67,'Grant','Nelson',NULL,NULL),(68,'Ron','Harper Jr.',NULL,NULL),(69,'A.J.','Lawson',NULL,NULL),(70,'Dalen','Terry',NULL,NULL),(71,'Hugo','González',NULL,NULL),(72,'Mohamed','Diawara',NULL,NULL),(73,'Jamison','Battle',NULL,NULL),(74,'Jeremy','Sochan',NULL,NULL),(75,'John','Tonje',NULL,NULL),(76,'Kevin','McCullar Jr.',NULL,NULL),(77,'Chris','Boucher',NULL,NULL),(78,'Alijah','Martin',NULL,NULL),(79,'Ariel','Hukporti',NULL,NULL),(80,'Trayce','Jackson-Davis',NULL,NULL),(81,'Pacôme','Dadiet',NULL,NULL),(82,'Jonathan','Mogbo',NULL,NULL),(83,'Dalano','Banton',NULL,NULL),(84,'Amari','Williams',NULL,NULL),(85,'Dillon','Jones',NULL,NULL),(86,'Kyle','Lowry',NULL,NULL),(87,'Hunter','Sallis',NULL,NULL),(88,'Trey','Jemison III',NULL,NULL),(89,'Johni','Broome',NULL,NULL),(90,'Markelle','Fultz',NULL,NULL),(91,'Garrett','Temple',NULL,NULL),(92,'Max','Shulga',NULL,NULL),(93,'Chucky','Hepburn',NULL,NULL);
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seasons`
--

DROP TABLE IF EXISTS `seasons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seasons` (
  `season_id` int NOT NULL AUTO_INCREMENT,
  `season_name` varchar(9) NOT NULL,
  `start_year` smallint NOT NULL,
  `end_year` smallint NOT NULL,
  PRIMARY KEY (`season_id`),
  UNIQUE KEY `season_name` (`season_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seasons`
--

LOCK TABLES `seasons` WRITE;
/*!40000 ALTER TABLE `seasons` DISABLE KEYS */;
INSERT INTO `seasons` VALUES (1,'2025-2026',2025,2026),(2,'2026-2027',2026,2027);
/*!40000 ALTER TABLE `seasons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team_rosters`
--

DROP TABLE IF EXISTS `team_rosters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `team_rosters` (
  `roster_id` int NOT NULL AUTO_INCREMENT,
  `player_id` int NOT NULL,
  `team_id` int NOT NULL,
  `season_id` int NOT NULL,
  PRIMARY KEY (`roster_id`),
  UNIQUE KEY `uq_player_team_season` (`player_id`,`team_id`,`season_id`),
  KEY `fk_roster_team` (`team_id`),
  KEY `fk_roster_season` (`season_id`),
  CONSTRAINT `fk_roster_player` FOREIGN KEY (`player_id`) REFERENCES `players` (`player_id`),
  CONSTRAINT `fk_roster_season` FOREIGN KEY (`season_id`) REFERENCES `seasons` (`season_id`),
  CONSTRAINT `fk_roster_team` FOREIGN KEY (`team_id`) REFERENCES `teams` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=133 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team_rosters`
--

LOCK TABLES `team_rosters` WRITE;
/*!40000 ALTER TABLE `team_rosters` DISABLE KEYS */;
INSERT INTO `team_rosters` VALUES (1,1,1,1),(2,2,2,1),(3,3,3,1),(4,4,4,1),(5,5,5,1),(6,6,1,1),(7,7,4,1),(8,8,5,1),(9,9,3,1),(10,10,5,1),(11,11,4,1),(12,12,1,1),(13,13,3,1),(14,14,1,1),(15,15,5,1),(16,16,4,1),(17,17,3,1),(18,18,4,1),(19,19,4,1),(20,20,2,1),(21,21,3,1),(22,22,3,1),(23,23,2,1),(24,24,5,1),(25,25,5,1),(26,26,2,1),(27,27,2,1),(28,28,1,1),(29,29,1,1),(30,30,3,1),(31,31,1,1),(32,32,2,1),(33,33,2,1),(34,34,2,1),(35,35,3,1),(36,36,5,1),(37,37,2,1),(38,38,2,1),(39,39,1,1),(40,40,2,1),(41,41,2,1),(42,42,4,1),(43,43,2,1),(44,44,5,1),(45,45,2,1),(46,46,4,1),(47,47,2,1),(48,48,4,1),(49,49,5,1),(50,50,3,1),(51,51,4,1),(52,52,2,1),(53,53,4,1),(54,54,2,1),(55,55,4,1),(56,56,4,1),(57,57,5,1),(58,58,3,1),(59,59,2,1),(60,60,1,1),(61,61,4,1),(62,62,1,1),(63,63,2,1),(64,64,4,1),(65,65,3,1),(66,66,4,1),(67,67,2,1),(68,68,1,1),(69,69,5,1),(70,70,4,1),(71,71,1,1),(72,72,3,1),(73,73,5,1),(74,74,3,1),(75,75,1,1),(76,76,3,1),(77,77,1,1),(78,78,5,1),(79,79,3,1),(80,80,5,1),(81,81,3,1),(82,82,5,1),(83,83,1,1),(84,84,1,1),(85,85,3,1),(86,86,4,1),(87,87,4,1),(88,88,3,1),(89,89,4,1),(90,90,5,1),(91,91,5,1),(92,92,1,1),(93,93,5,1);
/*!40000 ALTER TABLE `team_rosters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams` (
  `team_id` int NOT NULL AUTO_INCREMENT,
  `team_name` varchar(100) NOT NULL,
  `city` varchar(50) NOT NULL,
  `abbreviation` char(3) NOT NULL,
  PRIMARY KEY (`team_id`),
  UNIQUE KEY `team_name` (`team_name`),
  UNIQUE KEY `abbreviation` (`abbreviation`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams`
--

LOCK TABLES `teams` WRITE;
/*!40000 ALTER TABLE `teams` DISABLE KEYS */;
INSERT INTO `teams` VALUES (1,'Boston Celtics','Boston','BOS'),(2,'Brooklyn Nets','Brooklyn','BKN'),(3,'New York Knicks','New York','NYK'),(4,'Philadelphia 76ers','Philadelphia','PHI'),(5,'Toronto Raptors','Toronto','TOR');
/*!40000 ALTER TABLE `teams` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 12:26:12
