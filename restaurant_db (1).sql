-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 06, 2026 at 03:28 AM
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
-- Database: `restaurant_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `Id` int(11) NOT NULL,
  `Name` varchar(30) NOT NULL,
  `IsActive` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`Id`, `Name`, `IsActive`) VALUES
(1, 'Appetizers', 1),
(2, 'Burgers', 1),
(3, 'Pizzas', 1),
(4, 'Pasta', 1),
(5, 'Salads', 1),
(6, 'Main Course', 1),
(7, 'Sandwiches', 1),
(8, 'Breakfast', 1),
(9, 'Desserts', 1),
(10, 'Beverages', 1);

-- --------------------------------------------------------

--
-- Table structure for table `coffeelogs`
--

CREATE TABLE `coffeelogs` (
  `Id` int(11) NOT NULL,
  `MachineId` varchar(50) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `Id` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Unit` varchar(20) DEFAULT NULL,
  `CurrentStock` decimal(10,2) DEFAULT NULL,
  `MinStock` decimal(10,2) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`Id`, `Name`, `Unit`, `CurrentStock`, `MinStock`, `CreatedAt`) VALUES
(1, 'Milk', 'ml', 5000.00, 500.00, '2026-04-03 22:57:26'),
(2, 'Coffee Powder', 'gm', 2000.00, 200.00, '2026-04-03 22:57:26');

-- --------------------------------------------------------

--
-- Table structure for table `inventorytransactions`
--

CREATE TABLE `inventorytransactions` (
  `Id` int(11) NOT NULL,
  `InventoryId` int(11) DEFAULT NULL,
  `Quantity` decimal(10,2) DEFAULT NULL,
  `Type` varchar(50) DEFAULT NULL,
  `Reference` varchar(100) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orderitems`
--

CREATE TABLE `orderitems` (
  `Id` int(11) NOT NULL,
  `OrderId` int(11) DEFAULT NULL,
  `ProductId` int(11) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderitems`
--

INSERT INTO `orderitems` (`Id`, `OrderId`, `ProductId`, `Quantity`, `Price`) VALUES
(1, 1, 1, 1, 120.00);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `Id` int(11) NOT NULL,
  `TokenNo` int(11) DEFAULT NULL,
  `OrderType` varchar(50) DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  `TotalAmount` decimal(10,2) DEFAULT NULL,
  `CreatedBy` int(11) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`Id`, `TokenNo`, `OrderType`, `Status`, `TotalAmount`, `CreatedBy`, `CreatedAt`) VALUES
(1, 1, NULL, 'Pending', 120.00, NULL, '2026-04-04 00:35:06');

-- --------------------------------------------------------

--
-- Table structure for table `printlogs`
--

