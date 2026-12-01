-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 21, 2026 at 04:19 PM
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
-- Database: `family budget planning`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `AccountId` int(11) NOT NULL,
  `AccName` varchar(50) NOT NULL,
  `AccType` varchar(30) NOT NULL,
  `Balance` decimal(12,2) DEFAULT 0.00,
  `UserId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `budget`
--

CREATE TABLE `budget` (
  `BudId` int(11) NOT NULL,
  `SpendLim` decimal(12,2) NOT NULL,
  `YearMonth` varchar(10) NOT NULL,
  `EndDate` date NOT NULL,
  `CatId` int(11) NOT NULL,
  `UserId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `CatId` int(11) NOT NULL,
  `CatName` varchar(50) NOT NULL,
  `CatType` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recurrtran`
--

CREATE TABLE `recurrtran` (
  `RecId` int(11) NOT NULL,
  `TranId` int(11) NOT NULL,
  `Freq` varchar(20) NOT NULL,
  `RecAmount` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `savinggoals`
--

CREATE TABLE `savinggoals` (
  `GoalId` int(11) NOT NULL,
  `TargetAmt` decimal(12,2) NOT NULL,
  `CurSavedAmt` decimal(12,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `splitexpense`
--

CREATE TABLE `splitexpense` (
  `SplitId` int(11) NOT NULL,
  `SAmt` decimal(12,2) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `TranId` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaction`
--

CREATE TABLE `transaction` (
  `TranId` int(11) NOT NULL,
  `TranDate` date NOT NULL,
  `Amount` decimal(12,2) NOT NULL,
  `Info` text DEFAULT NULL,
  `AccountId` int(11) NOT NULL,
  `CatId` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `UserId` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `Split_Id` int(11) DEFAULT NULL,
  `Goal_Id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`UserId`, `Name`, `Email`, `password`, `Split_Id`, `Goal_Id`) VALUES
(14, 'ABCD', 'abcd@gmail.com', '$2y$10$t1JM3C74V6C61UVIfnCrUehfs.80.GFpQBzXwSPTQKqlpyp1WRTjy', NULL, NULL),
(15, 'Rifakat Ul Quadir Nasif', 'rifakatulquadir@gmail.com', '$2y$10$HEWtizhxjrYsIeuL5x4mIebbPuVWSWSbqJ2.rKuGg8Y0.JX9sLhy6', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `userphone`
--

CREATE TABLE `userphone` (
  `UserId` int(11) NOT NULL,
  `Phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `userphone`
--

INSERT INTO `userphone` (`UserId`, `Phone`) VALUES
(14, '01745540853'),
(15, '01745540853');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`AccountId`),
  ADD KEY `UserId` (`UserId`);

--
-- Indexes for table `budget`
--
ALTER TABLE `budget`
  ADD PRIMARY KEY (`BudId`),
  ADD KEY `CatId` (`CatId`),
  ADD KEY `UserId` (`UserId`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`CatId`);

--
-- Indexes for table `recurrtran`
--
ALTER TABLE `recurrtran`
  ADD PRIMARY KEY (`RecId`),
  ADD KEY `TranId` (`TranId`);

--
-- Indexes for table `savinggoals`
--
ALTER TABLE `savinggoals`
  ADD PRIMARY KEY (`GoalId`);

--
-- Indexes for table `splitexpense`
--
ALTER TABLE `splitexpense`
  ADD PRIMARY KEY (`SplitId`),
  ADD KEY `TranId` (`TranId`);

--
-- Indexes for table `transaction`
--
ALTER TABLE `transaction`
  ADD PRIMARY KEY (`TranId`),
  ADD KEY `AccountId` (`AccountId`),
  ADD KEY `CatId` (`CatId`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`UserId`),
  ADD KEY `fk_user_split` (`Split_Id`);

--
-- Indexes for table `userphone`
--
ALTER TABLE `userphone`
  ADD PRIMARY KEY (`UserId`,`Phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account`
--
ALTER TABLE `account`
  MODIFY `AccountId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `budget`
--
ALTER TABLE `budget`
  MODIFY `BudId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `CatId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `recurrtran`
--
ALTER TABLE `recurrtran`
  MODIFY `RecId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `savinggoals`
--
ALTER TABLE `savinggoals`
  MODIFY `GoalId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `splitexpense`
--
ALTER TABLE `splitexpense`
  MODIFY `SplitId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaction`
--
ALTER TABLE `transaction`
  MODIFY `TranId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `UserId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `account`
--
ALTER TABLE `account`
  ADD CONSTRAINT `account_ibfk_1` FOREIGN KEY (`UserId`) REFERENCES `user` (`UserId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `budget`
--
ALTER TABLE `budget`
  ADD CONSTRAINT `budget_ibfk_1` FOREIGN KEY (`CatId`) REFERENCES `category` (`CatId`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `budget_ibfk_2` FOREIGN KEY (`UserId`) REFERENCES `user` (`UserId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recurrtran`
--
ALTER TABLE `recurrtran`
  ADD CONSTRAINT `recurrtran_ibfk_1` FOREIGN KEY (`TranId`) REFERENCES `transaction` (`TranId`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `splitexpense`
--
ALTER TABLE `splitexpense`
  ADD CONSTRAINT `splitexpense_ibfk_1` FOREIGN KEY (`TranId`) REFERENCES `transaction` (`TranId`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `transaction`
--
ALTER TABLE `transaction`
  ADD CONSTRAINT `transaction_ibfk_1` FOREIGN KEY (`AccountId`) REFERENCES `account` (`AccountId`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transaction_ibfk_2` FOREIGN KEY (`CatId`) REFERENCES `category` (`CatId`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `fk_user_split` FOREIGN KEY (`Split_Id`) REFERENCES `splitexpense` (`SplitId`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `userphone`
--
ALTER TABLE `userphone`
  ADD CONSTRAINT `fk_userphone_user_new` FOREIGN KEY (`UserId`) REFERENCES `user` (`UserId`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
