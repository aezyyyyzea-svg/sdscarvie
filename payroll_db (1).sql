-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 26, 2025 at 08:34 PM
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
  `name` varchar(100) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `status`) VALUES
(1, 'IT', 'active'),
(2, 'Finance', 'active'),
(4, 'Human Resources', 'active');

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
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `deleted_at` datetime DEFAULT NULL,
  `employee_id` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `emp_name`, `position`, `department`, `salary`, `date_hired`, `status`, `deleted_at`, `employee_id`) VALUES
(1, 'Kenjiro Z. Takada', 'Auditor', 'Finance', '26000.00', '2025-10-20', 'active', NULL, '001'),
(2, 'John Lloyd Delmo', 'Accounting', 'Finance', '30000.00', '2025-10-20', 'active', NULL, '002'),
(3, 'Ron Hezykiel T. Arbois', 'Computer Engineer', 'IT', '50000.00', '2025-10-20', 'active', NULL, '003'),
(7, 'John Edward T. Solaybar', 'HR Manager', 'Human Resources', '28000.00', '2025-10-23', 'active', NULL, '004'),
(8, 'Arvie E. Caunca', 'Computer Science', 'IT', '40000.00', '2025-10-24', 'active', NULL, '005'),
(11, 'John Lewis Oliquiano', 'Data Analyst', 'IT', '35000.00', '2025-10-25', 'active', NULL, '006'),
(12, 'Glenn Casaguep', 'HR Assistant', 'Human Resources', '24000.00', '2025-10-26', 'active', NULL, '007');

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
  `pay_period_start` date NOT NULL,
  `pay_period_end` date NOT NULL,
  `basic_pay` decimal(10,2) DEFAULT NULL,
  `monthly_salary` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Base monthly salary',
  `tax` decimal(10,2) DEFAULT NULL,
  `sss` decimal(10,2) DEFAULT NULL,
  `philhealth` decimal(10,2) DEFAULT NULL,
  `pagibig` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `net_pay` decimal(10,2) DEFAULT NULL,
  `absent_hours` decimal(10,2) DEFAULT 0.00,
  `late_minutes` decimal(10,2) DEFAULT 0.00,
  `overtime_hours` decimal(10,2) DEFAULT 0.00,
  `gross_pay` decimal(10,2) DEFAULT 0.00,
  `standard_monthly_hours` int(11) NOT NULL DEFAULT 176 COMMENT 'Standard monthly hours (22 days * 8 hours)',
  `actual_days_worked` int(11) NOT NULL DEFAULT 0 COMMENT 'Actual number of days worked',
  `actual_hours_worked` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Total actual hours worked',
  `regular_hourly_rate` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Regular hourly rate based on monthly salary',
  `overtime_hourly_rate` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Overtime hourly rate (125% of regular rate)',
  `regular_hours_pay` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Pay for regular hours worked',
  `overtime_hours_pay` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Pay for overtime hours'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payrolls`
--

INSERT INTO `payrolls` (`id`, `emp_id`, `days_worked`, `hours_worked`, `rate_type`, `pay_date`, `pay_period_start`, `pay_period_end`, `basic_pay`, `monthly_salary`, `tax`, `sss`, `philhealth`, `pagibig`, `deductions`, `net_pay`, `absent_hours`, `late_minutes`, `overtime_hours`, `gross_pay`, `standard_monthly_hours`, `actual_days_worked`, `actual_hours_worked`, `regular_hourly_rate`, `overtime_hourly_rate`, `regular_hours_pay`, `overtime_hours_pay`) VALUES
(1, 3, NULL, '50.00', 'monthly', '2025-10-22', '0000-00-00', '0000-00-00', '40000.00', '0.00', NULL, NULL, NULL, NULL, '0.00', '11363.64', '0.00', '0.00', '5.00', '11363.64', 176, 0, '0.00', '0.00', '0.00', '0.00', '0.00'),
(2, 3, NULL, '50.00', 'monthly', '2025-10-22', '0000-00-00', '0000-00-00', '40000.00', '0.00', NULL, NULL, NULL, NULL, '0.00', '11363.64', '0.00', '0.00', '5.00', '11363.64', 176, 0, '0.00', '0.00', '0.00', '0.00', '0.00'),
(3, 3, NULL, '50.00', 'monthly', '2025-10-22', '0000-00-00', '0000-00-00', '40000.00', '0.00', NULL, NULL, NULL, NULL, '0.00', '11363.64', '0.00', '0.00', '5.00', '11363.64', 176, 0, '0.00', '0.00', '0.00', '0.00', '0.00');

