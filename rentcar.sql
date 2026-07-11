-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 05, 2024 at 12:15 AM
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
-- Database: `rentcar`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(0, 'adis', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `car`
--

CREATE TABLE `car` (
  `id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `price` double NOT NULL,
  `status` varchar(100) NOT NULL,
  `image` varchar(500) NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `car`
--

INSERT INTO `car` (`id`, `car_id`, `brand`, `model`, `price`, `status`, `image`, `date`) VALUES
(2, 2, 'Porsche', '911 gt3 rs', 1000, 'Not Available', 'C:\\\\Users\\\\Admin\\\\Downloads\\\\image-608x620.jpg', '2024-06-04'),
(3, 3, 'Audi', 'Q5', 50, 'Available', 'C:\\\\Users\\\\Admin\\\\Desktop\\\\javafxRent\\\\Car photos\\\\Audi Q5.png', '2024-06-04'),
(4, 1, 'Audi', 'A8', 20, 'Available', 'C:\\\\Users\\\\Admin\\\\Desktop\\\\javafxRent\\\\Car photos\\\\Audi A8.png', '2024-06-04'),
(5, 4, 'BMW', 'X5', 24, 'Not Available', 'C:\\\\Users\\\\Admin\\\\Desktop\\\\javafxRent\\\\Car photos\\\\BMW X5.png', '2024-06-04'),
(6, 5, 'Ford', 'Fiesta', 20, 'Available', 'C:\\\\Users\\\\Admin\\\\Desktop\\\\javafxRent\\\\Car photos\\\\Ford Fiesta.png', '2024-06-04'),
(7, 6, 'Mercedes-Benz', 'B', 30, 'Available', 'C:\\\\Users\\\\Admin\\\\Desktop\\\\javafxRent\\\\Car photos\\\\Mercedes-Benz B-class.png', '2024-06-04'),
(13, 7, 'Porsche', 'Cayenne', 50, 'Available', 'C:\\\\Users\\\\Admin\\\\Desktop\\\\javafxRent\\\\Car photos\\\\Porsche Cayenne.png', '2024-06-04'),
(15, 9, 'Range Rover', 'Velar', 40, 'Available', 'C:\\\\Users\\\\Admin\\\\Desktop\\\\javafxRent\\\\Car photos\\\\Range Rover Velar.png', '2024-06-04'),
(16, 10, 'Volkswagen ', 'Golf 6', 20, 'Not Available', 'C:\\\\Users\\\\Admin\\\\Desktop\\\\javafxRent\\\\Car photos\\\\Volkswagen Golf 6.png', '2024-06-04');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `firstName` varchar(100) NOT NULL,
  `lastName` varchar(100) NOT NULL,
  `gender` varchar(100) NOT NULL,
  `car_id` int(11) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `total` double NOT NULL,
  `date_rented` date DEFAULT NULL,
  `date_return` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`id`, `customer_id`, `firstName`, `lastName`, `gender`, `car_id`, `brand`, `model`, `total`, `date_rented`, `date_return`) VALUES
(1, 0, 'Demo', 'Customer', 'Male', 1, 'Audi', 'A4', 210, '2024-06-04', '2024-06-11'),
(2, 2, 'Demo', 'Customer 2', 'Male', 1, 'Audi', 'A4', 60, '2024-06-04', '2024-06-06'),
(3, 3, 'Demo', 'Customer 3', 'Male', 1, 'Audi', 'A4', 90, '2024-06-04', '2024-06-07'),
(4, 4, 'Demo', 'Customer 4', 'Male', 1, 'Audi', 'A4', 30, '2024-06-04', '2024-06-13'),
(5, 5, 'Demo', 'Customer 5', 'Male', 1, 'Audi', 'A4', 30, '2024-06-04', '2024-06-05'),
(6, 6, 'Demo', 'Customer 6', 'Male', 1, 'Audi', 'A8', 180, '2024-06-04', '2024-06-13'),
(7, 7, 'Demo', 'Customer 7', 'Male', 3, 'Audi', 'Q5', 450, '2024-06-05', '2024-06-14'),
(8, 8, 'Demo', 'Customer 8', 'Male', 2, 'Porsche', '911 gt3 rs', 6000, '2024-06-04', '2024-06-10'),
(9, 9, 'Demo', 'Customer 9', 'Female', 7, 'Mercedes-Benz', 'E', 480, '2024-06-06', '2024-06-18'),
(10, 10, 'Demo', 'Customer 10', 'Male', 10, 'Volkswagen ', 'Golf 6', 40, '2024-06-04', '2024-06-06'),
(11, 11, 'Demo', 'Customer 11', 'Male', 4, 'BMW', 'X5', 480, '2024-06-10', '2024-06-30'),
(12, 12, 'Demo', 'Customer 12', 'Others', 2, 'Porsche', '911 gt3 rs', 2000, '2024-06-08', '2024-06-10'),
(13, 13, 'Demo', 'Customer 13', 'Female', 2, 'Porsche', '911 gt3 rs', 7000, '2024-06-12', '2024-06-19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `car`
--
ALTER TABLE `car`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `car`
--
ALTER TABLE `car`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
