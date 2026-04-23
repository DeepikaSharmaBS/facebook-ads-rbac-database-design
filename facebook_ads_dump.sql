CREATE DATABASE  IF NOT EXISTS `facebook_ads` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `facebook_ads`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: facebook_ads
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
-- Table structure for table `facebook_ads`
--

DROP TABLE IF EXISTS `facebook_ads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facebook_ads` (
  `date` date DEFAULT NULL,
  `campaign_id` text,
  `campaign_name` text,
  `ad_set_id` text,
  `ad_set_name` text,
  `impressions` int DEFAULT NULL,
  `clicks` int DEFAULT NULL,
  `spend` double DEFAULT NULL,
  `conversions` int DEFAULT NULL,
  `video_views` int DEFAULT NULL,
  `engagement_rate` double DEFAULT NULL,
  `reach` int DEFAULT NULL,
  `frequency` double DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  `scope_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `scope_id` (`scope_id`),
  CONSTRAINT `facebook_ads_ibfk_1` FOREIGN KEY (`scope_id`) REFERENCES `scopes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facebook_ads`
--

LOCK TABLES `facebook_ads` WRITE;
/*!40000 ALTER TABLE `facebook_ads` DISABLE KEYS */;
INSERT INTO `facebook_ads` VALUES ('2024-01-01','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',45623,892,127.5,12,8234,0.0195,38234,1.19,1,2),('2024-01-01','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',12456,567,215.8,34,1234,0.0455,9876,1.26,2,3),('2024-01-01','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',34567,1234,189.9,23,4567,0.0357,28934,1.19,3,4),('2024-01-02','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',42345,823,118.2,10,7890,0.0194,36789,1.15,4,2),('2024-01-02','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',13678,623,234.5,38,1456,0.0455,10234,1.34,5,3),('2024-01-02','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',36789,1345,201.3,25,4890,0.0366,30123,1.22,6,4),('2024-01-03','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',48234,967,134.8,14,8901,0.0201,40123,1.2,7,2),('2024-01-03','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',11234,489,198.7,31,1123,0.0435,8901,1.26,8,3),('2024-01-03','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',38901,1456,213.4,28,5234,0.0375,31456,1.24,9,4),('2024-01-04','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',51234,1023,142.3,15,9234,0.02,42567,1.2,10,2),('2024-01-04','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',14567,678,245.6,42,1567,0.0465,11234,1.3,11,3),('2024-01-04','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',67890,234,89.5,5,45678,0.0034,56789,1.2,12,5),('2024-01-05','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',46789,934,131.2,13,8567,0.02,39234,1.19,13,2),('2024-01-05','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',12890,567,220.3,36,1345,0.044,10123,1.27,14,3),('2024-01-05','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',71234,256,94.8,6,48901,0.0036,59234,1.2,15,5),('2024-01-06','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',44567,878,125.6,11,8123,0.0197,37456,1.19,16,2),('2024-01-06','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',35678,1289,195.6,24,4678,0.0361,29345,1.22,17,4),('2024-01-06','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',69456,245,91.2,5,47234,0.0035,57890,1.2,18,5),('2024-01-07','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',49876,1067,145.9,16,9567,0.0214,41234,1.21,19,2),('2024-01-07','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',13456,623,237.8,40,1456,0.0463,10567,1.27,20,3),('2024-01-07','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',37234,1367,207.9,27,5012,0.0367,30678,1.21,21,4),('2024-01-08','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',47234,945,135.4,14,8789,0.02,39567,1.19,22,2),('2024-01-08','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',12123,534,212.4,35,1234,0.0441,9567,1.27,23,3),('2024-01-08','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',73456,267,98.3,7,50123,0.0036,60234,1.22,24,5),('2024-01-09','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',50123,1012,141.7,15,9345,0.0202,41890,1.2,25,2),('2024-01-09','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',36456,1312,199.8,26,4823,0.036,30234,1.21,26,4),('2024-01-09','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',70123,253,93.6,6,48234,0.0036,58456,1.2,27,5),('2024-01-10','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',48567,978,137.8,14,8945,0.0201,40456,1.2,28,2),('2024-01-10','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',13789,645,241.2,41,1489,0.0468,10789,1.28,29,3),('2024-01-10','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',38456,1423,217.5,29,5123,0.037,31234,1.23,30,4),('2024-01-11','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',52123,1089,148.6,17,9567,0.0209,43234,1.21,31,2),('2024-01-11','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',14567,723,256.4,44,1612,0.0496,11456,1.27,32,3),('2024-01-11','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',39789,1534,225.8,31,5456,0.0386,32567,1.22,33,4),('2024-01-11','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',76234,278,101.5,8,52345,0.0037,62456,1.22,34,5),('2024-01-12','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',49234,1012,140.3,15,9123,0.0206,41567,1.18,35,2),('2024-01-12','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',13456,634,239.7,39,1378,0.0471,10567,1.27,36,3),('2024-01-12','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',37890,1398,212.4,28,5012,0.0369,30890,1.23,37,4),('2024-01-12','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',72890,261,96.8,7,49567,0.0036,59123,1.23,38,5),('2024-01-13','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',42345,856,121.5,12,7890,0.0202,35678,1.19,39,2),('2024-01-13','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',11234,523,198.6,32,1123,0.0466,8901,1.27,40,3),('2024-01-13','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',33456,1203,185.3,23,4234,0.036,27890,1.2,41,4),('2024-01-13','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',64567,238,83.4,5,43234,0.0037,52890,1.22,42,5),('2024-01-14','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',40123,798,114.7,11,7345,0.0199,33456,1.2,43,2),('2024-01-14','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',10567,489,185.9,29,998,0.0463,8234,1.28,44,3),('2024-01-14','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',31234,1123,173.8,21,3890,0.036,26123,1.2,45,4),('2024-01-14','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',61234,223,78.9,4,40567,0.0036,50123,1.22,46,5),('2024-01-15','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',46789,934,132.4,14,8567,0.02,39234,1.19,47,2),('2024-01-15','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',12890,567,221.3,37,1345,0.044,10123,1.27,48,3),('2024-01-15','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',35678,1289,196.6,25,4678,0.0361,29345,1.22,49,4),('2024-01-15','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',68456,248,87.6,6,46234,0.0036,56789,1.21,50,5),('2024-01-16','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',50234,1023,143.8,16,9234,0.0204,42345,1.19,51,2),('2024-01-16','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',14234,678,248.5,42,1567,0.0477,11234,1.27,52,3),('2024-01-16','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',38456,1423,218.7,30,5123,0.037,31234,1.23,53,4),('2024-01-16','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',73456,267,94.2,7,49890,0.0036,59567,1.24,54,5),('2024-01-17','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',51789,1089,152.3,18,9567,0.021,43567,1.19,55,2),('2024-01-17','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',15234,734,264.7,46,1678,0.0482,12123,1.26,56,3),('2024-01-17','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',40123,1534,232.8,33,5456,0.0382,32890,1.22,57,4),('2024-01-17','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',75890,278,98.5,8,51234,0.0037,61567,1.23,58,5),('2024-01-18','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',49567,1012,144.6,16,9123,0.0204,41890,1.18,59,2),('2024-01-18','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',14567,689,253.4,43,1489,0.0473,11567,1.26,60,3),('2024-01-18','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',38901,1456,224.5,31,5234,0.0374,31456,1.24,61,4),('2024-01-18','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',72345,261,92.7,7,48567,0.0036,58234,1.24,62,5),('2024-01-19','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',47890,967,138.4,15,8789,0.0202,40234,1.19,63,2),('2024-01-19','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',13890,634,235.8,40,1378,0.0457,10890,1.27,64,3),('2024-01-19','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',37234,1367,209.9,28,5012,0.0367,30678,1.21,65,4),('2024-01-19','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',70123,253,89.4,6,47234,0.0036,57890,1.21,66,5),('2024-01-20','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',43234,878,125.7,13,7890,0.0203,36567,1.18,67,2),('2024-01-20','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',11890,545,202.3,34,1156,0.0458,9567,1.28,68,3),('2024-01-20','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',34567,1234,189.6,24,4567,0.0357,28934,1.19,69,4),('2024-01-20','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',65234,234,81.2,5,43567,0.0036,53456,1.19,70,5),('2024-01-21','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',41567,823,118.9,12,7456,0.0198,35123,1.18,71,2),('2024-01-21','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',10234,467,178.4,30,945,0.0456,8456,1.21,72,3),('2024-01-21','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',32890,1178,171.2,22,3789,0.0358,27234,1.21,73,4),('2024-01-21','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',62345,223,76.3,4,41234,0.0036,51567,1.2,74,5),('2024-01-22','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',45234,912,129.8,14,8234,0.0202,38567,1.17,75,2),('2024-01-22','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',12456,567,209.6,36,1234,0.0455,9876,1.26,76,3),('2024-01-22','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',35123,1267,194.5,26,4345,0.0361,29123,1.21,77,4),('2024-01-22','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',66789,245,84.7,5,44567,0.0037,54890,1.22,78,5),('2024-01-23','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',48567,989,140.3,15,8945,0.0204,40456,1.2,79,2),('2024-01-23','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',13789,623,229.8,38,1489,0.0452,10789,1.28,80,3),('2024-01-23','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',37456,1389,213.4,29,4890,0.0371,30567,1.22,81,4),('2024-01-23','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',71234,256,90.5,6,48123,0.0036,58567,1.22,82,5),('2024-01-24','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',51234,1067,149.7,17,9234,0.0208,42567,1.2,83,2),('2024-01-24','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',14890,712,251.6,43,1578,0.0478,11790,1.26,84,3),('2024-01-24','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',39234,1489,227.9,32,5234,0.0379,32123,1.22,85,4),('2024-01-24','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',74567,267,95.8,7,50234,0.0036,60789,1.23,86,5),('2024-01-25','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',52789,1123,156.4,18,9567,0.0213,43890,1.2,87,2),('2024-01-25','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',15678,756,268.9,47,1678,0.0482,12345,1.27,88,3),('2024-01-25','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',40567,1567,238.6,34,5456,0.0386,33234,1.22,89,4),('2024-01-25','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',76890,278,99.2,8,51567,0.0036,62890,1.23,90,5),('2024-01-26','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',50123,1034,147.5,17,9123,0.0206,41890,1.2,91,2),('2024-01-26','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',14234,689,254.7,44,1456,0.0484,11234,1.27,92,3),('2024-01-26','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',38890,1445,231.2,32,5123,0.0372,31567,1.23,93,4),('2024-01-26','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',73456,261,94.6,7,49234,0.0036,59567,1.23,94,5),('2024-01-27','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',46234,934,133.8,15,8456,0.0202,38890,1.19,95,2),('2024-01-27','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',12567,567,209.4,36,1267,0.0451,9890,1.27,96,3),('2024-01-27','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',35890,1289,197.8,27,4567,0.0359,29567,1.21,97,4),('2024-01-27','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',68234,245,85.9,5,45678,0.0036,55890,1.22,98,5),('2024-01-28','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',44567,890,127.6,13,8123,0.02,37456,1.19,99,2),('2024-01-28','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',11456,523,192.3,33,1089,0.0457,8967,1.28,100,3),('2024-01-28','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',33567,1203,184.5,25,4123,0.0358,27890,1.2,101,4),('2024-01-28','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',65789,234,80.4,4,43890,0.0036,54123,1.21,102,5),('2024-01-29','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',47890,967,138.4,15,8789,0.0202,40234,1.19,103,2),('2024-01-29','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',13234,612,226.5,39,1345,0.0463,10456,1.27,104,3),('2024-01-29','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',36234,1334,203.7,28,4678,0.0368,30123,1.2,105,4),('2024-01-29','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',69567,253,88.7,6,46890,0.0036,57123,1.22,106,5),('2024-01-30','fb_1001','Brand_Awareness_Q1','fbset_2001','Broad_Audience_18-35',49234,1001,142.8,16,9012,0.0203,41567,1.18,107,2),('2024-01-30','fb_1002','Conversions_Retargeting','fbset_2002','Cart_Abandoners',14123,645,236.9,41,1423,0.0457,11123,1.27,108,3),('2024-01-30','fb_1003','Traffic_Drive_Jan','fbset_2003','Lookalike_Purchasers',37890,1412,216.5,30,4956,0.0373,30890,1.23,109,4),('2024-01-30','fb_1004','Video_Views_Campaign','fbset_2004','Video_Enthusiasts',72123,261,91.3,7,48567,0.0036,58890,1.22,110,5);
/*!40000 ALTER TABLE `facebook_ads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `page_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `page_name` (`page_name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (1,'Brand_Awareness_Q1'),(2,'Conversions_Retargeting'),(3,'Traffic_Drive_Jan'),(4,'Video_Views_Campaign');
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin'),(3,'member'),(2,'moderator'),(4,'organizer');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scopes`
--

DROP TABLE IF EXISTS `scopes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scopes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` enum('platform','group','event','page') NOT NULL,
  `reference_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `type` (`type`,`reference_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scopes`
--

LOCK TABLES `scopes` WRITE;
/*!40000 ALTER TABLE `scopes` DISABLE KEYS */;
INSERT INTO `scopes` VALUES (2,'page',1),(3,'page',2),(4,'page',3),(5,'page',4);
/*!40000 ALTER TABLE `scopes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role_assignments`
--

DROP TABLE IF EXISTS `user_role_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role_assignments` (
  `user_id` int NOT NULL,
  `role_id` int NOT NULL,
  `scope_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`,`scope_id`),
  KEY `role_id` (`role_id`),
  KEY `scope_id` (`scope_id`),
  CONSTRAINT `user_role_assignments_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `user_role_assignments_ibfk_2` FOREIGN KEY (`scope_id`) REFERENCES `scopes` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role_assignments`
--

LOCK TABLES `user_role_assignments` WRITE;
/*!40000 ALTER TABLE `user_role_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_role_assignments` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-23  8:32:58
