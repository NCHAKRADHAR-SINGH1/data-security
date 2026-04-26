-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               5.1.73-community - MySQL Community Server (GPL)
-- Server OS:                    Win32
-- HeidiSQL Version:             12.15.0.7171
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for edm
CREATE DATABASE IF NOT EXISTS `edm` /*!40100 DEFAULT CHARACTER SET latin1 */;
USE `edm`;

-- Dumping structure for table edm.admin
CREATE TABLE IF NOT EXISTS `admin` (
  `name` text,
  `pass` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- Dumping data for table edm.admin: ~1 rows (approximately)
REPLACE INTO `admin` (`name`, `pass`) VALUES
	('admin', 'admin');

-- Dumping structure for table edm.attacker
CREATE TABLE IF NOT EXISTS `attacker` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` text,
  `fname` text,
  `sk` text,
  `dt` text,
  `attacktype` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.attacker: ~2 rows (approximately)
REPLACE INTO `attacker` (`id`, `user`, `fname`, `sk`, `dt`, `attacktype`) VALUES
	(15, 'Attacker', 'gst', '-24156dc3d5302fa52c1fde467adedfda2136b690', '17/04/2026   21:54:53', 'Content Attack'),
	(16, 'Attacker', 'gst', '3188814435322ba2f709ec824926a24d0bbca1a8', '17/04/2026   21:55:06', 'Content Attack');

-- Dumping structure for table edm.audit_log
CREATE TABLE IF NOT EXISTS `audit_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fname` text,
  `owner` text,
  `trapdoor` text,
  `audit_status` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.audit_log: ~0 rows (approximately)

-- Dumping structure for table edm.cloud
CREATE TABLE IF NOT EXISTS `cloud` (
  `name` text,
  `pass` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Dumping data for table edm.cloud: ~1 rows (approximately)
REPLACE INTO `cloud` (`name`, `pass`) VALUES
	('cloud', 'cloud');

-- Dumping structure for table edm.cloudserver
CREATE TABLE IF NOT EXISTS `cloudserver` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fname` text,
  `ct` text,
  `trapdoor` text,
  `sk` text,
  `rank` int(11) DEFAULT NULL,
  `dt` text,
  `downer` text,
  `enckey` text,
  `dupli_check` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.cloudserver: ~0 rows (approximately)

-- Dumping structure for table edm.deduplication_log
CREATE TABLE IF NOT EXISTS `deduplication_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `current_file` text,
  `current_file_owner` text,
  `present_file` text,
  `present_file_owner` text,
  `trapdoor` text,
  `status` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Dumping data for table edm.deduplication_log: ~0 rows (approximately)

-- Dumping structure for table edm.downer
CREATE TABLE IF NOT EXISTS `downer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text,
  `pass` text,
  `email` text,
  `mobile` text,
  `addr` text,
  `dob` text,
  `gender` text,
  `pin` text,
  `location` text,
  `imagess` longblob,
  `status` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.downer: ~0 rows (approximately)

-- Dumping structure for table edm.encryptkey
CREATE TABLE IF NOT EXISTS `encryptkey` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `downer` text,
  `fname` text,
  `enkey` text,
  `dt` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.encryptkey: ~0 rows (approximately)

-- Dumping structure for table edm.ownerfiles
CREATE TABLE IF NOT EXISTS `ownerfiles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fname` text,
  `ct` text,
  `trapdoor` text,
  `sk` text,
  `rank` int(11) DEFAULT NULL,
  `dt` text,
  `downer` text,
  `enckey` text,
  `file_hash` varchar(256) DEFAULT NULL,
  `previous_hash` varchar(256) DEFAULT NULL,
  `current_hash` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.ownerfiles: ~0 rows (approximately)

-- Dumping structure for table edm.request
CREATE TABLE IF NOT EXISTS `request` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` text,
  `owner` text,
  `fname` text,
  `secretkey` text,
  `decryptkey` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.request: ~0 rows (approximately)

-- Dumping structure for table edm.results
CREATE TABLE IF NOT EXISTS `results` (
  `fname` text,
  `tdelay` text,
  `tpt` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Dumping data for table edm.results: ~0 rows (approximately)

-- Dumping structure for table edm.search
CREATE TABLE IF NOT EXISTS `search` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` text,
  `keyword` text,
  `dt` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.search: ~0 rows (approximately)

-- Dumping structure for table edm.shared_files
CREATE TABLE IF NOT EXISTS `shared_files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dupli_file` text,
  `dupli_file_owner` text,
  `shared_file` text,
  `shared_file_owner` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Dumping data for table edm.shared_files: ~0 rows (approximately)

-- Dumping structure for table edm.transaction
CREATE TABLE IF NOT EXISTS `transaction` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` text,
  `fname` text,
  `task` text,
  `dt` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.transaction: ~0 rows (approximately)

-- Dumping structure for table edm.user
CREATE TABLE IF NOT EXISTS `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text,
  `pass` text,
  `email` text,
  `mobile` text,
  `addr` text,
  `dob` text,
  `gender` text,
  `pin` text,
  `location` text,
  `imagess` longblob,
  `status` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- Dumping data for table edm.user: ~0 rows (approximately)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
