-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 25, 2025 at 08:33 AM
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
-- Database: `programmed_escapist`
--

-- --------------------------------------------------------

--
-- Table structure for table `heroclasses`
--

CREATE TABLE `heroclasses` (
  `class_id` int(11) NOT NULL,
  `class_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `heroclasses`
--

INSERT INTO `heroclasses` (`class_id`, `class_name`) VALUES
(1, 'Architect'),
(2, 'Debugger'),
(3, 'Hacker'),
(4, 'PenTester'),
(5, 'Support'),
(6, 'Tester');

-- --------------------------------------------------------

--
-- Table structure for table `playerfactions`
--

CREATE TABLE `playerfactions` (
  `player_faction_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `faction_name` varchar(100) NOT NULL,
  `reputation` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `playerfactions`
--

INSERT INTO `playerfactions` (`player_faction_id`, `player_id`, `faction_name`, `reputation`) VALUES
(1, 3, 'Cyber Thieves', 0);

-- --------------------------------------------------------

--
-- Table structure for table `playerinventory`
--

CREATE TABLE `playerinventory` (
  `inventory_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `quantity` int(11) NOT NULL,
  `weight` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `playerquests`
--

CREATE TABLE `playerquests` (
  `player_quest_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `quest_name` varchar(255) NOT NULL,
  `is_complete` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `playerquests`
--

INSERT INTO `playerquests` (`player_quest_id`, `player_id`, `quest_name`, `is_complete`) VALUES
(1, 1, 'Virus Hunt', 0),
(2, 1, 'Code Hunt', 0),
(3, 2, 'Virus Hunt', 0),
(4, 2, 'Code Hunt', 0),
(5, 3, 'Virus Hunt', 0),
(6, 3, 'Code Hunt', 0);

-- --------------------------------------------------------

--
-- Table structure for table `players`
--

CREATE TABLE `players` (
  `player_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `level` int(11) NOT NULL DEFAULT 1,
  `hp` int(11) NOT NULL,
  `max_hp` int(11) NOT NULL,
  `mana` int(11) NOT NULL,
  `max_mana` int(11) NOT NULL,
  `min_dmg` int(11) NOT NULL,
  `max_dmg` int(11) NOT NULL,
  `xp` int(11) NOT NULL DEFAULT 0,
  `gold` int(11) NOT NULL DEFAULT 0,
  `equipped_weapon` varchar(255) DEFAULT NULL,
  `equipped_armor` varchar(255) DEFAULT NULL,
  `last_saved` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `players`
--

INSERT INTO `players` (`player_id`, `class_id`, `level`, `hp`, `max_hp`, `mana`, `max_mana`, `min_dmg`, `max_dmg`, `xp`, `gold`, `equipped_weapon`, `equipped_armor`, `last_saved`) VALUES
(1, 3, 1, 150, 180, 120, 120, 10, 25, 17, 60, 'Fists', 'Clothes', '2025-10-21 08:38:05'),
(2, 2, 1, 250, 250, 100, 100, 10, 20, 0, 50, 'Fists', 'Clothes', '2025-10-21 08:39:54'),
(3, 6, 1, 220, 220, 80, 80, 15, 35, 0, 50, 'Fists', 'Clothes', '2025-10-21 08:48:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `heroclasses`
--
ALTER TABLE `heroclasses`
  ADD PRIMARY KEY (`class_id`),
  ADD UNIQUE KEY `class_name` (`class_name`);

--
-- Indexes for table `playerfactions`
--
ALTER TABLE `playerfactions`
  ADD PRIMARY KEY (`player_faction_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `playerinventory`
--
ALTER TABLE `playerinventory`
  ADD PRIMARY KEY (`inventory_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `playerquests`
--
ALTER TABLE `playerquests`
  ADD PRIMARY KEY (`player_quest_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`player_id`),
  ADD KEY `class_id` (`class_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `heroclasses`
--
ALTER TABLE `heroclasses`
  MODIFY `class_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `playerfactions`
--
ALTER TABLE `playerfactions`
  MODIFY `player_faction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `playerinventory`
--
ALTER TABLE `playerinventory`
  MODIFY `inventory_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `playerquests`
--
ALTER TABLE `playerquests`
  MODIFY `player_quest_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `players`
--
ALTER TABLE `players`
  MODIFY `player_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `playerfactions`
--
ALTER TABLE `playerfactions`
  ADD CONSTRAINT `playerfactions_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`player_id`) ON DELETE CASCADE;

--
-- Constraints for table `playerinventory`
--
ALTER TABLE `playerinventory`
  ADD CONSTRAINT `playerinventory_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`player_id`) ON DELETE CASCADE;

--
-- Constraints for table `playerquests`
--
ALTER TABLE `playerquests`
  ADD CONSTRAINT `playerquests_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`player_id`) ON DELETE CASCADE;

--
-- Constraints for table `players`
--
ALTER TABLE `players`
  ADD CONSTRAINT `players_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `heroclasses` (`class_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
