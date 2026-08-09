-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: company_db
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
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL,
  `department_name` varchar(50) DEFAULT NULL,
  `location` varchar(50) DEFAULT NULL,
  `manager_name` varchar(50) DEFAULT NULL,
  `budget` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'IT','Kathmandu','Rajesh Sharma',5000000.00),(2,'HR','Lalitpur','Anita Thapa',2500000.00),(3,'Finance','Kathmandu','Suresh Adhikari',3500000.00),(4,'Marketing','Pokhara','Priya Gurung',3000000.00),(5,'Sales','Kathmandu','Ramesh Karki',4500000.00),(6,'Operations','Bhaktapur','Bikash Shrestha',4000000.00),(7,'Customer Support','Lalitpur','Nisha Rai',2800000.00),(8,'Data Analytics','Kathmandu','Aayush Joshi',4200000.00),(9,'Cyber Security','Kathmandu','Manoj KC',4800000.00),(10,'Research & Development','Pokhara','Sunita Bhandari',5500000.00);
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employee_id` int NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `job_title` varchar(50) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `employment_status` varchar(20) DEFAULT NULL,
  `experience_years` int DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Rahul','Sharma','rahul.sharma@gmail.com','9841000001','Male',25,1,'Software Developer',65000.00,'Kathmandu','2023-01-15','Active',2),(2,'Priya','Thapa','priya.thapa@gmail.com','9841000002','Female',28,2,'HR Officer',55000.00,'Lalitpur','2022-05-20','Active',4),(3,'Amit','Joshi','amit.joshi@gmail.com','9841000003','Male',30,1,'Senior Developer',85000.00,'Kathmandu','2021-08-10','Active',5),(4,'Sita','Gurung','sita.gurung@gmail.com','9841000004','Female',27,3,'Accountant',70000.00,'Lalitpur','2022-03-12','Active',4),(5,'Ram','Karki','ram.karki@gmail.com','9841000005','Male',26,1,'Backend Developer',60000.00,'Bhaktapur','2023-11-01','Active',2),(6,'Anjali','Rai','anjali.rai@gmail.com','9841000006','Female',29,4,'Marketing Executive',58000.00,'Pokhara','2022-07-15','Active',3),(7,'Suman','Shrestha','suman.shrestha@gmail.com','9841000007','Male',32,5,'Sales Manager',90000.00,'Kathmandu','2020-02-10','Active',7),(8,'Nisha','KC','nisha.kc@gmail.com','9841000008','Female',24,7,'Support Executive',45000.00,'Lalitpur','2024-01-05','Active',1),(9,'Bikash','Adhikari','bikash.adhikari@gmail.com','9841000009','Male',31,6,'Operations Officer',72000.00,'Bhaktapur','2021-09-20','Active',5),(10,'Aayush','Bhandari','aayush.bhandari@gmail.com','9841000010','Male',27,8,'Data Analyst',75000.00,'Kathmandu','2023-02-15','Active',2),(11,'Manoj','Shah','manoj.shah@gmail.com','9841000011','Male',34,9,'Security Engineer',95000.00,'Kathmandu','2019-06-10','Active',8),(12,'Sunita','Bista','sunita.bista@gmail.com','9841000012','Female',30,10,'Research Scientist',88000.00,'Pokhara','2021-01-15','Active',6),(13,'Rohan','Maharjan','rohan.maharjan@gmail.com','9841000013','Male',26,1,'Frontend Developer',62000.00,'Kathmandu','2023-04-18','Active',2),(14,'Puja','Shrestha','puja.shrestha@gmail.com','9841000014','Female',29,2,'Recruiter',52000.00,'Lalitpur','2022-08-11','Active',3),(15,'Kiran','Tamang','kiran.tamang@gmail.com','9841000015','Male',33,3,'Financial Analyst',78000.00,'Kathmandu','2020-11-20','Active',6),(16,'Mina','Rai','mina.rai@gmail.com','9841000016','Female',25,4,'Marketing Analyst',60000.00,'Pokhara','2023-06-01','Active',2),(17,'Deepak','Ghimire','deepak.ghimire@gmail.com','9841000017','Male',29,5,'Sales Executive',55000.00,'Kathmandu','2022-04-12','Active',4),(18,'Sarita','Karki','sarita.karki@gmail.com','9841000018','Female',31,6,'Operations Manager',92000.00,'Bhaktapur','2019-09-15','Active',8),(19,'Ritesh','Thapa','ritesh.thapa@gmail.com','9841000019','Male',28,7,'Support Specialist',50000.00,'Lalitpur','2022-12-01','Active',3),(20,'Komal','Joshi','komal.joshi@gmail.com','9841000020','Female',26,8,'BI Analyst',80000.00,'Kathmandu','2023-01-10','Active',2),(21,'Ashish','Rana','ashish.rana@gmail.com','9841000021','Male',35,9,'Security Architect',110000.00,'Kathmandu','2018-05-20','Active',10),(22,'Rekha','Bhandari','rekha.bhandari@gmail.com','9841000022','Female',32,10,'R&D Manager',105000.00,'Pokhara','2018-11-15','Active',9),(23,'Nabin','Karki','nabin.karki@gmail.com','9841000023','Male',24,1,'Junior Developer',48000.00,'Bhaktapur','2024-02-01','Active',1),(24,'Asha','Thapa','asha.thapa@gmail.com','9841000024','Female',27,2,'HR Assistant',42000.00,'Lalitpur','2024-01-20','Active',1),(25,'Prakash','Rai','prakash.rai@gmail.com','9841000025','Male',36,3,'Finance Manager',115000.00,'Kathmandu','2017-06-10','Active',11),(26,'Rina','Gurung','rina.gurung@gmail.com','9841000026','Female',30,4,'Marketing Manager',95000.00,'Pokhara','2020-08-15','Active',6),(27,'Santosh','Shrestha','santosh.shrestha@gmail.com','9841000027','Male',28,5,'Sales Executive',58000.00,'Kathmandu','2023-03-12','Active',2),(28,'Bina','KC','bina.kc@gmail.com','9841000028','Female',33,6,'Operations Analyst',68000.00,'Bhaktapur','2021-07-10','Active',5),(29,'Roshan','Adhikari','roshan.adhikari@gmail.com','9841000029','Male',25,7,'Customer Support',44000.00,'Lalitpur','2024-03-05','Active',1),(30,'Sneha','Sharma','sneha.sharma@gmail.com','9841000030','Female',29,8,'Data Scientist',98000.00,'Kathmandu','2021-05-15','Active',5),(31,'Dipesh','KC','dipesh.kc@gmail.com','9841000031','Male',31,9,'Security Analyst',82000.00,'Kathmandu','2022-01-10','Active',4),(32,'Maya','Tamang','maya.tamang@gmail.com','9841000032','Female',27,10,'Research Analyst',72000.00,'Pokhara','2023-04-20','Active',2),(33,'Sagar','Shah','sagar.shah@gmail.com','9841000033','Male',30,1,'DevOps Engineer',90000.00,'Kathmandu','2020-10-15','Active',6),(34,'Sabina','Rai','sabina.rai@gmail.com','9841000034','Female',26,2,'HR Executive',56000.00,'Lalitpur','2023-07-01','Active',2),(35,'Niraj','Bista','niraj.bista@gmail.com','9841000035','Male',34,3,'Senior Accountant',88000.00,'Kathmandu','2020-04-10','Active',7),(36,'Karishma','Gurung','karishma.gurung@gmail.com','9841000036','Female',28,4,'Digital Marketer',65000.00,'Pokhara','2022-09-15','Active',3),(37,'Bibek','Shrestha','bibek.shrestha@gmail.com','9841000037','Male',29,5,'Sales Analyst',67000.00,'Kathmandu','2021-12-10','Active',4),(38,'Smriti','Thapa','smriti.thapa@gmail.com','9841000038','Female',32,6,'Operations Executive',62000.00,'Bhaktapur','2022-05-15','Active',4),(39,'Utsav','Karki','utsav.karki@gmail.com','9841000039','Male',27,7,'Support Engineer',58000.00,'Lalitpur','2023-08-20','Active',2),(40,'Neha','Joshi','neha.joshi@gmail.com','9841000040','Female',31,8,'Data Engineer',105000.00,'Kathmandu','2020-02-15','Active',7),(41,'Sanjay','Rana','sanjay.rana@gmail.com','9841000041','Male',33,9,'Cyber Security Analyst',90000.00,'Kathmandu','2021-06-10','Active',5),(42,'Alisha','Bhandari','alisha.bhandari@gmail.com','9841000042','Female',29,10,'R&D Engineer',85000.00,'Pokhara','2022-03-15','Active',4),(43,'Hari','Maharjan','hari.maharjan@gmail.com','9841000043','Male',37,1,'IT Manager',120000.00,'Kathmandu','2016-08-10','Active',12),(44,'Poonam','KC','poonam.kc@gmail.com','9841000044','Female',34,2,'HR Manager',95000.00,'Lalitpur','2019-02-15','Active',8),(45,'Bimal','Adhikari','bimal.adhikari@gmail.com','9841000045','Male',39,3,'Finance Director',140000.00,'Kathmandu','2015-01-10','Active',14),(46,'Shreya','Rai','shreya.rai@gmail.com','9841000046','Female',30,4,'Brand Manager',85000.00,'Pokhara','2021-04-15','Active',5),(47,'Rajan','Shrestha','rajan.shrestha@gmail.com','9841000047','Male',35,5,'Regional Sales Manager',110000.00,'Kathmandu','2018-07-10','Active',9),(48,'Geeta','Tamang','geeta.tamang@gmail.com','9841000048','Female',36,6,'Operations Director',125000.00,'Bhaktapur','2017-03-15','Active',11),(49,'Rupesh','Joshi','rupesh.joshi@gmail.com','9841000049','Male',28,8,'Senior Data Analyst',92000.00,'Kathmandu','2021-10-10','Active',5),(50,'Meena','Bista','meena.bista@gmail.com','9841000050','Female',33,9,'Security Manager',115000.00,'Kathmandu','2019-05-15','Active',8);
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-09 17:17:46
