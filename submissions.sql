-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 24, 2025 at 06:11 AM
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
-- Database: `online_exam_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `submissions`
--

CREATE TABLE `submissions` (
  `submission_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `exam_id` int(11) DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `submissions`
--

INSERT INTO `submissions` (`submission_id`, `student_id`, `exam_id`, `submitted_at`) VALUES
(1, 1, 1, '2025-12-19 08:23:20'),
(2, 1, 1, '2025-12-19 08:23:20'),
(3, 1, 1, '2025-12-19 08:23:20'),
(4, 1, 1, '2025-12-19 08:23:20'),
(5, 1, 1, '2025-12-19 08:23:20'),
(6, 1, 1, '2025-12-19 08:23:20'),
(7, 1, 1, '2025-12-19 08:23:20'),
(8, 1, 1, '2025-12-19 08:23:20'),
(9, 1, 1, '2025-12-19 08:23:20'),
(10, 1, 1, '2025-12-19 08:23:20'),
(11, 1, 1, '2025-12-19 08:23:20'),
(12, 1, 1, '2025-12-19 08:23:20'),
(13, 1, 1, '2025-12-19 08:23:20'),
(14, 1, 1, '2025-12-19 08:23:20'),
(15, 1, 1, '2025-12-19 08:23:20'),
(16, 1, 1, '2025-12-19 08:23:20'),
(17, 1, 1, '2025-12-19 08:23:20'),
(18, 1, 1, '2025-12-19 08:23:20'),
(19, 1, 1, '2025-12-19 08:23:20'),
(20, 1, 1, '2025-12-19 08:23:20'),
(21, 1, 1, '2025-12-19 08:24:21'),
(22, 1, 1, '2025-12-19 08:24:26'),
(23, 1, 1, '2025-12-19 08:24:30'),
(24, 1, 1, '2025-12-19 08:27:57'),
(25, 1, 1, '2025-12-19 08:28:24'),
(26, 1, 1, '2025-12-22 04:54:35'),
(27, 1, 1, '2025-12-22 05:00:58'),
(28, 1, 1, '2025-12-22 05:07:46'),
(29, 1, 1, '2025-12-22 05:14:20'),
(30, 1, 1, '2025-12-22 06:52:27'),
(31, 1, 1, '2025-12-22 07:17:26'),
(32, 1, 1, '2025-12-22 07:24:55'),
(33, 1, 1, '2025-12-22 07:32:02'),
(34, 1, 1, '2025-12-22 07:34:11'),
(35, 1, 1, '2025-12-22 07:34:19'),
(36, 1, 1, '2025-12-22 07:43:03'),
(37, 1, 1, '2025-12-22 07:58:15'),
(38, 1, 1, '2025-12-22 07:58:38'),
(39, 1, 1, '2025-12-23 05:02:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `submissions`
--
ALTER TABLE `submissions`
  ADD PRIMARY KEY (`submission_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `exam_id` (`exam_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `submissions`
--
ALTER TABLE `submissions`
  MODIFY `submission_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `submissions`
--
ALTER TABLE `submissions`
  ADD CONSTRAINT `submissions_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `submissions_ibfk_2` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`exam_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
