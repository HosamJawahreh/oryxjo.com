mysqldump: [Warning] Using a password on the command line interface can be insecure.
-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: oryx
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.5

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
-- Table structure for table `blog_blog_categories`
--

DROP TABLE IF EXISTS `blog_blog_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_blog_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `blog_id` bigint unsigned NOT NULL,
  `blog_category_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_blog_categories_blog_id_foreign` (`blog_id`),
  KEY `blog_blog_categories_blog_category_id_foreign` (`blog_category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_blog_categories`
--

LOCK TABLES `blog_blog_categories` WRITE;
/*!40000 ALTER TABLE `blog_blog_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `blog_blog_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blog_blog_tags`
--

DROP TABLE IF EXISTS `blog_blog_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_blog_tags` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `blog_id` bigint unsigned NOT NULL,
  `blog_tag_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_blog_tags_blog_id_foreign` (`blog_id`),
  KEY `blog_blog_tags_blog_tag_id_foreign` (`blog_tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_blog_tags`
--

LOCK TABLES `blog_blog_tags` WRITE;
/*!40000 ALTER TABLE `blog_blog_tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `blog_blog_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blog_categories`
--

DROP TABLE IF EXISTS `blog_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `order` bigint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_categories_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_categories`
--

LOCK TABLES `blog_categories` WRITE;
/*!40000 ALTER TABLE `blog_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `blog_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blog_metas`
--

DROP TABLE IF EXISTS `blog_metas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_metas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `blog_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_metas_blog_id_foreign` (`blog_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_metas`
--

LOCK TABLES `blog_metas` WRITE;
/*!40000 ALTER TABLE `blog_metas` DISABLE KEYS */;
INSERT INTO `blog_metas` VALUES (1,1,'w3_blog_options','a:12:{s:11:\"post_layout\";s:13:\"post_standard\";s:22:\"post_type_quote_author\";s:11:\"Author Name\";s:20:\"post_type_quote_text\";s:10:\"Quote Text\";s:17:\"post_show_sidebar\";s:1:\"0\";s:19:\"post_sidebar_layout\";s:13:\"sidebar_right\";s:14:\"featured_image\";s:1:\"0\";s:15:\"post_pagination\";s:1:\"0\";s:19:\"post_header_setting\";s:13:\"theme_default\";s:17:\"post_header_style\";s:8:\"header_1\";s:19:\"post_footer_setting\";s:13:\"theme_default\";s:14:\"post_footer_on\";s:1:\"1\";s:17:\"post_footer_style\";s:17:\"footer_template_1\";}','2026-11-12 00:16:06','2026-11-12 00:16:06'),(2,2,'cpt_label','Widgets',NULL,NULL),(3,2,'cpt_name','widgets',NULL,NULL),(4,2,'cpt_singular_name','Widget',NULL,NULL),(5,2,'cpt_description','',NULL,NULL),(6,2,'cpt_public','1',NULL,NULL),(7,2,'cpt_show_ui','1',NULL,NULL),(8,2,'cpt_show_in_menu','0',NULL,NULL),(9,2,'cpt_icon_slug','',NULL,NULL),(10,2,'cpt_supports','a:3:{i:0;s:5:\"Title\";i:1;s:6:\"Editor\";i:2;s:4:\"Slug\";}',NULL,NULL),(11,2,'cpt_builtin_taxonomies','a:1:{i:0;s:10:\"Categories\";}',NULL,NULL),(12,3,'cpt_label','Sidebars',NULL,NULL),(13,3,'cpt_name','sidebars',NULL,NULL),(14,3,'cpt_singular_name','Sidebar',NULL,NULL),(15,3,'cpt_description','',NULL,NULL),(16,3,'cpt_public','1',NULL,NULL),(17,3,'cpt_show_ui','1',NULL,NULL),(18,3,'cpt_show_in_menu','0',NULL,NULL),(19,3,'cpt_icon_slug','',NULL,NULL),(20,3,'cpt_supports','a:3:{i:0;s:5:\"Title\";i:1;s:6:\"Editor\";i:2;s:4:\"Slug\";}',NULL,NULL),(21,3,'cpt_builtin_taxonomies','a:1:{i:0;s:10:\"Categories\";}',NULL,NULL),(22,4,'is_draft','0','2026-11-12 00:53:32','2026-11-12 00:53:32'),(23,5,'is_draft','0','2026-11-12 00:53:32','2026-11-12 00:53:32'),(24,6,'is_draft','0','2026-11-12 00:53:32','2026-11-12 00:53:32'),(25,7,'is_draft','0','2026-11-12 00:53:32','2026-11-12 00:53:32'),(26,8,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(27,9,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(28,10,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(29,11,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(30,12,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(31,13,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(32,14,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(33,15,'industry_tag','Telecom','2026-11-12 00:53:32','2026-11-12 00:53:32'),(34,16,'industry_tag','Government','2026-11-12 00:53:32','2026-11-12 00:53:32'),(35,17,'industry_tag','Enterprise','2026-11-12 00:53:32','2026-11-12 00:53:32');
/*!40000 ALTER TABLE `blog_metas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blog_seos`
--

DROP TABLE IF EXISTS `blog_seos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_seos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `blog_id` bigint unsigned NOT NULL,
  `page_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` text COLLATE utf8mb4_unicode_ci,
  `meta_descriptions` longtext COLLATE utf8mb4_unicode_ci,
  `blog_url` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_seos_blog_id_foreign` (`blog_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_seos`
--

LOCK TABLES `blog_seos` WRITE;
/*!40000 ALTER TABLE `blog_seos` DISABLE KEYS */;
INSERT INTO `blog_seos` VALUES (1,4,'Cloud & Infrastructure | ORYX','ORYX, Cloud & Infrastructure','Cloud & Infrastructure',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(2,5,'Telecom & Network Solutions | ORYX','ORYX, Telecom & Network Solutions','Telecom & Network Solutions',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(3,6,'Cybersecurity & Digital Resilience | ORYX','ORYX, Cybersecurity & Digital Resilience','Cybersecurity & Digital Resilience',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(4,7,'Digital Transformation & Managed Services | ORYX','ORYX, Digital Transformation & Managed Services','Digital Transformation & Managed Services',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(5,8,'Technical Rollout, Installation & Integration | ORYX','ORYX, Technical Rollout, Installation & Integration','Technical Rollout, Installation & Integration',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(6,9,'Technical Operations & Maintenance | ORYX','ORYX, Technical Operations & Maintenance','Technical Operations & Maintenance',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(7,10,'Supply & Logistics | ORYX','ORYX, Supply & Logistics','Supply & Logistics',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(8,11,'Technical Acceptance & Quality Assurance | ORYX','ORYX, Technical Acceptance & Quality Assurance','Technical Acceptance & Quality Assurance',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(9,12,'Technical Design, Network Planning & Optimization | ORYX','ORYX, Technical Design, Network Planning & Optimization','Technical Design, Network Planning & Optimization',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(10,13,'Environmental, Health & Safety | ORYX','ORYX, Environmental, Health & Safety','Environmental, Health & Safety',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32'),(11,14,'Professional Consulting Services | ORYX','ORYX, Professional Consulting Services','Professional Consulting Services',NULL,'2026-11-12 00:53:32','2026-11-12 00:53:32');
/*!40000 ALTER TABLE `blog_seos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blog_tags`
--

DROP TABLE IF EXISTS `blog_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_tags` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_tags_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_tags`
--

LOCK TABLES `blog_tags` WRITE;
/*!40000 ALTER TABLE `blog_tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `blog_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blogs`
--

DROP TABLE IF EXISTS `blogs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blogs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT '0',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  `comment` tinyint DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1 => Published, 2 => Draft, 3 => Trash, 4 => Private, 5 => Pending',
  `post_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'blog',
  `visibility` enum('Pu','PP','Pr') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Pu => Public, PP => Password Protected, Pr => Private',
  `publish_on` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blogs`
--

LOCK TABLES `blogs` WRITE;
/*!40000 ALTER TABLE `blogs` DISABLE KEYS */;
INSERT INTO `blogs` VALUES (1,1,'Hello World','hello-world','Welcome to W3CMS! This is your first post. You can easily edit or delete it, and start creating your content. W3CMS is a flexible, easy-to-use Content Management System built on the powerful Laravel framework, designed to help you build dynamic and scalable websites with ease. Customize your site, manage your content, and explore a variety of features to enhance your web development experience. Happy writing!','Welcome to W3CMS! This is your first post. You can easily edit or delete it, and start creating your content.',1,NULL,0,'blog','Pu','2026-11-12 03:16:06','2026-11-12 00:16:06','2026-11-12 00:55:15'),(2,NULL,'Widgets','widgets',NULL,NULL,NULL,NULL,0,'cpt','Pu','2026-11-12 03:16:11','2026-11-12 00:16:11','2026-11-12 00:55:15'),(3,NULL,'Sidebars','sidebars',NULL,NULL,NULL,NULL,0,'cpt','Pu','2026-11-12 03:16:11','2026-11-12 00:16:11','2026-11-12 00:55:15'),(4,1,'Cloud & Infrastructure','cloud-infrastructure','<p>Editable service summary. Managed in W3CMS admin.</p>','Cloud & Infrastructure',0,NULL,1,'service','Pu','2026-11-12 03:44:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(5,1,'Telecom & Network Solutions','telecom-network','<p>Editable service summary. Managed in W3CMS admin.</p>','Telecom & Network Solutions',0,NULL,1,'service','Pu','2026-11-12 03:45:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(6,1,'Cybersecurity & Digital Resilience','cybersecurity','<p>Editable service summary. Managed in W3CMS admin.</p>','Cybersecurity & Digital Resilience',0,NULL,1,'service','Pu','2026-11-12 03:46:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(7,1,'Digital Transformation & Managed Services','digital-transformation','<p>Editable service summary. Managed in W3CMS admin.</p>','Digital Transformation & Managed Services',0,NULL,1,'service','Pu','2026-11-12 03:47:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(8,1,'Technical Rollout, Installation & Integration','technical-rollout','<p>Editable service summary. Managed in W3CMS admin.</p>','Technical Rollout, Installation & Integration',0,NULL,1,'service','Pu','2026-11-12 03:48:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(9,1,'Technical Operations & Maintenance','technical-operations','<p>Editable service summary. Managed in W3CMS admin.</p>','Technical Operations & Maintenance',0,NULL,1,'service','Pu','2026-11-12 03:49:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(10,1,'Supply & Logistics','supply-logistics','<p>Editable service summary. Managed in W3CMS admin.</p>','Supply & Logistics',0,NULL,1,'service','Pu','2026-11-12 03:50:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(11,1,'Technical Acceptance & Quality Assurance','technical-acceptance','<p>Editable service summary. Managed in W3CMS admin.</p>','Technical Acceptance & Quality Assurance',0,NULL,1,'service','Pu','2026-11-12 03:51:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(12,1,'Technical Design, Network Planning & Optimization','technical-design','<p>Editable service summary. Managed in W3CMS admin.</p>','Technical Design, Network Planning & Optimization',0,NULL,1,'service','Pu','2026-11-12 03:52:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(13,1,'Environmental, Health & Safety','ehs','<p>Editable service summary. Managed in W3CMS admin.</p>','Environmental, Health & Safety',0,NULL,1,'service','Pu','2026-11-12 03:53:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(14,1,'Professional Consulting Services','professional-consulting','<p>Editable service summary. Managed in W3CMS admin.</p>','Professional Consulting Services',0,NULL,1,'service','Pu','2026-11-12 03:54:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(15,1,'Network Infrastructure Modernization','network-infrastructure-modernization','<p>Case study overview managed in W3CMS.</p>','Network Infrastructure Modernization',0,NULL,1,'project','Pu','2026-11-12 03:45:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(16,1,'Cloud Transformation Program','cloud-transformation-program','<p>Case study overview managed in W3CMS.</p>','Cloud Transformation Program',0,NULL,1,'project','Pu','2026-11-12 03:46:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(17,1,'Managed IT Services and Support','managed-it-services','<p>Case study overview managed in W3CMS.</p>','Managed IT Services and Support',0,NULL,1,'project','Pu','2026-11-12 03:47:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(18,1,'Building Resilient Cloud Foundations','building-resilient-cloud-foundations','<p>Practical guidance for secure and scalable cloud adoption.</p><p>This insight is editable from the W3CMS admin dashboard.</p>','Practical guidance for secure and scalable cloud adoption.',1,NULL,1,'blog','Pu','2026-11-11 03:55:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(19,1,'Modernizing Telecom Networks for Reliability','modernizing-telecom-networks','<p>How network modernization supports critical operations.</p><p>This insight is editable from the W3CMS admin dashboard.</p>','How network modernization supports critical operations.',1,NULL,1,'blog','Pu','2026-11-10 03:55:15','2026-11-12 00:53:32','2026-11-12 00:55:15'),(20,1,'Cyber Resilience for Growing Organizations','cyber-resilience-for-growing-organizations','<p>Controls and practices that protect continuity.</p><p>This insight is editable from the W3CMS admin dashboard.</p>','Controls and practices that protect continuity.',1,NULL,1,'blog','Pu','2026-11-09 03:55:15','2026-11-12 00:53:32','2026-11-12 00:55:15');
/*!40000 ALTER TABLE `blogs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint unsigned DEFAULT '0',
  `object_id` bigint unsigned DEFAULT '0',
  `user_id` bigint unsigned DEFAULT '0',
  `object_type` enum('1','2') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '1 => ''Blog'', 2 => ''Page''',
  `commenter` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `approve` enum('0','1','2','3') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '0 => moderation / pending, 1 => approved, 2 => spam, 3 => trash',
  `browser_agent` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configurations`
--

DROP TABLE IF EXISTS `configurations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configurations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `input_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `editable` tinyint NOT NULL DEFAULT '1',
  `weight` int DEFAULT NULL,
  `params` text COLLATE utf8mb4_unicode_ci,
  `order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configurations`
--

LOCK TABLES `configurations` WRITE;
/*!40000 ALTER TABLE `configurations` DISABLE KEYS */;
INSERT INTO `configurations` VALUES (1,'Site.title','ORYX — Smart Business Solutions',NULL,NULL,'text',1,1,NULL,1),(2,'Site.tagline','Technology Solutions for a Stronger Tomorrow',NULL,NULL,'textarea',1,2,NULL,2),(3,'Site.email','info@oryxjo.com',NULL,NULL,'text',1,3,NULL,3),(4,'Site.copyright','© 2026 ORYX. All rights reserved.','Copyright Text',NULL,'text',1,4,NULL,4),(5,'Site.contact','+962 7 7737 4759',NULL,NULL,'text',1,5,NULL,5),(6,'Site.menu_location','a:5:{s:7:\"primary\";a:2:{s:5:\"title\";s:23:\"Desktop Horizontal Menu\";s:4:\"menu\";s:1:\"1\";}s:8:\"expanded\";a:2:{s:5:\"title\";s:21:\"Desktop Expanded Menu\";s:4:\"menu\";s:0:\"\";}s:6:\"mobile\";a:2:{s:5:\"title\";s:11:\"Mobile Menu\";s:4:\"menu\";s:1:\"1\";}s:6:\"footer\";a:2:{s:5:\"title\";s:11:\"Footer Menu\";s:4:\"menu\";s:1:\"2\";}s:6:\"social\";a:2:{s:5:\"title\";s:11:\"Social Menu\";s:4:\"menu\";s:0:\"\";}}','',NULL,'text',0,6,NULL,6),(7,'Site.biography','PEOPLE | TECHNOLOGY | GROWTH',NULL,NULL,'text',1,7,NULL,7),(8,'Site.locale','en','Select Language',NULL,'select',1,8,'en,ar',8),(9,'Site.default_role','Admin',NULL,'Default Role for Newly Created Users',NULL,1,9,NULL,9),(10,'Site.date_format','F j, Y',NULL,NULL,NULL,1,10,NULL,10),(11,'Site.custom_date_format','F j, Y',NULL,NULL,NULL,1,11,NULL,11),(12,'Site.time_format','g:i A',NULL,NULL,NULL,1,12,NULL,12),(13,'Site.custom_time_format','g:i A',NULL,NULL,NULL,1,13,NULL,13),(14,'Site.direction','ltr',NULL,NULL,NULL,1,14,NULL,14),(15,'Writing.editable','1','Enable WYSIWYG editor',NULL,'checkbox',1,15,NULL,15),(16,'Reading.nodes_per_page','20',NULL,NULL,'text',1,16,NULL,16),(17,'Reading.show_on_front','Page',NULL,'Home Page(Landing Page)','radio',1,17,'Post,Page',17),(18,'Reading.home_page','home',NULL,NULL,NULL,1,18,NULL,18),(19,'Reading.blog_page','insights',NULL,NULL,NULL,1,19,NULL,19),(20,'Reading.public_blog_search','0',NULL,NULL,NULL,1,20,NULL,20),(21,'Reading.multi_lang_theme','1',NULL,NULL,NULL,1,21,NULL,21),(22,'Reading.lang_position','Header',NULL,NULL,NULL,1,22,NULL,22),(23,'Reading.language_widgets','6',NULL,NULL,NULL,1,23,NULL,23),(24,'Permalink.settings','/%slug%',NULL,NULL,'text',1,24,NULL,24),(25,'Theme.select_theme','frontend/oryx',NULL,NULL,NULL,1,25,NULL,25),(26,'Theme.select_admin_theme','admin/zenix',NULL,NULL,'text',1,26,NULL,26),(27,'Environment.menu',NULL,NULL,NULL,NULL,0,27,NULL,27),(28,'Discussion.close_comments_days_old','14',NULL,NULL,NULL,1,28,NULL,28),(29,'Discussion.comment_max_links',NULL,NULL,NULL,NULL,1,29,NULL,29),(30,'Discussion.comment_moderation','0',NULL,NULL,NULL,1,30,NULL,30),(31,'Discussion.comment_order','desc',NULL,NULL,NULL,1,31,NULL,31),(32,'Discussion.comment_previously_approved','1',NULL,NULL,NULL,1,32,NULL,32),(33,'Discussion.comment_status','1',NULL,NULL,NULL,1,33,NULL,33),(34,'Discussion.comments_notify','1',NULL,NULL,NULL,1,34,NULL,34),(35,'Discussion.comments_per_page','2',NULL,NULL,NULL,1,35,NULL,35),(36,'Discussion.default_comments_page','newest',NULL,NULL,NULL,1,36,NULL,36),(37,'Discussion.disallowed_comment_keys',NULL,NULL,NULL,NULL,1,37,NULL,37),(38,'Discussion.menu',NULL,NULL,NULL,NULL,1,38,NULL,38),(39,'Discussion.moderation_keys',NULL,NULL,NULL,NULL,1,39,NULL,39),(40,'Discussion.moderation_notify','0',NULL,NULL,NULL,1,40,NULL,40),(41,'Discussion.name_email_require','1',NULL,NULL,NULL,1,41,NULL,41),(42,'Discussion.old_posts_comment_close','0',NULL,NULL,NULL,1,42,NULL,42),(43,'Discussion.page_comments','1',NULL,NULL,NULL,1,43,NULL,43),(44,'Discussion.pingback_flag','0',NULL,NULL,NULL,1,44,NULL,44),(45,'Discussion.pingback_status','0',NULL,NULL,NULL,1,45,NULL,45),(46,'Discussion.registration_comment','0',NULL,NULL,NULL,1,46,NULL,46),(47,'Discussion.save_comments_cookie','0',NULL,NULL,NULL,1,47,NULL,47),(48,'Discussion.show_comments_cookies_opt_in','0',NULL,NULL,NULL,1,48,NULL,48),(49,'Discussion.thread_comments','1',NULL,NULL,NULL,1,49,NULL,49),(50,'Discussion.thread_comments_depth','4',NULL,NULL,NULL,1,50,NULL,50),(51,'Settings.admin_layout_options','{\"typography\":\"poppins\",\"version\":\"light\",\"layout\":\"vertical\",\"primary\":\"color_15\",\"headerBg\":\"color_1\",\"navheaderBg\":\"color_13\",\"sidebarBg\":\"color_13\",\"sidebarStyle\":\"full\",\"sidebarPosition\":\"fixed\",\"headerPosition\":\"fixed\",\"containerLayout\":\"full\",\"direction\":\"ltr\"}',NULL,NULL,NULL,1,51,NULL,51),(52,'Site.w3cms_locale','en',NULL,NULL,NULL,1,NULL,NULL,0),(53,'Settings.admin_layout','1',NULL,NULL,NULL,1,NULL,NULL,0);
/*!40000 ALTER TABLE `configurations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,'Test','User','test@example.com','+962777374759','Hello ORYX','2026-11-12 00:55:27','2026-11-12 00:55:27'),(2,'Premium Test','User','premium@example.com','+962777374759','Testing premium contact form after redesign.','2026-11-12 01:13:17','2026-11-12 01:13:17'),(3,'QA','Bot','qa@example.com','+962777000000','Automated QA contact submission for ORYX.','2026-11-12 01:21:17','2026-11-12 01:21:17');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_field_types`
--

DROP TABLE IF EXISTS `custom_field_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_field_types` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `custom_field_id` bigint unsigned NOT NULL,
  `custom_field_type` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_field_types`
--

LOCK TABLES `custom_field_types` WRITE;
/*!40000 ALTER TABLE `custom_field_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_field_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_fields`
--

DROP TABLE IF EXISTS `custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_fields` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint NOT NULL DEFAULT '0',
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `placeholder` longtext COLLATE utf8mb4_unicode_ci,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `editable` tinyint NOT NULL DEFAULT '1',
  `input_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `params` longtext COLLATE utf8mb4_unicode_ci,
  `required` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_fields`
--

LOCK TABLES `custom_fields` WRITE;
/*!40000 ALTER TABLE `custom_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_metas`
--

DROP TABLE IF EXISTS `custom_metas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_metas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `object_id` bigint NOT NULL,
  `custom_field_type_id` bigint unsigned NOT NULL,
  `custom_field_id` bigint unsigned NOT NULL,
  `value` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_metas`
--

LOCK TABLES `custom_metas` WRITE;
/*!40000 ALTER TABLE `custom_metas` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_metas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `languages`
--

DROP TABLE IF EXISTS `languages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `languages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` char(49) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `language_code` char(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_id` int DEFAULT NULL,
  `country` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_code` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_universal` enum('0','1') COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `is_main` enum('0','1') COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `is_regional` enum('0','1') COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `languages`
--

LOCK TABLES `languages` WRITE;
/*!40000 ALTER TABLE `languages` DISABLE KEYS */;
INSERT INTO `languages` VALUES (1,'English','en',NULL,'United States','US','1','1','0','2026-11-12 03:53:32','2026-11-12 03:53:32'),(2,'Arabic','ar',NULL,'Jordan','JO','1','0','0','2026-11-12 03:53:32','2026-11-12 03:53:32');
/*!40000 ALTER TABLE `languages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint DEFAULT '0',
  `menu_id` bigint unsigned NOT NULL,
  `item_id` bigint DEFAULT '0',
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Page, Link, Category, Post, Tag, Cpt',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `attribute` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_target` tinyint DEFAULT '0',
  `css_classes` text COLLATE utf8mb4_unicode_ci,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `order` bigint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_items_menu_id_foreign` (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
INSERT INTO `menu_items` VALUES (16,0,1,2,'Page','Home','Home',NULL,0,NULL,NULL,0,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(17,0,1,3,'Page','About','About',NULL,0,NULL,NULL,1,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(18,0,1,4,'Page','Solutions','Solutions',NULL,0,NULL,NULL,2,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(19,0,1,16,'Page','Industries','Industries',NULL,0,NULL,NULL,3,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(20,0,1,17,'Page','Our Work','Our Work',NULL,0,NULL,NULL,4,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(21,0,1,18,'Page','Insights','Insights',NULL,0,NULL,NULL,5,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(22,0,1,19,'Page','Locations','Locations',NULL,0,NULL,NULL,6,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(23,0,1,20,'Page','Contact','Contact',NULL,0,NULL,NULL,7,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(24,0,2,3,'Page','About','About',NULL,0,NULL,NULL,0,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(25,0,2,4,'Page','Solutions','Solutions',NULL,0,NULL,NULL,1,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(26,0,2,17,'Page','Our Work','Our Work',NULL,0,NULL,NULL,2,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(27,0,2,19,'Page','Locations','Locations',NULL,0,NULL,NULL,3,'2026-11-12 00:55:15','2026-11-12 00:55:15'),(28,0,2,20,'Page','Contact','Contact',NULL,0,NULL,NULL,4,'2026-11-12 00:55:15','2026-11-12 00:55:15');
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('Admin','User') COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'A => Admin, U => User',
  `order` bigint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menus`
--

LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` VALUES (1,1,'Primary Menu','primary-menu',NULL,1,'2026-11-12 00:16:06','2026-11-12 00:16:06'),(2,1,'Footer Menu','footer-menu',NULL,2,'2026-11-12 00:16:06','2026-11-12 00:16:06');
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2021_08_05_102102_create_custom_fields_table',1),(2,'2021_08_05_102124_create_custom_field_types_table',1),(3,'2021_08_05_102143_create_custom_metas_table',1),(4,'2024_08_17_105608_create_blog_blog_categories_table',1),(5,'2024_08_17_105608_create_blog_blog_tags_table',1),(6,'2024_08_17_105608_create_blog_categories_table',1),(7,'2024_08_17_105608_create_blog_metas_table',1),(8,'2024_08_17_105608_create_blog_seos_table',1),(9,'2024_08_17_105608_create_blog_tags_table',1),(10,'2024_08_17_105608_create_blogs_table',1),(11,'2024_08_17_105608_create_comments_table',1),(12,'2024_08_17_105608_create_configurations_table',1),(13,'2024_08_17_105608_create_contacts_table',1),(14,'2024_08_17_105608_create_failed_jobs_table',1),(15,'2024_08_17_105608_create_languages_table',1),(16,'2024_08_17_105608_create_menu_items_table',1),(17,'2024_08_17_105608_create_menus_table',1),(18,'2024_08_17_105608_create_model_has_permissions_table',1),(19,'2024_08_17_105608_create_model_has_roles_table',1),(20,'2024_08_17_105608_create_notification_config_table',1),(21,'2024_08_17_105608_create_notification_templates_table',1),(22,'2024_08_17_105608_create_notifications_table',1),(23,'2024_08_17_105608_create_page_metas_table',1),(24,'2024_08_17_105608_create_page_seos_table',1),(25,'2024_08_17_105608_create_pages_table',1),(26,'2024_08_17_105608_create_password_resets_table',1),(27,'2024_08_17_105608_create_permissions_table',1),(28,'2024_08_17_105608_create_personal_access_tokens_table',1),(29,'2024_08_17_105608_create_role_has_permissions_table',1),(30,'2024_08_17_105608_create_roles_table',1),(31,'2024_08_17_105608_create_sessions_table',1),(32,'2024_08_17_105608_create_temp_permissions_table',1),(33,'2024_08_17_105608_create_term_relationships_table',1),(34,'2024_08_17_105608_create_terms_table',1),(35,'2024_08_17_105608_create_user_notification_config_table',1),(36,'2024_08_17_105608_create_users_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  `deny` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',1);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_config`
--

DROP TABLE IF EXISTS `notification_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_config` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_model` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notification_types` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Type-A 1- Email Type-B 2-Header Notification 3-Popup Notification 4-Mobile Notification',
  `placeholders` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_config`
--

LOCK TABLES `notification_config` WRITE;
/*!40000 ALTER TABLE `notification_config` DISABLE KEYS */;
INSERT INTO `notification_config` VALUES (1,'Add New Blog','BLOG-ANB','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(2,'Update Blog','BLOG-UB','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(3,'Delete Blog','BLOG-DB','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(4,'Trash Blog','BLOG-TB','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(5,'Add New Blog Category','BLOG-ANBC','BlogCategory','1','<b>BlogCategory Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGCATEGORYTITLE#: Blog category title can display with this placeholder.<br />#BLOGCATEGORYCONTENT#: Blog category content can display with this placeholder.',1,NULL,NULL),(6,'Update Blog Category','BLOG-UBCAT','BlogCategory','1','<b>BlogCategory Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGCATEGORYTITLE#: Blog category title can display with this placeholder.<br />#BLOGCATEGORYCONTENT#: Blog category content can display with this placeholder.',1,NULL,NULL),(7,'Delete Blog Category','BLOG-DBCAT','BlogCategory','1','<b>BlogCategory Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGCATEGORYTITLE#: Blog category title can display with this placeholder.<br />#BLOGCATEGORYCONTENT#: Blog category content can display with this placeholder.',1,NULL,NULL),(8,'Add New Blog Tag','BLOG-ANBT','BlogTag','1','<b>BlogTag Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTAGTITLE#: Blog tag title can display with this placeholder.',1,NULL,NULL),(9,'Update Blog Tag','BLOG-UBT','BlogTag','1','<b>BlogTag Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTAGTITLE#: Blog tag title can display with this placeholder.',1,NULL,NULL),(10,'Delete Blog Tag','BLOG-DBT','BlogTag','1','<b>BlogTag Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTAGTITLE#: Blog tag title can display with this placeholder.',1,NULL,NULL),(11,'New Blog Comment','BLOG-NBC','Comment','1','<b>Comment Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGCOMMENT#: Blog comment can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.',1,NULL,NULL),(12,'Update Blog Comment','BLOG-UBC','Comment','1','<b>Comment Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGCOMMENT#: Blog comment can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.',1,NULL,NULL),(13,'Trash Blog Comment','BLOG-TBC','Comment','1','<b>Comment Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGCOMMENT#: Blog comment can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.',1,NULL,NULL),(14,'Delete Blog Comment','BLOG-BCD','Comment','1','<b>Comment Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGCOMMENT#: Blog comment can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.',1,NULL,NULL),(15,'Add New Page','PAGE-ANP','Page','1','<b>Page Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#PAGETITLE#: Page title can display with this placeholder.<br />#PAGECONTENT#: Page content can display with this placeholder.',1,NULL,NULL),(16,'Update Page','PAGE-UP','Page','1','<b>Page Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#PAGETITLE#: Page title can display with this placeholder.<br />#PAGECONTENT#: Page content can display with this placeholder.',1,NULL,NULL),(17,'Trash Page','PAGE-TP','Page','1','<b>Page Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#PAGETITLE#: Page title can display with this placeholder.<br />#PAGECONTENT#: Page content can display with this placeholder.',1,NULL,NULL),(18,'Delete Page','PAGE-DP','Page','1','<b>Page Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#PAGETITLE#: Page title can display with this placeholder.<br />#PAGECONTENT#: Page content can display with this placeholder.',1,NULL,NULL),(19,'Create New Post Type','CPT-CNPT','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(20,'Update Post Type','CPT-UPT','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(21,'Trash Post Type','CPT-TPT','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(22,'Delete Post Type','CPT-DPT','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(23,'Create New Taxonomy','CPT-CNT','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(24,'Update Taxonomy','CPT-UT','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(25,'Trash Taxonomy','CPT-TT','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(26,'Delete Taxonomy','CPT-DT','Blog','1','<b>Blog Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#BLOGTITLE#: Blog title can display with this placeholder.<br />#BLOGCONTENT#: Blog content can display with this placeholder.<br />#TAXONOMYTITLE#: Taxonomy title can display with this placeholder.<br />#TAXONOMYCONTENT#: Taxonomy content can display with this placeholder.<br />#POSTTYPETITLE#: Post type title can display with this placeholder.<br />#POSTTYPECONTENT#: Post type content can display with this placeholder.',1,NULL,NULL),(27,'Add New User','ADMIN-ANU','User','1','<b>User Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#FULLNAME#: Firstname can display with this placeholder.<br />#EMAIL#: Firstname can display with this placeholder.<br />#FIRSTNAME#: Firstname can display with this placeholder.<br />#LASTNAME#: Lastname can display with this placeholder.<br />#PASSWORD#: password can display with this placeholder.<br />#ROLE#: User role can display with this placeholder.<br />#PROFILE#: User profile can display with this placeholder.',1,NULL,NULL),(28,'Update User','ADMIN-UP','User','1','<b>User Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#FULLNAME#: Firstname can display with this placeholder.<br />#EMAIL#: Firstname can display with this placeholder.<br />#FIRSTNAME#: Firstname can display with this placeholder.<br />#LASTNAME#: Lastname can display with this placeholder.<br />#PASSWORD#: password can display with this placeholder.<br />#ROLE#: User role can display with this placeholder.<br />#PROFILE#: User profile can display with this placeholder.',1,NULL,NULL),(29,'Delete User','ADMIN-DU','User','1','<b>User Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#FULLNAME#: Firstname can display with this placeholder.<br />#EMAIL#: Firstname can display with this placeholder.<br />#FIRSTNAME#: Firstname can display with this placeholder.<br />#LASTNAME#: Lastname can display with this placeholder.<br />#PASSWORD#: password can display with this placeholder.<br />#ROLE#: User role can display with this placeholder.<br />#PROFILE#: User profile can display with this placeholder.',1,NULL,NULL),(30,'Update User Password','ADMIN-UUPASS','User','1','<b>User Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#FULLNAME#: Firstname can display with this placeholder.<br />#EMAIL#: Firstname can display with this placeholder.<br />#FIRSTNAME#: Firstname can display with this placeholder.<br />#LASTNAME#: Lastname can display with this placeholder.<br />#PASSWORD#: password can display with this placeholder.<br />#ROLE#: User role can display with this placeholder.<br />#PROFILE#: User profile can display with this placeholder.',1,NULL,NULL),(31,'Assign User Role','ADMIN-AUR','User','1','<b>User Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#FULLNAME#: Firstname can display with this placeholder.<br />#EMAIL#: Firstname can display with this placeholder.<br />#FIRSTNAME#: Firstname can display with this placeholder.<br />#LASTNAME#: Lastname can display with this placeholder.<br />#PASSWORD#: password can display with this placeholder.<br />#ROLE#: User role can display with this placeholder.<br />#PROFILE#: User profile can display with this placeholder.',1,NULL,NULL),(32,'Add New Role','ADMIN-ANR','Role','1','<b>Role Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#NAME#: Firstname can display with this placeholder.',1,NULL,NULL),(33,'Update Role','ADMIN-UR','Role','1','<b>Role Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#NAME#: Firstname can display with this placeholder.',1,NULL,NULL),(34,'Delete Role','ADMIN-DR','Role','1','<b>Role Configuration </b><br />#USERNAME#: Username can display with this placeholder.<br />#NAME#: Firstname can display with this placeholder.',1,NULL,NULL),(35,'Contact Form Inquery','Admin-CFI','Contact','1','<b>Contact Configuration </b><br />#FIRSTNAME#: Contact user First name can display with this placeholder.<br />#LASTNAME#: Contact user Last name can display with this placeholder.<br />#PHONENUMBER#: Contact user Phone Number can display with this placeholder.<br />#EMAIL#: Contact user email can display with this placeholder.<br />#MESSAGE#: Contact user message can display with this placeholder.',1,NULL,NULL);
/*!40000 ALTER TABLE `notification_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_templates`
--

DROP TABLE IF EXISTS `notification_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_templates` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `notification_config_id` bigint unsigned NOT NULL,
  `notification_type_id` tinyint NOT NULL,
  `subject` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notification_templates_notification_config_id_foreign` (`notification_config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_templates`
--

LOCK TABLES `notification_templates` WRITE;
/*!40000 ALTER TABLE `notification_templates` DISABLE KEYS */;
INSERT INTO `notification_templates` VALUES (1,1,1,'W3CMS: Created New Blog #BLOGTITLE#','w3-c-m-s:-created-new-blog#-b-l-o-g-t-i-t-l-e#','<p>New blog created by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTITLE#</h3>\r\n\r\n<p>#BLOGCONTENT#</p>',NULL,NULL),(2,2,1,'W3CMS: Updated Blog #BLOGTITLE#','w3-c-m-s:-updated-blog#-b-l-o-g-t-i-t-l-e#','<p>Blog updated by: #USERNAME#</p>\n\n<h3>#BLOGTITLE#</h3>\n#BLOGCONTENT#',NULL,NULL),(3,3,1,'W3CMS: Deleted Blog #BLOGTITLE#','w3-c-m-s:-deleted-blog#-b-l-o-g-t-i-t-l-e#','<p>Blog deleted by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTITLE#</h3>\r\n\r\n<p>#BLOGCONTENT#</p>',NULL,NULL),(4,4,1,'W3CMS: Trashed Blog #BLOGTITLE#','w3-c-m-s:-trashed-blog#-b-l-o-g-t-i-t-l-e#','<p>Blog trashed by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTITLE#</h3>\r\n\r\n<p>#BLOGCONTENT#</p>',NULL,NULL),(5,5,1,'W3CMS: New Blog Category Added #BLOGCATEGORYTITLE#','w3-c-m-s:-new-blog-category-added#-b-l-o-g-c-a-t-e-g-o-r-y-t-i-t-l-e#','<p>New blog category added by: #USERNAME#</p>\r\n\r\n<h3>#BLOGCATEGORYTITLE#</h3>\r\n\r\n<p>#BLOGCATEGORYCONTENT#</p>',NULL,NULL),(6,6,1,'W3CMS: Updated Blog Category #BLOGCATEGORYTITLE#','w3-c-m-s:-updated-blog-category#-b-l-o-g-c-a-t-e-g-o-r-y-t-i-t-l-e#','<p>Blog category updated by: #USERNAME#</p>\r\n\r\n<h3>#BLOGCATEGORYTITLE#</h3>\r\n\r\n<p>#BLOGCATEGORYCONTENT#</p>',NULL,NULL),(7,7,1,'W3CMS: Deleted Blog Category #BLOGCATEGORYTITLE#','w3-c-m-s:-deleted-blog-category#-b-l-o-g-c-a-t-e-g-o-r-y-t-i-t-l-e#','<p>Blog category deleted by: #USERNAME#</p>\r\n\r\n<h3>#BLOGCATEGORYTITLE#</h3>\r\n\r\n<p>#BLOGCATEGORYCONTENT#</p>',NULL,NULL),(8,8,1,'W3CMS: New Blog Tag Added #BLOGTAGTITLE#','w3-c-m-s:-new-blog-tag-added#-b-l-o-g-t-a-g-t-i-t-l-e#','<p>New blog tag added by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTAGTITLE#</h3>',NULL,NULL),(9,9,1,'W3CMS: Updated Blog Tag #BLOGTAGTITLE#','w3-c-m-s:-updated-blog-tag#-b-l-o-g-t-a-g-t-i-t-l-e#','<p>Blog tag updated by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTAGTITLE#</h3>',NULL,NULL),(10,10,1,'W3CMS: Deleted Blog Tag #BLOGTAGTITLE#','w3-c-m-s:-deleted-blog-tag#-b-l-o-g-t-a-g-t-i-t-l-e#','<p>Blog tag deleted by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTAGTITLE#</h3>',NULL,NULL),(11,11,1,'W3CMS: Blog New Comment #BLOGTITLE#','w3-c-m-s:-blog-new-comment#-b-l-o-g-t-i-t-l-e#','<p>Blog new comment by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTITLE#</h3>\r\n\r\n<p>#BLOGCOMMENT#</p>',NULL,NULL),(12,12,1,'W3CMS: Updated Blog Comment #BLOGTITLE#','w3-c-m-s:-updated-blog-comment#-b-l-o-g-t-i-t-l-e#','<p>Blog comment updated by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTITLE#</h3>\r\n\r\n<p>#BLOGCOMMENT#</p>',NULL,NULL),(13,13,1,'W3CMS: Trashed Blog Comment #BLOGTITLE#','w3-c-m-s:-trashed-blog-comment#-b-l-o-g-t-i-t-l-e#','<p>Blog comment trashed by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTITLE#</h3>\r\n\r\n<p>#BLOGCOMMENT#</p>',NULL,NULL),(14,14,1,'W3CMS: Deleted Blog Comment #BLOGTITLE#','w3-c-m-s:-deleted-blog-comment#-b-l-o-g-t-i-t-l-e#','<p>Blog comment deleted by: #USERNAME#</p>\r\n\r\n<h3>#BLOGTITLE#</h3>\r\n\r\n<p>#BLOGCOMMENT#</p>',NULL,NULL),(15,15,1,'W3CMS: Added New Page #PAGETITLE#','w3-c-m-s:-added-new-page#-p-a-g-e-t-i-t-l-e#','<p>New page added by: #USERNAME#</p>\r\n\r\n<h3>#PAGETITLE#</h3>\r\n\r\n<p>#PAGECONTENT#</p>',NULL,NULL),(16,16,1,'W3CMS: Updated Page #PAGETITLE#','w3-c-m-s:-updated-page#-p-a-g-e-t-i-t-l-e#','<p>Page updated by: #USERNAME#</p>\r\n\r\n<h3>#PAGETITLE#</h3>',NULL,NULL),(17,17,1,'W3CMS: Trashed Page #PAGETITLE#','w3-c-m-s:-trashed-page#-p-a-g-e-t-i-t-l-e#','<p>Page trashed by: #USERNAME#</p>\r\n\r\n<h3>#PAGETITLE#</h3>\r\n\r\n<p>#PAGECONTENT#</p>',NULL,NULL),(18,18,1,'W3CMS: Deleted Page #PAGETITLE#','w3-c-m-s:-deleted-page#-p-a-g-e-t-i-t-l-e#','<p>Page deleted by: #USERNAME#</p>\r\n\r\n<h3>#PAGETITLE#</h3>\r\n\r\n<p>#PAGECONTENT#</p>',NULL,NULL),(19,19,1,'W3CMS: Created New Post Type #POSTTYPETITLE#','w3-c-m-s:-created-new-post-type#-p-o-s-t-t-y-p-e-t-i-t-l-e#','<p>New post type created by: #USERNAME#</p>\r\n\r\n<h3>#POSTTYPETITLE#</h3>\r\n\r\n<p>#POSTTYPECONTENT#</p>',NULL,NULL),(20,20,1,'W3CMS: Updated Post Type #POSTTYPETITLE#','w3-c-m-s:-updated-post-type#-p-o-s-t-t-y-p-e-t-i-t-l-e#','<p>Post type updated by: #USERNAME#</p>\r\n\r\n<h3>#POSTTYPETITLE#</h3>\r\n\r\n<p>#POSTTYPECONTENT#</p>',NULL,NULL),(21,21,1,'W3CMS: Trashed Post Type #POSTTYPETITLE#','w3-c-m-s:-trashed-post-type#-p-o-s-t-t-y-p-e-t-i-t-l-e#','<p>Post type trashed by: #USERNAME#</p>\r\n\r\n<h3>#POSTTYPETITLE#</h3>\r\n\r\n<p>#POSTTYPECONTENT#</p>',NULL,NULL),(22,22,1,'W3CMS: Deleted Post Type #POSTTYPETITLE#','w3-c-m-s:-deleted-post-type#-p-o-s-t-t-y-p-e-t-i-t-l-e#','<p>Post type deleted by: #USERNAME#</p>\r\n\r\n<h3>#POSTTYPETITLE#</h3>\r\n\r\n<p>#POSTTYPECONTENT#</p>',NULL,NULL),(23,23,1,'W3CMS: Created New Taxonomy #TAXONOMYTITLE#','w3-c-m-s:-created-new-taxonomy#-t-a-x-o-n-o-m-y-t-i-t-l-e#','<p>Taxonomy created by: #USERNAME#</p>\r\n\r\n<h3>#TAXONOMYTITLE#</h3>\r\n\r\n<p>#TAXONOMYCONTENT#</p>',NULL,NULL),(24,24,1,'W3CMS: Updated Taxonomy #TAXONOMYTITLE#','w3-c-m-s:-updated-taxonomy#-t-a-x-o-n-o-m-y-t-i-t-l-e#','<p>Taxonomy updated by: #USERNAME#</p>\r\n\r\n<h3>#TAXONOMYTITLE#</h3>\r\n\r\n<p>#TAXONOMYCONTENT#</p>',NULL,NULL),(25,25,1,'W3CMS: Trashed Taxonomy #TAXONOMYTITLE#','w3-c-m-s:-trashed-taxonomy#-t-a-x-o-n-o-m-y-t-i-t-l-e#','<p>Taxonomy trashed by: #USERNAME#</p>\r\n\r\n<h3>#TAXONOMYTITLE#</h3>\r\n\r\n<p>#TAXONOMYCONTENT#</p>',NULL,NULL),(26,26,1,'W3CMS: Deleted Taxonomy #TAXONOMYTITLE#','w3-c-m-s:-deleted-taxonomy#-t-a-x-o-n-o-m-y-t-i-t-l-e#','<p>Taxonomy deleted by: #USERNAME#</p>\r\n\r\n<h3>#TAXONOMYTITLE#</h3>\r\n\r\n<p>#TAXONOMYCONTENT#</p>',NULL,NULL),(27,27,1,'W3CMS: Added New User #FULLNAME#','w3-c-m-s:-added-new-user#-f-u-l-l-n-a-m-e#','<p>New user created by: #USERNAME#</p>\r\n\r\n<p>#PROFILE#<br />\r\nName: #FULLNAME#<br />\r\nEmail: #EMAIL#<br />\r\nUser Role: #ROLE#</p>',NULL,NULL),(28,28,1,'W3CMS: Updated User #FULLNAME#','w3-c-m-s:-updated-user#-f-u-l-l-n-a-m-e#','<p>User updated by: #USERNAME#</p>\r\n\r\n<p>#PROFILE#<br />\r\nName: #FULLNAME#<br />\r\nEmail: #EMAIL#</p>',NULL,NULL),(29,29,1,'W3CMS: Deleted User','w3-c-m-s:-deleted-user','<p>User deleted by: #USERNAME#</p>\r\n\r\n<p>#PROFILE#<br />\r\nName: #FULLNAME#<br />\r\nEmail: #EMAIL#<br />\r\nUser Role: #ROLE#</p>',NULL,NULL),(30,30,1,'W3CMS: Updated User Password','w3-c-m-s:-updated-user-password','<p>User password Updated by: #USERNAME#</p>\r\n#PROFILE#<br />\r\nName: #FULLNAME#<br />\r\nEmail: #EMAIL#',NULL,NULL),(31,31,1,'W3CMS: Role Assigned To User #FULLNAME#','w3-c-m-s:-role-assigned-to-user#-f-u-l-l-n-a-m-e#','<p>Role assigned by: #USERNAME#</p>\r\n\r\n<p>Name: #FULLNAME#<br />\r\nEmail: #EMAIL#<br />\r\nUser Role: #ROLE#</p>',NULL,NULL),(32,32,1,'W3CMS: Created New Role','w3-c-m-s:-created-new-role','<p>Role created by: #USERNAME#</p>\r\n\r\n<p>Role Name: #NAME#</p>',NULL,NULL),(33,33,1,'W3CMS: Updated Role','w3-c-m-s:-updated-role','<p>Role updated by: #USERNAME#</p>\r\n\r\n<p>Role Name: #NAME#</p>',NULL,NULL),(34,34,1,'W3CMS: Deleted Role','w3-c-m-s:-deleted-role','<p>Role deleted by: #USERNAME#</p>\r\n\r\n<p>Role Name: #NAME#</p>',NULL,NULL),(35,35,1,'W3CMS: A Person Want to Contact','w3-c-m-s:-a-person-want-to-contact','<h3>A Person Want to Contact you -</h3>\r\n\r\n<p>Name: #FIRSTNAME# #LASTNAME#</p>\r\n\r\n<p>Email : #EMAIL#</p>\r\n\r\n<p>Phone Number : #PHONENUMBER#</p>\r\n\r\n<p>Message : #MESSAGE#</p>',NULL,NULL);
/*!40000 ALTER TABLE `notification_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `notification_config_id` bigint NOT NULL,
  `notification_types` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `object_id` bigint NOT NULL,
  `sender_id` bigint DEFAULT NULL,
  `receiver_id` bigint DEFAULT NULL,
  `read` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '0=Unread, 1=read',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,28,'1',1,1,1,'0','2026-11-12 00:50:46','2026-11-12 00:50:46'),(2,35,'1',1,NULL,1,'0','2026-11-12 00:55:27','2026-11-12 00:55:27'),(3,35,'1',2,NULL,1,'0','2026-11-12 01:13:17','2026-11-12 01:13:17'),(4,35,'1',3,NULL,1,'0','2026-11-12 01:21:17','2026-11-12 01:21:17');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `page_metas`
--

DROP TABLE IF EXISTS `page_metas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `page_metas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `page_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `page_metas_page_id_foreign` (`page_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `page_metas`
--

LOCK TABLES `page_metas` WRITE;
/*!40000 ALTER TABLE `page_metas` DISABLE KEYS */;
INSERT INTO `page_metas` VALUES (1,1,'w3_page_options','a:10:{s:17:\"page_header_style\";s:8:\"header_1\";s:19:\"page_banner_setting\";s:6:\"custom\";s:14:\"page_banner_on\";s:1:\"0\";s:16:\"page_banner_type\";s:5:\"image\";s:18:\"page_banner_height\";s:18:\"page_banner_medium\";s:25:\"page_banner_custom_height\";s:3:\"450\";s:15:\"page_breadcrumb\";s:1:\"1\";s:16:\"page_banner_hide\";s:1:\"0\";s:17:\"page_show_sidebar\";s:1:\"0\";s:19:\"page_sidebar_layout\";s:13:\"sidebar_right\";}','2026-11-12 00:16:06','2026-11-12 00:16:06'),(2,5,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(3,6,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(4,7,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(5,8,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(6,9,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(7,9,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(8,10,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(9,10,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(10,11,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(11,11,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(12,12,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(13,12,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(14,13,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(15,13,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(16,14,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(17,14,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32'),(18,15,'template','service','2026-11-12 00:53:32','2026-11-12 00:53:32'),(19,15,'is_draft','1','2026-11-12 00:53:32','2026-11-12 00:53:32');
/*!40000 ALTER TABLE `page_metas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `page_seos`
--

DROP TABLE IF EXISTS `page_seos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `page_seos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `page_id` bigint unsigned NOT NULL,
  `page_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_descriptions` text COLLATE utf8mb4_unicode_ci,
  `content_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `page_seos_page_id_foreign` (`page_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `page_seos`
--

LOCK TABLES `page_seos` WRITE;
/*!40000 ALTER TABLE `page_seos` DISABLE KEYS */;
INSERT INTO `page_seos` VALUES (1,2,'Home | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Technology Solutions for a Stronger Tomorrow','http://127.0.0.1:8000/home','2026-11-12 00:53:32','2026-11-12 00:53:32'),(2,3,'About ORYX | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','People | Technology | Growth','http://127.0.0.1:8000/about','2026-11-12 00:53:32','2026-11-12 00:53:32'),(3,4,'Solutions & Services | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','End-to-end technology solutions','http://127.0.0.1:8000/solutions','2026-11-12 00:53:32','2026-11-12 00:53:32'),(4,5,'Cloud & Infrastructure | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Secure, scalable IT infrastructure','http://127.0.0.1:8000/cloud-infrastructure','2026-11-12 00:53:32','2026-11-12 00:53:32'),(5,6,'Telecom & Network Solutions | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Reliable high-speed connectivity','http://127.0.0.1:8000/telecom-network','2026-11-12 00:53:32','2026-11-12 00:53:32'),(6,7,'Cybersecurity & Digital Resilience | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Protect and ensure continuity','http://127.0.0.1:8000/cybersecurity','2026-11-12 00:53:32','2026-11-12 00:53:32'),(7,8,'Digital Transformation & Managed Services | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Modernize operations','http://127.0.0.1:8000/digital-transformation','2026-11-12 00:53:32','2026-11-12 00:53:32'),(8,9,'Technical Rollout, Installation & Integration | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Draft service for owner review','http://127.0.0.1:8000/technical-rollout','2026-11-12 00:53:32','2026-11-12 00:53:32'),(9,10,'Technical Operations & Maintenance | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Draft service for owner review','http://127.0.0.1:8000/technical-operations','2026-11-12 00:53:32','2026-11-12 00:53:32'),(10,11,'Supply & Logistics | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Draft service for owner review','http://127.0.0.1:8000/supply-logistics','2026-11-12 00:53:32','2026-11-12 00:53:32'),(11,12,'Technical Acceptance & Quality Assurance | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Draft service for owner review','http://127.0.0.1:8000/technical-acceptance','2026-11-12 00:53:32','2026-11-12 00:53:32'),(12,13,'Technical Design, Network Planning & Optimization | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Draft service for owner review','http://127.0.0.1:8000/technical-design','2026-11-12 00:53:32','2026-11-12 00:53:32'),(13,14,'Environmental, Health & Safety | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Draft service for owner review','http://127.0.0.1:8000/ehs','2026-11-12 00:53:32','2026-11-12 00:53:32'),(14,15,'Professional Consulting Services | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Draft service for owner review','http://127.0.0.1:8000/professional-consulting','2026-11-12 00:53:32','2026-11-12 00:53:32'),(15,16,'Industries | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Government, telecom, and enterprise','http://127.0.0.1:8000/industries','2026-11-12 00:53:32','2026-11-12 00:53:32'),(16,17,'Our Work | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Real projects. Measurable impact.','http://127.0.0.1:8000/our-work','2026-11-12 00:53:32','2026-11-12 00:53:32'),(17,18,'Insights | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','News and insights from ORYX','http://127.0.0.1:8000/insights','2026-11-12 00:53:32','2026-11-12 00:53:32'),(18,19,'Our Locations | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Amman and Erbil','http://127.0.0.1:8000/locations','2026-11-12 00:53:32','2026-11-12 00:53:32'),(19,20,'Contact Us | ORYX','ORYX, Smart Business Solutions, Amman, Jordan, technology','Let’s build what’s next — together.','http://127.0.0.1:8000/contact','2026-11-12 00:53:32','2026-11-12 00:53:32');
/*!40000 ALTER TABLE `page_seos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint DEFAULT '0',
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `page_type` enum('Page','Widget') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  `comment` tinyint DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1 => Published, 2 => Draft, 3 => Trash, 4 => Private, 5 => Pending',
  `visibility` enum('Pu','PP','Pr') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Pu => Public, PP => Password Protected, Pr => Private',
  `publish_on` datetime DEFAULT NULL,
  `order` bigint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (1,0,1,'Sample page','sample-page','Page','<div class=\"section-full bg-white content-inner about-us\">\n<div class=\"container\">\n<div class=\"row\">\n<div class=\"col-md-12\">\n<div class=\"text-center section-head\">\n<h1 class=\"title-head1\">Sample Page</h1>\n</div>\n\n<div class=\"alignwide\">\n<figure class=\"aligncenter\"></figure>\n</div>\n\n<div class=\"blog-post blog-single blog-post-style-2\">\n<div class=\"dlab-post-info\">\n<div class=\"dlab-post-text text\">\n<div class=\"row text-justify\">\n<div class=\"col-lg-6\">\n<p>W3CMS Laravel is a powerful, flexible, and user-friendly Content Management System (CMS) built on the Laravel framework. It provides a robust platform for creating and managing dynamic websites and web applications. Leveraging the versatility and scalability of Laravel, W3CMS allows developers to customize and extend the system with ease while offering a simple, intuitive interface for content editors.</p>\n</div>\n\n<div class=\"col-lg-6\">\n<p>With features like multi-language support, custom themes, and easy integration with third-party tools, W3CMS is ideal for businesses and developers looking for a solid foundation to build modern, responsive websites. Whether you&#39;re creating a simple blog or a complex enterprise-level application, W3CMS Laravel simplifies the development process, ensuring your project is both efficient and scalable.</p>\n</div>\n</div>\n\n<div class=\"text-center\">\n<ul class=\"list-inline link-btn-style m-b0\">\n    <li></li>\n    <li></li>\n    <li></li>\n    <li></li>\n    <li></li>\n</ul>\n</div>\n</div>\n</div>\n</div>\n</div>\n</div>\n</div>\n</div>','Excerpt2',1,NULL,0,'Pu','2026-11-12 03:16:06',NULL,'2026-11-12 00:16:06','2026-11-12 00:55:15'),(2,0,1,'Home','home',NULL,'<!-- Managed by ORYX theme template: home -->','Technology Solutions for a Stronger Tomorrow',0,NULL,1,'Pu','2026-11-12 03:55:15',1,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(3,0,1,'About ORYX','about',NULL,'<!-- Managed by ORYX theme template: about -->','People | Technology | Growth',0,NULL,1,'Pu','2026-11-12 03:55:15',2,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(4,0,1,'Solutions & Services','solutions',NULL,'<!-- Managed by ORYX theme template: solutions -->','End-to-end technology solutions',0,NULL,1,'Pu','2026-11-12 03:55:15',3,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(5,0,1,'Cloud & Infrastructure','cloud-infrastructure',NULL,'<!-- Managed by ORYX theme template: cloud-infrastructure -->','Secure, scalable IT infrastructure',0,NULL,1,'Pu','2026-11-12 03:55:15',4,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(6,0,1,'Telecom & Network Solutions','telecom-network',NULL,'<!-- Managed by ORYX theme template: telecom-network -->','Reliable high-speed connectivity',0,NULL,1,'Pu','2026-11-12 03:55:15',5,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(7,0,1,'Cybersecurity & Digital Resilience','cybersecurity',NULL,'<!-- Managed by ORYX theme template: cybersecurity -->','Protect and ensure continuity',0,NULL,1,'Pu','2026-11-12 03:55:15',6,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(8,0,1,'Digital Transformation & Managed Services','digital-transformation',NULL,'<!-- Managed by ORYX theme template: digital-transformation -->','Modernize operations',0,NULL,1,'Pu','2026-11-12 03:55:15',7,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(9,0,1,'Technical Rollout, Installation & Integration','technical-rollout',NULL,'<!-- Managed by ORYX theme template: technical-rollout -->','Draft service for owner review',0,NULL,1,'Pu','2026-11-12 03:55:15',8,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(10,0,1,'Technical Operations & Maintenance','technical-operations',NULL,'<!-- Managed by ORYX theme template: technical-operations -->','Draft service for owner review',0,NULL,1,'Pu','2026-11-12 03:55:15',9,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(11,0,1,'Supply & Logistics','supply-logistics',NULL,'<!-- Managed by ORYX theme template: supply-logistics -->','Draft service for owner review',0,NULL,1,'Pu','2026-11-12 03:55:15',10,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(12,0,1,'Technical Acceptance & Quality Assurance','technical-acceptance',NULL,'<!-- Managed by ORYX theme template: technical-acceptance -->','Draft service for owner review',0,NULL,1,'Pu','2026-11-12 03:55:15',11,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(13,0,1,'Technical Design, Network Planning & Optimization','technical-design',NULL,'<!-- Managed by ORYX theme template: technical-design -->','Draft service for owner review',0,NULL,1,'Pu','2026-11-12 03:55:15',12,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(14,0,1,'Environmental, Health & Safety','ehs',NULL,'<!-- Managed by ORYX theme template: ehs -->','Draft service for owner review',0,NULL,1,'Pu','2026-11-12 03:55:15',13,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(15,0,1,'Professional Consulting Services','professional-consulting',NULL,'<!-- Managed by ORYX theme template: professional-consulting -->','Draft service for owner review',0,NULL,1,'Pu','2026-11-12 03:55:15',14,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(16,0,1,'Industries','industries',NULL,'<!-- Managed by ORYX theme template: industries -->','Government, telecom, and enterprise',0,NULL,1,'Pu','2026-11-12 03:55:15',15,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(17,0,1,'Our Work','our-work',NULL,'<!-- Managed by ORYX theme template: our-work -->','Real projects. Measurable impact.',0,NULL,1,'Pu','2026-11-12 03:55:15',16,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(18,0,1,'Insights','insights',NULL,'<!-- Managed by ORYX theme template: insights -->','News and insights from ORYX',0,NULL,1,'Pu','2026-11-12 03:55:15',17,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(19,0,1,'Our Locations','locations',NULL,'<!-- Managed by ORYX theme template: locations -->','Amman and Erbil',0,NULL,1,'Pu','2026-11-12 03:55:15',18,'2026-11-12 00:53:32','2026-11-12 00:55:15'),(20,0,1,'Contact Us','contact',NULL,'<!-- Managed by ORYX theme template: contact -->','Let’s build what’s next — together.',0,NULL,1,'Pu','2026-11-12 03:55:15',19,'2026-11-12 00:53:32','2026-11-12 00:55:15');
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `temp_permission_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('pre-define','user-define') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user-define',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`),
  KEY `permissions_temp_permission_id_foreign` (`temp_permission_id`)
) ENGINE=InnoDB AUTO_INCREMENT=215 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,4,'Controllers > PermissionsController > index','Controllers/PermissionsController@index','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(2,5,'Controllers > PermissionsController > roles_permissions','Controllers/PermissionsController@roles_permissions','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(3,6,'Controllers > PermissionsController > role_permissions','Controllers/PermissionsController@role_permissions','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(4,7,'Controllers > PermissionsController > user_permissions','Controllers/PermissionsController@user_permissions','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(5,8,'Controllers > PermissionsController > manage_user_permissions','Controllers/PermissionsController@manage_user_permissions','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(6,9,'Controllers > PermissionsController > manage_role_all_permissions','Controllers/PermissionsController@manage_role_all_permissions','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(7,10,'Controllers > PermissionsController > manage_role_permission','Controllers/PermissionsController@manage_role_permission','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(8,11,'Controllers > PermissionsController > manage_user_permission','Controllers/PermissionsController@manage_user_permission','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(9,12,'Controllers > PermissionsController > delete_user_permission','Controllers/PermissionsController@delete_user_permission','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(10,13,'Controllers > PermissionsController > manage_user_all_permission','Controllers/PermissionsController@manage_user_all_permission','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(11,14,'Controllers > PermissionsController > temp_permissions','Controllers/PermissionsController@temp_permissions','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(12,15,'Controllers > PermissionsController > generate_permissions','Controllers/PermissionsController@generate_permissions','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(13,16,'Controllers > PermissionsController > add_to_permissions','Controllers/PermissionsController@add_to_permissions','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(14,17,'Controllers > PermissionsController > permission_by_action','Controllers/PermissionsController@permission_by_action','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(15,18,'Controllers > PermissionsController > get_users_by_role','Controllers/PermissionsController@get_users_by_role','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(16,19,'Controllers > PermissionsController > get_permission_by_user','Controllers/PermissionsController@get_permission_by_user','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(17,21,'Controllers > DashboardController > dashboard','Controllers/DashboardController@dashboard','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(18,23,'Controllers > UsersController > index','Controllers/UsersController@index','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(19,24,'Controllers > UsersController > create','Controllers/UsersController@create','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(20,25,'Controllers > UsersController > store','Controllers/UsersController@store','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(21,26,'Controllers > UsersController > edit','Controllers/UsersController@edit','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(22,27,'Controllers > UsersController > update','Controllers/UsersController@update','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(23,28,'Controllers > UsersController > destroy','Controllers/UsersController@destroy','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(24,29,'Controllers > UsersController > update_password','Controllers/UsersController@update_password','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(25,30,'Controllers > UsersController > update_user_roles','Controllers/UsersController@update_user_roles','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(26,31,'Controllers > UsersController > profile','Controllers/UsersController@profile','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(27,32,'Controllers > UsersController > remove_user_image','Controllers/UsersController@remove_user_image','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(28,34,'Controllers > RolesController > index','Controllers/RolesController@index','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(29,35,'Controllers > RolesController > create','Controllers/RolesController@create','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(30,36,'Controllers > RolesController > store','Controllers/RolesController@store','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(31,37,'Controllers > RolesController > edit','Controllers/RolesController@edit','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(32,38,'Controllers > RolesController > update','Controllers/RolesController@update','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(33,39,'Controllers > RolesController > destroy','Controllers/RolesController@destroy','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(34,41,'Controllers > LanguageController > index','Controllers/LanguageController@index','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(35,42,'Controllers > LanguageController > show','Controllers/LanguageController@show','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(36,43,'Controllers > LanguageController > translate','Controllers/LanguageController@translate','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(37,44,'Controllers > LanguageController > add_language','Controllers/LanguageController@add_language','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(38,46,'Controllers > BlogsController > admin_index','Controllers/BlogsController@admin_index','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(39,47,'Controllers > BlogsController > admin_create','Controllers/BlogsController@admin_create','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(40,48,'Controllers > BlogsController > admin_store','Controllers/BlogsController@admin_store','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(41,49,'Controllers > BlogsController > admin_edit','Controllers/BlogsController@admin_edit','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(42,50,'Controllers > BlogsController > admin_update','Controllers/BlogsController@admin_update','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(43,51,'Controllers > BlogsController > admin_destroy','Controllers/BlogsController@admin_destroy','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(44,52,'Controllers > BlogsController > admin_trash_status','Controllers/BlogsController@admin_trash_status','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(45,53,'Controllers > BlogsController > restore_blog','Controllers/BlogsController@restore_blog','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(46,54,'Controllers > BlogsController > trash_list','Controllers/BlogsController@trash_list','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(47,55,'Controllers > BlogsController > remove_feature_image','Controllers/BlogsController@remove_feature_image','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(48,57,'Controllers > BlogCategoriesController > list','Controllers/BlogCategoriesController@list','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(49,58,'Controllers > BlogCategoriesController > admin_index','Controllers/BlogCategoriesController@admin_index','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(50,59,'Controllers > BlogCategoriesController > admin_create','Controllers/BlogCategoriesController@admin_create','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(51,60,'Controllers > BlogCategoriesController > admin_store','Controllers/BlogCategoriesController@admin_store','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(52,61,'Controllers > BlogCategoriesController > admin_edit','Controllers/BlogCategoriesController@admin_edit','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(53,62,'Controllers > BlogCategoriesController > admin_update','Controllers/BlogCategoriesController@admin_update','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(54,63,'Controllers > BlogCategoriesController > admin_destroy','Controllers/BlogCategoriesController@admin_destroy','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(55,64,'Controllers > BlogCategoriesController > admin_trash_status','Controllers/BlogCategoriesController@admin_trash_status','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(56,65,'Controllers > BlogCategoriesController > admin_ajax_add_category','Controllers/BlogCategoriesController@admin_ajax_add_category','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(57,66,'Controllers > BlogCategoriesController > admin_moveup','Controllers/BlogCategoriesController@admin_moveup','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(58,67,'Controllers > BlogCategoriesController > admin_movedown','Controllers/BlogCategoriesController@admin_movedown','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(59,69,'Controllers > BlogTagsController > list','Controllers/BlogTagsController@list','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(60,70,'Controllers > BlogTagsController > admin_index','Controllers/BlogTagsController@admin_index','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(61,71,'Controllers > BlogTagsController > admin_create','Controllers/BlogTagsController@admin_create','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(62,72,'Controllers > BlogTagsController > admin_store','Controllers/BlogTagsController@admin_store','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(63,73,'Controllers > BlogTagsController > admin_edit','Controllers/BlogTagsController@admin_edit','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(64,74,'Controllers > BlogTagsController > admin_update','Controllers/BlogTagsController@admin_update','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(65,75,'Controllers > BlogTagsController > admin_destroy','Controllers/BlogTagsController@admin_destroy','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(66,77,'Controllers > WidgetsController > index','Controllers/WidgetsController@index','web','user-define','2026-11-12 00:16:08','2026-11-12 00:16:08'),(67,78,'Controllers > WidgetsController > create','Controllers/WidgetsController@create','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(68,79,'Controllers > WidgetsController > store','Controllers/WidgetsController@store','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(69,80,'Controllers > WidgetsController > edit','Controllers/WidgetsController@edit','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(70,81,'Controllers > WidgetsController > update','Controllers/WidgetsController@update','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(71,82,'Controllers > WidgetsController > destroy','Controllers/WidgetsController@destroy','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(72,83,'Controllers > WidgetsController > destroy_block','Controllers/WidgetsController@destroy_block','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(73,84,'Controllers > WidgetsController > create_or_update_block','Controllers/WidgetsController@create_or_update_block','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(74,85,'Controllers > WidgetsController > update_block','Controllers/WidgetsController@update_block','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(75,87,'Controllers > PagesController > admin_index','Controllers/PagesController@admin_index','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(76,88,'Controllers > PagesController > admin_create','Controllers/PagesController@admin_create','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(77,89,'Controllers > PagesController > admin_store','Controllers/PagesController@admin_store','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(78,90,'Controllers > PagesController > admin_edit','Controllers/PagesController@admin_edit','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(79,91,'Controllers > PagesController > admin_update','Controllers/PagesController@admin_update','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(80,92,'Controllers > PagesController > admin_destroy','Controllers/PagesController@admin_destroy','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(81,93,'Controllers > PagesController > trash_list','Controllers/PagesController@trash_list','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(82,94,'Controllers > PagesController > restore_page','Controllers/PagesController@restore_page','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(83,95,'Controllers > PagesController > admin_trash_status','Controllers/PagesController@admin_trash_status','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(84,96,'Controllers > PagesController > remove_feature_image','Controllers/PagesController@remove_feature_image','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(85,98,'Controllers > MenusController > admin_index','Controllers/MenusController@admin_index','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(86,99,'Controllers > MenusController > admin_create','Controllers/MenusController@admin_create','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(87,100,'Controllers > MenusController > admin_destroy','Controllers/MenusController@admin_destroy','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(88,101,'Controllers > MenusController > ajax_menu_item_delete','Controllers/MenusController@ajax_menu_item_delete','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(89,102,'Controllers > MenusController > admin_select_menu','Controllers/MenusController@admin_select_menu','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(90,103,'Controllers > MenusController > ajax_add_link','Controllers/MenusController@ajax_add_link','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(91,104,'Controllers > MenusController > ajax_add_page','Controllers/MenusController@ajax_add_page','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(92,105,'Controllers > MenusController > search_menus','Controllers/MenusController@search_menus','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(93,107,'Controllers > ToolsController > export','Controllers/ToolsController@export','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(94,108,'Controllers > ToolsController > import','Controllers/ToolsController@import','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(95,110,'Controllers > ThemesController > index','Controllers/ThemesController@index','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(96,111,'Controllers > ThemesController > admin_themes','Controllers/ThemesController@admin_themes','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(97,112,'Controllers > ThemesController > import_theme','Controllers/ThemesController@import_theme','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(98,113,'Controllers > ThemesController > add_theme','Controllers/ThemesController@add_theme','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(99,114,'Controllers > ThemesController > add_admin_theme','Controllers/ThemesController@add_admin_theme','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(100,115,'Controllers > ThemesController > install_theme','Controllers/ThemesController@install_theme','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(101,116,'Controllers > ThemesController > install_upload_theme','Controllers/ThemesController@install_upload_theme','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(102,117,'Controllers > ThemesController > delete','Controllers/ThemesController@delete','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(103,119,'Controllers > MagicEditorsController > admin_use_me','Controllers/MagicEditorsController@admin_use_me','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(104,120,'Controllers > MagicEditorsController > add_element','Controllers/MagicEditorsController@add_element','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(105,121,'Controllers > MagicEditorsController > admin_edit_section','Controllers/MagicEditorsController@admin_edit_section','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(106,122,'Controllers > MagicEditorsController > admin_update_element','Controllers/MagicEditorsController@admin_update_element','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(107,123,'Controllers > MagicEditorsController > admin_remove_image','Controllers/MagicEditorsController@admin_remove_image','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(108,124,'Controllers > MagicEditorsController > get_page_content','Controllers/MagicEditorsController@get_page_content','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(109,125,'Controllers > MagicEditorsController > get_all_cpt','Controllers/MagicEditorsController@get_all_cpt','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(110,126,'Controllers > MagicEditorsController > get_post_by_cpt','Controllers/MagicEditorsController@get_post_by_cpt','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(111,127,'Controllers > MagicEditorsController > get_post_taxonomy','Controllers/MagicEditorsController@get_post_taxonomy','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(112,128,'Controllers > MagicEditorsController > get_post_by_category','Controllers/MagicEditorsController@get_post_by_category','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(113,129,'Controllers > MagicEditorsController > get_cpt_categories','Controllers/MagicEditorsController@get_cpt_categories','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(114,130,'Controllers > MagicEditorsController > get_post_by_cpt_category','Controllers/MagicEditorsController@get_post_by_cpt_category','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(115,131,'Controllers > MagicEditorsController > ajax_load_more','Controllers/MagicEditorsController@ajax_load_more','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(116,133,'Controllers > NotificationsController > index','Controllers/NotificationsController@index','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(117,134,'Controllers > NotificationsController > create','Controllers/NotificationsController@create','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(118,135,'Controllers > NotificationsController > store','Controllers/NotificationsController@store','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(119,136,'Controllers > NotificationsController > edit','Controllers/NotificationsController@edit','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(120,137,'Controllers > NotificationsController > update','Controllers/NotificationsController@update','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(121,138,'Controllers > NotificationsController > destroy','Controllers/NotificationsController@destroy','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(122,139,'Controllers > NotificationsController > settings','Controllers/NotificationsController@settings','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(123,140,'Controllers > NotificationsController > notifications_config','Controllers/NotificationsController@notifications_config','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(124,141,'Controllers > NotificationsController > edit_template','Controllers/NotificationsController@edit_template','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(125,142,'Controllers > NotificationsController > edit_email_template','Controllers/NotificationsController@edit_email_template','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(126,143,'Controllers > NotificationsController > edit_web_template','Controllers/NotificationsController@edit_web_template','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(127,144,'Controllers > NotificationsController > edit_sms_template','Controllers/NotificationsController@edit_sms_template','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(128,146,'Controllers > CommentsController > admin_index','Controllers/CommentsController@admin_index','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(129,147,'Controllers > CommentsController > admin_edit','Controllers/CommentsController@admin_edit','web','user-define','2026-11-12 00:16:09','2026-11-12 00:16:09'),(130,148,'Controllers > CommentsController > admin_update','Controllers/CommentsController@admin_update','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(131,149,'Controllers > CommentsController > admin_trash','Controllers/CommentsController@admin_trash','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(132,150,'Controllers > CommentsController > admin_destroy','Controllers/CommentsController@admin_destroy','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(133,151,'Controllers > CommentsController > admin_store','Controllers/CommentsController@admin_store','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(134,153,'Controllers > ConfigurationsController > admin_index','Controllers/ConfigurationsController@admin_index','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(135,154,'Controllers > ConfigurationsController > admin_add','Controllers/ConfigurationsController@admin_add','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(136,155,'Controllers > ConfigurationsController > admin_edit','Controllers/ConfigurationsController@admin_edit','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(137,156,'Controllers > ConfigurationsController > admin_delete','Controllers/ConfigurationsController@admin_delete','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(138,157,'Controllers > ConfigurationsController > admin_view','Controllers/ConfigurationsController@admin_view','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(139,158,'Controllers > ConfigurationsController > admin_reading','Controllers/ConfigurationsController@admin_reading','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(140,159,'Controllers > ConfigurationsController > admin_settings','Controllers/ConfigurationsController@admin_settings','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(141,160,'Controllers > ConfigurationsController > admin_prefix','Controllers/ConfigurationsController@admin_prefix','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(142,161,'Controllers > ConfigurationsController > save_config','Controllers/ConfigurationsController@save_config','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(143,162,'Controllers > ConfigurationsController > admin_change_theme','Controllers/ConfigurationsController@admin_change_theme','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(144,163,'Controllers > ConfigurationsController > admin_change','Controllers/ConfigurationsController@admin_change','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(145,164,'Controllers > ConfigurationsController > admin_moveup','Controllers/ConfigurationsController@admin_moveup','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(146,165,'Controllers > ConfigurationsController > admin_movedown','Controllers/ConfigurationsController@admin_movedown','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(147,166,'Controllers > ConfigurationsController > save_permalink','Controllers/ConfigurationsController@save_permalink','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(148,167,'Controllers > ConfigurationsController > upload_editor_image','Controllers/ConfigurationsController@upload_editor_image','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(149,168,'Controllers > ConfigurationsController > remove_config_image','Controllers/ConfigurationsController@remove_config_image','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(150,169,'Controllers > ConfigurationsController > date_time_format','Controllers/ConfigurationsController@date_time_format','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(151,243,'Controllers > ConfigurationsController > make_slug','Controllers/ConfigurationsController@make_slug','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(152,244,'Controllers > ConfigurationsController > upload_files','Controllers/ConfigurationsController@upload_files','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(153,245,'Controllers > ConfigurationsController > remove_file','Controllers/ConfigurationsController@remove_file','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(154,246,'Controllers > ConfigurationsController > ckeditor_uploads','Controllers/ConfigurationsController@ckeditor_uploads','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(155,249,'Controllers > HomeController > themelanguage','Controllers/HomeController@themelanguage','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(156,250,'Controllers > HomeController > comment_store','Controllers/HomeController@comment_store','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(157,173,'CustomField > CustomFieldsController > get_custom_field','CustomField/CustomFieldsController@get_custom_field','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(158,174,'CustomField > CustomFieldsController > index','CustomField/CustomFieldsController@index','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(159,175,'CustomField > CustomFieldsController > create','CustomField/CustomFieldsController@create','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(160,176,'CustomField > CustomFieldsController > store','CustomField/CustomFieldsController@store','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(161,177,'CustomField > CustomFieldsController > edit','CustomField/CustomFieldsController@edit','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(162,178,'CustomField > CustomFieldsController > update','CustomField/CustomFieldsController@update','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(163,179,'CustomField > CustomFieldsController > destroy','CustomField/CustomFieldsController@destroy','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(164,180,'CustomField > CustomFieldsController > remove_image','CustomField/CustomFieldsController@remove_image','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(165,181,'CustomField > CustomFieldsController > ajax_modal','CustomField/CustomFieldsController@ajax_modal','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(166,185,'Installation > InstallationController > welcome','Installation/InstallationController@welcome','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(167,186,'Installation > InstallationController > environmentWizard','Installation/InstallationController@environmentWizard','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(168,187,'Installation > InstallationController > saveWizard','Installation/InstallationController@saveWizard','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(169,188,'Installation > InstallationController > database','Installation/InstallationController@database','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(170,189,'Installation > InstallationController > admin','Installation/InstallationController@admin','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(171,190,'Installation > InstallationController > saveAdmin','Installation/InstallationController@saveAdmin','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(172,191,'Installation > InstallationController > finish','Installation/InstallationController@finish','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(173,192,'Installation > InstallationController > requirements','Installation/InstallationController@requirements','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(174,196,'WCPT > W3CPTController > index','WCPT/W3CPTController@index','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(175,197,'WCPT > W3CPTController > save','WCPT/W3CPTController@save','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(176,198,'WCPT > W3CPTController > destroy','WCPT/W3CPTController@destroy','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(177,199,'WCPT > W3CPTController > index_taxo','WCPT/W3CPTController@index_taxo','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(178,200,'WCPT > W3CPTController > save_taxo','WCPT/W3CPTController@save_taxo','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(179,201,'WCPT > W3CPTController > destroy_taxo','WCPT/W3CPTController@destroy_taxo','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(180,202,'WCPT > W3CPTController > trash_cpt','WCPT/W3CPTController@trash_cpt','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(181,203,'WCPT > W3CPTController > trash_taxo','WCPT/W3CPTController@trash_taxo','web','user-define','2026-11-12 00:16:10','2026-11-12 00:16:10'),(182,204,'WCPT > W3CPTController > trash_list','WCPT/W3CPTController@trash_list','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(183,205,'WCPT > W3CPTController > trash_taxo_list','WCPT/W3CPTController@trash_taxo_list','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(184,206,'WCPT > W3CPTController > resotre_cpt_taxo','WCPT/W3CPTController@resotre_cpt_taxo','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(185,208,'WCPT > BlogsController > admin_index','WCPT/BlogsController@admin_index','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(186,209,'WCPT > BlogsController > admin_create','WCPT/BlogsController@admin_create','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(187,210,'WCPT > BlogsController > admin_store','WCPT/BlogsController@admin_store','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(188,211,'WCPT > BlogsController > admin_edit','WCPT/BlogsController@admin_edit','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(189,212,'WCPT > BlogsController > admin_update','WCPT/BlogsController@admin_update','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(190,213,'WCPT > BlogsController > admin_destroy','WCPT/BlogsController@admin_destroy','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(191,214,'WCPT > BlogsController > admin_trash_status','WCPT/BlogsController@admin_trash_status','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(192,215,'WCPT > BlogsController > restore_blog','WCPT/BlogsController@restore_blog','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(193,216,'WCPT > BlogsController > trash_list','WCPT/BlogsController@trash_list','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(194,217,'WCPT > BlogsController > remove_feature_image','WCPT/BlogsController@remove_feature_image','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(195,219,'WCPT > BlogCategoriesController > list','WCPT/BlogCategoriesController@list','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(196,220,'WCPT > BlogCategoriesController > admin_index','WCPT/BlogCategoriesController@admin_index','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(197,221,'WCPT > BlogCategoriesController > admin_create','WCPT/BlogCategoriesController@admin_create','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(198,222,'WCPT > BlogCategoriesController > admin_store','WCPT/BlogCategoriesController@admin_store','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(199,223,'WCPT > BlogCategoriesController > admin_edit','WCPT/BlogCategoriesController@admin_edit','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(200,224,'WCPT > BlogCategoriesController > admin_update','WCPT/BlogCategoriesController@admin_update','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(201,225,'WCPT > BlogCategoriesController > admin_destroy','WCPT/BlogCategoriesController@admin_destroy','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(202,226,'WCPT > BlogCategoriesController > admin_trash_status','WCPT/BlogCategoriesController@admin_trash_status','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(203,227,'WCPT > BlogCategoriesController > admin_ajax_add_category','WCPT/BlogCategoriesController@admin_ajax_add_category','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(204,228,'WCPT > BlogCategoriesController > admin_moveup','WCPT/BlogCategoriesController@admin_moveup','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(205,229,'WCPT > BlogCategoriesController > admin_movedown','WCPT/BlogCategoriesController@admin_movedown','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(206,231,'WCPT > BlogTagsController > list','WCPT/BlogTagsController@list','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(207,232,'WCPT > BlogTagsController > admin_index','WCPT/BlogTagsController@admin_index','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(208,233,'WCPT > BlogTagsController > admin_create','WCPT/BlogTagsController@admin_create','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(209,234,'WCPT > BlogTagsController > admin_store','WCPT/BlogTagsController@admin_store','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(210,235,'WCPT > BlogTagsController > admin_edit','WCPT/BlogTagsController@admin_edit','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(211,236,'WCPT > BlogTagsController > admin_update','WCPT/BlogTagsController@admin_update','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(212,237,'WCPT > BlogTagsController > admin_destroy','WCPT/BlogTagsController@admin_destroy','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(213,241,'WOptions > W3OptionsController > theme_options','WOptions/W3OptionsController@theme_options','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11'),(214,242,'WOptions > W3OptionsController > theme_options_save','WOptions/W3OptionsController@theme_options_save','web','user-define','2026-11-12 00:16:11','2026-11-12 00:16:11');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `module` text COLLATE utf8mb4_unicode_ci COMMENT 'for laravel plugin/modules roles',
  `level` tinyint NOT NULL DEFAULT '0' COMMENT 'to maintain hierarchy',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Super Admin','web','System Admin',NULL,0,'2026-11-12 00:16:06','2026-11-12 00:16:06'),(2,'Admin','web','System Admin',NULL,0,'2026-11-12 00:16:06','2026-11-12 00:16:06'),(3,'Manager','web','System Admin',NULL,0,'2026-11-12 00:16:06','2026-11-12 00:16:06'),(4,'Customer','web','System Admin',NULL,0,'2026-11-12 00:16:06','2026-11-12 00:16:06');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temp_permissions`
--

DROP TABLE IF EXISTS `temp_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temp_permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `controller` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('App','Module','Controller','Action') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'App',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=251 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temp_permissions`
--

LOCK TABLES `temp_permissions` WRITE;
/*!40000 ALTER TABLE `temp_permissions` DISABLE KEYS */;
INSERT INTO `temp_permissions` VALUES (1,0,'Controllers','App\\Http\\Controllers\\Admin\\PermissionsController@index',NULL,NULL,'App',NULL,NULL),(2,1,'Admin','App\\Http\\Controllers\\Admin\\PermissionsController@index',NULL,NULL,'App',NULL,NULL),(3,2,'App\\Http\\Controllers\\Admin\\PermissionsController','App\\Http\\Controllers\\Admin\\PermissionsController@index','PermissionsController',NULL,'Controller',NULL,NULL),(4,3,'index','App\\Http\\Controllers\\Admin\\PermissionsController@index','PermissionsController','index','Action',NULL,NULL),(5,3,'roles_permissions','App\\Http\\Controllers\\Admin\\PermissionsController@roles_permissions','PermissionsController','roles_permissions','Action',NULL,NULL),(6,3,'role_permissions','App\\Http\\Controllers\\Admin\\PermissionsController@role_permissions','PermissionsController','role_permissions','Action',NULL,NULL),(7,3,'user_permissions','App\\Http\\Controllers\\Admin\\PermissionsController@user_permissions','PermissionsController','user_permissions','Action',NULL,NULL),(8,3,'manage_user_permissions','App\\Http\\Controllers\\Admin\\PermissionsController@manage_user_permissions','PermissionsController','manage_user_permissions','Action',NULL,NULL),(9,3,'manage_role_all_permissions','App\\Http\\Controllers\\Admin\\PermissionsController@manage_role_all_permissions','PermissionsController','manage_role_all_permissions','Action',NULL,NULL),(10,3,'manage_role_permission','App\\Http\\Controllers\\Admin\\PermissionsController@manage_role_permission','PermissionsController','manage_role_permission','Action',NULL,NULL),(11,3,'manage_user_permission','App\\Http\\Controllers\\Admin\\PermissionsController@manage_user_permission','PermissionsController','manage_user_permission','Action',NULL,NULL),(12,3,'delete_user_permission','App\\Http\\Controllers\\Admin\\PermissionsController@delete_user_permission','PermissionsController','delete_user_permission','Action',NULL,NULL),(13,3,'manage_user_all_permission','App\\Http\\Controllers\\Admin\\PermissionsController@manage_user_all_permission','PermissionsController','manage_user_all_permission','Action',NULL,NULL),(14,3,'temp_permissions','App\\Http\\Controllers\\Admin\\PermissionsController@temp_permissions','PermissionsController','temp_permissions','Action',NULL,NULL),(15,3,'generate_permissions','App\\Http\\Controllers\\Admin\\PermissionsController@generate_permissions','PermissionsController','generate_permissions','Action',NULL,NULL),(16,3,'add_to_permissions','App\\Http\\Controllers\\Admin\\PermissionsController@add_to_permissions','PermissionsController','add_to_permissions','Action',NULL,NULL),(17,3,'permission_by_action','App\\Http\\Controllers\\Admin\\PermissionsController@permission_by_action','PermissionsController','permission_by_action','Action',NULL,NULL),(18,3,'get_users_by_role','App\\Http\\Controllers\\Admin\\PermissionsController@get_users_by_role','PermissionsController','get_users_by_role','Action',NULL,NULL),(19,3,'get_permission_by_user','App\\Http\\Controllers\\Admin\\PermissionsController@get_permission_by_user','PermissionsController','get_permission_by_user','Action',NULL,NULL),(20,2,'App\\Http\\Controllers\\Admin\\DashboardController','App\\Http\\Controllers\\Admin\\DashboardController@dashboard','DashboardController',NULL,'Controller',NULL,NULL),(21,20,'dashboard','App\\Http\\Controllers\\Admin\\DashboardController@dashboard','DashboardController','dashboard','Action',NULL,NULL),(22,2,'App\\Http\\Controllers\\Admin\\UsersController','App\\Http\\Controllers\\Admin\\UsersController@index','UsersController',NULL,'Controller',NULL,NULL),(23,22,'index','App\\Http\\Controllers\\Admin\\UsersController@index','UsersController','index','Action',NULL,NULL),(24,22,'create','App\\Http\\Controllers\\Admin\\UsersController@create','UsersController','create','Action',NULL,NULL),(25,22,'store','App\\Http\\Controllers\\Admin\\UsersController@store','UsersController','store','Action',NULL,NULL),(26,22,'edit','App\\Http\\Controllers\\Admin\\UsersController@edit','UsersController','edit','Action',NULL,NULL),(27,22,'update','App\\Http\\Controllers\\Admin\\UsersController@update','UsersController','update','Action',NULL,NULL),(28,22,'destroy','App\\Http\\Controllers\\Admin\\UsersController@destroy','UsersController','destroy','Action',NULL,NULL),(29,22,'update_password','App\\Http\\Controllers\\Admin\\UsersController@update_password','UsersController','update_password','Action',NULL,NULL),(30,22,'update_user_roles','App\\Http\\Controllers\\Admin\\UsersController@update_user_roles','UsersController','update_user_roles','Action',NULL,NULL),(31,22,'profile','App\\Http\\Controllers\\Admin\\UsersController@profile','UsersController','profile','Action',NULL,NULL),(32,22,'remove_user_image','App\\Http\\Controllers\\Admin\\UsersController@remove_user_image','UsersController','remove_user_image','Action',NULL,NULL),(33,2,'App\\Http\\Controllers\\Admin\\RolesController','App\\Http\\Controllers\\Admin\\RolesController@index','RolesController',NULL,'Controller',NULL,NULL),(34,33,'index','App\\Http\\Controllers\\Admin\\RolesController@index','RolesController','index','Action',NULL,NULL),(35,33,'create','App\\Http\\Controllers\\Admin\\RolesController@create','RolesController','create','Action',NULL,NULL),(36,33,'store','App\\Http\\Controllers\\Admin\\RolesController@store','RolesController','store','Action',NULL,NULL),(37,33,'edit','App\\Http\\Controllers\\Admin\\RolesController@edit','RolesController','edit','Action',NULL,NULL),(38,33,'update','App\\Http\\Controllers\\Admin\\RolesController@update','RolesController','update','Action',NULL,NULL),(39,33,'destroy','App\\Http\\Controllers\\Admin\\RolesController@destroy','RolesController','destroy','Action',NULL,NULL),(40,2,'App\\Http\\Controllers\\Admin\\LanguageController','App\\Http\\Controllers\\Admin\\LanguageController@index','LanguageController',NULL,'Controller',NULL,NULL),(41,40,'index','App\\Http\\Controllers\\Admin\\LanguageController@index','LanguageController','index','Action',NULL,NULL),(42,40,'show','App\\Http\\Controllers\\Admin\\LanguageController@show','LanguageController','show','Action',NULL,NULL),(43,40,'translate','App\\Http\\Controllers\\Admin\\LanguageController@translate','LanguageController','translate','Action',NULL,NULL),(44,40,'add_language','App\\Http\\Controllers\\Admin\\LanguageController@add_language','LanguageController','add_language','Action',NULL,NULL),(45,2,'App\\Http\\Controllers\\Admin\\BlogsController','App\\Http\\Controllers\\Admin\\BlogsController@admin_index','BlogsController',NULL,'Controller',NULL,NULL),(46,45,'admin_index','App\\Http\\Controllers\\Admin\\BlogsController@admin_index','BlogsController','admin_index','Action',NULL,NULL),(47,45,'admin_create','App\\Http\\Controllers\\Admin\\BlogsController@admin_create','BlogsController','admin_create','Action',NULL,NULL),(48,45,'admin_store','App\\Http\\Controllers\\Admin\\BlogsController@admin_store','BlogsController','admin_store','Action',NULL,NULL),(49,45,'admin_edit','App\\Http\\Controllers\\Admin\\BlogsController@admin_edit','BlogsController','admin_edit','Action',NULL,NULL),(50,45,'admin_update','App\\Http\\Controllers\\Admin\\BlogsController@admin_update','BlogsController','admin_update','Action',NULL,NULL),(51,45,'admin_destroy','App\\Http\\Controllers\\Admin\\BlogsController@admin_destroy','BlogsController','admin_destroy','Action',NULL,NULL),(52,45,'admin_trash_status','App\\Http\\Controllers\\Admin\\BlogsController@admin_trash_status','BlogsController','admin_trash_status','Action',NULL,NULL),(53,45,'restore_blog','App\\Http\\Controllers\\Admin\\BlogsController@restore_blog','BlogsController','restore_blog','Action',NULL,NULL),(54,45,'trash_list','App\\Http\\Controllers\\Admin\\BlogsController@trash_list','BlogsController','trash_list','Action',NULL,NULL),(55,45,'remove_feature_image','App\\Http\\Controllers\\Admin\\BlogsController@remove_feature_image','BlogsController','remove_feature_image','Action',NULL,NULL),(56,2,'App\\Http\\Controllers\\Admin\\BlogCategoriesController','App\\Http\\Controllers\\Admin\\BlogCategoriesController@list','BlogCategoriesController',NULL,'Controller',NULL,NULL),(57,56,'list','App\\Http\\Controllers\\Admin\\BlogCategoriesController@list','BlogCategoriesController','list','Action',NULL,NULL),(58,56,'admin_index','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_index','BlogCategoriesController','admin_index','Action',NULL,NULL),(59,56,'admin_create','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_create','BlogCategoriesController','admin_create','Action',NULL,NULL),(60,56,'admin_store','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_store','BlogCategoriesController','admin_store','Action',NULL,NULL),(61,56,'admin_edit','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_edit','BlogCategoriesController','admin_edit','Action',NULL,NULL),(62,56,'admin_update','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_update','BlogCategoriesController','admin_update','Action',NULL,NULL),(63,56,'admin_destroy','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_destroy','BlogCategoriesController','admin_destroy','Action',NULL,NULL),(64,56,'admin_trash_status','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_trash_status','BlogCategoriesController','admin_trash_status','Action',NULL,NULL),(65,56,'admin_ajax_add_category','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_ajax_add_category','BlogCategoriesController','admin_ajax_add_category','Action',NULL,NULL),(66,56,'admin_moveup','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_moveup','BlogCategoriesController','admin_moveup','Action',NULL,NULL),(67,56,'admin_movedown','App\\Http\\Controllers\\Admin\\BlogCategoriesController@admin_movedown','BlogCategoriesController','admin_movedown','Action',NULL,NULL),(68,2,'App\\Http\\Controllers\\Admin\\BlogTagsController','App\\Http\\Controllers\\Admin\\BlogTagsController@list','BlogTagsController',NULL,'Controller',NULL,NULL),(69,68,'list','App\\Http\\Controllers\\Admin\\BlogTagsController@list','BlogTagsController','list','Action',NULL,NULL),(70,68,'admin_index','App\\Http\\Controllers\\Admin\\BlogTagsController@admin_index','BlogTagsController','admin_index','Action',NULL,NULL),(71,68,'admin_create','App\\Http\\Controllers\\Admin\\BlogTagsController@admin_create','BlogTagsController','admin_create','Action',NULL,NULL),(72,68,'admin_store','App\\Http\\Controllers\\Admin\\BlogTagsController@admin_store','BlogTagsController','admin_store','Action',NULL,NULL),(73,68,'admin_edit','App\\Http\\Controllers\\Admin\\BlogTagsController@admin_edit','BlogTagsController','admin_edit','Action',NULL,NULL),(74,68,'admin_update','App\\Http\\Controllers\\Admin\\BlogTagsController@admin_update','BlogTagsController','admin_update','Action',NULL,NULL),(75,68,'admin_destroy','App\\Http\\Controllers\\Admin\\BlogTagsController@admin_destroy','BlogTagsController','admin_destroy','Action',NULL,NULL),(76,2,'App\\Http\\Controllers\\Admin\\WidgetsController','App\\Http\\Controllers\\Admin\\WidgetsController@index','WidgetsController',NULL,'Controller',NULL,NULL),(77,76,'index','App\\Http\\Controllers\\Admin\\WidgetsController@index','WidgetsController','index','Action',NULL,NULL),(78,76,'create','App\\Http\\Controllers\\Admin\\WidgetsController@create','WidgetsController','create','Action',NULL,NULL),(79,76,'store','App\\Http\\Controllers\\Admin\\WidgetsController@store','WidgetsController','store','Action',NULL,NULL),(80,76,'edit','App\\Http\\Controllers\\Admin\\WidgetsController@edit','WidgetsController','edit','Action',NULL,NULL),(81,76,'update','App\\Http\\Controllers\\Admin\\WidgetsController@update','WidgetsController','update','Action',NULL,NULL),(82,76,'destroy','App\\Http\\Controllers\\Admin\\WidgetsController@destroy','WidgetsController','destroy','Action',NULL,NULL),(83,76,'destroy_block','App\\Http\\Controllers\\Admin\\WidgetsController@destroy_block','WidgetsController','destroy_block','Action',NULL,NULL),(84,76,'create_or_update_block','App\\Http\\Controllers\\Admin\\WidgetsController@create_or_update_block','WidgetsController','create_or_update_block','Action',NULL,NULL),(85,76,'update_block','App\\Http\\Controllers\\Admin\\WidgetsController@update_block','WidgetsController','update_block','Action',NULL,NULL),(86,2,'App\\Http\\Controllers\\Admin\\PagesController','App\\Http\\Controllers\\Admin\\PagesController@admin_index','PagesController',NULL,'Controller',NULL,NULL),(87,86,'admin_index','App\\Http\\Controllers\\Admin\\PagesController@admin_index','PagesController','admin_index','Action',NULL,NULL),(88,86,'admin_create','App\\Http\\Controllers\\Admin\\PagesController@admin_create','PagesController','admin_create','Action',NULL,NULL),(89,86,'admin_store','App\\Http\\Controllers\\Admin\\PagesController@admin_store','PagesController','admin_store','Action',NULL,NULL),(90,86,'admin_edit','App\\Http\\Controllers\\Admin\\PagesController@admin_edit','PagesController','admin_edit','Action',NULL,NULL),(91,86,'admin_update','App\\Http\\Controllers\\Admin\\PagesController@admin_update','PagesController','admin_update','Action',NULL,NULL),(92,86,'admin_destroy','App\\Http\\Controllers\\Admin\\PagesController@admin_destroy','PagesController','admin_destroy','Action',NULL,NULL),(93,86,'trash_list','App\\Http\\Controllers\\Admin\\PagesController@trash_list','PagesController','trash_list','Action',NULL,NULL),(94,86,'restore_page','App\\Http\\Controllers\\Admin\\PagesController@restore_page','PagesController','restore_page','Action',NULL,NULL),(95,86,'admin_trash_status','App\\Http\\Controllers\\Admin\\PagesController@admin_trash_status','PagesController','admin_trash_status','Action',NULL,NULL),(96,86,'remove_feature_image','App\\Http\\Controllers\\Admin\\PagesController@remove_feature_image','PagesController','remove_feature_image','Action',NULL,NULL),(97,2,'App\\Http\\Controllers\\Admin\\MenusController','App\\Http\\Controllers\\Admin\\MenusController@admin_index','MenusController',NULL,'Controller',NULL,NULL),(98,97,'admin_index','App\\Http\\Controllers\\Admin\\MenusController@admin_index','MenusController','admin_index','Action',NULL,NULL),(99,97,'admin_create','App\\Http\\Controllers\\Admin\\MenusController@admin_create','MenusController','admin_create','Action',NULL,NULL),(100,97,'admin_destroy','App\\Http\\Controllers\\Admin\\MenusController@admin_destroy','MenusController','admin_destroy','Action',NULL,NULL),(101,97,'ajax_menu_item_delete','App\\Http\\Controllers\\Admin\\MenusController@ajax_menu_item_delete','MenusController','ajax_menu_item_delete','Action',NULL,NULL),(102,97,'admin_select_menu','App\\Http\\Controllers\\Admin\\MenusController@admin_select_menu','MenusController','admin_select_menu','Action',NULL,NULL),(103,97,'ajax_add_link','App\\Http\\Controllers\\Admin\\MenusController@ajax_add_link','MenusController','ajax_add_link','Action',NULL,NULL),(104,97,'ajax_add_page','App\\Http\\Controllers\\Admin\\MenusController@ajax_add_page','MenusController','ajax_add_page','Action',NULL,NULL),(105,97,'search_menus','App\\Http\\Controllers\\Admin\\MenusController@search_menus','MenusController','search_menus','Action',NULL,NULL),(106,2,'App\\Http\\Controllers\\Admin\\ToolsController','App\\Http\\Controllers\\Admin\\ToolsController@export','ToolsController',NULL,'Controller',NULL,NULL),(107,106,'export','App\\Http\\Controllers\\Admin\\ToolsController@export','ToolsController','export','Action',NULL,NULL),(108,106,'import','App\\Http\\Controllers\\Admin\\ToolsController@import','ToolsController','import','Action',NULL,NULL),(109,2,'App\\Http\\Controllers\\Admin\\ThemesController','App\\Http\\Controllers\\Admin\\ThemesController@index','ThemesController',NULL,'Controller',NULL,NULL),(110,109,'index','App\\Http\\Controllers\\Admin\\ThemesController@index','ThemesController','index','Action',NULL,NULL),(111,109,'admin_themes','App\\Http\\Controllers\\Admin\\ThemesController@admin_themes','ThemesController','admin_themes','Action',NULL,NULL),(112,109,'import_theme','App\\Http\\Controllers\\Admin\\ThemesController@import_theme','ThemesController','import_theme','Action',NULL,NULL),(113,109,'add_theme','App\\Http\\Controllers\\Admin\\ThemesController@add_theme','ThemesController','add_theme','Action',NULL,NULL),(114,109,'add_admin_theme','App\\Http\\Controllers\\Admin\\ThemesController@add_admin_theme','ThemesController','add_admin_theme','Action',NULL,NULL),(115,109,'install_theme','App\\Http\\Controllers\\Admin\\ThemesController@install_theme','ThemesController','install_theme','Action',NULL,NULL),(116,109,'install_upload_theme','App\\Http\\Controllers\\Admin\\ThemesController@install_upload_theme','ThemesController','install_upload_theme','Action',NULL,NULL),(117,109,'delete','App\\Http\\Controllers\\Admin\\ThemesController@delete','ThemesController','delete','Action',NULL,NULL),(118,2,'App\\Http\\Controllers\\Admin\\MagicEditorsController','App\\Http\\Controllers\\Admin\\MagicEditorsController@admin_use_me','MagicEditorsController',NULL,'Controller',NULL,NULL),(119,118,'admin_use_me','App\\Http\\Controllers\\Admin\\MagicEditorsController@admin_use_me','MagicEditorsController','admin_use_me','Action',NULL,NULL),(120,118,'add_element','App\\Http\\Controllers\\Admin\\MagicEditorsController@add_element','MagicEditorsController','add_element','Action',NULL,NULL),(121,118,'admin_edit_section','App\\Http\\Controllers\\Admin\\MagicEditorsController@admin_edit_section','MagicEditorsController','admin_edit_section','Action',NULL,NULL),(122,118,'admin_update_element','App\\Http\\Controllers\\Admin\\MagicEditorsController@admin_update_element','MagicEditorsController','admin_update_element','Action',NULL,NULL),(123,118,'admin_remove_image','App\\Http\\Controllers\\Admin\\MagicEditorsController@admin_remove_image','MagicEditorsController','admin_remove_image','Action',NULL,NULL),(124,118,'get_page_content','App\\Http\\Controllers\\Admin\\MagicEditorsController@get_page_content','MagicEditorsController','get_page_content','Action',NULL,NULL),(125,118,'get_all_cpt','App\\Http\\Controllers\\Admin\\MagicEditorsController@get_all_cpt','MagicEditorsController','get_all_cpt','Action',NULL,NULL),(126,118,'get_post_by_cpt','App\\Http\\Controllers\\Admin\\MagicEditorsController@get_post_by_cpt','MagicEditorsController','get_post_by_cpt','Action',NULL,NULL),(127,118,'get_post_taxonomy','App\\Http\\Controllers\\Admin\\MagicEditorsController@get_post_taxonomy','MagicEditorsController','get_post_taxonomy','Action',NULL,NULL),(128,118,'get_post_by_category','App\\Http\\Controllers\\Admin\\MagicEditorsController@get_post_by_category','MagicEditorsController','get_post_by_category','Action',NULL,NULL),(129,118,'get_cpt_categories','App\\Http\\Controllers\\Admin\\MagicEditorsController@get_cpt_categories','MagicEditorsController','get_cpt_categories','Action',NULL,NULL),(130,118,'get_post_by_cpt_category','App\\Http\\Controllers\\Admin\\MagicEditorsController@get_post_by_cpt_category','MagicEditorsController','get_post_by_cpt_category','Action',NULL,NULL),(131,118,'ajax_load_more','App\\Http\\Controllers\\Admin\\MagicEditorsController@ajax_load_more','MagicEditorsController','ajax_load_more','Action',NULL,NULL),(132,2,'App\\Http\\Controllers\\Admin\\NotificationsController','App\\Http\\Controllers\\Admin\\NotificationsController@index','NotificationsController',NULL,'Controller',NULL,NULL),(133,132,'index','App\\Http\\Controllers\\Admin\\NotificationsController@index','NotificationsController','index','Action',NULL,NULL),(134,132,'create','App\\Http\\Controllers\\Admin\\NotificationsController@create','NotificationsController','create','Action',NULL,NULL),(135,132,'store','App\\Http\\Controllers\\Admin\\NotificationsController@store','NotificationsController','store','Action',NULL,NULL),(136,132,'edit','App\\Http\\Controllers\\Admin\\NotificationsController@edit','NotificationsController','edit','Action',NULL,NULL),(137,132,'update','App\\Http\\Controllers\\Admin\\NotificationsController@update','NotificationsController','update','Action',NULL,NULL),(138,132,'destroy','App\\Http\\Controllers\\Admin\\NotificationsController@destroy','NotificationsController','destroy','Action',NULL,NULL),(139,132,'settings','App\\Http\\Controllers\\Admin\\NotificationsController@settings','NotificationsController','settings','Action',NULL,NULL),(140,132,'notifications_config','App\\Http\\Controllers\\Admin\\NotificationsController@notifications_config','NotificationsController','notifications_config','Action',NULL,NULL),(141,132,'edit_template','App\\Http\\Controllers\\Admin\\NotificationsController@edit_template','NotificationsController','edit_template','Action',NULL,NULL),(142,132,'edit_email_template','App\\Http\\Controllers\\Admin\\NotificationsController@edit_email_template','NotificationsController','edit_email_template','Action',NULL,NULL),(143,132,'edit_web_template','App\\Http\\Controllers\\Admin\\NotificationsController@edit_web_template','NotificationsController','edit_web_template','Action',NULL,NULL),(144,132,'edit_sms_template','App\\Http\\Controllers\\Admin\\NotificationsController@edit_sms_template','NotificationsController','edit_sms_template','Action',NULL,NULL),(145,2,'App\\Http\\Controllers\\Admin\\CommentsController','App\\Http\\Controllers\\Admin\\CommentsController@admin_index','CommentsController',NULL,'Controller',NULL,NULL),(146,145,'admin_index','App\\Http\\Controllers\\Admin\\CommentsController@admin_index','CommentsController','admin_index','Action',NULL,NULL),(147,145,'admin_edit','App\\Http\\Controllers\\Admin\\CommentsController@admin_edit','CommentsController','admin_edit','Action',NULL,NULL),(148,145,'admin_update','App\\Http\\Controllers\\Admin\\CommentsController@admin_update','CommentsController','admin_update','Action',NULL,NULL),(149,145,'admin_trash','App\\Http\\Controllers\\Admin\\CommentsController@admin_trash','CommentsController','admin_trash','Action',NULL,NULL),(150,145,'admin_destroy','App\\Http\\Controllers\\Admin\\CommentsController@admin_destroy','CommentsController','admin_destroy','Action',NULL,NULL),(151,145,'admin_store','App\\Http\\Controllers\\Admin\\CommentsController@admin_store','CommentsController','admin_store','Action',NULL,NULL),(152,2,'App\\Http\\Controllers\\Admin\\ConfigurationsController','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_index','ConfigurationsController',NULL,'Controller',NULL,NULL),(153,152,'admin_index','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_index','ConfigurationsController','admin_index','Action',NULL,NULL),(154,152,'admin_add','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_add','ConfigurationsController','admin_add','Action',NULL,NULL),(155,152,'admin_edit','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_edit','ConfigurationsController','admin_edit','Action',NULL,NULL),(156,152,'admin_delete','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_delete','ConfigurationsController','admin_delete','Action',NULL,NULL),(157,152,'admin_view','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_view','ConfigurationsController','admin_view','Action',NULL,NULL),(158,152,'admin_reading','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_reading','ConfigurationsController','admin_reading','Action',NULL,NULL),(159,152,'admin_settings','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_settings','ConfigurationsController','admin_settings','Action',NULL,NULL),(160,152,'admin_prefix','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_prefix','ConfigurationsController','admin_prefix','Action',NULL,NULL),(161,152,'save_config','App\\Http\\Controllers\\Admin\\ConfigurationsController@save_config','ConfigurationsController','save_config','Action',NULL,NULL),(162,152,'admin_change_theme','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_change_theme','ConfigurationsController','admin_change_theme','Action',NULL,NULL),(163,152,'admin_change','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_change','ConfigurationsController','admin_change','Action',NULL,NULL),(164,152,'admin_moveup','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_moveup','ConfigurationsController','admin_moveup','Action',NULL,NULL),(165,152,'admin_movedown','App\\Http\\Controllers\\Admin\\ConfigurationsController@admin_movedown','ConfigurationsController','admin_movedown','Action',NULL,NULL),(166,152,'save_permalink','App\\Http\\Controllers\\Admin\\ConfigurationsController@save_permalink','ConfigurationsController','save_permalink','Action',NULL,NULL),(167,152,'upload_editor_image','App\\Http\\Controllers\\Admin\\ConfigurationsController@upload_editor_image','ConfigurationsController','upload_editor_image','Action',NULL,NULL),(168,152,'remove_config_image','App\\Http\\Controllers\\Admin\\ConfigurationsController@remove_config_image','ConfigurationsController','remove_config_image','Action',NULL,NULL),(169,152,'date_time_format','App\\Http\\Controllers\\Admin\\ConfigurationsController@date_time_format','ConfigurationsController','date_time_format','Action',NULL,NULL),(170,0,'CustomField 0','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@get_custom_field',NULL,NULL,'Module',NULL,NULL),(171,170,'Controllers 170','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@get_custom_field',NULL,NULL,'Module',NULL,NULL),(172,171,'Modules\\CustomField\\Http\\Controllers\\CustomFieldsController','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@get_custom_field','CustomFieldsController',NULL,'Controller',NULL,NULL),(173,172,'get_custom_field','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@get_custom_field','CustomFieldsController','get_custom_field','Action',NULL,NULL),(174,172,'index','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@index','CustomFieldsController','index','Action',NULL,NULL),(175,172,'create','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@create','CustomFieldsController','create','Action',NULL,NULL),(176,172,'store','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@store','CustomFieldsController','store','Action',NULL,NULL),(177,172,'edit','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@edit','CustomFieldsController','edit','Action',NULL,NULL),(178,172,'update','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@update','CustomFieldsController','update','Action',NULL,NULL),(179,172,'destroy','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@destroy','CustomFieldsController','destroy','Action',NULL,NULL),(180,172,'remove_image','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@remove_image','CustomFieldsController','remove_image','Action',NULL,NULL),(181,172,'ajax_modal','Modules\\CustomField\\Http\\Controllers\\CustomFieldsController@ajax_modal','CustomFieldsController','ajax_modal','Action',NULL,NULL),(182,0,'Installation 0','Modules\\Installation\\Http\\Controllers\\InstallationController@welcome',NULL,NULL,'Module',NULL,NULL),(183,182,'Controllers 182','Modules\\Installation\\Http\\Controllers\\InstallationController@welcome',NULL,NULL,'Module',NULL,NULL),(184,183,'Modules\\Installation\\Http\\Controllers\\InstallationController','Modules\\Installation\\Http\\Controllers\\InstallationController@welcome','InstallationController',NULL,'Controller',NULL,NULL),(185,184,'welcome','Modules\\Installation\\Http\\Controllers\\InstallationController@welcome','InstallationController','welcome','Action',NULL,NULL),(186,184,'environmentWizard','Modules\\Installation\\Http\\Controllers\\InstallationController@environmentWizard','InstallationController','environmentWizard','Action',NULL,NULL),(187,184,'saveWizard','Modules\\Installation\\Http\\Controllers\\InstallationController@saveWizard','InstallationController','saveWizard','Action',NULL,NULL),(188,184,'database','Modules\\Installation\\Http\\Controllers\\InstallationController@database','InstallationController','database','Action',NULL,NULL),(189,184,'admin','Modules\\Installation\\Http\\Controllers\\InstallationController@admin','InstallationController','admin','Action',NULL,NULL),(190,184,'saveAdmin','Modules\\Installation\\Http\\Controllers\\InstallationController@saveAdmin','InstallationController','saveAdmin','Action',NULL,NULL),(191,184,'finish','Modules\\Installation\\Http\\Controllers\\InstallationController@finish','InstallationController','finish','Action',NULL,NULL),(192,184,'requirements','Modules\\Installation\\Http\\Controllers\\InstallationController@requirements','InstallationController','requirements','Action',NULL,NULL),(193,0,'W3CPT 0','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@index',NULL,NULL,'Module',NULL,NULL),(194,193,'Controllers 193','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@index',NULL,NULL,'Module',NULL,NULL),(195,194,'Modules\\W3CPT\\Http\\Controllers\\W3CPTController','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@index','W3CPTController',NULL,'Controller',NULL,NULL),(196,195,'index','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@index','W3CPTController','index','Action',NULL,NULL),(197,195,'save','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@save','W3CPTController','save','Action',NULL,NULL),(198,195,'destroy','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@destroy','W3CPTController','destroy','Action',NULL,NULL),(199,195,'index_taxo','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@index_taxo','W3CPTController','index_taxo','Action',NULL,NULL),(200,195,'save_taxo','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@save_taxo','W3CPTController','save_taxo','Action',NULL,NULL),(201,195,'destroy_taxo','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@destroy_taxo','W3CPTController','destroy_taxo','Action',NULL,NULL),(202,195,'trash_cpt','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@trash_cpt','W3CPTController','trash_cpt','Action',NULL,NULL),(203,195,'trash_taxo','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@trash_taxo','W3CPTController','trash_taxo','Action',NULL,NULL),(204,195,'trash_list','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@trash_list','W3CPTController','trash_list','Action',NULL,NULL),(205,195,'trash_taxo_list','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@trash_taxo_list','W3CPTController','trash_taxo_list','Action',NULL,NULL),(206,195,'resotre_cpt_taxo','Modules\\W3CPT\\Http\\Controllers\\W3CPTController@resotre_cpt_taxo','W3CPTController','resotre_cpt_taxo','Action',NULL,NULL),(207,194,'Modules\\W3CPT\\Http\\Controllers\\BlogsController','Modules\\W3CPT\\Http\\Controllers\\BlogsController@admin_index','BlogsController',NULL,'Controller',NULL,NULL),(208,207,'admin_index','Modules\\W3CPT\\Http\\Controllers\\BlogsController@admin_index','BlogsController','admin_index','Action',NULL,NULL),(209,207,'admin_create','Modules\\W3CPT\\Http\\Controllers\\BlogsController@admin_create','BlogsController','admin_create','Action',NULL,NULL),(210,207,'admin_store','Modules\\W3CPT\\Http\\Controllers\\BlogsController@admin_store','BlogsController','admin_store','Action',NULL,NULL),(211,207,'admin_edit','Modules\\W3CPT\\Http\\Controllers\\BlogsController@admin_edit','BlogsController','admin_edit','Action',NULL,NULL),(212,207,'admin_update','Modules\\W3CPT\\Http\\Controllers\\BlogsController@admin_update','BlogsController','admin_update','Action',NULL,NULL),(213,207,'admin_destroy','Modules\\W3CPT\\Http\\Controllers\\BlogsController@admin_destroy','BlogsController','admin_destroy','Action',NULL,NULL),(214,207,'admin_trash_status','Modules\\W3CPT\\Http\\Controllers\\BlogsController@admin_trash_status','BlogsController','admin_trash_status','Action',NULL,NULL),(215,207,'restore_blog','Modules\\W3CPT\\Http\\Controllers\\BlogsController@restore_blog','BlogsController','restore_blog','Action',NULL,NULL),(216,207,'trash_list','Modules\\W3CPT\\Http\\Controllers\\BlogsController@trash_list','BlogsController','trash_list','Action',NULL,NULL),(217,207,'remove_feature_image','Modules\\W3CPT\\Http\\Controllers\\BlogsController@remove_feature_image','BlogsController','remove_feature_image','Action',NULL,NULL),(218,194,'Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@list','BlogCategoriesController',NULL,'Controller',NULL,NULL),(219,218,'list','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@list','BlogCategoriesController','list','Action',NULL,NULL),(220,218,'admin_index','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_index','BlogCategoriesController','admin_index','Action',NULL,NULL),(221,218,'admin_create','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_create','BlogCategoriesController','admin_create','Action',NULL,NULL),(222,218,'admin_store','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_store','BlogCategoriesController','admin_store','Action',NULL,NULL),(223,218,'admin_edit','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_edit','BlogCategoriesController','admin_edit','Action',NULL,NULL),(224,218,'admin_update','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_update','BlogCategoriesController','admin_update','Action',NULL,NULL),(225,218,'admin_destroy','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_destroy','BlogCategoriesController','admin_destroy','Action',NULL,NULL),(226,218,'admin_trash_status','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_trash_status','BlogCategoriesController','admin_trash_status','Action',NULL,NULL),(227,218,'admin_ajax_add_category','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_ajax_add_category','BlogCategoriesController','admin_ajax_add_category','Action',NULL,NULL),(228,218,'admin_moveup','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_moveup','BlogCategoriesController','admin_moveup','Action',NULL,NULL),(229,218,'admin_movedown','Modules\\W3CPT\\Http\\Controllers\\BlogCategoriesController@admin_movedown','BlogCategoriesController','admin_movedown','Action',NULL,NULL),(230,194,'Modules\\W3CPT\\Http\\Controllers\\BlogTagsController','Modules\\W3CPT\\Http\\Controllers\\BlogTagsController@list','BlogTagsController',NULL,'Controller',NULL,NULL),(231,230,'list','Modules\\W3CPT\\Http\\Controllers\\BlogTagsController@list','BlogTagsController','list','Action',NULL,NULL),(232,230,'admin_index','Modules\\W3CPT\\Http\\Controllers\\BlogTagsController@admin_index','BlogTagsController','admin_index','Action',NULL,NULL),(233,230,'admin_create','Modules\\W3CPT\\Http\\Controllers\\BlogTagsController@admin_create','BlogTagsController','admin_create','Action',NULL,NULL),(234,230,'admin_store','Modules\\W3CPT\\Http\\Controllers\\BlogTagsController@admin_store','BlogTagsController','admin_store','Action',NULL,NULL),(235,230,'admin_edit','Modules\\W3CPT\\Http\\Controllers\\BlogTagsController@admin_edit','BlogTagsController','admin_edit','Action',NULL,NULL),(236,230,'admin_update','Modules\\W3CPT\\Http\\Controllers\\BlogTagsController@admin_update','BlogTagsController','admin_update','Action',NULL,NULL),(237,230,'admin_destroy','Modules\\W3CPT\\Http\\Controllers\\BlogTagsController@admin_destroy','BlogTagsController','admin_destroy','Action',NULL,NULL),(238,0,'W3Options 0','Modules\\W3Options\\Http\\Controllers\\W3OptionsController@theme_options',NULL,NULL,'Module',NULL,NULL),(239,238,'Controllers 238','Modules\\W3Options\\Http\\Controllers\\W3OptionsController@theme_options',NULL,NULL,'Module',NULL,NULL),(240,239,'Modules\\W3Options\\Http\\Controllers\\W3OptionsController','Modules\\W3Options\\Http\\Controllers\\W3OptionsController@theme_options','W3OptionsController',NULL,'Controller',NULL,NULL),(241,240,'theme_options','Modules\\W3Options\\Http\\Controllers\\W3OptionsController@theme_options','W3OptionsController','theme_options','Action',NULL,NULL),(242,240,'theme_options_save','Modules\\W3Options\\Http\\Controllers\\W3OptionsController@theme_options_save','W3OptionsController','theme_options_save','Action',NULL,NULL),(243,152,'make_slug','App\\Http\\Controllers\\Admin\\ConfigurationsController@make_slug','ConfigurationsController','make_slug','Action',NULL,NULL),(244,152,'upload_files','App\\Http\\Controllers\\Admin\\ConfigurationsController@upload_files','ConfigurationsController','upload_files','Action',NULL,NULL),(245,152,'remove_file','App\\Http\\Controllers\\Admin\\ConfigurationsController@remove_file','ConfigurationsController','remove_file','Action',NULL,NULL),(246,152,'ckeditor_uploads','App\\Http\\Controllers\\Admin\\ConfigurationsController@ckeditor_uploads','ConfigurationsController','ckeditor_uploads','Action',NULL,NULL),(247,1,'Front','App\\Http\\Controllers\\Front\\HomeController@themelanguage',NULL,NULL,'App',NULL,NULL),(248,247,'App\\Http\\Controllers\\Front\\HomeController','App\\Http\\Controllers\\Front\\HomeController@themelanguage','HomeController',NULL,'Controller',NULL,NULL),(249,248,'themelanguage','App\\Http\\Controllers\\Front\\HomeController@themelanguage','HomeController','themelanguage','Action',NULL,NULL),(250,248,'comment_store','App\\Http\\Controllers\\Front\\HomeController@comment_store','HomeController','comment_store','Action',NULL,NULL);
/*!40000 ALTER TABLE `temp_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `term_relationships`
--

DROP TABLE IF EXISTS `term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `term_relationships` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `object_id` bigint NOT NULL,
  `term_id` bigint NOT NULL,
  `object_type` tinyint NOT NULL DEFAULT '1' COMMENT '1 => Blog, 2 => Page',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `term_relationships`
--

LOCK TABLES `term_relationships` WRITE;
/*!40000 ALTER TABLE `term_relationships` DISABLE KEYS */;
/*!40000 ALTER TABLE `term_relationships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `terms`
--

DROP TABLE IF EXISTS `terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `terms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `order` int DEFAULT NULL,
  `post_count` int DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `terms`
--

LOCK TABLES `terms` WRITE;
/*!40000 ALTER TABLE `terms` DISABLE KEYS */;
/*!40000 ALTER TABLE `terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_notification_config`
--

DROP TABLE IF EXISTS `user_notification_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_notification_config` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `notification_config_id` bigint unsigned NOT NULL,
  `notification_types` enum('A','B') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Type-A 1- Email Type-B 2-Header Notification 3-Popup Notification 4-Mobile Notification',
  `status` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '0=Inactive, 1=Active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_notification_config_user_id_foreign` (`user_id`),
  KEY `user_notification_config_notification_config_id_foreign` (`notification_config_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_notification_config`
--

LOCK TABLES `user_notification_config` WRITE;
/*!40000 ALTER TABLE `user_notification_config` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_notification_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_ip` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `profile` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'','Adel Al-daisat','Adel','Al-daisat','info@oryxjo.com',NULL,'$2y$10$QcGSL13pHY9Yj.18a5ojHeLqkYe4koO8AxEzEWd7HhVtTQLJ64FQi',NULL,NULL,NULL,'1794435646.WhatsApp Image 2026-09-21 at 8.54.18 PM.jpeg','xsNFb38EjgoQYfM94yfBVs8U6oq2TJ0etxbaQyjyZ1HNh22wg3tzkwzRhMr0','2026-11-12 00:16:54','2026-11-12 00:50:46');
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

-- Dump completed on 2026-12-01  1:13:32
