-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2025 at 10:17 PM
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
-- Database: `securityportalsystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `accesscontrol`
--

CREATE TABLE `accesscontrol` (
  `AccessControlID` int(11) NOT NULL,
  `AccessLevel` enum('FULL','RESTRICTED','VIEW_ONLY') NOT NULL,
  `Zone` varchar(50) NOT NULL,
  `PermissionHours` varchar(100) NOT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accesscontrol`
--

INSERT INTO `accesscontrol` (`AccessControlID`, `AccessLevel`, `Zone`, `PermissionHours`, `CreatedAt`) VALUES
(1, 'FULL', 'ALL_ZONES', '24/7', '2025-11-04 12:09:07'),
(2, 'RESTRICTED', 'MAIN_BUILDING', '08:00-18:00', '2025-11-04 12:09:07'),
(3, 'VIEW_ONLY', 'PUBLIC_AREAS', '06:00-22:00', '2025-11-04 12:09:07');

-- --------------------------------------------------------

--
-- Table structure for table `accesscontrolcamera`
--

CREATE TABLE `accesscontrolcamera` (
  `AccessControlID` int(11) NOT NULL,
  `CameraID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accesscontrolcamera`
--

INSERT INTO `accesscontrolcamera` (`AccessControlID`, `CameraID`) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4);

-- --------------------------------------------------------

--
-- Table structure for table `alert`
--

