
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 18, 2025 at 10:58 AM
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
-- Database: `v2g_interface`
--

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `sentiment_type` enum('positive','negative','neutral') DEFAULT 'neutral',
  `sentiment_score` decimal(5,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `user_id`, `message`, `rating`, `sentiment_type`, `sentiment_score`, `created_at`) VALUES
(1, 5, 'this system is really good and it will be more helpful for deaf people.', NULL, 'positive', 5.00, '2025-06-17 07:03:46'),
(2, 5, 'the system has some problem i didnt like that', NULL, 'neutral', 0.00, '2025-06-17 07:53:32');

-- --------------------------------------------------------

--
-- Table structure for table `gesture_history`
--

CREATE TABLE `gesture_history` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `history_id` int(11) NOT NULL,
  `gesture_word` varchar(100) NOT NULL,
  `gesture_type` enum('pose','alphanumeric') NOT NULL,
  `image_path` varchar(500) DEFAULT NULL,
  `position_in_text` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gesture_history`
--

INSERT INTO `gesture_history` (`id`, `user_id`, `history_id`, `gesture_word`, `gesture_type`, `image_path`, `position_in_text`, `created_at`) VALUES
(1, 5, 2, 'c', 'alphanumeric', 'alphanumeric/c/1.jpg', 0, '2025-06-17 04:37:57'),
(2, 5, 2, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 1, '2025-06-17 04:37:57'),
(3, 5, 2, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 2, '2025-06-17 04:37:57'),
(4, 5, 2, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 4, '2025-06-17 04:37:57'),
(5, 5, 2, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 5, '2025-06-17 04:37:57'),
(6, 5, 2, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 6, '2025-06-17 04:37:57'),
(7, 5, 2, 'p', 'alphanumeric', 'alphanumeric/p/1.jpg', 8, '2025-06-17 04:37:57'),
(8, 5, 2, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 9, '2025-06-17 04:37:57'),
(9, 5, 2, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 10, '2025-06-17 04:37:57'),
(10, 5, 2, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 1, '2025-06-17 04:37:57'),
(11, 5, 2, 's', 'alphanumeric', 'alphanumeric/s/1.jpg', 12, '2025-06-17 04:37:57'),
(12, 5, 2, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 10, '2025-06-17 04:37:57'),
(13, 5, 2, 's', 'alphanumeric', 'alphanumeric/s/1.jpg', 12, '2025-06-17 04:37:57'),
(14, 5, 2, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 16, '2025-06-17 04:37:57'),
(15, 5, 2, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 5, '2025-06-17 04:37:57'),
(16, 5, 2, 'w', 'alphanumeric', 'alphanumeric/w/1.jpg', 18, '2025-06-17 04:37:57'),
(17, 5, 2, 'm', 'alphanumeric', 'alphanumeric/m/1.jpg', 20, '2025-06-17 04:37:57'),
(18, 5, 2, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 10, '2025-06-17 04:37:57'),
(19, 5, 2, 't', 'alphanumeric', 'alphanumeric/t/1.jpg', 23, '2025-06-17 04:37:57'),
(20, 5, 2, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 16, '2025-06-17 04:37:57'),
(21, 5, 2, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 10, '2025-06-17 04:37:57'),
(22, 5, 2, 'w', 'alphanumeric', 'alphanumeric/w/1.jpg', 18, '2025-06-17 04:37:57'),
(23, 5, 2, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 1, '2025-06-17 04:37:57'),
(24, 5, 2, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 4, '2025-06-17 04:37:57'),
(25, 5, 3, 't', 'alphanumeric', 'alphanumeric/t/1.jpg', 0, '2025-06-17 04:39:03'),
(26, 5, 3, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 1, '2025-06-17 04:39:03'),
(27, 5, 3, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 2, '2025-06-17 04:39:03'),
(28, 5, 3, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 3, '2025-06-17 04:39:03'),
(29, 5, 3, 'k', 'alphanumeric', 'alphanumeric/k/1.jpg', 4, '2025-06-17 04:39:03'),
(30, 5, 3, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 6, '2025-06-17 04:39:03'),
(31, 5, 3, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 7, '2025-06-17 04:39:03'),
(32, 5, 3, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 8, '2025-06-17 04:39:03'),
(33, 5, 3, 'f', 'alphanumeric', 'alphanumeric/f/1.jpg', 10, '2025-06-17 04:39:03'),
(34, 5, 3, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 7, '2025-06-17 04:39:03'),
(35, 5, 3, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 12, '2025-06-17 04:39:03'),
(36, 5, 3, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 8, '2025-06-17 04:39:03'),
(37, 5, 3, 's', 'alphanumeric', 'alphanumeric/s/1.jpg', 15, '2025-06-17 04:39:03'),
(38, 5, 3, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 16, '2025-06-17 04:39:03'),
(39, 5, 3, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 3, '2025-06-17 04:39:03'),
(40, 5, 3, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 18, '2025-06-17 04:39:03'),
(41, 5, 3, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 7, '2025-06-17 04:39:03'),
(42, 5, 3, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 8, '2025-06-17 04:39:03'),
(43, 5, 3, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 12, '2025-06-17 04:39:03'),
(44, 5, 3, 's', 'alphanumeric', 'alphanumeric/s/1.jpg', 15, '2025-06-17 04:39:03'),
(45, 5, 3, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 25, '2025-06-17 04:39:03'),
(46, 5, 3, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 12, '2025-06-17 04:39:03'),
(47, 5, 3, 'v', 'alphanumeric', 'alphanumeric/v/1.jpg', 27, '2025-06-17 04:39:03'),
(48, 5, 3, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 16, '2025-06-17 04:39:03'),
(49, 5, 3, 'c', 'alphanumeric', 'alphanumeric/c/1.jpg', 29, '2025-06-17 04:39:03'),
(50, 5, 3, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 25, '2025-06-17 04:39:03'),
(51, 5, 4, 'Hello', 'pose', 'pose/Hello/Image_1667238913.0131195.jpg', 0, '2025-06-17 05:23:03'),
(52, 5, 4, 'Hello', 'pose', 'pose/Hello/Image_1667238913.0131195.jpg', 0, '2025-06-17 05:23:03'),
(53, 5, 4, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 05:23:03'),
(54, 5, 4, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 1, '2025-06-17 05:23:03'),
(55, 5, 4, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 05:23:03'),
(56, 5, 4, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 05:23:03'),
(57, 5, 4, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 05:23:03'),
(58, 5, 4, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 05:23:03'),
(59, 5, 4, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 1, '2025-06-17 05:23:03'),
(60, 5, 4, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 05:23:03'),
(61, 5, 4, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 05:23:03'),
(62, 5, 4, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 05:23:03'),
(63, 5, 5, 'Hello', 'pose', 'pose/Hello/Image_1667238913.0131195.jpg', 0, '2025-06-17 05:43:53'),
(64, 5, 5, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 05:43:53'),
(65, 5, 5, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 1, '2025-06-17 05:43:53'),
(66, 5, 5, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 05:43:53'),
(67, 5, 5, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 05:43:53'),
(68, 5, 5, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 05:43:53'),
(69, 5, 6, 'Hello', 'pose', 'pose/Hello/Image_1667238913.0131195.jpg', 0, '2025-06-17 06:49:40'),
(70, 5, 6, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 06:49:40'),
(71, 5, 6, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 1, '2025-06-17 06:49:40'),
(72, 5, 6, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 06:49:40'),
(73, 5, 6, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 06:49:40'),
(74, 5, 6, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 06:49:40'),
(75, 5, 7, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:02:52'),
(76, 5, 7, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:02:52'),
(77, 5, 7, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:02:52'),
(78, 5, 7, 'd', 'alphanumeric', 'alphanumeric/d/1.jpg', 3, '2025-06-17 07:02:52'),
(79, 5, 7, 'm', 'alphanumeric', 'alphanumeric/m/1.jpg', 5, '2025-06-17 07:02:52'),
(80, 5, 7, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:02:52'),
(81, 5, 7, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 7, '2025-06-17 07:02:52'),
(82, 5, 7, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:02:52'),
(83, 5, 7, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:02:52'),
(84, 5, 7, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:02:52'),
(85, 5, 7, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:02:52'),
(86, 5, 7, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 14, '2025-06-17 07:02:52'),
(87, 5, 7, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:02:52'),
(88, 5, 7, 'w', 'alphanumeric', 'alphanumeric/w/1.jpg', 16, '2025-06-17 07:02:52'),
(89, 5, 7, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:02:52'),
(90, 5, 7, 's', 'alphanumeric', 'alphanumeric/s/1.jpg', 19, '2025-06-17 07:02:52'),
(91, 5, 7, 't', 'alphanumeric', 'alphanumeric/t/1.jpg', 21, '2025-06-17 07:02:52'),
(92, 5, 7, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 14, '2025-06-17 07:02:52'),
(93, 5, 7, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 23, '2025-06-17 07:02:52'),
(94, 5, 7, 'd', 'alphanumeric', 'alphanumeric/d/1.jpg', 3, '2025-06-17 07:02:52'),
(95, 5, 7, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 26, '2025-06-17 07:02:52'),
(96, 5, 7, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 27, '2025-06-17 07:02:52'),
(97, 5, 7, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:02:52'),
(98, 5, 7, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:02:52'),
(99, 5, 7, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:02:52'),
(100, 5, 7, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:02:52'),
(101, 5, 7, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:02:52'),
(102, 5, 7, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:02:52'),
(103, 5, 7, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:02:52'),
(104, 5, 8, 'Hello', 'pose', 'pose/Hello/Image_1667238913.0131195.jpg', 0, '2025-06-17 07:04:01'),
(105, 5, 8, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 07:04:01'),
(106, 5, 8, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 1, '2025-06-17 07:04:01'),
(107, 5, 8, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 07:04:01'),
(108, 5, 8, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 07:04:01'),
(109, 5, 8, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:04:01'),
(110, 5, 8, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 07:04:01'),
(111, 5, 8, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:04:01'),
(112, 5, 8, 'w', 'alphanumeric', 'alphanumeric/w/1.jpg', 8, '2025-06-17 07:04:01'),
(113, 5, 8, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 10, '2025-06-17 07:04:01'),
(114, 5, 8, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 11, '2025-06-17 07:04:01'),
(115, 5, 8, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 1, '2025-06-17 07:04:01'),
(116, 5, 8, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 14, '2025-06-17 07:04:01'),
(117, 5, 8, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:04:01'),
(118, 5, 8, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 16, '2025-06-17 07:04:01'),
(119, 5, 11, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:38:59'),
(120, 5, 11, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:38:59'),
(121, 5, 11, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:38:59'),
(122, 5, 11, 'd', 'alphanumeric', 'alphanumeric/d/1.jpg', 3, '2025-06-17 07:38:59'),
(123, 5, 11, 'm', 'alphanumeric', 'alphanumeric/m/1.jpg', 5, '2025-06-17 07:38:59'),
(124, 5, 11, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:38:59'),
(125, 5, 11, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 7, '2025-06-17 07:38:59'),
(126, 5, 11, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:38:59'),
(127, 5, 11, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:38:59'),
(128, 5, 11, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:38:59'),
(129, 5, 11, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:38:59'),
(130, 5, 11, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 14, '2025-06-17 07:38:59'),
(131, 5, 11, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:38:59'),
(132, 5, 11, 'w', 'alphanumeric', 'alphanumeric/w/1.jpg', 16, '2025-06-17 07:38:59'),
(133, 5, 11, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:38:59'),
(134, 5, 11, 's', 'alphanumeric', 'alphanumeric/s/1.jpg', 19, '2025-06-17 07:38:59'),
(135, 5, 11, 't', 'alphanumeric', 'alphanumeric/t/1.jpg', 21, '2025-06-17 07:38:59'),
(136, 5, 11, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 14, '2025-06-17 07:38:59'),
(137, 5, 11, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 23, '2025-06-17 07:38:59'),
(138, 5, 11, 'd', 'alphanumeric', 'alphanumeric/d/1.jpg', 3, '2025-06-17 07:38:59'),
(139, 5, 11, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 26, '2025-06-17 07:38:59'),
(140, 5, 11, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 27, '2025-06-17 07:38:59'),
(141, 5, 11, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:38:59'),
(142, 5, 11, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:38:59'),
(143, 5, 11, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:38:59'),
(144, 5, 11, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:38:59'),
(145, 5, 11, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:38:59'),
(146, 5, 11, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:38:59'),
(147, 5, 11, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:38:59'),
(148, 5, 12, 'Hello', 'pose', 'pose/Hello/Image_1667238913.0131195.jpg', 0, '2025-06-17 07:45:34'),
(149, 5, 12, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 07:45:34'),
(150, 5, 12, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 1, '2025-06-17 07:45:34'),
(151, 5, 12, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 07:45:34'),
(152, 5, 12, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 2, '2025-06-17 07:45:34'),
(153, 5, 12, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:45:34'),
(154, 5, 13, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 07:46:12'),
(155, 5, 13, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 1, '2025-06-17 07:46:12'),
(156, 5, 13, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 07:46:12'),
(157, 5, 13, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:46:12'),
(158, 5, 13, 'w', 'alphanumeric', 'alphanumeric/w/1.jpg', 5, '2025-06-17 07:46:12'),
(159, 5, 13, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 7, '2025-06-17 07:46:12'),
(160, 5, 13, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 8, '2025-06-17 07:46:12'),
(161, 5, 13, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 9, '2025-06-17 07:46:12'),
(162, 5, 13, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 11, '2025-06-17 07:46:12'),
(163, 5, 13, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:46:12'),
(164, 5, 13, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 13, '2025-06-17 07:46:12'),
(165, 5, 14, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:46:29'),
(166, 5, 14, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:46:29'),
(167, 5, 14, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:46:29'),
(168, 5, 14, 'd', 'alphanumeric', 'alphanumeric/d/1.jpg', 3, '2025-06-17 07:46:29'),
(169, 5, 14, 'm', 'alphanumeric', 'alphanumeric/m/1.jpg', 5, '2025-06-17 07:46:29'),
(170, 5, 14, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:46:29'),
(171, 5, 14, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 7, '2025-06-17 07:46:29'),
(172, 5, 14, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:46:29'),
(173, 5, 14, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:46:29'),
(174, 5, 14, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:46:29'),
(175, 5, 14, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:46:29'),
(176, 5, 14, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 14, '2025-06-17 07:46:29'),
(177, 5, 14, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:46:29'),
(178, 5, 14, 'w', 'alphanumeric', 'alphanumeric/w/1.jpg', 16, '2025-06-17 07:46:29'),
(179, 5, 14, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:46:29'),
(180, 5, 14, 's', 'alphanumeric', 'alphanumeric/s/1.jpg', 19, '2025-06-17 07:46:29'),
(181, 5, 14, 't', 'alphanumeric', 'alphanumeric/t/1.jpg', 21, '2025-06-17 07:46:29'),
(182, 5, 14, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 14, '2025-06-17 07:46:29'),
(183, 5, 14, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 23, '2025-06-17 07:46:29'),
(184, 5, 14, 'd', 'alphanumeric', 'alphanumeric/d/1.jpg', 3, '2025-06-17 07:46:29'),
(185, 5, 14, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 26, '2025-06-17 07:46:29'),
(186, 5, 14, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 27, '2025-06-17 07:46:29'),
(187, 5, 14, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:46:29'),
(188, 5, 14, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:46:29'),
(189, 5, 14, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 9, '2025-06-17 07:46:29'),
(190, 5, 14, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:46:29'),
(191, 5, 14, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 0, '2025-06-17 07:46:29'),
(192, 5, 14, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 1, '2025-06-17 07:46:29'),
(193, 5, 14, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 8, '2025-06-17 07:46:29'),
(194, 5, 15, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 0, '2025-06-17 07:49:24'),
(195, 5, 15, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 2, '2025-06-17 07:49:24'),
(196, 5, 15, 'm', 'alphanumeric', 'alphanumeric/m/1.jpg', 3, '2025-06-17 07:49:24'),
(197, 5, 15, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 5, '2025-06-17 07:49:24'),
(198, 5, 15, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 6, '2025-06-17 07:49:24'),
(199, 5, 15, 'n', 'alphanumeric', 'alphanumeric/n/1.jpg', 7, '2025-06-17 07:49:24'),
(200, 5, 15, 'g', 'alphanumeric', 'alphanumeric/g/1.jpg', 8, '2025-06-17 07:49:24'),
(201, 5, 15, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 9, '2025-06-17 07:49:24'),
(202, 5, 15, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 10, '2025-06-17 07:49:24'),
(203, 5, 16, 'ok', 'pose', 'pose/ok/000dfde3-a3a2-41b3-a3eb-e52744bf3ac4.jpg', 8, '2025-06-17 07:49:32'),
(204, 5, 16, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 0, '2025-06-17 07:49:32'),
(205, 5, 16, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 1, '2025-06-17 07:49:32'),
(206, 5, 16, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 2, '2025-06-17 07:49:32'),
(207, 5, 16, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 4, '2025-06-17 07:49:32'),
(208, 5, 16, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 5, '2025-06-17 07:49:32'),
(209, 5, 16, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 6, '2025-06-17 07:49:32'),
(210, 5, 16, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 5, '2025-06-17 07:49:32'),
(211, 5, 16, 'k', 'alphanumeric', 'alphanumeric/k/1.jpg', 9, '2025-06-17 07:49:32'),
(212, 5, 17, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 1, '2025-06-17 07:52:53'),
(213, 5, 17, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 3, '2025-06-17 07:52:53'),
(214, 5, 17, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:52:53'),
(215, 5, 17, 'v', 'alphanumeric', 'alphanumeric/v/1.jpg', 5, '2025-06-17 07:52:53'),
(216, 5, 17, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 6, '2025-06-17 07:52:53'),
(217, 5, 17, 's', 'alphanumeric', 'alphanumeric/s/1.jpg', 8, '2025-06-17 07:52:53'),
(218, 5, 17, 'p', 'alphanumeric', 'alphanumeric/p/1.jpg', 9, '2025-06-17 07:52:53'),
(219, 5, 17, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 1, '2025-06-17 07:52:53'),
(220, 5, 17, 'c', 'alphanumeric', 'alphanumeric/c/1.jpg', 11, '2025-06-17 07:52:53'),
(221, 5, 17, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 12, '2025-06-17 07:52:53'),
(222, 5, 17, 'f', 'alphanumeric', 'alphanumeric/f/1.jpg', 14, '2025-06-17 07:52:53'),
(223, 5, 17, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:52:53'),
(224, 5, 17, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 4, '2025-06-17 07:52:53'),
(225, 5, 17, 'd', 'alphanumeric', 'alphanumeric/d/1.jpg', 17, '2025-06-17 07:52:53'),
(226, 5, 18, 'Hello', 'pose', 'pose/Hello/Image_1667238913.0131195.jpg', 3, '2025-06-17 07:53:04'),
(227, 5, 18, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 07:53:04'),
(228, 5, 18, 'i', 'alphanumeric', 'alphanumeric/i/1.jpg', 1, '2025-06-17 07:53:04'),
(229, 5, 18, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 07:53:04'),
(230, 5, 18, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 4, '2025-06-17 07:53:04'),
(231, 5, 18, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 5, '2025-06-17 07:53:04'),
(232, 5, 18, 'l', 'alphanumeric', 'alphanumeric/l/1.jpg', 5, '2025-06-17 07:53:04'),
(233, 5, 18, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 7, '2025-06-17 07:53:04'),
(234, 5, 18, 'h', 'alphanumeric', 'alphanumeric/h/1.jpg', 0, '2025-06-17 07:53:04'),
(235, 5, 18, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 7, '2025-06-17 07:53:04'),
(236, 5, 18, 'w', 'alphanumeric', 'alphanumeric/w/1.jpg', 11, '2025-06-17 07:53:04'),
(237, 5, 18, 'a', 'alphanumeric', 'alphanumeric/a/1.jpg', 13, '2025-06-17 07:53:04'),
(238, 5, 18, 'r', 'alphanumeric', 'alphanumeric/r/1.jpg', 14, '2025-06-17 07:53:04'),
(239, 5, 18, 'e', 'alphanumeric', 'alphanumeric/e/1.jpg', 4, '2025-06-17 07:53:04'),
(240, 5, 18, 'y', 'alphanumeric', 'alphanumeric/y/1.jpg', 17, '2025-06-17 07:53:04'),
(241, 5, 18, 'o', 'alphanumeric', 'alphanumeric/o/1.jpg', 7, '2025-06-17 07:53:04'),
(242, 5, 18, 'u', 'alphanumeric', 'alphanumeric/u/1.jpg', 19, '2025-06-17 07:53:04');

-- --------------------------------------------------------

--
-- Table structure for table `scenarios`
--

CREATE TABLE `scenarios` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_login` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `status`, `created_at`, `updated_at`, `last_login`) VALUES
(5, 'srisha', 'srisha2373@gmail.com', '$2a$10$XQQxSI0h/CNkf7ev1Mqch.liIpX7Mt7jseuIZ3lLREdNmvI.MTX5y', 'user', 'active', '2025-06-16 18:43:56', '2025-06-17 07:38:06', '2025-06-17 07:38:06'),
(6, 'admin', 'admin@v2g.com', '$2a$12$tn93trYKLJTftP0eEto0TO4GoTK2WiCea3IVbOWscNCjs3DZlR7Gm', 'admin', 'active', '2025-06-17 04:37:32', '2025-06-17 07:53:48', '2025-06-17 07:53:48');

