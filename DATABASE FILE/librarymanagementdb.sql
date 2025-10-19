-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 13, 2025 at 05:43 AM
-- Server version: 10.4.16-MariaDB
-- PHP Version: 7.4.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `librarymanagementdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int(10) UNSIGNED NOT NULL,
  `Book_Number` int(10) UNSIGNED NOT NULL,
  `Book_Title` varchar(200) DEFAULT NULL,
  `Book_Type` int(10) UNSIGNED DEFAULT NULL,
  `Author_Name` varchar(100) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL,
  `Purchase_Date` date DEFAULT NULL,
  `Edition` varchar(40) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT 0.00,
  `Pages` int(11) DEFAULT NULL,
  `Publisher` varchar(140) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `Book_Number`, `Book_Title`, `Book_Type`, `Author_Name`, `Quantity`, `Purchase_Date`, `Edition`, `Price`, `Pages`, `Publisher`) VALUES
(2, 1, 'අම්මා', 18, 'මැක්සිම් ගෝර්කි', 1, '2025-10-11', '2014', '750.00', 487, 'ගොඩගේ');

-- --------------------------------------------------------

--
-- Table structure for table `book_issue`
--

CREATE TABLE `book_issue` (
  `id` int(10) UNSIGNED NOT NULL,
  `Member` int(10) UNSIGNED DEFAULT NULL,
  `Number` int(10) UNSIGNED DEFAULT NULL,
  `Book_Number` int(10) UNSIGNED DEFAULT NULL,
  `Book_Title` int(10) UNSIGNED DEFAULT NULL,
  `Issue_Date` date DEFAULT NULL,
  `Return_Date` date DEFAULT NULL,
  `Status` varchar(40) DEFAULT NULL,
  `issue_id` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `membership_grouppermissions`
--

CREATE TABLE `membership_grouppermissions` (
  `permissionID` int(10) UNSIGNED NOT NULL,
  `groupID` int(11) DEFAULT NULL,
  `tableName` varchar(100) DEFAULT NULL,
  `allowInsert` tinyint(4) DEFAULT NULL,
  `allowView` tinyint(4) NOT NULL DEFAULT 0,
  `allowEdit` tinyint(4) NOT NULL DEFAULT 0,
  `allowDelete` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `membership_grouppermissions`
--

INSERT INTO `membership_grouppermissions` (`permissionID`, `groupID`, `tableName`, `allowInsert`, `allowView`, `allowEdit`, `allowDelete`) VALUES
(1, 2, 'books', 1, 3, 3, 3),
(2, 2, 'NewsPapers', 1, 3, 3, 3),
(3, 2, 'Magazines', 1, 3, 3, 3),
(4, 2, 'Users', 1, 3, 3, 3),
(5, 2, 'Book_Issue', 1, 3, 3, 3),
(6, 2, 'Return_Book', 1, 3, 3, 3),
(7, 2, 'Types', 1, 3, 3, 3),
(8, 2, 'Return', 1, 3, 3, 3),
(30, 3, 'books', 0, 3, 0, 0),
(31, 3, 'NewsPapers', 0, 3, 0, 0),
(32, 3, 'Magazines', 0, 3, 0, 0),
(33, 3, 'Users', 0, 3, 0, 0),
(34, 3, 'Book_Issue', 0, 3, 0, 0),
(35, 3, 'Return_Book', 0, 3, 0, 0),
(36, 3, 'Types', 0, 3, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `membership_groups`
--

CREATE TABLE `membership_groups` (
  `groupID` int(10) UNSIGNED NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `allowSignup` tinyint(4) DEFAULT NULL,
  `needsApproval` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `membership_groups`
--

INSERT INTO `membership_groups` (`groupID`, `name`, `description`, `allowSignup`, `needsApproval`) VALUES
(1, 'anonymous', 'Anonymous group created automatically on 2018-02-24', 0, 0),
(2, 'Admins', 'Admin group created automatically on 2018-02-24', 0, 1),
(3, 'demo', 'demo users', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `membership_userpermissions`
--

CREATE TABLE `membership_userpermissions` (
  `permissionID` int(10) UNSIGNED NOT NULL,
  `memberID` varchar(20) NOT NULL,
  `tableName` varchar(100) DEFAULT NULL,
  `allowInsert` tinyint(4) DEFAULT NULL,
  `allowView` tinyint(4) NOT NULL DEFAULT 0,
  `allowEdit` tinyint(4) NOT NULL DEFAULT 0,
  `allowDelete` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `membership_userrecords`
--

CREATE TABLE `membership_userrecords` (
  `recID` bigint(20) UNSIGNED NOT NULL,
  `tableName` varchar(100) DEFAULT NULL,
  `pkValue` varchar(255) DEFAULT NULL,
  `memberID` varchar(20) DEFAULT NULL,
  `dateAdded` bigint(20) UNSIGNED DEFAULT NULL,
  `dateUpdated` bigint(20) UNSIGNED DEFAULT NULL,
  `groupID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `membership_userrecords`
