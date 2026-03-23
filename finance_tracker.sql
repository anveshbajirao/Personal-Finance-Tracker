-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 23, 2026 at 12:05 PM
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
-- Database: `finance_tracker`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Food'),
(2, 'Transport'),
(3, 'Entertainment'),
(4, 'Bills'),
(5, 'Shopping'),
(6, 'Health'),
(7, 'Education'),
(8, 'Travel'),
(9, 'Rent'),
(10, 'Miscellaneous');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `expense_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `expense_date` date DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`expense_id`, `user_id`, `category_id`, `amount`, `expense_date`, `description`) VALUES
(1, 1, 1, 2000.00, '2026-03-02', 'Groceries'),
(2, 1, 2, 800.00, '2026-03-03', 'Bus pass'),
(3, 1, 3, 1500.00, '2026-03-05', 'Movie'),
(4, 1, 4, 3000.00, '2026-03-07', 'Electricity bill'),
(5, 2, 1, 1800.00, '2026-03-04', 'Food'),
(6, 2, 5, 2500.00, '2026-03-06', 'Clothes'),
(7, 3, 6, 1200.00, '2026-03-05', 'Doctor'),
(8, 3, 7, 2000.00, '2026-03-08', 'Course fee'),
(9, 4, 8, 5000.00, '2026-03-10', 'Trip'),
(10, 4, 9, 10000.00, '2026-03-01', 'House rent'),
(11, 5, 1, 1500.00, '2026-03-02', 'Groceries'),
(12, 6, 4, 2800.00, '2026-03-06', 'Water bill'),
(13, 7, 3, 2200.00, '2026-03-09', 'Concert'),
(14, 8, 2, 900.00, '2026-03-11', 'Auto fare'),
(15, 9, 10, 1300.00, '2026-03-12', 'Misc expense'),
(16, 10, 5, 2700.00, '2026-03-13', 'Shopping'),
(17, 6, 1, 1600.00, '2026-03-14', 'Food'),
(18, 7, 8, 4500.00, '2026-03-15', 'Travel'),
(19, 8, 6, 1100.00, '2026-03-16', 'Medicine'),
(20, 9, 7, 2500.00, '2026-03-17', 'Books');

-- --------------------------------------------------------

--
-- Table structure for table `income`
--

CREATE TABLE `income` (
  `income_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `source` varchar(100) DEFAULT NULL,
  `income_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `income`
--

INSERT INTO `income` (`income_id`, `user_id`, `amount`, `source`, `income_date`) VALUES
(1, 1, 50000.00, 'Salary', '2026-03-01'),
(2, 1, 7000.00, 'Freelance', '2026-03-15'),
(3, 2, 40000.00, 'Salary', '2026-03-01'),
(4, 3, 35000.00, 'Salary', '2026-03-02'),
(5, 4, 45000.00, 'Salary', '2026-03-01'),
(6, 5, 30000.00, 'Salary', '2026-03-03'),
(7, 6, 55000.00, 'Salary', '2026-03-01'),
(8, 7, 32000.00, 'Salary', '2026-03-02'),
(9, 8, 48000.00, 'Salary', '2026-03-01'),
(10, 9, 42000.00, 'Salary', '2026-03-04'),
(11, 10, 38000.00, 'Salary', '2026-03-05'),
(12, 2, 5000.00, 'Bonus', '2026-03-20'),
(13, 3, 3000.00, 'Part-time', '2026-03-18');

-- --------------------------------------------------------

--
-- Stand-in structure for view `monthly_report`
-- (See below for the actual view)
--
CREATE TABLE `monthly_report` (
`name` varchar(100)
,`month` int(2)
,`total_expense` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`) VALUES
(1, 'Anvesh', 'anvesh@gmail.com'),
(2, 'Rahul', 'rahul@gmail.com'),
(3, 'Priya', 'priya@gmail.com'),
(4, 'Amit', 'amit@gmail.com'),
(5, 'Sneha', 'sneha@gmail.com'),
(6, 'Rohit', 'rohit@gmail.com'),
(7, 'Pooja', 'pooja@gmail.com'),
(8, 'Karan', 'karan@gmail.com'),
(9, 'Neha', 'neha@gmail.com'),
(10, 'Vikas', 'vikas@gmail.com');

-- --------------------------------------------------------

--
-- Stand-in structure for view `user_balance`
-- (See below for the actual view)
--
CREATE TABLE `user_balance` (
`user_id` int(11)
,`name` varchar(100)
,`balance` decimal(33,2)
);

-- --------------------------------------------------------

--
-- Structure for view `monthly_report`
--
DROP TABLE IF EXISTS `monthly_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `monthly_report`  AS SELECT `u`.`name` AS `name`, month(`e`.`expense_date`) AS `month`, sum(`e`.`amount`) AS `total_expense` FROM (`expenses` `e` join `users` `u` on(`e`.`user_id` = `u`.`user_id`)) GROUP BY `u`.`name`, month(`e`.`expense_date`) ;

-- --------------------------------------------------------

--
-- Structure for view `user_balance`
--
DROP TABLE IF EXISTS `user_balance`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `user_balance`  AS SELECT `u`.`user_id` AS `user_id`, `u`.`name` AS `name`, ifnull(sum(`i`.`amount`),0) - ifnull(sum(`e`.`amount`),0) AS `balance` FROM ((`users` `u` left join `income` `i` on(`u`.`user_id` = `i`.`user_id`)) left join `expenses` `e` on(`u`.`user_id` = `e`.`user_id`)) GROUP BY `u`.`user_id` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`expense_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `income`
--
ALTER TABLE `income`
  ADD PRIMARY KEY (`income_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `expense_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `income`
--
ALTER TABLE `income`
  MODIFY `income_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `expenses_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Constraints for table `income`
--
ALTER TABLE `income`
  ADD CONSTRAINT `income_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
