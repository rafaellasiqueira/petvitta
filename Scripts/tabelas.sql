CREATE DATABASE IF NOT EXISTS petvitta;
USE petvitta;

-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: petvitta
-- ------------------------------------------------------
-- Server version	26.7.0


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
-- GTID state at the beginning of the backup 
--

--
-- Table structure for table `auditoria`
--

DROP TABLE IF EXISTS `auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria` (
  `data_hora` datetime(6) DEFAULT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dados_alterados` varchar(1000) DEFAULT NULL,
  `operacao` varchar(255) DEFAULT NULL,
  `usuario` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bandeira`
--

DROP TABLE IF EXISTS `bandeira`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bandeira` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(17) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKft6o5e98e1lgcmva4tqv50ytg` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `carrinho`
--

DROP TABLE IF EXISTS `carrinho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrinho` (
  `cliente_id` bigint NOT NULL,
  `data_congelamento` datetime(6) DEFAULT NULL,
  `data_criacao` datetime(6) NOT NULL,
  `data_expiracao` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK4gkiqedj7wdm2pax3glujvkvg` (`cliente_id`),
  CONSTRAINT `FKd2amlxdq5n5mho547c1338tm6` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cartao`
--

DROP TABLE IF EXISTS `cartao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cartao` (
  `codigo_seguranca` varchar(4) NOT NULL,
  `preferencial` bit(1) NOT NULL,
  `bandeira_id` bigint NOT NULL,
  `cliente_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `numero` varchar(19) NOT NULL,
  `nome_impresso` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9debgayuh27xmfqea983o3q2q` (`bandeira_id`),
  KEY `FKjvbpp9u681gt112ldcpy56idf` (`cliente_id`),
  CONSTRAINT `FK9debgayuh27xmfqea983o3q2q` FOREIGN KEY (`bandeira_id`) REFERENCES `bandeira` (`id`),
  CONSTRAINT `FKjvbpp9u681gt112ldcpy56idf` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cartao_compra`
--

DROP TABLE IF EXISTS `cartao_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cartao_compra` (
  `codigo_seguranca` varchar(4) NOT NULL,
  `utilizado` bit(1) NOT NULL,
  `bandeira_id` bigint NOT NULL,
  `cliente_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `numero` varchar(19) NOT NULL,
  `nome_impresso` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKd6xmvwtoxsc4v9agowun7snot` (`bandeira_id`),
  KEY `FKg4kcfgnf8nj1fnh75pkj14den` (`cliente_id`),
  CONSTRAINT `FKd6xmvwtoxsc4v9agowun7snot` FOREIGN KEY (`bandeira_id`) REFERENCES `bandeira` (`id`),
  CONSTRAINT `FKg4kcfgnf8nj1fnh75pkj14den` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `ativo` bit(1) NOT NULL,
  `data_nascimento` date NOT NULL,
  `ranking` int NOT NULL,
  `codigo` varchar(6) NOT NULL,
  `genero_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `motivo_ativacao_id` bigint DEFAULT NULL,
  `motivo_inativacao_id` bigint DEFAULT NULL,
  `tipo_telefone_id` bigint NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `telefone` varchar(15) NOT NULL,
  `senha` varchar(60) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `justificativa_ativacao` varchar(500) DEFAULT NULL,
  `justificativa_inativacao` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKjhug2gvm17hj5sqykqqf3ks01` (`codigo`),
  UNIQUE KEY `UKr1u8010d60num5vc8fp0q1j2a` (`cpf`),
  UNIQUE KEY `UKcmxo70m08n43599l3h0h07cc6` (`email`),
  KEY `FK2jneo30tbxtors16jegervd50` (`genero_id`),
  KEY `FKpa7cg37mi9228rjgt91sey2le` (`motivo_ativacao_id`),
  KEY `FK2211437un9ask2ctfwijs5ini` (`motivo_inativacao_id`),
  KEY `FKfr4ns2xfex8pk83w91wnuvaml` (`tipo_telefone_id`),
  CONSTRAINT `FK2211437un9ask2ctfwijs5ini` FOREIGN KEY (`motivo_inativacao_id`) REFERENCES `motivo_inativacao` (`id`),
  CONSTRAINT `FK2jneo30tbxtors16jegervd50` FOREIGN KEY (`genero_id`) REFERENCES `genero` (`id`),
  CONSTRAINT `FKfr4ns2xfex8pk83w91wnuvaml` FOREIGN KEY (`tipo_telefone_id`) REFERENCES `tipo_telefone` (`id`),
  CONSTRAINT `FKpa7cg37mi9228rjgt91sey2le` FOREIGN KEY (`motivo_ativacao_id`) REFERENCES `motivo_ativacao` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cliente_cupom`
--

DROP TABLE IF EXISTS `cliente_cupom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_cupom` (
  `cliente_id` bigint NOT NULL,
  `cupom_id` bigint NOT NULL,
  KEY `FKj1du23b00w8vqwdbxf6upbvs7` (`cupom_id`),
  KEY `FKcxsjrxbe1bp8sgp8h97gc0iut` (`cliente_id`),
  CONSTRAINT `FKcxsjrxbe1bp8sgp8h97gc0iut` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`),
  CONSTRAINT `FKj1du23b00w8vqwdbxf6upbvs7` FOREIGN KEY (`cupom_id`) REFERENCES `cupom` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `conversa`
--

DROP TABLE IF EXISTS `conversa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversa` (
  `cliente_id` bigint DEFAULT NULL,
  `data_criacao` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  KEY `FKc5igtd20djuv8orjb7rwbwxve` (`cliente_id`),
  CONSTRAINT `FKc5igtd20djuv8orjb7rwbwxve` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cupom`
--

DROP TABLE IF EXISTS `cupom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cupom` (
  `ativo` bit(1) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo_cupom_id` bigint NOT NULL,
  `validade` datetime(6) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK3kcmt1d0xxfdloitavaeescse` (`codigo`),
  KEY `FKosf20jvmuypsmguye0fpj1xft` (`tipo_cupom_id`),
  CONSTRAINT `FKosf20jvmuypsmguye0fpj1xft` FOREIGN KEY (`tipo_cupom_id`) REFERENCES `tipo_cupom` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `endereco`
--

DROP TABLE IF EXISTS `endereco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `endereco` (
  `cliente_id` bigint NOT NULL,
  `estado_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo_endereco_id` bigint NOT NULL,
  `tipo_logradouro_id` bigint NOT NULL,
  `tipo_residencia_id` bigint NOT NULL,
  `cep` varchar(9) NOT NULL,
  `nome_identificacao` varchar(20) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `pais` varchar(50) NOT NULL,
  `bairro` varchar(150) NOT NULL,
  `cidade` varchar(150) NOT NULL,
  `logradouro` varchar(150) NOT NULL,
  `observacoes` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK8s7ivtl4foyhrfam9xqom73n9` (`cliente_id`),
  KEY `FKkkjjxdwdqd6orj4wyixekho8b` (`estado_id`),
  KEY `FK1abhsjfuk2nbt43k1qyva8vbv` (`tipo_endereco_id`),
  KEY `FKqflq0b9s11q92o18hbu3fcf2h` (`tipo_logradouro_id`),
  KEY `FKsw2b85mbq75wbh4vh7vsngh04` (`tipo_residencia_id`),
  CONSTRAINT `FK1abhsjfuk2nbt43k1qyva8vbv` FOREIGN KEY (`tipo_endereco_id`) REFERENCES `tipo_endereco` (`id`),
  CONSTRAINT `FK8s7ivtl4foyhrfam9xqom73n9` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`),
  CONSTRAINT `FKkkjjxdwdqd6orj4wyixekho8b` FOREIGN KEY (`estado_id`) REFERENCES `estado` (`id`),
  CONSTRAINT `FKqflq0b9s11q92o18hbu3fcf2h` FOREIGN KEY (`tipo_logradouro_id`) REFERENCES `tipo_logradouro` (`id`),
  CONSTRAINT `FKsw2b85mbq75wbh4vh7vsngh04` FOREIGN KEY (`tipo_residencia_id`) REFERENCES `tipo_residencia` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `endereco_compra`
--

DROP TABLE IF EXISTS `endereco_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `endereco_compra` (
  `utilizado` bit(1) NOT NULL,
  `cliente_id` bigint NOT NULL,
  `estado_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo_endereco_id` bigint NOT NULL,
  `tipo_logradouro_id` bigint NOT NULL,
  `tipo_residencia_id` bigint NOT NULL,
  `cep` varchar(9) NOT NULL,
  `nome_identificacao` varchar(20) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `pais` varchar(50) NOT NULL,
  `bairro` varchar(150) NOT NULL,
  `cidade` varchar(150) NOT NULL,
  `logradouro` varchar(150) NOT NULL,
  `observacoes` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKsekvrk4wmb077icbxnxdv2qyy` (`cliente_id`),
  KEY `FK1fs27uru24hccxlstyvndogg0` (`estado_id`),
  KEY `FKanuxucbu5wdx6lh67n5y2b8qw` (`tipo_endereco_id`),
  KEY `FK5yekt450of9yhi4hdp4kktm2k` (`tipo_logradouro_id`),
  KEY `FK5s3dmdhq296s2m2oh8qk41vns` (`tipo_residencia_id`),
  CONSTRAINT `FK1fs27uru24hccxlstyvndogg0` FOREIGN KEY (`estado_id`) REFERENCES `estado` (`id`),
  CONSTRAINT `FK5s3dmdhq296s2m2oh8qk41vns` FOREIGN KEY (`tipo_residencia_id`) REFERENCES `tipo_residencia` (`id`),
  CONSTRAINT `FK5yekt450of9yhi4hdp4kktm2k` FOREIGN KEY (`tipo_logradouro_id`) REFERENCES `tipo_logradouro` (`id`),
  CONSTRAINT `FKanuxucbu5wdx6lh67n5y2b8qw` FOREIGN KEY (`tipo_endereco_id`) REFERENCES `tipo_endereco` (`id`),
  CONSTRAINT `FKsekvrk4wmb077icbxnxdv2qyy` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `especie`
--

DROP TABLE IF EXISTS `especie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `especie` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(8) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKo09ublm7rkgay9edso3rpmmpt` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `estado`
--

DROP TABLE IF EXISTS `estado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estado` (
  `sigla` varchar(2) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKpw4erk59cah8l9fqtecanxfu6` (`sigla`),
  UNIQUE KEY `UKgfot2y0318rs8hc74ppp0n87p` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `faixa_etaria`
--

DROP TABLE IF EXISTS `faixa_etaria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faixa_etaria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(8) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKcffj0p9ug690s0x9vpf12t4dq` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `forma_apresentacao`
--

DROP TABLE IF EXISTS `forma_apresentacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `forma_apresentacao` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(22) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKf6fger5obufsi4c76u9mn9837` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fornecedor`
--

DROP TABLE IF EXISTS `fornecedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fornecedor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome_fantasia` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `genero`
--

DROP TABLE IF EXISTS `genero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genero` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKt52wxt385kqggv5pxlwqulmdg` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `grupo_precificacao`
--

DROP TABLE IF EXISTS `grupo_precificacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupo_precificacao` (
  `percentual` decimal(38,2) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKmbc4kyjmmtbajgvhj9njt10qc` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `item_carrinho`
--

DROP TABLE IF EXISTS `item_carrinho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_carrinho` (
  `quantidade` int NOT NULL,
  `carrinho_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `variacao_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKr3dusq21jhlttwc4hanxhlbua` (`carrinho_id`),
  KEY `FKd1j37bc09qufymg4nksdtxygd` (`variacao_id`),
  CONSTRAINT `FKd1j37bc09qufymg4nksdtxygd` FOREIGN KEY (`variacao_id`) REFERENCES `variacao_produto` (`id`),
  CONSTRAINT `FKr3dusq21jhlttwc4hanxhlbua` FOREIGN KEY (`carrinho_id`) REFERENCES `carrinho` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `item_pedido`
--

DROP TABLE IF EXISTS `item_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido` (
  `quantidade` int NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint NOT NULL,
  `variacao_produto_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK60ym08cfoysa17wrn1swyiuda` (`pedido_id`),
  KEY `FKff0qdy3toibyvjsw6lqmg0qpa` (`variacao_produto_id`),
  CONSTRAINT `FK60ym08cfoysa17wrn1swyiuda` FOREIGN KEY (`pedido_id`) REFERENCES `pedido` (`id`),
  CONSTRAINT `FKff0qdy3toibyvjsw6lqmg0qpa` FOREIGN KEY (`variacao_produto_id`) REFERENCES `variacao_produto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `item_troca`
--

DROP TABLE IF EXISTS `item_troca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_troca` (
  `quantidade` int NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `item_pedido_id` bigint NOT NULL,
  `troca_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKcbbs6lvjynowlxq1h7f7dqkl5` (`item_pedido_id`),
  KEY `FKllwhc396m73wntn029v5y0bh6` (`troca_id`),
  CONSTRAINT `FKcbbs6lvjynowlxq1h7f7dqkl5` FOREIGN KEY (`item_pedido_id`) REFERENCES `item_pedido` (`id`),
  CONSTRAINT `FKllwhc396m73wntn029v5y0bh6` FOREIGN KEY (`troca_id`) REFERENCES `troca` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mensagem`
--

DROP TABLE IF EXISTS `mensagem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mensagem` (
  `conversa_id` bigint DEFAULT NULL,
  `data_envio` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `avaliacao` varchar(10) DEFAULT NULL,
  `conteudo` text NOT NULL,
  `remetente` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKc4wr60fmbp841ipcdr9h0m17v` (`conversa_id`),
  CONSTRAINT `FKc4wr60fmbp841ipcdr9h0m17v` FOREIGN KEY (`conversa_id`) REFERENCES `conversa` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `modelo_versao`
--

DROP TABLE IF EXISTS `modelo_versao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `modelo_versao` (
  `qtd_compras` int DEFAULT NULL,
  `qtd_feedbacks` int DEFAULT NULL,
  `qtd_feedbacks_novos` int DEFAULT NULL,
  `qtd_recomendacoes` int DEFAULT NULL,
  `data_treinamento` datetime(6) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `motivo_ativacao`
--

DROP TABLE IF EXISTS `motivo_ativacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `motivo_ativacao` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(27) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKc2t738yrgxfsjlmurhsf2xbw5` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `motivo_inativacao`
--

DROP TABLE IF EXISTS `motivo_inativacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `motivo_inativacao` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKme2sb00r9u3qg5jti66capt8k` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `motivo_troca`
--

DROP TABLE IF EXISTS `motivo_troca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `motivo_troca` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKkhm3n49ef61j2e34jhjxamqwp` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `notificacao`
--

DROP TABLE IF EXISTS `notificacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacao` (
  `lida` bit(1) DEFAULT NULL,
  `cliente_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `troca_id` bigint DEFAULT NULL,
  `mensagem` varchar(500) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK402wx1e01s1tsmwtyujkpsl7k` (`cliente_id`),
  KEY `FK1a2xemvo7wpi6nwgpk4sup547` (`troca_id`),
  CONSTRAINT `FK1a2xemvo7wpi6nwgpk4sup547` FOREIGN KEY (`troca_id`) REFERENCES `troca` (`id`),
  CONSTRAINT `FK402wx1e01s1tsmwtyujkpsl7k` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pagamento`
--

DROP TABLE IF EXISTS `pagamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagamento` (
  `valor` decimal(38,2) NOT NULL,
  `cartao_compra_id` bigint DEFAULT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `pedido_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKm9084wiv8gy2bwarxisfjlw7t` (`cartao_compra_id`),
  KEY `FKthad9tkw4188hb3qo1lm5ueb0` (`pedido_id`),
  CONSTRAINT `FKm9084wiv8gy2bwarxisfjlw7t` FOREIGN KEY (`cartao_compra_id`) REFERENCES `cartao_compra` (`id`),
  CONSTRAINT `FKthad9tkw4188hb3qo1lm5ueb0` FOREIGN KEY (`pedido_id`) REFERENCES `pedido` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `desconto` decimal(38,2) NOT NULL,
  `frete` decimal(38,2) NOT NULL,
  `subtotal` decimal(38,2) NOT NULL,
  `total` decimal(38,2) NOT NULL,
  `codigo` varchar(6) NOT NULL,
  `cliente_id` bigint NOT NULL,
  `data` datetime(6) NOT NULL,
  `data_aprovacao` datetime(6) DEFAULT NULL,
  `data_cancelamento` datetime(6) DEFAULT NULL,
  `data_entrega` datetime(6) DEFAULT NULL,
  `data_previsao_entrega` datetime(6) DEFAULT NULL,
  `data_reprovacao_pagamento` datetime(6) DEFAULT NULL,
  `endereco_compra_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `status_pedido_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKp6h3xykm0g7lqxwbo6suwqujj` (`codigo`),
  KEY `FK30s8j2ktpay6of18lbyqn3632` (`cliente_id`),
  KEY `FKow71fsaisff3ife04rnugpgnp` (`endereco_compra_id`),
  KEY `FKgvcq43lm85pf903hed71fmcdf` (`status_pedido_id`),
  CONSTRAINT `FK30s8j2ktpay6of18lbyqn3632` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`),
  CONSTRAINT `FKgvcq43lm85pf903hed71fmcdf` FOREIGN KEY (`status_pedido_id`) REFERENCES `status_pedido` (`id`),
  CONSTRAINT `FKow71fsaisff3ife04rnugpgnp` FOREIGN KEY (`endereco_compra_id`) REFERENCES `endereco_compra` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pedido_cupom`
--

DROP TABLE IF EXISTS `pedido_cupom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_cupom` (
  `cupom_id` bigint NOT NULL,
  `pedido_id` bigint NOT NULL,
  KEY `FKs5yi8jnl1nutk6r3qscla6uhu` (`cupom_id`),
  KEY `FK3xn3fd4312mwt7aevqv560na1` (`pedido_id`),
  CONSTRAINT `FK3xn3fd4312mwt7aevqv560na1` FOREIGN KEY (`pedido_id`) REFERENCES `pedido` (`id`),
  CONSTRAINT `FKs5yi8jnl1nutk6r3qscla6uhu` FOREIGN KEY (`cupom_id`) REFERENCES `cupom` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `petisco`
--

DROP TABLE IF EXISTS `petisco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `petisco` (
  `produto_id` bigint NOT NULL,
  `tipo_petisco_id` bigint NOT NULL,
  PRIMARY KEY (`produto_id`),
  KEY `FK7r1t1mo6h4pxq1g6qacus5hvw` (`tipo_petisco_id`),
  CONSTRAINT `FK7r1t1mo6h4pxq1g6qacus5hvw` FOREIGN KEY (`tipo_petisco_id`) REFERENCES `tipo_petisco` (`id`),
  CONSTRAINT `FKcji0iudul8j9kd6n0abv76dju` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `porte`
--

DROP TABLE IF EXISTS `porte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `porte` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(8) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKdulemrs3j0b7whi0bkojh62ew` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `produto`
--

DROP TABLE IF EXISTS `produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto` (
  `ativo` bit(1) NOT NULL,
  `contem_gluten` bit(1) NOT NULL,
  `contem_transgenico` bit(1) NOT NULL,
  `codigo_produto` varchar(6) NOT NULL,
  `fornecedor_id` bigint NOT NULL,
  `grupo_precificacao_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo_barras` varchar(13) NOT NULL,
  `tipo_produto` varchar(31) NOT NULL,
  `marca` varchar(100) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` varchar(2000) NOT NULL,
  `imagem_url` varchar(2048) NOT NULL,
  `composicao_nutricional` varchar(3000) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKedkojq9qfk6nbkhqnx7ythtix` (`codigo_produto`),
  UNIQUE KEY `UK4lbdi5d3x5u70wuhqo1nvg98i` (`codigo_barras`),
  KEY `FKo6c1dbi17sempey5dpnx6ovrj` (`fornecedor_id`),
  KEY `FKqy72bewdayr2hkqhkw35l4dcm` (`grupo_precificacao_id`),
  CONSTRAINT `FKo6c1dbi17sempey5dpnx6ovrj` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedor` (`id`),
  CONSTRAINT `FKqy72bewdayr2hkqhkw35l4dcm` FOREIGN KEY (`grupo_precificacao_id`) REFERENCES `grupo_precificacao` (`id`),
  CONSTRAINT `produto_chk_1` CHECK ((`tipo_produto` in (_utf8mb4'Produto',_utf8mb4'PETISCO',_utf8mb4'RACAO',_utf8mb4'SUPLEMENTO')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `produto_especie`
--

DROP TABLE IF EXISTS `produto_especie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_especie` (
  `especie_id` bigint NOT NULL,
  `produto_id` bigint NOT NULL,
  KEY `FKrmsmyedhndka4dwhg1yt8tk7p` (`especie_id`),
  KEY `FKflcst4fqhcax7cqddcbpj9gwd` (`produto_id`),
  CONSTRAINT `FKflcst4fqhcax7cqddcbpj9gwd` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`),
  CONSTRAINT `FKrmsmyedhndka4dwhg1yt8tk7p` FOREIGN KEY (`especie_id`) REFERENCES `especie` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `produto_faixa_etaria`
--

DROP TABLE IF EXISTS `produto_faixa_etaria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_faixa_etaria` (
  `faixa_etaria_id` bigint NOT NULL,
  `produto_id` bigint NOT NULL,
  KEY `FKexlobewo8lo97g3o0bgayfcls` (`faixa_etaria_id`),
  KEY `FK7c1rhl61ybr56xgj9ua6cdwx1` (`produto_id`),
  CONSTRAINT `FK7c1rhl61ybr56xgj9ua6cdwx1` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`),
  CONSTRAINT `FKexlobewo8lo97g3o0bgayfcls` FOREIGN KEY (`faixa_etaria_id`) REFERENCES `faixa_etaria` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `produto_porte`
--

DROP TABLE IF EXISTS `produto_porte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_porte` (
  `porte_id` bigint NOT NULL,
  `produto_id` bigint NOT NULL,
  KEY `FKl6ssh7qroqiy9dick254ta900` (`porte_id`),
  KEY `FK4w00qoo38bb0crexn6ei2slye` (`produto_id`),
  CONSTRAINT `FK4w00qoo38bb0crexn6ei2slye` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`),
  CONSTRAINT `FKl6ssh7qroqiy9dick254ta900` FOREIGN KEY (`porte_id`) REFERENCES `porte` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `produto_sabor`
--

DROP TABLE IF EXISTS `produto_sabor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto_sabor` (
  `produto_id` bigint NOT NULL,
  `sabor_id` bigint NOT NULL,
  KEY `FKkedo9jnjm1g4n9i8uaprs6rqx` (`sabor_id`),
  KEY `FKhnr37qdaovn2um3wcjeddx84x` (`produto_id`),
  CONSTRAINT `FKhnr37qdaovn2um3wcjeddx84x` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`),
  CONSTRAINT `FKkedo9jnjm1g4n9i8uaprs6rqx` FOREIGN KEY (`sabor_id`) REFERENCES `sabor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `quantidade_recomendada`
--

DROP TABLE IF EXISTS `quantidade_recomendada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quantidade_recomendada` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `produto_id` bigint NOT NULL,
  `peso_animal` varchar(50) NOT NULL,
  `quantidade_recomendada` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK20hmcghv9518c6s7iohh1qv9a` (`produto_id`),
  CONSTRAINT `FK20hmcghv9518c6s7iohh1qv9a` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `racao`
--

DROP TABLE IF EXISTS `racao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `racao` (
  `produto_id` bigint NOT NULL,
  `tamanho_grao_id` bigint NOT NULL,
  `tipo_racao_id` bigint NOT NULL,
  PRIMARY KEY (`produto_id`),
  KEY `FKeq30i461fd2ysaxwnc6j0uc0j` (`tamanho_grao_id`),
  KEY `FKe0ann5f1nsovdcv93jcxf3fxk` (`tipo_racao_id`),
  CONSTRAINT `FKe0ann5f1nsovdcv93jcxf3fxk` FOREIGN KEY (`tipo_racao_id`) REFERENCES `tipo_racao` (`id`),
  CONSTRAINT `FKeq30i461fd2ysaxwnc6j0uc0j` FOREIGN KEY (`tamanho_grao_id`) REFERENCES `tamanho_grao` (`id`),
  CONSTRAINT `FKpqs0krolmf2glugw86l40p04b` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `recomendacao_cliente`
--

DROP TABLE IF EXISTS `recomendacao_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recomendacao_cliente` (
  `score` double NOT NULL,
  `cliente_id` bigint NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `modelo_versao_id` bigint NOT NULL,
  `produto_id` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sabor`
--

DROP TABLE IF EXISTS `sabor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sabor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKmsqy35txtsqd6mv379gpdkbvi` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `status_pedido`
--

DROP TABLE IF EXISTS `status_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_pedido` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKmvalg7edf82g9o1m8ngo5wpp5` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `status_troca`
--

DROP TABLE IF EXISTS `status_troca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_troca` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKhoi86urn20w7vk6o987x28slr` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `suplemento`
--

DROP TABLE IF EXISTS `suplemento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suplemento` (
  `forma_apresentacao_id` bigint NOT NULL,
  `produto_id` bigint NOT NULL,
  PRIMARY KEY (`produto_id`),
  KEY `FKmtihwk1lny6xqk39cerkrwhbj` (`forma_apresentacao_id`),
  CONSTRAINT `FK61j15fs995d61ikk9xg2vtr7` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`),
  CONSTRAINT `FKmtihwk1lny6xqk39cerkrwhbj` FOREIGN KEY (`forma_apresentacao_id`) REFERENCES `forma_apresentacao` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tamanho_grao`
--

DROP TABLE IF EXISTS `tamanho_grao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tamanho_grao` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(8) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKos0w46wvt7y0bvnc6wdmq2uto` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_cupom`
--

DROP TABLE IF EXISTS `tipo_cupom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_cupom` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK7k7jnvnn3r9968q3ymh19dioc` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_endereco`
--

DROP TABLE IF EXISTS `tipo_endereco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_endereco` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(19) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKpfit9jvo9ec3kwu9kwr3dglt5` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_logradouro`
--

DROP TABLE IF EXISTS `tipo_logradouro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_logradouro` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKjuom2g9xd1rjwbkee8sdukijn` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_petisco`
--

DROP TABLE IF EXISTS `tipo_petisco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_petisco` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKcvyp6t8l6vuhlbbrddo7woso4` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_racao`
--

DROP TABLE IF EXISTS `tipo_racao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_racao` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK4k5h026qwj0ors8s5v0yl4ymx` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_residencia`
--

DROP TABLE IF EXISTS `tipo_residencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_residencia` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `descricao` varchar(15) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK3fph8sbpdavwd8a3vk1r7dvmv` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tipo_telefone`
--

DROP TABLE IF EXISTS `tipo_telefone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_telefone` (
  `descricao` varchar(7) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKfwt08625ytx2gp3rnu0adp9hf` (`descricao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `troca`
--

DROP TABLE IF EXISTS `troca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `troca` (
  `codigo` varchar(6) NOT NULL,
  `cliente_id` bigint NOT NULL,
  `data_aprovacao` datetime(6) DEFAULT NULL,
  `data_enviado` datetime(6) DEFAULT NULL,
  `data_recebido` datetime(6) DEFAULT NULL,
  `data_reprovacao` datetime(6) DEFAULT NULL,
  `data_solicitacao` datetime(6) NOT NULL,
  `data_trocado` datetime(6) DEFAULT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `motivo_troca_id` bigint DEFAULT NULL,
  `pedido_id` bigint DEFAULT NULL,
  `status_troca_id` bigint DEFAULT NULL,
  `justificativa_troca` varchar(500) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK55beiryyjen07ltoyou5fk4qn` (`codigo`),
  KEY `FKrm36qdhgchj4wt6y6v8bv66qg` (`cliente_id`),
  KEY `FK91fqwb6nmko9okjtgcoou27pf` (`motivo_troca_id`),
  KEY `FKstyfmfcub9m90i3pk7qintved` (`pedido_id`),
  KEY `FKrukqg85um8witv8wq1t8w0kef` (`status_troca_id`),
  CONSTRAINT `FK91fqwb6nmko9okjtgcoou27pf` FOREIGN KEY (`motivo_troca_id`) REFERENCES `motivo_troca` (`id`),
  CONSTRAINT `FKrm36qdhgchj4wt6y6v8bv66qg` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`),
  CONSTRAINT `FKrukqg85um8witv8wq1t8w0kef` FOREIGN KEY (`status_troca_id`) REFERENCES `status_troca` (`id`),
  CONSTRAINT `FKstyfmfcub9m90i3pk7qintved` FOREIGN KEY (`pedido_id`) REFERENCES `pedido` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `variacao_produto`
--

DROP TABLE IF EXISTS `variacao_produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `variacao_produto` (
  `estoque_atual` int NOT NULL,
  `valor_custo` decimal(38,2) NOT NULL,
  `valor_venda` decimal(38,2) NOT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `produto_id` bigint NOT NULL,
  `tamanho` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKng5bvrvec5d6ul7lev0dm7tt3` (`produto_id`),
  CONSTRAINT `FKng5bvrvec5d6ul7lev0dm7tt3` FOREIGN KEY (`produto_id`) REFERENCES `produto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 17:45:08