--

INSERT INTO `membership_userrecords` (`recID`, `tableName`, `pkValue`, `memberID`, `dateAdded`, `dateUpdated`, `groupID`) VALUES
(1, 'Types', '1', 'admin', 1519466337, 1519466337, 2),
(2, 'Types', '2', 'admin', 1519466356, 1519466356, 2),
(3, 'Types', '3', 'admin', 1519466381, 1519466381, 2),
(5, 'Users', '1', 'admin', 1519466500, 1760241479, 2),
(6, 'Book_Issue', '1', 'admin', 1519466549, 1619196527, 2),
(7, 'Return_Book', '1', 'admin', 1519466780, 1519466780, 2),
(8, 'Users', '2', 'admin', 1519468487, 1760241856, 2),
(9, 'books', '2', 'admin', 1519468656, 1760169944, 2),
(11, 'books', '3', 'admin', 1519479901, 1619185728, 2),
(12, 'NewsPapers', '1', 'admin', 1519479996, 1619186362, 2),
(17, 'Users', '3', 'admin', 1619089939, 1760242459, 2),
(19, 'Users', '4', 'admin', 1619183387, 1619183400, 2),
(20, 'Users', '5', 'admin', 1619183422, 1619183422, 2),
(21, 'Users', '6', 'admin', 1619183446, 1619183446, 2),
(22, 'Users', '7', 'admin', 1619183467, 1619183467, 2),
(23, 'Users', '8', 'admin', 1619183493, 1619183493, 2),
(24, 'Users', '9', 'admin', 1619183513, 1619183513, 2),
(25, 'Users', '10', 'admin', 1619183542, 1619183542, 2),
(26, 'Users', '11', 'admin', 1619183564, 1619183564, 2),
(27, 'Users', '12', 'admin', 1619183585, 1619183585, 2),
(28, 'Users', '13', 'admin', 1619183609, 1619183609, 2),
(29, 'books', '4', 'admin', 1619183892, 1619183892, 2),
(30, 'books', '5', 'admin', 1619183974, 1619183974, 2),
(31, 'books', '6', 'admin', 1619184647, 1619184647, 2),
(32, 'books', '7', 'admin', 1619184743, 1619184743, 2),
(33, 'books', '8', 'admin', 1619185065, 1619185065, 2),
(34, 'books', '9', 'admin', 1619185151, 1619185151, 2),
(35, 'books', '10', 'admin', 1619185243, 1619185243, 2),
(36, 'books', '11', 'admin', 1619185529, 1619185529, 2),
(37, 'books', '12', 'admin', 1619185625, 1619185625, 2),
(38, 'books', '13', 'admin', 1619185813, 1619185813, 2),
(39, 'books', '14', 'admin', 1619185892, 1619185892, 2),
(40, 'books', '15', 'admin', 1619186013, 1619186013, 2),
(41, 'books', '16', 'admin', 1619186138, 1619186138, 2),
(42, 'NewsPapers', '2', 'admin', 1619186289, 1619186289, 2),
(43, 'NewsPapers', '3', 'admin', 1619186339, 1619186339, 2),
(44, 'NewsPapers', '4', 'admin', 1619186407, 1619186407, 2),
(45, 'NewsPapers', '5', 'admin', 1619186465, 1619186465, 2),
(46, 'NewsPapers', '6', 'admin', 1619186561, 1619186561, 2),
(47, 'Magazines', '1', 'admin', 1619186696, 1619186696, 2),
(48, 'Magazines', '2', 'admin', 1619186784, 1619186784, 2),
(49, 'Magazines', '3', 'admin', 1619186855, 1619186855, 2),
(50, 'Book_Issue', '8', 'admin', 1619186928, 1619188225, 2),
(51, 'Book_Issue', '9', 'admin', 1619186953, 1619186953, 2),
(52, 'Book_Issue', '10', 'admin', 1619186991, 1619186991, 2),
(53, 'Book_Issue', '11', 'admin', 1619187027, 1619187071, 2),
(54, 'Book_Issue', '12', 'admin', 1619187048, 1619198333, 2),
(55, 'Return_Book', '2', 'admin', 1619187108, 1619187108, 2),
(56, 'books', '17', 'admin', 1619187655, 1619187655, 2),
(57, 'books', '18', 'admin', 1619187753, 1619187753, 2),
(58, 'books', '19', 'admin', 1619187871, 1619187871, 2),
(59, 'books', '20', 'admin', 1619187965, 1619187965, 2),
(60, 'books', '21', 'admin', 1619188047, 1619188047, 2),
(61, 'Book_Issue', '13', 'admin', 1619188096, 1619188305, 2),
(62, 'Book_Issue', '14', 'admin', 1619188130, 1619188130, 2),
(63, 'Book_Issue', '15', 'admin', 1619188160, 1619188352, 2),
(65, 'Book_Issue', '17', 'admin', 1619188209, 1619188209, 2),
(66, 'Return_Book', '3', 'admin', 1619188281, 1619188281, 2),
(67, 'Return_Book', '4', 'admin', 1619188343, 1619188343, 2),
(68, 'Users', '14', 'admin', 1619197135, 1619197135, 2),
(69, 'Users', '15', 'admin', 1619197769, 1619197769, 2),
(70, 'books', '22', 'admin', 1619197888, 1619197888, 2),
(71, 'NewsPapers', '7', 'admin', 1619198040, 1619198040, 2),
(72, 'Magazines', '4', 'admin', 1619198138, 1619198138, 2),
(73, 'Book_Issue', '18', 'admin', 1619198218, 1619198262, 2),
(74, 'Return_Book', '5', 'admin', 1619198290, 1619198290, 2),
(75, 'Return_Book', '6', 'admin', 1619198359, 1619198359, 2),
(76, 'Types', '11', 'admin', 1759935207, 1759935237, 2),
(77, 'Types', '12', 'admin', 1759935257, 1759935268, 2),
(78, 'Types', '13', 'admin', 1759935751, 1759935753, 2),
(79, 'Types', '14', 'admin', 1759935782, 1759935783, 2),
(80, 'Types', '15', 'admin', 1759935797, 1759935797, 2),
(82, 'Types', '17', 'admin', 1759935942, 1759936321, 2),
(83, 'Types', '18', 'admin', 1759936044, 1759936044, 2),
(84, 'Types', '19', 'admin', 1759936152, 1759936155, 2),
(85, 'Types', '20', 'admin', 1759936610, 1759936612, 2),
(86, 'Types', '21', 'admin', 1759936627, 1759936628, 2),
(87, 'Types', '22', 'admin', 1759936646, 1759936647, 2),
(88, 'Types', '23', 'admin', 1759936656, 1759936658, 2),
(89, 'Types', '24', 'admin', 1759936670, 1759936675, 2),
(90, 'Types', '25', 'admin', 1759936829, 1759936830, 2);