CREATE TABLE `alert` (
  `AlertID` int(11) NOT NULL,
  `ReferenceID` int(11) NOT NULL,
  `Description` text NOT NULL,
  `Date` timestamp NOT NULL DEFAULT current_timestamp(),
  `Status` enum('NEW','ACKNOWLEDGED','RESOLVED') NOT NULL,
  `Remarks` text DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `alert`
--

INSERT INTO `alert` (`AlertID`, `ReferenceID`, `Description`, `Date`, `Status`, `Remarks`, `CreatedAt`) VALUES
(1, 1, 'High security breach risk', '2025-11-04 12:09:07', 'NEW', 'Immediate attention required', '2025-11-04 12:09:07'),
(2, 2, 'System backup completed', '2025-11-04 12:09:07', 'ACKNOWLEDGED', 'Regular maintenance', '2025-11-04 12:09:07'),
(3, 3, 'Camera offline', '2025-11-04 12:09:07', 'RESOLVED', 'Camera restored', '2025-11-04 12:09:07');

-- --------------------------------------------------------

--
-- Table structure for table `camera`
--

CREATE TABLE `camera` (
  `CameraID` int(11) NOT NULL,
  `Location` varchar(100) NOT NULL,
  `Status` enum('ACTIVE','INACTIVE','MAINTENANCE') NOT NULL,
  `IPAddress` varchar(15) NOT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `camera`
--

INSERT INTO `camera` (`CameraID`, `Location`, `Status`, `IPAddress`, `CreatedAt`) VALUES
(1, 'Main Entrance', 'ACTIVE', '192.168.1.101', '2025-11-04 12:09:07'),
(2, 'Parking Lot', 'ACTIVE', '192.168.1.102', '2025-11-04 12:09:07'),
(3, 'Server Room', 'INACTIVE', '192.168.1.103', '2025-11-04 12:09:07'),
(4, 'Reception', 'ACTIVE', '192.168.1.104', '2025-11-04 12:09:07');

-- --------------------------------------------------------

--
-- Table structure for table `event`
--

CREATE TABLE `event` (
  `EventID` int(11) NOT NULL,
  `ReferenceID` int(11) NOT NULL,
  `Description` text NOT NULL,
  `Date` timestamp NOT NULL DEFAULT current_timestamp(),
  `Status` enum('PENDING','RESOLVED','INVESTIGATING') NOT NULL,
  `Remarks` text DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event`
--

INSERT INTO `event` (`EventID`, `ReferenceID`, `Description`, `Date`, `Status`, `Remarks`, `CreatedAt`) VALUES
(1, 1, 'Unauthorized access attempt', '2025-11-04 12:09:07', 'PENDING', 'Check camera footage', '2025-11-04 12:09:07'),
(2, 2, 'Door left open', '2025-11-04 12:09:07', 'RESOLVED', 'Door closed by security', '2025-11-04 12:09:07'),
(3, 3, 'Motion detected after hours', '2025-11-04 12:09:07', 'INVESTIGATING', 'Reviewing logs', '2025-11-04 12:09:07');

-- --------------------------------------------------------

--
-- Table structure for table `eventalert`
--

CREATE TABLE `eventalert` (
  `EventID` int(11) NOT NULL,
  `AlertID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `eventalert`
--

INSERT INTO `eventalert` (`EventID`, `AlertID`) VALUES
(1, 1),
(2, 2),
(3, 3);

-- --------------------------------------------------------

--
-- Table structure for table `log`
--

CREATE TABLE `log` (
  `LogID` int(11) NOT NULL,
  `ActionType` varchar(50) NOT NULL,
  `Description` text NOT NULL,
  `UserID` int(11) NOT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log`
--

INSERT INTO `log` (`LogID`, `ActionType`, `Description`, `UserID`, `CreatedAt`) VALUES
(1, 'LOGIN', 'User logged into system', 1, '2025-11-04 12:09:07'),
(2, 'ACCESS_GRANTED', 'Access granted to main building', 2, '2025-11-04 12:09:07'),
(3, 'ALERT_CREATED', 'New security alert created', 1, '2025-11-04 12:09:07');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `UserID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `Role` enum('ADMIN','SECURITY_OFFICER','VIEWER') NOT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastLogin` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`UserID`, `Username`, `PasswordHash`, `Email`, `FullName`, `Role`, `CreatedAt`, `LastLogin`) VALUES
(1, 'admin', '$2a$10$rOzZJkI7JQYzLQ3p5Z8j3e', 'admin@security.com', 'System Administrator', 'ADMIN', '2025-11-04 12:09:07', '2025-11-04 12:09:07'),
(2, 'officer1', '$2a$10$rOzZJkI7JQYzLQ3p5Z8j3e', 'officer1@security.com', 'John Security', 'SECURITY_OFFICER', '2025-11-04 12:09:07', '2025-11-04 12:09:07'),
(3, 'viewer1', '$2a$10$rOzZJkI7JQYzLQ3p5Z8j3e', 'viewer1@security.com', 'Alice Viewer', 'VIEWER', '2025-11-04 12:09:07', '2025-11-04 12:09:07'),
(11, 'hidaya', 'JAvlGPq9JyTdtvBO6x2llnRI1+gxwIyPqCKAn3THIKk=', 'admin@test.com', 'System Admin', 'ADMIN', '2025-11-06 11:12:07', '2025-11-06 11:12:25');

-- --------------------------------------------------------

--
-- Table structure for table `useraccesscontrol`
--

CREATE TABLE `useraccesscontrol` (
  `UserID` int(11) NOT NULL,
  `AccessControlID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `useraccesscontrol`
--

INSERT INTO `useraccesscontrol` (`UserID`, `AccessControlID`) VALUES
(1, 1),
(2, 2),
(3, 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accesscontrol`
--
ALTER TABLE `accesscontrol`
  ADD PRIMARY KEY (`AccessControlID`);

--
-- Indexes for table `accesscontrolcamera`
--
ALTER TABLE `accesscontrolcamera`
  ADD PRIMARY KEY (`AccessControlID`,`CameraID`),
  ADD KEY `CameraID` (`CameraID`);

--
-- Indexes for table `alert`
--
ALTER TABLE `alert`
  ADD PRIMARY KEY (`AlertID`);

--
-- Indexes for table `camera`
--
ALTER TABLE `camera`
  ADD PRIMARY KEY (`CameraID`);

--
-- Indexes for table `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`EventID`);

--
-- Indexes for table `eventalert`
--
ALTER TABLE `eventalert`
  ADD PRIMARY KEY (`EventID`,`AlertID`),
  ADD KEY `AlertID` (`AlertID`);

--
-- Indexes for table `log`
--
ALTER TABLE `log`
  ADD PRIMARY KEY (`LogID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `Username` (`Username`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `useraccesscontrol`
--
ALTER TABLE `useraccesscontrol`
  ADD PRIMARY KEY (`UserID`,`AccessControlID`),
  ADD KEY `AccessControlID` (`AccessControlID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accesscontrol`
--
ALTER TABLE `accesscontrol`
  MODIFY `AccessControlID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `alert`
--
ALTER TABLE `alert`
  MODIFY `AlertID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `camera`
--
ALTER TABLE `camera`
  MODIFY `CameraID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `event`
--
ALTER TABLE `event`
  MODIFY `EventID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `log`
--
ALTER TABLE `log`
  MODIFY `LogID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accesscontrolcamera`
--
ALTER TABLE `accesscontrolcamera`
  ADD CONSTRAINT `accesscontrolcamera_ibfk_1` FOREIGN KEY (`AccessControlID`) REFERENCES `accesscontrol` (`AccessControlID`),
  ADD CONSTRAINT `accesscontrolcamera_ibfk_2` FOREIGN KEY (`CameraID`) REFERENCES `camera` (`CameraID`);

--
-- Constraints for table `eventalert`
--
ALTER TABLE `eventalert`
  ADD CONSTRAINT `eventalert_ibfk_1` FOREIGN KEY (`EventID`) REFERENCES `event` (`EventID`),
  ADD CONSTRAINT `eventalert_ibfk_2` FOREIGN KEY (`AlertID`) REFERENCES `alert` (`AlertID`);

--
-- Constraints for table `log`
--
ALTER TABLE `log`
  ADD CONSTRAINT `log_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`);

--
-- Constraints for table `useraccesscontrol`
--
ALTER TABLE `useraccesscontrol`
  ADD CONSTRAINT `useraccesscontrol_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`),
  ADD CONSTRAINT `useraccesscontrol_ibfk_2` FOREIGN KEY (`AccessControlID`) REFERENCES `accesscontrol` (`AccessControlID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
