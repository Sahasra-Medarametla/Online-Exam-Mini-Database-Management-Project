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
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `question_id` int(11) NOT NULL,
  `exam_id` int(11) DEFAULT NULL,
  `question_text` varchar(255) DEFAULT NULL,
  `option_a` varchar(100) DEFAULT NULL,
  `option_b` varchar(100) DEFAULT NULL,
  `option_c` varchar(100) DEFAULT NULL,
  `option_d` varchar(100) DEFAULT NULL,
  `correct_option` char(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`question_id`, `exam_id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_option`) VALUES
(1, 1, 'What does DBMS stand for?', 'Data Base Management System', 'Data Basic System', 'Database Machine System', 'None', 'A'),
(2, 1, 'Which key uniquely identifies a record?', 'Foreign Key', 'Primary Key', 'Candidate Key', 'Composite Key', 'B'),
(16, 1, 'Which of the following is not a DBMS?', 'MySQL', 'Oracle', 'MongoDB', 'MS Excel', 'D'),
(17, 1, 'Which language is used to define database schema?', 'DML', 'DDL', 'DCL', 'TCL', 'B'),
(18, 1, 'Which SQL command is used to remove a table?', 'DELETE', 'DROP', 'TRUNCATE', 'REMOVE', 'B'),
(19, 1, 'Which normal form removes partial dependency?', '1NF', '2NF', '3NF', 'BCNF', 'B'),
(20, 1, 'Which normal form removes transitive dependency?', '1NF', '2NF', '3NF', 'BCNF', 'C'),
(21, 1, 'Which command is used to retrieve data from a table?', 'GET', 'SELECT', 'FETCH', 'RETRIEVE', 'B'),
(22, 1, 'Which key is used to link two tables?', 'Primary Key', 'Foreign Key', 'Candidate Key', 'Super Key', 'B'),
(23, 1, 'What is the full form of SQL?', 'Structured Query Language', 'Sequential Query Language', 'Standard Query Language', 'Simple Query Language', 'A'),
(24, 1, 'Which constraint ensures unique values?', 'NOT NULL', 'UNIQUE', 'CHECK', 'DEFAULT', 'B'),
(25, 1, 'Which index improves search performance?', 'Clustered Index', 'Non-clustered Index', 'Both A and B', 'None', 'C'),
(26, 1, 'Which command permanently removes all rows from a table?', 'DELETE', 'DROP', 'TRUNCATE', 'REMOVE', 'C'),
(27, 1, 'Which isolation level prevents dirty reads?', 'READ UNCOMMITTED', 'READ COMMITTED', 'REPEATABLE READ', 'SERIALIZABLE', 'B'),
(28, 1, 'Which database engine supports transactions in MySQL?', 'MyISAM', 'CSV', 'InnoDB', 'MEMORY', 'C');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`question_id`),
  ADD KEY `idx_exam_id` (`exam_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `question_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`exam_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