-- --------------------------------------------------------

--
-- Table structure for table `membership_users`
--

CREATE TABLE `membership_users` (
  `memberID` varchar(20) NOT NULL,
  `passMD5` varchar(40) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `signupDate` date DEFAULT NULL,
  `groupID` int(10) UNSIGNED DEFAULT NULL,
  `isBanned` tinyint(4) DEFAULT NULL,
  `isApproved` tinyint(4) DEFAULT NULL,
  `custom1` text DEFAULT NULL,
  `custom2` text DEFAULT NULL,
  `custom3` text DEFAULT NULL,
  `custom4` text DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `pass_reset_key` varchar(100) DEFAULT NULL,
  `pass_reset_expiry` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `membership_users`
--

INSERT INTO `membership_users` (`memberID`, `passMD5`, `email`, `signupDate`, `groupID`, `isBanned`, `isApproved`, `custom1`, `custom2`, `custom3`, `custom4`, `comments`, `pass_reset_key`, `pass_reset_expiry`) VALUES
('admin', '81dc9bdb52d04dc20036dbd8313ed055', 'admin@admin.com', '2018-02-24', 2, 0, 1, 'John Walker', '8865 Ralph Street', 'Saint Louis', 'Missouri', 'Admin member created automatically on 2018-02-24\nmember updated his profile on 04/23/2021, 12:29 pm from IP address ::1\nmember changed his password on 10/11/2025, 01:33 am from IP address ::1\nmember changed his password on 10/11/2025, 01:33 am from IP address ::1\nmember changed his password on 10/11/2025, 01:55 am from IP address ::1\nmember changed his password on 10/11/2025, 01:58 am from IP address ::1', '02ffd7ed64c3d8f87392336f5bef91d7', 1760278033),
('demo', 'fe01ce2a7fbac8fafaed7c982a04e229', 'demo@demo.com', '2018-02-25', 3, 0, 1, 'demo user', 'demo', 'demo', 'demo', 'demo', NULL, NULL),
('guest', NULL, NULL, '2018-02-24', 1, 0, 1, NULL, NULL, NULL, NULL, 'Anonymous member created automatically on 2018-02-24', NULL, NULL),
('ronald', '02d62574863469f4f1ef99d8fc453a31', 'admin@admin.com', '2021-04-23', 2, 0, 1, NULL, NULL, NULL, NULL, 'Admin member created automatically on 2021-04-23', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `return_book`
--

CREATE TABLE `return_book` (
  `id` int(10) UNSIGNED NOT NULL,
  `Book_Number` int(10) UNSIGNED DEFAULT NULL,
  `Book_Title` int(10) UNSIGNED DEFAULT NULL,
  `Issue_Date` date DEFAULT NULL,
  `Due_Date` int(10) UNSIGNED DEFAULT 1,
  `Return_Date` date DEFAULT NULL,
  `Member` int(10) UNSIGNED DEFAULT NULL,
  `Number` int(10) UNSIGNED DEFAULT NULL,
  `Fine` decimal(10,2) DEFAULT 0.00,
  `Status` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `types`
--

CREATE TABLE `types` (
  `id` int(10) UNSIGNED NOT NULL,
  `Name` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `types`
--

INSERT INTO `types` (`id`, `Name`) VALUES
(1, 'ආගම'),
(2, 'ඉතිහාසය'),
(3, 'චරිතාපදාන'),
(4, 'කෘෂිකර්මය'),
(5, 'ගෘහ විද්‍යාව'),
(6, 'කළමනාකරණය'),
(7, 'නිෂ්පාදනය'),
(8, 'භූ විද්‍යා'),
(9, 'සමාජ විද්‍යා'),
(10, 'දේශපාලන විද්‍යා'),
(11, 'ආර්ථික විද්‍යාව'),
(12, 'නීතිය'),
(13, 'සමාජ ප්‍රශ්න'),
(14, 'අධ්‍යාපනය'),
(15, 'වානිජ්‍ය'),
(16, 'සිරිත් විරිත් හා ජනශ්‍රැති'),
(17, 'භාෂාව'),
(18, 'පරිවර්තන සාහිත්‍ය'),
(19, 'ස්වතන්ත්‍ර සාහිත්‍ය'),
(20, 'කාව්‍ය සාහිත්‍ය'),
(21, 'නාට්‍ය සාහිත්‍ය'),
(22, 'ළමා සාහිත්‍ය'),
(23, 'සිනමා සාහිත්‍ය');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `Membership_Number` varchar(40) DEFAULT NULL,
  `Name` varchar(140) DEFAULT NULL,
  `Membership_Date` date DEFAULT NULL,
  `Division` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `Membership_Number`, `Name`, `Membership_Date`, `Division`) VALUES
(1, '1', 'ශාලිකා වීරවර්ධන මිය', '2018-11-02', 'සංවර්ධන'),
(2, '2', 'G.K. නයනි රංදිමා මිය', '2019-09-25', 'ගිණුම්'),
(3, '3', 'M.K. වරුණ විජයකාන්ත මයා', '2019-09-22', 'ගිණුම්');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Book_Number` (`Book_Number`),
  ADD KEY `Book_Type` (`Book_Type`);

--
-- Indexes for table `book_issue`
--
ALTER TABLE `book_issue`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Member` (`Member`),
  ADD KEY `Book_Number` (`Book_Number`);

--
-- Indexes for table `membership_grouppermissions`
--
ALTER TABLE `membership_grouppermissions`
  ADD PRIMARY KEY (`permissionID`);

--
-- Indexes for table `membership_groups`
--
ALTER TABLE `membership_groups`
  ADD PRIMARY KEY (`groupID`);

--
-- Indexes for table `membership_userpermissions`
--
ALTER TABLE `membership_userpermissions`
  ADD PRIMARY KEY (`permissionID`);

--
-- Indexes for table `membership_userrecords`
--
ALTER TABLE `membership_userrecords`
  ADD PRIMARY KEY (`recID`),
  ADD UNIQUE KEY `tableName_pkValue` (`tableName`,`pkValue`),
  ADD KEY `pkValue` (`pkValue`),
  ADD KEY `tableName` (`tableName`),
  ADD KEY `memberID` (`memberID`),
  ADD KEY `groupID` (`groupID`);

--
-- Indexes for table `membership_users`
--
ALTER TABLE `membership_users`
  ADD PRIMARY KEY (`memberID`),
  ADD KEY `groupID` (`groupID`);

--
-- Indexes for table `return_book`
--
ALTER TABLE `return_book`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Book_Number` (`Book_Number`),
  ADD KEY `Member` (`Member`);

--
-- Indexes for table `types`
--
ALTER TABLE `types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `book_issue`
--
ALTER TABLE `book_issue`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `membership_grouppermissions`
--
ALTER TABLE `membership_grouppermissions`
  MODIFY `permissionID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `membership_groups`
--
ALTER TABLE `membership_groups`
  MODIFY `groupID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `membership_userpermissions`
--
ALTER TABLE `membership_userpermissions`
  MODIFY `permissionID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `membership_userrecords`
--
ALTER TABLE `membership_userrecords`
  MODIFY `recID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `return_book`
--
ALTER TABLE `return_book`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `types`
--
ALTER TABLE `types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