CREATE TABLE `printlogs` (
  `Id` int(11) NOT NULL,
  `OrderId` int(11) DEFAULT NULL,
  `PrintedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productrecipes`
--

CREATE TABLE `productrecipes` (
  `Id` int(11) NOT NULL,
  `ProductId` int(11) DEFAULT NULL,
  `InventoryId` int(11) DEFAULT NULL,
  `QuantityRequired` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `Id` int(11) NOT NULL,
  `Name` varchar(20) NOT NULL,
  `CategoryId` int(11) DEFAULT NULL,
  `Price` decimal(10,2) NOT NULL,
  `ImagePath` varchar(255) DEFAULT NULL,
  `IsActive` tinyint(1) DEFAULT 1,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`Id`, `Name`, `CategoryId`, `Price`, `ImagePath`, `IsActive`, `CreatedAt`) VALUES
(1, 'Coffee', 1, 12.00, '/images/coffee.png', 1, '2026-04-03 22:57:26'),
(3, 'Mozzarella Sticks', 1, 7.99, NULL, 1, '2026-04-06 05:21:18'),
(4, 'Mozzarella Sticks', 1, 7.99, NULL, 1, '2026-04-06 05:51:49'),
(5, 'Bruschetta', 1, 8.50, NULL, 1, '2026-04-06 05:51:49'),
(6, 'Chicken Wings', 1, 12.99, NULL, 1, '2026-04-06 05:51:49'),
(7, 'Spring Rolls', 1, 6.50, NULL, 1, '2026-04-06 05:51:49'),
(8, 'Stuffed Mushrooms', 1, 9.00, NULL, 1, '2026-04-06 05:51:49'),
(9, 'Calamari', 1, 13.50, NULL, 1, '2026-04-06 05:51:49'),
(10, 'Nachos', 1, 10.99, NULL, 1, '2026-04-06 05:51:49'),
(11, 'Garlic Bread', 1, 4.50, NULL, 1, '2026-04-06 05:51:49'),
(12, 'Potato Skins', 1, 8.99, NULL, 1, '2026-04-06 05:51:49'),
(13, 'Shrimp Cocktail', 1, 14.00, NULL, 1, '2026-04-06 05:51:49'),
(14, 'Classic Cheeseburger', 2, 11.99, NULL, 1, '2026-04-06 05:51:49'),
(15, 'Bacon BBQ Burger', 2, 13.50, NULL, 1, '2026-04-06 05:51:49'),
(16, 'Mushroom Swiss', 2, 12.99, NULL, 1, '2026-04-06 05:51:49'),
(17, 'Veggie Burger', 2, 10.50, NULL, 1, '2026-04-06 05:51:49'),
(18, 'Spicy Jalapeño Burge', 2, 12.50, NULL, 1, '2026-04-06 05:51:49'),
(19, 'Double Deluxe', 2, 15.99, NULL, 1, '2026-04-06 05:51:49'),
(20, 'Blue Cheese Burger', 2, 13.99, NULL, 1, '2026-04-06 05:51:49'),
(21, 'Teriyaki Burger', 2, 12.00, NULL, 1, '2026-04-06 05:51:49'),
(22, 'Breakfast Burger', 2, 14.50, NULL, 1, '2026-04-06 05:51:49'),
(23, 'Avocado Turkey Burge', 2, 13.00, NULL, 1, '2026-04-06 05:51:49'),
(24, 'Margherita', 3, 12.00, NULL, 1, '2026-04-06 05:51:49'),
(25, 'Pepperoni', 3, 14.50, NULL, 1, '2026-04-06 05:51:49'),
(26, 'BBQ Chicken', 3, 15.99, NULL, 1, '2026-04-06 05:51:49'),
(27, 'Hawaiian', 3, 13.50, NULL, 1, '2026-04-06 05:51:49'),
(28, 'Veggie Supreme', 3, 14.00, NULL, 1, '2026-04-06 05:51:49'),
(29, 'Meat Lovers', 3, 16.99, NULL, 1, '2026-04-06 05:51:49'),
(30, 'White Garlic', 3, 13.00, NULL, 1, '2026-04-06 05:51:49'),
(31, 'Buffalo Chicken', 3, 15.50, NULL, 1, '2026-04-06 05:51:49'),
(32, 'Pesto Veggie', 3, 14.50, NULL, 1, '2026-04-06 05:51:49'),
(33, 'Four Cheese', 3, 13.99, NULL, 1, '2026-04-06 05:51:49'),
(34, 'Spaghetti Bolognese', 4, 14.99, NULL, 1, '2026-04-06 05:51:49'),
(35, 'Fettuccine Alfredo', 4, 13.50, NULL, 1, '2026-04-06 05:51:49'),
(36, 'Penne Alla Vodka', 4, 15.00, NULL, 1, '2026-04-06 05:51:49'),
(37, 'Lasagna', 4, 16.50, NULL, 1, '2026-04-06 05:51:49'),
(38, 'Shrimp Scampi', 4, 18.99, NULL, 1, '2026-04-06 05:51:49'),
(39, 'Carbonara', 4, 15.50, NULL, 1, '2026-04-06 05:51:49'),
(40, 'Pesto Fusilli', 4, 14.00, NULL, 1, '2026-04-06 05:51:49'),
(41, 'Lobster Ravioli', 4, 22.99, NULL, 1, '2026-04-06 05:51:49'),
(42, 'Baked Ziti', 4, 13.99, NULL, 1, '2026-04-06 05:51:49'),
(43, 'Gnocchi Sorrentina', 4, 14.50, NULL, 1, '2026-04-06 05:51:49'),
(44, 'Caesar Salad', 5, 9.99, NULL, 1, '2026-04-06 05:51:49'),
(45, 'Greek Salad', 5, 10.50, NULL, 1, '2026-04-06 05:51:49'),
(46, 'Garden Salad', 5, 8.99, NULL, 1, '2026-04-06 05:51:49'),
(47, 'Cobb Salad', 5, 12.50, NULL, 1, '2026-04-06 05:51:49'),
(48, 'Spinach Berry Salad', 5, 11.00, NULL, 1, '2026-04-06 05:51:49'),
(49, 'Southwest Salad', 5, 11.50, NULL, 1, '2026-04-06 05:51:49'),
(50, 'Wedge Salad', 5, 9.50, NULL, 1, '2026-04-06 05:51:49'),
(51, 'Quinoa Power Bowl', 5, 13.00, NULL, 1, '2026-04-06 05:51:49'),
(52, 'Caprese Salad', 5, 10.99, NULL, 1, '2026-04-06 05:51:49'),
(53, 'Asian Crunch Salad', 5, 11.99, NULL, 1, '2026-04-06 05:51:49'),
(54, 'Grilled Salmon', 6, 24.00, NULL, 1, '2026-04-06 05:51:49'),
(55, 'Ribeye Steak', 6, 32.00, NULL, 1, '2026-04-06 05:51:49'),
(56, 'Chicken Parmesan', 6, 18.50, NULL, 1, '2026-04-06 05:51:49'),
(57, 'Fish & Chips', 6, 16.99, NULL, 1, '2026-04-06 05:51:49'),
(58, 'Lamb Chops', 6, 28.50, NULL, 1, '2026-04-06 05:51:49'),
(59, 'Roast Beef', 6, 21.00, NULL, 1, '2026-04-06 05:51:49'),
(60, 'Pan-Seared Scallops', 6, 26.99, NULL, 1, '2026-04-06 05:51:49'),
(61, 'Turkey Dinner', 6, 19.50, NULL, 1, '2026-04-06 05:51:49'),
(62, 'BBQ Ribs', 6, 23.00, NULL, 1, '2026-04-06 05:51:49'),
(63, 'Eggplant Parmesan', 6, 17.50, NULL, 1, '2026-04-06 05:51:49'),
(64, 'Club Sandwich', 7, 11.50, NULL, 1, '2026-04-06 05:51:49'),
(65, 'Philly Cheesesteak', 7, 13.99, NULL, 1, '2026-04-06 05:51:49'),
(66, 'BLT', 7, 9.50, NULL, 1, '2026-04-06 05:51:49'),
(67, 'Reuben', 7, 12.50, NULL, 1, '2026-04-06 05:51:49'),
(68, 'Grilled Cheese', 7, 7.99, NULL, 1, '2026-04-06 05:51:49'),
(69, 'Chicken Salad Wrap', 7, 10.50, NULL, 1, '2026-04-06 05:51:49'),
(70, 'French Dip', 7, 12.99, NULL, 1, '2026-04-06 05:51:49'),
(71, 'Meatball Sub', 7, 11.00, NULL, 1, '2026-04-06 05:51:49'),
(72, 'Cuban Sandwich', 7, 12.00, NULL, 1, '2026-04-06 05:51:49'),
(73, 'Caprese Panini', 7, 10.99, NULL, 1, '2026-04-06 05:51:49'),
(74, 'Pancakes', 8, 8.99, NULL, 1, '2026-04-06 05:51:49'),
(75, 'French Toast', 8, 9.50, NULL, 1, '2026-04-06 05:51:49'),
(76, 'Eggs Benedict', 8, 12.99, NULL, 1, '2026-04-06 05:51:49'),
(77, 'Belgian Waffles', 8, 10.00, NULL, 1, '2026-04-06 05:51:49'),
(78, 'Omelet', 8, 11.50, NULL, 1, '2026-04-06 05:51:49'),
(79, 'Breakfast Burrito', 8, 10.99, NULL, 1, '2026-04-06 05:51:49'),
(80, 'Avocado Toast', 8, 12.00, NULL, 1, '2026-04-06 05:51:49'),
(81, 'Biscuits & Gravy', 8, 9.00, NULL, 1, '2026-04-06 05:51:49'),
(82, 'Steak & Eggs', 8, 16.50, NULL, 1, '2026-04-06 05:51:49'),
(83, 'Corned Beef Hash', 8, 11.99, NULL, 1, '2026-04-06 05:51:49'),
(84, 'NY Cheesecake', 9, 7.50, NULL, 1, '2026-04-06 05:51:49'),
(85, 'Chocolate Lava Cake', 9, 8.50, NULL, 1, '2026-04-06 05:51:49'),
(86, 'Tiramisu', 9, 7.99, NULL, 1, '2026-04-06 05:51:49'),
(87, 'Apple Pie', 9, 6.50, NULL, 1, '2026-04-06 05:51:49'),
(88, 'Brownie Sundae', 9, 7.00, NULL, 1, '2026-04-06 05:51:49'),
(89, 'Crème Brûlée', 9, 9.00, NULL, 1, '2026-04-06 05:51:49'),
(90, 'Red Velvet Cake', 9, 7.50, NULL, 1, '2026-04-06 05:51:49'),
(91, 'Cannoli', 9, 6.00, NULL, 1, '2026-04-06 05:51:49'),
(92, 'Lemon Tart', 9, 6.99, NULL, 1, '2026-04-06 05:51:49'),
(93, 'Sorbet Trio', 9, 5.99, NULL, 1, '2026-04-06 05:51:49'),
(94, 'Fresh Lemonade', 10, 3.50, NULL, 1, '2026-04-06 05:51:49'),
(95, 'Iced Tea', 10, 2.99, NULL, 1, '2026-04-06 05:51:49'),
(96, 'Espresso', 10, 3.00, NULL, 1, '2026-04-06 05:51:49'),
(97, 'Cappuccino', 10, 4.50, NULL, 1, '2026-04-06 05:51:49'),
(98, 'Milkshake', 10, 5.50, NULL, 1, '2026-04-06 05:51:49'),
(99, 'Fruit Smoothie', 10, 6.00, NULL, 1, '2026-04-06 05:51:49'),
(100, 'Sparkling Water', 10, 3.00, NULL, 1, '2026-04-06 05:51:49'),
(101, 'Ginger Beer', 10, 4.00, NULL, 1, '2026-04-06 05:51:49'),
(102, 'Hot Chocolate', 10, 3.50, NULL, 1, '2026-04-06 05:51:49'),
(103, 'Root Beer Float', 10, 4.99, NULL, 1, '2026-04-06 05:51:49');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `Id` int(11) NOT NULL,
  `KeyName` varchar(100) DEFAULT NULL,
  `Value` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `Id` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `Role` varchar(50) NOT NULL,
  `IsActive` tinyint(1) DEFAULT 1,
  `CreatedAt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`Id`, `Name`, `Username`, `PasswordHash`, `Role`, `IsActive`, `CreatedAt`) VALUES
(1, 'Admin', 'admin', '123456', 'Admin', 1, '2026-04-03 22:57:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `coffeelogs`
--
ALTER TABLE `coffeelogs`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `inventorytransactions`
--
ALTER TABLE `inventorytransactions`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `InventoryId` (`InventoryId`);

--
-- Indexes for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `OrderId` (`OrderId`),
  ADD KEY `ProductId` (`ProductId`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `TokenNo` (`TokenNo`),
  ADD KEY `CreatedBy` (`CreatedBy`);

--
-- Indexes for table `printlogs`
--
ALTER TABLE `printlogs`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `OrderId` (`OrderId`);

--
-- Indexes for table `productrecipes`
--
ALTER TABLE `productrecipes`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `ProductId` (`ProductId`),
  ADD KEY `InventoryId` (`InventoryId`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `CategoryId` (`CategoryId`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Username` (`Username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `coffeelogs`
--
ALTER TABLE `coffeelogs`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `inventorytransactions`
--
ALTER TABLE `inventorytransactions`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orderitems`
--
ALTER TABLE `orderitems`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `printlogs`
--
ALTER TABLE `printlogs`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `productrecipes`
--
ALTER TABLE `productrecipes`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `inventorytransactions`
--
ALTER TABLE `inventorytransactions`
  ADD CONSTRAINT `inventorytransactions_ibfk_1` FOREIGN KEY (`InventoryId`) REFERENCES `inventory` (`Id`);

--
-- Constraints for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD CONSTRAINT `orderitems_ibfk_1` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orderitems_ibfk_2` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`CreatedBy`) REFERENCES `users` (`Id`);

--
-- Constraints for table `printlogs`
--
ALTER TABLE `printlogs`
  ADD CONSTRAINT `printlogs_ibfk_1` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`);

--
-- Constraints for table `productrecipes`
--
ALTER TABLE `productrecipes`
  ADD CONSTRAINT `productrecipes_ibfk_1` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `productrecipes_ibfk_2` FOREIGN KEY (`InventoryId`) REFERENCES `inventory` (`Id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`CategoryId`) REFERENCES `categories` (`Id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
