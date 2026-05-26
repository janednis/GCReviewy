-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 08, 2026 at 03:09 AM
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
-- Database: `gcreviewy`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `full_name`, `created_at`) VALUES
(1, 'admin', 'admin123', 'System Administrator', '2026-04-27 23:22:26');

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` int(11) NOT NULL,
  `owner_id` varchar(9) NOT NULL,
  `owner_name` varchar(200) NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_size` varchar(50) DEFAULT '',
  `file_type` varchar(50) DEFAULT '',
  `upload_path` varchar(500) NOT NULL,
  `visibility` enum('private','public') DEFAULT 'private',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `owner_id`, `owner_name`, `subject`, `file_name`, `file_size`, `file_type`, `upload_path`, `visibility`, `created_at`) VALUES
(3, '202500001', 'Pretut Pres', 'General', 'Corbera_Task 4.pdf', '194 KB', 'pdf', 'uploads/202500001/1777942063_Corbera_Task_4.pdf', 'public', '2026-05-05 00:47:43'),
(4, '202500001', 'Pretut Pres', 'General', 'Corbera_Task 4.pdf', '194 KB', 'pdf', 'uploads/202500001/1777943711_Corbera_Task_4.pdf', 'public', '2026-05-05 01:15:11'),
(5, '202500002', 'Wil Pred', 'Discrete Structures 1', 'Module-7-Practice-Activity.pdf', '147 KB', 'pdf', 'uploads/202500002/1778121583_Module-7-Practice-Activity.pdf', 'public', '2026-05-07 02:39:43'),
(6, '202500001', 'Pretut Pres', 'Information Management (LAB)', 'Activity #6_SQL Functions Part 2.pdf', '309 KB', 'pdf', 'uploads/202500001/1778138080_Activity__6_SQL_Functions_Part_2.pdf', 'public', '2026-05-07 07:14:40'),
(7, '202500004', 'Libron Jems', 'Principles of Statistics and Probability', 'pct.docx', '16 KB', 'docx', 'uploads/202500004/1778201919_pct.docx', 'public', '2026-05-08 00:58:39');

-- --------------------------------------------------------

--
-- Table structure for table `flashcards`
--

