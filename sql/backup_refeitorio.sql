/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.20-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: refeitorio_ifs
-- ------------------------------------------------------
-- Server version	10.11.20-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `refeitorio_ifs`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `refeitorio_ifs` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `refeitorio_ifs`;

--
-- Table structure for table `alimento`
--

DROP TABLE IF EXISTS `alimento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `alimento` (
  `id_alimento` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(60) NOT NULL,
  `categoria` enum('PRATO_PRINCIPAL','ACOMPANHAMENTO','SALADA','SOBREMESA','BEBIDA') NOT NULL,
  `contem_gluten` tinyint(1) NOT NULL DEFAULT 0,
  `contem_lactose` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_alimento`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alimento`
--

LOCK TABLES `alimento` WRITE;
/*!40000 ALTER TABLE `alimento` DISABLE KEYS */;
INSERT INTO `alimento` VALUES
(1,'Frango assado','PRATO_PRINCIPAL',0,0),
(2,'Carne de sol acebolada','PRATO_PRINCIPAL',0,0),
(3,'Peixe ao molho','PRATO_PRINCIPAL',0,1),
(4,'Arroz branco','ACOMPANHAMENTO',0,0),
(5,'Feijão carioca','ACOMPANHAMENTO',0,0),
(6,'Macarrão','ACOMPANHAMENTO',1,0),
(7,'Cuscuz de milho','ACOMPANHAMENTO',0,0),
(8,'Salada de alface e tomate','SALADA',0,0),
(9,'Vinagrete','SALADA',0,0),
(10,'Banana','SOBREMESA',0,0),
(11,'Doce de leite','SOBREMESA',0,1),
(12,'Suco de caju','BEBIDA',0,0);
/*!40000 ALTER TABLE `alimento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aluno`
--

DROP TABLE IF EXISTS `aluno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `aluno` (
  `matricula` char(12) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `turno` enum('MATUTINO','VESPERTINO','NOTURNO') NOT NULL,
  `id_curso` int(11) NOT NULL,
  PRIMARY KEY (`matricula`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_aluno_curso` (`id_curso`),
  CONSTRAINT `fk_aluno_curso` FOREIGN KEY (`id_curso`) REFERENCES `curso` (`id_curso`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aluno`
--

LOCK TABLES `aluno` WRITE;
/*!40000 ALTER TABLE `aluno` DISABLE KEYS */;
INSERT INTO `aluno` VALUES
('2026101001','Ana Beatriz Santos','ana.santos@academico.ifs.edu.br','MATUTINO',1),
('2026101002','Bruno Costa Lima','bruno.lima@academico.ifs.edu.br','MATUTINO',1),
('2026101003','Carla Menezes','carla.menezes@academico.ifs.edu.br','VESPERTINO',3),
('2026101006','Felipe Oliveira','felipe.o@academico.ifs.edu.br','VESPERTINO',3),
('2026201004','Diego Araújo','diego.araujo@academico.ifs.edu.br','NOTURNO',2),
('2026201005','Eduarda Nascimento','eduarda.n@academico.ifs.edu.br','NOTURNO',2);
/*!40000 ALTER TABLE `aluno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aluno_restricao`
--

DROP TABLE IF EXISTS `aluno_restricao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `aluno_restricao` (
  `matricula` char(12) NOT NULL,
  `tipo` enum('GLUTEN','LACTOSE') NOT NULL,
  PRIMARY KEY (`matricula`,`tipo`),
  CONSTRAINT `fk_rest_aluno` FOREIGN KEY (`matricula`) REFERENCES `aluno` (`matricula`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aluno_restricao`
--

LOCK TABLES `aluno_restricao` WRITE;
/*!40000 ALTER TABLE `aluno_restricao` DISABLE KEYS */;
INSERT INTO `aluno_restricao` VALUES
('2026101001','LACTOSE'),
('2026101002','GLUTEN');
/*!40000 ALTER TABLE `aluno_restricao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `avaliacao`
--

DROP TABLE IF EXISTS `avaliacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `avaliacao` (
  `id_avaliacao` int(11) NOT NULL AUTO_INCREMENT,
  `id_reserva` int(11) NOT NULL,
  `nota` tinyint(4) NOT NULL,
  `comentario` varchar(200) DEFAULT NULL,
  `criada_em` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_avaliacao`),
  UNIQUE KEY `id_reserva` (`id_reserva`),
  CONSTRAINT `fk_aval_reserva` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`) ON DELETE CASCADE,
  CONSTRAINT `ck_nota` CHECK (`nota` between 1 and 5)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avaliacao`
--

LOCK TABLES `avaliacao` WRITE;
/*!40000 ALTER TABLE `avaliacao` DISABLE KEYS */;
INSERT INTO `avaliacao` VALUES
(1,1,4,'Não gostei da sobremesa (banana)','2026-12-19 00:11:27');
/*!40000 ALTER TABLE `avaliacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cardapio`
--

DROP TABLE IF EXISTS `cardapio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cardapio` (
  `id_cardapio` int(11) NOT NULL AUTO_INCREMENT,
  `data_refeicao` date NOT NULL,
  `tipo` enum('ALMOCO','JANTAR') NOT NULL,
  `vagas_total` int(11) NOT NULL,
  `vagas_disponiveis` int(11) NOT NULL,
  `observacao` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_cardapio`),
  UNIQUE KEY `uq_cardapio_dia` (`data_refeicao`,`tipo`),
  CONSTRAINT `ck_vagas` CHECK (`vagas_total` > 0 and `vagas_disponiveis` >= 0 and `vagas_disponiveis` <= `vagas_total`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cardapio`
--

LOCK TABLES `cardapio` WRITE;
/*!40000 ALTER TABLE `cardapio` DISABLE KEYS */;
INSERT INTO `cardapio` VALUES
(1,'2026-12-18','ALMOCO',300,298,NULL),
(2,'2026-12-18','JANTAR',3,0,NULL),
(3,'2026-12-19','ALMOCO',300,299,NULL),
(4,'2026-12-19','JANTAR',120,119,NULL),
(5,'2026-12-20','ALMOCO',300,300,NULL);
/*!40000 ALTER TABLE `cardapio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cardapio_alimento`
--

DROP TABLE IF EXISTS `cardapio_alimento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cardapio_alimento` (
  `id_cardapio` int(11) NOT NULL,
  `id_alimento` int(11) NOT NULL,
  PRIMARY KEY (`id_cardapio`,`id_alimento`),
  KEY `fk_ca_alimento` (`id_alimento`),
  CONSTRAINT `fk_ca_alimento` FOREIGN KEY (`id_alimento`) REFERENCES `alimento` (`id_alimento`),
  CONSTRAINT `fk_ca_cardapio` FOREIGN KEY (`id_cardapio`) REFERENCES `cardapio` (`id_cardapio`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cardapio_alimento`
--

LOCK TABLES `cardapio_alimento` WRITE;
/*!40000 ALTER TABLE `cardapio_alimento` DISABLE KEYS */;
INSERT INTO `cardapio_alimento` VALUES
(1,1),
(1,4),
(1,5),
(1,8),
(1,10),
(1,12),
(2,2),
(2,7),
(2,9),
(2,12),
(3,3),
(3,4),
(3,5),
(3,8),
(3,11),
(4,1),
(4,6),
(4,9),
(4,12),
(5,2),
(5,4),
(5,5),
(5,8),
(5,10);
/*!40000 ALTER TABLE `cardapio_alimento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cartao_refeitorio`
--

DROP TABLE IF EXISTS `cartao_refeitorio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cartao_refeitorio` (
  `id_cartao` int(11) NOT NULL AUTO_INCREMENT,
  `matricula` char(12) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `emitido_em` date NOT NULL,
  PRIMARY KEY (`id_cartao`),
  UNIQUE KEY `matricula` (`matricula`),
  UNIQUE KEY `codigo` (`codigo`),
  CONSTRAINT `fk_cartao_aluno` FOREIGN KEY (`matricula`) REFERENCES `aluno` (`matricula`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cartao_refeitorio`
--

LOCK TABLES `cartao_refeitorio` WRITE;
/*!40000 ALTER TABLE `cartao_refeitorio` DISABLE KEYS */;
INSERT INTO `cartao_refeitorio` VALUES
(1,'2026101001','TB-0001','2026-02-10'),
(2,'2026101002','TB-0002','2026-02-10'),
(3,'2026101003','TB-0003','2026-02-11'),
(4,'2026201004','TB-0004','2026-02-12'),
(5,'2026201005','TB-0005','2026-02-12');
/*!40000 ALTER TABLE `cartao_refeitorio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `curso`
--

DROP TABLE IF EXISTS `curso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `curso` (
  `id_curso` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) NOT NULL,
  `modalidade` enum('INTEGRADO','SUBSEQUENTE','SUPERIOR') NOT NULL,
  PRIMARY KEY (`id_curso`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `curso`
--

LOCK TABLES `curso` WRITE;
/*!40000 ALTER TABLE `curso` DISABLE KEYS */;
INSERT INTO `curso` VALUES
(1,'Técnico Integrado em Desenvolvimento de Sistemas','INTEGRADO'),
(2,'Técnico Subsequente em Informática','SUBSEQUENTE'),
(3,'Técnico Integrado em Agroindústria','INTEGRADO');
/*!40000 ALTER TABLE `curso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva`
--

DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `id_reserva` int(11) NOT NULL AUTO_INCREMENT,
  `matricula` char(12) NOT NULL,
  `id_cardapio` int(11) NOT NULL,
  `status` enum('RESERVADA','CONSUMIDA','CANCELADA') NOT NULL DEFAULT 'RESERVADA',
  `criada_em` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_reserva`),
  UNIQUE KEY `uq_reserva` (`matricula`,`id_cardapio`),
  KEY `fk_reserva_cardapio` (`id_cardapio`),
  CONSTRAINT `fk_reserva_aluno` FOREIGN KEY (`matricula`) REFERENCES `aluno` (`matricula`) ON DELETE CASCADE,
  CONSTRAINT `fk_reserva_cardapio` FOREIGN KEY (`id_cardapio`) REFERENCES `cardapio` (`id_cardapio`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES
(1,'2026101001',1,'CONSUMIDA','2026-12-18 00:08:55'),
(2,'2026101002',1,'RESERVADA','2026-12-18 00:08:55'),
(3,'2026101003',1,'CANCELADA','2026-12-18 00:08:55'),
(4,'2026201004',2,'RESERVADA','2026-12-18 00:08:55'),
(5,'2026201005',2,'RESERVADA','2026-12-18 00:08:55'),
(6,'2026101006',2,'RESERVADA','2026-12-18 23:33:16'),
(7,'2026101006',3,'CONSUMIDA','2026-12-18 23:34:46'),
(16,'2026101001',4,'CONSUMIDA','2026-12-19 00:11:33');
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'refeitorio_ifs'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-19  0:21:41
