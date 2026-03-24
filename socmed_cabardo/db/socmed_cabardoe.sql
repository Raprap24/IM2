-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 24, 2026 at 07:18 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `socmed_cabardoe`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `aid` int(11) NOT NULL,
  `email` varchar(128) NOT NULL,
  `firstname` varchar(128) NOT NULL,
  `lastname` varchar(128) NOT NULL,
  `password` varchar(512) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `account`
--

INSERT INTO `account` (`aid`, `email`, `firstname`, `lastname`, `password`) VALUES
(1, 'account@web.com', 'Raprap', 'Cabardo', '123123'),
(2, 'rap@4', 'jan', 'legaspo', '123123'),
(7, 'rap@cabs', 'raprapi', 'cabardix', '12341234'),
(10, 'raprapcabs@gmail.com', 'raprap', 'cabardoii', 'raprap'),
(11, 'rap@4', 'rrt', 'fadse', 'dfd'),
(12, 'rap@24', 'rap', 'cabs', '123456'),
(13, 'raf@gmail.com', 'raprap', 'cabs', '123456'),
(14, '', '', '', '121212'),
(17, 'rap@24', 'Rap', 'cabs', '123123'),
(18, 'raprap@24', 'rapp', 'cabb', '121212'),
(19, 'rap@gmail.com', 'Rap', 'Cabardo', 'raprap'),
(20, 'rap@gmail.com', 'Jeo', 'Cute', '123123'),
(21, 'rap@gmail.com', 'Rap', 'Cabardo', '123123'),
(22, 'rap@gmail.com', 'Rap', 'Cabardo', '123123'),
(23, 'rap@gmail.com', 'raprap', 'cabs', '123123'),
(24, 'raprap@gmail.com', 'Jeo', 'Bakasi, Boombalabap!', '1234546'),
(25, 'raprap@gmail.com', 'Rafael', 'Cabardo', 'raprap');

-- --------------------------------------------------------

--
-- Table structure for table `post`
--

CREATE TABLE `post` (
  `pid` int(11) NOT NULL,
  `aid` int(11) NOT NULL,
  `content` text NOT NULL,
  `post_date` date NOT NULL,
  `post_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post`
--

INSERT INTO `post` (`pid`, `aid`, `content`, `post_date`, `post_time`) VALUES
(1, 1, 'Hello,Everyone!', '2025-12-01', '14:11:10'),
(2, 20, 'wewe', '2026-03-09', '14:26:13'),
(3, 20, 'wewda', '2026-03-09', '14:26:17'),
(4, 20, 'sdsd', '2026-03-09', '14:27:17'),
(5, 20, 'jeo hi\r\n', '2026-03-09', '14:27:50'),
(6, 20, 'dfdf', '2026-03-09', '15:10:07'),
(7, 20, 'Jonathan makaluya', '2026-03-09', '15:10:36'),
(8, 20, 'Gwapo Garnet', '2026-03-09', '15:23:03'),
(9, 24, 'jeeooooo\r\n', '2026-03-18', '14:14:59'),
(10, 24, 'JEO WAGAS', '2026-03-18', '14:16:23'),
(11, 24, 'QWQW', '2026-03-18', '14:16:46'),
(12, 25, 'Sure ba?\r\n', '2026-03-24', '13:19:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`aid`);

--
-- Indexes for table `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`pid`),
  ADD KEY `aid` (`aid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account`
--
ALTER TABLE `account`
  MODIFY `aid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `post`
--
ALTER TABLE `post`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `post`
--
ALTER TABLE `post`
  ADD CONSTRAINT `post_ibfk_1` FOREIGN KEY (`aid`) REFERENCES `account` (`aid`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
