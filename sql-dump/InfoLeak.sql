-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Generation Time: Dec 11, 2026 at 01:41 PM
-- Server version: 26.7.0
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `InfoLeak`
--

-- --------------------------------------------------------

--
-- Table structure for table `Products`
--

CREATE TABLE `Products` (
  `productId` int NOT NULL,
  `productName` varchar(64) NOT NULL,
  `stock` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `Products`
--

INSERT INTO `Products` (`productId`, `productName`, `stock`) VALUES
(1, 'Vacuum Cleaner', 3),
(2, 'Phone Charger', 12),
(3, 'Shirt', 20),
(4, 'Canned Food', 17),
(5, 'Stationery', 21),
(6, 'Cutlery', 13),
(7, 'Vehicle Parts', 4),
(8, 'Solid State Drive', 2),
(9, 'RAM', 0),
(10, 'Notebook', 8),
(11, 'Cushion', 5),
(12, 'Monitor', 3),
(13, 'Glassware', 9);

-- --------------------------------------------------------

--
-- Table structure for table `UndercoverAgents`
--

CREATE TABLE `UndercoverAgents` (
  `alias` varchar(64) NOT NULL,
  `realIdentity` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `UndercoverAgents`
--

INSERT INTO `UndercoverAgents` (`alias`, `realIdentity`) VALUES
('Caldera', 'SPHK{it_remains_a_mystery_to_this_day}');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Products`
--
ALTER TABLE `Products`
  ADD PRIMARY KEY (`productId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Products`
--
ALTER TABLE `Products`
  MODIFY `productId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

# Priviliges for `root`@`%`

REVOKE ALL PRIVILEGES ON *.* FROM 'root'@'%'; REVOKE GRANT OPTION ON *.* FROM 'root'@'%'; GRANT SELECT ON *.* TO 'root'@'%'; ALTER USER 'root'@'%' REQUIRE NONE WITH MAX_QUERIES_PER_HOUR 0 MAX_CONNECTIONS_PER_HOUR 0 MAX_UPDATES_PER_HOUR 0 MAX_USER_CONNECTIONS 0; 

# Privileges for `root`@`localhost`

REVOKE ALL PRIVILEGES ON *.* FROM 'root'@'localhost'; REVOKE GRANT OPTION ON *.* FROM 'root'@'localhost'; GRANT SELECT, SHUTDOWN ON *.* TO 'root'@'localhost'; ALTER USER 'root'@'localhost' REQUIRE NONE WITH MAX_QUERIES_PER_HOUR 0 MAX_CONNECTIONS_PER_HOUR 0 MAX_UPDATES_PER_HOUR 0 MAX_USER_CONNECTIONS 0;