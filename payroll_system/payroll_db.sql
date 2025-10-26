-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 20, 2025 at 07:06 AM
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
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`) VALUES
(7, 'Academic Department'),
(9, 'Accounting Department'),
(13, 'Administration Department'),
(2, 'Finance'),
(16, 'Finance Department'),
(14, 'Guidance & Student Affairs Department'),
(1, 'Human Resources'),
(10, 'Human Resources Department'),
(3, 'IT'),
(8, 'IT Department'),
(15, 'Library Department'),
(12, 'Maintenance Department'),
(4, 'Marketing'),
(11, 'Registrar Department');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `emp_name` varchar(100) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `date_hired` date DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `employee_id` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `emp_name`, `position`, `department`, `salary`, `date_hired`, `deleted_at`, `employee_id`) VALUES
(1, 'Ron Hezykiel T. Arbois', 'Developer III', 'IT\r\n', '40000.00', '2023-01-10', NULL, NULL),
(2, 'Kenjiro Z. Takada', 'Developer II', 'IT', '38000.00', '2022-05-22', NULL, NULL),
(3, 'Arvie Caunca', 'Developer II', 'IT\r\n', '38000.00', '2021-08-15', NULL, NULL),
(4, 'John Edward Solaybar', 'Developer', 'IT', '34000.00', '2023-02-20', NULL, NULL),
(5, 'John Lloyd Delmo', 'Technical Support', 'IT', '31000.00', '2025-10-08', NULL, NULL),
(8, 'John Lewis Oliquiano', 'Developer III', 'IT', '40000.00', '2025-10-11', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payrolls`
--

CREATE TABLE `payrolls` (
  `id` int(11) NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `days_worked` int(11) DEFAULT NULL,
  `hours_worked` decimal(5,2) DEFAULT NULL,
  `rate_type` enum('daily','hourly','monthly') DEFAULT 'monthly',
  `pay_date` date DEFAULT NULL,
  `basic_pay` decimal(10,2) DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `sss` decimal(10,2) DEFAULT NULL,
  `philhealth` decimal(10,2) DEFAULT NULL,
  `pagibig` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `net_pay` decimal(10,2) DEFAULT NULL,
  `ref_no` varchar(50) DEFAULT NULL,
  `overtime_hours` decimal(5,2) DEFAULT NULL,
  `absent_hours` decimal(5,2) DEFAULT NULL,
  `late_minutes` decimal(5,2) DEFAULT NULL,
  `gross_pay` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'pending'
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

-- --------------------------------------------------------

--
-- Table structure for table `positions`
--

CREATE TABLE `positions` (
  `id` int(11) NOT NULL,
  `department_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `salary` decimal(10,2) NOT NULL DEFAULT 0.00,
  `base_salary` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `positions`
--

INSERT INTO `positions` (`id`, `department_id`, `name`, `salary`, `base_salary`) VALUES
(1, 3, 'Data Analyst II', '0.00', '0.00'),
(2, 3, 'Data Analyst III', '0.00', '0.00'),
(3, 3, 'Data Analyst I', '0.00', '0.00'),
(4, 3, 'Data Analyst IV', '0.00', '0.00'),
(5, 3, 'Data Analyst V', '0.00', '0.00'),
(6, 3, 'Developer I', '0.00', '0.00'),
(7, 3, 'Developer II', '0.00', '0.00'),
(8, 3, 'Developer III', '0.00', '0.00'),
(9, 3, 'Developer IV', '0.00', '0.00'),
(10, 3, 'Developer V', '0.00', '0.00'),
(11, 3, 'Computer Engineer I', '0.00', '0.00'),
(12, 3, 'Computer Engineer IV', '0.00', '0.00'),
(13, 3, 'Computer Engineer III', '0.00', '0.00'),
(14, 3, 'Computer Engineer II', '0.00', '0.00'),
(15, 3, 'Computer Engineer V', '0.00', '0.00'),
(16, 1, 'HR Assistant', '20000.00', '0.00'),
(17, 1, 'HR Officer', '25000.00', '0.00'),
(18, 1, 'HR Supervisor', '30000.00', '0.00'),
(19, 1, 'HR Manager', '40000.00', '50000.00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'admin'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin123', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employee_id` (`employee_id`);

--
-- Indexes for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `emp_id` (`emp_id`);

--
-- Indexes for table `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `payrolls`
--
ALTER TABLE `payrolls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `positions`
--
ALTER TABLE `positions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD CONSTRAINT `payrolls_ibfk_1` FOREIGN KEY (`emp_id`) REFERENCES `employees` (`id`);

--
-- Constraints for table `positions`
--
ALTER TABLE `positions`
  ADD CONSTRAINT `positions_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
