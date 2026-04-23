-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 19, 2025 at 01:59 PM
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
-- Database: `birth_certificates`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `email`, `password`) VALUES
(1, 'admin1', 'admin1@example.com', 'password1'),
(2, 'admin1', 'admin2@example.com', 'password2'),
(3, 'admin1', 'admin3@example.com', 'password3');

-- --------------------------------------------------------

--
-- Table structure for table `a_certificates`
--

CREATE TABLE `a_certificates` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `date_of_birth` date NOT NULL,
  `time_of_birth` time NOT NULL,
  `gender` varchar(255) NOT NULL,
  `pp_image` varchar(255) NOT NULL,
  `document_image` varchar(255) NOT NULL,
  `father_name` varchar(255) NOT NULL,
  `citizenship_image` varchar(255) NOT NULL,
  `mother_name` varchar(255) NOT NULL,
  `grandfather_name` varchar(255) NOT NULL,
  `p_city` varchar(255) NOT NULL,
  `p_ward` varchar(255) NOT NULL,
  `p_district` varchar(255) NOT NULL,
  `p_municipality` varchar(255) NOT NULL,
  `p_province` varchar(255) NOT NULL,
  `t_city` varchar(255) NOT NULL,
  `t_ward` varchar(255) NOT NULL,
  `t_district` varchar(255) NOT NULL,
  `t_municipality` varchar(255) NOT NULL,
  `t_province` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL,
  `citizenship_no` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `a_certificates`
--

INSERT INTO `a_certificates` (`id`, `full_name`, `date_of_birth`, `time_of_birth`, `gender`, `pp_image`, `document_image`, `father_name`, `citizenship_image`, `mother_name`, `grandfather_name`, `p_city`, `p_ward`, `p_district`, `p_municipality`, `p_province`, `t_city`, `t_ward`, `t_district`, `t_municipality`, `t_province`, `user_id`, `citizenship_no`) VALUES
(1, 'Sabin Shrsetha', '2022-06-04', '21:21:00', 'Male', '20201019_220527.jpg', 'Screenshot 2023-05-09 171138.png', 'Sharad Shrestha', 'front.jpg', 'Sushila Shrestha', 'Raju Shrestha', 'Kathmandu', '23', 'Kathmandu', 'Kathmandu Metro City', 'Province3', 'Kathmandu', '23', 'Kathmandu', 'Kathmandu Metro City', 'Province3', 2, '27-01-76-04563');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `message` text NOT NULL,
  `sub_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(100) NOT NULL,
  `username` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `phone`, `password`) VALUES
(2, 'user1', 'user1@example.com', '9849528743', '49529f65f9e604438b0eb16f2ea1d8a9e5ed11c9');

-- --------------------------------------------------------

--
-- Table structure for table `u_certificates`
--

CREATE TABLE `u_certificates` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `date_of_birth` date NOT NULL,
  `time_of_birth` time NOT NULL,
  `gender` varchar(255) NOT NULL,
  `pp_image` varchar(255) NOT NULL,
  `document_image` varchar(255) NOT NULL,
  `father_name` varchar(255) NOT NULL,
  `citizenship_image` varchar(255) NOT NULL,
  `mother_name` varchar(255) NOT NULL,
  `grandfather_name` varchar(255) NOT NULL,
  `p_city` varchar(255) NOT NULL,
  `p_ward` varchar(255) NOT NULL,
  `p_district` varchar(255) NOT NULL,
  `p_municipality` varchar(255) NOT NULL,
  `p_province` varchar(255) NOT NULL,
  `t_city` varchar(255) NOT NULL,
  `t_ward` varchar(255) NOT NULL,
  `t_district` varchar(255) NOT NULL,
  `t_municipality` varchar(255) NOT NULL,
  `t_province` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL,
  `citizenship_no` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `a_certificates`
--
ALTER TABLE `a_certificates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `u_certificates`
--
ALTER TABLE `u_certificates`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `a_certificates`
--
ALTER TABLE `a_certificates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `u_certificates`
--
ALTER TABLE `u_certificates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