--
-- Triggers `payrolls`
--
DELIMITER $$
CREATE TRIGGER `before_payroll_insert` BEFORE INSERT ON `payrolls` FOR EACH ROW BEGIN
    -- Set monthly salary if not provided
    IF NEW.monthly_salary = 0 THEN
        SET NEW.monthly_salary = NEW.basic_pay;
    END IF;

    -- Calculate hourly rate based on standard monthly hours (22 days * 8 hours = 176 hours)
    SET NEW.regular_hourly_rate = NEW.monthly_salary / NEW.standard_monthly_hours;
    SET NEW.overtime_hourly_rate = NEW.regular_hourly_rate * 1.25;
    
    -- Calculate regular hours pay (proportional to actual hours worked)
    SET NEW.regular_hours_pay = NEW.actual_hours_worked * NEW.regular_hourly_rate;
    
    -- Calculate overtime pay
    SET NEW.overtime_hours_pay = NEW.overtime_hours * NEW.overtime_hourly_rate;
    
    -- Set gross pay as total of regular and overtime pay
    SET NEW.gross_pay = NEW.regular_hours_pay + NEW.overtime_hours_pay;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_payroll_update` BEFORE UPDATE ON `payrolls` FOR EACH ROW BEGIN
    -- Recalculate rates if monthly salary changes
    IF NEW.monthly_salary != OLD.monthly_salary THEN
        SET NEW.regular_hourly_rate = NEW.monthly_salary / NEW.standard_monthly_hours;
        SET NEW.overtime_hourly_rate = NEW.regular_hourly_rate * 1.25;
    END IF;
    
    -- Recalculate pay if hours or rates change
    IF NEW.actual_hours_worked != OLD.actual_hours_worked OR 
       NEW.overtime_hours != OLD.overtime_hours OR
       NEW.regular_hourly_rate != OLD.regular_hourly_rate THEN
        
        SET NEW.regular_hours_pay = NEW.actual_hours_worked * NEW.regular_hourly_rate;
        SET NEW.overtime_hours_pay = NEW.overtime_hours * NEW.overtime_hourly_rate;
        SET NEW.gross_pay = NEW.regular_hours_pay + NEW.overtime_hours_pay;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `positions`
--

CREATE TABLE `positions` (
  `id` int(11) NOT NULL,
  `department_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `salary` decimal(10,2) NOT NULL DEFAULT 0.00,
  `base_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `positions`
--

INSERT INTO `positions` (`id`, `department_id`, `name`, `salary`, `base_salary`, `status`) VALUES
(1, 1, 'Computer Science', '40000.00', '0.00', 'active'),
(2, 2, 'Accounting', '30000.00', '0.00', 'active'),
(4, 1, 'Data Analyst', '35000.00', '0.00', 'active'),
(5, 1, 'Computer Engineer', '50000.00', '0.00', 'active'),
(6, 4, 'HR Manager', '28000.00', '0.00', 'active'),
(7, 4, 'HR Assistant', '24000.00', '0.00', 'active'),
(8, 2, 'Auditor', '26000.00', '0.00', 'active');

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
  ADD KEY `idx_emp_date` (`emp_id`,`pay_date`),
  ADD KEY `idx_pay_date` (`pay_date`);

--
-- Indexes for table `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `positions_ibfk_1` (`department_id`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `payrolls`
--
ALTER TABLE `payrolls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `positions`
--
ALTER TABLE `positions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `positions`
--
ALTER TABLE `positions`
  ADD CONSTRAINT `positions_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
