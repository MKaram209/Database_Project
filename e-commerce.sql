-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 24, 2025 at 12:44 PM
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
-- Database: `e-commerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `belongs_to`
--

CREATE TABLE `belongs_to` (
  `BC_ID` int(11) NOT NULL,
  `BP_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `belongs_to`
--

INSERT INTO `belongs_to` (`BC_ID`, `BP_ID`) VALUES
(3, 424),
(1, 2641),
(2, 2426);

-- --------------------------------------------------------

--
-- Table structure for table `catergory`
--

CREATE TABLE `catergory` (
  `Category_ID` int(11) NOT NULL,
  `Creation_Date` date NOT NULL,
  `Category_Name` text NOT NULL,
  `Description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `catergory`
--

INSERT INTO `catergory` (`Category_ID`, `Creation_Date`, `Category_Name`, `Description`) VALUES
(1, '2025-12-03', 'Plants', 'Grass Products For Bad Breath'),
(2, '2025-12-03', 'Shampoo', 'Head wash'),
(3, '2025-12-25', 'Glasses', 'Eye wear');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `Customer_ID` int(11) NOT NULL,
  `Name` text NOT NULL,
  `Email` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`Customer_ID`, `Name`, `Email`) VALUES
(10049, 'john', 'john2054@gmail.com'),
(54545, 'Fady', 'Fadyronaldo@hotmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `customer_address`
--

CREATE TABLE `customer_address` (
  `CA_ID` int(11) NOT NULL,
  `C_Address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_address`
--

INSERT INTO `customer_address` (`CA_ID`, `C_Address`) VALUES
(54545, '54 Hadi Street');

-- --------------------------------------------------------

--
-- Table structure for table `customer_phone`
--

CREATE TABLE `customer_phone` (
  `CP_ID` int(11) NOT NULL,
  `C_Phone` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_phone`
--

INSERT INTO `customer_phone` (`CP_ID`, `C_Phone`) VALUES
(54545, 1002576163);

-- --------------------------------------------------------

--
-- Table structure for table `order`
--

CREATE TABLE `order` (
  `Order_ID` int(11) NOT NULL,
  `Status` text NOT NULL,
  `Order_Date` date NOT NULL,
  `Total Amount` int(11) NOT NULL,
  `O_CID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order`
--

INSERT INTO `order` (`Order_ID`, `Status`, `Order_Date`, `Total Amount`, `O_CID`) VALUES
(110, 'Pending', '2025-12-05', 6500, 54545);

-- --------------------------------------------------------

--
-- Table structure for table `order_item`
--

CREATE TABLE `order_item` (
  `IO_ID` int(11) NOT NULL,
  `Order_itemID` int(11) NOT NULL,
  `Purshace_Price` float NOT NULL,
  `Quantity` int(11) NOT NULL,
  `OIP_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_item`
--

INSERT INTO `order_item` (`IO_ID`, `Order_itemID`, `Purshace_Price`, `Quantity`, `OIP_ID`) VALUES
(110, 100, 800, 1, 424);

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `Payment_ID` int(11) NOT NULL,
  `PO_ID` int(11) NOT NULL,
  `Payment_Date` date NOT NULL,
  `Method` enum('Visa','Cash') NOT NULL,
  `Amount` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`Payment_ID`, `PO_ID`, `Payment_Date`, `Method`, `Amount`) VALUES
(251, 110, '2025-12-09', 'Visa', 1200);

-- --------------------------------------------------------

--
-- Table structure for table `places`
--

CREATE TABLE `places` (
  `PS_ID` int(11) NOT NULL,
  `PP_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `places`
--

INSERT INTO `places` (`PS_ID`, `PP_ID`) VALUES
(231000424, 424),
(231002426, 2426),
(231002641, 2641);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `Product_ID` int(11) NOT NULL,
  `Product_Name` text NOT NULL,
  `Quantity` int(11) NOT NULL,
  `Description` text NOT NULL,
  `Price` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`Product_ID`, `Product_Name`, `Quantity`, `Description`, `Price`) VALUES
(424, 'AliScenes', 5, 'Top Notch Glasses Branch', 500),
(2426, 'Glamalicious', 1, 'Top Notch Head Wear', 1000),
(2641, 'Marwanuana\r\n', 5, 'Top Notch Grass Product', 750);

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `Review_ID` int(11) NOT NULL,
  `Review_Date` date NOT NULL,
  `Rating` int(1) NOT NULL,
  `Comment` text NOT NULL,
  `RP_ID` int(11) NOT NULL,
  `RC_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `review`
--

INSERT INTO `review` (`Review_ID`, `Review_Date`, `Rating`, `Comment`, `RP_ID`, `RC_ID`) VALUES
(500, '2025-12-31', 2, 'Very bad experience!!!!', 424, 54545);

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `Supplier_ID` int(11) NOT NULL,
  `Supplier_Name` text NOT NULL,
  `Email` text NOT NULL,
  `Phone_Number` int(10) NOT NULL,
  `Address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`Supplier_ID`, `Supplier_Name`, `Email`, `Phone_Number`, `Address`) VALUES
(231000424, 'Ali', 'AliAhmed@gmail.com', 1001019568, 'GizaStreets'),
(231002426, 'Gamal', 'GimmyTagata@hotmail.com', 1111195682, 'AzhaStreet - Saudi'),
(231002641, 'Marwan', 'MK@hotmail.com', 1002612312, '45 PyramidStreet');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `belongs_to`
--
ALTER TABLE `belongs_to`
  ADD KEY `fk_belongs_category` (`BC_ID`),
  ADD KEY `fk_belongs_product` (`BP_ID`);

--
-- Indexes for table `catergory`
--
ALTER TABLE `catergory`
  ADD PRIMARY KEY (`Category_ID`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`Customer_ID`);

--
-- Indexes for table `customer_address`
--
ALTER TABLE `customer_address`
  ADD KEY `fk_CustomerAddress_Customer` (`CA_ID`);

--
-- Indexes for table `customer_phone`
--
ALTER TABLE `customer_phone`
  ADD KEY `fk_CustomerPhone_Customer` (`CP_ID`);

--
-- Indexes for table `order`
--
ALTER TABLE `order`
  ADD PRIMARY KEY (`Order_ID`),
  ADD KEY `fk_order_custom` (`O_CID`);

--
-- Indexes for table `order_item`
--
ALTER TABLE `order_item`
  ADD PRIMARY KEY (`Order_itemID`),
  ADD KEY `fk_OrderItem_Order` (`IO_ID`),
  ADD KEY `fk_OrderItem_Product` (`OIP_ID`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`Payment_ID`),
  ADD KEY `fk_Product_Order` (`PO_ID`);

--
-- Indexes for table `places`
--
ALTER TABLE `places`
  ADD KEY `fk_places_supplier` (`PS_ID`),
  ADD KEY `fk_places_product` (`PP_ID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`Product_ID`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`Review_ID`),
  ADD KEY `fk_review_customer` (`RC_ID`),
  ADD KEY `fk_review_product` (`RP_ID`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`Supplier_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `belongs_to`
--
ALTER TABLE `belongs_to`
  ADD CONSTRAINT `fk_belongs_category` FOREIGN KEY (`BC_ID`) REFERENCES `catergory` (`Category_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_belongs_product` FOREIGN KEY (`BP_ID`) REFERENCES `product` (`Product_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `customer_address`
--
ALTER TABLE `customer_address`
  ADD CONSTRAINT `fk_CustomerAddress_Customer` FOREIGN KEY (`CA_ID`) REFERENCES `customer` (`Customer_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `customer_phone`
--
ALTER TABLE `customer_phone`
  ADD CONSTRAINT `fk_CustomerPhone_Customer` FOREIGN KEY (`CP_ID`) REFERENCES `customer` (`Customer_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order`
--
ALTER TABLE `order`
  ADD CONSTRAINT `fk_order_custom` FOREIGN KEY (`O_CID`) REFERENCES `customer` (`Customer_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_item`
--
ALTER TABLE `order_item`
  ADD CONSTRAINT `fk_OrderItem_Order` FOREIGN KEY (`IO_ID`) REFERENCES `order` (`Order_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_OrderItem_Product` FOREIGN KEY (`OIP_ID`) REFERENCES `product` (`Product_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `fk_Product_Order` FOREIGN KEY (`PO_ID`) REFERENCES `order` (`Order_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `places`
--
ALTER TABLE `places`
  ADD CONSTRAINT `fk_places_product` FOREIGN KEY (`PP_ID`) REFERENCES `product` (`Product_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_places_supplier` FOREIGN KEY (`PS_ID`) REFERENCES `supplier` (`Supplier_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `fk_review_customer` FOREIGN KEY (`RC_ID`) REFERENCES `customer` (`Customer_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_review_product` FOREIGN KEY (`RP_ID`) REFERENCES `product` (`Product_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