CREATE TABLE `flashcards` (
  `id` int(11) NOT NULL,
  `set_id` int(11) NOT NULL,
  `question` text NOT NULL,
  `answer` text NOT NULL,
  `card_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flashcards`
--

INSERT INTO `flashcards` (`id`, `set_id`, `question`, `answer`, `card_order`) VALUES
(4, 4, 'jison', 'titum', 0);

-- --------------------------------------------------------

--
-- Table structure for table `flashcard_sets`
--

CREATE TABLE `flashcard_sets` (
  `id` int(11) NOT NULL,
  `owner_id` varchar(9) NOT NULL,
  `owner_name` varchar(200) NOT NULL,
  `title` varchar(255) NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `visibility` enum('private','public') DEFAULT 'private',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flashcard_sets`
--

INSERT INTO `flashcard_sets` (`id`, `owner_id`, `owner_name`, `title`, `subject`, `visibility`, `created_at`) VALUES
(4, '202500001', 'Pretut Pres', 'EN BI EY', 'Information Management (LEC)', 'public', '2026-05-05 00:46:17');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(11) NOT NULL,
  `course` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `color` varchar(20) NOT NULL DEFAULT '#22c55e',
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `course`, `name`, `color`, `sort_order`) VALUES
(1, 'BSCS', 'Computer Programming 2 (LEC)', '#22c55e', 1),
(2, 'BSCS', 'Computer Programming 2 (LAB)', '#16a34a', 2),
(3, 'BSCS', 'Information Management 1 (LEC)', '#3b82f6', 3),
(4, 'BSCS', 'Information Management 1 (LAB)', '#2563eb', 4),
(5, 'BSCS', 'Discrete Structures 1', '#a855f7', 5),
(6, 'BSCS', 'Principles of Statistics and Probability', '#f97316', 6),
(7, 'BSCS', 'Reading Visual Arts', '#ec4899', 7),
(8, 'BSCS', 'Mathematics in the Modern World', '#eab308', 8),
(9, 'BSCS', 'Science, Technology, and Society', '#14b8a6', 9),
(10, 'BSCS', 'National Service Training Program 2', '#6366f1', 10),
(11, 'BSCS', 'PATHFIT 2: Exercise-Based Fitness Activities', '#ef4444', 11),
(12, 'BSIT', 'Computer Programming 2 (LEC)', '#22c55e', 1),
(13, 'BSIT', 'Computer Programming 2 (LAB)', '#16a34a', 2),
(14, 'BSIT', 'Information Management 1 (LEC)', '#3b82f6', 3),
(15, 'BSIT', 'Information Management 1 (LAB)', '#2563eb', 4),
(16, 'BSIT', 'Introduction to Human Computer Interaction (LEC)', '#f97316', 5),
(17, 'BSIT', 'Introduction to Human Computer Interaction (LAB)', '#ea580c', 6),
(18, 'BSIT', 'Discrete Structures 1', '#a855f7', 7),
(19, 'BSIT', 'Reading Visual Arts', '#ec4899', 8),
(20, 'BSIT', 'Mathematics in the Modern World', '#eab308', 9),
(21, 'BSIT', 'Science, Technology, and Society', '#14b8a6', 10),
(22, 'BSIT', 'National Service Training Program 2', '#6366f1', 11),
(23, 'BSIT', 'PATHFIT 2: Exercise-Based Fitness Activities', '#ef4444', 12),
(24, 'BSEMC DAT', 'Computer Programming 2 (LEC)', '#22c55e', 1),
(25, 'BSEMC DAT', 'Computer Programming 2 (LAB)', '#16a34a', 2),
(26, 'BSEMC DAT', 'Usability, HCI, UI Design', '#f97316', 3),
(27, 'BSEMC DAT', 'Free Hand and Digital Drawing', '#8b5cf6', 4),
(28, 'BSEMC DAT', 'Reading Visual Arts', '#ec4899', 5),
(29, 'BSEMC DAT', 'Mathematics in the Modern World', '#eab308', 6),
(30, 'BSEMC DAT', 'Science, Technology, and Society', '#14b8a6', 7),
(31, 'BSEMC DAT', 'National Service Training Program 2', '#6366f1', 8),
(32, 'BSEMC DAT', 'PATHFIT 2: Exercise-Based Fitness Activities', '#ef4444', 9),
(33, 'BSEMC GD', 'Computer Programming 2 (LEC)', '#22c55e', 1),
(34, 'BSEMC GD', 'Computer Programming 2 (LAB)', '#16a34a', 2),
(35, 'BSEMC GD', 'Usability, HCI, UI Design', '#f97316', 3),
(36, 'BSEMC GD', 'Free Hand and Digital Drawing', '#8b5cf6', 4),
(37, 'BSEMC GD', 'Reading Visual Arts', '#ec4899', 5),
(38, 'BSEMC GD', 'Mathematics in the Modern World', '#eab308', 6),
(39, 'BSEMC GD', 'Science, Technology, and Society', '#14b8a6', 7),
(40, 'BSEMC GD', 'National Service Training Program 2', '#6366f1', 8),
(41, 'BSEMC GD', 'PATHFIT 2: Exercise-Based Fitness Activities', '#ef4444', 9);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` varchar(9) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `course` varchar(50) NOT NULL,
  `block` varchar(10) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `course`, `block`, `password`, `created_at`) VALUES
('202500001', 'Pretut', 'Pres', 'BSIT', 'Block C', '$2y$10$mSKafgS08CWcHPp9VFutMOm5Z3FRQKsg5JZVi51TRjRGZ6aKaz1ku', '2026-05-04 23:48:28'),
('202500002', 'Wil', 'Pred', 'BSIT', 'Block C', '$2y$10$aqIGMkaEqTVj7lMB0BjAxu8HgltmxBnOz1OqdwezPI2o9XvYVHmZG', '2026-05-04 23:50:28'),
('202500003', 'Ed', 'Nis', 'BSIT', 'Block A', '$2y$10$eN2oNjllSnA6f/D5p8aOaOo5xJlTCqbHOBuwiMgXMlycs9oVqPsAy', '2026-05-04 23:52:07'),
('202500004', 'Libron', 'Jems', 'BSCS', 'Block F', '$2y$10$1iRmgm5Yy9jxgu9PvFeJvuF8Qd3AMusu/DmmvdOb4KZVjvY2S1BCa', '2026-05-04 23:53:00'),
('202500005', 'Jison', 'Titum', 'BSIT', 'Block C', '$2y$10$TywWHvXBuSeQBdwt6rMHUu4lW7KmFXd/A1SN/SMNy2aiLQSZGiubW', '2026-05-07 01:59:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `flashcards`
--
ALTER TABLE `flashcards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `set_id` (`set_id`);

--
-- Indexes for table `flashcard_sets`
--
ALTER TABLE `flashcard_sets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `flashcards`
--
ALTER TABLE `flashcards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `flashcard_sets`
--
ALTER TABLE `flashcard_sets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `files`
--
ALTER TABLE `files`
  ADD CONSTRAINT `files_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `flashcards`
--
ALTER TABLE `flashcards`
  ADD CONSTRAINT `flashcards_ibfk_1` FOREIGN KEY (`set_id`) REFERENCES `flashcard_sets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `flashcard_sets`
--
ALTER TABLE `flashcard_sets`
  ADD CONSTRAINT `flashcard_sets_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
