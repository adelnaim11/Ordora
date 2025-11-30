-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2025 at 09:17 PM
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
-- Database: `ordora`
--

-- --------------------------------------------------------

--
-- Table structure for table `closedorders`
--

CREATE TABLE `closedorders` (
  `OrderID` int(11) NOT NULL,
  `ReportID` int(11) NOT NULL,
  `ItemID` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `Price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `closedorders`
--

INSERT INTO `closedorders` (`OrderID`, `ReportID`, `ItemID`, `Quantity`, `Price`) VALUES
(1, 6, 96, 2, 3.00),
(2, 6, 96, 11, 3.00),
(3, 7, 152, 4, 1.50),
(4, 7, 153, 4, 1.20),
(5, 7, 154, 2, 2.00),
(6, 7, 151, 2, 1.00),
(7, 7, 155, 7, 1.50);

-- --------------------------------------------------------

--
-- Table structure for table `closedsessions`
--

CREATE TABLE `closedsessions` (
  `ReportID` int(11) NOT NULL,
  `TableNumber` int(11) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `ClosedAt` datetime NOT NULL,
  `Subtotal` decimal(10,2) NOT NULL,
  `VAT` decimal(10,2) NOT NULL,
  `Total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `closedsessions`
--

INSERT INTO `closedsessions` (`ReportID`, `TableNumber`, `Username`, `ClosedAt`, `Subtotal`, `VAT`, `Total`) VALUES
(1, 12, 'Mhamad', '2025-11-28 07:12:21', 31.00, 3.41, 34.41),
(2, 0, 'Mhamad', '2025-11-28 07:16:21', 149.50, 16.45, 165.95),
(3, 35, 'Mhamad', '2025-11-28 07:16:25', 26.00, 2.86, 28.86),
(4, 12, 'Mhamad', '2025-11-28 07:17:10', 90.00, 9.90, 99.90),
(5, 2, 'Mhamad', '2025-11-28 07:22:27', 6.00, 0.66, 6.66),
(6, 123, 'Mhamad', '2025-11-28 07:55:11', 39.00, 4.29, 43.29),
(7, 1212, 'Mhamad', '2025-11-28 07:55:32', 27.30, 3.00, 30.30);

-- --------------------------------------------------------

--
-- Table structure for table `itemgroups`
--

CREATE TABLE `itemgroups` (
  `GroupID` int(11) NOT NULL,
  `GroupName` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `itemgroups`
--

INSERT INTO `itemgroups` (`GroupID`, `GroupName`) VALUES
(1, 'Appetizers'),
(535, 'Beverages'),
(10, 'Breakfast'),
(9, 'Desserts'),
(4, 'Main Courses'),
(6, 'Pasta'),
(7, 'Pizza'),
(3, 'Salads'),
(11, 'Snacks'),
(2, 'Soups'),
(12, 'Specials');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `ItemID` int(11) NOT NULL,
  `ItemName` varchar(100) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `ItemIndex` int(11) NOT NULL,
  `GroupID` int(11) DEFAULT NULL,
  `Stock` int(11) DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`ItemID`, `ItemName`, `Price`, `ItemIndex`, `GroupID`, `Stock`) VALUES
(81, 'Coca-Cola Can', 1.50, 101, 535, 50),
(82, 'Pepsi Can', 1.50, 102, 535, 42),
(83, '7UP Can', 1.50, 103, 535, 36),
(84, 'Orange Juice', 2.00, 104, 535, 28),
(85, 'Apple Juice', 2.00, 105, 535, 0),
(86, 'Iced Tea Lemon', 2.50, 106, 535, 22),
(87, 'Iced Tea Peach', 2.50, 107, 535, 20),
(88, 'Mineral Water Small', 1.00, 108, 535, 100),
(89, 'Mineral Water Large', 1.50, 109, 535, 60),
(90, 'Sparkling Water', 2.00, 110, 535, 40),
(91, 'Espresso', 1.50, 111, 535, 25),
(92, 'Cappuccino', 2.50, 112, 535, 24),
(93, 'Latte', 2.75, 113, 535, 19),
(94, 'Hot Chocolate', 3.00, 114, 535, 16),
(95, 'Energy Drink', 3.50, 115, 535, 18),
(96, 'French Fries', 3.00, 201, 1, 45),
(97, 'Cheese Fries', 4.00, 202, 1, 32),
(98, 'Chicken Wings (6 pcs)', 6.50, 203, 1, 20),
(99, 'Spring Rolls (4 pcs)', 4.50, 204, 1, 18),
(100, 'Garlic Bread', 3.00, 205, 1, 27),
(101, 'Mozzarella Sticks', 5.00, 206, 1, 22),
(102, 'Onion Rings', 3.50, 207, 1, 30),
(103, 'Nachos with Cheese', 4.50, 208, 1, 17),
(104, 'Chicken Soup', 4.00, 301, 2, 15),
(105, 'Lentil Soup', 3.50, 302, 2, 20),
(106, 'Vegetable Soup', 3.50, 303, 2, 18),
(107, 'Tomato Soup', 3.50, 304, 2, 15),
(108, 'Mushroom Soup', 4.50, 305, 2, 15),
(109, 'Caesar Salad', 6.00, 401, 3, 20),
(110, 'Greek Salad', 5.50, 402, 3, 18),
(111, 'Chicken Salad', 6.50, 403, 3, 15),
(112, 'Tuna Salad', 6.00, 404, 3, 14),
(113, 'Garden Salad', 4.50, 405, 3, 22),
(114, 'Grilled Chicken', 10.00, 501, 4, 14),
(115, 'Beef Steak', 15.00, 502, 4, 10),
(116, 'Chicken Curry', 8.50, 503, 4, 16),
(117, 'Beef Burger', 7.50, 504, 4, 25),
(118, 'Chicken Burger', 7.00, 505, 4, 28),
(119, 'Fish & Chips', 9.50, 506, 4, 12),
(120, 'Chicken Shawarma Plate', 8.00, 507, 4, 22),
(121, 'Beef Shawarma Plate', 8.50, 508, 4, 18),
(122, 'Grilled Fish', 12.00, 509, 4, 10),
(123, 'BBQ Ribs', 15.50, 510, 4, 9),
(124, 'Spaghetti Bolognese', 8.50, 601, 6, 17),
(125, 'Fettuccine Alfredo', 8.00, 602, 6, 18),
(126, 'Chicken Alfredo', 9.00, 603, 6, 15),
(127, 'Penne Arrabiata', 7.00, 604, 6, 20),
(128, 'Lasagna', 9.50, 605, 6, 12),
(129, 'Mac & Cheese', 7.00, 606, 6, 22),
(130, 'Margherita Pizza', 7.00, 701, 7, 19),
(131, 'Pepperoni Pizza', 8.00, 702, 7, 17),
(132, 'Vegetarian Pizza', 7.50, 703, 7, 18),
(133, 'BBQ Chicken Pizza', 8.50, 704, 7, 14),
(134, 'Four Cheese Pizza', 8.50, 705, 7, 16),
(135, 'Hawaiian Pizza', 8.00, 706, 7, 15),
(136, 'Meat Lovers Pizza', 9.00, 707, 7, 13),
(137, 'Chicken Ranch Pizza', 8.50, 708, 7, 14),
(138, 'Chocolate Cake', 4.00, 801, 9, 20),
(139, 'Cheesecake', 4.50, 802, 9, 18),
(140, 'Brownie', 3.00, 803, 9, 22),
(141, 'Ice Cream Cup', 2.50, 804, 9, 30),
(142, 'Fruit Salad', 3.50, 805, 9, 17),
(143, 'Pudding', 3.00, 806, 9, 24),
(144, 'Waffles', 4.00, 807, 9, 16),
(145, 'Pancakes', 4.00, 901, 10, 20),
(146, 'Omelette', 3.50, 902, 10, 22),
(147, 'Manoushe Zaatar', 2.00, 903, 10, 35),
(148, 'Manoushe Cheese', 2.50, 904, 10, 32),
(149, 'Labneh Plate', 3.00, 905, 10, 18),
(150, 'Foul Plate', 3.00, 906, 10, 20),
(151, 'Chips Bag', 1.00, 1001, 11, 50),
(152, 'Popcorn', 1.50, 1002, 11, 44),
(153, 'Chocolate Bar', 1.20, 1003, 11, 55),
(154, 'Energy Bar', 2.00, 1004, 11, 27),
(155, 'Peanuts', 1.50, 1005, 11, 35),
(156, 'Trail Mix', 2.50, 1006, 11, 19),
(157, 'Daily Special 1', 8.00, 1101, 12, 10),
(158, 'Daily Special 2', 8.50, 1102, 12, 9),
(159, 'Combo Meal A', 10.00, 1103, 12, 12),
(160, 'Combo Meal B', 11.00, 1104, 12, 11),
(161, 'Family Platter', 20.00, 1105, 12, 5),
(162, 'Friday Special 1', 25.00, 1200, 12, -1),
(163, 'Friday Special 2', 30.00, 1201, 12, -1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `OrderID` int(11) NOT NULL,
  `TableNumber` int(11) NOT NULL,
  `ItemId` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL DEFAULT 1,
  `Price` decimal(10,2) NOT NULL,
  `CreatedBy` varchar(50) NOT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`OrderID`, `TableNumber`, `ItemId`, `Quantity`, `Price`, `CreatedBy`, `CreatedAt`) VALUES
(104, 0, 105, 4, 3.50, '', '2025-11-28 05:26:38');

-- --------------------------------------------------------

--
-- Table structure for table `securitylogs`
--

CREATE TABLE `securitylogs` (
  `LogID` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Event` varchar(255) NOT NULL,
  `EventDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `securitylogs`
--

INSERT INTO `securitylogs` (`LogID`, `UserID`, `Username`, `Event`, `EventDate`) VALUES
(1, 11, 'Naim', 'Login attempt failed', '2025-10-29 12:03:21'),
(2, 11, 'Naim', 'Login attempt failed', '2025-10-29 12:03:22'),
(3, 11, 'Naim', 'Login attempt failed', '2025-10-29 12:03:22'),
(4, 11, 'Naim', 'Login attempt failed', '2025-10-29 12:03:23'),
(5, 11, 'Naim', 'Login attempt failed', '2025-10-29 12:03:23'),
(6, 11, 'Naim', 'Login attempt failed', '2025-10-29 12:03:23'),
(7, 11, 'Naim', 'Login attempt failed', '2025-10-29 12:03:24'),
(8, 33, 'Mhamad', 'Login attempt failed', '2025-11-25 20:07:49'),
(9, 33, 'Mhamad', 'Login attempt failed', '2025-11-28 03:22:06'),
(10, 55, 'Admin', 'Login attempt failed', '2025-11-28 05:35:09'),
(11, 55, 'Admin', 'Login attempt failed', '2025-11-28 06:26:51'),
(12, 55, 'Admin', 'Login attempt failed', '2025-11-28 07:23:37'),
(13, 55, 'Admin', 'Login attempt failed', '2025-11-28 07:23:43');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `TableNumber` int(11) NOT NULL,
  `Username` varchar(100) DEFAULT NULL,
  `Status` enum('Open','Closed') DEFAULT 'Open',
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `ID` int(11) NOT NULL,
  `SettingName` varchar(100) NOT NULL,
  `IsBoolean` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`ID`, `SettingName`, `IsBoolean`) VALUES
(1, 'SecurityLogs', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tables`
--

CREATE TABLE `tables` (
  `TableID` int(11) NOT NULL,
  `TableNumber` int(50) NOT NULL,
  `OpenedBy` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `Id` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Role` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`Id`, `Username`, `Password`, `Role`) VALUES
(11, 'Naim', '1111', 'Server'),
(22, 'Atwi', '2222', 'Cafeteria'),
(33, 'Mhamad', '3333', 'Cashier'),
(44, 'Rami', '4444', 'Cheif'),
(55, 'Admin', '5555', 'Management');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `closedorders`
--
ALTER TABLE `closedorders`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `ReportID` (`ReportID`),
  ADD KEY `ItemID` (`ItemID`);

--
-- Indexes for table `closedsessions`
--
ALTER TABLE `closedsessions`
  ADD PRIMARY KEY (`ReportID`);

--
-- Indexes for table `itemgroups`
--
ALTER TABLE `itemgroups`
  ADD PRIMARY KEY (`GroupID`),
  ADD UNIQUE KEY `GroupName` (`GroupName`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`ItemID`),
  ADD KEY `GroupID` (`GroupID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `ItemId` (`ItemId`);

--
-- Indexes for table `securitylogs`
--
ALTER TABLE `securitylogs`
  ADD PRIMARY KEY (`LogID`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`TableNumber`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tables`
--
ALTER TABLE `tables`
  ADD PRIMARY KEY (`TableID`),
  ADD UNIQUE KEY `TableNumber` (`TableNumber`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Username` (`Username`),
  ADD KEY `Role` (`Role`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `closedorders`
--
ALTER TABLE `closedorders`
  MODIFY `OrderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `closedsessions`
--
ALTER TABLE `closedsessions`
  MODIFY `ReportID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `itemgroups`
--
ALTER TABLE `itemgroups`
  MODIFY `GroupID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=536;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `ItemID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=164;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `OrderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `securitylogs`
--
ALTER TABLE `securitylogs`
  MODIFY `LogID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tables`
--
ALTER TABLE `tables`
  MODIFY `TableID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `closedorders`
--
ALTER TABLE `closedorders`
  ADD CONSTRAINT `closedorders_ibfk_1` FOREIGN KEY (`ReportID`) REFERENCES `closedsessions` (`ReportID`),
  ADD CONSTRAINT `closedorders_ibfk_2` FOREIGN KEY (`ItemID`) REFERENCES `items` (`ItemID`);

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_ibfk_1` FOREIGN KEY (`GroupID`) REFERENCES `itemgroups` (`GroupID`) ON DELETE SET NULL;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`ItemId`) REFERENCES `items` (`ItemID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
