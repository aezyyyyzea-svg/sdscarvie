-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 20, 2025 at 06:30 AM
-- Server version: 10.4.6-MariaDB
-- PHP Version: 7.3.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `payroll_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `payrolls`
--

CREATE TABLE `payrolls` (
  `id` int(11) NOT NULL,
  `ref_no` varchar(20) NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `days_worked` int(11) DEFAULT NULL,
  `hours_worked` decimal(5,2) DEFAULT NULL,
  `rate_type` enum('daily','hourly','monthly') DEFAULT 'monthly',
  `pay_date` date DEFAULT NULL,
  `basic_pay` decimal(10,2) DEFAULT NULL,
  `absent_hours` decimal(5,2) DEFAULT 0.00,
  `late_minutes` decimal(5,2) DEFAULT 0.00,
  `overtime_hours` decimal(5,2) DEFAULT 0.00,
  `gross_pay` decimal(10,2) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `sss` decimal(10,2) DEFAULT NULL,
  `philhealth` decimal(10,2) DEFAULT NULL,
  `pagibig` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `net_pay` decimal(10,2) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'approved'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payrolls`
--

INSERT INTO `payrolls` (`id`, `emp_id`, `days_worked`, `hours_worked`, `rate_type`, `pay_date`, `basic_pay`, `tax`, `sss`, `philhealth`, `pagibig`, `deductions`, `net_pay`) VALUES
(1, 1, NULL, NULL, 'monthly', '2025-10-01', '35000.00', NULL, NULL, NULL, NULL, '2000.00', '33000.00'),
(2, 2, NULL, NULL, 'monthly', '2025-10-01', '28000.00', NULL, NULL, NULL, NULL, '1000.00', '27000.00'),
(3, 3, NULL, NULL, 'monthly', '2025-10-01', '32000.00', NULL, NULL, NULL, NULL, '1500.00', '30500.00'),
(4, 1, NULL, NULL, 'monthly', '2025-01-31', '50000.00', NULL, NULL, NULL, NULL, '5000.00', '45000.00'),
(5, 2, NULL, NULL, 'monthly', '2025-01-31', '40000.00', NULL, NULL, NULL, NULL, '4000.00', '36000.00'),
(6, 3, 0, '0.00', 'monthly', '2025-01-31', '35000.00', '3500.00', '1575.00', '1050.00', '100.00', '6225.00', '28775.00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `emp_id` (`emp_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `payrolls`
--
ALTER TABLE `payrolls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD CONSTRAINT `payrolls_ibfk_1` FOREIGN KEY (`emp_id`) REFERENCES `employees` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