-- --------------------------------------------------------

--
-- Table structure for table `user_history`
--

CREATE TABLE `user_history` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `recognized_text` text NOT NULL,
  `audio_file` varchar(255) DEFAULT NULL,
  `input_type` enum('live_speech','audio_upload','text_input') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_history`
--

INSERT INTO `user_history` (`id`, `user_id`, `recognized_text`, `audio_file`, `input_type`, `created_at`) VALUES
(1, 5, 'hello', NULL, 'live_speech', '2025-06-16 18:44:19'),
(2, 5, 'Can you please show me the way?', 'audio1.mp3', 'audio_upload', '2025-06-17 04:37:57'),
(3, 5, 'Thank you for using our service', 'audio1.mp3', 'audio_upload', '2025-06-17 04:39:03'),
(4, 5, 'hello hello', NULL, 'live_speech', '2025-06-17 05:23:03'),
(5, 5, 'hello', NULL, 'live_speech', '2025-06-17 05:43:53'),
(6, 5, 'hello', NULL, 'live_speech', '2025-06-17 06:49:40'),
(7, 5, 'Good morning. How is the day going on?', 'audio1.mp3', 'audio_upload', '2025-06-17 07:02:52'),
(8, 5, 'hello how are you', NULL, 'live_speech', '2025-06-17 07:04:01'),
(9, 5, 'hi how are you', NULL, 'live_speech', '2025-06-17 07:38:15'),
(10, 5, 'hello', NULL, 'live_speech', '2025-06-17 07:38:29'),
(11, 5, 'Good morning. How is the day going on?', 'audio1.mp3', 'audio_upload', '2025-06-17 07:38:59'),
(12, 5, 'hello', NULL, 'live_speech', '2025-06-17 07:45:34'),
(13, 5, 'hi how are you', NULL, 'live_speech', '2025-06-17 07:46:12'),
(14, 5, 'Good morning. How is the day going on?', 'audio1.mp3', 'audio_upload', '2025-06-17 07:46:29'),
(15, 5, 'I am hungry', NULL, 'live_speech', '2025-06-17 07:49:24'),
(16, 5, 'are you ok', NULL, 'live_speech', '2025-06-17 07:49:32'),
(17, 5, '\nI love spicy food.', 'audio3.mp3', 'audio_upload', '2025-06-17 07:52:53'),
(18, 5, 'hi hello how are you', NULL, 'live_speech', '2025-06-17 07:53:04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_rating` (`rating`),
  ADD KEY `idx_sentiment_type` (`sentiment_type`);

--
-- Indexes for table `gesture_history`
--
ALTER TABLE `gesture_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_history_id` (`history_id`),
  ADD KEY `idx_gesture_type` (`gesture_type`);

--
-- Indexes for table `scenarios`
--
ALTER TABLE `scenarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_history`
--
ALTER TABLE `user_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_input_type` (`input_type`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `gesture_history`
--
ALTER TABLE `gesture_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=243;

--
-- AUTO_INCREMENT for table `scenarios`
--
ALTER TABLE `scenarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_history`
--
ALTER TABLE `user_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `gesture_history`
--
ALTER TABLE `gesture_history`
  ADD CONSTRAINT `gesture_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `gesture_history_ibfk_2` FOREIGN KEY (`history_id`) REFERENCES `user_history` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scenarios`
--
ALTER TABLE `scenarios`
  ADD CONSTRAINT `scenarios_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_history`
--
ALTER TABLE `user_history`
  ADD CONSTRAINT `user_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
