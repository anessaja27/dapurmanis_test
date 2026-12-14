-- ============================================================================
-- UJIAN SUMATIF SEMESTER GASAL 2026/2027 - BASIS DATA LANJUT
-- Studi Kasus: E-Commerce Bakery & Patisserie "Dapur Manis" (db_dapurmanis)
-- Anggota Kelompok:
-- 1. Dilla Angelina Damiri (25091397095)
-- 2. Rafael Maulana        (25091397111)
-- 3. Andrasena Nugraha     (25091397129)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `db_dapurmanis` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_dapurmanis`;

-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: db_dapurmanis
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `addon_kue`
--

DROP TABLE IF EXISTS `addon_kue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `addon_kue` (
  `id_addon` int(11) NOT NULL AUTO_INCREMENT,
  `kode_addon` varchar(30) NOT NULL,
  `nama_addon` varchar(100) NOT NULL,
  `icon_addon` varchar(10) NOT NULL DEFAULT '?️',
  `harga_addon` decimal(10,2) NOT NULL DEFAULT 0.00,
  `is_gratis` tinyint(1) NOT NULL DEFAULT 0,
  `stok_addon` int(11) NOT NULL DEFAULT 100,
  PRIMARY KEY (`id_addon`),
  UNIQUE KEY `kode_addon` (`kode_addon`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addon_kue`
--

LOCK TABLES `addon_kue` WRITE;
/*!40000 ALTER TABLE `addon_kue` DISABLE KEYS */;
INSERT INTO `addon_kue` VALUES (1,'lilin-std','Lilin Standard (2 Batang)','🕯️',0.00,1,200),(2,'lilin-spiral','Lilin Spiral Metalik Mewah','🕯️',5000.00,0,120),(3,'lilin-angka','Lilin Angka Gold / Rose Gold','🕯️',8000.00,0,150),(4,'lilin-sparkler','Lilin Magic Sparkler (Kembang Api Tart)','✨',12000.00,0,80),(5,'topper-hbd','Topper Akrilik \"Happy Birthday\"','🎂',10000.00,0,90),(6,'kartu-ucapan','Kartu Ucapan Custom (Greeting Card)','💌',5000.00,0,250),(7,'set-pisau-piring','Pisau Tart Segitiga & Piring Set (5 pcs)','🍴',7000.00,0,110),(8,'box-pita-mewah','Pita Satin & Box Hampers Eksklusif','🎀',15000.00,0,75);
/*!40000 ALTER TABLE `addon_kue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_pesanan`
--

DROP TABLE IF EXISTS `detail_pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_pesanan` (
  `id_detail` int(11) NOT NULL AUTO_INCREMENT,
  `id_pesanan` int(11) NOT NULL,
  `id_varian` int(11) NOT NULL,
  `tulisan_kue` varchar(150) DEFAULT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `harga_satuan` decimal(10,2) NOT NULL,
  `subtotal_item` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detail`),
  KEY `fk_detail_pesanan` (`id_pesanan`),
  KEY `fk_detail_varian` (`id_varian`),
  CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_detail_varian` FOREIGN KEY (`id_varian`) REFERENCES `varian_porsi` (`id_varian`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pesanan`
--

LOCK TABLES `detail_pesanan` WRITE;
/*!40000 ALTER TABLE `detail_pesanan` DISABLE KEYS */;
INSERT INTO `detail_pesanan` VALUES (1,1,3,'Happy Birthday Alya!',1,140000.00,140000.00),(2,2,20,NULL,1,75000.00,75000.00),(3,3,24,'HBD Citra ke-20',1,168000.00,168000.00),(4,4,15,'Weekend Sweet!',1,78000.00,78000.00),(5,5,18,NULL,1,98000.00,98000.00),(6,6,1,NULL,2,28000.00,56000.00),(7,7,12,'Happy Graduation Gita',1,155000.00,155000.00),(8,8,26,NULL,1,88000.00,88000.00),(9,9,8,NULL,1,65000.00,65000.00),(10,10,9,'Congrats Team!',1,120000.00,120000.00),(11,11,21,'Selamat Pagi Keluarga',1,140000.00,140000.00),(12,12,5,NULL,1,48000.00,48000.00),(13,13,12,'Selamat Ulang Tahun Ibu Tercinta',1,150000.00,150000.00),(14,14,30,NULL,1,72000.00,72000.00),(15,15,17,NULL,1,52000.00,52000.00),(16,16,36,'Best Wishes Putri',1,115000.00,115000.00),(17,17,42,NULL,1,155000.00,155000.00),(18,18,44,NULL,1,55000.00,55000.00),(19,19,48,'Sweet Gift for Siti',1,125000.00,125000.00),(20,20,2,NULL,1,68000.00,68000.00),(21,21,45,NULL,1,105000.00,105000.00),(22,22,51,'HBD Jagoan Kecil 5 Tahun',1,148000.00,148000.00),(23,23,51,'Happy Anniversary Wulan & Suami',1,155000.00,155000.00),(24,24,16,NULL,2,22000.00,44000.00),(25,25,60,NULL,1,92000.00,92000.00),(26,26,33,NULL,1,138000.00,138000.00),(27,27,54,'Warm Wishes',1,110000.00,110000.00),(28,28,10,NULL,2,32000.00,64000.00),(29,29,57,'Sparkle Day Gita!',1,147000.00,147000.00),(30,30,56,NULL,1,70000.00,70000.00),(31,31,6,'Choco Lovers',1,90000.00,90000.00),(32,32,27,NULL,1,165000.00,165000.00),(33,33,53,NULL,1,58000.00,58000.00),(34,34,14,NULL,2,42000.00,84000.00),(35,35,23,NULL,1,85000.00,85000.00),(36,36,24,'Happy Anniversary ke-10',1,175000.00,175000.00),(37,37,35,NULL,1,60000.00,60000.00),(38,38,39,'Party Time!',1,128000.00,128000.00),(39,39,59,NULL,1,49000.00,49000.00),(40,40,3,'HBD Indah Sayang',1,140000.00,140000.00),(41,41,32,NULL,1,72000.00,72000.00),(42,42,11,NULL,1,78000.00,78000.00),(43,43,3,'Dirgahayu & HBD Nanda',1,135000.00,135000.00),(44,44,47,NULL,1,65000.00,65000.00),(45,45,18,NULL,1,98000.00,98000.00),(46,46,50,NULL,1,75000.00,75000.00),(47,47,15,NULL,1,78000.00,78000.00),(48,48,24,'Happy 20th Birthday!',1,168000.00,168000.00),(49,49,38,NULL,1,68000.00,68000.00),(50,50,54,'Untuk Acara Keluarga',1,110000.00,110000.00),(51,51,19,NULL,2,28000.00,56000.00),(52,52,14,NULL,1,42000.00,42000.00),(53,53,49,NULL,2,32000.00,64000.00),(54,54,3,'Selamat Sukses Selalu',1,135000.00,135000.00),(55,55,23,NULL,1,85000.00,85000.00),(56,1,4,NULL,1,20000.00,20000.00),(57,2,13,NULL,2,15000.00,30000.00),(58,3,7,NULL,2,25000.00,50000.00),(59,4,28,NULL,2,14000.00,28000.00),(60,5,43,NULL,1,22000.00,22000.00),(61,7,22,NULL,1,35000.00,35000.00),(62,8,19,NULL,1,28000.00,28000.00),(63,10,37,NULL,2,25000.00,50000.00),(64,11,31,NULL,1,26000.00,26000.00),(65,13,34,NULL,1,30000.00,30000.00),(66,16,40,NULL,1,30000.00,30000.00),(67,17,25,NULL,1,32000.00,32000.00),(68,19,46,NULL,1,35000.00,35000.00),(69,21,52,NULL,1,25000.00,25000.00),(70,22,58,NULL,2,18000.00,36000.00),(71,23,55,NULL,1,28000.00,28000.00),(72,26,41,NULL,1,82000.00,82000.00),(73,29,7,'Sweet Cupcake',1,30000.00,30000.00),(74,32,19,NULL,2,28000.00,56000.00),(75,36,46,'With Love',1,40000.00,40000.00),(76,56,18,'Selamat Ulang Tahun Dillaaa',1,98000.00,98000.00),(77,57,1,'HBD AYAH',1,28000.00,28000.00),(78,58,1,NULL,1,28000.00,28000.00),(79,59,1,NULL,1,26000.00,26000.00),(80,60,3,'HBD VIAN',1,135000.00,135000.00);
/*!40000 ALTER TABLE `detail_pesanan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_kurangi_stok_varian

AFTER INSERT ON detail_pesanan

FOR EACH ROW

BEGIN

    UPDATE varian_porsi

    SET stok = stok - NEW.qty

    WHERE id_varian = NEW.id_varian;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detail_pesanan_addon`
--

DROP TABLE IF EXISTS `detail_pesanan_addon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detail_pesanan_addon` (
  `id_detail_addon` int(11) NOT NULL AUTO_INCREMENT,
  `id_detail` int(11) NOT NULL,
  `id_addon` int(11) NOT NULL,
  `harga_addon` decimal(12,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id_detail_addon`),
  KEY `fk_dpa_detail` (`id_detail`),
  KEY `fk_dpa_addon` (`id_addon`),
  CONSTRAINT `fk_dpa_addon` FOREIGN KEY (`id_addon`) REFERENCES `addon_kue` (`id_addon`) ON DELETE CASCADE,
  CONSTRAINT `fk_dpa_detail` FOREIGN KEY (`id_detail`) REFERENCES `detail_pesanan` (`id_detail`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pesanan_addon`
--

LOCK TABLES `detail_pesanan_addon` WRITE;
/*!40000 ALTER TABLE `detail_pesanan_addon` DISABLE KEYS */;
INSERT INTO `detail_pesanan_addon` VALUES (1,4,1,0.00),(2,5,1,0.00),(3,9,1,0.00),(4,10,1,0.00),(5,11,1,0.00),(6,16,1,0.00),(7,17,1,0.00),(8,19,1,0.00),(9,20,1,0.00),(10,21,1,0.00),(11,25,1,0.00),(12,26,1,0.00),(13,27,1,0.00),(14,30,1,0.00),(15,31,1,0.00),(16,32,1,0.00),(17,35,1,0.00),(18,38,1,0.00),(19,42,1,0.00),(20,45,1,0.00),(21,46,1,0.00),(22,47,1,0.00),(23,50,1,0.00),(24,55,1,0.00),(25,76,1,0.00),(26,77,1,0.00),(27,13,2,5000.00),(28,43,2,5000.00),(29,73,2,5000.00),(30,3,3,8000.00),(31,22,3,8000.00),(32,48,3,8000.00),(33,29,4,12000.00),(34,1,5,10000.00),(35,7,5,10000.00),(36,40,5,10000.00),(37,54,6,5000.00),(38,75,6,5000.00),(39,23,8,15000.00),(40,36,8,15000.00),(64,1,4,12000.00),(65,1,6,5000.00),(66,3,2,5000.00),(67,3,7,7000.00),(68,80,2,5000.00);
/*!40000 ALTER TABLE `detail_pesanan_addon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategori`
--

DROP TABLE IF EXISTS `kategori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL AUTO_INCREMENT,
  `kode_kategori` varchar(20) NOT NULL,
  `nama_kategori` varchar(50) NOT NULL,
  `deskripsi_kategori` varchar(255) NOT NULL DEFAULT '-',
  PRIMARY KEY (`id_kategori`),
  UNIQUE KEY `kode_kategori` (`kode_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategori`
--

LOCK TABLES `kategori` WRITE;
/*!40000 ALTER TABLE `kategori` DISABLE KEYS */;
INSERT INTO `kategori` VALUES (1,'cake','Cake & Tart','Aneka kue tart ulang tahun, shortcake, cheesecake, dan bolu premium'),(2,'pastry','Artisan Pastry','Croissant, danish, eclair, pie, dan puff pastry renyah khas Prancis'),(3,'donat','Donat Empuk','Donat kentang dan artisan ring donut dengan topping glaze lumer'),(4,'cookies','Cookies & Macaron','Soft cookies panggang dan macaron almond manis'),(5,'hampers','Hampers Spesial','Paket parsel hari raya dan gift box eksklusif musiman');
/*!40000 ALTER TABLE `kategori` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `log_status_pesanan`
--

DROP TABLE IF EXISTS `log_status_pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `log_status_pesanan` (
  `id_log` int(11) NOT NULL AUTO_INCREMENT,
  `id_pesanan` int(11) NOT NULL,
  `no_order` varchar(30) NOT NULL,
  `status_lama` varchar(50) NOT NULL,
  `status_baru` varchar(50) NOT NULL,
  `waktu_ubah` datetime NOT NULL DEFAULT current_timestamp(),
  `keterangan` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_status_pesanan`
--

LOCK TABLES `log_status_pesanan` WRITE;
/*!40000 ALTER TABLE `log_status_pesanan` DISABLE KEYS */;
INSERT INTO `log_status_pesanan` VALUES (1,50,'DM-20260912-1050','Menunggu Konfirmasi','Diproses Dapur','2026-12-14 23:49:40','Status diperbarui dari Menunggu Konfirmasi menjadi Diproses Dapur');
/*!40000 ALTER TABLE `log_status_pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pelanggan`
--

DROP TABLE IF EXISTS `pelanggan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pelanggan` (
  `id_pelanggan` int(11) NOT NULL AUTO_INCREMENT,
  `nama_pelanggan` varchar(100) NOT NULL,
  `no_telepon` varchar(20) NOT NULL,
  `alamat` varchar(255) NOT NULL DEFAULT '-',
  `kota` varchar(50) NOT NULL DEFAULT 'Surabaya',
  `tanggal_daftar` date NOT NULL,
  `poin_loyalitas` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_pelanggan`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelanggan`
--

LOCK TABLES `pelanggan` WRITE;
/*!40000 ALTER TABLE `pelanggan` DISABLE KEYS */;
INSERT INTO `pelanggan` VALUES (1,'Alya Putri Maharani','081234567801','Jl. Ketintang Baru III No. 14','Surabaya','2026-01-05',120),(2,'Bagas Pratama Wijaya','081234567802','Jl. Raya Darmo Permai II No. 8','Surabaya','2026-01-10',85),(3,'Citra Kirana Dewi','081234567803','Jl. Gubeng Kertajaya V No. 21','Surabaya','2026-01-12',210),(4,'Dimas Anggara Putra','081234567804','Jl. Rungkut Asri Tengah No. 19','Surabaya','2026-01-18',60),(5,'Eka Septiani Rahayu','081234567805','Jl. Manyar Kertoarjo IV No. 33','Surabaya','2026-01-22',150),(6,'Fajar Nugroho Santoso','081234567806','Jl. Wiyung Indah Blok B-12','Surabaya','2026-02-01',45),(7,'Gita Savitri Permata','081234567807','Jl. Mulyosari Timur No. 45','Surabaya','2026-02-04',190),(8,'Hendra Kusuma Wardhana','081234567808','Jl. Gayungsari Barat III No. 7','Surabaya','2026-02-09',110),(9,'Indah Permatasari','081234567809','Jl. Pondok Chandra Indah No. 52','Sidoarjo','2026-02-14',95),(10,'Joko Susilo Wibowo','081234567810','Jl. Taman Pinang Indah Blok F-8','Sidoarjo','2026-02-19',70),(11,'Kartika Sari Devi','081234567811','Jl. Ngagel Jaya Selatan No. 64','Surabaya','2026-02-25',160),(12,'Lukman Hakim Arifin','081234567812','Jl. Jemursari Regency Blok A-3','Surabaya','2026-03-02',50),(13,'Maya Estianty Putri','081234567813','Jl. Kertajaya Indah Timur No. 11','Surabaya','2026-03-06',230),(14,'Nanda Arsyinta Bella','081234567814','Jl. Wonokromo Tangkis No. 28','Surabaya','2026-03-10',80),(15,'Oki Setiawan Pratama','081234567815','Jl. Waru Permai No. 15','Sidoarjo','2026-03-15',40),(16,'Putri Ayu Lestari','081234567816','Jl.Kebonsari Elveka III No. 9','Surabaya','2026-03-20',140),(17,'Qori Sandioriva','081234567817','Jl. Citraland Emerald Blok D-5','Surabaya','2026-03-24',175),(18,'Rizky Febian Kurniawan','081234567818','Jl. Perak Timur No. 88','Surabaya','2026-03-28',65),(19,'Siti Nurhaliza Zahra','081234567819','Jl. Dr. Wahidin Sudirohusodo No. 31','Gresik','2026-04-02',90),(20,'Taufik Hidayatullah','081234567820','Jl. Kartini Raya No. 17','Gresik','2026-04-06',55),(21,'Ulfa Dwiyanti Rahma','081234567821','Jl. Lidah Wetan V No. 12','Surabaya','2026-04-11',105),(22,'Vino Bastian Saputra','081234567822','Jl. Margorejo Indah No. 40','Surabaya','2026-04-15',130),(23,'Wulan Guritno Sari','081234567823','Jl. Pakuwon City Laguna Blok K-2','Surabaya','2026-04-20',250),(24,'Yoga Aditya Nugraha','081234567824','Jl. Kenjeran Baru No. 73','Surabaya','2026-04-25',45),(25,'Zahra Amalia Putri','081234567825','Jl. Pagesangan Asri II No. 16','Surabaya','2026-05-01',115),(26,'Bima Arya Ramadhan','081234567826','Jl. Menur Pumpungan No. 50','Surabaya','2026-05-10',0),(27,'Cantika Abigail','081234567827','Jl. Keputih Tegal No. 22','Surabaya','2026-05-12',0),(28,'Dewa Budjana','081234567828','Jl. Gebang Putih No. 14','Surabaya','2026-05-15',0),(29,'Farah Quinn Larasati','081234567829','Jl. Semolowaru Elok Blok C-9','Surabaya','2026-05-18',0),(30,'Gilang Dirga Saputra','081234567830','Jl. Medokan Ayu Utara No. 3','Surabaya','2026-05-20',0),(31,'Andrasena Nugraha','081359467083','Jl. Putat Gede Timur II, No. 15','Surabaya','2026-10-19',10),(32,'Dilla Angelina Damiri','081990482705','Jl. Putat Kecil Timur II','Surabaya','2026-10-20',10),(33,'Abiyyu','08134567789','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)','Surabaya','2026-11-05',10),(34,'Bowok','081234567890','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)','Surabaya','2026-12-01',10);
/*!40000 ALTER TABLE `pelanggan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengaturan_toko`
--

DROP TABLE IF EXISTS `pengaturan_toko`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengaturan_toko` (
  `id_toko` int(11) NOT NULL DEFAULT 1,
  `nama_toko` varchar(100) NOT NULL DEFAULT 'Dapur Manis Bakery & Patisserie',
  `alamat_toko` varchar(255) NOT NULL DEFAULT 'Jl. Cempaka Manis No. 45, Surabaya',
  `latitude` decimal(10,7) NOT NULL DEFAULT -7.3114000,
  `longitude` decimal(10,7) NOT NULL DEFAULT 112.7289000,
  `ongkir_dasar` decimal(10,2) NOT NULL DEFAULT 5000.00,
  `jarak_dasar_km` decimal(5,2) NOT NULL DEFAULT 2.00,
  `tarif_per_km` decimal(10,2) NOT NULL DEFAULT 2500.00,
  PRIMARY KEY (`id_toko`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengaturan_toko`
--

LOCK TABLES `pengaturan_toko` WRITE;
/*!40000 ALTER TABLE `pengaturan_toko` DISABLE KEYS */;
INSERT INTO `pengaturan_toko` VALUES (1,'Dapur Manis Bakery & Patisserie','Jl. Cempaka Manis No. 45, Surabaya',-7.3114000,112.7289000,5000.00,2.00,2500.00);
/*!40000 ALTER TABLE `pengaturan_toko` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesanan`
--

DROP TABLE IF EXISTS `pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pesanan` (
  `id_pesanan` int(11) NOT NULL AUTO_INCREMENT,
  `no_order` varchar(30) NOT NULL,
  `id_pelanggan` int(11) DEFAULT NULL,
  `id_voucher` int(11) DEFAULT NULL,
  `tanggal_pesanan` datetime NOT NULL DEFAULT current_timestamp(),
  `tanggal_kirim` date NOT NULL,
  `waktu_kirim` varchar(30) NOT NULL DEFAULT '10:00 - 12:00',
  `opsi_pengiriman` enum('delivery','pickup') NOT NULL DEFAULT 'delivery',
  `alamat_tujuan` varchar(255) NOT NULL,
  `latitude_tujuan` decimal(10,7) DEFAULT NULL,
  `longitude_tujuan` decimal(10,7) DEFAULT NULL,
  `jarak_km` decimal(6,2) DEFAULT NULL,
  `catatan_pesanan` varchar(255) NOT NULL DEFAULT 'Tidak ada catatan',
  `metode_bayar` varchar(50) NOT NULL DEFAULT 'QRIS',
  `subtotal_produk` decimal(10,2) NOT NULL,
  `diskon_voucher` decimal(10,2) NOT NULL DEFAULT 0.00,
  `ongkos_kirim` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_bayar` decimal(10,2) NOT NULL,
  `status_pesanan` enum('Menunggu Konfirmasi','Diproses Dapur','Siap Dikirim/Diambil','Selesai','Dibatalkan') NOT NULL DEFAULT 'Menunggu Konfirmasi',
  PRIMARY KEY (`id_pesanan`),
  UNIQUE KEY `no_order` (`no_order`),
  KEY `fk_pesanan_pelanggan` (`id_pelanggan`),
  KEY `fk_pesanan_voucher` (`id_voucher`),
  CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_pesanan_voucher` FOREIGN KEY (`id_voucher`) REFERENCES `voucher_promo` (`id_voucher`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesanan`
--

LOCK TABLES `pesanan` WRITE;
/*!40000 ALTER TABLE `pesanan` DISABLE KEYS */;
INSERT INTO `pesanan` VALUES (1,'DM-20260601-1001',1,1,'2026-06-01 09:15:00','2026-06-02','10:00 - 12:00','delivery','Jl. Ketintang Baru III No. 14',NULL,NULL,NULL,'Tolong kirim tepat waktu','QRIS',140000.00,21000.00,10000.00,129000.00,'Selesai'),(2,'DM-20260602-1002',2,NULL,'2026-06-02 10:30:00','2026-06-03','13:00 - 15:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','Transfer Bank BCA',75000.00,0.00,0.00,75000.00,'Selesai'),(3,'DM-20260603-1003',3,3,'2026-06-03 14:20:00','2026-06-06','15:00 - 17:00','delivery','Jl. Gubeng Kertajaya V No. 21',NULL,NULL,NULL,'Acara ulang tahun jam 4 sore','Transfer Bank Mandiri',168000.00,42000.00,10000.00,136000.00,'Selesai'),(4,'DM-20260604-1004',4,4,'2026-06-04 11:05:00','2026-06-05','10:00 - 12:00','delivery','Jl. Rungkut Asri Tengah No. 19',NULL,NULL,NULL,'Tidak ada catatan','COD (Bayar di Tempat)',78000.00,15000.00,10000.00,73000.00,'Selesai'),(5,'DM-20260605-1005',5,5,'2026-06-05 16:40:00','2026-06-06','10:00 - 12:00','delivery','Jl. Manyar Kertoarjo IV No. 33',NULL,NULL,NULL,'Titip di satpam jika rumah kosong','QRIS',98000.00,10000.00,0.00,98000.00,'Selesai'),(6,'DM-20260606-1006',6,NULL,'2026-06-06 08:50:00','2026-06-07','09:00 - 11:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',56000.00,0.00,0.00,56000.00,'Selesai'),(7,'DM-20260607-1007',7,3,'2026-06-07 13:10:00','2026-06-10','13:00 - 15:00','delivery','Jl. Mulyosari Timur No. 45',NULL,NULL,NULL,'Jangan sampai miring kuenya','Transfer Bank BCA',155000.00,38750.00,10000.00,126250.00,'Selesai'),(8,'DM-20260608-1008',8,2,'2026-06-08 15:25:00','2026-06-09','08:00 - 10:00','delivery','Jl. Gayungsari Barat III No. 7',NULL,NULL,NULL,'Untuk rapat pagi','Transfer Bank BRI',88000.00,15000.00,10000.00,83000.00,'Selesai'),(9,'DM-20260609-1009',9,NULL,'2026-06-09 17:00:00','2026-06-10','15:00 - 17:00','delivery','Jl. Pondok Chandra Indah No. 52',NULL,NULL,NULL,'Tidak ada catatan','COD (Bayar di Tempat)',65000.00,0.00,10000.00,75000.00,'Selesai'),(10,'DM-20260610-1010',10,5,'2026-06-10 12:00:00','2026-06-11','13:00 - 15:00','delivery','Jl. Taman Pinang Indah Blok F-8',NULL,NULL,NULL,'Tidak ada catatan','Transfer Bank BNI',120000.00,10000.00,0.00,120000.00,'Selesai'),(11,'DM-20260612-1011',11,1,'2026-06-12 09:30:00','2026-06-13','10:00 - 12:00','delivery','Jl. Ngagel Jaya Selatan No. 64',NULL,NULL,NULL,'Pita warna pink ya kak','QRIS',140000.00,21000.00,10000.00,129000.00,'Selesai'),(12,'DM-20260614-1012',12,NULL,'2026-06-14 14:45:00','2026-06-15','15:00 - 17:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',48000.00,0.00,0.00,48000.00,'Selesai'),(13,'DM-20260615-1013',13,3,'2026-06-15 11:20:00','2026-06-18','10:00 - 12:00','delivery','Jl. Kertajaya Indah Timur No. 11',NULL,NULL,NULL,'Kejutan ulang tahun ibu','Transfer Bank BCA',150000.00,37500.00,10000.00,122500.00,'Selesai'),(14,'DM-20260616-1014',14,4,'2026-06-16 16:10:00','2026-06-17','13:00 - 15:00','delivery','Jl. Wonokromo Tangkis No. 28',NULL,NULL,NULL,'Tidak ada catatan','SeaBank',72000.00,15000.00,10000.00,67000.00,'Selesai'),(15,'DM-20260618-1015',15,NULL,'2026-06-18 10:05:00','2026-06-19','10:00 - 12:00','delivery','Jl. Waru Permai No. 15',NULL,NULL,NULL,'Tidak ada catatan','COD (Bayar di Tempat)',52000.00,0.00,10000.00,62000.00,'Selesai'),(16,'DM-20260620-1016',16,5,'2026-06-20 13:50:00','2026-06-21','15:00 - 17:00','delivery','Jl. Kebonsari Elveka III No. 9',NULL,NULL,NULL,'Hubungi WA saat kurir sampai','Transfer Bank BSI',115000.00,10000.00,0.00,115000.00,'Selesai'),(17,'DM-20260622-1017',17,2,'2026-06-22 08:40:00','2026-06-23','09:00 - 11:00','delivery','Jl. Citraland Emerald Blok D-5',NULL,NULL,NULL,'Sajikan hangat','QRIS',155000.00,15000.00,10000.00,150000.00,'Selesai'),(18,'DM-20260624-1018',18,NULL,'2026-06-24 15:15:00','2026-06-25','13:00 - 15:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',55000.00,0.00,0.00,55000.00,'Selesai'),(19,'DM-20260625-1019',19,1,'2026-06-25 18:00:00','2026-06-26','10:00 - 12:00','delivery','Jl. Dr. Wahidin Sudirohusodo No. 31',NULL,NULL,NULL,'Tidak ada catatan','Transfer Bank Mandiri',125000.00,18750.00,10000.00,116250.00,'Selesai'),(20,'DM-20260627-1020',20,NULL,'2026-06-27 11:30:00','2026-06-28','13:00 - 15:00','delivery','Jl. Kartini Raya No. 17',NULL,NULL,NULL,'Tidak ada catatan','COD (Bayar di Tempat)',68000.00,0.00,10000.00,78000.00,'Selesai'),(21,'DM-20260701-1021',21,5,'2026-07-01 09:20:00','2026-07-02','10:00 - 12:00','delivery','Jl. Lidah Wetan V No. 12',NULL,NULL,NULL,'Tidak ada catatan','QRIS',105000.00,10000.00,0.00,105000.00,'Selesai'),(22,'DM-20260703-1022',22,3,'2026-07-03 14:10:00','2026-07-06','15:00 - 17:00','delivery','Jl. Margorejo Indah No. 40',NULL,NULL,NULL,'Tart ultah anak','Transfer Bank BCA',148000.00,37000.00,10000.00,121000.00,'Selesai'),(23,'DM-20260705-1023',23,3,'2026-07-05 16:45:00','2026-07-08','10:00 - 12:00','delivery','Jl. Pakuwon City Laguna Blok K-2',NULL,NULL,NULL,'Kemasan hampers eksklusif','Transfer Bank BCA',155000.00,38750.00,10000.00,126250.00,'Selesai'),(24,'DM-20260707-1024',24,NULL,'2026-07-07 10:00:00','2026-07-08','13:00 - 15:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',44000.00,0.00,0.00,44000.00,'Selesai'),(25,'DM-20260709-1025',25,4,'2026-07-09 12:30:00','2026-07-10','15:00 - 17:00','delivery','Jl. Pagesangan Asri II No. 16',NULL,NULL,NULL,'Tidak ada catatan','QRIS',92000.00,15000.00,10000.00,87000.00,'Selesai'),(26,'DM-20260711-1026',1,2,'2026-07-11 08:15:00','2026-07-12','09:00 - 11:00','delivery','Jl. Ketintang Baru III No. 14',NULL,NULL,NULL,'Sarapan akhir pekan','QRIS',138000.00,15000.00,10000.00,133000.00,'Selesai'),(27,'DM-20260713-1027',3,5,'2026-07-13 15:40:00','2026-07-14','13:00 - 15:00','delivery','Jl. Gubeng Kertajaya V No. 21',NULL,NULL,NULL,'Tidak ada catatan','Transfer Bank Mandiri',110000.00,10000.00,0.00,110000.00,'Selesai'),(28,'DM-20260715-1028',5,NULL,'2026-07-15 11:10:00','2026-07-16','10:00 - 12:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',64000.00,0.00,0.00,64000.00,'Selesai'),(29,'DM-20260717-1029',7,3,'2026-07-17 17:20:00','2026-07-20','15:00 - 17:00','delivery','Jl. Mulyosari Timur No. 45',NULL,NULL,NULL,'Tambahkan lilin sparkler','Transfer Bank BCA',147000.00,36750.00,10000.00,120250.00,'Selesai'),(30,'DM-20260719-1030',8,NULL,'2026-07-19 13:05:00','2026-07-20','10:00 - 12:00','delivery','Jl. Gayungsari Barat III No. 7',NULL,NULL,NULL,'Tidak ada catatan','COD (Bayar di Tempat)',70000.00,0.00,10000.00,80000.00,'Selesai'),(31,'DM-20260721-1031',11,5,'2026-07-21 09:50:00','2026-07-22','13:00 - 15:00','delivery','Jl. Ngagel Jaya Selatan No. 64',NULL,NULL,NULL,'Tidak ada catatan','SeaBank',90000.00,10000.00,0.00,90000.00,'Selesai'),(32,'DM-20260723-1032',13,2,'2026-07-23 14:30:00','2026-07-24','10:00 - 12:00','delivery','Jl. Kertajaya Indah Timur No. 11',NULL,NULL,NULL,'Tidak ada catatan','Transfer Bank BCA',165000.00,15000.00,10000.00,160000.00,'Selesai'),(33,'DM-20260725-1033',16,NULL,'2026-07-25 16:00:00','2026-07-26','15:00 - 17:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',58000.00,0.00,0.00,58000.00,'Selesai'),(34,'DM-20260727-1034',17,4,'2026-07-27 10:45:00','2026-07-28','13:00 - 15:00','delivery','Jl. Citraland Emerald Blok D-5',NULL,NULL,NULL,'Untuk acara arisan','QRIS',84000.00,15000.00,10000.00,79000.00,'Selesai'),(35,'DM-20260729-1035',22,5,'2026-07-29 12:15:00','2026-07-30','10:00 - 12:00','delivery','Jl. Margorejo Indah No. 40',NULL,NULL,NULL,'Tidak ada catatan','Transfer Bank BNI',85000.00,10000.00,0.00,85000.00,'Selesai'),(36,'DM-20260801-1036',23,3,'2026-08-01 15:30:00','2026-08-04','15:00 - 17:00','delivery','Jl. Pakuwon City Laguna Blok K-2',NULL,NULL,NULL,'Kue anniversary pernikahan','Transfer Bank BCA',175000.00,43750.00,10000.00,141250.00,'Selesai'),(37,'DM-20260803-1037',2,NULL,'2026-08-03 09:10:00','2026-08-04','10:00 - 12:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',60000.00,0.00,0.00,60000.00,'Selesai'),(38,'DM-20260805-1038',4,5,'2026-08-05 11:25:00','2026-08-06','13:00 - 15:00','delivery','Jl. Rungkut Asri Tengah No. 19',NULL,NULL,NULL,'Tidak ada catatan','Transfer Bank BRI',128000.00,10000.00,0.00,128000.00,'Selesai'),(39,'DM-20260808-1039',6,NULL,'2026-08-08 14:50:00','2026-08-09','15:00 - 17:00','delivery','Jl. Wiyung Indah Blok B-12',NULL,NULL,NULL,'Tidak ada catatan','COD (Bayar di Tempat)',49000.00,0.00,10000.00,59000.00,'Selesai'),(40,'DM-20260810-1040',9,1,'2026-08-10 16:20:00','2026-08-11','10:00 - 12:00','delivery','Jl. Pondok Chandra Indah No. 52',NULL,NULL,NULL,'Tidak ada catatan','QRIS',140000.00,21000.00,10000.00,129000.00,'Selesai'),(41,'DM-20260812-1041',10,2,'2026-08-12 08:30:00','2026-08-13','09:00 - 11:00','delivery','Jl. Taman Pinang Indah Blok F-8',NULL,NULL,NULL,'Tidak ada catatan','Transfer Bank BSI',72000.00,15000.00,10000.00,67000.00,'Selesai'),(42,'DM-20260815-1042',12,NULL,'2026-08-15 13:40:00','2026-08-16','13:00 - 15:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',78000.00,0.00,0.00,78000.00,'Selesai'),(43,'DM-20260817-1043',14,3,'2026-08-17 10:00:00','2026-08-20','10:00 - 12:00','delivery','Jl. Wonokromo Tangkis No. 28',NULL,NULL,NULL,'Merayakan HUT RI & Ultah','Transfer Bank Mandiri',135000.00,33750.00,10000.00,111250.00,'Selesai'),(44,'DM-20260820-1044',15,NULL,'2026-08-20 15:10:00','2026-08-21','15:00 - 17:00','delivery','Jl. Waru Permai No. 15',NULL,NULL,NULL,'Tidak ada catatan','COD (Bayar di Tempat)',65000.00,0.00,10000.00,75000.00,'Dibatalkan'),(45,'DM-20260822-1045',18,5,'2026-08-22 11:55:00','2026-08-23','13:00 - 15:00','delivery','Jl. Perak Timur No. 88',NULL,NULL,NULL,'Tidak ada catatan','SeaBank',98000.00,10000.00,0.00,98000.00,'Selesai'),(46,'DM-20260901-1046',19,NULL,'2026-09-01 09:45:00','2026-09-02','10:00 - 12:00','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',75000.00,0.00,0.00,75000.00,'Selesai'),(47,'DM-20260905-1047',21,4,'2026-09-05 14:15:00','2026-09-06','15:00 - 17:00','delivery','Jl. Lidah Wetan V No. 12',NULL,NULL,NULL,'Tidak ada catatan','QRIS',78000.00,15000.00,10000.00,73000.00,'Siap Dikirim/Diambil'),(48,'DM-20260908-1048',23,3,'2026-09-08 16:30:00','2026-09-11','10:00 - 12:00','delivery','Jl. Pakuwon City Laguna Blok K-2',NULL,NULL,NULL,'Lilin angka 20 warna gold','Transfer Bank BCA',168000.00,42000.00,10000.00,136000.00,'Siap Dikirim/Diambil'),(49,'DM-20260910-1049',24,NULL,'2026-09-10 10:20:00','2026-09-11','13:00 - 15:00','delivery','Jl. Kenjeran Baru No. 73',NULL,NULL,NULL,'Tidak ada catatan','COD (Bayar di Tempat)',68000.00,0.00,10000.00,78000.00,'Siap Dikirim/Diambil'),(50,'DM-20260912-1050',25,5,'2026-09-12 13:00:00','2026-09-13','15:00 - 17:00','delivery','Jl. Pagesangan Asri II No. 16',NULL,NULL,NULL,'Mohon dikemas rapi','QRIS',110000.00,10000.00,0.00,110000.00,'Diproses Dapur'),(51,'DM-20260914-1051',NULL,NULL,'2026-09-14 09:00:00','2026-09-14','10:00 - 12:00','pickup','Ambil Sendiri di Toko Dapur Manis (Walk-in Guest)',NULL,NULL,NULL,'Pembeli langsung di kasir','QRIS',56000.00,0.00,0.00,56000.00,'Selesai'),(52,'DM-20260915-1052',NULL,NULL,'2026-09-15 11:30:00','2026-09-15','12:00 - 13:00','pickup','Ambil Sendiri di Toko Dapur Manis (Walk-in Guest)',NULL,NULL,NULL,'Pembeli langsung di kasir','COD (Bayar di Tempat)',42000.00,0.00,0.00,42000.00,'Selesai'),(53,'DM-20260916-1053',NULL,NULL,'2026-09-16 14:15:00','2026-09-16','15:00 - 16:00','pickup','Ambil Sendiri di Toko Dapur Manis (Walk-in Guest)',NULL,NULL,NULL,'Pembeli langsung di kasir','QRIS',64000.00,0.00,0.00,64000.00,'Selesai'),(54,'DM-20260917-1054',NULL,NULL,'2026-09-17 16:45:00','2026-09-18','10:00 - 12:00','delivery','Jl. Ketintang Madya No. 80 (Tamu Tanpa Akun)',NULL,NULL,NULL,'Pesanan ekspres via WA','Transfer Bank BCA',135000.00,0.00,10000.00,145000.00,'Diproses Dapur'),(55,'DM-20260918-1055',NULL,NULL,'2026-09-18 17:30:00','2026-09-19','13:00 - 15:00','pickup','Ambil Sendiri di Toko Dapur Manis (Walk-in Guest)',NULL,NULL,NULL,'Pesanan langsung non-member','QRIS',85000.00,0.00,0.00,85000.00,'Menunggu Konfirmasi'),(56,'DM-20261019-1650',31,3,'2026-10-19 18:14:12','2026-10-22','Sore (15.00 - 18.00)','delivery','Jl. Putat Gede Timur II, No. 15',NULL,NULL,NULL,'Tulisannya ditulis di kertas ucapan ya kak','QRIS',98000.00,24500.00,10000.00,83500.00,'Menunggu Konfirmasi'),(57,'DM-20261020-8481',32,NULL,'2026-10-20 11:42:55','2026-10-21','Sore (15.00 - 18.00)','delivery','Jl. Putat Kecil Timur II',NULL,NULL,NULL,'Tulisan di kertas ucapan','QRIS',28000.00,0.00,10000.00,38000.00,'Menunggu Konfirmasi'),(58,'DM-20261105-1909',33,NULL,'2026-11-05 19:54:54','2026-11-06','Sore (15.00 - 18.00)','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Hbd panji','QRIS',28000.00,0.00,0.00,28000.00,'Menunggu Konfirmasi'),(59,'DM-20261201-3982',34,NULL,'2026-12-01 13:50:55','2026-12-02','Sore (15.00 - 18.00)','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',26000.00,0.00,0.00,26000.00,'Menunggu Konfirmasi'),(60,'DM-20261201-9280',34,1,'2026-12-01 13:57:52','2026-12-02','Sore (15.00 - 18.00)','pickup','Ambil Sendiri di Toko Dapur Manis (Jl. Cempaka Manis No. 45)',NULL,NULL,NULL,'Tidak ada catatan','QRIS',135000.00,20250.00,0.00,114750.00,'Menunggu Konfirmasi');
/*!40000 ALTER TABLE `pesanan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_log_perubahan_status

AFTER UPDATE ON pesanan

FOR EACH ROW

BEGIN

    IF OLD.status_pesanan <> NEW.status_pesanan THEN

        INSERT INTO log_status_pesanan (id_pesanan, no_order, status_lama, status_baru, keterangan)

        VALUES (

            NEW.id_pesanan,

            NEW.no_order,

            OLD.status_pesanan,

            NEW.status_pesanan,

            CONCAT('Status diperbarui dari ', OLD.status_pesanan, ' menjadi ', NEW.status_pesanan)

        );

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `produk`
--

DROP TABLE IF EXISTS `produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produk` (
  `id_produk` int(11) NOT NULL AUTO_INCREMENT,
  `id_kategori` int(11) NOT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL,
  `gambar` varchar(150) NOT NULL DEFAULT 'images/default.jpg',
  `status_aktif` enum('Aktif','Nonaktif') NOT NULL DEFAULT 'Aktif',
  PRIMARY KEY (`id_produk`),
  KEY `fk_produk_kategori` (`id_kategori`),
  CONSTRAINT `fk_produk_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produk`
--

LOCK TABLES `produk` WRITE;
/*!40000 ALTER TABLE `produk` DISABLE KEYS */;
INSERT INTO `produk` VALUES (1,1,'Strawberry Shortcake','Kue bolu lembut dengan lapisan whipped cream manis dan irisan buah stroberi segar.','images/shortcake.jpg','Aktif'),(2,1,'Fudgy Chocolate Brownie','Brownies panggang tekstur fudgy pekat cokelat Belgia dengan taburan almond renyah.','images/brownie.jpg','Aktif'),(3,1,'Sweet Berry Cupcake','Cupcake vanila lembut bertabur buttercream stroberi manis dan hiasan sprinkle lucu.','images/cupcake_berry.jpg','Aktif'),(4,1,'New York Cheesecake','Kue keju panggang autentik khas New York dengan crust biskuit gurih dan tekstur lumer.','images/cheesecake_ny.jpg','Aktif'),(5,3,'Pastel Glazed Donuts','Donat empuk bertekstur fluffy dengan lelehan gula glaze aneka warna pastel yang menggemaskan.','images/donat_pastel.jpg','Aktif'),(6,1,'Matcha Roll Cake','Bolu gulung aroma matcha Jepang asli dengan isian fresh cream dingin yang lembut.','images/matcha_roll.jpg','Aktif'),(7,2,'Golden Butter Croissant','Croissant berlapis renyah di luar, empuk beraroma butter Prancis premium di dalam.','images/croissant.jpg','Aktif'),(8,1,'Velvet Bloom Tart','Tart red velvet cantik dengan filling cream cheese frosting creamy dan wangi cokelat khas.','images/red_velvet.jpg','Aktif'),(9,2,'Parisian Chocolate Eclair','Choux pastry panjang dengan isian custard vanila lezat dan topping cokelat ganache mengkilap.','images/eclair.jpg','Aktif'),(10,3,'Cinnamon Sugar Ring Donut','Donat kentang tradisional empuk berbalut gula pasir halus dan bubuk kayu manis wangi.','images/donat_cinnamon.jpg','Aktif'),(11,2,'Blueberry Crumble Muffin','Muffin lembut berisi selai dan buah blueberry segar dengan topping crumble renyah gurih.','images/muffin.jpg','Aktif'),(12,1,'Classic Italian Tiramisu','Perpaduan ladyfinger berlumur espresso kopi harum, mascarpone lembut, dan bubuk kakao.','images/tiramisu.jpg','Aktif'),(13,1,'Choco Lava Molten Cake','Kue cokelat hangat dengan lelehan cokelat meleleh melimpah ketika dipotong.','images/choco_lava.jpg','Aktif'),(14,2,'Peach Fruit Danish Pastry','Pastry renyah khas Denmark dengan cream custard manis dan irisan buah peach segar.','images/peach_danish.jpg','Aktif'),(15,4,'Choco Chip Soft Cookies','Kukis panggang bertekstur chewy renyah dengan lelehan cokelat chips melimpah di setiap gigitan.','images/cookies.jpg','Aktif'),(16,4,'Rainbow Pastel Macarons','Satu set biskuit meringue almond khas Prancis dengan aneka rasa dan warna pastel imut.','images/macaron.jpg','Aktif'),(17,1,'Lotus Biscoff Cheesecake','Cheesecake creamy dingin dengan selai karamel Lotus Biscoff dan remahan biskuit renyah.','images/biscoff_cheesecake.jpg','Aktif'),(18,2,'Warm Apple Cinnamon Pie','Pie panggang kulit renyah berisi potongan apel manis berbumbu kayu manis hangat aromatik.','images/apple_pie.jpg','Aktif'),(19,1,'Matcha Chiffon Layer Cake','Kue sifon hijau lembut bertingkat dengan krim matcha dan taburan bubuk teh hijau premium.','images/matcha_layer.jpg','Aktif'),(20,3,'Boston Cream Donut','Donat bulat tanpa lubang berisikan vla custard vanila dingin dengan balutan cokelat pekat.','images/donat_boston.jpg','Aktif'),(24,2,'Korean Salt Bread','Korean salt bread atau sogeum-ppang (소금빵) adalah roti gulung beraroma mentega yang memiliki tekstur renyah di bagian luar, namun tetap lembut dan kenyal di bagian dalam.','images/korean-salt-bread-1796104658.jpeg','Aktif');
/*!40000 ALTER TABLE `produk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `v_antrean_dapur`
--

DROP TABLE IF EXISTS `v_antrean_dapur`;
/*!50001 DROP VIEW IF EXISTS `v_antrean_dapur`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_antrean_dapur` AS SELECT
 1 AS `id_pesanan`,
  1 AS `no_order`,
  1 AS `tanggal_kirim`,
  1 AS `waktu_kirim`,
  1 AS `opsi_pengiriman`,
  1 AS `catatan_pesanan`,
  1 AS `status_pesanan` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_katalog_lengkap`
--

DROP TABLE IF EXISTS `v_katalog_lengkap`;
/*!50001 DROP VIEW IF EXISTS `v_katalog_lengkap`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_katalog_lengkap` AS SELECT
 1 AS `nama_kategori`,
  1 AS `id_produk`,
  1 AS `nama_produk`,
  1 AS `id_varian`,
  1 AS `kode_porsi`,
  1 AS `nama_porsi`,
  1 AS `harga_modal`,
  1 AS `harga_jual`,
  1 AS `margin_keuntungan`,
  1 AS `stok` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_omzet_kategori`
--

DROP TABLE IF EXISTS `v_omzet_kategori`;
/*!50001 DROP VIEW IF EXISTS `v_omzet_kategori`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_omzet_kategori` AS SELECT
 1 AS `id_kategori`,
  1 AS `nama_kategori`,
  1 AS `jumlah_pesanan`,
  1 AS `total_item_terjual`,
  1 AS `total_omzet` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `varian_porsi`
--

DROP TABLE IF EXISTS `varian_porsi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `varian_porsi` (
  `id_varian` int(11) NOT NULL AUTO_INCREMENT,
  `id_produk` int(11) NOT NULL,
  `kode_porsi` varchar(20) NOT NULL DEFAULT 'slice',
  `nama_porsi` varchar(100) NOT NULL,
  `keterangan_porsi` varchar(150) NOT NULL DEFAULT '-',
  `icon_porsi` varchar(10) NOT NULL DEFAULT '?',
  `harga_modal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `harga_jual` decimal(10,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 25,
  PRIMARY KEY (`id_varian`),
  KEY `fk_varian_produk` (`id_produk`),
  CONSTRAINT `fk_varian_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `varian_porsi`
--

LOCK TABLES `varian_porsi` WRITE;
/*!40000 ALTER TABLE `varian_porsi` DISABLE KEYS */;
INSERT INTO `varian_porsi` VALUES (1,1,'slice','Per Slice / Potong','Camilan santai (1 porsi)','🍰',18000.00,26000.00,35),(2,1,'half','1/2 Porsi / Half Tart (12 cm)','Cocok untuk 2-3 orang','🎂',45000.00,68000.00,20),(3,1,'whole','1 Porsi Utuh / 1 Kotak Tart (20 cm)','Tart utuh spesial perayaan','🎂',85000.00,130000.00,15),(4,2,'slice','Per Slice / Potong','Potongan tebal brownies fudgy','🍫',12000.00,20000.00,40),(5,2,'half','1/2 Loyang (Box 6 pcs)','Porsi sedang keluarga','📦',30000.00,48000.00,25),(6,2,'whole','1 Porsi Utuh / 1 Kotak Tart (12 pcs)','Loyang penuh lengkap kotak tart','🎂',58000.00,90000.00,15),(7,3,'slice','1 Pcs Satuan','Cupcake personal manis','🧁',15000.00,25000.00,40),(8,3,'half','1/2 Porsi (Box 6 pcs)','Paket box isi 6 cupcake','📦',42000.00,65000.00,20),(9,3,'whole','1 Porsi Utuh / 1 Kotak Tart (12 pcs)','Kotak hampers tart isi 12 pcs','🎂',78000.00,120000.00,12),(10,4,'slice','Per Slice / Potong','1 potong cheesecake lembut','🍰',21000.00,32000.00,30),(11,4,'half','1/2 Porsi / Half Tart (12 cm)','Cocok untuk 2-3 orang','🎂',50000.00,78000.00,18),(12,4,'whole','1 Porsi Utuh / 1 Kotak Tart (20 cm)','Cheesecake bulat utuh 1 kotak','🎂',95000.00,145000.00,10),(13,5,'slice','1 Pcs Satuan','Donat glaze pastel personal','🍩',9000.00,15000.00,50),(14,5,'half','1/2 Porsi / 1/2 Lusin (Box 6 pcs)','Pilihan 6 rasa donat pastel','📦',26000.00,42000.00,30),(15,5,'whole','1 Porsi Utuh / 1 Lusin (1 Kotak Box Tart)','12 pcs lengkap box tart perayaan','🎁',48000.00,78000.00,20),(16,6,'slice','Per Slice / Potong','1 slice bolu gulung matcha','🍰',14000.00,22000.00,35),(17,6,'half','1/2 Roll (Bolu 1/2 Porsi)','Cocok untuk santap berdua','🎂',34000.00,52000.00,22),(18,6,'whole','1 Roll Utuh / 1 Kotak Tart Panjang','Roll cake utuh 1 kotak tart','🎂',64000.00,98000.00,14),(19,7,'slice','1 Pcs Satuan','Croissant renyah personal','🥐',18000.00,28000.00,45),(20,7,'half','1/2 Porsi (Pack Isi 3 Pcs)','Pas untuk sarapan keluarga','📦',48000.00,75000.00,25),(21,7,'whole','1 Porsi Utuh / 1 Kotak Hampers (6 Pcs)','Box hampers tart croissant','🎁',90000.00,140000.00,15),(22,8,'slice','Per Slice / Potong','1 iris tart red velvet mewah','🍰',22000.00,35000.00,30),(23,8,'half','1/2 Porsi / Half Tart (12 cm)','Cocok untuk 2-3 orang','🎂',55000.00,85000.00,18),(24,8,'whole','1 Porsi Utuh / 1 Kotak Tart (20 cm)','Tart utuh spesial perayaan megah','🎂',105000.00,160000.00,10),(25,9,'slice','1 Pcs Satuan','Eclair cokelat ganache personal','🥖',20000.00,32000.00,35),(26,9,'half','1/2 Porsi (Pack Isi 3 Pcs)','Paket bertiga santai','📦',56000.00,88000.00,20),(27,9,'whole','1 Porsi Utuh / 1 Kotak Hampers (6 Pcs)','Kotak hampers tart eclair','🎁',108000.00,165000.00,12),(28,10,'slice','1 Pcs Satuan','Donat kayu manis personal','🍩',8000.00,14000.00,55),(29,10,'half','1/2 Porsi / 1/2 Lusin (Box 6 pcs)','Paket box isi 6 donat','📦',24000.00,39000.00,30),(30,10,'whole','1 Porsi Utuh / 1 Lusin (1 Kotak Box Tart)','12 pcs dalam box tart pesta','🎁',45000.00,72000.00,20),(31,11,'slice','1 Pcs Satuan','Muffin crumble blueberry hangat','🧁',16000.00,26000.00,40),(32,11,'half','1/2 Porsi (Pack Isi 3 Pcs)','Paket bertiga lezat','📦',46000.00,72000.00,22),(33,11,'whole','1 Porsi Utuh / 1 Kotak Hampers (6 Pcs)','Kotak hampers tart muffin','🎁',88000.00,138000.00,14),(34,12,'slice','Per Slice / Cup','1 cup/slice tiramisu autentik','🍰',19000.00,30000.00,35),(35,12,'half','1/2 Porsi / Box Sedang','Porsi share berdua/bertiga','🎂',38000.00,60000.00,20),(36,12,'whole','1 Porsi Utuh / 1 Kotak Tart (20 cm)','Tiramisu utuh 1 kotak tart ultah','🎂',75000.00,115000.00,12),(37,13,'slice','1 Pcs Satuan','Kue molten lava hangat','🍫',15000.00,25000.00,40),(38,13,'half','1/2 Porsi (Box Isi 3 Pcs)','Paket bertiga sensasi leleh','📦',43000.00,68000.00,22),(39,13,'whole','1 Porsi Utuh / 1 Kotak Tart Party (6 Pcs)','Box hampers tart lava cake','🎂',82000.00,128000.00,15),(40,14,'slice','1 Pcs Satuan','Danish peach renyah segar','🥐',19000.00,30000.00,35),(41,14,'half','1/2 Porsi (Pack Isi 3 Pcs)','Paket bertiga nikmat','📦',52000.00,82000.00,20),(42,14,'whole','1 Porsi Utuh / 1 Kotak Hampers (6 Pcs)','Kotak hampers pastry elegan','🎁',98000.00,155000.00,12),(43,15,'slice','Pack Mini (3 Pcs)','Camilan kukis renyah','🍪',13000.00,22000.00,45),(44,15,'half','1/2 Porsi (Toples Sedang 8 Pcs)','Toples cemilan meja','📦',35000.00,55000.00,25),(45,15,'whole','1 Porsi Utuh / 1 Kotak Gift Box (16 Pcs)','Gift box tart hampers cookies','🎁',68000.00,105000.00,15),(46,16,'slice','Box Mini (4 Pcs)','Macaron aneka rasa cantik','🍬',22000.00,35000.00,30),(47,16,'half','1/2 Porsi (Box Sedang 8 Pcs)','Pilihan 8 warna pastel','📦',42000.00,65000.00,20),(48,16,'whole','1 Porsi Utuh / 1 Kotak Tart Gift (16 Pcs)','Kotak gift box mewah hampers','🎁',80000.00,125000.00,10),(49,17,'slice','Per Slice / Potong','1 iris lotus cheesecake','🍰',20000.00,32000.00,35),(50,17,'half','1/2 Porsi / Half Tart (12 cm)','Cocok untuk 2-3 orang','🎂',48000.00,75000.00,18),(51,17,'whole','1 Porsi Utuh / 1 Kotak Tart (20 cm)','Cheesecake utuh 1 kotak tart','🎂',90000.00,140000.00,12),(52,18,'slice','Per Slice / Potong','1 slice pie apel wangi','🥧',15000.00,25000.00,35),(53,18,'half','1/2 Pie (15 cm)','Setengah loyang pie apel','🥧',36000.00,58000.00,20),(54,18,'whole','1 Porsi Utuh / 1 Kotak Tart Pie (22 cm)','1 loyang pie utuh kotak tart','🥧',70000.00,110000.00,12),(55,19,'slice','Per Slice / Potong','1 slice bolu sifon matcha lembut','🍰',18000.00,28000.00,35),(56,19,'half','1/2 Porsi / Half Tart (12 cm)','Cocok untuk 2-3 orang','🎂',45000.00,70000.00,20),(57,19,'whole','1 Porsi Utuh / 1 Kotak Tart (20 cm)','Kue bolu lapis utuh 1 kotak tart','🎂',86000.00,135000.00,12),(58,20,'slice','1 Pcs Satuan','Donat isi vla custard personal','🍩',11000.00,18000.00,50),(59,20,'half','1/2 Porsi / 1/2 Lusin (Box 6 pcs)','Paket box isi 6 donat','📦',30000.00,49000.00,28),(60,20,'whole','1 Porsi Utuh / 1 Lusin (1 Kotak Box Tart)','12 pcs dalam box tart pesta','🎁',58000.00,92000.00,18),(64,24,'slice','Per Slice / 1 Pcs Satuan','Porsi personal / satuan','🍰',10000.00,15000.00,25);
/*!40000 ALTER TABLE `varian_porsi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `voucher_promo`
--

DROP TABLE IF EXISTS `voucher_promo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `voucher_promo` (
  `id_voucher` int(11) NOT NULL AUTO_INCREMENT,
  `kode_voucher` varchar(30) NOT NULL,
  `judul_promo` varchar(100) NOT NULL,
  `badge_teks` varchar(30) NOT NULL,
  `badge_class` varchar(30) NOT NULL DEFAULT 'badge-diskon',
  `icon_promo` varchar(10) NOT NULL DEFAULT '?',
  `deskripsi_promo` varchar(255) NOT NULL,
  `tipe_potongan` enum('persen','potongan','ongkir') NOT NULL,
  `nilai_potongan` decimal(10,2) NOT NULL,
  `min_belanja` decimal(10,2) NOT NULL DEFAULT 0.00,
  `kuota` int(11) NOT NULL DEFAULT 50,
  `tgl_mulai` date NOT NULL DEFAULT '2026-01-01',
  `tgl_berakhir` date NOT NULL DEFAULT '2026-12-31',
  `status_voucher` enum('Aktif','Nonaktif') NOT NULL DEFAULT 'Aktif',
  PRIMARY KEY (`id_voucher`),
  UNIQUE KEY `kode_voucher` (`kode_voucher`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `voucher_promo`
--

LOCK TABLES `voucher_promo` WRITE;
/*!40000 ALTER TABLE `voucher_promo` DISABLE KEYS */;
INSERT INTO `voucher_promo` VALUES (1,'MANISBARU','Voucher Pelanggan Baru','Diskon 15%','badge-diskon','🎁','Potongan langsung 15% untuk pembelian pertama tanpa minimum belanja.','persen',15.00,0.00,99,'2026-01-01','2026-12-31','Aktif'),(2,'PAGIMANIS','Morning Pastry Treat','Buy 2 Get 1','badge-free','🥐','Potongan Rp 15.000 khusus pembelian minimal 2 varian menu Pastry / Croissant.','potongan',15000.00,50000.00,80,'2026-01-01','2026-12-31','Aktif'),(3,'ULTAHMANIS','Sweet Birthday Cake','Diskon 25%','badge-diskon','🎂','Diskon 25% untuk pemesanan kue tart & birthday cake H-3 sebelum acara.','persen',25.00,100000.00,60,'2026-01-01','2026-12-31','Aktif'),(4,'DONUT75','Weekend Donut Party','Paket Hemat','badge-hemat','🍩','Hemat Rp 15.000 khusus untuk pembelian varian menu Donat empuk.','potongan',15000.00,40000.00,90,'2026-01-01','2026-12-31','Aktif'),(5,'FREEONGKIR','Free Delivery Friday','Gratis Ongkir','badge-ongkir','🚚','Gratis ongkos kirim seluruh area kota setiap Jumat minimal belanja Rp 80.000.','ongkir',10000.00,80000.00,150,'2026-01-01','2026-12-31','Aktif'),(6,'HAMPERSRAYA','Spesial Parsel Lebaran','Diskon 20%','badge-diskon','🕌','Diskon 20% khusus pembelian paket Hampers Spesial minimal Rp 200.000.','persen',20.00,200000.00,40,'2026-01-01','2026-12-31','Nonaktif'),(7,'VALENTINE26','Sweet Valentine Promo','Diskon Rp 20rb','badge-diskon','💝','Potongan spesial hari kasih sayang bulan Februari.','potongan',20000.00,100000.00,15,'2026-02-01','2026-02-28','Aktif'),(9,'NATARU26','Promo Special Nataru 2026','Diskon 50%','badge-diskon','🎉','Bebas pilih produk mana aja','persen',50.00,200000.00,26,'2026-11-30','2027-02-04','Aktif');
/*!40000 ALTER TABLE `voucher_promo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'db_dapurmanis'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_proses_checkout_cepat` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_proses_checkout_cepat`(

    IN p_no_order VARCHAR(30),

    IN p_id_pelanggan INT,

    IN p_id_varian INT,

    IN p_qty INT,

    IN p_tulisan_kue VARCHAR(150),

    IN p_opsi_kirim VARCHAR(10),

    IN p_alamat_tujuan VARCHAR(255),

    IN p_metode_bayar VARCHAR(50)

)
BEGIN

    DECLARE v_stok_sekarang INT DEFAULT 0;

    DECLARE v_harga_jual DECIMAL(10,2) DEFAULT 0;

    DECLARE v_subtotal DECIMAL(10,2) DEFAULT 0;

    DECLARE v_ongkir DECIMAL(10,2) DEFAULT 0;

    DECLARE v_id_pesanan_baru INT;



    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        ROLLBACK;

        RESIGNAL;

    END;



    START TRANSACTION;



    -- Kunci baris varian untuk cek ketersediaan stok

    SELECT stok, harga_jual INTO v_stok_sekarang, v_harga_jual

    FROM varian_porsi

    WHERE id_varian = p_id_varian

    FOR UPDATE;



    IF v_harga_jual IS NULL OR v_harga_jual = 0 THEN

        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Varian produk tidak ditemukan!';

    END IF;



    IF v_stok_sekarang < p_qty THEN

        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stok varian kue tidak mencukupi untuk pesanan ini!';

    END IF;



    SET v_subtotal = v_harga_jual * p_qty;

    IF p_opsi_kirim = 'delivery' THEN

        SET v_ongkir = 10000.00;

    END IF;



    -- 1. Insert ke tabel pesanan

    INSERT INTO pesanan (

        no_order, id_pelanggan, tanggal_pesanan, tanggal_kirim, 

        opsi_pengiriman, alamat_tujuan, metode_bayar, 

        subtotal_produk, ongkos_kirim, total_bayar, status_pesanan

    ) VALUES (

        p_no_order, p_id_pelanggan, NOW(), DATE_ADD(CURDATE(), INTERVAL 1 DAY),

        p_opsi_kirim, p_alamat_tujuan, p_metode_bayar,

        v_subtotal, v_ongkir, (v_subtotal + v_ongkir), 'Menunggu Konfirmasi'

    );



    SET v_id_pesanan_baru = LAST_INSERT_ID();



    -- 2. Insert ke detail_pesanan (otomatis memicu trg_kurangi_stok_varian)

    INSERT INTO detail_pesanan (

        id_pesanan, id_varian, tulisan_kue, qty, harga_satuan, subtotal_item

    ) VALUES (

        v_id_pesanan_baru, p_id_varian, p_tulisan_kue, p_qty, v_harga_jual, v_subtotal

    );



    -- 3. Tambah poin loyalitas jika member terdaftar

    IF p_id_pelanggan IS NOT NULL THEN

        UPDATE pelanggan

        SET poin_loyalitas = poin_loyalitas + 10

        WHERE id_pelanggan = p_id_pelanggan;

    END IF;



    COMMIT;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ringkasan_belanja_pelanggan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ringkasan_belanja_pelanggan`(

    IN p_id_pelanggan INT,

    OUT p_total_transaksi INT,

    OUT p_total_belanja DECIMAL(12,2)

)
BEGIN

    SELECT 

        COUNT(id_pesanan),

        COALESCE(SUM(total_bayar), 0)

    INTO p_total_transaksi, p_total_belanja

    FROM pesanan

    WHERE id_pelanggan = p_id_pelanggan

      AND status_pesanan = 'Selesai';

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tambah_varian_produk` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tambah_varian_produk`(

    IN p_id_produk INT,

    IN p_kode_porsi VARCHAR(20),

    IN p_nama_porsi VARCHAR(100),

    IN p_harga_modal DECIMAL(10,2),

    IN p_harga_jual DECIMAL(10,2),

    IN p_stok INT

)
BEGIN

    IF p_harga_jual <= p_harga_modal THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT = 'Gagal: Harga jual harus lebih besar dari harga modal!';

    ELSEIF p_stok < 0 THEN

        SIGNAL SQLSTATE '45000'

        SET MESSAGE_TEXT = 'Gagal: Stok awal tidak boleh negatif!';

    ELSE

        INSERT INTO varian_porsi (id_produk, kode_porsi, nama_porsi, harga_modal, harga_jual, stok)

        VALUES (p_id_produk, p_kode_porsi, p_nama_porsi, p_harga_modal, p_harga_jual, p_stok);

    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_antrean_dapur`
--

/*!50001 DROP VIEW IF EXISTS `v_antrean_dapur`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_antrean_dapur` AS select `pesanan`.`id_pesanan` AS `id_pesanan`,`pesanan`.`no_order` AS `no_order`,`pesanan`.`tanggal_kirim` AS `tanggal_kirim`,`pesanan`.`waktu_kirim` AS `waktu_kirim`,`pesanan`.`opsi_pengiriman` AS `opsi_pengiriman`,`pesanan`.`catatan_pesanan` AS `catatan_pesanan`,`pesanan`.`status_pesanan` AS `status_pesanan` from `pesanan` where `pesanan`.`status_pesanan` in ('Menunggu Konfirmasi','Diproses Dapur','Siap Dikirim/Diambil') */
/*!50002 WITH CASCADED CHECK OPTION */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_katalog_lengkap`
--

/*!50001 DROP VIEW IF EXISTS `v_katalog_lengkap`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_katalog_lengkap` AS select `k`.`nama_kategori` AS `nama_kategori`,`p`.`id_produk` AS `id_produk`,`p`.`nama_produk` AS `nama_produk`,`vp`.`id_varian` AS `id_varian`,`vp`.`kode_porsi` AS `kode_porsi`,`vp`.`nama_porsi` AS `nama_porsi`,`vp`.`harga_modal` AS `harga_modal`,`vp`.`harga_jual` AS `harga_jual`,`vp`.`harga_jual` - `vp`.`harga_modal` AS `margin_keuntungan`,`vp`.`stok` AS `stok` from ((`kategori` `k` join `produk` `p` on(`k`.`id_kategori` = `p`.`id_kategori`)) join `varian_porsi` `vp` on(`p`.`id_produk` = `vp`.`id_produk`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_omzet_kategori`
--

/*!50001 DROP VIEW IF EXISTS `v_omzet_kategori`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_omzet_kategori` AS select `k`.`id_kategori` AS `id_kategori`,`k`.`nama_kategori` AS `nama_kategori`,count(distinct `dp`.`id_pesanan`) AS `jumlah_pesanan`,coalesce(sum(`dp`.`qty`),0) AS `total_item_terjual`,coalesce(sum(`dp`.`subtotal_item`),0) AS `total_omzet` from (((`kategori` `k` left join `produk` `p` on(`k`.`id_kategori` = `p`.`id_kategori`)) left join `varian_porsi` `vp` on(`p`.`id_produk` = `vp`.`id_produk`)) left join `detail_pesanan` `dp` on(`vp`.`id_varian` = `dp`.`id_varian`)) group by `k`.`id_kategori`,`k`.`nama_kategori` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 23:52:37

-- ============================================================================
-- USER & PRIVILEGES (BAB 4 & BAB 7)
-- ============================================================================

DROP USER IF EXISTS 'admin_dapur'@'localhost';
DROP USER IF EXISTS 'kasir_dapur'@'localhost';
DROP USER IF EXISTS 'baker_dapur'@'localhost';
DROP USER IF EXISTS 'app_checkout'@'localhost';

CREATE USER 'admin_dapur'@'localhost' IDENTIFIED BY 'Admin#DM2026';
CREATE USER 'kasir_dapur'@'localhost' IDENTIFIED BY 'Kasir#DM2026';
CREATE USER 'baker_dapur'@'localhost' IDENTIFIED BY 'Baker#DM2026';
CREATE USER 'app_checkout'@'localhost' IDENTIFIED BY 'Checkout#DM2026';

-- 1. Hak Akses Admin (Penuh)
GRANT ALL PRIVILEGES ON db_dapurmanis.* TO 'admin_dapur'@'localhost';

-- 2. Hak Akses Kasir (Level Tabel + Execute Function Ongkir jika dipakai)
GRANT SELECT ON db_dapurmanis.kategori TO 'kasir_dapur'@'localhost';
GRANT SELECT ON db_dapurmanis.produk TO 'kasir_dapur'@'localhost';
GRANT SELECT ON db_dapurmanis.varian_porsi TO 'kasir_dapur'@'localhost';
GRANT SELECT ON db_dapurmanis.addon_kue TO 'kasir_dapur'@'localhost';
GRANT SELECT ON db_dapurmanis.voucher_promo TO 'kasir_dapur'@'localhost';
GRANT SELECT, INSERT ON db_dapurmanis.pelanggan TO 'kasir_dapur'@'localhost';
GRANT SELECT, INSERT ON db_dapurmanis.pesanan TO 'kasir_dapur'@'localhost';
GRANT SELECT, INSERT ON db_dapurmanis.detail_pesanan TO 'kasir_dapur'@'localhost';
GRANT SELECT, INSERT ON db_dapurmanis.detail_pesanan_addon TO 'kasir_dapur'@'localhost';
GRANT SELECT ON db_dapurmanis.pengaturan_toko TO 'kasir_dapur'@'localhost';

-- 3. Hak Akses Baker / Dapur (Level View & Level Kolom)
GRANT SELECT, UPDATE (status_pesanan) ON db_dapurmanis.v_antrean_dapur TO 'baker_dapur'@'localhost';
GRANT SELECT (id_varian, id_produk, nama_porsi, stok), UPDATE (stok) ON db_dapurmanis.varian_porsi TO 'baker_dapur'@'localhost';

-- 4. Hak Akses Khusus Stored Procedure Checkout (Soal 8)
GRANT EXECUTE ON PROCEDURE db_dapurmanis.sp_proses_checkout_cepat TO 'app_checkout'@'localhost';

FLUSH PRIVILEGES;