-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 03, 2025 at 07:11 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lc_hr`
--

DELIMITER $$
--
-- Functions
--
CREATE  FUNCTION `displayMoney` (`amt` DECIMAL(10,2), `ccode` VARCHAR(10)) RETURNS VARCHAR(100) CHARSET utf8mb4 COLLATE utf8mb4_general_ci DETERMINISTIC BEGIN
  declare sym varchar(15);
  declare symbol_after int;
  declare dec_points int;
  declare val varchar(100);
  if (amt IS null) then
    set amt =0;
  end if;
 
  SELECT c.symbol, c.symbol_after, c.decimal_points INTO sym, symbol_after,dec_points FROM currencies as c WHERE c.code =ccode limit 1;
  IF (symbol_after =1) THEN
    set val = concat(amt,sym);
  ELSE set val= concat(sym,amt); 
  END IF;
  return val; 
end$$

CREATE  FUNCTION `formatDate` (`mDate` DATE) RETURNS VARCHAR(50) CHARSET utf8mb4 COLLATE utf8mb4_general_ci DETERMINISTIC BEGIN
  return DATE_FORMAT(mDate,'%d %b %Y');
END$$

CREATE  FUNCTION `formatDateSign` (`mDate` DATE, `mSign` CHAR) RETURNS VARCHAR(50) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci DETERMINISTIC BEGIN
  RETURN CONCAT(DATE_FORMAT(mDate, '%d'),mSign,DATE_FORMAT(mDate, '%b'),mSign,DATE_FORMAT(mDate, '%Y'));
END$$

CREATE  FUNCTION `formatDateTime` (`mDate` DATE) RETURNS VARCHAR(50) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci DETERMINISTIC BEGIN
  return DATE_FORMAT(mDate,'%d %b %Y %H:%i');
END$$

CREATE  FUNCTION `formatNumber` (`inputNumber` INT, `len` INT) RETURNS VARCHAR(30) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci  BEGIN
    DECLARE formattedNumber VARCHAR(30);
    SET formattedNumber = LPAD(inputNumber, len, '0');

    RETURN formattedNumber;
END$$

CREATE  FUNCTION `formatTime` (`x_time` VARCHAR(100)) RETURNS VARCHAR(100) CHARSET utf8 COLLATE utf8_general_ci  BEGIN
   DECLARE mtime VARCHAR(100);
   SET mtime = DATE_FORMAT(x_time, '%d %b %Y %H:%i');
   RETURN mtime;
END$$

CREATE  FUNCTION `getParentLoginInfo` (`familyCode` VARCHAR(250)) RETURNS VARCHAR(350) CHARSET utf8mb4 COLLATE utf8mb4_general_ci  BEGIN
   DECLARE login_name VARCHAR(100);
   DECLARE acc_status VARCHAR(15);
   DECLARE user_id INT;
   DECLARE parent_id INT;
   DECLARE info VARCHAR(350);

   SELECT u.login_name, u.official_id,CASE u.is_locked WHEN 1 THEN 'Locked' ELSE u.status END, u.id
   INTO login_name, parent_id,acc_status, user_id
   FROM guardians AS g
   INNER JOIN student_guardians AS sg ON g.id = sg.guardian_id
   INNER JOIN um_users AS u ON u.official_id = g.id
   WHERE sg.family_code =familyCode
   LIMIT 1;

   SET info = CONCAT('{"user_id":"', user_id, '","login_name":"', login_name, '","account_status":"', acc_status, '","parent_id":"',parent_id,'"}');
   
   RETURN info;
END$$

CREATE  FUNCTION `getPK` (`pkvalue` BINARY(16)) RETURNS VARCHAR(38) CHARSET utf8mb4 COLLATE utf8mb4_general_ci  BEGIN
  declare p varchar(38);
  set p = HEX(UUID_TO_BIN(@pkvalue));
  return p;
END$$

CREATE  FUNCTION `has_prn` (`roleid` INT, `prnid` INT) RETURNS TINYINT(4) DETERMINISTIC BEGIN
  IF EXISTS(SELECT rp.permission_id FROM um_role_permissions as rp WHERE rp.role_id =roleid and rp.permission_id = prnid limit 1) THEN 
      return 1;
  ELSE return 0;
  end if;  

END$$

CREATE  FUNCTION `is_read` (`id` INT, `userid` INT) RETURNS TINYINT(4) DETERMINISTIC BEGIN 
  return exists(SELECT id FROM notification_reads WHERE user_id =userid AND notif_id = id LIMIT 1);
END$$

CREATE  FUNCTION `mod_access` (`modid` INT, `roleid` INT) RETURNS TINYINT(4) DETERMINISTIC BEGIN
  DECLARE test_id TINYINT;
  SET test_id= (select id from um_role_modules where role_id =roleid AND module_id =modid LIMIT 1);
  IF (test_id>0) THEN
    return 1;
  else return 0;
  end if; 
END$$

CREATE  FUNCTION `subStringExceptFirst` (`str` VARCHAR(150), `skip_chars` INT) RETURNS VARCHAR(150) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci  BEGIN
    IF LENGTH(str) <= skip_chars THEN
        RETURN str;
    END IF;

    RETURN SUBSTRING(str, skip_chars + 1);
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `absences`
--

CREATE TABLE `absences` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(10) UNSIGNED NOT NULL,
  `absence_date` date DEFAULT NULL,
  `reason` varchar(300) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `account_number` varchar(1000) DEFAULT NULL,
  `trx_id` binary(16) DEFAULT NULL,
  `balance` decimal(16,2) DEFAULT 0.00,
  `last_balance_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `currency_code` varchar(10) NOT NULL DEFAULT 'KHR',
  `account_type` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `account_name` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`id`, `emp_id`, `account_number`, `trx_id`, `balance`, `last_balance_date`, `currency_code`, `account_type`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `account_name`) VALUES
(1, NULL, '1', NULL, 915000.00, '2025-02-18 04:22:53', 'KHR', 'Payroll', '2025-02-02 11:14:30', '2025-02-02 11:14:30', '2025-02-02 11:14:30', '2025-02-02 11:14:30', NULL, NULL, NULL, NULL, 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(29, 1, 'LC100015-P', NULL, 28567500.00, '2025-02-18 04:22:52', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(30, 2, 'LC100016-P', NULL, 9250000.00, '2025-02-18 04:22:53', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(31, 3, 'LC100017-P', NULL, 7691666.67, '2025-02-18 04:22:53', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(32, 4, 'LC100018-P', NULL, 4500000.00, '2025-02-15 10:02:00', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(33, 5, 'LC100019-P', NULL, 3660000.00, '2025-02-15 10:02:00', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(34, 6, 'LC100020-P', NULL, 638333.33, '2025-02-15 10:02:00', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(35, 7, 'LC100021-P', NULL, 3159000.00, '2025-02-15 10:02:00', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(36, 8, 'LC100022-P', NULL, 0.00, '2025-01-30 16:34:27', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(37, 9, 'LC100023-P', NULL, 0.00, '2025-01-30 16:34:27', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(38, 10, 'LC100024-P', NULL, 2000000.00, '2025-02-15 10:10:22', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(39, 11, 'LC100025-P', NULL, 0.00, '2025-01-30 16:34:27', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(40, 12, 'LC100026-P', NULL, 0.00, '2025-01-30 16:34:27', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(41, 13, 'LC100027-P', NULL, 0.00, '2025-01-30 16:34:27', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(42, 16, 'LC100029-P', NULL, 0.00, '2025-01-30 16:34:27', 'KHR', 'Payroll', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', '2025-01-30 16:34:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(43, 1, 'LC100015-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(44, 2, 'LC100016-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(45, 3, 'LC100017-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(46, 4, 'LC100018-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(47, 5, 'LC100019-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(48, 6, 'LC100020-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(49, 7, 'LC100021-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(50, 8, 'LC100022-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(51, 9, 'LC100023-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(52, 10, 'LC100024-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(53, 11, 'LC100025-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(54, 12, 'LC100026-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(55, 13, 'LC100027-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(56, 16, 'LC100029-W', NULL, 0.00, '2025-01-30 16:43:47', 'KHR', 'Wallet', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', '2025-01-30 16:43:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `action`
--

CREATE TABLE `action` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `action`
--

INSERT INTO `action` (`id`, `name`, `subs_id`) VALUES
(1, 'Pending', 0x1f70f792e749483492d8830538cc77e1),
(2, 'Approved', 0x1f70f792e749483492d8830538cc77e1),
(3, 'Reject', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(10) UNSIGNED NOT NULL,
  `check_in_time` time DEFAULT '08:00:00',
  `check_out_time` time DEFAULT '17:00:00',
  `attendance_date` date DEFAULT NULL,
  `status_id` enum('Present','Absent','Late','On Leave') NOT NULL DEFAULT 'Present',
  `remark` varchar(250) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendances`
--

INSERT INTO `attendances` (`id`, `emp_id`, `check_in_time`, `check_out_time`, `attendance_date`, `status_id`, `remark`, `subs_id`, `branch_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`) VALUES
(1, 2, '08:00:00', '17:00:00', '2024-10-14', 'Present', 'Headache', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-12 05:50:36', '2024-10-12 08:50:04', '2024-10-12 05:50:36', '2024-10-12 05:50:36', 1, 1, 'Admin', 'Admin'),
(2, 3, '00:00:00', '00:00:00', '2024-10-14', 'Present', 'Headache', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-12 05:52:04', '2024-10-12 08:52:33', '2024-10-12 05:52:04', '2024-10-12 05:52:04', 1, 1, 'Admin', 'Admin'),
(3, 1, '00:00:00', '00:00:00', '2024-10-14', 'Present', 'Headache', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-12 05:53:04', '2024-10-12 05:53:04', '2024-10-12 05:53:04', '2024-10-12 05:53:04', 1, 1, 'Admin', 'Admin'),
(4, 1, '00:00:00', '00:00:00', '2024-10-16', 'Present', 'Headache', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-12 07:05:33', '2024-10-12 07:05:33', '2024-10-12 07:05:33', '2024-10-12 07:05:33', 1, 1, 'Admin', 'Admin'),
(5, 1, '00:00:00', '00:00:00', '2024-10-16', 'Present', 'Headache', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-12 07:06:13', '2024-10-12 07:06:13', '2024-10-12 07:06:13', '2024-10-12 07:06:13', 1, 1, 'Admin', 'Admin'),
(6, 1, '08:00:00', '17:00:00', '2024-10-14', 'Present', 'Headache', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-12 07:38:05', '2024-10-12 07:38:05', '2024-10-12 07:38:05', '2024-10-12 07:38:05', 1, 1, 'Admin', 'Admin'),
(7, 1, '08:00:00', '17:00:00', '2024-10-14', 'Present', 'Headache', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-12 08:49:50', '2024-10-12 08:49:50', '2024-10-12 08:49:50', '2024-10-12 08:49:50', 1, 1, 'Admin', 'Admin'),
(8, 4, '00:00:00', '00:00:00', '2024-10-14', 'Present', 'Headache', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-12 08:54:53', '2024-10-12 08:54:53', '2024-10-12 08:54:53', '2024-10-12 08:54:53', 1, 1, 'Admin', 'Admin');

-- --------------------------------------------------------

--
-- Table structure for table `benefits`
--

CREATE TABLE `benefits` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type_id` int(11) DEFAULT NULL COMMENT '1.remuneration\r\n2.fringe',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `benefits`
--

INSERT INTO `benefits` (`id`, `name`, `type_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'Bonus', NULL, '2024-12-07 04:03:37', '2024-12-07 06:37:44', '2024-12-07 04:03:37', '2024-12-07 04:03:37', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 'Seniority', NULL, '2024-12-07 04:07:24', '2024-12-07 04:07:24', '2024-12-07 04:07:24', '2024-12-07 04:07:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 'Life Insurance', NULL, '2024-12-07 04:07:43', '2024-12-07 04:07:43', '2024-12-07 04:07:43', '2024-12-07 04:07:43', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 'Other', NULL, '2024-12-07 06:06:57', '2024-12-07 06:32:23', '2024-12-07 06:06:57', '2024-12-07 06:06:57', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `benefit_categories`
--

CREATE TABLE `benefit_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `subs_id` blob NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `benefit_categories`
--

INSERT INTO `benefit_categories` (`id`, `name`, `subs_id`) VALUES
(1, 'Bonus', 0x1f70f792e749483492d8830538cc77e1),
(2, 'Seniority', 0x1f70f792e749483492d8830538cc77e1),
(3, 'Life Insurance', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `benefit_category`
--

CREATE TABLE `benefit_category` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `benefit_category`
--

INSERT INTO `benefit_category` (`id`, `name`, `subs_id`) VALUES
(1, 'Bonus', 0x1f70f792e749483492d8830538cc77e1),
(2, 'Seniority', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `benefit_disbursements`
--

CREATE TABLE `benefit_disbursements` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) NOT NULL,
  `benefit_id` int(11) NOT NULL,
  `target_month` int(11) DEFAULT NULL,
  `target_year` int(11) DEFAULT NULL,
  `withdraw_rate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `benefit_disbursements`
--

INSERT INTO `benefit_disbursements` (`id`, `emp_id`, `benefit_id`, `target_month`, `target_year`, `withdraw_rate`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 1, 1, 12, 2024, 70.00, '2024-12-05 07:43:37', '2024-12-05 07:43:37', '2024-12-05 07:43:37', '2024-12-05 07:43:37', NULL, NULL, NULL, NULL, NULL, '');

-- --------------------------------------------------------

--
-- Table structure for table `benefit_disburse_policies`
--

CREATE TABLE `benefit_disburse_policies` (
  `id` int(10) UNSIGNED NOT NULL,
  `benefit_id` int(11) NOT NULL,
  `target_month` int(11) DEFAULT NULL,
  `target_year` int(11) DEFAULT NULL,
  `withdraw_rate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `benefit_disburse_policies`
--

INSERT INTO `benefit_disburse_policies` (`id`, `benefit_id`, `target_month`, `target_year`, `withdraw_rate`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 1, 12, 2024, 50.00, '2024-12-06 09:14:27', '2024-12-09 06:02:44', '2024-12-06 09:14:27', '2024-12-06 09:14:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 2, 12, 2024, 100.00, '2024-12-06 09:14:47', '2024-12-09 06:13:56', '2024-12-06 09:14:47', '2024-12-06 09:14:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(7, 3, 1, 2025, 100.00, '2024-12-07 05:34:04', '2024-12-07 06:21:59', '2024-12-07 05:34:04', '2024-12-07 05:34:04', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `branch_changes`
--

CREATE TABLE `branch_changes` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `from_branch_id` int(11) DEFAULT NULL,
  `to_branch_id` int(11) DEFAULT NULL,
  `remarks` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branch_leaders`
--

CREATE TABLE `branch_leaders` (
  `branch_id` int(11) DEFAULT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `pos_rank` int(11) DEFAULT NULL,
  `start_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_user` varchar(150) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `check_points`
--

CREATE TABLE `check_points` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(350) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `check_points`
--

INSERT INTO `check_points` (`id`, `name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `category_id`) VALUES
(1, 'មួកសុវត្តិភាព', '2024-12-16 03:41:30', '2024-12-16 03:41:30', '2024-12-16 03:41:30', '2024-12-16 03:41:30', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(2, 'សៀវភៅកត់ត្រា', '2024-12-16 03:41:43', '2024-12-16 03:41:43', '2024-12-16 03:41:43', '2024-12-16 03:41:43', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(3, 'ID Card', '2024-12-16 03:41:52', '2024-12-16 03:41:52', '2024-12-16 03:41:52', '2024-12-16 03:41:52', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(4, 'អាវយឺត', '2024-12-16 03:42:03', '2024-12-16 03:42:03', '2024-12-16 03:42:03', '2024-12-16 03:42:03', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(5, 'អាវក្រៅ', '2024-12-16 03:42:13', '2024-12-16 03:42:13', '2024-12-16 03:42:13', '2024-12-16 03:42:13', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(6, 'ត្រាឈ្មោះ', '2024-12-16 03:42:25', '2024-12-16 03:42:25', '2024-12-16 03:42:25', '2024-12-16 03:42:25', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(7, 'ប្រគល់ស៊ីមកាត', '2024-12-16 03:42:35', '2024-12-16 03:42:35', '2024-12-16 03:42:35', '2024-12-16 03:42:35', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(8, 'ឯកសារកម្ចី', '2024-12-16 03:42:44', '2024-12-16 03:42:44', '2024-12-16 03:42:44', '2024-12-16 03:42:44', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(9, 'ផ្សេងៗ ចូររៀបរាប់៖', '2024-12-16 03:42:58', '2024-12-16 03:42:58', '2024-12-16 03:42:58', '2024-12-16 03:42:58', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(10, 'កាតាប', '2024-12-16 03:43:08', '2024-12-16 03:43:08', '2024-12-16 03:43:08', '2024-12-16 03:43:08', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(11, 'ត្រាក្រុមហ៊ុន', '2024-12-16 03:44:34', '2024-12-16 03:44:34', '2024-12-16 03:44:34', '2024-12-16 03:44:34', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(12, 'របាយការណ៍ផ្ទេរការងារចុងក្រោយ', '2024-12-16 03:44:45', '2024-12-16 03:44:45', '2024-12-16 03:44:45', '2024-12-16 03:44:45', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(13, 'កូនសោដែលជំពាក់៖ ការិយាល័យ, ទូដែក ,ទូដាក់ឯកសារ ។ល។', '2024-12-16 03:45:29', '2024-12-16 03:45:29', '2024-12-16 03:45:29', '2024-12-16 03:45:29', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(14, 'កុំព្យូទ័រ Laptop', '2024-12-16 03:45:39', '2024-12-16 03:45:39', '2024-12-16 03:45:39', '2024-12-16 03:45:39', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(15, 'ការទូទាត់ប្រាក់កម្ចី', '2024-12-16 03:45:48', '2024-12-16 03:45:48', '2024-12-16 03:45:48', '2024-12-16 03:45:48', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(16, 'ការផាកពិន័យលើកិច្ចសន្យាការងារ', '2024-12-16 03:46:02', '2024-12-16 03:46:02', '2024-12-16 03:46:02', '2024-12-16 03:46:02', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(17, 'ប្រាក់សំណងលើការកេងបន្លំ', '2024-12-16 03:46:12', '2024-12-16 03:46:12', '2024-12-16 03:46:12', '2024-12-16 03:46:12', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(18, 'ផ្សេងៗ ចូររៀបរាប់៖', '2024-12-16 03:46:22', '2024-12-16 03:46:22', '2024-12-16 03:46:22', '2024-12-16 03:46:22', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(19, 'គណនីអ៊ីមែលត្រូវបានដកចេញ', '2024-12-16 03:46:37', '2024-12-16 03:46:37', '2024-12-16 03:46:37', '2024-12-16 03:46:37', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(20, 'ការលុបចោលធានារ៉ាប់រង និងកាត', '2024-12-16 03:46:46', '2024-12-16 03:46:46', '2024-12-16 03:46:46', '2024-12-16 03:46:46', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(21, 'ការឈប់សម្រាកប្រចាំឆ្នាំ សល់ ឬជំពាក់', '2024-12-16 03:46:58', '2024-12-16 03:46:58', '2024-12-16 03:46:58', '2024-12-16 03:46:58', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(22, 'ប្រាក់សោធននិវត្តន៍៣%', '2024-12-16 03:47:08', '2024-12-16 03:47:08', '2024-12-16 03:47:08', '2024-12-16 03:47:08', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(23, 'ប្រាក់សោធននិវត្តន៍៥%', '2024-12-16 03:47:17', '2024-12-16 03:47:17', '2024-12-16 03:47:17', '2024-12-16 03:47:17', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(24, 'ប្រាក់បៀវត្ស ចំនួនថ្ងៃការងារ', '2024-12-16 03:47:27', '2024-12-16 03:47:27', '2024-12-16 03:47:27', '2024-12-16 03:47:27', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(25, 'ប្រាក់ជួលម៉ូតូ', '2024-12-16 03:47:35', '2024-12-16 03:47:35', '2024-12-16 03:47:35', '2024-12-16 03:47:35', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(26, 'ប្រាក់លើកទឹកចិត្ត', '2024-12-16 03:47:44', '2024-12-16 03:47:44', '2024-12-16 03:47:44', '2024-12-16 03:47:44', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(27, 'ជាប់កិច្ចសន្យាវគ្គបណ្តុះបណ្តាល', '2024-12-16 03:47:53', '2024-12-16 03:47:53', '2024-12-16 03:47:53', '2024-12-16 03:47:53', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(28, 'ផ្សេងៗ ចូររៀបរាប់៖', '2024-12-16 03:48:02', '2024-12-16 03:48:02', '2024-12-16 03:48:02', '2024-12-16 03:48:02', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(29, 'Asad', '2025-01-18 10:23:37', '2025-01-18 10:23:37', '2025-01-18 10:23:37', '2025-01-18 10:23:37', NULL, NULL, NULL, NULL, NULL, 0, 1),
(30, 'asdsadsad', '2025-01-18 10:23:42', '2025-01-18 10:23:42', '2025-01-18 10:23:42', '2025-01-18 10:23:42', NULL, NULL, NULL, NULL, NULL, 0, 1),
(31, 'sadsadsad', '2025-01-18 10:23:47', '2025-01-18 10:23:47', '2025-01-18 10:23:47', '2025-01-18 10:23:47', NULL, NULL, NULL, NULL, NULL, 0, 3),
(32, 'sdsaddsd', '2025-01-18 10:23:54', '2025-01-18 10:23:54', '2025-01-18 10:23:54', '2025-01-18 10:23:54', NULL, NULL, NULL, NULL, NULL, 0, 3),
(33, 'asdsadsadsd', '2025-01-18 10:23:59', '2025-01-18 10:23:59', '2025-01-18 10:23:59', '2025-01-18 10:23:59', NULL, NULL, NULL, NULL, NULL, 0, 3);

-- --------------------------------------------------------

--
-- Table structure for table `check_point_categories`
--

CREATE TABLE `check_point_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `check_point_categories`
--

INSERT INTO `check_point_categories` (`id`, `name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'បេឡាធិការ', '2024-12-10 06:53:31', '2024-12-10 06:53:31', '2024-12-10 06:53:31', '2024-12-10 06:53:31', NULL, NULL, NULL, NULL, NULL, ''),
(2, 'នាយកសាខា/ថ្នាក់គ្រប់គ្រងផ្ទាល់', '2024-12-10 06:53:31', '2024-12-10 06:53:31', '2024-12-10 06:53:31', '2024-12-10 06:53:31', NULL, NULL, NULL, NULL, NULL, ''),
(3, 'មន្រ្តីធនធានមនុស្ស', '2024-12-10 06:54:34', '2024-12-10 06:54:34', '2024-12-10 06:54:34', '2024-12-10 06:54:34', NULL, NULL, NULL, NULL, NULL, ''),
(4, 'យោបល់ផ្សេងទៀត៖', '2024-12-10 06:54:34', '2024-12-10 06:54:34', '2024-12-10 06:54:34', '2024-12-10 06:54:34', NULL, NULL, NULL, NULL, NULL, '');

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `code` varchar(10) NOT NULL,
  `name` varchar(50) NOT NULL,
  `symbol` varchar(5) NOT NULL,
  `symbol_after` tinyint(4) NOT NULL DEFAULT 0,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_date` time DEFAULT NULL,
  `decimal_points` int(11) DEFAULT 2,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `thousand_separator` varchar(3) DEFAULT ','
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `branch_id`, `code`, `name`, `symbol`, `symbol_after`, `create_date`, `create_user`, `create_uid`, `update_uid`, `update_user`, `update_date`, `decimal_points`, `created_at`, `updated_at`, `subs_id`, `thousand_separator`) VALUES
(1, 1, 'USD', 'American Dollar', '$', 0, '2024-07-27 07:21:32.826556', 'Samsethy', 1, NULL, NULL, NULL, 2, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, ','),
(2, 1, 'KHR', 'Khmer Riel', '៛', 0, '2024-07-27 07:21:32.826556', 'Samsethy', 1, NULL, NULL, NULL, 2, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, ',');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `shortcut` varchar(10) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `inactive` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `shortcut`, `description`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `inactive`) VALUES
(1, 'None', 'None', 'None', '2024-12-05 05:11:01', '2024-12-05 05:11:01', '2024-12-05 05:11:01', '2024-12-05 05:11:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(2, 'Human Resources', 'HR', 'Handles recruitment employee relations and organizational development', '2024-12-05 06:22:54', '2024-12-28 11:00:29', '2024-12-05 06:22:54', '2024-12-05 06:22:54', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(3, 'Finance', 'FIN', 'Manages the company’s finances budgets and investments', '2024-12-05 06:23:16', '2024-12-05 06:23:16', '2024-12-05 06:23:16', '2024-12-05 06:23:16', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(4, 'Information Technology', 'IT', 'Oversees the technology infrastructure and systems', '2024-12-05 06:23:33', '2024-12-05 06:23:33', '2024-12-05 06:23:33', '2024-12-05 06:23:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(5, 'Marketing', 'MKT', 'Focuses on promoting and branding the company’s products', '2024-12-05 06:23:47', '2024-12-05 06:23:47', '2024-12-05 06:23:47', '2024-12-05 06:23:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(6, 'Operations', 'OPS', 'Handles daytoday operations to ensure efficiency', '2024-12-05 06:24:01', '2024-12-05 06:24:01', '2024-12-05 06:24:01', '2024-12-05 06:24:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(7, 'Sales', 'SLS', 'Drives revenue through customer acquisition and retention', '2024-12-05 06:24:21', '2024-12-05 06:24:21', '2024-12-05 06:24:21', '2024-12-05 06:24:21', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(8, 'Security', 'SE', NULL, '2024-12-06 05:21:26', '2024-12-06 05:24:23', '2024-12-06 05:21:26', '2024-12-06 05:21:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(9, 'Environment', 'ENV', NULL, '2024-12-06 05:21:33', '2024-12-06 05:25:32', '2024-12-06 05:21:33', '2024-12-06 05:21:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0),
(10, 'asdf', 'asdf', 'asdfg', '2024-12-13 09:28:26', '2024-12-13 09:28:26', '2024-12-13 09:28:26', '2024-12-13 09:28:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `document_types`
--

CREATE TABLE `document_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `document_types`
--

INSERT INTO `document_types` (`id`, `name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'Other', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'ID Card', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Passport', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'CV', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'Contract', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', '2025-02-22 09:57:45', NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `edu_levels`
--

CREATE TABLE `edu_levels` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `edu_levels`
--

INSERT INTO `edu_levels` (`id`, `name`, `subs_id`, `branch_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`) VALUES
(1, 'High School', NULL, 1, '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', NULL, NULL, NULL, NULL),
(2, 'Associate Degree', NULL, 1, '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', NULL, NULL, NULL, NULL),
(3, 'Bachelor’s Degree', NULL, 1, '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', NULL, NULL, NULL, NULL),
(4, 'Master’s Degree', NULL, NULL, '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', NULL, NULL, NULL, NULL),
(5, 'Doctorate', NULL, NULL, '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', '2024-10-18 10:06:21', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `name_kh` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone_number` varchar(12) DEFAULT NULL,
  `sex` varchar(30) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `position_id` int(11) DEFAULT NULL,
  `salary` decimal(10,0) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `nssf_id` varchar(50) DEFAULT NULL,
  `nid` varchar(50) NOT NULL,
  `apply_payroll_tax` tinyint(4) DEFAULT 1 COMMENT '0. non tax\r\n1. tax\r\n',
  `status_id` int(11) NOT NULL COMMENT 'status_id: 10 = Active, 20 =Resigned, 21 = Terminated ',
  `photo_file_name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `code` varchar(11) DEFAULT NULL,
  `work_shift_id` int(11) DEFAULT NULL,
  `emp_type_id` int(11) NOT NULL,
  `marital_status` varchar(35) DEFAULT NULL,
  `spouse_name` varchar(150) DEFAULT NULL,
  `spouse_emp_id` int(11) DEFAULT NULL,
  `spouse_occ_code` varchar(30) DEFAULT NULL,
  `passport_number` varchar(30) DEFAULT NULL,
  `nationality_id` int(11) DEFAULT NULL,
  `birth_country_id` int(11) DEFAULT NULL,
  `birth_city_id` int(11) DEFAULT NULL,
  `passport_expiry_date` date DEFAULT NULL,
  `nid_expiry_date` date DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `last_rejoin_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `name`, `name_kh`, `email`, `phone_number`, `sex`, `date_of_birth`, `address`, `position_id`, `salary`, `joining_date`, `nssf_id`, `nid`, `apply_payroll_tax`, `status_id`, `photo_file_name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `code`, `work_shift_id`, `emp_type_id`, `marital_status`, `spouse_name`, `spouse_emp_id`, `spouse_occ_code`, `passport_number`, `nationality_id`, `birth_country_id`, `birth_city_id`, `passport_expiry_date`, `nid_expiry_date`, `currency_code`, `last_rejoin_date`) VALUES
(1, 'Sok San lola', 'Sok San', 'soksan@gmail.com', '098765432', 'M', '1990-01-01', 'Cambodia', 1, 10000000, '2024-09-01', '1234567234', '12345678', 0, 10, '0_file_06732d6dec6ac120241112_111134.png', '2024-11-12 04:17:34', '2025-02-09 04:53:24', '2024-11-12 04:17:34', '2024-11-12 04:17:34', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100015', 1, 3, 'Married', NULL, NULL, NULL, NULL, 14, NULL, 15, NULL, '2025-02-21', 'KHR', NULL),
(2, 'Lim Yoona', 'Lim Yoona', 'limyoona@gmail.com', '0912345679', 'F', '1995-02-02', 'Korea', 2, 5000000, '2024-09-01', '112345674', '123456798', 0, 10, '0_file_06732d7390665720241112_111105.png', '2024-11-12 04:19:05', '2024-11-12 04:19:05', '2024-11-12 04:19:05', '2024-11-12 04:19:05', 1, 1, 'Admin', 'Admin', 2, 0x1f70f792e749483492d8830538cc77e1, 'LC100016', 1, 3, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, 'KHR', NULL),
(3, 'Oh Lala', 'Oh Lala', 'ohlala@gmail.com', '091234563', 'M', '2003-03-03', 'Cambodia', 6, 5000000, '2024-09-10', '1234567766', '12345674123', 0, 10, '0_file_06732d79da678420241112_111145.png', '2024-11-12 04:20:45', '2024-11-12 04:20:45', '2024-11-12 04:20:45', '2024-11-12 04:20:45', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100017', 1, 3, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, 'KHR', NULL),
(4, 'Ling', 'Ling', 'ling@gmail.com', '0912345666', 'M', '2004-04-04', 'Cambodia', 6, 4500000, '2024-09-01', '12345672342', '123456712345', 1, 10, '0_file_06732d7f4eb98c20241112_111112.png', '2024-11-12 04:22:12', '2025-02-03 05:50:19', '2024-11-12 04:22:12', '2024-11-12 04:22:12', 1, 1, 'Admin', 'Admin', 2, 0x1f70f792e749483492d8830538cc77e1, 'LC100018', 1, 3, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, 'KHR', NULL),
(5, 'Jhonshon', 'Jhonshon', 'jhonshon@gmail.com', '0912345688', 'M', '1995-05-05', 'USA', 8, 4000000, '2024-10-10', '1234567898777', '123456784', 0, 10, '0_file_06732d854141cf20241112_111148.png', '2024-11-12 04:23:48', '2024-11-12 04:23:48', '2024-11-12 04:23:48', '2024-11-12 04:23:48', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100019', 1, 3, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, 'KHR', NULL),
(6, 'Kim Nana', 'Kim Nana', 'kimnana@gmail.com', '091234556', 'F', '1997-07-27', 'Cambodian', 4, 2000000, '2024-09-01', '12345674651', '123456783', 0, 20, '0_file_06732d8ba6d56a20241112_111130.png', '2024-11-12 04:25:30', '2024-11-12 04:25:30', '2024-11-12 04:25:30', '2024-11-12 04:25:30', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100020', 1, 2, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, 'KHR', NULL),
(7, 'Ko ko', 'Ko ko111', 'koko@gmail.com', '0912345633', 'M', '1997-07-27', 'Cambodia', 6, 4000000, '2024-11-05', '12345687654', '1234567234', 0, 10, '0_file_06732d9352c8dd20241112_111133.png', '2024-11-12 04:27:33', '2025-02-09 04:46:36', '2024-11-12 04:27:33', '2024-11-12 04:27:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100021', 1, 3, 'Married', NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, '2025-02-22', 'KHR', NULL),
(8, 'Willam Jame', 'Willam Jame', 'willamjame@gmail.com', '0912345623', 'O', '2002-01-01', 'USA', 8, 4000000, '2024-12-01', '12345677667', '123456781', 0, 10, '0_file_06732db8b2194d20241112_111131.png', '2024-11-12 04:37:31', '2024-11-12 04:37:31', '2024-11-12 04:37:31', '2024-11-12 04:37:31', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100022', 1, 3, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, 'KHR', NULL),
(10, 'Jack', 'Jack', 'jack@gmail.com', '0912345334', 'M', '1999-01-01', 'USA', 8, 1000000, '2024-10-10', '12345677653', '123456766', 0, 10, '0_file_06733273f6b64720241112_051131.png', '2024-11-12 10:00:31', '2025-06-03 03:24:42', '2024-11-12 10:00:31', '2024-11-12 10:00:31', 1, 1, 'Admin', 'Admin', 2, 0x1f70f792e749483492d8830538cc77e1, 'LC100024', 1, 3, 'Single', NULL, NULL, NULL, '12345679800', 14, NULL, 15, '2025-02-20', '2025-02-13', 'KHR', NULL),
(11, 'Keo Bona', 'Keo Bona', 'keobona@gmail.com', '091234523', 'M', '2001-01-01', 'Cambodia', 5, 6000000, '2024-12-10', '12345672342', '123456776', 0, 10, '0_file_067340e30f29e920241113_091152.png', '2024-11-13 02:25:52', '2024-11-13 02:25:52', '2024-11-13 02:25:52', '2024-11-13 02:25:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100025', 1, 2, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, 'KHR', NULL),
(12, 'Mey Mey', 'Mey Mey', 'meymey@gmail.com', '091234532', 'F', '2002-02-10', 'Cambodia', 8, 1000000, '2024-12-10', '12345677668', '123456732', 0, 10, '0_file_0675a3ff99da2e20241212_081225.png', '2024-11-29 02:46:24', '2025-02-09 04:43:07', '2024-11-29 02:46:24', '2024-11-29 02:46:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100026', 1, 3, 'Single', NULL, NULL, NULL, NULL, 14, NULL, 15, NULL, '2025-02-20', 'KHR', NULL),
(13, 'Kim Dara111', 'គីម តារា', 'kimdara@gmail.com', '0912387654', 'M', '1991-01-01', 'Takeo Cambodia', 7, 4000000, '2025-01-01', '123456776522', '12345678221', 0, 10, '0_file_06783e76dc86db20250112_110149.png', '2024-12-09 08:10:01', '2025-02-09 04:52:24', '2024-12-09 08:10:01', '2024-12-09 08:10:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100027', 1, 3, 'Married', 'Srey Sros', NULL, 'Teacher', NULL, 14, NULL, 18, NULL, '2025-02-12', 'KHR', NULL),
(16, 'Sok San', 'លីង', 'asdfg', '06543212', 'M', '2001-01-01', 'werty', 4, 45456456, '2024-11-21', '12345677653', '12345678234', 0, 10, '0_file_067b4b2577e6bc20250218_110223.png', '2024-12-13 08:11:08', '2025-06-03 01:50:27', '2024-12-13 08:11:08', '2024-12-13 08:11:08', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'LC100036', 2, 3, 'Single', NULL, NULL, NULL, NULL, 14, NULL, 15, NULL, '2025-01-17', 'KHR', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employees_bonus`
--

CREATE TABLE `employees_bonus` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_code_control`
--

CREATE TABLE `employee_code_control` (
  `id` int(10) UNSIGNED NOT NULL,
  `branch_id` int(11) NOT NULL,
  `last_id` int(11) DEFAULT NULL,
  `prefix` varchar(10) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `employee_code_control`
--

INSERT INTO `employee_code_control` (`id`, `branch_id`, `last_id`, `prefix`, `subs_id`) VALUES
(1, 1, 18, 'EM', 0x1f70f792e749483492d8830538cc77e1),
(3, 1, 7, 'emp', 0x1f70f792e749483492d8830538cc77e1),
(4, 1, 36, 'LC', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employee_Log`
--

CREATE TABLE `employee_Log` (
  `id` int(11) NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `action_name` varchar(100) DEFAULT NULL,
  `description` varchar(350) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_user` varchar(100) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee_Log`
--

INSERT INTO `employee_Log` (`id`, `emp_id`, `action_name`, `description`, `create_uid`, `update_uid`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_user`, `update_user`, `subs_id`, `branch_id`) VALUES
(1, 16, 'change_joining_date', 'Admin changed joining date from 2024-11-19 to 2024-11-21 at 2025-02-03 13:16:38', 1, 1, '2025-02-03 06:16:38', '2025-02-03 06:16:38', '2025-02-03 06:16:38', '2025-02-03 06:16:38', 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1),
(2, 1, 'change_work_shift', 'Admin changed workshift for staff LC100015 at 2025-02-08 14:12:20', 1, 1, '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1),
(3, 3, 'change_work_shift', 'Admin changed workshift for staff Sok San( LC100036) from 3 to 1 at 2025-02-08 15:10:42', 1, 1, '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1),
(4, 4, 'change_work_shift', 'Admin changed workshift for staff Sok San( LC100036) from 1 to 2 at 2025-02-08 15:20:58', 1, 1, '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `employee_statuses`
--

CREATE TABLE `employee_statuses` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `status_code` varchar(20) NOT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee_statuses`
--

INSERT INTO `employee_statuses` (`id`, `name`, `status_code`, `subs_id`) VALUES
(10, 'Active', 'Active', 0x1f70f792e749483492d8830538cc77e1),
(20, 'Resigned', 'Resigned', 0x1f70f792e749483492d8830538cc77e1),
(21, 'Terminated', 'Terminated', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_attendances`
--

CREATE TABLE `emp_attendances` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(10) UNSIGNED NOT NULL,
  `scan_time` varchar(50) DEFAULT NULL,
  `scan_action` varchar(30) DEFAULT NULL,
  `attendance_date` date DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `action_type` varchar(35) DEFAULT NULL,
  `session` varchar(10) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `work_shift_id` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_attendances`
--

INSERT INTO `emp_attendances` (`id`, `emp_id`, `scan_time`, `scan_action`, `attendance_date`, `remarks`, `action_type`, `session`, `subs_id`, `branch_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `work_shift_id`) VALUES
(1, 16, '08:00:00', 'Checkin', '2024-11-29', 'Present', 'Checkin', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 04:11:53', '2024-11-29 04:11:53', '2024-11-29 04:11:53', '2024-11-29 04:11:53', 1, 1, 'Admin', 'Admin', 1),
(2, 15, '08:20:00', 'Checkin', '2024-11-29', 'Late', 'Checkin', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 04:13:04', '2024-11-29 04:13:04', '2024-11-29 04:13:04', '2024-11-29 04:13:04', 1, 1, 'Admin', 'Admin', 1),
(3, 14, '08:00:00', 'Checkin', '2024-11-30', 'attendance for employee', 'Checkin', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-30 05:18:45', '2024-11-30 05:18:45', '2024-11-30 05:18:45', '2024-11-30 05:18:45', 1, 1, 'Admin', 'Admin', 1),
(4, 14, '12:00:00', 'Checkout', '2024-11-30', 'attendance for employee', 'Checkout', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-30 07:52:42', '2024-11-30 07:52:42', '2024-11-30 07:52:42', '2024-11-30 07:52:42', 1, 1, 'Admin', 'Admin', 1),
(5, 14, '13:00:00', 'Checkin', '2024-11-01', 'attendance for employee', 'Checkin', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-30 09:34:07', '2024-11-30 09:34:07', '2024-11-30 09:34:07', '2024-11-30 09:34:07', 1, 1, 'Admin', 'Admin', 1),
(6, 6, '08:00:00', 'Check In', '2024-12-02', 'attendance for employee', 'Check In', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-02 02:05:38', '2024-12-02 02:05:38', '2024-12-02 02:05:38', '2024-12-02 02:05:38', 1, 1, 'Admin', 'Admin', 1),
(7, 6, '12:00:00', 'Check Out', '2024-12-02', 'attendance for employee', 'Check Out', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-02 02:06:30', '2024-12-02 02:06:30', '2024-12-02 02:06:30', '2024-12-02 02:06:30', 1, 1, 'Admin', 'Admin', 1),
(8, 6, '13:00:00', 'Check In', '2024-12-02', 'attendance for employee', 'Check In', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-02 02:06:46', '2024-12-02 02:06:46', '2024-12-02 02:06:46', '2024-12-02 02:06:46', 1, 1, 'Admin', 'Admin', 1),
(9, 6, '17:00:00', 'Check Out', '2024-12-02', 'attendance for employee', 'Check Out', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-02 02:07:01', '2024-12-02 02:07:01', '2024-12-02 02:07:01', '2024-12-02 02:07:01', 1, 1, 'Admin', 'Admin', 1),
(10, 16, '05:00:00', 'Check Out', '2024-12-02', 'attendance for employee', 'Check Out', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-02 02:18:42', '2024-12-02 02:18:42', '2024-12-02 02:18:42', '2024-12-02 02:18:42', 1, 1, 'Admin', 'Admin', 1),
(11, 1, '00:00:00', NULL, '2024-12-11', NULL, 'Check In', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-11 01:54:14', '2024-12-11 01:54:14', '2024-12-11 01:54:14', '2024-12-11 01:54:14', 1, 1, 'Admin', 'Admin', 1),
(12, 1, '00:00:00', 'asdfgh', '2024-12-13', 'sdfgh', 'Check In', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-13 08:57:00', '2024-12-13 08:57:00', '2024-12-13 08:57:00', '2024-12-13 08:57:00', 1, 1, 'Admin', 'Admin', 1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_benefits`
--

CREATE TABLE `emp_benefits` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) NOT NULL,
  `benefit_id` int(11) DEFAULT NULL,
  `tax_option_id` int(11) DEFAULT NULL COMMENT '1.taxible\r\n2.none tax\r\n3.flat rate',
  `flat_tax_rate` decimal(10,0) DEFAULT 0,
  `effective_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `amount` decimal(10,2) DEFAULT 0.00,
  `balance` decimal(10,2) DEFAULT 0.00,
  `remarks` varchar(250) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `last_disburse_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_benefits`
--

INSERT INTO `emp_benefits` (`id`, `emp_id`, `benefit_id`, `tax_option_id`, `flat_tax_rate`, `effective_date`, `amount`, `balance`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `currency_code`, `last_disburse_id`) VALUES
(2, 2, 1, 2, 0, '0000-00-00 00:00:00', 100000.00, 0.00, NULL, '2024-12-05 07:40:13', '2024-12-06 02:13:17', '2024-12-05 07:40:13', '2024-12-06 02:13:17', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 7, 1, 3, 20, '0000-00-00 00:00:00', 100000.00, 0.00, NULL, '2024-12-05 07:40:20', '2024-12-06 04:55:48', '2024-12-05 07:40:20', '2024-12-06 04:55:48', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 1, 2, 1, 0, '2025-06-02 17:00:00', 200000.00, 0.00, NULL, '2024-12-07 03:39:59', '2025-06-03 03:44:07', '2024-12-07 03:39:59', '2025-06-03 03:44:07', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `emp_bonuses`
--

CREATE TABLE `emp_bonuses` (
  `id` int(10) UNSIGNED NOT NULL,
  `benefit_id` int(11) NOT NULL,
  `bonus_type` varchar(50) DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_bonuses`
--

INSERT INTO `emp_bonuses` (`id`, `benefit_id`, `bonus_type`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 1, NULL, 'Bonus of November 2024', '2024-10-29 08:55:33', '2024-11-29 03:37:51', '2024-10-29 08:55:33', '2024-11-29 03:37:51', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 4, NULL, 'Bonus of November', '2024-10-29 09:07:00', '2024-11-29 03:44:11', '2024-10-29 09:07:00', '2024-11-29 03:44:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 6, NULL, 'Bonus of November 2024', '2024-11-27 10:13:53', '2024-11-27 10:13:53', '2024-11-27 10:13:53', '2024-11-27 10:13:53', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 7, NULL, 'Bonus Of November 2024', '2024-11-28 06:05:49', '2024-11-28 06:05:49', '2024-11-28 06:05:49', '2024-11-28 06:05:49', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_branches`
--

CREATE TABLE `emp_branches` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `promo_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `effective_date` date NOT NULL,
  `remarks` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `to_branch_id` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_branches`
--

INSERT INTO `emp_branches` (`id`, `emp_id`, `promo_id`, `branch_id`, `effective_date`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `subs_id`, `to_branch_id`) VALUES
(1, 10, 28, 2, '2024-11-30', NULL, '2024-11-29 03:47:54', '2024-11-29 03:47:54', '2024-11-29 03:47:54', '2024-11-29 03:47:54', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, NULL),
(2, 13, 33, 2, '2025-01-01', 'move to other branch', '2024-12-13 03:34:07', '2024-12-13 03:34:07', '2024-12-13 03:34:07', '2024-12-13 03:34:07', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, NULL),
(3, 16, 41, 1, '2025-02-08', 'dsfdsfdsf', '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 2),
(4, 13, 45, 1, '2025-02-08', 'dsfdsfdsf', '2025-02-08 08:07:23', '2025-02-08 08:07:23', '2025-02-08 08:07:23', '2025-02-08 08:07:23', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1),
(5, 16, 46, 1, '2025-02-08', NULL, '2025-02-08 08:08:34', '2025-02-08 08:08:34', '2025-02-08 08:08:34', '2025-02-08 08:08:34', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1),
(6, 16, 47, 1, '2025-02-08', 'sdfdsfsd', '2025-02-08 08:10:35', '2025-02-08 08:10:35', '2025-02-08 08:10:35', '2025-02-08 08:10:35', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 2),
(7, 16, 48, 1, '2025-02-08', 'sdfdsfsd', '2025-02-08 08:10:36', '2025-02-08 08:10:36', '2025-02-08 08:10:36', '2025-02-08 08:10:36', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 2),
(8, 16, 49, 1, '2025-02-08', 'sdfdsfsd', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 2),
(9, 16, 50, 1, '2025-02-08', 'fdsfdsf', '2025-02-08 08:20:47', '2025-02-08 08:20:47', '2025-02-08 08:20:47', '2025-02-08 08:20:47', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1),
(10, 16, 51, 1, '2025-02-08', 'fdsfdsf', '2025-02-08 08:20:54', '2025-02-08 08:20:54', '2025-02-08 08:20:54', '2025-02-08 08:20:54', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1),
(11, 16, 52, 1, '2025-02-08', 'fdsfdsf', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_documents`
--

CREATE TABLE `emp_documents` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `description` varchar(150) DEFAULT NULL,
  `document_type_id` int(11) DEFAULT NULL,
  `file_name` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_documents`
--

INSERT INTO `emp_documents` (`id`, `emp_id`, `description`, `document_type_id`, `file_name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 13, 'Payroll', NULL, '0_675aa32a02751_20241212_031238.pdf', '2024-12-12 08:47:38', '2024-12-12 08:47:38', '2024-12-12 08:47:38', '2024-12-12 08:47:38', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 13, 'Picture', NULL, '0_675aa38310e86_20241212_031207.jpg', '2024-12-12 08:49:07', '2024-12-12 08:49:07', '2024-12-12 08:49:07', '2024-12-12 08:49:07', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 13, 'Sok San', NULL, '0_675b949270111_20241213_081238.pdf', '2024-12-13 01:57:38', '2024-12-13 01:57:38', '2024-12-13 01:57:38', '2024-12-13 01:57:38', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, 16, 'Sok San', NULL, '0_675ce1df086bf_20241214_081243.xlsx', '2024-12-14 01:39:43', '2024-12-14 01:39:43', '2024-12-14 01:39:43', '2024-12-14 01:39:43', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_educations`
--

CREATE TABLE `emp_educations` (
  `id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `period` varchar(50) DEFAULT NULL,
  `start_year` int(11) DEFAULT NULL,
  `finish_year` int(11) DEFAULT NULL,
  `major` varchar(150) DEFAULT NULL,
  `diploma` varchar(150) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `edu_level_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_educations`
--

INSERT INTO `emp_educations` (`id`, `emp_id`, `school_id`, `period`, `start_year`, `finish_year`, `major`, `diploma`, `subs_id`, `branch_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `edu_level_id`) VALUES
(1, 1, 1, '4 Years', NULL, NULL, 'ITE', '2019', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-18 10:11:48', '2024-10-18 10:11:48', '2024-10-18 10:11:48', '2024-10-18 10:11:48', 1, 1, 'Admin', 'Admin', 3),
(2, 2, 1, '4 Years', NULL, NULL, 'ITE', '2019', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-19 01:47:39', '2024-10-19 01:47:39', '2024-10-19 01:47:39', '2024-10-19 01:47:39', 1, 1, 'Admin', 'Admin', 3),
(3, 10, 1, '4 Years', NULL, NULL, 'Account', '2019', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-25 03:26:07', '2024-10-25 03:26:07', '2024-10-25 03:26:07', '2024-10-25 03:26:07', 1, 1, 'Admin', 'Admin', 3),
(4, 10, 1, '4 Years', NULL, NULL, 'Account', '2019', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-25 05:10:18', '2024-10-25 05:10:18', '2024-10-25 05:10:18', '2024-10-25 05:10:18', 1, 1, 'Admin', 'Admin', 4),
(5, 12, 1, '2020-2024', 2020, 2024, 'ITE', '2017', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-02 08:26:22', '2024-12-02 08:26:22', '2024-12-02 08:26:22', '2024-12-02 08:26:22', 1, 1, 'Admin', 'Admin', 4),
(6, 13, 1, '2020-2024', 2020, 2024, 'ITE', '2017', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-10 03:53:31', '2024-12-10 03:53:31', '2024-12-10 03:53:31', '2024-12-10 03:53:31', 1, 1, 'Admin', 'Admin', 3),
(9, 16, 1, '2023-', 2020, 2025, 'ITE', 'ITE', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-13 08:40:39', '2025-01-19 05:37:00', '2024-12-13 08:40:39', '2024-12-13 08:40:39', 1, 1, 'Admin', 'Admin', 3),
(10, 16, 2, '2025 until now', 2025, NULL, 'Economics', 'Economics', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-01-19 05:04:54', '2025-01-19 07:32:56', '2025-01-19 05:04:54', '2025-01-19 05:04:54', 1, 1, 'Admin', 'Admin', 3),
(11, 16, 2, '2024 until now', 2024, NULL, 'sadsadasdsd', 'sdfsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-01-19 07:15:53', '2025-01-19 07:32:37', '2025-01-19 07:15:53', '2025-01-19 07:15:53', 1, 1, 'Admin', 'Admin', 3),
(12, 16, 2, '2023 to 2028', 2023, 2028, 'sdfdsf', 'sdfsdfsdf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-01-19 07:28:56', '2025-01-19 07:30:22', '2025-01-19 07:28:56', '2025-01-19 07:28:56', 1, 1, 'Admin', 'Admin', 2);

-- --------------------------------------------------------

--
-- Table structure for table `emp_events`
--

CREATE TABLE `emp_events` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `impact` varchar(100) DEFAULT NULL,
  `event_date` date NOT NULL,
  `remarks` varchar(400) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_events`
--

INSERT INTO `emp_events` (`id`, `emp_id`, `event_id`, `impact`, `event_date`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 1, 1, 'Positive', '2024-11-29', 'Bonus of November 2024', '2024-11-29 03:37:51', '2024-11-29 03:37:51', '2024-11-29 03:37:51', '2024-11-29 03:37:51', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 3, 2, 'Positive', '2024-11-29', '2 month', '2024-11-29 03:40:27', '2024-11-29 03:40:27', '2024-11-29 03:40:27', '2024-11-29 03:40:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 4, 1, 'Positive', '2024-11-29', 'បសស', '2024-11-29 03:41:16', '2024-11-29 03:41:16', '2024-11-29 03:41:16', '2024-11-29 03:41:16', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 4, 3, 'Positive', '2024-11-29', 'បសស', '2024-11-29 03:42:06', '2024-11-29 03:42:06', '2024-11-29 03:42:06', '2024-11-29 03:42:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 4, 3, 'Positive', '2024-11-29', 'បសស', '2024-11-29 03:42:29', '2024-11-29 03:42:29', '2024-11-29 03:42:29', '2024-11-29 03:42:29', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 2, 1, 'Positive', '2024-11-29', 'Bonus of November', '2024-11-29 03:44:11', '2024-11-29 03:44:11', '2024-11-29 03:44:11', '2024-11-29 03:44:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(7, 10, 4, 'Positive', '2024-11-29', NULL, '2024-11-29 03:47:54', '2024-11-29 03:47:54', '2024-11-29 03:47:54', '2024-11-29 03:47:54', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, 9, 5, 'Positive', '2024-11-29', NULL, '2024-11-29 03:55:11', '2024-11-29 03:55:11', '2024-11-29 03:55:11', '2024-11-29 03:55:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(9, 9, 6, 'Positive', '2024-11-29', NULL, '2024-11-29 03:57:52', '2024-11-29 03:57:52', '2024-11-29 03:57:52', '2024-11-29 03:57:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(10, 1, 7, 'Positive', '2024-12-07', '', '2024-12-07 03:39:59', '2024-12-07 03:39:59', '2024-12-07 03:39:59', '2024-12-07 03:39:59', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(11, 1, 7, 'Positive', '2024-12-07', '', '2024-12-07 03:40:19', '2024-12-07 03:40:19', '2024-12-07 03:40:19', '2024-12-07 03:40:19', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(12, 1, 8, 'Positive', '2024-12-07', '', '2024-12-07 03:42:23', '2024-12-07 03:42:23', '2024-12-07 03:42:23', '2024-12-07 03:42:23', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(13, 13, 4, 'Positive', '2024-12-13', NULL, '2024-12-13 03:34:07', '2024-12-13 03:34:07', '2024-12-13 03:34:07', '2024-12-13 03:34:07', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(14, 5, 5, 'Positive', '2024-12-13', NULL, '2024-12-13 03:35:01', '2024-12-13 03:35:01', '2024-12-13 03:35:01', '2024-12-13 03:35:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(15, 5, 6, 'Positive', '2024-12-13', NULL, '2024-12-13 03:35:49', '2024-12-13 03:35:49', '2024-12-13 03:35:49', '2024-12-13 03:35:49', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(16, 1, 7, 'Positive', '2024-12-13', 'qwe', '2024-12-13 09:04:50', '2024-12-13 09:04:50', '2024-12-13 09:04:50', '2024-12-13 09:04:50', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(17, 12, 9, 'Neutral', '2024-12-13', 'werty', '2024-12-13 10:19:34', '2024-12-13 10:19:34', '2024-12-13 10:19:34', '2024-12-13 10:19:34', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(18, 3, 9, 'Neutral', '2024-12-13', 'Late', '2024-12-13 10:22:20', '2024-12-13 10:22:20', '2024-12-13 10:22:20', '2024-12-13 10:22:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(19, 4, 10, 'Positive', '2025-02-03', 'cdsfsdf', '2025-02-03 05:50:19', '2025-02-03 05:50:19', '2025-02-03 05:50:19', '2025-02-03 05:50:19', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(20, 16, 11, 'Positive', '2025-02-08', NULL, '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(21, 16, 5, 'Positive', '2025-02-08', NULL, '2025-02-08 07:18:23', '2025-02-08 07:18:23', '2025-02-08 07:18:23', '2025-02-08 07:18:23', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(22, 16, 4, 'Positive', '2025-02-08', NULL, '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(23, 16, 5, 'Positive', '2025-02-08', NULL, '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(24, 16, 4, 'Positive', '2025-02-08', NULL, '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(25, 16, 5, 'Positive', '2025-02-08', NULL, '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(26, 16, 6, 'Positive', '2025-02-08', NULL, '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(27, 16, 11, 'Positive', '2025-02-08', NULL, '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(28, 16, 4, 'Positive', '2025-02-08', NULL, '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(29, 16, 5, 'Positive', '2025-02-08', NULL, '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(30, 16, 6, 'Positive', '2025-02-08', NULL, '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(31, 16, 11, 'Positive', '2025-02-08', NULL, '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_experiences`
--

CREATE TABLE `emp_experiences` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) NOT NULL,
  `organization_id` int(11) NOT NULL,
  `position_id` int(11) DEFAULT NULL,
  `period` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` varchar(300) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `update_user` varchar(100) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `create_uid` bigint(20) UNSIGNED DEFAULT NULL,
  `update_uid` bigint(20) UNSIGNED DEFAULT NULL,
  `position` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_experiences`
--

INSERT INTO `emp_experiences` (`id`, `emp_id`, `organization_id`, `position_id`, `period`, `start_date`, `end_date`, `description`, `branch_id`, `create_user`, `created_at`, `updated_at`, `update_user`, `subs_id`, `create_uid`, `update_uid`, `position`) VALUES
(1, 4, 2, 3, 'Full-time', '2022-01-01', '2023-06-01', 'Worked as a senior software developer okay okay', 1, 'Admin', '2024-10-18 04:14:46', '2024-10-18 06:09:50', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(2, 2, 2, 3, 'Full-time', '2022-01-01', '2023-06-01', 'Worked as a senior software developer 1', 1, 'Admin', '2024-10-18 04:33:22', '2024-10-18 04:33:22', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(4, 4, 2, 3, 'Full-time', '2022-01-01', '2023-06-01', 'Worked as a senior software developer 3', 1, 'Admin', '2024-10-18 04:33:43', '2024-10-18 04:33:43', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(5, 4, 2, 3, 'Full-time', '2022-01-01', '2023-06-01', 'Worked as a senior software developer okay nob', 1, 'Admin', '2024-10-18 06:10:31', '2024-10-18 06:10:31', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(6, 5, 1, 4, '2 years', '2024-10-18', '2025-01-01', 'software is the best skill for developer', 1, 'Admin', '2024-10-18 06:47:33', '2024-10-18 09:44:04', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(7, 5, 1, 8, '1 month', '2024-10-01', '2024-10-31', 'internship', 1, 'Admin', '2024-10-18 07:54:25', '2024-10-18 07:54:25', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(8, 1, 1, 6, '1 month', '2024-10-01', '2024-10-31', 'javascript  html', 1, 'Admin', '2024-10-18 08:38:24', '2024-10-18 08:38:24', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(10, 7, 2, 8, 'Saepe omnis cupidita', '1990-02-27', '1999-03-31', 'Qui amet veritatis', 1, 'Admin', '2024-10-18 09:34:52', '2024-10-18 09:35:19', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(11, 5, 1, 6, '2 months', '2024-08-01', '2024-10-31', 'software is the best skill for developer', 1, 'Admin', '2024-10-19 01:33:28', '2024-10-19 01:33:28', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(12, 5, 2, 2, 'Ut aliquid tenetur i', '1994-09-06', '2018-09-28', 'Perspiciatis deleni', 1, 'Admin', '2024-10-19 02:06:02', '2024-10-19 02:06:02', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(14, 1, 1, 3, '4 weeks', '2024-10-04', '2024-10-09', 'javascript', 1, 'Admin', '2024-10-19 02:50:45', '2024-10-19 02:50:45', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(15, 6, 2, 3, '4 weeks', '2024-10-02', '2024-10-23', 'javascript  html', 1, 'Admin', '2024-10-19 02:52:29', '2024-10-19 02:52:29', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(16, 3, 1, 1, '1 month', '2024-10-01', '2024-10-31', 'testing', 1, 'Admin', '2024-10-19 02:59:12', '2024-10-19 02:59:12', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(18, 5, 2, 1, '12 years', '1997-09-05', '2010-08-10', 'CEO of APD Bank', 1, 'Admin', '2024-10-19 04:16:11', '2024-10-19 04:16:11', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(19, 5, 1, 16, '3 years', '2022-01-01', '2024-10-31', 'Debitis est expedit', 1, 'Admin', '2024-10-19 04:42:50', '2024-10-19 04:42:50', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(20, 5, 1, 1, '1 years', '2002-10-20', '2004-10-24', 'Aut est expedita au', 1, 'Admin', '2024-10-22 01:56:21', '2024-10-22 01:56:21', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(21, 18, 2, 3, '1 month', '2024-10-22', '2024-11-30', 'web developer', 1, 'Admin', '2024-10-22 07:19:07', '2024-10-22 07:19:07', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(22, 10, 1, 4, '3 month', '2024-07-25', '2024-10-25', 'Internship', 1, 'Admin', '2024-10-25 03:36:27', '2024-10-25 03:36:27', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1, NULL),
(23, 12, 1, 6, '3 month', '2024-08-01', '2024-11-01', 'Internship', 1, NULL, '2024-12-02 08:27:18', '2024-12-02 08:27:18', NULL, NULL, NULL, NULL, NULL),
(24, 13, 1, 6, '1 year ', '2023-01-01', '2024-12-12', NULL, 1, NULL, '2024-12-10 04:04:56', '2024-12-10 04:04:56', NULL, NULL, NULL, NULL, NULL),
(25, 16, 1, 1, '16-Dec-2024 to 19-Feb-2025', '2024-12-16', '2025-02-19', 'do something there', 1, NULL, '2024-12-13 08:39:09', '2025-01-19 06:36:01', 'Admin', NULL, NULL, 1, 'Credit Officer'),
(26, 16, 2, 3, '15-Dec-2024 to 21-Mar-2025', '2024-12-15', '2025-03-21', 'asdsadsa', NULL, 'Admin', '2025-01-19 06:23:22', '2025-01-19 06:36:12', 'Admin', NULL, 1, 1, 'Credit Officer');

-- --------------------------------------------------------

--
-- Table structure for table `emp_life_insurances`
--

CREATE TABLE `emp_life_insurances` (
  `id` int(11) NOT NULL,
  `benefit_id` int(11) NOT NULL,
  `life_insurance_type` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_life_insurances`
--

INSERT INTO `emp_life_insurances` (`id`, `benefit_id`, `life_insurance_type`, `start_date`, `end_date`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 3, NULL, '2024-11-29', '2024-11-30', 'បសស', '2024-11-29 03:42:06', '2024-11-29 03:42:29', '2024-11-29 03:42:06', '2024-11-29 03:42:29', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_movements`
--

CREATE TABLE `emp_movements` (
  `id` int(10) UNSIGNED NOT NULL,
  `movement_name` varchar(100) DEFAULT NULL,
  `seniority_payment` int(11) DEFAULT NULL,
  `promotion` int(11) DEFAULT NULL,
  `warning_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emp_positions`
--

CREATE TABLE `emp_positions` (
  `id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `promo_id` int(11) NOT NULL,
  `position_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `to_position_id` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_positions`
--

INSERT INTO `emp_positions` (`id`, `emp_id`, `promo_id`, `position_id`, `start_date`, `remarks`, `subs_id`, `branch_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `to_position_id`) VALUES
(1, 9, 31, 18, '2024-12-01', 'change to other position', 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 03:55:11', '2024-11-29 03:55:11', '2024-11-29 03:55:11', '2024-11-29 03:55:11', 1, 1, 'Admin', 'Admin', NULL),
(2, 16, 37, 1, '2025-02-11', 'asdsadsdf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 07:18:23', '2025-02-08 07:18:23', '2025-02-08 07:18:23', '2025-02-08 07:18:23', 1, 1, 'Admin', 'Admin', 5),
(3, 16, 41, 5, '2025-02-08', 'sdfdsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', 1, 1, 'Admin', 'Admin', 7),
(4, 16, 42, 7, '2025-02-08', 'sfdsfdsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:05:06', '2025-02-08 08:05:06', '2025-02-08 08:05:06', '2025-02-08 08:05:06', 1, 1, 'Admin', 'Admin', 7),
(5, 16, 43, 7, '2025-02-08', 'sfdsfdsfdfsdfdf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:05:15', '2025-02-08 08:05:15', '2025-02-08 08:05:15', '2025-02-08 08:05:15', 1, 1, 'Admin', 'Admin', 7),
(6, 16, 44, 7, '2025-02-08', 'sfdsfdsfdfsdfdf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:05:24', '2025-02-08 08:05:24', '2025-02-08 08:05:24', '2025-02-08 08:05:24', 1, 1, 'Admin', 'Admin', 4),
(7, 13, 45, 6, '2025-02-08', 'sdfdsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:07:23', '2025-02-08 08:07:23', '2025-02-08 08:07:23', '2025-02-08 08:07:23', 1, 1, 'Admin', 'Admin', 7),
(8, 16, 46, 4, '2025-02-08', '23424', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:08:34', '2025-02-08 08:08:34', '2025-02-08 08:08:34', '2025-02-08 08:08:34', 1, 1, 'Admin', 'Admin', 7),
(9, 16, 47, 7, '2025-02-08', 'sdfdsfdsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:10:35', '2025-02-08 08:10:35', '2025-02-08 08:10:35', '2025-02-08 08:10:35', 1, 1, 'Admin', 'Admin', 7),
(10, 16, 48, 7, '2025-02-08', 'sdfdsfdsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:10:36', '2025-02-08 08:10:36', '2025-02-08 08:10:36', '2025-02-08 08:10:36', 1, 1, 'Admin', 'Admin', 7),
(11, 16, 49, 7, '2025-02-08', 'sdfdsfdsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin', 6),
(12, 16, 51, 6, '2025-02-08', 'sdfsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:20:54', '2025-02-08 08:20:54', '2025-02-08 08:20:54', '2025-02-08 08:20:54', 1, 1, 'Admin', 'Admin', 4),
(13, 16, 52, 6, '2025-02-08', 'sdfsf', 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin', 4);

-- --------------------------------------------------------

--
-- Table structure for table `emp_promotions`
--

CREATE TABLE `emp_promotions` (
  `id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `promotion_date` timestamp NULL DEFAULT current_timestamp(),
  `change_position` int(11) DEFAULT 0,
  `change_branch` int(11) DEFAULT 0,
  `change_salary` int(11) DEFAULT 0,
  `change_work_shift` int(11) DEFAULT 0,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_promotions`
--

INSERT INTO `emp_promotions` (`id`, `emp_id`, `promotion_date`, `change_position`, `change_branch`, `change_salary`, `change_work_shift`, `subs_id`, `branch_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`) VALUES
(1, 1, '2024-11-25 17:00:00', 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 04:20:27', '2024-11-26 04:20:27', '2024-11-26 04:20:27', '2024-11-26 04:20:27', 1, 1, 'Admin', 'Admin'),
(2, 2, '2024-11-25 17:00:00', 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 04:21:35', '2024-11-26 04:21:35', '2024-11-26 04:21:35', '2024-11-26 04:21:35', 1, 1, 'Admin', 'Admin'),
(3, 4, '2024-11-12 17:00:00', 1, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 05:14:18', '2024-11-26 05:14:18', '2024-11-26 05:14:18', '2024-11-26 05:14:18', 1, 1, 'Admin', 'Admin'),
(4, 4, '2024-11-03 17:00:00', 1, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 05:15:34', '2024-11-26 05:15:34', '2024-11-26 05:15:34', '2024-11-26 05:15:34', 1, 1, 'Admin', 'Admin'),
(5, 9, '2024-11-25 17:00:00', 1, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 05:30:15', '2024-11-26 05:30:15', '2024-11-26 05:30:15', '2024-11-26 05:30:15', 1, 1, 'Admin', 'Admin'),
(6, 9, NULL, 1, 0, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 05:37:48', '2024-11-26 05:37:48', '2024-11-26 05:37:48', '2024-11-26 05:37:48', 1, 1, 'Admin', 'Admin'),
(7, 7, NULL, 1, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 06:00:44', '2024-11-26 06:00:44', '2024-11-26 06:00:44', '2024-11-26 06:00:44', 1, 1, 'Admin', 'Admin'),
(8, 9, NULL, 1, 1, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 06:04:54', '2024-11-26 06:04:54', '2024-11-26 06:04:54', '2024-11-26 06:04:54', 1, 1, 'Admin', 'Admin'),
(9, 9, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 07:22:29', '2024-11-26 07:22:29', '2024-11-26 07:22:29', '2024-11-26 07:22:29', 1, 1, 'Admin', 'Admin'),
(10, 9, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 08:32:59', '2024-11-26 08:32:59', '2024-11-26 08:32:59', '2024-11-26 08:32:59', 1, 1, 'Admin', 'Admin'),
(11, 9, NULL, 1, 1, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 09:30:09', '2024-11-26 09:30:09', '2024-11-26 09:30:09', '2024-11-26 09:30:09', 1, 1, 'Admin', 'Admin'),
(12, 3, NULL, 1, 1, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 09:48:15', '2024-11-26 09:48:15', '2024-11-26 09:48:15', '2024-11-26 09:48:15', 1, 1, 'Admin', 'Admin'),
(13, 9, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 10:05:10', '2024-11-26 10:05:10', '2024-11-26 10:05:10', '2024-11-26 10:05:10', 1, 1, 'Admin', 'Admin'),
(14, 6, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 10:08:04', '2024-11-26 10:08:04', '2024-11-26 10:08:04', '2024-11-26 10:08:04', 1, 1, 'Admin', 'Admin'),
(15, 9, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 10:08:38', '2024-11-26 10:08:38', '2024-11-26 10:08:38', '2024-11-26 10:08:38', 1, 1, 'Admin', 'Admin'),
(16, 6, NULL, 0, 0, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-26 10:10:07', '2024-11-26 10:10:07', '2024-11-26 10:10:07', '2024-11-26 10:10:07', 1, 1, 'Admin', 'Admin'),
(17, 15, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 03:33:00', '2024-11-27 03:33:00', '2024-11-27 03:33:00', '2024-11-27 03:33:00', 1, 1, 'Admin', 'Admin'),
(18, 15, NULL, 1, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 03:34:07', '2024-11-27 03:34:07', '2024-11-27 03:34:07', '2024-11-27 03:34:07', 1, 1, 'Admin', 'Admin'),
(19, 15, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 03:40:07', '2024-11-27 03:40:07', '2024-11-27 03:40:07', '2024-11-27 03:40:07', 1, 1, 'Admin', 'Admin'),
(20, 15, NULL, 0, 0, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 03:53:28', '2024-11-27 03:53:28', '2024-11-27 03:53:28', '2024-11-27 03:53:28', 1, 1, 'Admin', 'Admin'),
(21, 15, NULL, 0, 0, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 03:54:43', '2024-11-27 03:54:43', '2024-11-27 03:54:43', '2024-11-27 03:54:43', 1, 1, 'Admin', 'Admin'),
(22, 9, NULL, 1, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 03:56:42', '2024-11-27 03:56:42', '2024-11-27 03:56:42', '2024-11-27 03:56:42', 1, 1, 'Admin', 'Admin'),
(23, 6, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 08:47:07', '2024-11-27 08:47:07', '2024-11-27 08:47:07', '2024-11-27 08:47:07', 1, 1, 'Admin', 'Admin'),
(24, 16, NULL, 1, 1, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 08:53:16', '2024-11-27 08:53:16', '2024-11-27 08:53:16', '2024-11-27 08:53:16', 1, 1, 'Admin', 'Admin'),
(25, 16, NULL, 0, 0, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-28 02:52:45', '2024-11-28 02:52:45', '2024-11-28 02:52:45', '2024-11-28 02:52:45', 1, 1, 'Admin', 'Admin'),
(26, 16, NULL, 0, 0, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 03:00:17', '2024-11-29 03:00:17', '2024-11-29 03:00:17', '2024-11-29 03:00:17', 1, 1, 'Admin', 'Admin'),
(27, 12, NULL, 0, 0, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 03:31:11', '2024-11-29 03:31:11', '2024-11-29 03:31:11', '2024-11-29 03:31:11', 1, 1, 'Admin', 'Admin'),
(28, 10, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 03:47:54', '2024-11-29 03:47:54', '2024-11-29 03:47:54', '2024-11-29 03:47:54', 1, 1, 'Admin', 'Admin'),
(29, 12, NULL, 1, 0, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 03:50:05', '2024-11-29 03:50:05', '2024-11-29 03:50:05', '2024-11-29 03:50:05', 1, 1, 'Admin', 'Admin'),
(30, 12, NULL, 1, 0, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 03:50:42', '2024-11-29 03:50:42', '2024-11-29 03:50:42', '2024-11-29 03:50:42', 1, 1, 'Admin', 'Admin'),
(31, 9, NULL, 1, 0, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 03:55:11', '2024-11-29 03:55:11', '2024-11-29 03:55:11', '2024-11-29 03:55:11', 1, 1, 'Admin', 'Admin'),
(32, 9, NULL, 0, 0, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-29 03:57:52', '2024-11-29 03:57:52', '2024-11-29 03:57:52', '2024-11-29 03:57:52', 1, 1, 'Admin', 'Admin'),
(33, 13, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-13 03:34:07', '2024-12-13 03:34:07', '2024-12-13 03:34:07', '2024-12-13 03:34:07', 1, 1, 'Admin', 'Admin'),
(34, 5, NULL, 1, 0, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-13 03:35:01', '2024-12-13 03:35:01', '2024-12-13 03:35:01', '2024-12-13 03:35:01', 1, 1, 'Admin', 'Admin'),
(35, 5, NULL, 0, 0, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-13 03:35:49', '2024-12-13 03:35:49', '2024-12-13 03:35:49', '2024-12-13 03:35:49', 1, 1, 'Admin', 'Admin'),
(36, 16, NULL, 0, 0, 0, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', 1, 1, 'Admin', 'Admin'),
(37, 16, NULL, 1, 0, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 07:18:23', '2025-02-08 07:18:23', '2025-02-08 07:18:23', '2025-02-08 07:18:23', 1, 1, 'Admin', 'Admin'),
(38, 16, NULL, 1, 1, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 07:19:12', '2025-02-08 07:19:12', '2025-02-08 07:19:12', '2025-02-08 07:19:12', 1, 1, 'Admin', 'Admin'),
(39, 16, NULL, 0, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:03:12', '2025-02-08 08:03:12', '2025-02-08 08:03:12', '2025-02-08 08:03:12', 1, 1, 'Admin', 'Admin'),
(40, 16, NULL, 1, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:03:29', '2025-02-08 08:03:29', '2025-02-08 08:03:29', '2025-02-08 08:03:29', 1, 1, 'Admin', 'Admin'),
(41, 16, NULL, 1, 1, 0, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', '2025-02-08 08:04:32', 1, 1, 'Admin', 'Admin'),
(42, 16, NULL, 1, 0, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:05:06', '2025-02-08 08:05:06', '2025-02-08 08:05:06', '2025-02-08 08:05:06', 1, 1, 'Admin', 'Admin'),
(43, 16, NULL, 1, 0, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:05:15', '2025-02-08 08:05:15', '2025-02-08 08:05:15', '2025-02-08 08:05:15', 1, 1, 'Admin', 'Admin'),
(44, 16, NULL, 1, 0, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:05:24', '2025-02-08 08:05:24', '2025-02-08 08:05:24', '2025-02-08 08:05:24', 1, 1, 'Admin', 'Admin'),
(45, 13, NULL, 1, 1, 1, 0, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:07:23', '2025-02-08 08:07:23', '2025-02-08 08:07:23', '2025-02-08 08:07:23', 1, 1, 'Admin', 'Admin'),
(46, 16, NULL, 1, 1, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:08:34', '2025-02-08 08:08:34', '2025-02-08 08:08:34', '2025-02-08 08:08:34', 1, 1, 'Admin', 'Admin'),
(47, 16, NULL, 1, 1, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:10:35', '2025-02-08 08:10:35', '2025-02-08 08:10:35', '2025-02-08 08:10:35', 1, 1, 'Admin', 'Admin'),
(48, 16, NULL, 1, 1, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:10:36', '2025-02-08 08:10:36', '2025-02-08 08:10:36', '2025-02-08 08:10:36', 1, 1, 'Admin', 'Admin'),
(49, 16, NULL, 1, 1, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin'),
(50, 16, NULL, 1, 1, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:20:47', '2025-02-08 08:20:47', '2025-02-08 08:20:47', '2025-02-08 08:20:47', 1, 1, 'Admin', 'Admin'),
(51, 16, NULL, 1, 1, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:20:54', '2025-02-08 08:20:54', '2025-02-08 08:20:54', '2025-02-08 08:20:54', 1, 1, 'Admin', 'Admin'),
(52, 16, NULL, 1, 1, 1, 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin');

-- --------------------------------------------------------

--
-- Table structure for table `emp_roles`
--

CREATE TABLE `emp_roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_roles`
--

INSERT INTO `emp_roles` (`id`, `name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'Internship', '2024-10-10 22:19:00', '2024-10-10 22:19:00', '2024-10-10 22:19:00', '2024-10-10 22:19:00', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(2, 'In Probation', '2024-10-10 22:19:00', '2024-10-10 22:19:00', '2024-10-10 22:19:00', '2024-10-10 22:19:00', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(3, 'Staff', '2024-10-10 22:19:21', '2024-10-10 22:19:21', '2024-10-10 22:19:21', '2024-10-10 22:19:21', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_salary_histories`
--

CREATE TABLE `emp_salary_histories` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `promo_id` int(11) NOT NULL,
  `org_position_id` int(11) DEFAULT NULL,
  `org_salary` decimal(15,4) DEFAULT 0.0000,
  `new_position_id` int(11) DEFAULT NULL,
  `new_salary` decimal(10,2) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_salary_histories`
--

INSERT INTO `emp_salary_histories` (`id`, `emp_id`, `promo_id`, `org_position_id`, `org_salary`, `new_position_id`, `new_salary`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 12, 27, 18, 0.0000, 18, 5000000.00, NULL, '2024-11-29 03:31:11', '2024-11-29 03:31:11', '2024-11-29 03:31:11', '2024-11-29 03:31:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 9, 32, 18, 4000000.0000, 18, 60000000.00, NULL, '2024-11-29 03:57:52', '2024-11-29 03:57:52', '2024-11-29 03:57:52', '2024-11-29 03:57:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 5, 35, 8, 2000000.0000, 8, 4000000.00, NULL, '2024-12-13 03:35:49', '2024-12-13 03:35:49', '2024-12-13 03:35:49', '2024-12-13 03:35:49', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 16, 44, 4, 80000000.0000, 7, NULL, NULL, '2025-02-08 08:05:24', '2025-02-08 08:05:24', '2025-02-08 08:05:24', '2025-02-08 08:05:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 13, 45, 7, 4000000.0000, 6, NULL, NULL, '2025-02-08 08:07:23', '2025-02-08 08:07:23', '2025-02-08 08:07:23', '2025-02-08 08:07:23', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 16, 49, 6, 3000343427.0000, 7, NULL, NULL, '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, 16, 52, 4, 45456456.0000, 6, NULL, NULL, '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_seniorities`
--

CREATE TABLE `emp_seniorities` (
  `id` int(10) UNSIGNED NOT NULL,
  `benefit_id` int(11) NOT NULL,
  `seniority_type` varchar(50) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_seniorities`
--

INSERT INTO `emp_seniorities` (`id`, `benefit_id`, `seniority_type`, `start_date`, `end_date`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 2, NULL, '2024-10-31', '2024-11-30', '2 month', '2024-11-29 03:40:27', '2024-11-29 03:40:27', '2024-11-29 03:40:27', '2024-11-29 03:40:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_skills`
--

CREATE TABLE `emp_skills` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `skill_id` int(11) DEFAULT NULL,
  `rate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_skills`
--

INSERT INTO `emp_skills` (`id`, `emp_id`, `skill_id`, `rate`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 13, 4, 82.00, '2024-12-10 03:51:33', '2024-12-10 03:51:33', '2024-12-10 03:51:33', '2024-12-10 03:51:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 13, 3, 70.00, '2024-12-10 03:51:46', '2024-12-10 03:51:46', '2024-12-10 03:51:46', '2024-12-10 03:51:46', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 13, 5, 60.00, '2024-12-10 03:51:55', '2024-12-10 03:51:55', '2024-12-10 03:51:55', '2024-12-10 03:51:55', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 13, 7, 50.00, '2024-12-11 06:03:25', '2024-12-11 06:03:25', '2024-12-11 06:03:25', '2024-12-11 06:03:25', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 13, 3, 20.00, '2024-12-11 06:15:46', '2024-12-11 06:15:46', '2024-12-11 06:15:46', '2024-12-11 06:15:46', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 16, 1, 70.00, '2024-12-13 08:22:15', '2024-12-13 08:22:15', '2024-12-13 08:22:15', '2024-12-13 08:22:15', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(9, 16, 4, 90.00, '2024-12-13 08:35:27', '2025-01-19 07:33:04', '2024-12-13 08:35:27', '2024-12-13 08:35:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_types`
--

CREATE TABLE `emp_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `h_order` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_types`
--

INSERT INTO `emp_types` (`id`, `name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `h_order`) VALUES
(1, 'Internship', '2024-10-10 22:19:00', '2024-10-10 22:19:00', '2024-10-10 22:19:00', '2024-10-10 22:19:00', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 1),
(2, 'In Probation', '2024-10-10 22:19:00', '2024-10-10 22:19:00', '2024-10-10 22:19:00', '2024-10-10 22:19:00', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 2),
(3, 'Staff', '2024-10-10 22:19:21', '2024-10-10 22:19:21', '2024-10-10 22:19:21', '2024-10-10 22:19:21', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 3);

-- --------------------------------------------------------

--
-- Table structure for table `emp_warnings`
--

CREATE TABLE `emp_warnings` (
  `id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `warning_type` varchar(50) DEFAULT NULL COMMENT '''First Warning'', ''Second Warning'', ''Last Warning''',
  `warning_date` date NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_warnings`
--

INSERT INTO `emp_warnings` (`id`, `emp_id`, `warning_type`, `warning_date`, `reason`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 1, 'First Warning', '2024-11-20', 'come late', NULL, '2024-11-20 02:49:20', '2024-11-20 02:49:20', '2024-11-20 02:49:20', '2024-11-20 02:49:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 2, 'First Warning', '2024-11-20', 'come late', NULL, '2024-11-20 03:55:44', '2024-11-20 03:55:44', '2024-11-20 03:55:44', '2024-11-20 03:55:44', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 2, 'Second Warning', '2024-11-21', 'come late', NULL, '2024-11-20 03:59:13', '2024-11-20 03:59:13', '2024-11-20 03:59:13', '2024-11-20 03:59:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 3, 'First Warning', '2024-12-13', 'Late', 'Late', '2024-12-13 10:22:20', '2024-12-13 10:22:20', '2024-12-13 10:22:20', '2024-12-13 10:22:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `emp_work_shifts`
--

CREATE TABLE `emp_work_shifts` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `promo_id` int(11) DEFAULT NULL,
  `work_shift_id` int(11) DEFAULT NULL,
  `to_work_shift_id` int(11) DEFAULT NULL,
  `effective_date` date DEFAULT NULL,
  `remarks` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_work_shifts`
--

INSERT INTO `emp_work_shifts` (`id`, `emp_id`, `promo_id`, `work_shift_id`, `to_work_shift_id`, `effective_date`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 16, 36, 1, 3, NULL, 'asdsadsad', '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 16, 44, NULL, 1, '2025-02-08', 'sdfsdgdfg', '2025-02-08 08:05:24', '2025-02-08 08:05:24', '2025-02-08 08:05:24', '2025-02-08 08:05:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 16, 49, NULL, 1, '2025-02-08', 'sedfsdfdsf', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', '2025-02-08 08:10:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 16, 52, NULL, 2, '2025-02-08', 'sdfdsfg', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', '2025-02-08 08:20:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `event_type` varchar(150) DEFAULT 'General',
  `impact` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `name`, `event_type`, `impact`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'Receive Bonus', ' General', NULL, '2024-11-29 03:37:51', '2024-11-29 03:37:51', '2024-11-29 03:37:51', '2024-11-29 03:37:51', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 'Seniority', ' General', NULL, '2024-11-29 03:40:27', '2024-11-29 03:40:27', '2024-11-29 03:40:27', '2024-11-29 03:40:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 'Life Insurance', ' General', NULL, '2024-11-29 03:42:06', '2024-11-29 03:42:06', '2024-11-29 03:42:06', '2024-11-29 03:42:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 'Change Branch', ' General', NULL, '2024-11-29 03:47:54', '2024-11-29 03:47:54', '2024-11-29 03:47:54', '2024-11-29 03:47:54', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 'Change Position', ' General', NULL, '2024-11-29 03:55:11', '2024-11-29 03:55:11', '2024-11-29 03:55:11', '2024-11-29 03:55:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 'Change Salary', ' General', NULL, '2024-11-29 03:57:52', '2024-11-29 03:57:52', '2024-11-29 03:57:52', '2024-11-29 03:57:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(7, 'remuneration', ' General', NULL, '2024-12-07 03:39:59', '2024-12-07 03:39:59', '2024-12-07 03:39:59', '2024-12-07 03:39:59', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, 'fringe benefit', ' General', NULL, '2024-12-07 03:42:23', '2024-12-07 03:42:23', '2024-12-07 03:42:23', '2024-12-07 03:42:23', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(9, 'Employee Warnings', ' General', NULL, '2024-12-13 10:19:34', '2024-12-13 10:19:34', '2024-12-13 10:19:34', '2024-12-13 10:19:34', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(10, 'Promote intern to staff', ' General', NULL, '2025-02-03 05:50:19', '2025-02-03 05:50:19', '2025-02-03 05:50:19', '2025-02-03 05:50:19', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(11, 'Change Work Shift', ' General', NULL, '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', '2025-02-08 07:12:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `event_impacts`
--

CREATE TABLE `event_impacts` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `exchange_rates`
--

CREATE TABLE `exchange_rates` (
  `id` int(11) NOT NULL,
  `base_currency` varchar(10) DEFAULT NULL,
  `quoted_currency` varchar(10) DEFAULT NULL,
  `rate` decimal(15,6) DEFAULT NULL,
  `x_date` date DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_user` varchar(100) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `buy_rate` decimal(15,6) DEFAULT NULL,
  `sell_rate` decimal(15,6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `exit_forms`
--

CREATE TABLE `exit_forms` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `status` int(11) DEFAULT NULL COMMENT '1. Done 2.Not Yet\r\n',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `is_finished` tinyint(4) DEFAULT 0 COMMENT '1= Finished, 0=Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exit_forms`
--

INSERT INTO `exit_forms` (`id`, `emp_id`, `name`, `remarks`, `status`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `subs_id`, `branch_id`, `is_finished`) VALUES
(2, 1, 'សម្ភារៈខ្ចីក្រុមហ៊ុន', 'borrows', 2, '2024-12-16 03:58:05', '2024-12-16 03:58:05', '2024-12-16 03:58:05', '2024-12-16 03:58:05', NULL, NULL, NULL, NULL, NULL, NULL, 0),
(3, 1, 'ឯកសារផ្សេងៗទៀត', 'borrows', 1, '2024-12-16 04:00:54', '2024-12-16 04:00:54', '2024-12-16 04:00:54', '2024-12-16 04:00:54', NULL, NULL, NULL, NULL, NULL, NULL, 0),
(4, 3, 'មធ្យោបាយធ្វើដំណើរ', 'borrowed', 2, '2024-12-17 04:40:27', '2024-12-17 04:40:27', '2024-12-17 04:40:27', '2024-12-17 04:40:27', NULL, NULL, NULL, NULL, NULL, NULL, 0),
(10, 6, 'sadsadsadsafdsFDGDGG', NULL, NULL, '2025-01-18 10:24:11', '2025-02-10 13:16:35', '2025-01-18 10:24:11', '2025-01-18 10:24:11', 1, 1, 'Admin', 'Admin', 0x1f70f792e749483492d8830538cc77e1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `exit_form_items`
--

CREATE TABLE `exit_form_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `form_id` int(11) DEFAULT NULL,
  `check_point_id` int(11) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `settled` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `item_type` varchar(35) DEFAULT 'general',
  `status_id` int(11) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `name` varchar(250) DEFAULT NULL,
  `category` varchar(250) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exit_form_items`
--

INSERT INTO `exit_form_items` (`id`, `form_id`, `check_point_id`, `amount`, `remarks`, `settled`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `item_type`, `status_id`, `currency`, `name`, `category`, `category_id`) VALUES
(1, 2, 1, 3000000, 'borrow helmet', NULL, '2024-12-16 04:06:36', '2024-12-16 04:06:36', '2024-12-16 04:06:36', '2024-12-16 04:06:36', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'មួកសុវត្តិភាព', NULL, NULL),
(2, 2, 2, 10000, 'borrow', NULL, '2024-12-16 04:13:05', '2024-12-16 04:13:05', '2024-12-16 04:13:05', '2024-12-16 04:13:05', NULL, NULL, NULL, NULL, 1, '', 'general', NULL, NULL, 'សៀវភៅកត់ត្រា', NULL, NULL),
(3, 2, 2, 10000, 'borrow', NULL, '2024-12-16 04:14:50', '2024-12-16 04:14:50', '2024-12-16 04:14:50', '2024-12-16 04:14:50', NULL, NULL, NULL, NULL, 1, '', 'general', NULL, NULL, 'សៀវភៅកត់ត្រា', NULL, NULL),
(4, 2, 5, 10000, 'borrow', NULL, '2024-12-16 04:20:05', '2024-12-16 04:20:05', '2024-12-16 04:20:05', '2024-12-16 04:20:05', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'អាវក្រៅ', NULL, NULL),
(5, 2, 4, 9000, 'borrow', NULL, '2024-12-16 04:48:18', '2024-12-16 04:48:18', '2024-12-16 04:48:18', '2024-12-16 04:48:18', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'អាវយឺត', NULL, NULL),
(7, 2, 3, 9000000, 'test', NULL, '2024-12-16 04:53:28', '2024-12-16 04:53:28', '2024-12-16 04:53:28', '2024-12-16 04:53:28', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'ID Card', NULL, NULL),
(8, 2, 1, 90000, 'borrow', NULL, '2024-12-16 04:54:18', '2024-12-16 04:54:18', '2024-12-16 04:54:18', '2024-12-16 04:54:18', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'មួកសុវត្តិភាព', NULL, NULL),
(9, 2, 2, 90000, 'borrow', NULL, '2024-12-16 04:54:56', '2024-12-16 04:54:56', '2024-12-16 04:54:56', '2024-12-16 04:54:56', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'សៀវភៅកត់ត្រា', NULL, NULL),
(10, 2, 4, 30000, 'borrow', NULL, '2024-12-16 04:56:10', '2024-12-16 04:56:10', '2024-12-16 04:56:10', '2024-12-16 04:56:10', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'អាវយឺត', NULL, NULL),
(11, 2, 6, 90000, 'borrow', NULL, '2024-12-16 04:56:27', '2024-12-16 04:56:27', '2024-12-16 04:56:27', '2024-12-16 04:56:27', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'ត្រាឈ្មោះ', NULL, NULL),
(12, 2, 8, 8000000, 'borrows', NULL, '2024-12-16 04:56:43', '2024-12-16 04:56:43', '2024-12-16 04:56:43', '2024-12-16 04:56:43', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'ឯកសារកម្ចី', NULL, NULL),
(13, 3, 8, 9000000, 'borrow', NULL, '2024-12-17 06:39:28', '2024-12-17 06:39:28', '2024-12-17 06:39:28', '2024-12-17 06:39:28', NULL, NULL, NULL, NULL, 1, NULL, 'general', NULL, NULL, 'ឯកសារកម្ចី', NULL, NULL),
(14, 7, 1, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'មួកសុវត្តិភាព', NULL, NULL),
(15, 7, 2, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'document', 1, 'KHR', 'សៀវភៅកត់ត្រា', NULL, NULL),
(16, 7, 3, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ID Card', NULL, NULL),
(17, 7, 4, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'អាវយឺត', NULL, NULL),
(18, 7, 5, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'អាវក្រៅ', NULL, NULL),
(19, 7, 6, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ត្រាឈ្មោះ', NULL, NULL),
(20, 7, 7, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ប្រគល់ស៊ីមកាត', NULL, NULL),
(21, 7, 8, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'document', 1, 'KHR', 'ឯកសារកម្ចី', NULL, NULL),
(22, 7, 9, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'general', 1, 'KHR', 'ផ្សេងៗ ចូររៀបរាប់៖', NULL, NULL),
(23, 7, 10, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'កាតាប', NULL, NULL),
(24, 7, 11, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ត្រាក្រុមហ៊ុន', NULL, NULL),
(25, 7, 12, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'document', 1, 'KHR', 'របាយការណ៍ផ្ទេរការងារចុងក្រោយ', NULL, NULL),
(26, 7, 13, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'កូនសោដែលជំពាក់៖ ការិយាល័យ, ទូដែក ,ទូដាក់ឯកសារ ។ល។', NULL, NULL),
(27, 7, 14, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'កុំព្យូទ័រ Laptop', NULL, NULL),
(28, 7, 15, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ការទូទាត់ប្រាក់កម្ចី', NULL, NULL),
(29, 7, 16, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ការផាកពិន័យលើកិច្ចសន្យាការងារ', NULL, NULL),
(30, 7, 17, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់សំណងលើការកេងបន្លំ', NULL, NULL),
(31, 7, 18, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'general', 1, 'KHR', 'ផ្សេងៗ ចូររៀបរាប់៖', NULL, NULL),
(32, 7, 19, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'គណនីអ៊ីមែលត្រូវបានដកចេញ', NULL, NULL),
(33, 7, 20, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ការលុបចោលធានារ៉ាប់រង និងកាត', NULL, NULL),
(34, 7, 21, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ការឈប់សម្រាកប្រចាំឆ្នាំ សល់ ឬជំពាក់', NULL, NULL),
(35, 7, 22, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់សោធននិវត្តន៍៣%', NULL, NULL),
(36, 7, 23, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់សោធននិវត្តន៍៥%', NULL, NULL),
(37, 7, 24, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់បៀវត្ស ចំនួនថ្ងៃការងារ', NULL, NULL),
(38, 7, 25, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់ជួលម៉ូតូ', NULL, NULL),
(39, 7, 26, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់លើកទឹកចិត្ត', NULL, NULL),
(40, 7, 27, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ជាប់កិច្ចសន្យាវគ្គបណ្តុះបណ្តាល', NULL, NULL),
(41, 7, 28, 0, 'N/A', NULL, '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', '2025-01-12 06:39:38', 1, 1, 'Admin', 'Admin', 1, NULL, 'general', 1, 'KHR', 'ផ្សេងៗ ចូររៀបរាប់៖', NULL, NULL),
(42, 8, 1, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'មួកសុវត្តិភាព', NULL, NULL),
(43, 8, 2, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'document', 1, 'KHR', 'សៀវភៅកត់ត្រា', NULL, NULL),
(44, 8, 3, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ID Card', NULL, NULL),
(45, 8, 4, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'អាវយឺត', NULL, NULL),
(46, 8, 5, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'អាវក្រៅ', NULL, NULL),
(47, 8, 6, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ត្រាឈ្មោះ', NULL, NULL),
(48, 8, 7, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ប្រគល់ស៊ីមកាត', NULL, NULL),
(49, 8, 8, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'document', 1, 'KHR', 'ឯកសារកម្ចី', NULL, NULL),
(50, 8, 9, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'general', 1, 'KHR', 'ផ្សេងៗ ចូររៀបរាប់៖', NULL, NULL),
(51, 8, 10, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'កាតាប', NULL, NULL),
(52, 8, 11, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ត្រាក្រុមហ៊ុន', NULL, NULL),
(53, 8, 12, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'document', 1, 'KHR', 'របាយការណ៍ផ្ទេរការងារចុងក្រោយ', NULL, NULL),
(54, 8, 13, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'កូនសោដែលជំពាក់៖ ការិយាល័យ, ទូដែក ,ទូដាក់ឯកសារ ។ល។', NULL, NULL),
(55, 8, 14, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'កុំព្យូទ័រ Laptop', NULL, NULL),
(56, 8, 15, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ការទូទាត់ប្រាក់កម្ចី', NULL, NULL),
(57, 8, 16, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ការផាកពិន័យលើកិច្ចសន្យាការងារ', NULL, NULL),
(58, 8, 17, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់សំណងលើការកេងបន្លំ', NULL, NULL),
(59, 8, 18, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'general', 1, 'KHR', 'ផ្សេងៗ ចូររៀបរាប់៖', NULL, NULL),
(60, 8, 19, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'គណនីអ៊ីមែលត្រូវបានដកចេញ', NULL, NULL),
(61, 8, 20, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ការលុបចោលធានារ៉ាប់រង និងកាត', NULL, NULL),
(62, 8, 21, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ការឈប់សម្រាកប្រចាំឆ្នាំ សល់ ឬជំពាក់', NULL, NULL),
(63, 8, 22, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់សោធននិវត្តន៍៣%', NULL, NULL),
(64, 8, 23, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់សោធននិវត្តន៍៥%', NULL, NULL),
(65, 8, 24, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់បៀវត្ស ចំនួនថ្ងៃការងារ', NULL, NULL),
(66, 8, 25, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់ជួលម៉ូតូ', NULL, NULL),
(67, 8, 26, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'loan', 1, 'KHR', 'ប្រាក់លើកទឹកចិត្ត', NULL, NULL),
(68, 8, 27, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'item', 1, 'KHR', 'ជាប់កិច្ចសន្យាវគ្គបណ្តុះបណ្តាល', NULL, NULL),
(69, 8, 28, 0, 'N/A', NULL, '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', '2025-01-12 06:40:24', 1, 1, 'Admin', 'Admin', 1, NULL, 'general', 1, 'KHR', 'ផ្សេងៗ ចូររៀបរាប់៖', NULL, NULL),
(70, 10, 29, 0, NULL, NULL, '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'General', 1, NULL, 'Asad', 'បេឡាធិការ', 1),
(71, 10, 30, 0, NULL, NULL, '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'General', 0, NULL, 'asdsadsad', 'បេឡាធិការ', 1),
(72, 10, 31, 0, NULL, NULL, '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'General', 1, NULL, 'sadsadsad', 'មន្រ្តីធនធានមនុស្ស', 3),
(73, 10, 32, 0, NULL, NULL, '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'General', 1, NULL, 'sdsaddsd', 'មន្រ្តីធនធានមនុស្ស', 3),
(74, 10, 33, 0, NULL, NULL, '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', '2025-01-18 10:24:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'General', 1, NULL, 'asdsadsadsd', 'មន្រ្តីធនធានមនុស្ស', 3);

-- --------------------------------------------------------

--
-- Table structure for table `experience`
--

CREATE TABLE `experience` (
  `id` int(11) NOT NULL,
  `employees_id` int(11) DEFAULT NULL,
  `person_id` int(11) DEFAULT NULL,
  `period_type` varchar(25) NOT NULL,
  `name` varchar(25) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `organization` varchar(100) DEFAULT NULL,
  `position` varchar(255) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `update_user` varchar(100) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ext_partners`
--

CREATE TABLE `ext_partners` (
  `id` int(11) NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `api_key` varchar(1000) DEFAULT NULL,
  `api_secret` varchar(250) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ext_partners`
--

INSERT INTO `ext_partners` (`id`, `name`, `api_key`, `api_secret`, `create_user`, `create_uid`, `create_date`, `created_at`, `update_uid`, `update_user`, `updated_at`, `update_date`) VALUES
(1, 'Vatanak Bank', 'e0829383bbf778fbfaed7f72d13a3bd0', '0c2aab740bce5cc362ae4c23d88cc6c1ec25ba7215317a2b7b6e8b37b3dafa16', 'Admin', 1, NULL, '2024-11-13 06:15:27', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `general_tracks`
--

CREATE TABLE `general_tracks` (
  `id` int(10) NOT NULL,
  `branch_id` int(10) NOT NULL,
  `description` varchar(350) NOT NULL,
  `target_table` varchar(50) NOT NULL,
  `pk_field` varchar(50) DEFAULT '',
  `pk_value` varchar(100) DEFAULT '',
  `action_name` varchar(50) NOT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(10) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(10) DEFAULT NULL,
  `pk_field_type` varchar(20) DEFAULT 'int' COMMENT 'int | binary16 | string',
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

CREATE TABLE `holidays` (
  `id` int(10) UNSIGNED NOT NULL,
  `holiday_type_id` int(11) NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `holidays`
--

INSERT INTO `holidays` (`id`, `holiday_type_id`, `name`, `start_date`, `end_date`, `description`, `created_at`, `updated_at`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 1, 'ទិវាចូលឆ្នាំសកល', '2024-01-01', '2024-01-01', '០១ មករា៖   ទិវាចូលឆ្នាំសកល', '2024-11-12 01:29:30', '2024-11-12 01:29:30', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 1, 'ទិវាជ័យជម្នះប្រាំពីរមករា', '2024-07-07', '2024-01-07', '០៧ មករា៖   ទិវាជ័យជម្នះលើរបបប្រល័យពូជសាសន៍', '2024-11-12 01:30:24', '2024-11-12 01:30:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 1, 'ទិវាអន្តរជាតិនារី', '2024-03-08', '2024-03-08', '០៨ មីនា៖    ទិវាអន្តរជាតិនារី', '2024-11-12 01:31:04', '2024-11-12 01:31:04', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 1, 'បុណ្យចូលឆ្នាំថ្មីប្រពៃណីខ្មែរ', '2024-04-13', '2024-04-16', '១៣១៤១៥១៦ មេសា៖ បុណ្យចូលឆ្នាំថ្មីប្រពៃណីខ្មែរ', '2024-11-12 01:31:43', '2024-11-12 01:31:43', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 1, 'ទិវាពលកម្មអន្តរជាតិ', '2024-05-01', '2024-05-01', '០១ ឧសភា៖ ទិវាពលកម្មអន្តរជាតិ', '2024-11-12 01:32:13', '2024-11-12 01:32:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 1, 'ចម្រើនព្រះជន្ម​​សម្តេច', '2024-05-14', '2024-05-14', '១៤ ឧសភា៖ ព្រះរាជពិធីបុណ្យចម្រើនព្រះជន្ម ព្រះករុណា ព្រះបាទសម្តេចព្រះបរមនាថ នរោត្តម សីហមុនី', '2024-11-12 01:34:28', '2024-11-12 01:34:28', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(7, 1, 'ពិធីបុណ្យវិសាខបូជា', '2024-05-22', '2024-05-22', '២២ ឧសភា៖ ពិធីបុណ្យវិសាខបូជា', '2024-11-12 01:35:27', '2024-11-12 01:35:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, 1, 'ព្រះរាជពិធីច្រត់ព្រះនង្គ័ល', '2024-05-26', '2024-05-26', '២៦ ឧសភា៖ ព្រះរាជពិធីច្រត់ព្រះនង្គ័ល', '2024-11-12 01:36:00', '2024-11-12 01:36:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(9, 1, 'ចម្រើនព្រះជន្មនរោត្តមមុនិនាថ', '2024-06-18', '2024-06-18', '១៨ មិថុនា៖   ព្រះរាជពិធីបុណ្យចម្រើនព្រះជន្ម សម្តេចព្រះមហាក្សត្រី ព្រះវររាជមាតា នរោត្តម មុនិនាថ​ សីហនុ', '2024-11-12 01:37:17', '2024-11-12 01:37:17', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(10, 1, 'ទិវាប្រកាសរដ្ឋធម្មនុញ្ញ', '2024-09-24', '2024-09-24', '២៤ កញ្ញា៖   ទិវាប្រកាសរដ្ឋធម្មនុញ្ញ', '2024-11-12 01:45:58', '2024-11-12 01:45:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(11, 1, 'ពិធីបុណ្យភ្ជុំបិណ្ឌ', '2024-10-01', '2024-10-03', '០១០២០៣ តុលា៖ ពិធីបុណ្យភ្ជុំបិណ្ឌ', '2024-11-12 01:46:25', '2024-11-12 01:46:25', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(12, 1, 'ពិធីគោរពព្រះវិញ្ញាណក្ខន្ឋ', '2024-10-15', '2024-10-15', '១៥ តុលា៖  ទិវាប្រារព្ឋពិធីគោរពព្រះវិញ្ញាណក្ខន្ឋ ព្រះករុណា ព្រះបាទសម្តេចព្រះ នរោត្តម សីហនុ ព្រះមហាវីរក្សត្រ ព្រះវររាជបិតាឯករាជ្យ បូរណភាពទឹកដី និងឯកភាពជាតិខ្មែរ ព្រះបរមរតនកោដ្ឋ', '2024-11-12 01:47:31', '2024-11-12 01:47:31', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(13, 1, 'ព្រះរាជពិធីគ្រងព្រះបរមរាជសម្បត្តិ', '2024-10-29', '2024-10-29', '២៩ តុលា៖  ព្រះរាជពិធីគ្រងព្រះបរមរាជសម្បត្តិ របស់ ព្រះករុណា ព្រះបាទសម្តេចព្រះបរមនាថ នរោត្តម សីហមុនី ព្រះមហាក្សត្រនៃព្រះរាជាណាចក្រកម្ពុជា', '2024-11-12 01:48:49', '2024-11-12 01:48:49', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(14, 1, 'បុណ្យឯករាជ្យជាតិ', '2024-11-09', '2024-11-09', '០៩ វិច្ឆិកា៖  បុណ្យឯករាជ្យជាតិ', '2024-11-12 01:49:14', '2024-11-12 01:49:14', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(15, 1, 'ព្រះរាជពិធីបុណ្យអុំទូក', '2024-11-14', '2024-11-16', '១៤១៥១៦ វិច្ឆិកា៖ ព្រះរាជពិធីបុណ្យអុំទូក បណ្តែតប្រទីប និងសំពះព្រះខែអកអំបុក', '2024-11-12 01:49:50', '2024-11-12 01:49:50', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(16, 1, 'ទិវាសន្តិភាព នៅកម្ពុជា', '2024-12-29', '2024-12-29', '២៩ធ្នូ៖ ទិវាសន្តិភាព នៅកម្ពុជា', '2024-11-12 01:50:16', '2024-11-12 01:50:16', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `holiday_types`
--

CREATE TABLE `holiday_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `holiday_types`
--

INSERT INTO `holiday_types` (`id`, `name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'Public Holiday', '2024-11-08 07:42:38', '2024-11-08 07:42:38', '2024-11-08 07:42:38', '2024-11-08 07:42:38', NULL, NULL, NULL, NULL, NULL, ''),
(2, 'Private Holiday', '2024-11-08 07:42:53', '2024-11-08 07:42:53', '2024-11-08 07:42:53', '2024-11-08 07:42:53', NULL, NULL, NULL, NULL, NULL, '');

-- --------------------------------------------------------

--
-- Table structure for table `imported_files`
--

CREATE TABLE `imported_files` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `file_name` varchar(200) DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `imported_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `imported_files`
--

INSERT INTO `imported_files` (`id`, `title`, `file_name`, `type`, `imported_date`, `created_at`, `updated_at`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'New Student', '1_6539cb87ec0dc_20231026_091031.xlsx', 'xlsx', '2023-10-26', '2023-10-26 09:14:32', '2023-10-26 09:14:32', 1, 1, 'Samsethy', 'Samsethy', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 'New Student', '1_655450cfacf65_20231115_121107.xlsx', 'xlsx', '2023-11-15', '2023-11-15 12:02:07', '2023-11-15 12:02:07', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 'New Student', '1_65545fe7814ff_20231115_011131.xlsx', 'xlsx', '2023-11-15', '2023-11-15 13:06:31', '2023-11-15 13:06:31', 5, 5, 'Sov Sokheng', 'Sov Sokheng', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `job_levels`
--

CREATE TABLE `job_levels` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` varchar(300) DEFAULT NULL,
  `rank` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_levels`
--

INSERT INTO `job_levels` (`id`, `name`, `description`, `rank`, `created_at`, `updated_at`, `branch_id`, `subs_id`, `create_uid`, `update_uid`, `create_user`, `update_user`) VALUES
(1, 'Board of Directors', 'The top governing body responsible for overseeing the organizations mission strategy and governance.', 1, '2024-12-05 05:30:07', '2024-12-06 08:27:01', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin'),
(2, 'Chief Executive Officer', 'The highest-ranking executive in the company accountable to the Board.', 2, '2024-12-05 05:30:35', '2024-12-05 06:04:48', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin'),
(3, 'Vice President', 'Senior executive responsible for managing specific business units or departments.', 3, '2024-12-05 05:34:54', '2024-12-05 06:05:00', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin'),
(4, 'Head of Department', 'Leader of a specific department eg HR IT Finance', 4, '2024-12-05 05:35:53', '2024-12-05 05:41:45', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin'),
(5, 'Manager', 'Oversees day-to-day operations of teams within a department.', 5, '2024-12-05 05:38:02', '2024-12-05 07:49:04', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin'),
(6, 'Technician', 'Skilled professionals executing specific specialized tasks within the organization.', 6, '2024-12-05 05:38:49', '2024-12-05 07:46:12', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin'),
(7, 'Staff', 'Provides essential administrative or operational support to the company.', 7, '2024-12-05 05:39:10', '2024-12-05 07:45:39', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin'),
(8, 'Intern', 'Entry-level participant gaining hands-on experience in the organization.', 8, '2024-12-05 07:45:52', '2024-12-05 07:45:52', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin'),
(9, 'Probation', 'start learn', 9, '2024-12-05 08:11:48', '2024-12-05 08:11:48', 1, 0x1f70f792e749483492d8830538cc77e1, 1, 1, 'Admin', 'Admin');

-- --------------------------------------------------------

--
-- Table structure for table `last_gc_time`
--

CREATE TABLE `last_gc_time` (
  `last_gc_time` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `id` int(11) NOT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `last_gc_time`
--

INSERT INTO `last_gc_time` (`last_gc_time`, `id`, `subs_id`) VALUES
('2025-02-21 06:13:56.000000', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `leaves`
--

CREATE TABLE `leaves` (
  `id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `leave_type_id` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `status_id` int(11) NOT NULL DEFAULT 1 COMMENT '1=pending, 2=approved, 3=reject',
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leaves`
--

INSERT INTO `leaves` (`id`, `emp_id`, `leave_type_id`, `start_date`, `end_date`, `remarks`, `status_id`, `subs_id`, `branch_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`) VALUES
(1, 4, 4, '2024-09-01', '2024-10-01', 'Samll break', 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-15 10:01:41', '2024-10-15 10:01:41', '2024-10-15 10:01:41', '2024-10-15 10:01:41', 1, 1, 'Admin', 'Admin'),
(2, 2, 1, '2024-10-15', '2024-10-16', 'Sick', 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-15 10:02:39', '2024-10-15 10:02:39', '2024-10-15 10:02:39', '2024-10-15 10:02:39', 1, 1, 'Admin', 'Admin'),
(3, 3, 2, '2024-10-15', '2024-10-16', 'Day of', 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-15 10:06:21', '2024-10-15 10:06:21', '2024-10-15 10:06:21', '2024-10-15 10:06:21', 1, 1, 'Admin', 'Admin'),
(4, 8, 3, '2024-10-17', '2024-10-18', 'qwer', 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-17 05:18:29', '2024-10-17 05:18:29', '2024-10-17 05:18:29', '2024-10-17 05:18:29', 1, 1, 'Admin', 'Admin'),
(5, 7, 4, '2024-10-17', '2024-10-18', 'kjhgf', 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-17 05:18:54', '2024-10-17 05:18:54', '2024-10-17 05:18:54', '2024-10-17 05:18:54', 1, 1, 'Admin', 'Admin'),
(6, 1, 1, '2024-10-17', '2024-10-18', 'cold', 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-17 07:37:47', '2024-10-17 07:37:47', '2024-10-17 07:37:47', '2024-10-17 07:37:47', 1, 1, 'Admin', 'Admin'),
(7, 9, 1, '2024-10-17', '2024-10-17', 'headache', 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-17 08:56:00', '2024-10-17 08:56:00', '2024-10-17 08:56:00', '2024-10-17 08:56:00', 1, 1, 'Admin', 'Admin'),
(8, 1, 1, '2024-10-22', '2024-10-23', 'Sick', 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-22 01:52:20', '2024-10-22 01:52:20', '2024-10-22 01:52:20', '2024-10-26 03:45:39', 1, 1, 'Admin', 'Admin'),
(9, 10, 2, '2024-10-28', '2024-10-31', NULL, 2, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-10-28 09:12:16', '2024-10-28 09:12:16', '2024-10-28 09:12:16', '2024-10-28 09:12:16', 1, 1, 'Admin', 'Admin'),
(10, 1, 1, '2024-11-21', '2024-11-22', 'go hospital', 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-21 01:56:03', '2024-11-21 01:56:03', '2024-11-21 01:56:03', '2024-11-21 01:56:03', 1, 1, 'Admin', 'Admin'),
(11, 1, 1, '2024-11-27', '2024-11-28', 'go hospital', 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 02:04:41', '2024-11-27 02:04:41', '2024-11-27 02:04:41', '2024-11-27 02:04:41', 1, 1, 'Admin', 'Admin'),
(12, 7, 2, '2024-11-27', '2024-11-27', 'Day of', 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 02:05:15', '2024-11-27 02:05:15', '2024-11-27 02:05:15', '2024-11-27 02:05:15', 1, 1, 'Admin', 'Admin'),
(13, 11, 2, '2024-11-27', '2024-11-29', 'Go Home Town', 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 02:14:13', '2024-11-27 03:51:33', '2024-11-27 02:14:13', '2024-11-27 02:14:13', 1, 1, 'Admin', 'Admin'),
(15, 4, 2, '2024-11-27', '2024-11-30', 'Go Home Town', 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-27 08:34:14', '2024-11-27 08:34:14', '2024-11-27 08:34:14', '2024-11-27 08:34:14', 1, 1, 'Admin', 'Admin'),
(16, 9, 1, '2024-11-30', '2024-12-01', 'Sick', 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-30 01:59:31', '2024-11-30 01:59:31', '2024-11-30 01:59:31', '2024-11-30 01:59:31', 1, 1, 'Admin', 'Admin'),
(17, 8, 2, '2024-12-02', '2024-12-03', 'Go Home Town', 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-02 08:22:39', '2024-12-02 08:22:39', '2024-12-02 08:22:39', '2024-12-02 08:22:39', 1, 1, 'Admin', 'Admin'),
(19, 4, 2, '2024-12-14', '2024-12-14', 'Go Home Town', 1, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-12-14 01:40:23', '2024-12-14 01:40:23', '2024-12-14 01:40:23', '2024-12-14 01:40:23', 1, 1, 'Admin', 'Admin');

-- --------------------------------------------------------

--
-- Table structure for table `leave_changes`
--

CREATE TABLE `leave_changes` (
  `id` int(11) NOT NULL,
  `leave_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leave_statuses`
--

CREATE TABLE `leave_statuses` (
  `id` int(11) NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  `code` varchar(20) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leave_statuses`
--

INSERT INTO `leave_statuses` (`id`, `name`, `code`, `subs_id`) VALUES
(1, 'Pending', 'Pending', 0x1f70f792e749483492d8830538cc77e1),
(2, 'Approved', 'Approved', 0x1f70f792e749483492d8830538cc77e1),
(3, 'Rejected', 'Rejected', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `leave_types`
--

CREATE TABLE `leave_types` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` varchar(250) DEFAULT NULL,
  `max_days` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leave_types`
--

INSERT INTO `leave_types` (`id`, `name`, `description`, `max_days`, `branch_id`, `subs_id`) VALUES
(1, 'Sick Leave', 'Leave for illness or medical emergencies', 10, NULL, 0x1f70f792e749483492d8830538cc77e1),
(2, 'Vacation Leave', 'Annual vacation leave', 15, NULL, 0x1f70f792e749483492d8830538cc77e1),
(3, 'Maternity Leave', 'Leave for maternity', 90, NULL, 0x1f70f792e749483492d8830538cc77e1),
(4, 'Paternity Leave', 'Leave for paternity', 10, NULL, 0x1f70f792e749483492d8830538cc77e1),
(5, 'Bereavement Leave', 'Leave for attending to a family death', 5, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `loc_cities`
--

CREATE TABLE `loc_cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `name_kh` varchar(150) DEFAULT NULL,
  `is_capital` tinyint(4) DEFAULT 0,
  `create_user` varchar(50) DEFAULT '',
  `create_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(35) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `loc_lat` decimal(10,2) DEFAULT NULL,
  `loc_lng` decimal(10,2) DEFAULT NULL,
  `loc_url` varchar(250) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `subs_id` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loc_cities`
--

INSERT INTO `loc_cities` (`id`, `country_id`, `name`, `name_kh`, `is_capital`, `create_user`, `create_date`, `update_user`, `branch_id`, `loc_lat`, `loc_lng`, `loc_url`, `update_uid`, `updated_at`, `subs_id`, `created_at`, `create_uid`) VALUES
(1, 14, 'Phnom Penh', 'រាជធានីភ្នំពេញ', 1, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(2, 14, 'Kandal', 'ខេត្តកណ្តាល', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(3, 14, 'Kampong Cham', 'ខេត្តកំពង់ចាម', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(4, 14, 'Kampong Chhnang', 'ខេត្តកំពង់ឆ្នាំង', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(5, 14, 'Kampong Speu', 'ខេត្តកំពង់ស្ពឺ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(6, 14, 'Kampong Thom', 'ខេត្តកំពង់ធំ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(7, 14, 'Kampot', 'ខេត្តកំពត', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(8, 14, 'Koh Kong', 'ខេត្តកោះកុង', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(9, 14, 'Kratie', 'ខេត្តក្រចេះ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(10, 14, 'Mondulkiri', 'ខេត្តមណ្ឌលគិរី', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(11, 14, 'Oddar Meanchey', 'ខេត្តឧត្តរមានជ័យ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(12, 14, 'Pailin', 'ខេត្តប៉ៃលិន', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(13, 14, 'Preah Vihear', 'ខេត្តព្រះវិហារ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(14, 14, 'Prey Veng', 'ខេត្តព្រៃវែង', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(15, 14, 'Pursat', 'ខេត្តពោធិ៍សាត់', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(16, 14, 'Ratanakiri', 'ខេត្តរតនគិរី', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(17, 14, 'Siem Reap', 'ខេត្តសៀមរាប', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(18, 14, 'Preah Sihanouk', 'ខេត្តព្រះសីហនុ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(19, 14, 'Stung Treng', 'ខេត្តស្ទឹងត្រែង', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(20, 14, 'Svay Rieng', 'ខេត្តស្វាយរៀង', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(21, 14, 'Takeo', 'ខេត្តតាកែវ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(22, 14, 'Banteay Meanchey', 'ខេត្តបន្ទាយមានជ័យ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(23, 14, 'Battambang', 'ខេត្តបាត់ដំបង', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(24, 14, 'Kep', 'ខេត្តកែប', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1),
(25, 14, 'Tbong Khmum', 'ខេត្តត្បូងឃ្មុំ', 0, 'Admin', NULL, 'Admin', 1, NULL, NULL, NULL, 1, '2025-02-11 20:08:25', 0x1f70f792e749483492d8830538cc77e1, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `loc_communes`
--

CREATE TABLE `loc_communes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_id` bigint(20) UNSIGNED DEFAULT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `district_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(250) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `name_kh` varchar(100) DEFAULT NULL,
  `loc_lat` decimal(10,2) DEFAULT NULL,
  `loc_lng` decimal(10,2) DEFAULT NULL,
  `loc_url` varchar(250) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loc_communes`
--

INSERT INTO `loc_communes` (`id`, `country_id`, `city_id`, `district_id`, `name`, `branch_id`, `name_kh`, `loc_lat`, `loc_lng`, `loc_url`, `create_user`, `create_date`, `subs_id`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`) VALUES
(57, 14, 13, 37, 'ទន្លេបាសាក់', 1, 'ទន្លេបាសាក់', NULL, NULL, NULL, 'Puthea', '2021-11-21 23:57:18', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(58, 14, 13, 37, 'បឹងកេងកងទី ១', 1, 'បឹងកេងកងទី ១', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:00:18', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(59, 14, 13, 37, 'បឹងកេងកងទី ២', 1, 'បឹងកេងកងទី ២', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:00:30', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(60, 14, 13, 37, 'បឹងកេងកងទី ៣', 1, 'បឹងកេងកងទី ៣', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:00:53', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(61, 14, 13, 37, 'អូឡាំពិក', 1, 'អូឡាំពិក', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:01:34', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(62, 14, 13, 37, 'ទួលស្វាយព្រៃទី ១', 1, 'ទួលស្វាយព្រៃទី ១', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:01:53', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(63, 14, 13, 37, 'ទួលស្វាយព្រៃទី ២', 1, 'ទួលស្វាយព្រៃទី ២', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:02:08', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(64, 14, 13, 37, 'ទំនប់ទឹក', 1, 'ទំនប់ទឹក', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:02:24', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(65, 14, 13, 37, 'ទួលទំពូងទី២', 1, 'ទួលទំពូងទី២', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:02:38', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(66, 14, 13, 37, 'ទួលទំពូងទី១', 1, 'ទួលទំពូងទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:02:51', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(67, 14, 13, 37, 'បឹងត្របែក', 1, 'បឹងត្របែក', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:03:03', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(68, 14, 13, 37, 'ផ្សាដើមថ្កូវ', 1, 'ផ្សាដើមថ្កូវ', NULL, NULL, NULL, 'Puthea', '2021-11-22 00:03:13', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(69, 14, 13, 38, 'ដង្កោ', 1, 'ដង្កោ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:33:12', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(70, 14, 13, 38, 'ពងទឹក', 1, 'ពងទឹក', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:34:15', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(71, 14, 13, 38, 'ព្រៃវែង', 1, 'ព្រៃវែង', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:34:27', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(72, 14, 13, 38, 'ព្រៃស', 1, 'ព្រៃស', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:34:45', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(73, 14, 13, 38, 'ក្រាំងពង្រ', 1, 'ក្រាំងពង្រ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:34:54', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(74, 14, 13, 38, 'ប្រទះឡាង', 1, 'ប្រទះឡាង', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:35:11', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(75, 14, 13, 38, 'សាក់សំពៅ', 1, 'សាក់សំពៅ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:35:23', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(76, 14, 13, 38, 'ជយ័ជំនះ', 1, 'ជយ័ជំនះ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:35:34', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(77, 14, 13, 38, 'ផ្សាចាស់', 1, 'ផ្សាចាស់', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:35:54', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(78, 14, 13, 38, 'វត្តភ្នំ', 1, 'វត្តភ្នំ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:36:09', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(79, 14, 13, 39, 'ផ្សាដេប៉ូទី១', 1, 'ផ្សាដេប៉ូទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:37:43', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(80, 14, 13, 39, 'ផ្សាដេប៉ូទី២', 1, 'ផ្សាដេប៉ូទី២', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:48:19', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(81, 14, 13, 39, 'ផ្សាដេប៉ូទី៣', 1, 'ផ្សាដេប៉ូទី៣', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:48:31', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(82, 14, 13, 39, 'ទឹកល្អក់ទី១', 1, 'ទឹកល្អក់ទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:48:43', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(83, 14, 13, 39, 'ទឹកល្អក់ទី២', 1, 'ទឹកល្អក់ទី២', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:48:55', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(84, 14, 13, 39, 'ទឹកល្អក់ទី៣', 1, 'ទឹកល្អក់ទី៣', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:49:06', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(85, 14, 13, 39, 'បឹងកក់ទី១', 1, 'បឹងកក់ទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:49:17', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(86, 14, 13, 39, 'ជើងអែក', 1, 'ជើងអែក', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:49:53', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(87, 14, 13, 39, 'គងនយ', 1, 'គងនយ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:50:06', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(88, 14, 13, 39, 'ព្រែកកំពឹស', 1, 'ព្រែកកំពឹស', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:50:16', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(89, 14, 13, 39, 'រលួស', 1, 'រលួស', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:50:27', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(90, 14, 13, 39, 'ស្ពានថ្ម', 1, 'ស្ពានថ្ម', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:50:39', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(91, 14, 13, 39, 'ទៀន', 1, 'ទៀន', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:50:53', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(92, 14, 13, 40, 'អូឬស្សីទី១', 1, 'អូឬស្សីទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:51:40', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(93, 14, 13, 40, 'អូឬស្សីទី៣', 1, 'អូឬស្សីទី៣', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:52:11', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(94, 14, 13, 40, 'អូឬស្សីទី៤', 1, 'អូឬស្សីទី៤', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:52:11', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(95, 14, 13, 40, 'មនោរម្យ', 1, 'មនោរម្យ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:52:23', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(96, 14, 13, 40, 'មិត្តភាព', 1, 'មិត្តភាព', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:52:32', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(97, 14, 13, 40, 'វាលវង់', 1, 'វាលវង់', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:52:41', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(98, 14, 13, 40, 'បឹងព្រលិត', 1, 'បឹងព្រលិត', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:52:51', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(99, 14, 13, 41, 'ទួលសង្កែ', 1, 'ទួលសង្កែ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:53:08', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(100, 14, 13, 41, 'ស្វាយប៉ាក', 1, 'ស្វាយប៉ាក', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:53:21', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(101, 14, 13, 41, 'គីឡូម៉ែតលេខ៦', 1, 'គីឡូម៉ែតលេខ៦', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:53:32', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(102, 14, 13, 41, 'ឬស្សីកែង', 1, 'ឬស្សីកែង', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:53:43', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(103, 14, 13, 41, 'ច្រាំងចំរេះទី១', 1, 'ច្រាំងចំរេះទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:53:53', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(104, 14, 13, 41, 'ច្រាំងចំរេះទី២', 1, 'ច្រាំងចំរេះទី២', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:54:03', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(105, 14, 13, 42, 'ភ្នំពេញថ្មី', 1, 'ភ្នំពេញថ្មី', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:54:23', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(106, 14, 13, 42, 'ទឹកថ្លា', 1, 'ទឹកថ្លា', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:54:34', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(107, 14, 13, 42, 'ឈ្នួល', 1, 'ឈ្នួល', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:54:47', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(108, 14, 13, 42, 'ក្រាំងថ្នង់', 1, 'ក្រាំងថ្នង់', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:55:00', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(109, 14, 13, 43, 'ត្រពាំងក្រសាំង', 1, 'ត្រពាំងក្រសាំង', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:55:24', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(110, 14, 13, 43, 'ភ្លើងឆេះរទិះ', 1, 'ភ្លើងឆេះរទិះ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:55:43', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(111, 14, 13, 43, 'ចោមចៅ', 1, 'ចោមចៅ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:55:43', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(112, 14, 13, 43, 'កាកាប', 1, 'កាកាប', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:55:52', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(113, 14, 13, 43, 'សំរោងក្រោម', 1, 'សំរោងក្រោម', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:56:02', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(114, 14, 13, 43, 'បឹងធំ', 1, 'បឹងធំ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:56:11', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(115, 14, 13, 43, 'កំបូល', 1, 'កំបូល', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:56:22', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(116, 14, 13, 43, 'កន្ទោក', 1, 'កន្ទោក', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:56:32', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(117, 14, 13, 43, 'ឪឡោក', 1, 'ឪឡោក', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:56:42', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(118, 14, 13, 43, 'ស្នើរ', 1, 'ស្នើរ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:56:51', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(119, 14, 13, 44, 'ព្រែកភ្នៅ', 1, 'ព្រែកភ្នៅ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:57:08', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(120, 14, 13, 44, 'ពញាពន់', 1, 'ពញាពន់', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:57:18', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(121, 14, 13, 44, 'សំរោង', 1, 'សំរោង', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:57:27', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(122, 14, 13, 44, 'គោករកា', 1, 'គោករកា', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:57:38', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(123, 14, 13, 44, 'កន្សែង', 1, 'កន្សែង', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:57:47', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(124, 14, 13, 45, 'ផ្សារថ្មីទី១', 1, 'ផ្សារថ្មីទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:58:06', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(125, 14, 13, 45, 'ផ្សារថ្មីទី២', 1, 'ផ្សារថ្មីទី២', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:58:18', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(126, 14, 13, 45, 'ផ្សារថ្មីទី៣', 1, 'ផ្សារថ្មីទី៣', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:58:34', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(127, 14, 13, 45, 'បឹងរាំង', 1, 'បឹងរាំង', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:58:45', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(128, 14, 13, 45, 'ផ្សាកណ្ដាលទី១', 1, 'ផ្សាកណ្ដាលទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:58:54', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(129, 14, 13, 45, 'ផ្សាកណ្ដាលទី២', 1, 'ផ្សាកណ្ដាលទី២', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:59:03', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(130, 14, 13, 45, 'ចតុមុខ', 1, 'ចតុមុខ', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:59:17', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(131, 14, 13, 46, 'ស្ទឹងមានជយ័', 1, 'ស្ទឹងមានជយ័', NULL, NULL, NULL, 'Puthea', '2021-11-22 15:59:50', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(132, 14, 13, 46, 'បឹងទំពុន', 1, 'បឹងទំពុន', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:00:01', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(133, 14, 13, 46, 'ចាក់អង្រែលើ', 1, 'ចាក់អង្រែលើ', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:00:10', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(134, 14, 13, 46, 'ចាក់អង្រែក្រោម', 1, 'ចាក់អង្រែក្រោម', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:00:21', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(136, 14, 13, 47, 'ព្រែកលាប', 1, 'ព្រែកលាប', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:00:50', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(137, 14, 13, 47, 'ព្រែកតាសេក', 1, 'ព្រែកតាសេក', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:01:09', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(138, 14, 13, 47, 'កោះដាច់', 1, 'កោះដាច់', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:01:09', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(139, 14, 13, 47, 'បាក់ខែង', 1, 'បាក់ខែង', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:02:59', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(140, 14, 13, 48, 'ច្បាអំពៅទី១', 1, 'ច្បាអំពៅទី១', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:03:49', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(141, 14, 13, 48, 'ច្បាអំពៅទី២', 1, 'ច្បាអំពៅទី២', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:03:59', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(142, 14, 13, 48, 'និរោធ', 1, 'និរោធ', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:04:09', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(143, 14, 13, 48, 'ព្រែកប្រា', 1, 'ព្រែកប្រា', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:04:29', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(144, 14, 13, 48, 'វាលស្បូវ', 1, 'វាលស្បូវ', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:04:30', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(145, 14, 13, 48, 'ព្រែកអែង', 1, 'ព្រែកអែង', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:04:51', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(146, 14, 13, 48, 'ក្បាលកោះ', 1, 'ក្បាលកោះ', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:05:05', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(147, 14, 13, 38, 'ស្រះចក', 1, 'ស្រះចក', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:08:13', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(148, 14, 13, 40, 'អូឬស្សីទី២', 1, 'អូឬស្សីទី២', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:10:43', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(149, 14, 13, 48, 'ព្រែកថ្មី', 1, 'ព្រែកថ្មី', NULL, NULL, NULL, 'Puthea', '2021-11-22 16:13:40', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(150, 14, 13, 47, 'ជ្រោយចង្វារ', 1, 'ជ្រោយចង្វារ', NULL, NULL, NULL, 'Puthea', '2021-11-23 20:20:41', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(151, 14, 13, 39, 'Kabol', 1, 'Kabol', NULL, NULL, NULL, 'admin@gmail.com', '2021-12-24 01:45:20', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(152, NULL, NULL, 51, 'គោកព្រេច', NULL, 'គោកព្រេច', NULL, NULL, NULL, 'Admin', NULL, NULL, '2024-12-13 04:46:59', 1, '2024-12-13 04:46:59', 'Admin', 1),
(153, NULL, NULL, 51, 'កោះកុសល់', NULL, 'កោះកុសល់', NULL, NULL, NULL, 'Admin', NULL, NULL, '2024-12-13 04:47:27', 1, '2024-12-13 04:47:27', 'Admin', 1);

-- --------------------------------------------------------

--
-- Table structure for table `loc_countries`
--

CREATE TABLE `loc_countries` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `name_kh` varchar(100) NOT NULL,
  `nationality` varchar(150) DEFAULT NULL,
  `flag_file_name` varchar(150) DEFAULT NULL,
  `lang_code` varchar(10) DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `region` varchar(150) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `loc_lat` decimal(10,2) DEFAULT NULL,
  `loc_lng` decimal(10,2) DEFAULT NULL,
  `loc_url` varchar(250) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `nationality_kh` varchar(150) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `loc_countries`
--

INSERT INTO `loc_countries` (`id`, `name`, `name_kh`, `nationality`, `flag_file_name`, `lang_code`, `currency_code`, `region`, `create_user`, `create_date`, `branch_id`, `loc_lat`, `loc_lng`, `loc_url`, `create_uid`, `created_at`, `nationality_kh`, `update_uid`, `updated_at`, `update_user`, `subs_id`) VALUES
(14, 'Cambodia', 'Cambodia', 'Cambodian', NULL, NULL, 'KHR', 'Asia Pacific', 'Admin', '2021-11-21 23:30:12', 1, NULL, NULL, NULL, NULL, '2023-07-06 03:40:19', NULL, 1, '2024-12-26 10:14:06', 'Admin', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `loc_districts`
--

CREATE TABLE `loc_districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `name_kh` varchar(150) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT '',
  `create_date` timestamp NULL DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `loc_lat` decimal(10,2) DEFAULT NULL,
  `loc_lng` decimal(10,2) DEFAULT NULL,
  `loc_url` varchar(250) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loc_districts`
--

INSERT INTO `loc_districts` (`id`, `city_id`, `name`, `name_kh`, `create_user`, `create_date`, `branch_id`, `loc_lat`, `loc_lng`, `loc_url`, `subs_id`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`) VALUES
(35, 12, 'ខណ្ឌចំការមន', 'ខណ្ឌចំការមន', 'Puthea', '2021-11-21 23:40:17', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(36, 12, 'ខណ្ឌ័ដង្កោ', 'ខណ្ឌ័ដង្កោ', 'Puthea', '2021-11-21 23:40:59', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(37, 13, 'ខណ្ឌ័ចំការមន', 'ខណ្ឌ័ចំការមន', 'Sopha', '2021-11-21 23:42:11', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(38, 13, 'ខណ្ឌ័ដង្កោ', 'ខណ្ឌ័ដង្កោ', 'Sopha', '2021-11-21 23:42:27', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(39, 13, 'ខណ្ឌ័ទួលគក', 'ខណ្ឌ័ទួលគក', 'Puthea', '2021-11-21 23:44:55', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(40, 13, 'ខណ្ឌ័៧មករា', 'ខណ្ឌ័៧មករា', 'Puthea', '2021-11-21 23:49:35', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(41, 13, 'ខណ្ឌ័ឬស្សីកែវ', 'ខណ្ឌ័ឬស្សីកែវ', 'Puthea', '2021-11-21 23:50:18', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(42, 13, 'ខណ្ឌ័សែនសុខ', 'ខណ្ឌ័សែនសុខ', 'Puthea', '2021-11-21 23:50:40', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(43, 13, 'ខណ្ឌ័ពោសែនជយ័', 'ខណ្ឌ័ពោសែនជយ័', 'Puthea', '2021-11-21 23:50:54', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(44, 13, 'ខណ្ឌ័ព្រែកភ្នៅ', 'ខណ្ឌ័ព្រែកភ្នៅ', 'Puthea', '2021-11-21 23:51:16', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(45, 13, 'ខណ្ឌ័ដូនពេញ', 'ខណ្ឌ័ដូនពេញ', 'Puthea', '2021-11-21 23:51:37', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(46, 13, 'ខណ្ឌ័មានជយ័', 'ខណ្ឌ័មានជយ័', 'Puthea', '2021-11-21 23:51:58', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(47, 13, 'ខណ្ឌ័ជ្រោយចង្វារ', 'ខណ្ឌ័ជ្រោយចង្វារ', 'Puthea', '2021-11-21 23:52:15', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(48, 13, 'ខណ្ឌ័ច្បាអំពៅ', 'ខណ្ឌ័ច្បាអំពៅ', 'Puthea', '2021-11-21 23:52:32', 1, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(50, 14, 'គិរីវង់', 'គិរីវង់', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 02:09:52', 1, '2024-12-13 02:09:52', 'Admin', 1),
(51, 15, 'គិរីវង់', 'គិរីវង់', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 02:10:13', 1, '2024-12-13 02:10:13', 'Admin', 1),
(53, 14, 'undefinedcvfd', 'undefinedcvfd', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 02:37:20', 1, '2024-12-13 02:37:20', 'Admin', 1),
(54, 15, 'ទ្រាំង', NULL, 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 03:06:13', 1, '2024-12-13 03:19:23', 'Admin', 1),
(55, 15, 'កោះអណ្ដែត', 'កោះអណ្ដែត', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 03:19:59', 1, '2024-12-13 03:19:59', 'Admin', 1),
(56, 16, 'ស្អាង', 'ស្អាង', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 03:48:54', 1, '2024-12-13 03:48:54', 'Admin', 1),
(57, 15, 'បុរីជលសារ', 'បុរីជលសារ', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 03:49:52', 1, '2024-12-13 03:49:52', 'Admin', 1),
(58, 15, 'ទ្រាំកក់', 'ទ្រាំកក់', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 03:57:09', 1, '2024-12-13 03:57:09', 'Admin', 1),
(59, 15, 'បាទី', 'បាទី', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 04:00:33', 1, '2024-12-13 04:00:33', 'Admin', 1),
(60, 16, 'ខ្សាច់កណ្ដាល', 'ខ្សាច់កណ្ដាល', 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-13 04:06:10', 1, '2024-12-13 04:06:10', 'Admin', 1);

-- --------------------------------------------------------

--
-- Table structure for table `loc_villages`
--

CREATE TABLE `loc_villages` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `name_kh` varchar(100) NOT NULL,
  `commune_id` int(11) NOT NULL,
  `create_user` varchar(50) NOT NULL,
  `create_date` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `subs_id` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`, `subs_id`) VALUES
(1, '2024_05_27_150312_create_os_supplier_bills_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, '2024_05_27_153424_create_os_suppliers_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, '2024_05_27_154222_create_os_shipment_code_control_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, '2024_05_27_154956_create_sender_type_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, '2024_05_27_155425_create_sender_statuses_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, '2024_05_27_155827_create_sender_price_list_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(7, '2024_05_27_160628_create_sender_code_control_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, '2024_05_27_161709_create_sender_classes_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(9, '2024_05_27_162852_create_sender_business_types_table', 1, 0x1f70f792e749483492d8830538cc77e1),
(10, '2024_05_28_094852_create_price_list_names_table', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL COMMENT 'user_id is the sanser_id or driver_id',
  `message` varchar(500) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `expiry_time` timestamp NULL DEFAULT NULL,
  `is_read` tinyint(4) NOT NULL DEFAULT 0,
  `image_url` varchar(350) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_class` varchar(25) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_uid` int(11) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT 1,
  `create_user` varchar(255) DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `app_id` binary(16) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `photo_file_name` varchar(150) DEFAULT NULL,
  `detail_id` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `branch_id`, `user_id`, `message`, `title`, `expiry_time`, `is_read`, `image_url`, `created_at`, `user_class`, `updated_at`, `update_uid`, `create_uid`, `category_id`, `create_user`, `update_user`, `subs_id`, `app_id`, `update_date`, `photo_file_name`, `detail_id`, `create_date`) VALUES
(1, 1, NULL, 'Some test message', 'Test Title', '2023-09-17 08:51:23', 0, NULL, '2023-09-15 08:51:23', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(2, 1, NULL, 'Message to students', 'Test Title', '2023-09-17 08:51:23', 0, NULL, '2023-09-15 08:51:23', 'student', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(3, 1, 2, 'Some test message', 'Test Title', '2023-09-17 08:52:01', 0, NULL, '2023-09-15 08:52:01', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(4, 1, 2, 'Message to students', 'Test Title', '2023-09-17 08:52:01', 0, NULL, '2023-09-15 08:52:01', 'student', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(5, 1, 2, 'Some test message', 'Test Title', '2023-09-17 08:53:01', 0, NULL, '2023-09-15 08:53:01', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(6, 1, 2, 'Some test message', 'Test Title', '2023-09-17 08:53:40', 0, NULL, '2023-09-15 08:53:40', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(7, 1, 2, 'Message to students', 'Test Title', '2023-09-17 08:53:40', 0, NULL, '2023-09-15 08:53:40', 'student', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(8, 1, 2, 'Some test message', 'Test Title', '2023-09-17 08:56:48', 0, NULL, '2023-09-15 08:56:48', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(9, 1, 33, 'Some test message', 'Test Title', '2023-09-17 09:13:45', 0, NULL, '2023-09-15 09:13:45', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(10, 1, 33, 'Some test message', 'Test Title', '2023-09-17 09:15:25', 0, NULL, '2023-09-15 09:15:25', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(11, 1, 33, 'Some test message', 'Test Title', '2023-09-17 09:17:13', 0, NULL, '2023-09-15 09:17:13', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(12, 1, 2, 'Some test message', 'Test Title', '2023-09-17 09:17:29', 0, NULL, '2023-09-15 09:17:29', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(13, 1, 2, 'Some test message', 'Test Title', '2023-09-17 09:18:59', 0, NULL, '2023-09-15 09:18:59', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(14, 1, 2, 'Some test message', 'Test Title', '2023-09-17 09:20:28', 0, NULL, '2023-09-15 09:20:28', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(15, 1, 2, 'Some test message', 'Test Title', '2023-09-17 09:22:59', 0, NULL, '2023-09-15 09:22:59', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(16, 1, 33, 'Some test message', 'Test Title', '2023-09-17 09:25:00', 0, NULL, '2023-09-15 09:25:00', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(17, 1, 33, 'Some test message', 'Test Title', '2023-09-17 09:47:28', 0, NULL, '2023-09-15 09:47:28', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(18, 1, 33, 'Some test message', 'Test Title', '2023-09-17 09:50:47', 0, NULL, '2023-09-15 09:50:47', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(19, 1, 33, 'Some test message', 'Test Title', '2023-09-17 09:52:34', 0, NULL, '2023-09-15 09:52:34', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(20, 1, 33, 'Some test message', 'Test Title', '2023-09-17 09:56:19', 0, NULL, '2023-09-15 09:56:19', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(21, 1, NULL, 'Some test message', 'Test Title', '2023-09-17 09:57:38', 0, NULL, '2023-09-15 09:57:38', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(22, 1, NULL, 'Some test message', 'Test Title', '2023-09-17 09:58:25', 0, NULL, '2023-09-15 09:58:25', 'parent', '2023-09-18 09:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(23, 1, 3, 'Some test message', 'Test Private Message', '2023-10-09 04:29:47', 0, NULL, '2023-10-06 04:29:47', 'parent', '2023-10-06 04:29:47', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(24, 1, 3, 'Some test message', 'Test Private Message123', '2023-10-09 04:30:17', 0, NULL, '2023-10-06 04:30:17', 'parent', '2023-10-06 04:30:17', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(25, 1, NULL, 'Test message from AdminTester', 'Test Title', '2023-10-09 04:34:20', 0, NULL, '2023-10-06 04:34:20', 'parent', '2023-10-06 04:34:20', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(26, 1, NULL, 'Test message from AdminTester', 'Test Title', '2023-10-09 04:34:56', 0, NULL, '2023-10-06 04:34:56', 'parent', '2023-10-06 04:34:56', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(27, 1, NULL, 'Test message from AdminTester', 'Test Title', '2023-10-09 04:40:45', 0, NULL, '2023-10-06 04:40:45', 'parent', '2023-10-06 04:40:45', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(28, 1, NULL, 'Test message from AdminTester', 'Test Title', '2023-10-09 04:42:11', 0, NULL, '2023-10-06 04:42:11', 'parent', '2023-10-06 04:42:11', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(29, 1, NULL, 'Testinvoice(V12023-00008) Not Paid', 'Test Title', '2023-10-09 05:11:49', 0, NULL, '2023-10-06 05:11:49', 'parent', '2023-10-06 05:11:49', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(30, 1, NULL, 'Testinvoice(V12023-00009) Not Paid', 'Test Title', '2023-10-09 05:14:02', 0, NULL, '2023-10-06 05:14:02', 'parent', '2023-10-06 05:14:02', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(31, 1, NULL, 'Testinvoice(V12023-00010) Not Paid', 'Test Title', '2023-10-09 05:15:24', 0, NULL, '2023-10-06 05:15:24', 'parent', '2023-10-06 05:15:24', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(32, 1, NULL, 'test send invoice', 'Test Title', '2023-10-09 05:16:32', 0, NULL, '2023-10-06 05:16:32', 'parent', '2023-10-06 05:16:32', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(33, 1, 3, 'Some test message', 'Test Private Message123', '2023-10-09 05:17:48', 0, NULL, '2023-10-06 05:17:48', 'parent', '2023-10-06 05:17:48', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(34, 1, NULL, 'test send invoice', 'Test Title', '2023-10-09 05:18:33', 0, NULL, '2023-10-06 05:18:33', 'parent', '2023-10-06 05:18:33', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(35, 1, NULL, 'test send Invoice Details', 'Test Title', '2023-10-09 05:20:13', 0, NULL, '2023-10-06 05:20:13', 'parent', '2023-10-06 05:20:13', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(36, 1, NULL, 'Test(V12023-00014)', 'Test Title', '2023-10-09 05:21:40', 0, NULL, '2023-10-06 05:21:40', 'parent', '2023-10-06 05:21:40', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(37, 1, NULL, 'Test(V12023-00015)Not Paid', 'Test Title', '2023-10-09 05:47:12', 0, NULL, '2023-10-06 05:47:12', 'parent', '2023-10-06 05:47:12', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(38, 1, NULL, 'Test(V12023-00016)unpaid120.00', 'Test Title', '2023-10-09 05:49:06', 0, NULL, '2023-10-06 05:49:06', 'parent', '2023-10-06 05:49:06', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(39, 1, NULL, 'Test(V12023-00017)unpaid(v.due_amount)', 'Test Title', '2023-10-09 05:50:09', 0, NULL, '2023-10-06 05:50:09', 'parent', '2023-10-06 05:50:09', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(40, 1, NULL, 'Test(V12023-00019)unpaid(55.00)', 'Test Title', '2023-10-09 05:53:57', 0, NULL, '2023-10-06 05:53:57', 'parent', '2023-10-06 05:53:57', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(41, 1, NULL, 'Name:Test(Invoice Number:V12023-00020)unpaid(80.50)', 'Test Title', '2023-10-09 06:33:28', 0, NULL, '2023-10-06 06:33:28', 'parent', '2023-10-06 06:33:28', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(42, 1, NULL, 'Check in 20 min late', 'Invoice', '2023-10-09 17:20:22', 0, NULL, '2023-10-06 17:20:22', 'parent', '2023-10-06 10:20:22', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(43, 1, NULL, 'Check out 20 min late', 'Invoice', '2023-10-09 17:22:18', 0, NULL, '2023-10-06 17:22:18', 'parent', '2023-10-06 10:22:18', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(44, 1, NULL, 'Check in 20 min late', 'Invoice', '2023-10-09 17:27:04', 0, NULL, '2023-10-06 17:27:04', 'parent', '2023-10-06 10:27:04', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(45, 1, NULL, 'Check out 20 min late', 'Invoice', '2023-10-09 17:27:55', 0, NULL, '2023-10-06 17:27:55', 'parent', '2023-10-06 10:27:55', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(46, 1, NULL, 'Check in 20 min late', 'Invoice', '2023-10-09 18:36:34', 0, NULL, '2023-10-06 18:36:34', 'parent', '2023-10-06 11:36:34', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(47, 1, 2, 'Your child testaudio has checked out', 'Student Attendance', '2023-10-09 23:31:23', 0, NULL, '2023-10-06 23:31:23', 'parent', '2023-10-06 16:31:23', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(48, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 09:44:55', 0, NULL, '2023-10-07 09:44:55', 'parent', '2023-10-07 02:44:55', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(49, 1, 2, 'Your child testaudio has checked out', 'Student Attendance', '2023-10-10 09:45:12', 0, NULL, '2023-10-07 09:45:12', 'parent', '2023-10-07 02:45:12', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(50, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 09:46:11', 0, NULL, '2023-10-07 09:46:11', 'parent', '2023-10-07 02:46:11', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(51, 1, 2, 'Your child testaudio has checked out', 'Student Attendance', '2023-10-10 09:46:17', 0, NULL, '2023-10-07 09:46:17', 'parent', '2023-10-07 02:46:17', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(52, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 09:47:57', 0, NULL, '2023-10-07 09:47:57', 'parent', '2023-10-07 02:47:57', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(53, 1, 2, 'Your child testaudio has checked out', 'Student Attendance', '2023-10-10 09:48:10', 0, NULL, '2023-10-07 09:48:10', 'parent', '2023-10-07 02:48:10', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(54, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 09:49:15', 0, NULL, '2023-10-07 09:49:15', 'parent', '2023-10-07 02:49:15', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(55, 1, 2, 'Your child testaudio has checked out', 'Student Attendance', '2023-10-10 09:49:20', 0, NULL, '2023-10-07 09:49:20', 'parent', '2023-10-07 02:49:20', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(56, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 09:49:57', 0, NULL, '2023-10-07 09:49:57', 'parent', '2023-10-07 02:49:57', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(57, 1, 2, 'Your child testaudio has checked out', 'Student Attendance', '2023-10-10 09:50:07', 0, NULL, '2023-10-07 09:50:07', 'parent', '2023-10-07 02:50:07', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(58, 1, 3, 'Your child Keo Vesna has checked in', 'Student Attendance', '2023-10-10 14:20:55', 0, NULL, '2023-10-07 14:20:55', 'parent', '2023-10-07 07:20:55', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(59, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 14:34:22', 0, NULL, '2023-10-07 14:34:22', 'parent', '2023-10-07 07:34:23', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(60, 1, 2, 'Your child testaudio has checked out', 'Student Attendance', '2023-10-10 14:35:32', 0, NULL, '2023-10-07 14:35:32', 'parent', '2023-10-07 07:35:32', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(61, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 17:22:47', 0, NULL, '2023-10-07 17:22:47', 'parent', '2023-10-07 10:22:57', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(62, 1, 2, 'Your child testaudio has checked out', 'Student Attendance', '2023-10-10 17:25:26', 0, NULL, '2023-10-07 17:25:26', 'parent', '2023-10-07 10:25:32', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(63, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 17:28:58', 0, NULL, '2023-10-07 17:28:58', 'parent', '2023-10-07 10:28:58', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(64, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 17:31:36', 0, NULL, '2023-10-07 17:31:36', 'parent', '2023-10-07 10:31:36', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(65, 1, 2, 'Your child testaudio has checked in', 'Student Attendance', '2023-10-10 17:35:07', 0, NULL, '2023-10-07 17:35:07', 'parent', '2023-10-07 10:35:07', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(66, 1, 3, 'Your child Keo Vesna has checked in', 'Student Attendance', '2023-10-10 17:56:57', 0, NULL, '2023-10-07 17:56:57', 'parent', '2023-10-07 10:56:58', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(67, 1, 3, 'Some test message', 'Test Private Message123', '2023-10-11 11:53:36', 0, NULL, '2023-10-08 11:53:36', 'parent', '2023-10-08 04:53:36', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(68, 1, 7, 'Your child sok kea has checked in', 'Student Attendance', '2023-10-13 13:19:42', 1, NULL, '2023-10-10 13:19:42', 'parent', '2023-10-10 06:19:42', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(69, 1, 7, 'Your child sok kea has checked in', 'Student Attendance', '2023-10-13 13:25:20', 1, NULL, '2023-10-10 13:25:20', 'parent', '2023-10-10 06:25:20', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(70, 1, 7, 'Your child student1 has checked in', 'Student Attendance', '2023-10-13 13:39:16', 1, NULL, '2023-10-10 13:39:16', 'parent', '2023-10-10 06:39:16', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(71, 1, 7, 'Your child student1 has checked out', 'Student Attendance', '2023-10-13 13:40:25', 1, NULL, '2023-10-10 13:40:25', 'parent', '2023-10-10 06:40:26', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(72, 1, 7, 'Your child Sok Kea has checked in', 'Student Attendance', '2023-10-13 13:45:21', 1, NULL, '2023-10-10 13:45:21', 'parent', '2023-10-10 06:45:21', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(73, 1, 7, 'Your child Sok Kea has checked out', 'Student Attendance', '2023-10-13 13:46:07', 1, NULL, '2023-10-10 13:46:07', 'parent', '2023-10-10 06:46:07', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(74, 1, 7, 'Your child Sok Kea has checked in', 'Student Attendance', '2023-10-14 16:41:15', 1, NULL, '2023-10-11 16:41:15', 'parent', '2023-10-11 09:41:15', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(75, 1, 7, 'Your child Sok Kea has checked out', 'Student Attendance', '2023-10-14 16:42:06', 1, NULL, '2023-10-11 16:42:06', 'parent', '2023-10-11 09:42:06', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(76, 1, 7, 'Your child Sok Kea has checked in', 'Student Attendance', '2023-10-14 16:44:25', 1, NULL, '2023-10-11 16:44:25', 'parent', '2023-10-11 09:44:25', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(77, 1, 7, 'Your child Sok Kea has checked in', 'Student Attendance', '2023-10-14 16:48:50', 1, NULL, '2023-10-11 16:48:50', 'parent', '2023-10-11 09:48:50', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(78, 1, 7, 'Your child Sok Kea has checked out', 'Student Attendance', '2023-10-14 16:49:12', 1, NULL, '2023-10-11 16:49:12', 'parent', '2023-10-11 09:49:12', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(79, 1, 3, 'Some test message', 'Test Private Message123', '2023-10-19 14:35:14', 0, NULL, '2023-10-16 14:35:14', 'parent', '2023-10-16 07:35:16', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(80, 1, 8, 'Some test message', 'Test Private Message123', '2023-10-19 14:35:37', 0, NULL, '2023-10-16 14:35:37', 'parent', '2023-10-16 07:35:38', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(81, 1, 7, 'Some test message', 'Test Private Message123', '2023-10-19 14:36:04', 1, NULL, '2023-10-16 14:36:04', 'parent', '2023-10-16 07:36:05', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(82, 1, 7, 'Some test message', 'Test Private Message123', '2023-10-19 14:43:21', 1, NULL, '2023-10-16 14:43:21', 'parent', '2023-10-16 07:43:22', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(83, 1, 7, 'Some test message', 'Test Private Message123', '2023-10-19 14:46:23', 1, NULL, '2023-10-16 14:46:23', 'parent', '2023-10-16 07:46:23', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(84, 1, NULL, 'Some test message', 'Test Private Message123', '2023-10-19 14:47:23', 0, NULL, '2023-10-16 14:47:23', 'parent', '2023-10-16 07:47:23', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(85, 1, 7, 'Some test message', 'Test Private Message123', '2023-10-19 15:21:20', 1, NULL, '2023-10-16 15:21:20', 'parent', '2023-10-16 08:21:22', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(86, 1, 7, 'Some test message', 'Test Private Message123', '2023-10-19 15:29:12', 1, NULL, '2023-10-16 15:29:12', 'parent', '2023-10-16 08:29:13', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(87, 1, 7, 'Some test message', 'Test Private Message123', '2023-10-20 16:27:35', 1, NULL, '2023-10-17 16:27:35', 'parent', '2023-10-17 09:27:35', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(88, 1, 7, 'Some test OK', 'Test Private Message13', '2023-10-20 16:28:02', 1, NULL, '2023-10-17 16:28:02', 'parent', '2023-10-17 09:28:02', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(89, 1, 7, 'Your child Sok Kea has checked in', 'Student Attendance', '2023-10-21 16:46:36', 1, NULL, '2023-10-18 16:46:36', 'parent', '2023-10-18 09:46:36', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(90, 1, 7, 'Your child Sok Kea has checked out', 'Student Attendance', '2023-10-21 16:46:45', 1, NULL, '2023-10-18 16:46:45', 'parent', '2023-10-18 09:46:45', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(91, 1, 7, 'Your child Sok Kea has checked in', 'Student Attendance', '2023-10-21 16:49:09', 1, NULL, '2023-10-18 16:49:09', 'parent', '2023-10-18 09:49:09', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(92, 1, 7, 'Your child Sok Kea has checked out', 'Student Attendance', '2023-10-21 16:49:15', 1, NULL, '2023-10-18 16:49:15', 'parent', '2023-10-18 09:49:15', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(93, 1, 7, 'Your child Sok Kea has checked in', 'Student Attendance', '2023-10-21 16:50:59', 1, NULL, '2023-10-18 16:50:59', 'parent', '2023-10-18 09:50:59', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(94, 1, 7, 'Your child Sok Kea has checked out', 'Student Attendance', '2023-10-21 16:51:04', 1, NULL, '2023-10-18 16:51:04', 'parent', '2023-10-18 09:51:04', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL),
(95, 1, 7, 'Some test message', 'Test Private Message123', '2023-11-12 10:18:34', 0, NULL, '2023-11-09 10:18:34', 'parent', '2023-11-09 03:18:34', NULL, NULL, 1, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notification_reads`
--

CREATE TABLE `notification_reads` (
  `id` int(11) NOT NULL,
  `notif_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL COMMENT 'user_id is official_id such as sender_id or driver_id',
  `create_date` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notif_categories`
--

CREATE TABLE `notif_categories` (
  `id` int(11) NOT NULL,
  `notif_category` varchar(50) NOT NULL,
  `title_color` varchar(50) DEFAULT NULL,
  `text_color` varchar(50) DEFAULT NULL,
  `app_id` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notif_categories`
--

INSERT INTO `notif_categories` (`id`, `notif_category`, `title_color`, `text_color`, `app_id`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`, `subs_id`) VALUES
(1, 'default', '000000', '191919', 'default', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(2, 'lead_qualified', '089349', '191919', '554C7FF2155D11EC89909781A8B0D7BML', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(3, 'lead_disqualified', 'f5510f', '191919', '554C7FF2155D11EC89909781A8B0D7BML', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(4, 'payment_success', '11d54f', '191919', '554C7FF2155D11EC89909781A8B0D7BML', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(5, 'lead_deleted', 'f5510f', '191919', '554C7FF2155D11EC89909781A8B0D7BML', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(6, 'new_info', '1164d5', '191919', '554C7FF2155D11EC89909781A8B0D7BML', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(7, 'new_merchant', '11d54f', '191919', '554C7FF2155D11EC89909781A8B0D7BML', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(8, 'lost_deal', 'f5510f', '191919', '554C7FF2155D11EC89909781A8B0D7BML', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `notif_last_clearing_date`
--

CREATE TABLE `notif_last_clearing_date` (
  `last_clearing_date` date NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

CREATE TABLE `organizations` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `organizations`
--

INSERT INTO `organizations` (`id`, `name`, `address`, `created_at`, `updated_at`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'Vectorasoft', 'Vectorasoft Co., Ltd, AP-1151, Aphivath BLV, Dermkor, Chongva, Chroy Changva. , Phnom Penh, Cambodia', '2024-10-18 03:47:31', '2024-10-18 03:47:31', NULL, NULL, NULL, ''),
(2, 'APD BANK', 'Vectorasoft Co., Ltd, រាជធានី, AP-1151, Aphivath BLV, Dermkor, Chongva, Chroy Changva. , Phnom Penh, Cambodia', '2024-10-18 03:47:31', '2024-10-18 03:47:31', NULL, NULL, NULL, '');

-- --------------------------------------------------------

--
-- Table structure for table `os_shipment_code_control`
--

CREATE TABLE `os_shipment_code_control` (
  `id` int(10) UNSIGNED NOT NULL,
  `branch_id` int(11) NOT NULL,
  `last_id` int(11) DEFAULT NULL,
  `prefix` varchar(10) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `os_suppliers`
--

CREATE TABLE `os_suppliers` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `phone_number` varchar(25) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `referrer_id` int(11) DEFAULT NULL,
  `price_list_id` int(11) NOT NULL,
  `code` varchar(11) DEFAULT NULL,
  `photo_file_name` varchar(255) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `status_code` varchar(20) DEFAULT 'active',
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT current_timestamp(),
  `create_date` timestamp NULL DEFAULT current_timestamp(),
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `os_supplier_bills`
--

CREATE TABLE `os_supplier_bills` (
  `id` int(10) UNSIGNED NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `supplier_email` varchar(100) DEFAULT NULL,
  `supplier_address` varchar(255) DEFAULT NULL,
  `bill_type` varchar(20) DEFAULT '1' COMMENT '1=informal,2=commercial,3=tax',
  `amount` decimal(10,2) DEFAULT 0.00,
  `discount_percent` decimal(10,2) DEFAULT 0.00,
  `discount_amount` decimal(10,2) DEFAULT 0.00,
  `discount_type` varchar(35) DEFAULT NULL,
  `amount_due` decimal(10,2) DEFAULT 0.00,
  `issue_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `due_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `pmt_terms` varchar(25) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `paid_amount` decimal(10,2) DEFAULT 0.00,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `created_at`, `updated_at`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(2, 'Cheque', '2023-09-11 03:40:11', '2023-10-03 02:45:55', NULL, 1, NULL, 'Samsethy', NULL, 0x1f70f792e749483492d8830538cc77e1),
(3, 'ABA', '2023-09-11 03:40:11', '2023-10-03 05:32:01', NULL, 1, NULL, 'Samsethy', NULL, 0x1f70f792e749483492d8830538cc77e1),
(4, 'Acleda', '2023-09-11 03:40:11', '2023-09-11 03:40:11', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(9, 'Cash', '2023-10-02 10:02:41', '2023-10-02 10:02:41', 1, 1, 'Samsethy', 'Samsethy', NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `payrolls`
--

CREATE TABLE `payrolls` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `month` int(11) NOT NULL,
  `year` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `p_number` int(11) DEFAULT NULL,
  `total` decimal(16,2) DEFAULT 0.00,
  `head_count` int(11) NOT NULL DEFAULT 0,
  `authorized` int(11) DEFAULT NULL COMMENT '0.Panding\r\n1.Approved\r\n',
  `disbursed` int(11) DEFAULT NULL COMMENT '0.Panding\r\n1.Success',
  `currency_code` varchar(5) DEFAULT NULL,
  `exchange_rate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `auth_user` varchar(100) DEFAULT NULL,
  `auth_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `disburse_user` varchar(100) DEFAULT NULL,
  `disburse_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_disburse_id` binary(16) DEFAULT NULL,
  `auth_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payrolls`
--

INSERT INTO `payrolls` (`id`, `name`, `month`, `year`, `start_date`, `end_date`, `p_number`, `total`, `head_count`, `authorized`, `disbursed`, `currency_code`, `exchange_rate`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `auth_user`, `auth_date`, `disburse_user`, `disburse_date`, `last_disburse_id`, `auth_uid`) VALUES
(1, 'October 2024', 10, 2024, '2024-10-01', '2024-10-31', 1, 28704596.77, 8, 0, 0, 'KHR', 40.87, '2024-10-30 01:51:32', '2024-12-04 04:46:14', '2024-10-30 01:51:32', '2024-12-18 05:09:16', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-02-15 09:56:09', NULL, '2024-12-30 11:04:39', NULL, NULL),
(2, 'November 2024', 11, 2024, '2024-11-01', '2024-11-30', 1, 30381500.00, 9, 1, 1, 'KHR', 40.82, '2024-10-30 01:52:06', '2024-12-04 08:57:15', '2024-10-30 01:52:06', '2024-12-30 11:22:07', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Admin', '2025-02-15 09:56:51', NULL, '2024-12-30 11:04:39', 0xcfbb65046b4e4893b09b14f1decca1b5, 1),
(3, 'December 2024', 12, 2024, '2024-12-01', '2024-12-31', 1, 77550403.22, 12, 1, 1, 'KHR', 40.82, '2024-10-30 01:52:44', '2024-11-29 04:44:57', '2024-10-30 01:52:44', '2025-01-19 09:59:46', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', NULL, '2024-12-30 11:04:39', NULL, NULL),
(4, 'January 2025', 1, 2025, '2025-01-01', '2025-01-31', 1, 125117500.20, 13, 1, 0, 'KHR', 40.87, '2024-10-30 01:53:28', '2024-11-29 04:51:43', '2024-10-30 01:53:28', '2025-01-19 10:00:08', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', NULL, '2024-12-30 11:04:39', NULL, NULL),
(5, 'Februry 2025', 2, 2025, '2025-02-01', '2025-02-28', 1, 93956456.00, 13, 1, 0, 'USD', 41.12, '2024-10-30 01:54:10', '2024-10-30 01:54:10', '2024-10-30 01:54:10', '2025-01-19 10:36:08', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Admin', '2025-02-18 04:20:56', NULL, '2024-12-30 11:04:39', NULL, 1),
(9, 'Apr2025', 4, 2025, '2025-04-01', '2025-04-30', 0, 125117500.20, 13, 1, 0, 'KHR', 4050.00, '2025-01-19 10:33:51', '2025-01-19 10:33:51', '2025-01-19 10:33:51', '2025-01-19 10:42:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:33:51', NULL, '2025-01-19 10:33:51', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payroll_disbursements`
--

CREATE TABLE `payroll_disbursements` (
  `id` binary(16) NOT NULL,
  `description` varchar(250) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `total` decimal(15,4) DEFAULT 0.0000,
  `currency_code` varchar(10) DEFAULT NULL,
  `head_count` int(11) DEFAULT 0,
  `payroll_id` int(11) DEFAULT NULL,
  `disburse_id` int(11) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_disbursements`
--

INSERT INTO `payroll_disbursements` (`id`, `description`, `create_uid`, `update_uid`, `create_user`, `update_user`, `created_at`, `updated`, `branch_id`, `total`, `currency_code`, `head_count`, `payroll_id`, `disburse_id`, `subs_id`, `updated_at`) VALUES
(0x358ffff619f7490983486c37ff34bd62, 'disbursement by Admin at 15-Feb-2025 05:10', 1, 1, 'Admin', 'Admin', '2025-02-15 10:10:22', '2025-02-15 10:10:22', 1, 93956456.0000, 'USD', 13, 5, NULL, 0x1f70f792e749483492d8830538cc77e1, '2025-02-15 10:10:22'),
(0x6674968d7fab4d9a8bef9bbb37838a80, 'disbursement by Admin at 18-Feb-2025 11:22', 1, 1, 'Admin', 'Admin', '2025-02-18 04:22:52', '2025-02-18 04:22:52', 1, 93956456.0000, 'USD', 13, 5, NULL, 0x1f70f792e749483492d8830538cc77e1, '2025-02-18 04:22:52'),
(0xcfbb65046b4e4893b09b14f1decca1b5, 'disbursement by Admin at 15-Feb-2025 05:02', 1, 1, 'Admin', 'Admin', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 30381500.0000, 'KHR', 9, 2, NULL, 0x1f70f792e749483492d8830538cc77e1, '2025-02-15 10:02:00');

-- --------------------------------------------------------

--
-- Table structure for table `payroll_list`
--

CREATE TABLE `payroll_list` (
  `id` int(10) UNSIGNED NOT NULL,
  `payroll_id` int(11) DEFAULT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `salary` decimal(15,4) DEFAULT 0.0000,
  `benefit_taxable` decimal(15,4) DEFAULT 0.0000,
  `benefit_non_tax` decimal(15,4) DEFAULT 0.0000,
  `benefit_flat_rate` varchar(250) DEFAULT NULL,
  `deduction` decimal(15,4) DEFAULT 0.0000,
  `tax_rate` decimal(10,0) NOT NULL DEFAULT 0,
  `count_day` int(11) NOT NULL DEFAULT 0,
  `p_salary` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `p_allowance` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `p_bias` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `tax_base` decimal(15,4) DEFAULT 0.0000,
  `benefit_tax` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `total_salary` decimal(15,4) DEFAULT 0.0000,
  `disbursed` tinyint(4) DEFAULT 0,
  `trx_id` binary(16) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `disburse_user` varchar(100) DEFAULT NULL,
  `disburse_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `currency_code` varchar(10) DEFAULT NULL,
  `bias` decimal(15,4) NOT NULL DEFAULT 0.0000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_list`
--

INSERT INTO `payroll_list` (`id`, `payroll_id`, `emp_id`, `salary`, `benefit_taxable`, `benefit_non_tax`, `benefit_flat_rate`, `deduction`, `tax_rate`, `count_day`, `p_salary`, `p_allowance`, `p_bias`, `tax_base`, `benefit_tax`, `total_salary`, `disbursed`, `trx_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `disburse_user`, `disburse_date`, `currency_code`, `bias`) VALUES
(1, 1, 1, 10000000.0000, 0.0000, 0.0000, NULL, NULL, 15, 31, 10000000.0000, 450000.0000, 0.0000, 1432500.0000, 0.0000, 8567500.0000, 0, 0x80b68afb53974d6b9c16bc49ab1b4a8d, '2024-12-18 04:56:27', '2025-01-19 07:36:41', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(2, 1, 2, 5000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 5000000.0000, 0.0000, 0.0000, 750000.0000, 0.0000, 4250000.0000, 0, 0x7566378ab0cc4f50bd36a798bce6b901, '2024-12-18 04:56:27', '2025-01-19 07:36:41', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(3, 1, 3, 5000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 5000000.0000, 0.0000, 0.0000, 750000.0000, 0.0000, 4250000.0000, 0, 0x5136acf51800470fb8088bf4bdca4c69, '2024-12-18 04:56:27', '2025-01-19 07:36:41', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(4, 1, 4, 4500000.0000, 0.0000, 0.0000, NULL, NULL, 0, 31, 4500000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 4500000.0000, 0, 0x5076d503441d44d4a06b65348854dca3, '2024-12-18 04:56:27', '2025-01-19 07:36:41', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(5, 1, 5, 4000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 22, 2838709.6800, 425806.4500, 0.0000, 241290.3200, 0.0000, 2597419.3500, 0, 0x6ffc3689eaac436cb37f516c1a154681, '2024-12-18 04:56:27', '2025-01-19 07:36:41', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(6, 1, 6, 2000000.0000, 0.0000, 0.0000, NULL, NULL, 5, 31, 2000000.0000, 300000.0000, 0.0000, 85000.0000, 0.0000, 1915000.0000, 0, 0xd89d85998ca74f749d5a6490d1afedc7, '2024-12-18 04:56:27', '2025-01-19 07:36:41', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(7, 1, 9, 2000000.0000, 0.0000, 0.0000, NULL, NULL, 5, 31, 2000000.0000, 300000.0000, 0.0000, 85000.0000, 0.0000, 1915000.0000, 0, 0x4390cd6beb6d4e4984d261a418f54e6f, '2024-12-18 04:56:27', '2025-01-19 07:36:41', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(8, 1, 10, 1000000.0000, 0.0000, 0.0000, NULL, NULL, 0, 22, 709677.4200, 0.0000, 0.0000, 0.0000, 0.0000, 709677.4200, 0, 0xdc43599a61c949f7b0f60d734c56c096, '2024-12-18 04:56:27', '2025-01-19 07:36:41', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(18, 3, 1, 10000000.0000, 0.0000, 0.0000, '0.00', NULL, 15, 31, 10000000.0000, 450000.0000, 600000.0000, 832500.0000, 0.0000, 9167500.0000, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(19, 3, 2, 5000000.0000, 0.0000, 0.0000, '0.00', NULL, 10, 31, 5000000.0000, 0.0000, 175000.0000, 325000.0000, 0.0000, 4725000.0000, 1, 0x5599cca0991f4d4a84bee64ef88496dc, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(21, 3, 4, 4500000.0000, 0.0000, 0.0000, '0.00', NULL, 0, 31, 4500000.0000, 0.0000, 124193.5500, 0.0000, 0.0000, 4500000.0000, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(22, 3, 5, 4000000.0000, 0.0000, 0.0000, '0.00', NULL, 10, 31, 4000000.0000, 600000.0000, 175000.0000, 165000.0000, 0.0000, 3835000.0000, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(23, 3, 7, 4000000.0000, 0.0000, 0.0000, '0.00', NULL, 10, 31, 4000000.0000, 450000.0000, 175000.0000, 180000.0000, 10000.0000, 3860000.0000, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(24, 3, 8, 4000000.0000, 0.0000, 0.0000, '0.00', NULL, 10, 31, 4000000.0000, 0.0000, 175000.0000, 225000.0000, 0.0000, 3775000.0000, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(25, 3, 9, 2000000.0000, 0.0000, 0.0000, '0.00', NULL, 5, 31, 2000000.0000, 300000.0000, 75000.0000, 10000.0000, 0.0000, 1990000.0000, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(26, 3, 10, 1000000.0000, 0.0000, 0.0000, '0.00', NULL, 0, 31, 1000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 1000000.0000, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(27, 3, 11, 6000000.0000, 0.0000, 0.0000, '0.00', NULL, 10, 22, 4258064.5200, 0.0000, 124193.5500, 301612.9000, 0.0000, 3956451.6100, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(28, 3, 12, 1000000.0000, 0.0000, 0.0000, '0.00', NULL, 0, 22, 709677.4200, 0.0000, 0.0000, 0.0000, 0.0000, 709677.4200, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(29, 3, 16, 80000000.0000, 0.0000, 0.0000, '0.00', NULL, 20, 19, 49032258.0600, 275806.4500, 750806.4500, 9000483.8700, 0.0000, 40031774.1900, 0, NULL, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:04:39', 'KHR', 0.0000),
(30, 5, 1, 10000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 10000000.0000, 10943.5800, 0.0000, 0.0000, 0.0000, 10000000.0000, 1, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(31, 5, 2, 5000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 5000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 5000000.0000, 1, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(32, 5, 3, 5000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 5000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 5000000.0000, 1, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(33, 5, 4, 4500000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 4500000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 4500000.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(34, 5, 5, 4000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 4000000.0000, 14591.4400, 0.0000, 0.0000, 0.0000, 4000000.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(35, 5, 7, 4000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 4000000.0000, 10943.5800, 0.0000, 0.0000, 0.0000, 4000000.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(36, 5, 8, 4000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 4000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 4000000.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(37, 5, 9, 2000000.0000, 0.0000, 0.0000, '0.00', NULL, 5, 0, 0.0000, 0.0000, 0.0000, NULL, 0.0000, NULL, 0, NULL, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'KHR', 0.0000),
(38, 5, 10, 1000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 1000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 1000000.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(39, 5, 11, 6000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 6000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 6000000.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(40, 5, 12, 1000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 1000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 1000000.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(41, 5, 13, 4000000.0000, 0.0000, 0.0000, '', NULL, 0, 28, 4000000.0000, 7295.7700, 0.0000, 0.0000, 0.0000, 4000000.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(42, 5, 16, 45456456.0000, 0.0000, 0.0000, '', NULL, 0, 28, 45456456.0000, 11544.5000, 0.0000, 0.0000, 0.0000, 45456456.0000, 0, NULL, '2024-12-30 11:30:20', '2025-02-18 04:20:48', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:30:20', 'USD', 0.0000),
(43, 4, 1, 10000000.0000, 0.0000, 0.0000, NULL, NULL, 15, 31, 10000000.0000, 450000.0000, 0.0000, 1432500.0000, 0.0000, 8567500.0000, 1, 0xeae874e80918414fa4c176b8aec4ccaa, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(44, 4, 2, 5000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 5000000.0000, 0.0000, 0.0000, 750000.0000, 0.0000, 4250000.0000, 1, 0x969e374af6ce48a5aae744431916539d, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(45, 4, 3, 5000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 5000000.0000, 0.0000, 0.0000, 750000.0000, 0.0000, 4250000.0000, 1, 0x6eb38ac71bb54171acde049ca6ba0d74, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(46, 4, 4, 4500000.0000, 0.0000, 0.0000, NULL, NULL, 0, 31, 4500000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 4500000.0000, 1, 0xb9357548fb36499cbf74c11f1d30cf87, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(47, 4, 5, 4000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 4000000.0000, 600000.0000, 0.0000, 340000.0000, 0.0000, 3660000.0000, 1, 0x4f646a12511d449d8f14bb4c0ccd3457, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(48, 4, 7, 4000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 4000000.0000, 450000.0000, 0.0000, 355000.0000, 0.0000, 3645000.0000, 1, 0x818deb7a36514b57ba71fc6ab6f47f81, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(49, 4, 8, 4000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 4000000.0000, 0.0000, 0.0000, 400000.0000, 0.0000, 3600000.0000, 1, 0x3636cdbbdc7f4e13bea499dba869b9ab, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(50, 4, 9, 2000000.0000, 0.0000, 0.0000, NULL, NULL, 5, 31, 2000000.0000, 300000.0000, 0.0000, 85000.0000, 0.0000, 1915000.0000, 1, 0x700851a6fce4439e9cb0f8e350b9a704, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(51, 4, 10, 1000000.0000, 0.0000, 0.0000, NULL, NULL, 0, 31, 1000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 1000000.0000, 1, 0xa36110def0ff4117b142dfeb8bcb410d, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(52, 4, 11, 6000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 6000000.0000, 0.0000, 0.0000, 900000.0000, 0.0000, 5100000.0000, 1, 0x03361b6ee419461bad9d9dbc06e0899f, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(53, 4, 12, 1000000.0000, 0.0000, 0.0000, NULL, NULL, 0, 31, 1000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 1000000.0000, 1, 0xbe9bcdfd78c74706acbe4d3330cfc4eb, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(54, 4, 13, 4000000.0000, 0.0000, 0.0000, NULL, NULL, 10, 31, 4000000.0000, 300002.0000, 0.0000, 369999.8000, 0.0000, 3630000.2000, 1, 0xc051d9bc11194ac8a841c9d7866654e3, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(55, 4, 16, 80000000.0000, 0.0000, 0.0000, NULL, NULL, 20, 31, 80000000.0000, 450000.0000, 0.0000, 0.0000, 0.0000, 80000000.0000, 1, 0x6b1d94ae8ad8477893515a0479a339fa, '2024-12-30 11:36:13', '2025-01-19 09:46:36', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:36:13', 'KHR', 0.0000),
(69, 3, 3, 5000000.0000, 0.0000, 0.0000, '0.00', NULL, 10, 0, 0.0000, 0.0000, 0.0000, NULL, 0.0000, NULL, 0, NULL, '2024-12-30 11:40:38', '2024-12-30 11:40:38', '2024-12-30 11:40:38', '2024-12-30 11:40:38', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2024-12-30 11:40:38', 'KHR', 0.0000),
(70, 2, 1, 10000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 10000000.0000, 450000.0000, 0.0000, 1432500.0000, 0.0000, 8567500.0000, 1, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(71, 2, 2, 5000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 5000000.0000, 0.0000, 0.0000, 750000.0000, 0.0000, 4250000.0000, 1, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(72, 2, 3, 5000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 19, 3166666.6700, 0.0000, 0.0000, 475000.0000, 0.0000, 2691666.6700, 1, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(73, 2, 4, 4500000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 4500000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 4500000.0000, 1, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(74, 2, 5, 4000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 4000000.0000, 600000.0000, 0.0000, 340000.0000, 0.0000, 3660000.0000, 1, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(75, 2, 6, 2000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 10, 666666.6700, 100000.0000, 0.0000, 28333.3300, 0.0000, 638333.3300, 1, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(76, 2, 7, 4000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 26, 3466666.6700, 390000.0000, 0.0000, 307666.6700, 0.0000, 3159000.0000, 1, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(77, 2, 9, 2000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 2000000.0000, 300000.0000, 0.0000, 85000.0000, 0.0000, 1915000.0000, 0, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(78, 2, 10, 1000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 1000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 1000000.0000, 1, NULL, '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', '2025-01-19 07:50:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 07:50:01', NULL, 0.0000),
(79, 9, 1, 10000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 10000000.0000, 450000.0000, 0.0000, 1432500.0000, 0.0000, 8567500.0000, 1, 0x57333818894847f0bad3a1177f18be93, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(80, 9, 2, 5000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 5000000.0000, 0.0000, 0.0000, 750000.0000, 0.0000, 4250000.0000, 1, 0x17aad050daca4ffa8fbd99bdb68c0709, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(81, 9, 3, 5000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 5000000.0000, 0.0000, 0.0000, 750000.0000, 0.0000, 4250000.0000, 1, 0x19eb44bf00614b48bcdecebb5188fa0c, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(82, 9, 4, 4500000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 4500000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 4500000.0000, 1, 0x639db4b0bcf84302ae820cb96f45066f, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(83, 9, 5, 4000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 4000000.0000, 600000.0000, 0.0000, 340000.0000, 0.0000, 3660000.0000, 1, 0x949a641f64aa4ba590d7b19904aabc89, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(84, 9, 7, 4000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 4000000.0000, 450000.0000, 0.0000, 355000.0000, 0.0000, 3645000.0000, 1, 0xd716f1b90c8f4ebf9a05919ad11f1dc8, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(85, 9, 8, 4000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 4000000.0000, 0.0000, 0.0000, 400000.0000, 0.0000, 3600000.0000, 1, 0x71b80fd3d44544d09e76e66c50f81b93, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(86, 9, 9, 2000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 2000000.0000, 300000.0000, 0.0000, 85000.0000, 0.0000, 1915000.0000, 1, 0x8176e04107fa4a958c471a74984bf803, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(87, 9, 10, 1000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 1000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 1000000.0000, 1, 0xb8e5adc9de1d4fd587f4613980670162, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(88, 9, 11, 6000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 6000000.0000, 0.0000, 0.0000, 900000.0000, 0.0000, 5100000.0000, 1, 0xde47886ad0754b71900601d884f871bd, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(89, 9, 12, 1000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 1000000.0000, 0.0000, 0.0000, 0.0000, 0.0000, 1000000.0000, 1, 0xb4c306b491d24d1a8e01899ff09071a1, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(90, 9, 13, 4000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 4000000.0000, 300002.0000, 0.0000, 369999.8000, 0.0000, 3630000.2000, 1, 0xcb69086ae7ae41758881e0baea1e6fbd, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000),
(91, 9, 16, 80000000.0000, 0.0000, 0.0000, NULL, 0.0000, 0, 30, 80000000.0000, 450000.0000, 0.0000, 0.0000, 0.0000, 80000000.0000, 1, 0x38eca500d8b94750bc1d0a9a45739661, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, '2025-01-19 10:36:26', NULL, 0.0000);

-- --------------------------------------------------------

--
-- Table structure for table `payroll_list_benefits`
--

CREATE TABLE `payroll_list_benefits` (
  `id` int(10) UNSIGNED NOT NULL,
  `payroll_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `benefit_id` int(11) NOT NULL,
  `full_amount` decimal(15,4) DEFAULT 0.0000,
  `used_amount` decimal(15,4) DEFAULT 0.0000,
  `withdraw_rate` decimal(10,2) DEFAULT 0.00,
  `tax_option_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `emp_benefit_id` int(11) DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `flat_tax_rate` decimal(10,2) DEFAULT 0.00,
  `disburse_id` int(11) DEFAULT NULL,
  `disbursed` int(11) DEFAULT 0,
  `target_month` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_list_benefits`
--

INSERT INTO `payroll_list_benefits` (`id`, `payroll_id`, `emp_id`, `benefit_id`, `full_amount`, `used_amount`, `withdraw_rate`, `tax_option_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `emp_benefit_id`, `currency_code`, `flat_tax_rate`, `disburse_id`, `disbursed`, `target_month`) VALUES
(1, 1, 1, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(2, 1, 2, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(3, 1, 3, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(4, 1, 4, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(5, 1, 5, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(6, 1, 6, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(7, 1, 9, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(8, 1, 10, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', '2024-12-18 04:56:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(9, 2, 1, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(10, 2, 2, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(11, 2, 3, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(12, 2, 4, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(13, 2, 5, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(14, 2, 6, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(15, 2, 7, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(16, 2, 9, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(17, 2, 10, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', '2024-12-18 04:56:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(18, 3, 1, 1, 0.0000, 0.0000, 70.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(19, 3, 2, 1, 100000.0000, 50000.0000, 50.00, 2, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(20, 3, 3, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(21, 3, 4, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(22, 3, 5, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(23, 3, 7, 1, 100000.0000, 50000.0000, 50.00, 3, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(24, 3, 8, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(25, 3, 9, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(26, 3, 10, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(27, 3, 11, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(28, 3, 12, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(29, 3, 16, 1, 0.0000, 0.0000, 50.00, 0, '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', '2024-12-18 04:56:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(30, 3, 1, 2, 200000.0000, 140000.0000, 70.00, 1, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(31, 3, 3, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(32, 3, 4, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(33, 3, 5, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(34, 3, 8, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(35, 3, 9, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(36, 3, 10, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(37, 3, 11, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(38, 3, 12, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(39, 3, 16, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', '2024-12-30 11:27:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(40, 5, 1, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(41, 5, 2, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(42, 5, 3, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(43, 5, 4, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(44, 5, 5, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(45, 5, 7, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(46, 5, 8, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(47, 5, 9, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(48, 5, 10, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(49, 5, 11, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(50, 5, 12, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(51, 5, 13, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(52, 5, 16, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', '2024-12-30 11:30:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(53, 4, 1, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(54, 4, 2, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(55, 4, 3, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(56, 4, 4, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(57, 4, 5, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(58, 4, 7, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(59, 4, 8, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(60, 4, 9, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(61, 4, 10, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(62, 4, 11, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(63, 4, 12, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(64, 4, 13, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(65, 4, 16, 0, 0.0000, 0.0000, 100.00, 0, '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', '2024-12-30 11:36:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(66, 7, 1, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(67, 7, 2, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(68, 7, 3, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(69, 7, 4, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(70, 7, 5, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(71, 7, 7, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(72, 7, 8, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(73, 7, 9, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(74, 7, 10, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(75, 7, 11, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(76, 7, 12, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(77, 7, 13, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(78, 7, 16, 0, 0.0000, 0.0000, 0.00, 0, '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', '2024-12-30 11:38:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'KHR', 0.00, NULL, 0, NULL),
(79, 9, 1, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(80, 9, 2, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(81, 9, 3, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(82, 9, 4, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(83, 9, 5, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(84, 9, 7, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(85, 9, 8, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(86, 9, 9, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(87, 9, 10, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(88, 9, 11, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(89, 9, 12, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(90, 9, 13, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL),
(91, 9, 16, 0, 0.0000, 0.0000, 0.00, 0, '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', '2025-01-19 10:36:26', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, 0.00, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payroll_list_DEL`
--

CREATE TABLE `payroll_list_DEL` (
  `id` int(10) UNSIGNED NOT NULL,
  `payroll_id` int(11) DEFAULT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `position_id` int(11) DEFAULT NULL,
  `process_tax` decimal(10,0) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_list_DEL`
--

INSERT INTO `payroll_list_DEL` (`id`, `payroll_id`, `emp_id`, `position_id`, `process_tax`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 3, 2, 1, 20, '2024-09-13 03:16:32', '2024-09-13 03:16:32', '2024-09-13 03:16:32', '2024-09-13 03:16:32', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 1, 1, 1, 20, '2024-09-13 03:16:45', '2024-09-13 03:16:45', '2024-09-13 03:16:45', '2024-09-13 03:16:45', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 3, 3, 2, 30, '2024-09-13 03:17:48', '2024-09-13 03:17:48', '2024-09-13 03:17:48', '2024-09-13 03:17:48', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 4, 4, 5, 30, '2024-09-13 03:18:33', '2024-09-13 03:18:33', '2024-09-13 03:18:33', '2024-09-13 03:18:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 6, 7, 6, 30, '2024-09-13 03:18:45', '2024-09-13 03:18:45', '2024-09-13 03:18:45', '2024-09-13 03:18:45', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 1, 2, 2, 30, '2024-09-13 03:18:57', '2024-09-13 03:18:57', '2024-09-13 03:18:57', '2024-09-13 03:18:57', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `persons`
--

CREATE TABLE `persons` (
  `id` int(10) UNSIGNED NOT NULL,
  `branch_id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `sex` varchar(10) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `nationality_id` int(11) DEFAULT NULL,
  `phone_number` varchar(50) DEFAULT NULL,
  `phone_number1` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  `national_id` varchar(250) DEFAULT NULL,
  `cp_name` varchar(250) DEFAULT NULL,
  `cp_phone_number` varchar(250) DEFAULT NULL,
  `create_user` varchar(50) NOT NULL,
  `create_uid` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `cp_email` varchar(100) DEFAULT NULL,
  `photo_file_type` varchar(100) DEFAULT NULL,
  `photo_file_name` varchar(120) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `persons`
--

INSERT INTO `persons` (`id`, `branch_id`, `first_name`, `last_name`, `sex`, `date_of_birth`, `nationality_id`, `phone_number`, `phone_number1`, `email`, `address`, `national_id`, `cp_name`, `cp_phone_number`, `create_user`, `create_uid`, `created_at`, `update_user`, `update_uid`, `updated_at`, `cp_email`, `photo_file_type`, `photo_file_name`, `subs_id`) VALUES
(1, 1, 'Sinora', 'Sin', 'M', '2023-03-12', 15, '012567672', NULL, 'dd@gmailcom', NULL, NULL, NULL, NULL, '', 0, NULL, 'Samsethy', 1, '2023-04-19 08:53:33', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(2, 1, 'DR', 'Samsethy', 'M', '2023-03-20', 14, '012345646', NULL, 'samg@mailcom', NULL, NULL, NULL, NULL, '', 0, NULL, 'Samsethy', 1, '2023-04-19 08:53:37', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(50, 1, 'Darany', 'Ms', 'F', '2022-10-10', 14, '012555653', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-01 03:19:48', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(51, 1, '', 'KKKKK', 'F', '2022-09-12', 14, '0125656765', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-03 10:39:11', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(52, 1, 'name client one', 'new', 'M', '2023-01-02', 14, '012555666', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-04 06:19:03', 'Samsethy', 1, '2023-01-01 08:55:42', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(53, 1, '', 'DDDDDD', 'M', '2023-05-08', 14, '093488789', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-04 06:40:21', 'Samsethy', 1, '2023-05-01 12:14:24', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(54, 1, 'AAA', 'DSDF', 'M', '2023-05-17', 14, '0112225653', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-04 06:41:53', 'Samsethy', 1, '2023-05-01 12:14:05', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(55, 1, 'ONE', 'NEW', 'M', '2022-11-07', 14, '012333221', NULL, 'cddsg', 'fsdgdgfd', NULL, NULL, NULL, 'Samsethy', 1, '2022-12-04 07:09:38', 'Samsethy', 1, '2023-01-01 09:02:03', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(56, 1, 'Sobana', 'Bun', 'F', '2022-10-03', 14, '0115656565', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-06 04:24:58', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(57, 1, '', 'Borya', 'M', '2022-09-05', 14, '0125689898', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-06 05:02:15', 'Samsethy', 1, '2023-03-01 09:13:21', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(58, 1, '', 'DDGDGDGD', 'F', '2022-12-06', 14, '0125686455', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-07 10:20:23', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(59, 1, '', 'Sonary', 'F', '2022-08-02', 14, '0102256765', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-08 02:52:09', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(60, 1, '', 'Ginara', 'F', '2022-09-05', 14, '01023765423', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-08 03:03:45', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(61, 1, 'name', 'Funny', 'F', '2022-10-10', 14, '011235768', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-08 04:01:25', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(62, 1, 'one', 'some', 'M', '2022-06-06', 14, '012565656', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-09 03:04:17', 'Samsethy', 1, '2023-01-01 07:41:17', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(63, 1, '', 'KKKKK', 'F', NULL, 14, '01025657667', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-10 12:10:53', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(64, 1, '', 'KKK1', 'F', NULL, 14, '01245656', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-10 12:14:08', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(65, 1, '', 'HHH2', 'F', NULL, 14, '011023255', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-10 12:23:16', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(66, 1, '', 'HKKK', 'F', NULL, 14, '01245657', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-10 12:25:59', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(67, 1, '', 'GGG1', 'M', NULL, 14, '0125765676', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-10 12:30:24', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(68, 1, '', 'sfddgfdgdfgdfg', 'F', NULL, 14, '012234353', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-10 13:53:28', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(69, 1, '', 'sdgdfhfdhgfh', 'F', NULL, 14, '012456576', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-10 13:55:17', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(70, 1, '', 'sdfdggdf', 'F', '2022-08-08', 14, '012456546', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-11 04:46:44', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(71, 1, '', 'sfsdgfdgd', 'F', NULL, 14, '012565676', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-11 05:53:57', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(72, 1, '', 'HJKJKJK', 'F', NULL, 14, '010566767', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-11 18:44:14', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(73, 1, '', 'vikara', 'M', NULL, 14, '0102343322', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2022-12-16 07:10:24', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(74, 1, NULL, NULL, 'M', '2022-10-03', NULL, '012565656', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 05:42:35', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(75, 1, NULL, NULL, 'M', '2022-06-06', NULL, '012565656', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 05:42:54', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(76, 1, NULL, NULL, 'M', '2022-06-06', NULL, '012565656', NULL, NULL, 'admingmailcom', NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 05:45:07', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(77, 1, NULL, NULL, 'M', '1998-03-02', NULL, '012565656', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 05:45:19', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(78, 1, NULL, NULL, 'M', '2022-09-05', NULL, '012998898', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 05:46:04', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(79, 1, '', 'MMMMMM', 'F', '2007-07-10', 14, '012455465', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 07:54:26', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(80, 1, '', 'HEHEERER', 'F', NULL, 14, '0122323243', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 09:01:05', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(81, 1, 'changed name', 'different', 'F', '2022-11-07', 14, '01255666756', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 09:08:04', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(82, 1, '', 'sovannary', 'M', '2022-06-02', 14, '093488777', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 09:15:20', 'Samsethy', 1, '2023-01-01 09:33:51', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(83, 1, 'Dane', 'Chea', 'M', '2022-08-08', 14, '012456565', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 09:19:36', 'Samsethy', 1, '2023-01-01 09:44:08', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(84, 1, '', 'GGGGG1', 'M', '2023-01-09', 14, '012546565', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-01 09:27:42', 'Samsethy', 1, '2023-01-01 09:44:49', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(85, 1, '', 'Liza', 'M', '2022-11-07', 14, '01234546', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-02 15:15:53', 'Samsethy', 1, '2023-01-02 15:34:18', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(86, 1, '', 'dsfsfdsf', 'M', '2022-09-06', 14, '012234324', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-05 02:57:54', 'Samsethy', 1, '2023-01-05 02:59:33', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(87, 1, '', 'Dyna', 'M', '2022-08-08', 14, '0124565464', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-05 03:28:35', 'Samsethy', 1, '2023-01-10 11:45:28', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(88, 1, 'pat', 'ABC', 'F', '2022-11-06', 14, '012456456', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-11 09:12:58', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(89, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'sam2gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:39:59', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(90, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'sam2gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:40:33', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(91, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'sam2gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:44:37', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(92, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'sam2gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:44:39', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(93, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'sam2gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:44:40', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(94, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:47:49', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(95, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:47:51', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(96, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:52:04', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(97, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 02:52:42', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(98, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 03:10:27', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(99, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 03:10:28', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(100, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 03:10:28', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(101, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 03:10:29', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(102, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 03:10:29', 'Samsethy', 1, '2023-02-21 21:43:50', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(103, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 03:10:41', 'Samsethy', 1, '2023-01-14 15:29:45', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(104, 1, NULL, NULL, 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-12 06:48:25', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(105, 1, '', 'dfgdfhf', 'F', NULL, 14, '02334534543', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-19 11:27:48', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(106, 1, '', 'sadsfd', 'F', '2023-01-02', 14, '012324332', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-01-19 11:36:28', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(107, 1, '', 'sdfgdgf', 'F', NULL, 14, '02324', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-02-09 00:40:25', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(108, 1, 'pov', 'srey', 'F', NULL, 14, '01255665', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-02-21 23:19:49', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(109, 1, '', 'jghjghjg', 'F', NULL, 14, '012324235', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-02-21 23:45:38', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(110, 1, '', 'Dyna', 'F', NULL, 14, '01325435', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-02-21 23:47:42', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(111, 1, '', 'Daravan', 'M', '2023-03-06', 14, '012435455', NULL, NULL, 'sdfsdgdg', NULL, NULL, NULL, 'Samsethy', 1, '2023-03-06 04:36:39', 'Samsethy', 1, '2023-03-06 06:23:05', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(112, 1, '', 'HKKK', 'M', '2023-01-08', 14, '012456575', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-03-06 07:01:22', 'Samsethy', 1, '2023-03-06 07:14:40', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(113, 1, 'Sophana', 'Sin', 'F', '2022-09-11', 14, '0234565756', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-03-06 07:15:52', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(114, 1, '', 'Solika', 'F', '2023-02-05', 14, '012464565', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-03-06 07:31:31', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(115, 1, '', 'Dyna', 'M', '2023-01-08', 14, '023546657', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-03-06 08:29:47', 'Samsethy', 1, '2023-04-19 16:57:41', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(116, 1, '', 'Gonna', 'M', '2023-03-26', 14, '023546641', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-03-06 09:20:43', 'Samsethy', 1, '2023-04-19 17:01:13', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(117, 1, 'THOUN', 'Samsethy', 'M', '2000-01-01', NULL, '012345646', NULL, 'samgmailcom', NULL, NULL, NULL, NULL, 'sam', 4, '2023-03-20 12:52:13', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(118, 1, 'sfddsg', 'GGG', 'M', '2022-12-05', 14, '011255671', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-03-20 20:32:25', 'Samsethy', 1, '2023-04-19 17:23:45', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(119, 1, '', 'Dynano', 'F', '2023-03-05', 14, '0124565464', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-03-31 05:45:55', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(120, 1, 'sdsfds', 'Sopheara', 'M', '2022-11-06', 14, '023546645', NULL, 'sdfsdfdsdfdsg email', 'adddfdfgdgdresss', NULL, NULL, NULL, 'Samsethy', 1, '2023-04-04 09:30:17', 'Samsethy', 1, '2023-04-19 16:59:01', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(121, 1, '', 'Sinara', 'F', '2022-10-16', 14, '01111221', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-08 15:42:16', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(122, 1, '', 'Sopan', 'F', '2023-02-12', 14, '01167661', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-08 15:42:37', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(123, 1, '', 'Sotheara', 'F', '2023-04-02', 14, '015556765', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-08 15:55:18', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(124, 1, 'DG Name', 'new', 'M', '2023-04-02', 14, '01146456', NULL, 'sfdssdgdgcom', 'dsfdsgdfg', NULL, NULL, NULL, 'Samsethy', 1, '2023-04-09 03:14:06', 'Samsethy', 1, '2023-04-19 17:35:04', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(125, 1, 'one A', 'Some', 'F', '2022-02-06', 14, '011456456', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-09 08:43:38', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(126, 1, '', 'sasfsd', 'M', '2023-04-09', 14, '012214234', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-09 09:09:00', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(127, 1, '', 'Fana', 'M', '1998-04-18', 14, '0124546456', NULL, 'fana@gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-18 04:48:33', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(136, 0, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(137, 1, 'HHH', 'GGG', 'M', NULL, 14, '011565656', NULL, 'sds@gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-19 08:31:25', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(138, 1, ' KKK', 'JJJ', 'M', NULL, 14, '0234234', NULL, 'dd@gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-19 08:32:37', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(139, 1, 'P', 'NEW', 'F', '2000-04-21', 14, '011235325', NULL, 'dd@gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-21 08:44:11', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(140, 1, 'LALA', 'NEW', 'F', '1998-04-21', 14, '0125657567', NULL, 'sdfdf@gmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-21 08:47:02', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(141, 1, 'VVV', 'NEW', 'M', '1993-04-21', 14, '423756357690', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-21 08:55:54', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(142, 1, 'AND REAL V', 'HYPER', 'M', '1998-04-21', 14, '011456457657', NULL, 'sdsgmailcom', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-21 08:58:41', 'Samsethy', 1, '2023-04-21 15:28:45', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(143, 1, 'one A', 'Some', 'M', '1990-04-21', 14, '011456456456', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-21 16:48:29', 'Samsethy', 1, '2023-04-23 15:28:36', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(144, 1, '', 'Davan', 'F', '1995-04-24', 14, '0112324234', NULL, 'dfdsf', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-23 18:18:09', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(145, 1, 'Patient', 'New', 'M', '1991-04-24', 14, '012235345', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-23 18:29:31', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(146, 1, '', 'fdgfdgdfgdfg', 'F', '1990-04-24', 14, '012243545', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-24 02:39:03', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(147, 1, '', 'fsdfdsfgdgfd', 'M', '1990-04-27', 14, '012214324523', NULL, 'ddgmailcom', 'fgertert', NULL, NULL, NULL, 'Samsethy', 1, '2023-04-26 17:27:36', 'Samsethy', 1, '2023-05-01 14:25:02', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(148, 1, '', 'fdfdgfdgfdg', 'M', '1987-04-27', 14, '011234232', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-26 17:59:00', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(149, 1, '', 'DFFFSdf', 'M', '1987-04-27', 14, '012435456', NULL, 'dfdggdf', 'dfdghfdh', NULL, NULL, NULL, 'Samsethy', 1, '2023-04-26 18:02:36', 'Samsethy', 1, '2023-05-02 03:27:08', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(150, 1, '', 'fsddfg', 'M', '1988-04-27', 14, '0124543645', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-26 18:06:41', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(151, 1, '', 'sdsdfgfdgfdgfd', 'M', '1990-04-27', 14, '0123534645', NULL, 'errt', 'dfdgdfhfghfghfg', NULL, NULL, NULL, 'Samsethy', 1, '2023-04-26 18:09:21', 'Samsethy', 1, '2023-05-01 12:20:44', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(152, 1, '', 'Liza', 'M', '2022-12-05', 14, '0123454645', NULL, 'somegmailcom', 'sfddsgf BBB', NULL, NULL, NULL, 'Samsethy', 1, '2023-04-26 18:10:23', 'Samsethy', 1, '2023-05-01 12:27:28', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(153, 1, 'name', 'new', 'M', '2022-10-02', 14, '0124354365', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-26 18:11:13', 'Samsethy', 1, '2023-04-30 11:09:41', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(154, 1, 'p1', 'Super', 'M', '2022-12-05', 14, '012345346', NULL, NULL, NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-04-27 10:53:52', 'Samsethy', 1, '2023-05-01 04:42:40', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(155, 1, 'NEW', 'BBB', 'M', '1993-05-01', 14, '0123243543', NULL, 'dfdsfdfd', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-05-01 11:53:18', NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(156, 1, '', 'Sotheary', 'M', '2023-03-12', 14, '012234325345', NULL, 'sotheary@gmail.com', NULL, NULL, NULL, NULL, 'Samsethy', 1, '2023-05-23 02:49:26', 'Samsethy', 1, '2023-05-23 02:49:37', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `pmt_status`
--

CREATE TABLE `pmt_status` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(25) DEFAULT NULL COMMENT 'This col is for status in enrollment',
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pmt_status`
--

INSERT INTO `pmt_status` (`id`, `name`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`, `subs_id`) VALUES
(1, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(2, 'verified', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(3, 'paid', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(4, 'Surcharge', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `positions`
--

CREATE TABLE `positions` (
  `id` int(10) UNSIGNED NOT NULL,
  `job_level_id` int(11) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `salary` decimal(10,2) NOT NULL,
  `inactive` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `currency_code` varchar(10) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `positions`
--

INSERT INTO `positions` (`id`, `job_level_id`, `title`, `department_id`, `salary`, `inactive`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `currency_code`) VALUES
(1, 7, 'HR', 2, 80000000.00, 0, '2024-10-31 03:31:19', '2024-12-05 07:41:57', '2024-10-31 03:31:19', '2024-10-31 03:31:19', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(2, 1, 'dfg', 2, 123456.00, 1, '2024-10-31 03:35:11', '2024-12-13 09:28:46', '2024-10-31 03:35:11', '2024-10-31 03:35:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(3, 6, 'Sell', 7, 25000000.00, 0, '2024-10-31 03:36:24', '2024-12-05 07:20:59', '2024-10-31 03:36:24', '2024-10-31 03:36:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(4, 6, 'PHP  MySQL', 4, 3000000.00, 0, '2024-11-04 09:24:21', '2024-12-05 07:21:07', '2024-11-04 09:24:21', '2024-11-04 09:24:21', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(5, 6, 'FrontEnd Developer', 4, 1000000.00, 0, '2024-11-04 10:03:16', '2024-12-05 07:21:16', '2024-11-04 10:03:16', '2024-11-04 10:03:16', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(6, 6, 'BackEnd Developer', 4, 4000000.00, 0, '2024-11-05 02:20:57', '2024-12-05 07:21:22', '2024-11-05 02:20:57', '2024-11-05 02:20:57', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(7, 6, 'UX  UI Designer', 4, 2000000.00, 0, '2024-11-05 02:24:03', '2024-12-05 07:21:28', '2024-11-05 02:24:03', '2024-11-05 02:24:03', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(8, 6, 'FrontEnd', 4, 1000000.00, 0, '2024-11-05 02:29:39', '2024-12-05 07:21:35', '2024-11-05 02:29:39', '2024-11-05 02:29:39', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(9, 2, 'CEO', 1, 10000000.00, 0, '2024-12-05 07:22:29', '2024-12-05 07:41:48', '2024-12-05 07:22:29', '2024-12-05 07:22:29', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(10, 1, 'Board', 1, 8000.00, 0, '2024-12-05 08:07:49', '2024-12-05 08:07:49', '2024-12-05 08:07:49', '2024-12-05 08:07:49', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(11, 7, 'Sell HD', 3, 1000000.00, 1, '2024-12-05 08:09:33', '2024-12-05 08:09:33', '2024-12-05 08:09:33', '2024-12-05 08:09:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR');

-- --------------------------------------------------------

--
-- Table structure for table `prepaid_trans`
--

CREATE TABLE `prepaid_trans` (
  `id` int(11) NOT NULL,
  `prepaid_id` int(11) DEFAULT NULL,
  `session_id` int(11) DEFAULT NULL,
  `trx_amount` decimal(10,2) DEFAULT NULL,
  `trx_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `level_id` int(11) DEFAULT NULL,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `cancel` tinyint(4) DEFAULT 0 COMMENT 'Demote or other.. | 1,0',
  `remarks` varchar(300) DEFAULT NULL,
  `term_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prepaid_trans`
--

INSERT INTO `prepaid_trans` (`id`, `prepaid_id`, `session_id`, `trx_amount`, `trx_date`, `level_id`, `created_at`, `create_uid`, `create_user`, `updated_at`, `update_uid`, `update_user`, `branch_id`, `cancel`, `remarks`, `term_id`, `subs_id`) VALUES
(8, 8, 1, 450.00, '2024-07-27 07:21:39.222898', 1, '2024-07-27 07:21:39.222898', 1, 'Admin', '2024-07-27 07:21:39.222898', 1, 'Admin', 1, 0, NULL, 12, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `price_list_names`
--

CREATE TABLE `price_list_names` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `kg_marker` decimal(10,0) NOT NULL,
  `create_user` varchar(35) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `id_default` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotion_tracks`
--

CREATE TABLE `promotion_tracks` (
  `promo_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `change_type` varchar(50) DEFAULT NULL,
  `old_value` decimal(10,0) DEFAULT NULL,
  `new_value` decimal(10,0) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `referals`
--

CREATE TABLE `referals` (
  `id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `referrer_id` int(11) DEFAULT NULL,
  `referrer_type` varchar(30) DEFAULT NULL,
  `commission` decimal(10,2) DEFAULT 0.00,
  `commission_type` varchar(30) DEFAULT NULL COMMENT 'commission type can be discount as percentage or cash',
  `is_paid` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `invoice_id` int(11) DEFAULT NULL COMMENT 'get commission in invoice id',
  `use_date` date DEFAULT NULL,
  `use_invoice_id` int(11) DEFAULT NULL COMMENT 'use in invoice id',
  `remarks` varchar(250) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referals`
--

INSERT INTO `referals` (`id`, `student_id`, `referrer_id`, `referrer_type`, `commission`, `commission_type`, `is_paid`, `created_at`, `updated_at`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `invoice_id`, `use_date`, `use_invoice_id`, `remarks`, `subs_id`) VALUES
(1, 58, 54, 'student', 10.00, 'percentage', 0, '2024-07-11 07:18:57', '2024-08-20 20:56:09', 1, 1, 'Admin', 'Admin', 1, NULL, NULL, NULL, 'Chan Leonado has received 10% by recommended to Sokan', 0x1f70f792e749483492d8830538cc77e1),
(2, 59, 55, 'student', 15.00, 'percentage', 0, '2024-07-11 07:39:28', '2024-08-20 20:56:07', 1, 1, 'Admin', 'Admin', 1, NULL, NULL, NULL, 'fsdf has recommended by student t1', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `referrals`
--

CREATE TABLE `referrals` (
  `id` int(10) UNSIGNED NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `referrer_id` int(11) DEFAULT NULL,
  `referrer_type` varchar(30) DEFAULT NULL,
  `commission` decimal(10,2) DEFAULT 0.00,
  `commission_type` varchar(30) DEFAULT NULL COMMENT 'commission type can be discount as percentage or cash',
  `is_paid` tinyint(4) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `invoice_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rejoins`
--

CREATE TABLE `rejoins` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) NOT NULL,
  `rejoin_date` date DEFAULT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_date` timestamp NULL DEFAULT current_timestamp(),
  `update_date` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rejoins`
--

INSERT INTO `rejoins` (`id`, `emp_id`, `rejoin_date`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 3, '2024-12-10', 'In', '2024-11-13 02:57:25', '2024-11-13 03:58:02', '2024-11-13 02:57:25', '2024-11-13 03:58:02', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `module_id` int(11) NOT NULL DEFAULT 100,
  `code` varchar(35) DEFAULT '',
  `name` varchar(150) NOT NULL,
  `category` varchar(20) NOT NULL COMMENT 'category= "payment","enrollment","schedule".  => show reports by category or group  of report',
  `params` varchar(250) DEFAULT NULL,
  `display_order` int(11) DEFAULT NULL,
  `hidden` tinyint(4) NOT NULL DEFAULT 0,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `description` varchar(350) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `permission_id` int(11) DEFAULT NULL,
  `app_id` binary(16) DEFAULT NULL,
  `category_id` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `module_id`, `code`, `name`, `category`, `params`, `display_order`, `hidden`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`, `description`, `branch_id`, `subs_id`, `permission_id`, `app_id`, `category_id`) VALUES
(1, 247, 'attendance_report', 'Attendance Report', 'Company Report', 'start_date|end_date|staff', NULL, 0, 'Admin', '2025-02-17 22:13:06', 1, '2025-02-17 22:13:06', 'Admin', 1, NULL, NULL, NULL, 518, 0x8ae496f4c88eb47721b5b202ebdbc546, 1),
(2, 247, 'payroll_list', 'Payroll List', 'Company Report', 'start_date|end_date|staff', NULL, 0, 'Admin', '2025-02-17 22:21:05', 1, '2025-02-18 03:02:16', 'Admin', 1, NULL, NULL, NULL, 519, 0x8ae496f4c88eb47721b5b202ebdbc546, 1),
(3, 247, 'employee_benefits_report', 'Employee Benefits report', 'Company Report', 'start_date|end_date|status|staff', NULL, 0, 'Admin', '2025-02-17 22:22:50', 1, '2025-02-17 22:22:50', 'Admin', 1, NULL, NULL, NULL, 520, 0x8ae496f4c88eb47721b5b202ebdbc546, 1),
(4, 247, 'employee_account_report', 'Employee Account report', 'Company Report', 'start_date|end_date|staff', NULL, 0, 'Admin', '2025-02-17 22:23:40', 1, '2025-02-17 22:23:40', 'Admin', 1, NULL, NULL, NULL, 521, 0x8ae496f4c88eb47721b5b202ebdbc546, 1),
(5, 247, 'wallet_account_list', 'Wallet account list', 'Company Report', 'start_date|end_date|staff', NULL, 0, 'Admin', '2025-02-17 22:24:22', 1, '2025-02-17 22:24:22', 'Admin', 1, NULL, NULL, NULL, 522, 0x8ae496f4c88eb47721b5b202ebdbc546, 1),
(6, 247, 'payslip_print', 'Payslip print', 'Company Report', 'staff', NULL, 0, 'Admin', '2025-02-17 22:25:09', 1, '2025-02-17 22:25:09', 'Admin', 1, NULL, NULL, NULL, 523, 0x8ae496f4c88eb47721b5b202ebdbc546, 1),
(7, 247, 'employee_movement_report', 'Employee Movement report', 'Company Report', 'start_date|end_date|staff|event_name', NULL, 0, 'Admin', '2025-02-17 22:25:58', 1, '2025-02-17 22:25:58', 'Admin', 1, NULL, NULL, NULL, 524, 0x8ae496f4c88eb47721b5b202ebdbc546, 1),
(8, 247, 'print_employee_CV', 'Print Employee CV', 'Company Report', 'staff', NULL, 0, 'Admin', '2025-02-17 22:26:41', 1, '2025-02-17 22:26:41', 'Admin', 1, NULL, NULL, NULL, 525, 0x8ae496f4c88eb47721b5b202ebdbc546, 1);

-- --------------------------------------------------------

--
-- Table structure for table `resignations`
--

CREATE TABLE `resignations` (
  `id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `effective_date` date NOT NULL,
  `resign_date` date NOT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `resignations`
--

INSERT INTO `resignations` (`id`, `emp_id`, `effective_date`, `resign_date`, `remarks`, `subs_id`, `branch_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`) VALUES
(1, 6, '2024-11-11', '2024-11-01', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-12 05:54:57', '2024-11-12 05:54:57', '2024-11-12 05:54:57', '2024-11-12 05:54:57', 1, 1, 'Admin', 'Admin'),
(2, 3, '2024-11-20', '2024-11-01', NULL, 0x1f70f792e749483492d8830538cc77e1, 1, '2024-11-13 02:45:37', '2024-11-13 02:45:37', '2024-11-13 02:45:37', '2024-11-13 02:45:37', 1, 1, 'Admin', 'Admin');

-- --------------------------------------------------------

--
-- Table structure for table `salary_histories`
--

CREATE TABLE `salary_histories` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `org_position_id` int(11) DEFAULT NULL,
  `org_salary` decimal(10,2) DEFAULT NULL,
  `new_position_id` int(11) DEFAULT NULL,
  `new_salary` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scan_plans`
--

CREATE TABLE `scan_plans` (
  `id` int(10) UNSIGNED NOT NULL,
  `shift_details_id` int(11) DEFAULT NULL,
  `scan_time` varchar(100) DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schools`
--

CREATE TABLE `schools` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `location` varchar(250) DEFAULT NULL,
  `established_year` year(4) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schools`
--

INSERT INTO `schools` (`id`, `name`, `location`, `established_year`, `branch_id`, `created_at`, `updated_at`, `create_uid`, `update_uid`, `create_user`, `update_user`, `subs_id`) VALUES
(1, 'Royal University of Phnom Penh', 'Phnom Penh, Cambodia', '1991', NULL, '2024-10-18 02:51:32', '2024-10-18 02:51:32', NULL, NULL, NULL, NULL, NULL),
(2, 'Western Univerity', 'Phnom Penh', NULL, NULL, '2025-01-19 05:04:10', '2025-01-19 05:04:10', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sender_business_types`
--

CREATE TABLE `sender_business_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_type` varchar(150) NOT NULL,
  `allow_register` tinyint(4) DEFAULT 1,
  `applyTo` varchar(25) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sender_classes`
--

CREATE TABLE `sender_classes` (
  `id` int(10) UNSIGNED NOT NULL,
  `sender_id` int(11) DEFAULT NULL,
  `sender_class` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT 1,
  `update_date` timestamp NULL DEFAULT current_timestamp(),
  `create_date` timestamp NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sender_code_control`
--

CREATE TABLE `sender_code_control` (
  `id` int(10) UNSIGNED NOT NULL,
  `branch_id` int(11) NOT NULL,
  `last_id` int(11) DEFAULT NULL,
  `prefix` varchar(10) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sender_price_list`
--

CREATE TABLE `sender_price_list` (
  `id` int(10) UNSIGNED NOT NULL,
  `sender_id` int(11) NOT NULL,
  `price_per_kg` decimal(10,2) NOT NULL,
  `start_kg` decimal(10,2) NOT NULL,
  `end_kg` decimal(10,2) NOT NULL,
  `zone_code` varchar(15) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `base_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `delivery_type` varchar(25) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `never_expires` tinyint(4) DEFAULT 1,
  `price_option` varchar(15) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT current_timestamp(),
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sender_statuses`
--

CREATE TABLE `sender_statuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(35) NOT NULL,
  `name` varchar(35) NOT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sender_type`
--

CREATE TABLE `sender_type` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seniority`
--

CREATE TABLE `seniority` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `period` varchar(100) DEFAULT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seniority`
--

INSERT INTO `seniority` (`id`, `emp_id`, `period`, `description`, `amount`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(3, 3, '2 Years', 'Lorem ipsum dolor sit amet consectetur adipisicing elit Expedita', 300, '2024-10-07 09:31:47', '2024-10-09 04:14:27', '2024-10-07 09:31:47', '2024-10-07 09:31:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 10, '5 Years', 'Overtime after work', 100, '2024-10-08 02:15:58', '2024-10-08 02:48:49', '2024-10-08 02:15:58', '2024-10-08 02:15:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 6, '5 Years', 'Bonus in year', 111, '2024-10-08 02:30:38', '2024-10-08 02:49:02', '2024-10-08 02:30:38', '2024-10-08 02:30:38', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, 7, '4 Years', 'red apple', 222, '2024-10-08 02:42:08', '2024-10-08 02:48:29', '2024-10-08 02:42:08', '2024-10-08 02:42:08', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(13, 5, '4 Years', 'Bonus in year', 100, '2024-10-09 02:56:18', '2024-10-09 02:56:18', '2024-10-09 02:56:18', '2024-10-09 02:56:18', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(14, 8, '4 Years', 'Bonus in year', 500, '2024-10-09 03:03:43', '2024-10-09 03:03:43', '2024-10-09 03:03:43', '2024-10-09 03:03:43', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(15, 2, '5 Years', 'Bonus in year', 12, '2024-10-09 03:35:16', '2024-10-09 03:35:16', '2024-10-09 03:35:16', '2024-10-09 03:35:16', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `shortcut` varchar(10) DEFAULT NULL,
  `checkin_time` time DEFAULT NULL,
  `checkout_time` time DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `branch_id`, `name`, `shortcut`, `checkin_time`, `checkout_time`, `created_at`, `updated_at`, `create_uid`, `create_user`, `update_uid`, `update_user`, `subs_id`) VALUES
(1, 1, 'Half Day Morning', 'HDM', '07:00:00', '11:30:00', '2023-10-10 05:56:26', '2023-11-21 20:21:43', NULL, NULL, 6, 'Leng', 0x1f70f792e749483492d8830538cc77e1),
(2, 1, 'Full Day', 'FD', '07:00:00', '16:30:00', '2023-10-10 05:56:26', '2023-11-21 20:20:53', NULL, NULL, 6, 'Leng', 0x1f70f792e749483492d8830538cc77e1),
(3, 1, 'Half Day Afternoon', 'HDA', '12:30:00', '16:30:00', '2023-10-10 05:56:26', '2023-11-21 20:22:30', NULL, NULL, 6, 'Leng', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `settings_invoice_currency`
--

CREATE TABLE `settings_invoice_currency` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `currency_code` varchar(10) NOT NULL,
  `exchange_rate` decimal(10,4) NOT NULL,
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings_invoice_currency`
--

INSERT INTO `settings_invoice_currency` (`id`, `branch_id`, `currency_code`, `exchange_rate`, `updated_at`, `update_uid`, `update_user`, `create_user`, `created_at`, `create_uid`, `subs_id`) VALUES
(1, 1, 'USD', 4501.0000, '2024-07-27 07:21:41.078820', 1, 'Admin', NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `settings_number`
--

CREATE TABLE `settings_number` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `key` varchar(20) NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `description` varchar(150) DEFAULT NULL,
  `category` varchar(25) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `settings_number`
--

INSERT INTO `settings_number` (`id`, `branch_id`, `key`, `value`, `description`, `category`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`, `subs_id`) VALUES
(1, 1, 'USE_TRACK_PREFIX', 1.00, 'Use Prefix for tracking number', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(3, 1, 'PRICE_PER_KG', 0.15, 'Delivery Fee per KG', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(4, 1, 'MULTI_WS_OP', 1.00, 'Multiple Warehouse Operation = 1 or 0. This denotes if the company has multiple branches in differrent locations or diffent offices ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(13, 1, 'COD_FEE_PERCENT', 0.07, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(14, 1, 'EXCHANGE_RATE_BUY', 4100.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(15, 1, 'EXCHANGE_RATE_SELL', 4100.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(16, 0, 'DEFAULT_BASE_FEE', 1.20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `settings_string`
--

CREATE TABLE `settings_string` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `op_key` varchar(25) NOT NULL,
  `op_value` varchar(200) DEFAULT '',
  `description` varchar(150) DEFAULT NULL,
  `category` varchar(25) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `settings_string`
--

INSERT INTO `settings_string` (`id`, `branch_id`, `op_key`, `op_value`, `description`, `category`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`, `subs_id`) VALUES
(1, 1, 'invoice_signer_name', 'Samsethy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(2, 1, 'pmt_account_number', '00601893', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(3, 1, 'pmt_account_name', 'Samsethy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(4, 1, 'pmt_bank_name', 'ABA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(5, 1, 'invoice_base_currency', 'USD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(6, 1, 'invoice_currency', 'USD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `shifts`
--

CREATE TABLE `shifts` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shifts`
--

INSERT INTO `shifts` (`id`, `name`, `created_at`, `updated_at`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'morning', '2023-07-28 07:25:17', '2023-07-28 07:25:17', NULL, NULL, NULL, NULL, 0, 0x1f70f792e749483492d8830538cc77e1),
(2, 'afternoon', '2023-07-28 07:25:17', '2023-07-28 07:25:17', NULL, NULL, NULL, NULL, 0, 0x1f70f792e749483492d8830538cc77e1),
(3, 'evening\r\n', '2023-07-28 07:25:17', '2023-07-28 07:25:17', NULL, NULL, NULL, NULL, 0, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `shift_details`
--

CREATE TABLE `shift_details` (
  `id` int(11) NOT NULL,
  `work_shift_id` int(11) DEFAULT NULL,
  `day` varchar(100) DEFAULT NULL,
  `time` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `action` varchar(100) NOT NULL,
  `session` varchar(10) DEFAULT NULL,
  `start_time` varchar(10) DEFAULT NULL,
  `end_time` varchar(10) DEFAULT NULL,
  `shift_order_number` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shift_details`
--

INSERT INTO `shift_details` (`id`, `work_shift_id`, `day`, `time`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `action`, `session`, `start_time`, `end_time`, `shift_order_number`) VALUES
(1, 1, 'Tue', '8:00AM', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(2, 1, 'Mon', '8:00AM', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(3, 1, 'Wed', '8:00AM', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(4, 1, 'Thu', '8:00AM', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(5, 1, 'Fri', '8:00AM', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(6, 1, 'Sat', '8:00AM', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', '2024-11-22 06:38:17', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(7, 1, 'Tue', '12:00PM', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(8, 1, 'Mon', '12:00PM', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(9, 1, 'Wed', '12:00PM', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(10, 1, 'Thu', '12:00PM', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(11, 1, 'Fri', '12:00PM', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(12, 1, 'Sat', '12:00PM', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', '2024-11-22 06:53:24', 1, 1, '', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(13, 2, 'Tue', '8:00AM', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(14, 2, 'Mon', '8:00AM', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(15, 2, 'Wed', '8:00AM', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(16, 2, 'Thu', '8:00AM', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(17, 2, 'Fri', '8:00AM', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(18, 2, 'Sat', '8:00AM', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', '2024-11-22 07:35:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckIn', NULL, NULL, NULL, 1),
(19, 2, 'Tue', '12:00PM', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(20, 2, 'Mon', '12:00PM', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(21, 2, 'Wed', '12:00PM', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(22, 2, 'Thu', '12:00PM', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(23, 2, 'Fri', '12:00PM', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'CheckOut', NULL, NULL, NULL, 1),
(24, 2, 'Sat', '12:00PM', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', '2024-11-22 07:45:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Day Off', NULL, NULL, NULL, 1),
(25, 2, 'Tue', '12:00PM', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'DayOff', NULL, NULL, NULL, 1),
(26, 2, 'Mon', '12:00PM', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(27, 2, 'Wed', '12:00PM', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(28, 2, 'Thu', '12:00PM', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(29, 2, 'Fri', '12:00PM', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(30, 2, 'Sat', '12:00PM', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', '2024-11-22 09:29:28', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(31, 2, 'Tue', '12:00PM', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(32, 2, 'Mon', '12:00PM', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(33, 2, 'Wed', '12:00PM', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(34, 2, 'Thu', '12:00PM', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(35, 2, 'Fri', '12:00PM', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(36, 2, 'Sat', '12:00PM', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', '2024-11-22 10:38:39', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(37, 2, 'Mon', '13:15', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(38, 2, 'Tue', '13:15', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(39, 2, 'Wed', '13:15', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(40, 2, 'Thu', '13:15', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(41, 2, 'Fri', '13:15', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(42, 2, 'Sat', '13:15', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(43, 2, 'Sun', '13:15', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', '2024-11-23 04:16:01', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(44, 2, 'Mon', '17:17', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(45, 2, 'Tue', '17:17', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(46, 2, 'Wed', '17:17', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(47, 2, 'Thu', '17:17', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(48, 2, 'Fri', '17:17', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(49, 2, 'Sat', '17:17', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(50, 2, 'Sun', '17:17', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', '2024-11-23 04:17:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(51, 2, 'Mon', '17:30', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(52, 2, 'Tue', '17:30', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(53, 2, 'Wed', '17:30', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(54, 2, 'Thu', '17:30', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(55, 2, 'Fri', '17:30', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(56, 2, 'Sat', '17:30', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(57, 2, 'Sun', '17:30', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', '2024-11-23 04:17:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(58, 2, 'Mon', '21:30', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(59, 2, 'Tue', '21:30', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(60, 2, 'Wed', '21:30', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(61, 2, 'Thu', '21:30', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(62, 2, 'Fri', '21:30', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(63, 2, 'Sat', '21:30', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(64, 2, 'Sun', '21:30', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', '2024-11-23 04:18:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(65, 6, 'Mon', '12:00', '2024-11-23 04:56:47', '2024-11-23 04:56:47', '2024-11-23 04:56:47', '2024-11-23 04:56:47', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(66, 6, 'Tue', '17:00', '2024-11-23 04:57:18', '2024-11-23 04:57:18', '2024-11-23 04:57:18', '2024-11-23 04:57:18', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(67, 6, 'Wed', '07:00', '2024-11-23 04:57:56', '2024-11-23 04:57:56', '2024-11-23 04:57:56', '2024-11-23 04:57:56', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(68, 5, 'Mon', '08:00', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(69, 5, 'Tue', '08:00', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(70, 5, 'Wed', '08:00', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(71, 5, 'Thu', '08:00', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(72, 5, 'Fri', '08:00', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(73, 5, 'Sat', '08:00', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(74, 5, 'Sun', '08:00', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', '2024-11-23 04:59:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(75, 4, 'Mon', '12:03', '2024-11-23 05:03:56', '2024-11-23 05:03:56', '2024-11-23 05:03:56', '2024-11-23 05:03:56', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(76, 4, 'Tue', '12:03', '2024-11-23 05:03:56', '2024-11-23 05:03:56', '2024-11-23 05:03:56', '2024-11-23 05:03:56', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(77, 3, 'Mon', '12:05', '2024-11-23 05:05:06', '2024-11-23 05:05:06', '2024-11-23 05:05:06', '2024-11-23 05:05:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(78, 3, 'Wed', '12:05', '2024-11-23 05:05:06', '2024-11-23 05:05:06', '2024-11-23 05:05:06', '2024-11-23 05:05:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(79, 3, 'Mon', '17:05', '2024-11-23 05:05:35', '2024-11-23 05:05:35', '2024-11-23 05:05:35', '2024-11-23 05:05:35', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(80, 3, 'Wed', '17:05', '2024-11-23 05:05:35', '2024-11-23 05:05:35', '2024-11-23 05:05:35', '2024-11-23 05:05:35', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(81, 1, 'Mon', '10:21', '2024-11-25 03:21:21', '2024-11-25 03:21:21', '2024-11-25 03:21:21', '2024-11-25 03:21:21', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(82, 1, 'Tue', '10:22', '2024-11-25 03:22:09', '2024-11-25 03:22:09', '2024-11-25 03:22:09', '2024-11-25 03:22:09', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(83, 1, 'Wed', '10:22', '2024-11-25 03:22:09', '2024-11-25 03:22:09', '2024-11-25 03:22:09', '2024-11-25 03:22:09', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(84, 1, 'Mon', '10:25', '2024-11-25 03:25:10', '2024-11-25 03:25:10', '2024-11-25 03:25:10', '2024-11-25 03:25:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check Out', NULL, NULL, NULL, 1),
(85, 9, 'Mon', '20:00', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(86, 9, 'Tue', '20:00', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(87, 9, 'Wed', '20:00', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(88, 9, 'Thu', '20:00', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(89, 9, 'Fri', '20:00', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1),
(90, 9, 'Sat', '20:00', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', '2024-12-13 09:01:15', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'Check In', NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `image_file_name` varchar(1000) DEFAULT NULL,
  `count_member` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`id`, `title`, `description`, `image_file_name`, `count_member`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'Human Resources', 'HR Human Resources skills refer to the competencies needed to manage the people and organizational  culture within a company These skills are essential for handling various aspects of employee relations recruitment development and legal compliance', '0_file_06711c22f967d020241018_091031.png', 7, '2024-10-15 09:23:02', '2024-10-18 02:04:31', '2024-10-15 09:23:02', '2024-10-15 09:23:02', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 'Full Stack', 'Full stack development skills encompass both frontend and backend development allowing a developer to build and manage the entire application from the user interface to the server and database Full stack developers are versatile capable of handling all aspects of web or software development', '0_file_06711c23d46dc720241018_091045.png', 7, '2024-10-15 09:24:00', '2024-10-18 02:04:45', '2024-10-15 09:24:00', '2024-10-15 09:24:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 'Frontend Developer', 'Frontend developer skills involve creating and optimizing the userfacing part of websites and web applications ensuring they are visually appealing responsive and function seamlessly Frontend  developers work closely with designers and backend developers to bring the clientside of applications to life', '0_file_06711c24889f1020241018_091056.png', 7, '2024-10-15 09:25:38', '2024-10-18 02:04:56', '2024-10-15 09:25:38', '2024-10-15 09:25:38', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 'Backend Developer', 'Backend development skills involve creating and maintaining the serverside logic databases and infrastructure that power applications and websites Backend developers focus on how the application  works behind the scenes handling data user requests and business logic', '0_file_06711c25349f0f20241018_091007.png', 7, '2024-10-15 09:26:34', '2024-10-18 02:05:07', '2024-10-15 09:26:34', '2024-10-15 09:26:34', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 'Database Manager', 'Database DB skills refer to the expertise required to manage maintain and optimize databases ensuring data integrity security and performance These skills are essential for storing organizing  retrieving and managing large volumes of data efficiently', '0_file_06711c25c2e26420241018_091016.png', 7, '2024-10-15 09:27:27', '2024-10-18 02:05:16', '2024-10-15 09:27:27', '2024-10-15 09:27:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 'Software Engineer', 'Software engineering skills encompass a broad range of technical analytical and problemsolving abilities required to design develop test and maintain software applications Software engineers use their expertise in programming systems design and software lifecycle management to build reliable scalable and efficient software solutions', '0_file_06711c26a7ab1f20241018_091030.png', 7, '2024-10-15 09:28:29', '2024-12-28 11:31:45', '2024-10-15 09:28:29', '2024-10-15 09:28:29', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(7, 'Marketing', 'Marketing skills refer to a range of abilities that enable professionals to promote products services  or brands effectively These skills involve understanding customer needs analyzing market trends and developing strategies to reach and engage target audiences', '0_file_06711c27fa141320241018_091051.png', 7, '2024-10-15 10:18:36', '2024-10-18 02:05:51', '2024-10-15 10:18:36', '2024-10-15 10:18:36', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `social_media`
--

CREATE TABLE `social_media` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(300) DEFAULT NULL,
  `file_name` varchar(200) DEFAULT NULL,
  `url` varchar(300) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) NOT NULL,
  `subs_id` blob DEFAULT NULL,
  `customer_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_media`
--

INSERT INTO `social_media` (`id`, `name`, `file_name`, `url`, `created_at`, `updated_at`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `customer_id`) VALUES
(2, 'Telegram', '1_file_16520d1719308820231007_101005.png', 'https://t.me/kwisschool', '2023-10-07 10:33:00', '2023-10-07 10:33:00', 1, 1, 'Samsethy', 'Samsethy', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(6, 'Facebook', '1_file_1652cdf0de79bf20231016_011021.png', 'https://www.facebook.com/kidsworldinternational', '2023-10-16 13:58:21', '2023-10-16 13:58:21', 1, 1, 'Samsethy', 'Samsethy', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(7, 'YouTube', '1_file_1652f3464444be20231018_081000.png', 'https://www.youtube.com/@kwis168', '2023-10-18 08:26:30', '2023-10-18 13:24:51', 5, 5, 'Sov Sokheng', 'Sov Sokheng', 1, 0x1f70f792e749483492d8830538cc77e1, NULL),
(8, 'facebook', '0_file_066c509bcab72020240821_040816.png', '23', '2024-08-20 21:25:16', '2024-08-20 21:25:16', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 0x218f7bca10bf42ab807c75aeb362aaa2);

-- --------------------------------------------------------

--
-- Table structure for table `staffs`
--

CREATE TABLE `staffs` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `position_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `transactions` blob NOT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staffs`
--

INSERT INTO `staffs` (`id`, `name`, `position_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `transactions`, `subs_id`) VALUES
(1, 'Nana', 2, '2024-09-07 05:10:21', '2024-09-07 05:10:21', '2024-09-07 05:10:21', '2024-09-07 08:37:10', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(2, 'Koko', 1, '2024-09-07 05:15:23', '2024-09-07 05:15:23', '2024-09-07 05:15:23', '2024-09-07 05:15:23', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(3, 'Jojo', 1, '2024-09-07 05:15:39', '2024-09-07 05:15:39', '2024-09-07 05:15:39', '2024-09-07 05:15:39', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(5, 'Nono', 1, '2024-09-07 05:49:24', '2024-09-07 05:49:24', '2024-09-07 05:49:24', '2024-09-07 05:49:24', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(6, 'Nono', 1, '2024-09-07 05:55:30', '2024-09-07 05:55:30', '2024-09-07 05:55:30', '2024-09-07 05:55:30', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(7, 'Nono', 1, '2024-09-07 06:01:30', '2024-09-07 06:01:30', '2024-09-07 06:01:30', '2024-09-07 06:01:30', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(8, 'Nono', 1, '2024-09-07 06:03:12', '2024-09-07 06:03:12', '2024-09-07 06:03:12', '2024-09-07 06:03:12', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(9, 'Nono', 1, '2024-09-07 06:08:36', '2024-09-07 06:08:36', '2024-09-07 06:08:36', '2024-09-07 06:08:36', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(10, 'Ling', 2, '2024-09-07 07:40:33', '2024-09-07 07:40:33', '2024-09-07 07:40:33', '2024-09-07 07:40:33', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(11, 'Tin', 2, '2024-09-07 07:40:42', '2024-09-07 07:40:42', '2024-09-07 07:40:42', '2024-09-07 07:40:42', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(12, 'Yin', 2, '2024-09-07 07:40:49', '2024-09-07 07:40:49', '2024-09-07 07:40:49', '2024-09-07 07:40:49', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(13, 'Yima', 2, '2024-09-07 08:36:15', '2024-09-07 08:36:15', '2024-09-07 08:36:15', '2024-09-07 08:36:15', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1),
(14, 'Nana', 2, '2024-09-07 08:37:41', '2024-09-07 08:37:41', '2024-09-07 08:37:41', '2024-09-07 08:37:41', 1, 1, 'Admin', 'Admin', 1, '', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `staff_benefits`
--

CREATE TABLE `staff_benefits` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `benefit_id` int(11) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff_benefits`
--

INSERT INTO `staff_benefits` (`id`, `emp_id`, `benefit_id`, `amount`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 1, 1, 500, '2024-09-11 08:20:06', '2024-09-11 08:20:06', '2024-09-11 08:20:06', '2024-09-11 08:20:06', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 2, 2, 500, '2024-09-11 08:24:02', '2024-09-11 08:24:02', '2024-09-11 08:24:02', '2024-09-11 08:24:02', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 1, 3, 1000, '2024-09-11 08:24:18', '2024-09-11 08:24:18', '2024-09-11 08:24:18', '2024-09-11 08:24:18', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 1, 4, 1000, '2024-09-11 08:24:35', '2024-09-11 08:24:35', '2024-09-11 08:24:35', '2024-09-11 08:24:35', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 1, 5, 1000, '2024-09-11 08:24:40', '2024-09-11 08:24:40', '2024-09-11 08:24:39', '2024-09-11 08:24:39', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 1, 3, 1000, '2024-09-11 08:44:37', '2024-09-11 08:44:37', '2024-09-11 08:44:37', '2024-09-11 08:44:37', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, 2, 4, 1000, '2024-09-11 08:44:48', '2024-09-11 08:44:48', '2024-09-11 08:44:48', '2024-09-11 08:44:48', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(13, 2, 8, 1000, '2024-09-11 09:03:03', '2024-09-11 09:03:03', '2024-09-11 09:03:03', '2024-09-11 09:03:03', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(14, 2, 8, 1000, '2024-09-13 03:10:23', '2024-09-13 03:10:23', '2024-09-13 03:10:23', '2024-09-13 03:10:23', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `start_count`
--

CREATE TABLE `start_count` (
  `v_count` int(11) DEFAULT 0,
  `start_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `start_count`
--

INSERT INTO `start_count` (`v_count`, `start_time`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`, `subs_id`) VALUES
(1, '2023-05-09 01:12:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(1, '2025-06-03 03:16:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1, '2025-06-03 03:24:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1, '2025-06-03 03:26:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `status`
--

CREATE TABLE `status` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `status`
--

INSERT INTO `status` (`id`, `name`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`, `subs_id`) VALUES
(1, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(2, 'verified', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(3, 'paid', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `statuses`
--

CREATE TABLE `statuses` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `statuses`
--

INSERT INTO `statuses` (`id`, `name`, `subs_id`) VALUES
(1, 'Panding', 0x1f70f792e749483492d8830538cc77e1),
(2, 'In progress', 0x1f70f792e749483492d8830538cc77e1),
(3, 'Success', 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `tax_allowances`
--

CREATE TABLE `tax_allowances` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `qty` int(11) NOT NULL DEFAULT 0,
  `allowance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `remarks` varchar(250) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `currency_code` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tax_allowances`
--

INSERT INTO `tax_allowances` (`id`, `emp_id`, `amount`, `qty`, `allowance`, `remarks`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `currency_code`) VALUES
(1, 7, 150000.00, 3, 450000.00, '1 wife 2 children', '2024-11-12 04:28:36', '2024-11-12 04:28:36', '2024-11-12 04:28:36', '2024-11-12 04:28:36', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(2, 5, 150000.00, 4, 600000.00, '1 wife 3 children', '2024-11-12 04:29:12', '2024-11-12 09:30:12', '2024-11-12 04:29:12', '2024-11-12 04:29:12', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(3, 1, 150000.00, 3, 450000.00, '1 wife 2 children', '2024-11-12 04:29:35', '2024-11-12 04:29:35', '2024-11-12 04:29:35', '2024-11-12 04:29:35', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(4, 6, 150000.00, 2, 300000.00, '2 children', '2024-11-12 04:30:17', '2024-11-12 04:30:17', '2024-11-12 04:30:17', '2024-11-12 04:30:17', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(5, 9, 150000.00, 2, 300000.00, '1 wife 1 child', '2024-11-12 07:42:27', '2024-11-12 07:42:27', '2024-11-12 07:42:27', '2024-11-12 07:42:27', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(6, 10, 0.00, 0, 0.00, 'No', '2024-11-12 10:00:54', '2024-11-12 10:04:00', '2024-11-12 10:00:54', '2024-11-12 10:00:54', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(8, 13, 150001.00, 2, 300002.00, '1 wife 1 child', '2024-12-10 02:28:05', '2025-01-19 03:32:35', '2024-12-10 02:28:05', '2024-12-10 02:28:05', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(9, 12, 0.00, 0, 0.00, 'No', '2024-12-10 03:31:36', '2024-12-10 03:31:36', '2024-12-10 03:31:36', '2024-12-10 03:31:36', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(15, 16, 150000.00, 3, 450000.00, '1 wife 2 children', '2024-12-13 08:45:57', '2025-01-19 05:37:11', '2024-12-13 08:45:57', '2024-12-13 08:45:57', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(18, 16, 12355.00, 1, 12355.00, 'asdsfsf', '2025-01-19 03:14:48', '2025-01-19 03:14:48', '2025-01-19 03:14:48', '2025-01-19 03:14:48', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(19, 16, 12355.00, 1, 12355.00, 'asdsfsf', '2025-01-19 03:15:03', '2025-01-19 03:15:03', '2025-01-19 03:15:03', '2025-01-19 03:15:03', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR');

-- --------------------------------------------------------

--
-- Table structure for table `tax_brackets`
--

CREATE TABLE `tax_brackets` (
  `id` int(10) UNSIGNED NOT NULL,
  `lower_amount` decimal(10,2) DEFAULT 0.00,
  `upper_amount` decimal(10,2) DEFAULT 0.00,
  `rate` decimal(10,2) DEFAULT 0.00,
  `bias` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `currency_code` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tax_brackets`
--

INSERT INTO `tax_brackets` (`id`, `lower_amount`, `upper_amount`, `rate`, `bias`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `currency_code`) VALUES
(10, 0.00, 1500000.00, 0.00, 0.00, '2025-01-06 04:50:48', '2025-01-08 04:13:56', '2025-01-06 04:50:48', '2025-01-06 04:50:48', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(11, 1500001.00, 2000000.00, 5.00, 0.00, '2025-01-08 03:59:15', '2025-01-08 04:14:39', '2025-01-08 03:59:15', '2025-01-08 03:59:15', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(12, 2000001.00, 4500000.00, 10.00, 0.00, '2025-01-08 03:59:36', '2025-01-08 04:15:19', '2025-01-08 03:59:36', '2025-01-08 03:59:36', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(13, 4500001.00, 12000000.00, 15.00, 0.00, '2025-01-08 04:16:11', '2025-01-08 06:41:24', '2025-01-08 04:16:11', '2025-01-08 04:16:11', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR'),
(14, 12000000.00, 13000000.00, 20.00, 0.00, '2025-01-08 06:44:04', '2025-01-08 06:44:04', '2025-01-08 06:44:04', '2025-01-08 06:44:04', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 'KHR');

-- --------------------------------------------------------

--
-- Table structure for table `temp`
--

CREATE TABLE `temp` (
  `group_name` varchar(150) DEFAULT NULL,
  `code` varchar(150) DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  `UOM` varchar(50) DEFAULT NULL,
  `unit_id` int(11) DEFAULT NULL,
  `group_id` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(255) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `temp`
--

INSERT INTO `temp` (`group_name`, `code`, `name`, `UOM`, `unit_id`, `group_id`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`, `subs_id`) VALUES
('Topical Product', 'TP0066', 'Bioselenium Shampoo 100ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0002', 'Fixderma Moisturizing Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0003', 'Tidact gel', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0001', 'Tacroz', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0004', 'Disut-H Cream 15g', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0005', 'Tacopic 0.1%', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0006', 'Disuf-B cream 15g', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0007', 'Candid-B Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0008', 'Candid Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0009', 'Elosone Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0010', 'Cloderm Cream 15g', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0011', 'Beprosalic Ointment ', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0012', 'Rozex gel 50g', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0013', 'Beprogel Lotion 30ml', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0014', 'Virest Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0015', 'H-cort Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0016', 'Ecocort Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0017', 'Disuf Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0018', 'Supirocine Ointment 5g', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0019', 'Akne-Derm 5% Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0020', 'Diprosalic Pommade', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0021', 'Neutriderm Moisturizing Lotion 125ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0022', 'Dermavive Nappy Rash Cream', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0023', 'Fixderma Moisturizing Lotion', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0001', 'Serum physiodose 5ml', 'Tube', 3, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0001', 'Prednisolone', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0002', 'Acnotin', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0003', 'Doxycycline cap 100mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0004', 'Promethazine 25mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0002', 'Syringe 3ml Vinahankook B/100P', 'Tube', 3, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0003', 'Syringe 1ml Vinahankook B/100P', 'Tube', 3, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0004', 'Syringe 5ml-25G Vinahankook B/100P', 'Tube', 3, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0005', 'Syringe 10ml Vinahankook B/100P', 'Tube', 3, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0006', 'Glove Sterile 7.0', 'Set', 5, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0001', 'Nss 500ml China ', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0007', 'Compress Sterile 20*20cm', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0008', 'Catheter 18G-Healflon IND(100/BOX)', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0009', 'Catheter 24G-Healflon B/100unit', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0010', 'Nipro Catherter24G*3/4 B/50 ', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0011', 'Trouss china(R, orange color) P/25', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0012', 'Nipro Needle 18G B/100', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0013', 'Nipro Needle 21G B/100', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0014', 'Nipro Needle 30G B/100', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0015', 'Scalp Vein set24 B/50', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0016', 'Betadine dermique 125ml 10%Fr ', 'Bottle', 2, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0017', 'Wellgard no powder size S ', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0018', 'Wellgard no powder size M', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0019', 'Safety box 5L', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0020', 'Vaseline Petrolatum Gauze B/10', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0021', 'Innoplastic B/100', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0022', 'CRL-aperture adhesive plaster 18cm*4cm', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0023', 'Adhesive plaster with holes', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0024', 'Vaseline pet jelly orig 100ml/fl', 'Bottle', 2, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0025', 'Needle dermapen VIP 42 ', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0002', 'Prednisolone USA 1FL', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0067', 'KTC Scalp solution', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0005', 'Neocilor ', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0006', 'Telfast Hd 180mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0007', 'Atarax 25mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0008', 'Cloxacap 500mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0009', 'Terbinaforce 250mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0010', 'Inox 100mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0011', 'Zithrosun-250', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0012', 'Augmentin 625mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0013', 'Codalgin Forte 500', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0014', 'Alpha Choay 4.15mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0015', 'Esome 40mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0025', 'Deriva MS gel 15g', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0003', 'Medi-Ceftriaxone inj', 'Vial', 8, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0004', 'Clavox 1.2g IV', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0005', 'Lidocaine 2% 50ml', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0006', 'Tanganil 500mg/5ml IV', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0007', 'Met-Sil 2ml', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0008', 'Para Kabi 1000mg/100ml', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0009', 'Anadol Inj 100mg/2ml', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0010', 'Remopain 3% Inj', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0011', 'Adrenaline Inj 1ml', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0012', 'Dexamedico inj', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0013', 'Genta inj-uto', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0014', 'Hydromark-100', 'Vial', 8, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0015', 'VIK 1-vitamin K1 inj 10mg/1ml', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0016', 'Onasia', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0017', 'Exacyl inj', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0026', 'Effaclar Duo(+) 40ml', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0027', 'Anthelios Anti-shine', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0028', 'Anthelios Fluid invisible', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0029', 'Cicaplast gel B5 40ml', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0030', 'Cicaplast Baume B5 100ml', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0031', 'Water Max Milk Cleanser 1200ml', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0032', 'Counteractive Bubble Clear 150ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0033', 'Alpha Cleansing Foam 1200ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0034', 'Peppermint Cool plus modeling mask 1kg', 'Pack', 6, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0035', 'Gold Plus Modeling mask 1kg', 'Pack', 6, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0036', 'Marine Aqua Plus Modeling mask 1kg', 'Pack', 6, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0037', 'Azulene Complex Ampoule 72 150ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0038', 'EGF Complex Ampoule 50 150ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0039', 'Hyaluron Complex Ampoule 62 150ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0040', 'History Conductive Gel 500ml ', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0041', 'Histo HQ Cream 1000ml', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0042', 'Histo Aloe Vera gel 1200ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0043', 'Gamma Crystal Serum 500ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0044', 'Beta Fresh toner 1200ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0045', 'Premium renewal Essence 500ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0046', 'Premium Timeless Cream 250g', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0047', 'Premium Eye Cream 250g', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0048', 'Whiteness Lightening Serum 80ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0049', 'Triangle Peel PA 80ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0050', 'Triangle Peel PB 80ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0051', 'Delta Active Cream 500ml', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0052', 'Glycolic Skin Peel 70% 480ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0053', 'Lactic acid Peel 70% 480ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0054', 'Combination Peel 240ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0055', 'Salicylic Peel 30% 120ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0056', 'Ice Jeju Aloe 300ml(Thefaceshop)', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0057', 'Aloe 99% 300ml(Thefaceshop)', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0058', 'Smart Peeling Honey Scrub (thefaceshop)', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0059', 'Smart Peeling white jewel', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0026', 'Centrifuge Virtuose', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0027', 'PRP tube 9ml Virtuose', 'Tube', 3, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0028', 'Dermapen A6', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0029', 'Needle Dermapen A6 nano', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0030', 'Needle Dermapen A6 42', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0031', 'Skin marker', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0032', 'Cotton Facial pad', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0033', 'Acne extraction', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0034', 'Cautery ', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0035', '???? Peel', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0018', 'Meso GTM Gold cell PDRN8% (Box/10 3,3ml)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0019', 'Meso Restructurer Innoaesthetic (B/4 5ml)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0020', 'Meso Redness ID innoaethetic (B/4 2.5ml)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0021', 'Meso Melatocin Essence Melasma (B/10 5ml)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0022', 'Meso GTM mela cell 3% melasma (B/10 3,5ml)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0023', 'Placenta Melsmon 2ml ', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0024', 'Placenta Lannec 2ml', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0025', 'Botulax 100UI ', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0027', 'AMC Slimming Drip', 'Set', 5, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0026', 'Japan Whitening Drip', 'Set', 5, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0036', 'Meso Multi Needle', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0028', 'Sivkoit (Triamcinolone) 80mg', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0029', 'Para Inj 300mg ', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0030', 'NSS 100ml Thai', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0031', 'NSS 500ml Thai', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0037', 'Surgical cap', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0060', 'Skinoren Cream 30g', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0061', 'Skarfix-TX cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0062', 'Isis Teen Derm gel sensitive 100ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0063', 'Isis Neotone Gel 150ml', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0064', 'Isis Ruboril Expert S', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0065', 'Isis Aqua Ruboril 250ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0032', 'NSS 250ml korea', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0033', 'Neuramis gold', 'Box', 7, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0038', 'Needle 30G 4mm', 'pcs', 11, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0034', 'D5W Thai 500ml', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0035', 'Lactate Thai 500ml', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0036', 'D10W Thai ', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0039', 'Glove Sterile 6.5', 'Pack', 6, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0040', 'Nipro Needle 30G 13mm', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0068', 'Saforelle soin', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0001', 'ISIS Aqua Ruboril 400ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0002', 'ISIS Ketoplast Cracks 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0003', 'ISIS Ketoplast Scars SPF50+ 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0004', 'ISIS Neotone Aqua 250ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0005', 'ISIS Neotone Body 100ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0006', 'ISIS Neotone Eyes 15ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0007', 'ISIS Neotone Prevent SPF50+ Mineral Tinted', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0008', 'ISIS Neotone Radiance SPF50+ 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0009', 'ISIS Neotone Sensitive 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0011', 'ISIS Ruboril Expert M 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0012', 'ISIS Ruboril Expert SPF 50+ 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0013', 'ISIS Ruboril Expert Intense 15ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0014', 'ISIS Ruboril Expert Lotion 250ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0015', 'ISIS Secalia AHA 200ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0016', 'ISIS Secalia Balm 200ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0017', 'ISIS Secalia Ultra 200ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0018', 'ISIS Sensylia 24h 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0019', 'ISIS Sensylia 24h Legere 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0020', 'ISIS Sensylia Aqua 100ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0021', 'ISIS Sensylia Gelee 250ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0022', 'ISIS Suavigel 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0023', 'ISIS Teen Derm Aqua 100ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0024', 'ISIS Teen Derm Aqua 250ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0025', 'ISIS Teen Derm Alpha Pure 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0026', 'ISIS Teen Derm Gel 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0027', 'ISIS Teen Derm Gel 150ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0028', 'ISIS Teen Derm Gel Sensitive 250ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0029', 'ISIS Teen Derm Hydra 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0030', 'ISIS Teen Derm K 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0031', 'ISIS Teen Derm K Concentrate 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0032', 'ISIS Urelia 10 150ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0033', 'ISIS Urelia 50 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0034', 'ISIS Urelia Gel 200ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0035', 'ISIS SPF50+ Day Secure Invisible', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0036', 'ISIS SPF50+ Invisible Fluid 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0037', 'ISIS SPF50+ Light Tinted Fluid 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0038', 'ISIS SPF50+ Tinted Mineral Cream', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0039', 'ISIS SPF50+ Mineral Cream 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0040', 'ISIS SPF30+ Dry Touch 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0041', 'ISIS SPF80 Invisible cream 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0042', 'ISIS Vitiskin 50ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0043', 'Noreva Norelift Day Cream', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0044', 'Noreva Actipur BB light 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0045', 'Noreva Actipur BB Golden 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0046', 'Noreva Actipur Cleansing Gel 150ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0047', 'Noreva Exfoliac Global 6 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0048', 'Noreva Exfoliac Foaming Gel 200ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0049', 'Noreva Trio Dark Spot Serum 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0050', 'Noreva Trio Dark Spot Care SPF 50+ ', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0051', 'Noreva Trio Dark Spot Care 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0052', 'Noreva Xerodiane AP+ Cream 400ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0053', 'Noreva Xerodiane AP+ Cleaning Shower', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0054', 'Noreva Sensidiane AR Anti-Redness cream 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0055', 'Embryolisse Lait-Creme Concentre 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0056', 'Embryolisse Lait-Creme Fluide 75ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0057', 'Embryolisse Eua De Beaute 200ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0058', 'Embryolisse Lotion Micellaire 250ml', 'Bottle', 2, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0059', 'Embryolisse lashes & brows Booster 6.5ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0060', 'Embryolisse Intense Smooth 50ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0061', 'Embryolisse Complexion BB Cream', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0062', 'Embryolisse Complexion CC Cream 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0063', 'Embryolisse Consealer (Beige) 8ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0064', 'Embryolisse Consealer (PInk) 8ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0065', 'Embryolisse Smooth Rodiant 40ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0066', 'Embryolisse Radiant Powder 12g', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0067', 'Embryolisse Radiant Eye 4.5g', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Sale product', 'SP0010', 'ISIS Neotone Serum 30ml', 'Tube', 3, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0037', 'Bupivacaine ', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0038', 'Glucose Thai inj 50%', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0041', 'Cannula 25G*50MM', 'pcs', 11, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0042', 'Cannula 18G*50MM', 'pcs', 11, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0043', 'Skin marker white ', 'pcs', 11, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0039', 'Botox USA', 'Tube', 3, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0069', 'Whiteness lightening serum', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0017', 'Firide 1mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0070', 'Minoxin 5%', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0071', 'Acnetin 0.05', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0040', 'F-ACN (FUSION)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0041', 'F-RADIAN (FUSION)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', '42', 'F-EYECONTOUR (FUSION)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0043', 'F-HAIR MEN (FUSION)', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0072', 'Minoxin 2%', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0073', 'Orrepast', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0018', 'Mediclovir 400mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0019', 'Gofen 400mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0074', 'Y Mycin N', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0075', 'Y Mycin A ', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0044', 'Nitrile No powder Size S', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0045', 'Nitrile No powder Size M', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0020', 'Lergicet 10mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0021', 'Falete 250mg', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0044', 'Medixon 125mg ', 'FL', 9, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0076', 'Cicaplast Baume B5 40ml', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0077', 'Bioderma Sensibio Gel moussant 200ml', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0078', 'Bioderma Sensibio Gel moussant 45ml', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0079', 'Akne-Derm 2.5 Cream', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0046', 'Syringe Leur Lock 3ml', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0047', 'Syringe Leur Lock 5ml', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0048', 'Syringe Leur Lock 10ml', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0049', 'Syringe Leur Lock 50ml', 'Box', 7, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0022', 'Biotin Nature Own', 'Bottle', 2, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0080', 'Hydrogel Brightening Mask', 'pcs', 11, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0081', 'Hydrogel Gold Mask', 'pcs', 11, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0082', 'Hydrogel Snail Mask', 'pcs', 11, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', '2', 'Grand Compress (Bloc)', 'pcs', 11, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', '4', 'Esome 40mg(Injection)', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0083', 'LRP Spray SPF50+', 'Bottle', 2, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0084', 'M-Cain Cream', 'Box', 7, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0046', 'Neuramis Gray', 'Box', 7, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0047', 'Liporase', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Equipment', 'EP0051', 'PRP Tube USA', 'Tube', 3, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0048', 'Genta Injection', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0049', 'Cimetidine Injection', 'Amp', 10, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Oral Medicine', 'OM0023', 'Pengesic 50mg (Tramadol)', 'Tablet', 4, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Injection', 'IN0050', 'F-MELACLEAR', 'Bottle', 2, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
('Topical Product', 'TP0085', 'Vitara TXPPE', 'Tube', 3, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` binary(16) NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `payroll_id` int(11) DEFAULT NULL,
  `account_id` int(11) DEFAULT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `currency_code` varchar(10) DEFAULT NULL,
  `remarks` varchar(350) DEFAULT NULL,
  `trx_type` int(11) DEFAULT NULL COMMENT '1. deposit\r\n2.withdrawal\r\n3.transfer',
  `status` varchar(5) NOT NULL,
  `from_account_id` int(11) DEFAULT NULL,
  `to_account_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `exchange_rate` decimal(15,2) DEFAULT 1.00,
  `disburse_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `emp_id`, `payroll_id`, `account_id`, `amount`, `currency_code`, `remarks`, `trx_type`, `status`, `from_account_id`, `to_account_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `exchange_rate`, `disburse_id`) VALUES
(0x044b1372490d4b86a46cccee0fb83949, NULL, 2, 32, 4500000.00, 'KHR', 'November 2024', 3, 'in', 1, 32, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x0af5abacad81413496ebc35375538bf6, NULL, 5, 1, 10000000.00, 'KHR', 'Februry 2025', 3, 'out', 1, 29, '2025-02-15 10:10:22', '2025-02-15 10:10:22', '2025-02-15 10:10:22', '2025-02-15 10:10:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x358ffff619f7490983486c37ff34bd62),
(0x0de9957068784498ac6fece651f3955a, NULL, 2, 30, 4250000.00, 'KHR', 'November 2024', 3, 'in', 1, 30, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x0e06e84dfc4f46f9aa9b0b39a579deec, NULL, 5, 31, 5000000.00, 'KHR', 'Februry 2025', 3, 'in', 1, 31, '2025-02-18 04:22:53', '2025-02-18 04:22:53', '2025-02-18 04:22:53', '2025-02-18 04:22:53', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x6674968d7fab4d9a8bef9bbb37838a80),
(0x1a876b8001494df3b51dc9b98adc1787, NULL, 5, 29, 10000000.00, 'KHR', 'Februry 2025', 3, 'in', 1, 29, '2025-02-15 10:10:22', '2025-02-15 10:10:22', '2025-02-15 10:10:22', '2025-02-15 10:10:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x358ffff619f7490983486c37ff34bd62),
(0x1e448c7ff6304e5ab4cafa455ad9b36f, NULL, 2, 1, 3159000.00, 'KHR', 'November 2024', 3, 'out', 1, 35, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x1f166742a4b04942974946388a334687, NULL, 2, 1, 4250000.00, 'KHR', 'November 2024', 3, 'out', 1, 30, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x4f177f7998de4476a88504f81b9a0fa4, NULL, 2, 1, 2691666.67, 'KHR', 'November 2024', 3, 'out', 1, 31, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x56bf8ee71f4844a4b09714afe04646c1, NULL, 5, 1, 5000000.00, 'KHR', 'Februry 2025', 3, 'out', 1, 31, '2025-02-18 04:22:53', '2025-02-18 04:22:53', '2025-02-18 04:22:53', '2025-02-18 04:22:53', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x6674968d7fab4d9a8bef9bbb37838a80),
(0x69974733abf54dad8cb2bd19b639c113, NULL, 2, 31, 2691666.67, 'KHR', 'November 2024', 3, 'in', 1, 31, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x6da4cee9b4e247699b01d976f8354613, NULL, 2, 29, 8567500.00, 'KHR', 'November 2024', 3, 'in', 1, 29, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x7a107f3046b444b5bf5003776fef06a1, NULL, 5, 1, 5000000.00, 'KHR', 'Februry 2025', 3, 'out', 1, 30, '2025-02-18 04:22:53', '2025-02-18 04:22:53', '2025-02-18 04:22:53', '2025-02-18 04:22:53', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x6674968d7fab4d9a8bef9bbb37838a80),
(0x7afe0b8dcd03486a83305486d794ca87, NULL, 5, 38, 1000000.00, 'KHR', 'Februry 2025', 3, 'in', 1, 38, '2025-02-15 10:10:22', '2025-02-15 10:10:22', '2025-02-15 10:10:22', '2025-02-15 10:10:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x358ffff619f7490983486c37ff34bd62),
(0x8a8194bb0fb94c04b315835a7f3841a0, NULL, 2, 34, 638333.33, 'KHR', 'November 2024', 3, 'in', 1, 34, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x8c944cf7a86946a29dc4467a1dbe6d01, NULL, 2, 38, 1000000.00, 'KHR', 'November 2024', 3, 'in', 1, 38, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0x9679faaca50746628451a5908fedf938, NULL, 5, 1, 10000000.00, 'KHR', 'Februry 2025', 3, 'out', 1, 29, '2025-02-18 04:22:52', '2025-02-18 04:22:52', '2025-02-18 04:22:52', '2025-02-18 04:22:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x6674968d7fab4d9a8bef9bbb37838a80),
(0x974ca4e4f17f44638f5638735987fd34, NULL, 2, 1, 8567500.00, 'KHR', 'November 2024', 3, 'out', 1, 29, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0xa6d79017955147729e1a3966c0e444f1, NULL, 2, 35, 3159000.00, 'KHR', 'November 2024', 3, 'in', 1, 35, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0xa956adf5be74497f990e008a055094dc, NULL, 2, 1, 1000000.00, 'KHR', 'November 2024', 3, 'out', 1, 38, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0xb1ad947a48094afbb99890bd0781050f, NULL, NULL, 1, 20000000.00, 'KHR', NULL, 1, 'in', NULL, 1, '2025-02-18 04:22:42', '2025-02-18 04:22:42', '2025-02-18 04:22:42', '2025-02-18 04:22:42', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, NULL),
(0xbeee1a6acb3744a584c8a0af9efc6d77, NULL, NULL, 1, 30381500.00, 'KHR', 'sdfsdfds', 1, 'in', NULL, 1, '2025-02-15 09:58:31', '2025-02-15 09:58:31', '2025-02-15 09:58:31', '2025-02-15 09:58:31', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, NULL),
(0xbff68a5464d94cac99bdc9a998905912, NULL, 2, 33, 3660000.00, 'KHR', 'November 2024', 3, 'in', 1, 33, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0xc9130c04a0eb450cbedadbbd846d019f, NULL, 5, 29, 10000000.00, 'KHR', 'Februry 2025', 3, 'in', 1, 29, '2025-02-18 04:22:52', '2025-02-18 04:22:52', '2025-02-18 04:22:52', '2025-02-18 04:22:52', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x6674968d7fab4d9a8bef9bbb37838a80),
(0xd5869e66e1814eb0bfd07a1b66ef31bb, NULL, 5, 30, 5000000.00, 'KHR', 'Februry 2025', 3, 'in', 1, 30, '2025-02-18 04:22:53', '2025-02-18 04:22:53', '2025-02-18 04:22:53', '2025-02-18 04:22:53', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x6674968d7fab4d9a8bef9bbb37838a80),
(0xd7ad6bc1a0464ba88afc6d7116474598, NULL, NULL, 1, 10000000.00, 'KHR', 'werewr', 1, 'in', NULL, 1, '2025-02-15 09:57:33', '2025-02-15 09:57:33', '2025-02-15 09:57:33', '2025-02-15 09:57:33', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, NULL),
(0xdf0aa9808f6d4e988842d9acded04ec2, NULL, 2, 1, 638333.33, 'KHR', 'November 2024', 3, 'out', 1, 34, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0xe806b51168b84a81bd0e4f8656ee4415, NULL, 5, 1, 1000000.00, 'KHR', 'Februry 2025', 3, 'out', 1, 38, '2025-02-15 10:10:22', '2025-02-15 10:10:22', '2025-02-15 10:10:22', '2025-02-15 10:10:22', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0x358ffff619f7490983486c37ff34bd62),
(0xec661c9bfc544b8680797468f4f0af63, NULL, 2, 1, 3660000.00, 'KHR', 'November 2024', 3, 'out', 1, 33, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5),
(0xfb344d4604984ddb9e92794c4ac6bcda, NULL, 2, 1, 4500000.00, 'KHR', 'November 2024', 3, 'out', 1, 32, '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', '2025-02-15 10:02:00', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1, 1.00, 0xcfbb65046b4e4893b09b14f1decca1b5);

-- --------------------------------------------------------

--
-- Table structure for table `um_applications`
--

CREATE TABLE `um_applications` (
  `name` varchar(150) NOT NULL,
  `name_native` varchar(150) NOT NULL,
  `is_mobile_app` tinyint(4) DEFAULT 0,
  `icon_file_name` varchar(150) DEFAULT NULL,
  `id` binary(16) NOT NULL,
  `home_route` varchar(50) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `user_class` varchar(35) DEFAULT NULL,
  `display_order` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_applications`
--

INSERT INTO `um_applications` (`name`, `name_native`, `is_mobile_app`, `icon_file_name`, `id`, `home_route`, `create_user`, `create_uid`, `create_date`, `update_date`, `update_user`, `branch_id`, `created_at`, `updated_at`, `update_uid`, `user_class`, `display_order`) VALUES
('HR Portal', 'HR Portal', 1, NULL, 0x3a82ba60256c4df5b673d66ef2178934, 'mobile', 'Admin', 1, NULL, NULL, 'Admin', NULL, '2024-08-04 03:25:56', '2024-08-04 03:25:56', 1, NULL, NULL),
('HR System', 'HR System', 0, NULL, 0x8ae496f4c88eb47721b5b202ebdbc546, 'hr', NULL, NULL, NULL, NULL, 'Admin', NULL, NULL, '2024-12-22 02:45:45', 1, 'admin', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_app_admins`
--

CREATE TABLE `um_app_admins` (
  `id` int(11) NOT NULL,
  `app_id` binary(16) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `start_date` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_user` varchar(150) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_app_admins`
--

INSERT INTO `um_app_admins` (`id`, `app_id`, `user_id`, `start_date`, `create_uid`, `create_date`, `created_at`, `create_user`, `branch_id`, `updated_at`, `update_user`, `update_uid`) VALUES
(20, 0x8ae496f4c88eb47721b5b202ebdbc546, 1, '2024-07-21 15:00:52', 1, NULL, '2024-07-21 15:00:52', 'Admin', NULL, NULL, NULL, NULL),
(21, 0xd4b7c8e9f065a3b214cdef9087ab6512, 1, '2024-07-21 15:00:52', 1, NULL, '2024-07-21 15:00:52', 'Admin', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_app_modules`
--

CREATE TABLE `um_app_modules` (
  `id` int(11) NOT NULL,
  `parent_module_id` int(11) DEFAULT NULL,
  `ref_code` varchar(20) DEFAULT '',
  `name` varchar(200) DEFAULT NULL,
  `name_native` varchar(200) DEFAULT NULL,
  `icon_image` varchar(100) DEFAULT '',
  `target_url` varchar(150) DEFAULT NULL,
  `hidden` tinyint(4) NOT NULL DEFAULT 0,
  `disabled` tinyint(4) NOT NULL DEFAULT 0,
  `display_order` int(11) DEFAULT 0,
  `branch_id` int(11) DEFAULT 0,
  `app_id` binary(16) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_app_modules`
--

INSERT INTO `um_app_modules` (`id`, `parent_module_id`, `ref_code`, `name`, `name_native`, `icon_image`, `target_url`, `hidden`, `disabled`, `display_order`, `branch_id`, `app_id`, `create_user`, `create_uid`, `create_date`, `update_uid`, `update_date`, `update_user`, `created_at`, `updated_at`) VALUES
(239, NULL, '', 'Skills', 'Skills', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:38:58', '2024-12-23 09:38:58'),
(240, NULL, '', 'Job Levels', 'Job Levels', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:39:07', '2025-02-08 06:47:23'),
(241, NULL, '', 'Employee', 'Employee', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:39:16', '2024-12-23 09:39:16'),
(242, NULL, '', 'Payroll', 'Payroll', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:39:29', '2024-12-23 09:39:29'),
(243, NULL, '', 'PayrollList', 'PayrollList', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:39:43', '2024-12-23 09:39:43'),
(244, NULL, '', 'Departments', 'Departments', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:40:00', '2025-02-08 06:36:42'),
(245, NULL, '', 'Positions', 'Positions', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:40:10', '2025-02-08 06:47:36'),
(246, NULL, '', 'Leaves', 'Leaves', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:40:18', '2025-02-08 06:47:29'),
(247, NULL, '', 'Report Center', 'ReportCenter', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:40:27', '2024-12-23 09:40:27'),
(248, NULL, '', 'Warnings', 'Warnings', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:40:37', '2025-02-08 06:48:14'),
(251, NULL, '', 'Staff Attendances', 'Staff Attendances', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:41:09', '2025-02-08 06:47:46'),
(252, NULL, '', 'Employee Movements', 'Employee Movements', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:41:18', '2025-02-08 06:48:36'),
(253, NULL, '', 'Employee Benefits', 'Employee Benefits', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:41:27', '2025-02-08 06:36:52'),
(254, NULL, '', 'Account', 'Account', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:41:45', '2024-12-23 09:41:45'),
(255, NULL, '', 'Tax Brackets', 'Tax Brackets', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:41:53', '2025-02-08 06:47:53'),
(256, NULL, '', 'Wallet Accounts', 'Wallet Accounts', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:42:04', '2025-02-08 06:48:03'),
(257, NULL, '', 'Holidays', 'Holidays', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:42:13', '2025-02-08 06:47:16'),
(258, NULL, '', 'Workshift', 'Workshift', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:42:23', '2024-12-23 09:42:23'),
(259, NULL, '', 'WorkShiftList', 'WorkShiftList', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:42:31', '2024-12-23 09:42:31'),
(260, NULL, '', 'Benefit Disbursement', 'Benefit Disbursement', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:42:52', '2025-02-08 06:35:41'),
(261, NULL, '', 'Benefit Disburse Policy', 'Benefit Disburse Policy', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:43:02', '2025-02-08 06:35:52'),
(262, NULL, '', 'Benefit', 'Benefit', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:43:31', '2024-12-23 09:43:31'),
(263, NULL, '', 'Exit Forms', 'Exit Forms', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:43:46', '2025-02-08 06:47:10'),
(264, NULL, '', 'Checkpoint Categories', 'Checkpoint Categories', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:43:57', '2025-02-08 06:36:18'),
(265, NULL, '', 'CheckPoint', 'CheckPoint', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:44:09', '2024-12-23 09:44:09'),
(266, NULL, '', 'BranchManagement', 'BranchManagement', '', NULL, 0, 0, 0, 0, 0xd4b7c8e9f065a3b214cdef9087ab6512, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:44:42', '2024-12-23 09:44:42'),
(267, NULL, '', 'RoleManagement', 'RoleManagement', '', NULL, 0, 0, 0, 0, 0xd4b7c8e9f065a3b214cdef9087ab6512, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:45:01', '2024-12-23 09:45:01'),
(268, NULL, '', 'Branch Management', 'Branch Management', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:48:19', '2025-02-08 06:36:02'),
(269, NULL, '', 'Roles and Users', 'Roles and Users', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:48:27', '2025-02-08 06:46:40'),
(270, NULL, '', 'Company Profile', 'Company Profile', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:49:25', '2024-12-23 09:49:25'),
(271, NULL, '', 'Benefit List', 'Benefit List', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2025-02-08 06:50:43', '2025-02-08 06:50:43'),
(272, NULL, '', 'Staff Benefits', 'Staff Benefits', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2025-02-08 06:51:20', '2025-02-08 06:51:20'),
(354, NULL, '', 'Dashboard', 'Dashboard', '', NULL, 0, 0, 0, 0, 0x8ae496f4c88eb47721b5b202ebdbc546, 'Admin', 1, NULL, 1, NULL, 'Admin', '2024-12-23 09:38:14', '2025-02-11 07:09:34');

-- --------------------------------------------------------

--
-- Table structure for table `um_branches`
--

CREATE TABLE `um_branches` (
  `name` varchar(150) NOT NULL,
  `name_kh` varchar(150) NOT NULL,
  `logo_file_name` varchar(250) DEFAULT '',
  `logo_file_type` varchar(50) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  `phone_number` varchar(100) DEFAULT NULL,
  `first_cp_name` varchar(50) DEFAULT '',
  `second_cp_name` varchar(50) DEFAULT '',
  `first_cp_phone` varchar(50) DEFAULT '',
  `second_cp_phone` varchar(50) DEFAULT '',
  `first_cp_email` varchar(50) DEFAULT '',
  `second_contact_email` varchar(50) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `  director_id` int(11) DEFAULT NULL,
  `address_kh` varchar(250) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `update_user` varchar(35) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `website` varchar(150) DEFAULT NULL,
  `crate_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `parent_branch_id` int(11) DEFAULT NULL,
  `branch_type` varchar(35) DEFAULT NULL COMMENT 'branch_type = HQ | Subsidiary',
  `branch_rank` int(11) DEFAULT NULL COMMENT 'branch_rank =1 => it is Head Quarter, branch_rank =2 it is subsidiary',
  `country_id` int(11) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `region_id` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `shortcut` varchar(25) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `deleted` tinyint(4) DEFAULT 0,
  `loc_lat` decimal(10,5) DEFAULT NULL,
  `loc_lng` decimal(10,5) DEFAULT NULL,
  `phone_number1` varchar(35) DEFAULT NULL,
  `director_id` int(11) DEFAULT NULL,
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_branches`
--

INSERT INTO `um_branches` (`name`, `name_kh`, `logo_file_name`, `logo_file_type`, `address`, `phone_number`, `first_cp_name`, `second_cp_name`, `first_cp_phone`, `second_cp_phone`, `first_cp_email`, `second_contact_email`, `parent_id`, `  director_id`, `address_kh`, `email`, `update_user`, `update_date`, `website`, `crate_uid`, `update_uid`, `id`, `subs_id`, `parent_branch_id`, `branch_type`, `branch_rank`, `country_id`, `city_id`, `region_id`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `shortcut`, `create_date`, `deleted`, `loc_lat`, `loc_lng`, `phone_number1`, `director_id`, `display_order`) VALUES
('LC BTB', 'LC BTB', '1_file_1669dcc62c0c0e20240722_100706.jpeg', 'jpeg', NULL, '0126546', NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, 'dsfdsf', 'info@kwis.com', 'Admin', '2025-02-06 02:52:31.194864', NULL, NULL, 1, 1, 0x1f70f792e749483492d8830538cc77e1, NULL, 'HQ', 1, 13, NULL, NULL, NULL, NULL, NULL, NULL, '2024-08-04 03:24:57', 'TK', NULL, 0, NULL, NULL, NULL, 5, 0),
('LC SR', 'LC SR', '', NULL, NULL, '', NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, 'Admin', '2025-02-08 06:32:45.042308', NULL, NULL, 1, 2, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'Admin', '2024-08-04 02:41:26', 1, '2025-02-06 03:08:54', 'BTB', NULL, 0, NULL, NULL, NULL, 16, 0);

-- --------------------------------------------------------

--
-- Table structure for table `um_customers`
--

CREATE TABLE `um_customers` (
  `id` binary(16) NOT NULL,
  `name` varchar(250) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(100) NOT NULL,
  `billing_address` varchar(250) NOT NULL,
  `country_id` int(11) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `customer_type` varchar(35) NOT NULL DEFAULT 'General',
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `created_by` varchar(50) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `updated_by` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `deleted_by` varchar(50) DEFAULT NULL,
  `deleted_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `deleted` tinyint(4) DEFAULT 0,
  `branch_id` int(11) DEFAULT NULL,
  `website` varchar(250) DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  `address_kh` varchar(250) DEFAULT NULL,
  `phone_number1` varchar(35) DEFAULT NULL,
  `name_kh` varchar(250) DEFAULT NULL,
  `first_cp_name` varchar(150) DEFAULT NULL,
  `first_cp_email` varchar(150) DEFAULT NULL,
  `first_cp_phone` varchar(50) DEFAULT NULL,
  `second_cp_name` varchar(150) DEFAULT NULL,
  `second_cp_email` varchar(150) DEFAULT NULL,
  `second_cp_phone` varchar(50) DEFAULT NULL,
  `logo_file_name` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_customers`
--

INSERT INTO `um_customers` (`id`, `name`, `email`, `phone_number`, `billing_address`, `country_id`, `city_id`, `customer_type`, `created_at`, `create_date`, `updated_at`, `update_date`, `update_uid`, `create_uid`, `created_by`, `create_user`, `updated_by`, `update_user`, `deleted_by`, `deleted_at`, `deleted`, `branch_id`, `website`, `address`, `address_kh`, `phone_number1`, `name_kh`, `first_cp_name`, `first_cp_email`, `first_cp_phone`, `second_cp_name`, `second_cp_email`, `second_cp_phone`, `logo_file_name`) VALUES
(0x37e7394156e74ca88e0b94854d0d48ce, 'KWIS', 'admin@kwis.com', '0000000', 'TK Avenue', NULL, NULL, 'General', '2025-02-11 01:33:20.044166', '2025-02-11 01:33:20.044166', '2025-02-11 01:33:20.000000', '2025-02-11 01:33:20.044166', 1, NULL, NULL, NULL, NULL, 'Admin', NULL, '2025-02-11 01:33:20.044166', 0, NULL, NULL, 'dgdg', 'dsfgdsf', NULL, 'sddfdfg', NULL, NULL, NULL, NULL, NULL, NULL, '0_file_067aaa8dab2ead20250211_080214.png');

-- --------------------------------------------------------

--
-- Table structure for table `um_invoices`
--

CREATE TABLE `um_invoices` (
  `id` int(11) NOT NULL,
  `issue_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `customer_id` int(11) NOT NULL,
  `billing_address` varchar(250) NOT NULL,
  `amount` decimal(10,0) NOT NULL DEFAULT 0,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `invoice_type` varchar(20) NOT NULL COMMENT 'upgrade | purchase | renewal',
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `um_linked_users`
--

CREATE TABLE `um_linked_users` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `target_user_id` int(11) DEFAULT NULL,
  `target_app_id` binary(16) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `um_permissions`
--

CREATE TABLE `um_permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `module_id` int(11) NOT NULL,
  `category` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `app_id` binary(16) DEFAULT NULL,
  `primary_action_name` varchar(150) DEFAULT 'can_do',
  `action_count` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(150) DEFAULT NULL,
  `update_user` varchar(150) DEFAULT NULL,
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_permissions`
--

INSERT INTO `um_permissions` (`id`, `name`, `module_id`, `category`, `app_id`, `primary_action_name`, `action_count`, `created_at`, `updated_at`, `create_uid`, `update_uid`, `create_user`, `update_user`, `display_order`) VALUES
(100, 'Create user', 101, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(101, 'Delete user', 101, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(102, 'Create role', 101, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(103, 'Delete role', 101, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(104, 'Modify role name', 101, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(106, 'Set User Status as Active or Inactive', 101, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(107, 'Add role members', 101, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(108, 'Delete role members', 101, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(109, 'Reset user password', 101, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(110, 'Change Login name', 101, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(112, 'Update User', 101, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(113, 'Set Lock Account', 101, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(200, 'Register Student', 201, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'primary', 0, '2024-12-22 19:11:18', '2024-12-22 19:11:19', NULL, NULL, NULL, NULL, 0),
(201, 'Create Skill', 239, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 19:50:56', '2024-12-23 19:50:56', 1, 1, 'Admin', 'Admin', 0),
(202, 'Update Skill', 239, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 19:51:33', '2024-12-23 19:51:33', 1, 1, 'Admin', 'Admin', 0),
(203, 'Delete Skill', 239, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 19:52:03', '2024-12-23 19:52:03', 1, 1, 'Admin', 'Admin', 0),
(204, 'Create JobsLevel', 240, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 19:57:58', '2024-12-23 19:57:58', 1, 1, 'Admin', 'Admin', 0),
(205, 'Update JobsLevel', 240, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 19:58:19', '2024-12-23 19:58:19', 1, 1, 'Admin', 'Admin', 0),
(206, 'Delete JobsLevel', 240, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 19:58:45', '2024-12-23 19:58:45', 1, 1, 'Admin', 'Admin', 0),
(207, 'Add Employee', 241, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 19:59:20', '2025-02-06 21:03:18', 1, 1, 'Admin', 'Admin', 0),
(208, 'Update Employee', 241, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 19:59:37', '2024-12-23 19:59:37', 1, 1, 'Admin', 'Admin', 0),
(209, 'Delete Employee', 241, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 19:59:59', '2024-12-23 19:59:59', 1, 1, 'Admin', 'Admin', 0),
(210, 'Create Bulk Payroll Account', 242, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 20:00:41', '2025-02-06 21:45:09', 1, 1, 'Admin', 'Admin', 0),
(211, 'Detail Payroll Account', 242, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 20:01:05', '2025-02-06 21:46:16', 1, 1, 'Admin', 'Admin', 0),
(212, 'Delete Payroll Account', 242, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 20:02:00', '2025-02-06 21:45:25', 1, 1, 'Admin', 'Admin', 0),
(213, 'Import PayrollList', 243, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 20:02:43', '2025-02-06 21:59:42', 1, 1, 'Admin', 'Admin', 0),
(214, 'Deduction PayrollList', 243, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 20:03:06', '2025-02-06 22:00:36', 1, 1, 'Admin', 'Admin', 0),
(215, 'Delete PayrollList', 243, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:03:28', '2024-12-23 20:03:28', 1, 1, 'Admin', 'Admin', 0),
(216, 'Create Department', 244, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:03:58', '2024-12-23 20:03:58', 1, 1, 'Admin', 'Admin', 0),
(217, 'Update Department', 244, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:04:17', '2024-12-23 20:04:17', 1, 1, 'Admin', 'Admin', 0),
(218, 'Delete Department', 244, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:06:00', '2024-12-23 20:06:00', 1, 1, 'Admin', 'Admin', 0),
(219, 'Create Position', 245, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:06:31', '2024-12-23 20:06:31', 1, 1, 'Admin', 'Admin', 0),
(220, 'Update Position', 245, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:06:55', '2024-12-23 20:06:55', 1, 1, 'Admin', 'Admin', 0),
(221, 'Delete Position', 245, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:07:18', '2024-12-23 20:07:18', 1, 1, 'Admin', 'Admin', 0),
(222, 'View info Employee', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:10:16', '2024-12-23 20:10:16', 1, 1, 'Admin', 'Admin', 0),
(223, 'Set Resign', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:11:01', '2024-12-23 20:11:01', 1, 1, 'Admin', 'Admin', 0),
(224, 'Add Employee Skill', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 20:12:16', '2025-02-07 00:45:35', 1, 1, 'Admin', 'Admin', 0),
(225, 'Add Education', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:12:38', '2024-12-23 20:12:38', 1, 1, 'Admin', 'Admin', 0),
(226, 'Add Employee Experience', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:13:09', '2024-12-23 22:23:55', 1, 1, 'Admin', 'Admin', 0),
(227, 'Add Tax Allowance', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:14:04', '2024-12-23 20:14:04', 1, 1, 'Admin', 'Admin', 0),
(228, 'Add Employee Documents', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:14:32', '2024-12-23 20:14:32', 1, 1, 'Admin', 'Admin', 0),
(229, 'Employee Movement', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 20:17:51', '2025-02-07 00:49:15', 1, 1, 'Admin', 'Admin', 0),
(230, 'Edit Employee Skill', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 20:39:21', '2025-02-07 00:45:46', 1, 1, 'Admin', 'Admin', 0),
(231, 'Edit Education', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:39:51', '2024-12-23 20:39:51', 1, 1, 'Admin', 'Admin', 0),
(232, 'Edit Employee Experience', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:40:20', '2024-12-23 22:24:11', 1, 1, 'Admin', 'Admin', 0),
(233, 'Download Employee Document', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:46:41', '2024-12-23 20:46:41', 1, 1, 'Admin', 'Admin', 0),
(234, 'Edit Tax Allowance', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:51:36', '2024-12-23 20:51:36', 1, 1, 'Admin', 'Admin', 0),
(235, 'Delete Employee Skill', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:54:20', '2024-12-23 20:54:20', 1, 1, 'Admin', 'Admin', 0),
(236, 'Delete Employee Education', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:55:00', '2024-12-23 20:55:00', 1, 1, 'Admin', 'Admin', 0),
(237, 'Delete Employee Experience', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:55:30', '2024-12-23 20:55:30', 1, 1, 'Admin', 'Admin', 0),
(238, 'Delete Employee Document', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:56:00', '2024-12-23 20:56:00', 1, 1, 'Admin', 'Admin', 0),
(239, 'Delete Employee Tax Allowance', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:56:44', '2024-12-23 20:56:44', 1, 1, 'Admin', 'Admin', 0),
(240, 'Create Leave Request', 246, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:58:06', '2024-12-23 21:00:38', 1, 1, 'Admin', 'Admin', 0),
(241, 'Update Leave Request', 246, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 20:59:43', '2024-12-23 20:59:43', 1, 1, 'Admin', 'Admin', 0),
(242, 'Delete Leave Request', 246, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:00:15', '2024-12-23 21:00:15', 1, 1, 'Admin', 'Admin', 0),
(243, 'Change Status', 246, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:01:21', '2024-12-23 21:01:21', 1, 1, 'Admin', 'Admin', 0),
(244, 'Create Warning', 248, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:04:49', '2024-12-23 21:04:49', 1, 1, 'Admin', 'Admin', 0),
(245, 'Update Warning', 248, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:06:11', '2024-12-23 21:06:11', 1, 1, 'Admin', 'Admin', 0),
(246, 'Delete Warning', 248, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:07:23', '2024-12-23 21:07:23', 1, 1, 'Admin', 'Admin', 0),
(247, 'Create Attendance', 275, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:18:21', '2025-02-06 21:28:07', 1, 1, 'Admin', 'Admin', 0),
(253, 'Create Tax Bracket', 255, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:38:22', '2024-12-23 21:38:22', 1, 1, 'Admin', 'Admin', 0),
(254, 'Update Tax Bracket', 255, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:39:12', '2024-12-23 21:39:12', 1, 1, 'Admin', 'Admin', 0),
(255, 'Delete Tax Bracket', 255, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:39:34', '2024-12-23 21:39:34', 1, 1, 'Admin', 'Admin', 0),
(256, 'Create Wallet Account', 256, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:40:28', '2025-02-07 00:17:44', 1, 1, 'Admin', 'Admin', 0),
(257, 'Detail Wallet Account', 256, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:41:01', '2025-02-07 00:22:40', 1, 1, 'Admin', 'Admin', 0),
(258, 'Delete Wallet Account', 256, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:41:40', '2025-02-07 00:17:32', 1, 1, 'Admin', 'Admin', 0),
(259, 'View Wallet Account Transaction', 256, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:43:06', '2024-12-23 21:43:06', 1, 1, 'Admin', 'Admin', 0),
(260, 'Create Holiday', 257, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:43:54', '2024-12-23 21:43:54', 1, 1, 'Admin', 'Admin', 0),
(262, 'Update Holiday', 257, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:45:01', '2024-12-23 21:45:01', 1, 1, 'Admin', 'Admin', 0),
(263, 'Delete Holiday', 257, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:45:25', '2024-12-23 21:45:25', 1, 1, 'Admin', 'Admin', 0),
(264, 'Create Schedule', 259, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:47:01', '2024-12-23 21:50:37', 1, 1, 'Admin', 'Admin', 0),
(265, 'Update Schedule', 259, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:47:32', '2024-12-23 21:50:56', 1, 1, 'Admin', 'Admin', 0),
(266, 'Delete Schedule', 259, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 21:49:11', '2024-12-23 21:50:48', 1, 1, 'Admin', 'Admin', 0),
(267, 'Create Shift List', 277, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:51:48', '2025-02-06 21:30:02', 1, 1, 'Admin', 'Admin', 0),
(268, 'Update Shift List', 277, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:52:42', '2025-02-06 21:30:50', 1, 1, 'Admin', 'Admin', 0),
(269, 'Delete Shift Lists', 277, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:53:13', '2025-02-06 21:30:31', 1, 1, 'Admin', 'Admin', 0),
(270, 'Create Benefit List', 262, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:54:18', '2025-02-06 21:35:08', 1, 1, 'Admin', 'Admin', 0),
(271, 'Update Benefit List', 262, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 21:55:07', '2025-02-06 21:35:34', 1, 1, 'Admin', 'Admin', 0),
(272, 'Delete Benefit List', 262, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 22:07:24', '2025-02-06 21:35:25', 1, 1, 'Admin', 'Admin', 0),
(273, 'Create Staff Benefit', 273, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 22:11:16', '2025-02-06 21:37:45', 1, 1, 'Admin', 'Admin', 0),
(274, 'Update Staff Benefit', 273, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 22:11:45', '2025-02-06 21:38:27', 1, 1, 'Admin', 'Admin', 0),
(275, 'Delete Staff Benefit', 273, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 22:12:22', '2025-02-06 21:38:06', 1, 1, 'Admin', 'Admin', 0),
(276, 'Create Benefit Disbursement Plan', 279, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 22:13:18', '2025-02-06 21:41:55', 1, 1, 'Admin', 'Admin', 0),
(277, 'Update Benefit Disbursement Plan', 279, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 22:13:48', '2025-02-06 21:43:02', 1, 1, 'Admin', 'Admin', 0),
(278, 'Delete Benefit Disbursement Plan', 279, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2024-12-23 22:14:18', '2025-02-06 21:42:22', 1, 1, 'Admin', 'Admin', 0),
(279, 'Create Benefit Disburse Policy', 261, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:15:01', '2024-12-23 22:15:01', 1, 1, 'Admin', 'Admin', 0),
(280, 'Update Benefit Disburse Policy', 261, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:15:24', '2024-12-23 22:15:24', 1, 1, 'Admin', 'Admin', 0),
(281, 'Delete Benefit Disburse Policy', 261, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:15:43', '2024-12-23 22:15:43', 1, 1, 'Admin', 'Admin', 0),
(282, 'Create Exit Form', 263, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:19:21', '2024-12-23 22:19:21', 1, 1, 'Admin', 'Admin', 0),
(283, 'Update Exit Form', 263, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:24:58', '2024-12-23 22:24:58', 1, 1, 'Admin', 'Admin', 0),
(284, 'Delete Exit Form', 263, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:25:23', '2024-12-23 22:25:23', 1, 1, 'Admin', 'Admin', 0),
(285, 'View Exit Form', 263, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:25:49', '2024-12-23 22:25:49', 1, 1, 'Admin', 'Admin', 0),
(286, 'Print Exit Form', 263, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:26:23', '2024-12-23 22:26:23', 1, 1, 'Admin', 'Admin', 0),
(287, 'Create Country', 271, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:29:08', '2024-12-23 22:29:08', 1, 1, 'Admin', 'Admin', 0),
(288, 'Delete Country', 271, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:29:38', '2024-12-23 22:29:38', 1, 1, 'Admin', 'Admin', 0),
(289, 'Create City', 271, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:31:50', '2024-12-23 22:31:50', 1, 1, 'Admin', 'Admin', 0),
(290, 'Update City', 271, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:33:44', '2024-12-23 22:33:44', 1, 1, 'Admin', 'Admin', 0),
(291, 'Delete City', 271, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:34:06', '2024-12-23 22:34:06', 1, 1, 'Admin', 'Admin', 0),
(292, 'Create District', 271, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:35:19', '2024-12-23 22:35:19', 1, 1, 'Admin', 'Admin', 0),
(293, 'Update District', 271, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:35:44', '2024-12-23 22:35:44', 1, 1, 'Admin', 'Admin', 0),
(294, 'Delete District', 271, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:36:42', '2024-12-23 22:36:42', 1, 1, 'Admin', 'Admin', 0),
(295, 'Create Commune', 271, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:38:07', '2024-12-23 22:38:07', 1, 1, 'Admin', 'Admin', 0),
(296, 'Update Commune', 271, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:40:04', '2024-12-23 22:40:04', 1, 1, 'Admin', 'Admin', 0),
(297, 'Delete Commune', 271, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:40:49', '2024-12-23 22:40:49', 1, 1, 'Admin', 'Admin', 0),
(298, 'Create Checkpoints Category', 264, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:43:25', '2024-12-23 22:43:25', 1, 1, 'Admin', 'Admin', 0),
(299, 'Update Checkpoints Category', 264, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:43:48', '2024-12-23 22:43:48', 1, 1, 'Admin', 'Admin', 0),
(300, 'Delete Checkpoints Category', 264, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:44:12', '2024-12-23 22:44:12', 1, 1, 'Admin', 'Admin', 0),
(301, 'Create Check Point', 265, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:45:09', '2024-12-23 22:45:09', 1, 1, 'Admin', 'Admin', 0),
(302, 'Update Check Point', 265, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:45:36', '2024-12-23 22:45:36', 1, 1, 'Admin', 'Admin', 0),
(303, 'Delete Check Point', 265, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:46:07', '2024-12-23 22:46:07', 1, 1, 'Admin', 'Admin', 0),
(304, 'Create Exit Form Item', 272, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:54:26', '2024-12-23 22:54:26', 1, 1, 'Admin', 'Admin', 0),
(305, 'Update Exit Form Item', 272, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:57:39', '2024-12-23 22:57:39', 1, 1, 'Admin', 'Admin', 0),
(306, 'Delete Exit Form Item', 272, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:58:10', '2024-12-23 22:58:10', 1, 1, 'Admin', 'Admin', 0),
(307, 'View Exit Form Item', 272, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:58:40', '2024-12-23 22:58:40', 1, 1, 'Admin', 'Admin', 0),
(308, 'Update Logo', 270, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 22:59:59', '2024-12-23 22:59:59', 1, 1, 'Admin', 'Admin', 0),
(309, 'Delete Logo', 270, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 23:00:24', '2024-12-23 23:00:24', 1, 1, 'Admin', 'Admin', 0),
(310, 'Update Profile', 270, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 23:00:54', '2024-12-23 23:00:54', 1, 1, 'Admin', 'Admin', 0),
(311, 'Create Branch', 268, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 23:01:45', '2024-12-23 23:01:45', 1, 1, 'Admin', 'Admin', 0),
(312, 'Update Branch', 268, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 23:02:11', '2024-12-23 23:02:11', 1, 1, 'Admin', 'Admin', 0),
(313, 'Delete Branch', 268, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 23:02:57', '2024-12-23 23:02:57', 1, 1, 'Admin', 'Admin', 0),
(314, 'Asign Branch', 268, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 1, '2024-12-23 23:03:24', '2024-12-23 23:03:24', 1, 1, 'Admin', 'Admin', 0),
(315, 'Add Payroll Account', 242, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 20:58:26', '2025-02-06 20:58:26', 1, 1, 'Admin', 'Admin', 0),
(316, 'Create Contract', 241, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:13:25', '2025-02-06 21:13:25', 1, 1, 'Admin', 'Admin', 0),
(317, 'Print CV', 241, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:14:45', '2025-02-06 21:14:45', 1, 1, 'Admin', 'Admin', 0),
(318, 'Add School', 241, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:16:13', '2025-02-06 21:16:13', 1, 1, 'Admin', 'Admin', 0),
(319, 'Add Organization', 241, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:17:00', '2025-02-06 21:17:00', 1, 1, 'Admin', 'Admin', 0),
(320, 'Add Document Type', 241, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:17:42', '2025-02-06 21:17:42', 1, 1, 'Admin', 'Admin', 0),
(321, 'Change Leave Status', 246, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:22:56', '2025-02-06 21:22:56', 1, 1, 'Admin', 'Admin', 0),
(322, 'Create Attendance Tracking', 278, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:33:07', '2025-02-06 21:33:07', 1, 1, 'Admin', 'Admin', 0),
(323, 'Update Attendance Tracking', 278, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:33:41', '2025-02-06 21:33:41', 1, 1, 'Admin', 'Admin', 0),
(324, 'Delete Attendance Tracking', 278, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:34:31', '2025-02-06 21:34:31', 1, 1, 'Admin', 'Admin', 0),
(325, 'Import Staff Benefit', 273, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:39:12', '2025-02-06 21:39:12', 1, 1, 'Admin', 'Admin', 0),
(326, 'Deposit Payroll Account', 242, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:47:08', '2025-02-06 21:47:08', 1, 1, 'Admin', 'Admin', 0),
(327, 'Transfer', 242, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:47:48', '2025-02-06 21:47:48', 1, 1, 'Admin', 'Admin', 0),
(328, 'View Transaction Payroll Account', 242, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:48:51', '2025-02-06 21:48:51', 1, 1, 'Admin', 'Admin', 0),
(471, 'Create Bulk Wallet Account', 256, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:51:47', '2025-02-06 21:52:18', 1, 1, 'Admin', 'Admin', 0),
(473, 'Add Payroll', 281, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:55:17', '2025-02-06 21:55:17', 1, 1, 'Admin', 'Admin', 0),
(474, 'Authorized Payroll', 281, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:57:00', '2025-02-06 21:57:00', 1, 1, 'Admin', 'Admin', 0),
(475, 'Reset Payroll', 281, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:57:31', '2025-02-06 21:57:31', 1, 1, 'Admin', 'Admin', 0),
(476, 'Disburse All Payroll', 281, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:57:52', '2025-02-06 21:57:52', 1, 1, 'Admin', 'Admin', 0),
(477, 'Update Payroll', 281, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:58:17', '2025-02-06 21:58:17', 1, 1, 'Admin', 'Admin', 0),
(478, 'Delete Payroll', 281, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 21:58:39', '2025-02-06 21:58:39', 1, 1, 'Admin', 'Admin', 0),
(479, 'View Play Slip', 243, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 22:01:15', '2025-02-06 22:01:15', 1, 1, 'Admin', 'Admin', 0),
(480, 'Calculate PayrollList', 243, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 22:01:54', '2025-02-06 22:01:54', 1, 1, 'Admin', 'Admin', 0),
(481, 'Disbursed All Payroll List', 243, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 22:02:39', '2025-02-06 22:02:39', 1, 1, 'Admin', 'Admin', 0),
(482, 'Reverse Transaction', 243, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 22:03:12', '2025-02-06 22:03:12', 1, 1, 'Admin', 'Admin', 0),
(483, 'Update Country', 271, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 22:07:39', '2025-02-06 22:07:39', 1, 1, 'Admin', 'Admin', 0),
(484, 'Change Login Name', 101, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-06 23:23:44', '2025-02-06 23:23:44', 1, 1, 'Admin', 'Admin', 0),
(485, 'Promote Employee', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 00:51:49', '2025-02-07 00:51:49', 1, 1, 'Admin', 'Admin', 0),
(486, 'Set Rejoin', 241, 'special', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 00:53:33', '2025-02-07 00:54:03', 1, 1, 'Admin', 'Admin', 0),
(487, 'Create work Shift', 276, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 01:56:17', '2025-02-07 01:56:17', 1, 1, 'Admin', 'Admin', 0),
(488, 'Update Workshift', 276, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 01:57:00', '2025-02-07 01:57:00', 1, 1, 'Admin', 'Admin', 0),
(489, 'Delete Workshift', 276, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 01:57:28', '2025-02-07 01:57:28', 1, 1, 'Admin', 'Admin', 0),
(490, 'Create Tax Allowance', 285, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:10:33', '2025-02-07 21:10:33', 1, 1, 'Admin', 'Admin', 0),
(491, 'Update Tax Allowance', 285, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:10:54', '2025-02-07 21:10:54', 1, 1, 'Admin', 'Admin', 0),
(492, 'Delete Tax Allowance', 285, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:11:21', '2025-02-07 21:11:21', 1, 1, 'Admin', 'Admin', 0),
(493, 'Create Education', 286, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:14:34', '2025-02-07 21:14:34', 1, 1, 'Admin', 'Admin', 0),
(494, 'Update Education', 286, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:14:54', '2025-02-07 21:14:54', 1, 1, 'Admin', 'Admin', 0),
(495, 'Delete Education', 286, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:15:14', '2025-02-07 21:15:14', 1, 1, 'Admin', 'Admin', 0),
(496, 'Create School', 287, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:17:49', '2025-02-07 21:17:49', 1, 1, 'Admin', 'Admin', 0),
(497, 'Create Experience', 288, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:20:24', '2025-02-07 21:20:24', 1, 1, 'Admin', 'Admin', 0),
(498, 'Update Experience', 288, 'update', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:20:43', '2025-02-07 21:20:43', 1, 1, 'Admin', 'Admin', 0),
(499, 'Delete Experience', 288, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:21:06', '2025-02-07 21:21:06', 1, 1, 'Admin', 'Admin', 0),
(500, 'Create Organization', 289, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:22:59', '2025-02-07 21:22:59', 1, 1, 'Admin', 'Admin', 0),
(501, 'Create Document', 290, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:24:13', '2025-02-07 21:24:13', 1, 1, 'Admin', 'Admin', 0),
(502, 'Delete Document', 290, 'delete', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:28:43', '2025-02-07 21:28:43', 1, 1, 'Admin', 'Admin', 0),
(503, 'Create Document Type', 291, 'create', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-07 21:30:10', '2025-02-07 21:30:10', 1, 1, 'Admin', 'Admin', 0),
(518, 'Attendance Report', 247, 'Report', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-17 22:13:06', '2025-02-17 22:13:06', 1, 1, 'Admin', 'Admin', 0),
(519, 'Payroll List', 247, 'Report', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 4, '2025-02-17 22:21:05', '2025-02-18 03:02:16', 1, 1, 'Admin', 'Admin', 0),
(520, 'Employee Benefits report', 247, 'Report', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-17 22:22:50', '2025-02-17 22:22:50', 1, 1, 'Admin', 'Admin', 0),
(521, 'Employee Account report', 247, 'Report', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-17 22:23:40', '2025-02-17 22:23:40', 1, 1, 'Admin', 'Admin', 0),
(522, 'Wallet account list', 247, 'Report', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-17 22:24:22', '2025-02-17 22:24:22', 1, 1, 'Admin', 'Admin', 0),
(523, 'Payslip print', 247, 'Report', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-17 22:25:09', '2025-02-17 22:25:09', 1, 1, 'Admin', 'Admin', 0),
(524, 'Employee Movement report', 247, 'Report', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-17 22:25:58', '2025-02-17 22:25:58', 1, 1, 'Admin', 'Admin', 0),
(525, 'Print Employee CV', 247, 'Report', 0x8ae496f4c88eb47721b5b202ebdbc546, 'can_do', 0, '2025-02-17 22:26:41', '2025-02-17 22:26:41', 1, 1, 'Admin', 'Admin', 0);

-- --------------------------------------------------------

--
-- Table structure for table `um_permission_actions`
--

CREATE TABLE `um_permission_actions` (
  `permission_id` int(11) DEFAULT NULL,
  `action_name` varchar(35) DEFAULT NULL,
  `display_order` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_permission_actions`
--

INSERT INTO `um_permission_actions` (`permission_id`, `action_name`, `display_order`) VALUES
(343, 'view', NULL),
(343, 'print', NULL),
(343, 'export', NULL),
(345, 'view', NULL),
(345, 'print', NULL),
(345, 'export_excel', NULL),
(345, 'export_pdf', NULL),
(345, 'export_csv', NULL),
(346, 'export_csv', NULL),
(346, 'export_pdf', NULL),
(346, 'export_excel', NULL),
(346, 'print', NULL),
(346, 'view', NULL),
(354, 'excel', NULL),
(354, 'print', NULL),
(354, 'view', NULL),
(355, 'view', NULL),
(355, 'print', NULL),
(355, 'export_excel', NULL),
(355, 'export_pdf', NULL),
(355, 'export_csv', NULL),
(356, 'view', NULL),
(356, 'print', NULL),
(356, 'export_excel', NULL),
(356, 'export_pdf', NULL),
(356, 'export_csv', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_plans`
--

CREATE TABLE `um_plans` (
  `id` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `created_by` varchar(50) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_plans`
--

INSERT INTO `um_plans` (`id`, `name`, `created_at`, `created_by`, `create_user`, `create_date`, `updated_at`, `update_date`, `update_uid`, `create_uid`, `branch_id`, `update_user`) VALUES
(1, 'Default Plan', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_plan_apps`
--

CREATE TABLE `um_plan_apps` (
  `plan_id` int(11) NOT NULL,
  `app_id` binary(16) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_plan_apps`
--

INSERT INTO `um_plan_apps` (`plan_id`, `app_id`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`) VALUES
(1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(1, 0xd4b7c8e9f065a3b214cdef9087ab6512, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_report_actions`
--

CREATE TABLE `um_report_actions` (
  `name` varchar(35) DEFAULT NULL,
  `display_order` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_report_actions`
--

INSERT INTO `um_report_actions` (`name`, `display_order`) VALUES
('view', 1),
('print', 2),
('excel', 3),
('pdf', 4);

-- --------------------------------------------------------

--
-- Table structure for table `um_roles`
--

CREATE TABLE `um_roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(35) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `user_class` varchar(25) DEFAULT NULL,
  `protected` tinyint(4) DEFAULT 0 COMMENT 'protected =1 to prevent user from delete this role because the role name must exist for some application fixed or hard-coded logic to work',
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT current_timestamp(),
  `subs_id` binary(16) NOT NULL,
  `group_id` int(11) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_roles`
--

INSERT INTO `um_roles` (`id`, `name`, `branch_id`, `create_user`, `create_date`, `user_class`, `protected`, `create_uid`, `update_uid`, `update_user`, `update_date`, `subs_id`, `group_id`, `created_at`, `updated_at`, `display_order`) VALUES
(1, 'System', NULL, NULL, NULL, 'admin', 0, NULL, 1, 'Admin', '2024-07-21 15:00:52', 0x1f70f792e749483492d8830538cc77e1, 1, NULL, '2024-12-19 11:22:01', 0),
(43, 'Normal Staff', NULL, 'Admin', NULL, 'admin', 0, 1, 1, 'Admin', '2024-08-04 03:25:15', 0x1f70f792e749483492d8830538cc77e1, 2, '2024-08-04 03:25:15', '2024-12-19 11:21:55', 0);

-- --------------------------------------------------------

--
-- Table structure for table `um_role_apps`
--

CREATE TABLE `um_role_apps` (
  `id` int(10) UNSIGNED NOT NULL,
  `app_id` binary(16) NOT NULL,
  `role_id` int(11) NOT NULL,
  `start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(100) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_role_apps`
--

INSERT INTO `um_role_apps` (`id`, `app_id`, `role_id`, `start_date`, `create_user`, `create_date`, `create_uid`, `update_uid`, `update_user`, `update_date`, `branch_id`, `created_at`, `updated_at`) VALUES
(25, 0xd4b7c8e9f065a3b214cdef9087ab6512, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(31, 0x4bbf0e6200354ddd9be04db71196d6cc, 1, '2025-02-08 06:32:57.000000', 'Admin', NULL, 1, 1, 'Admin', NULL, NULL, '2025-02-08 06:32:57', '2025-02-08 06:32:57'),
(33, 0x8ae496f4c88eb47721b5b202ebdbc546, 1, '2025-02-08 06:33:50.000000', 'Admin', NULL, 1, 1, 'Admin', NULL, NULL, '2025-02-08 06:33:50', '2025-02-08 06:33:50'),
(34, 0x8ae496f4c88eb47721b5b202ebdbc546, 43, '2025-02-11 05:46:41.000000', 'Admin', NULL, 1, 1, 'Admin', NULL, NULL, '2025-02-11 05:46:41', '2025-02-11 05:46:41');

-- --------------------------------------------------------

--
-- Table structure for table `um_role_groups`
--

CREATE TABLE `um_role_groups` (
  `id` int(11) NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `subs_id` binary(16) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_role_groups`
--

INSERT INTO `um_role_groups` (`id`, `name`, `subs_id`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`) VALUES
(1, 'General', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'Official', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Unofficial', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'Other', 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_role_modules`
--

CREATE TABLE `um_role_modules` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `module_id` int(11) NOT NULL,
  `start_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(100) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_role_modules`
--

INSERT INTO `um_role_modules` (`id`, `role_id`, `module_id`, `start_date`, `create_uid`, `create_user`, `create_date`, `update_uid`, `update_date`, `update_user`, `branch_id`, `created_at`, `updated_at`) VALUES
(217, 42, 236, '2024-07-13 04:53:28', 1, 'Owner Admin', '2024-07-13 04:53:28', 1, '2024-07-13 04:53:28', 'Owner Admin', NULL, NULL, NULL),
(218, 42, 235, '2024-07-13 04:53:31', 1, 'Owner Admin', '2024-07-13 04:53:31', 1, '2024-07-13 04:53:31', 'Owner Admin', NULL, NULL, NULL),
(220, 42, 233, '2024-07-13 09:46:07', 1, 'Owner Admin', '2024-07-13 09:46:07', 1, '2024-07-13 09:46:07', 'Owner Admin', NULL, NULL, NULL),
(221, 42, 205, '2024-07-13 16:24:11', 1, 'Owner Admin', '2024-07-13 16:24:11', 1, '2024-07-13 16:24:11', 'Owner Admin', NULL, NULL, NULL),
(222, 42, 201, '2024-07-13 16:24:12', 1, 'Owner Admin', '2024-07-13 16:24:12', 1, '2024-07-13 16:24:12', 'Owner Admin', NULL, NULL, NULL),
(223, 42, 202, '2024-07-13 16:24:13', 1, 'Owner Admin', '2024-07-13 16:24:13', 1, '2024-07-13 16:24:13', 'Owner Admin', NULL, NULL, NULL),
(224, 42, 203, '2024-07-13 16:24:17', 1, 'Owner Admin', '2024-07-13 16:24:17', 1, '2024-07-13 16:24:17', 'Owner Admin', NULL, NULL, NULL),
(225, 42, 232, '2024-07-14 08:00:03', 1, 'Owner Admin', '2024-07-14 08:00:03', 1, '2024-07-14 08:00:03', 'Owner Admin', NULL, NULL, NULL),
(226, 42, 209, '2024-07-14 08:52:19', 1, 'Owner Admin', '2024-07-14 08:52:19', 1, '2024-07-14 08:52:19', 'Owner Admin', NULL, NULL, NULL),
(229, 1, 354, '2024-12-22 11:52:34', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2024-12-22 11:52:34', '2024-12-22 11:52:34'),
(230, 1, 240, '2024-12-22 11:52:39', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2024-12-22 11:52:39', '2024-12-22 11:52:39'),
(233, 1, 242, '2024-12-23 07:40:42', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2024-12-23 07:40:42', '2024-12-23 07:40:42'),
(234, 1, 243, '2024-12-23 07:43:17', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2024-12-23 07:43:17', '2024-12-23 07:43:17'),
(235, 1, 244, '2024-12-23 07:43:18', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2024-12-23 07:43:18', '2024-12-23 07:43:18'),
(236, 1, 254, '2025-02-08 06:33:54', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:33:54', '2025-02-08 06:33:54'),
(237, 1, 260, '2025-02-08 06:33:55', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:33:55', '2025-02-08 06:33:55'),
(238, 1, 268, '2025-02-08 06:33:56', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:33:56', '2025-02-08 06:33:56'),
(239, 1, 241, '2025-02-08 06:33:59', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:33:59', '2025-02-08 06:33:59'),
(240, 1, 253, '2025-02-08 06:34:00', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:34:00', '2025-02-08 06:34:00'),
(241, 1, 252, '2025-02-08 06:34:01', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:34:01', '2025-02-08 06:34:01'),
(242, 1, 239, '2025-02-08 06:34:27', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:34:27', '2025-02-08 06:34:27'),
(243, 1, 247, '2025-02-08 06:34:28', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:34:28', '2025-02-08 06:34:28'),
(244, 1, 245, '2025-02-08 06:34:29', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-08 06:34:29', '2025-02-08 06:34:29'),
(245, 43, 254, '2025-02-11 05:47:31', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-11 05:47:31', '2025-02-11 05:47:31'),
(246, 43, 262, '2025-02-11 05:47:31', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-11 05:47:31', '2025-02-11 05:47:31'),
(247, 43, 354, '2025-02-11 05:47:43', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-11 05:47:43', '2025-02-11 05:47:43'),
(248, 43, 270, '2025-02-11 05:47:52', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-11 05:47:52', '2025-02-11 05:47:52'),
(249, 43, 264, '2025-02-11 08:00:54', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-11 08:00:54', '2025-02-11 08:00:54'),
(250, 43, 258, '2025-02-12 17:04:40', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-12 17:04:40', '2025-02-12 17:04:40'),
(251, 43, 259, '2025-02-12 17:04:41', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-12 17:04:41', '2025-02-12 17:04:41'),
(252, 43, 260, '2025-02-12 17:04:44', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-12 17:04:44', '2025-02-12 17:04:44'),
(253, 43, 239, '2025-02-12 17:04:55', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-12 17:04:55', '2025-02-12 17:04:55'),
(254, 43, 247, '2025-02-19 04:31:36', 1, 'Admin', NULL, 1, NULL, 'Admin', NULL, '2025-02-19 04:31:36', '2025-02-19 04:31:36');

-- --------------------------------------------------------

--
-- Table structure for table `um_role_permissions`
--

CREATE TABLE `um_role_permissions` (
  `id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `start_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `action_name` varchar(35) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_role_permissions`
--

INSERT INTO `um_role_permissions` (`id`, `permission_id`, `role_id`, `branch_id`, `start_date`, `create_uid`, `create_user`, `update_date`, `create_date`, `update_uid`, `update_user`, `created_at`, `updated_at`, `action_name`) VALUES
(1, 100, 1, 1, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(2, 101, 1, 2, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(3, 102, 1, 2, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(4, 103, 1, 2, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(243, 110, 1, 1, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(244, 109, 1, 1, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(245, 106, 1, 1, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(247, 100, 22, 1, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(248, 110, 36, 1, '2023-11-24 08:23:17', NULL, NULL, '2023-11-24 08:24:05', '2023-11-24 08:24:05', NULL, NULL, NULL, NULL, 'primary'),
(256, 303, 42, NULL, '2024-07-13 07:30:50', 1, 'Owner Admin', '2024-07-13 07:30:50', '2024-07-13 07:30:50', 1, 'Owner Admin', NULL, NULL, 'primary'),
(257, 305, 42, NULL, '2024-07-13 09:51:24', 1231, 'Chan Na Rith', '2024-07-13 09:51:24', '2024-07-13 09:51:24', 1231, 'Chan Na Rith', NULL, NULL, 'primary'),
(262, 311, 42, NULL, '2024-07-13 10:54:38', 1, 'Owner Admin', '2024-07-13 10:54:38', '2024-07-13 10:54:38', 1, 'Owner Admin', NULL, NULL, 'primary'),
(263, 274, 42, NULL, '2024-07-13 16:24:11', 1, 'Owner Admin', '2024-07-13 16:24:11', '2024-07-13 16:24:11', 1, 'Owner Admin', NULL, NULL, 'primary'),
(264, 221, 42, NULL, '2024-07-13 16:24:12', 1, 'Owner Admin', '2024-07-13 16:24:12', '2024-07-13 16:24:12', 1, 'Owner Admin', NULL, NULL, 'primary'),
(265, 227, 42, NULL, '2024-07-13 16:24:13', 1, 'Owner Admin', '2024-07-13 16:24:13', '2024-07-13 16:24:13', 1, 'Owner Admin', NULL, NULL, 'primary'),
(266, 233, 42, NULL, '2024-07-13 16:24:17', 1, 'Owner Admin', '2024-07-13 16:24:17', '2024-07-13 16:24:17', 1, 'Owner Admin', NULL, NULL, 'primary'),
(267, 302, 42, NULL, '2024-07-14 08:00:03', 1, 'Owner Admin', '2024-07-14 08:00:03', '2024-07-14 08:00:03', 1, 'Owner Admin', NULL, NULL, 'primary'),
(268, 262, 42, NULL, '2024-07-14 08:52:19', 1, 'Owner Admin', '2024-07-14 08:52:19', '2024-07-14 08:52:19', 1, 'Owner Admin', NULL, NULL, 'primary'),
(269, 259, 42, NULL, '2024-07-14 08:52:20', 1, 'Owner Admin', '2024-07-14 08:52:20', '2024-07-14 08:52:20', 1, 'Owner Admin', NULL, NULL, 'primary'),
(270, 258, 42, NULL, '2024-07-14 08:52:20', 1, 'Owner Admin', '2024-07-14 08:52:20', '2024-07-14 08:52:20', 1, 'Owner Admin', NULL, NULL, 'primary'),
(271, 341, 1, NULL, '2024-12-22 12:19:22', 1, 'Admin', '2024-12-22 12:19:22', '2024-12-22 12:19:22', 1, 'Admin', '2024-12-22 12:19:22', '2024-12-22 12:19:22', 'primary'),
(273, 343, 1, NULL, '2024-12-22 12:22:54', 1, 'Admin', '2024-12-22 12:22:54', '2024-12-22 12:22:54', 1, 'Admin', '2024-12-22 12:22:54', '2024-12-22 12:22:54', 'primary'),
(274, 343, 1, NULL, '2024-12-22 12:22:56', 1, 'Admin', '2024-12-22 12:22:56', '2024-12-22 12:22:56', 1, 'Admin', '2024-12-22 12:22:56', '2024-12-22 12:22:56', 'excel'),
(275, 340, 1, NULL, '2024-12-22 16:04:07', 1, 'Admin', '2024-12-22 16:04:07', '2024-12-22 16:04:07', 1, 'Admin', '2024-12-22 16:04:07', '2024-12-22 16:04:07', 'primary'),
(277, 206, 1, NULL, '2024-12-23 07:43:18', 1, 'Admin', '2024-12-23 07:43:18', '2024-12-23 07:43:18', 1, 'Admin', '2024-12-23 07:43:18', '2024-12-23 07:43:18', 'primary'),
(278, 207, 1, NULL, '2024-12-23 07:43:19', 1, 'Admin', '2024-12-23 07:43:19', '2024-12-23 07:43:19', 1, 'Admin', '2024-12-23 07:43:19', '2024-12-23 07:43:19', 'primary'),
(279, 201, 43, NULL, '2025-02-12 17:04:55', 1, 'Admin', '2025-02-12 17:04:55', '2025-02-12 17:04:55', 1, 'Admin', '2025-02-12 17:04:55', '2025-02-12 17:04:55', 'primary'),
(280, 203, 43, NULL, '2025-02-12 17:04:56', 1, 'Admin', '2025-02-12 17:04:56', '2025-02-12 17:04:56', 1, 'Admin', '2025-02-12 17:04:56', '2025-02-12 17:04:56', 'primary'),
(281, 518, 43, NULL, '2025-02-19 04:31:36', 1, 'Admin', '2025-02-19 04:31:36', '2025-02-19 04:31:36', 1, 'Admin', '2025-02-19 04:31:36', '2025-02-19 04:31:36', 'primary'),
(282, 522, 43, NULL, '2025-02-19 04:31:38', 1, 'Admin', '2025-02-19 04:31:38', '2025-02-19 04:31:38', 1, 'Admin', '2025-02-19 04:31:38', '2025-02-19 04:31:38', 'primary'),
(283, 522, 43, NULL, '2025-02-19 04:31:41', 1, 'Admin', '2025-02-19 04:31:41', '2025-02-19 04:31:41', 1, 'Admin', '2025-02-19 04:31:41', '2025-02-19 04:31:41', 'print'),
(284, 520, 43, NULL, '2025-02-19 04:31:41', 1, 'Admin', '2025-02-19 04:31:41', '2025-02-19 04:31:41', 1, 'Admin', '2025-02-19 04:31:41', '2025-02-19 04:31:41', 'print'),
(285, 518, 43, NULL, '2025-02-19 04:31:42', 1, 'Admin', '2025-02-19 04:31:42', '2025-02-19 04:31:42', 1, 'Admin', '2025-02-19 04:31:42', '2025-02-19 04:31:42', 'print'),
(286, 520, 43, NULL, '2025-02-19 04:39:54', 1, 'Admin', '2025-02-19 04:39:54', '2025-02-19 04:39:54', 1, 'Admin', '2025-02-19 04:39:54', '2025-02-19 04:39:54', 'primary'),
(287, 523, 43, NULL, '2025-02-19 04:39:56', 1, 'Admin', '2025-02-19 04:39:56', '2025-02-19 04:39:56', 1, 'Admin', '2025-02-19 04:39:56', '2025-02-19 04:39:56', 'primary'),
(288, 519, 43, NULL, '2025-02-19 04:39:57', 1, 'Admin', '2025-02-19 04:39:57', '2025-02-19 04:39:57', 1, 'Admin', '2025-02-19 04:39:57', '2025-02-19 04:39:57', 'primary'),
(289, 524, 43, NULL, '2025-02-19 04:39:58', 1, 'Admin', '2025-02-19 04:39:58', '2025-02-19 04:39:58', 1, 'Admin', '2025-02-19 04:39:58', '2025-02-19 04:39:58', 'primary'),
(290, 518, 1, NULL, '2025-02-21 06:24:45', 1, 'Admin', '2025-02-21 06:24:45', '2025-02-21 06:24:45', 1, 'Admin', '2025-02-21 06:24:45', '2025-02-21 06:24:45', 'primary'),
(291, 524, 1, NULL, '2025-02-21 06:24:46', 1, 'Admin', '2025-02-21 06:24:46', '2025-02-21 06:24:46', 1, 'Admin', '2025-02-21 06:24:46', '2025-02-21 06:24:46', 'primary'),
(292, 521, 1, NULL, '2025-02-21 06:24:47', 1, 'Admin', '2025-02-21 06:24:47', '2025-02-21 06:24:47', 1, 'Admin', '2025-02-21 06:24:47', '2025-02-21 06:24:47', 'primary');

-- --------------------------------------------------------

--
-- Table structure for table `um_sessions`
--

CREATE TABLE `um_sessions` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `login_name` varchar(35) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `last_active_time` timestamp NULL DEFAULT NULL,
  `session_id` varchar(150) DEFAULT NULL,
  `csrf_code` varchar(150) DEFAULT NULL,
  `access_token` varchar(800) DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL COMMENT 'status ={online,offline}',
  `lang` varchar(50) DEFAULT 'en',
  `app_id` binary(16) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_sessions`
--

INSERT INTO `um_sessions` (`id`, `branch_id`, `login_name`, `user_id`, `start_time`, `last_active_time`, `session_id`, `csrf_code`, `access_token`, `status`, `lang`, `app_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`) VALUES
(26747, NULL, 'admin', 1, '2025-04-02 10:01:58', '2025-04-02 10:01:58', 'IdHhyZyuMvacYHsmKVTUIkIkNEa64Wg7kmd0GN', 'XDPcXIYLwM2acMEaHLdIoHMlIYrjnTX91vRGFh', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODgxMTgsIm5iZiI6MTc0MzU4ODExOCwiZXhwIjoxNzQzNTk4OTE4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.oJqv2pzNJGKqVbwt--QUjlTI4bttRZtL4wPu_PUj5wk', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26748, NULL, 'admin', 1, '2025-04-02 10:03:17', '2025-04-02 10:03:17', 'avQXxOw8h3lkaqYMSjYi1gC62rE9DQkDBMG97e', 'MYNoAM49MKgctJ2GWt57AHdXiaPg939gsQC3Wv', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODgxOTcsIm5iZiI6MTc0MzU4ODE5NywiZXhwIjoxNzQzNTk4OTk3LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.9XfNlVcU5yge_1-P9ZKcsLlXHsoYJDA2LfsTzDb3PuM', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26749, NULL, 'admin', 1, '2025-04-02 10:05:15', '2025-04-02 10:05:15', 'IwhfG43PDPKs947fqbXAKt4K238toLv5rw99A7', 'CiH672P5z3QHSCuI49iD84vW7pbV1X933ej84H', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODgzMTUsIm5iZiI6MTc0MzU4ODMxNSwiZXhwIjoxNzQzNTk5MTE1LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.NmdPako5a-CNAAoaHZ3xzV3gMHC8LK-K5VIRg1Ndu-o', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26750, NULL, 'admin', 1, '2025-04-02 10:06:16', '2025-04-02 10:06:16', 's2vui3421X6skCJ75Fq7q0G2G9KQPvVHRe7xnr', 'u9aP061F58i25Li3mSCwcMA4r8k83I6C7veezl', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODgzNzYsIm5iZiI6MTc0MzU4ODM3NiwiZXhwIjoxNzQzNTk5MTc2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.E5lxBG_MlKsrjQok-A3hnZRdBxT19A6yDgL5WK8tVnw', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26751, NULL, 'admin', 1, '2025-04-02 10:23:45', '2025-04-02 10:23:45', 'lLF7Kq6HkSR9c4LrOsZ2kibxZDb21LR1C4fykG', 'TvELzCzsgNtP1rGxCop2lkzMMJ6dY34l8IxIcG', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODk0MjUsIm5iZiI6MTc0MzU4OTQyNSwiZXhwIjoxNzQzNjAwMjI1LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.OhVKJY7Uxq-t_cm18LOEZVqC8BXkjhrlVxKJbNqcDrI', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26752, NULL, 'admin', 1, '2025-04-02 10:30:36', '2025-04-02 10:30:36', '7d7xsTYEh1e32tSwsF091HWk7n9GRP5DLhCk6h', 'yBBHqy2J0A0dxn61iD7FSa5yh2HBWDg91n945A', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODk4MzYsIm5iZiI6MTc0MzU4OTgzNiwiZXhwIjoxNzQzNjAwNjM2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.XQTDUJF0iANbzswZkNXsbJimVKiwrZni6QfJG6iNYXg', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26753, NULL, 'admin', 1, '2025-04-02 10:32:38', '2025-04-02 10:32:38', 'E1FLu8nDCE48f25Xl1bR6UG5S6ieq2H2Rkeikj', 'Nx528VB4uL098jMxuf2Sju21d8H22br3G99tKe', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1ODk5NTgsIm5iZiI6MTc0MzU4OTk1OCwiZXhwIjoxNzQzNjAwNzU4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.1wGoSM-YaxJYed6CHW73d441lpVrH6UmvV6U2MTD8js', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26754, NULL, 'admin', 1, '2025-04-02 10:34:16', '2025-04-02 10:34:16', 'NQyXjZ0MZAQTbXRnSwd8KW3i61ClHwgnrOYkqr', '7dDz63rbLWvP0pkNPn35I0N3532lIGPdy68Il6', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDM1OTAwNTYsIm5iZiI6MTc0MzU5MDA1NiwiZXhwIjoxNzQzNjAwODU2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.zu2QcbAUPVh-7_hF4y_ZzSdKpYjNLXtDoBMoG1INRuw', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26755, NULL, 'admin', 1, '2025-05-13 03:57:59', '2025-05-13 03:57:59', 'lEpDlV5W7u2w5Ow7hp5nuhaGp5FN3xjmJOksY1', 'Qj6gTqe2wCbohS64q6mj0GHe859aFXd15X2v1p', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDcxMDg2NzksIm5iZiI6MTc0NzEwODY3OSwiZXhwIjoxNzQ3MTE5NDc5LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0._RWwyP0gfNmbdd7rPB9bnltCHBkLsY_0iDNZ-wzV0J8', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26756, NULL, 'admin', 1, '2025-05-13 04:52:27', '2025-05-13 04:52:27', 'oC4qrPOxs5bhmRQ5OYA8qU9s2oyezy9ARwkgs8', 'uX38893OlL39986D8xGV122FvydHeXpz7t6mck', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDcxMTE5NDcsIm5iZiI6MTc0NzExMTk0NywiZXhwIjoxNzQ3MTIyNzQ3LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.GJCxAibIVnUPlJn3w_wuHQACnTPOu0vsc3udr7nBJQk', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26757, NULL, 'admin', 1, '2025-05-13 05:03:41', '2025-05-13 05:03:41', 'm66FXZdUkLvCLHYWQdd9VIlEtPsId5gbTgK64B', 'v9KV3V55ySmYa6L5lQ1x4a7tHuQ60H2fr80z66', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDcxMTI2MjEsIm5iZiI6MTc0NzExMjYyMSwiZXhwIjoxNzQ3MTIzNDIxLCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.EaLABPCi9LR5Ncu9z0LJYMP94ndcXgGbxyiBH8eC7g8', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26758, NULL, 'admin', 1, '2025-05-13 05:07:38', '2025-05-13 05:07:38', 'pnq8bZ96V2eGoDIR69LurH1zSDcccQKYsddM3f', 'W2Fc58pKZ3g0Vw7C30t6rFh8Fx98pH4AfhfUFR', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDcxMTI4NTgsIm5iZiI6MTc0NzExMjg1OCwiZXhwIjoxNzQ3MTIzNjU4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.7g2z__aQd8yz6annTsITkCsk81GA8VGNK8xFeRSHbq4', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26759, NULL, 'admin', 1, '2025-05-20 03:40:49', '2025-05-20 03:40:49', 'QTzrY2foxrelv9zWueP2Qw58AeSU428usaT7r3', 'B7VS3uXX40oy2mRwxM5jc7DpDUxO641suMpbeH', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDc3MTI0NDksIm5iZiI6MTc0NzcxMjQ0OSwiZXhwIjoxNzQ3NzIzMjQ5LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.UaBCObYKdbE-nXDmt408ZYQzpud7vWwmNJ6SYxmtvtA', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26760, NULL, 'admin', 1, '2025-06-03 01:31:06', '2025-06-03 01:31:06', 'yjnnz71fOJm8zZWbm3zHGRrSyjWuPZTyQeB7tC', 'qcw5mNGxzIl4QQynR00DJhXrkM1Oo72t9c9jpq', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MTQyNjYsIm5iZiI6MTc0ODkxNDI2NiwiZXhwIjoxNzQ4OTI1MDY2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.ZftToW6Z_m1vDS_gnkVnhpwJ9g9r42Sh6HbJUTv5kv4', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26761, NULL, 'admin', 1, '2025-06-03 01:47:28', '2025-06-03 01:47:28', '76gKk1UtP9niXSycETI2vnDsmhr5KYLYd171yp', 'F431LwJ2FX91elUUJ8V860aF5ffDJ6zlW1nNEN', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MTUyNDgsIm5iZiI6MTc0ODkxNTI0OCwiZXhwIjoxNzQ4OTI2MDQ4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.AZCqA9m7PSKx1d1InynJ6iRgf3QVl-zS7FUMfYvPUk4', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26762, NULL, 'admin', 1, '2025-06-03 02:25:30', '2025-06-03 02:25:30', 'xYc1Vj1NN1xVOcSZOYO027Uf1O2bl3n04zq2a4', 'LXAPI5MkxmGYLfJ1MiI7GSV5A9VzKEfsN24ECj', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MTc1MzAsIm5iZiI6MTc0ODkxNzUzMCwiZXhwIjoxNzQ4OTI4MzMwLCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.X1FB0Gm5SlqNuhDNRzqy-eiaqZ1jxMYUF3ZEivsEtAM', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26763, NULL, 'admin', 1, '2025-06-03 02:28:38', '2025-06-03 02:28:38', 'XJU1P11tVem93QY7G1RM4LjfXz93DWT5U6U11o', '85XeyJ81YB68zXhUueur46A7RGpD6aUSbu79by', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MTc3MTgsIm5iZiI6MTc0ODkxNzcxOCwiZXhwIjoxNzQ4OTI4NTE4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.36EAAXU9sA-kuYq6aNljtjxbiIrRy4SekoBo1HXFVr0', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26764, NULL, 'admin', 1, '2025-06-03 03:16:38', '2025-06-03 03:16:38', 'yEtCJPrxu5v1093U86yu4YQ2To0RZPAx6ttla9', '4g7P2278hYVOFghPPcxBY8z9b7F3npmFbjVR1o', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MjA1OTgsIm5iZiI6MTc0ODkyMDU5OCwiZXhwIjoxNzQ4OTMxMzk4LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.wU_1pomt8FEtMh7Zv-J8pklUKwr-e7gB4LIiYbVzAO0', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26765, NULL, 'admin', 1, '2025-06-03 03:24:30', '2025-06-03 03:24:30', '5t9vAzIwxXlO1132LnIYtk6A2srlaL97o3xdui', 'Ai1W9RT77li3de1KzoxdzuA3p1z86Z5LV3p7T1', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MjEwNzAsIm5iZiI6MTc0ODkyMTA3MCwiZXhwIjoxNzQ4OTMxODcwLCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.FnTrWJZX0hWLBIO-7OmZ8PkBFCIkgVqCTcq1J0Xji4o', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL),
(26766, NULL, 'admin', 1, '2025-06-03 03:26:26', '2025-06-03 03:26:26', 'yK3RpMvy63g9pC2vokzM7fqXSVmyW2En544u9v', 'Uyzm3RQMs1105EXPJI9pq9tHsiNN1P1dbeSSAy', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpaXMiOiIiLCJhdWQiOiIiLCJpYXQiOjE3NDg5MjExODYsIm5iZiI6MTc0ODkyMTE4NiwiZXhwIjoxNzQ4OTMxOTg2LCJzdWJzX2lkIjoiMUY3MEY3OTJFNzQ5NDgzNDkyRDg4MzA1MzhDQzc3RTEiLCJzdWJzY3JpYmVyX2lkIjoiMzdFNzM5NDE1NkU3NENBODhFMEI5NDg1NEQwRDQ4Q0UiLCJsYW5nIjoiZW4iLCJpZCI6MSwidXNlcl9jbGFzcyI6IkFkbWluIiwib2ZmaWNpYWxfaWQiOm51bGwsIm9mZmljaWFsX2NvZGUiOm51bGwsImZ1bGxfbmFtZSI6IkFkbWluIiwibG9naW5fbmFtZSI6ImFkbWluIiwiYnJhbmNoX2lkIjpudWxsLCJzdGF0dXMiOiJBY3RpdmUiLCJpc19sb2NrZWQiOjAsImVtYWlsIjpudWxsLCJwaG9uZV9udW1iZXIiOm51bGwsIm90cF9jb2RlIjpudWxsLCJkZWZhdWx0X2FwcF9pZCI6bnVsbH0.oXxNaGx61z9NJGEr7lOKat9E5Od1cXdvoCZIHLdMmYU', NULL, 'en', 0x00000000000000000000000000000000, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_subscriptions`
--

CREATE TABLE `um_subscriptions` (
  `description` varchar(250) DEFAULT NULL,
  `start_date` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `plan_id` int(11) NOT NULL,
  `status_code` varchar(15) NOT NULL COMMENT 'status = Active|expired|terminiated',
  `end_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `will_expire` tinyint(4) DEFAULT 1,
  `customer_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_subscriptions`
--

INSERT INTO `um_subscriptions` (`description`, `start_date`, `plan_id`, `status_code`, `end_date`, `will_expire`, `customer_id`, `id`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`) VALUES
('default subscription', '2025-02-11 01:32:35.773307', 1, 'Active', '2025-02-11 01:32:35.773307', 1, 0x37e7394156e74ca88e0b94854d0d48ce, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_subs_apps`
--

CREATE TABLE `um_subs_apps` (
  `id` int(11) NOT NULL,
  `subs_id` binary(16) NOT NULL,
  `app_id` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `create_user` varchar(100) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `branch_id` int(11) DEFAULT NULL COMMENT 'if btanch_id > 0, it is Head Quarter branch or main branch. If no branch_id, it means the app does not need to have company ID',
  `max_user_count` int(11) DEFAULT 0 COMMENT '0= unlimited'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_subs_apps`
--

INSERT INTO `um_subs_apps` (`id`, `subs_id`, `app_id`, `create_user`, `create_uid`, `create_date`, `created_at`, `update_uid`, `update_user`, `update_date`, `updated_at`, `branch_id`, `max_user_count`) VALUES
(32, 0x1f70f792e749483492d8830538cc77e1, 0x3a82ba60256c4df5b673d66ef2178934, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(33, 0x1f70f792e749483492d8830538cc77e1, 0x4bbf0e6200354ddd9be04db71196d6cc, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(34, 0x1f70f792e749483492d8830538cc77e1, 0x8ae496f4c88eb47721b5b202ebdbc546, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `um_subs_renewals`
--

CREATE TABLE `um_subs_renewals` (
  `id` int(11) NOT NULL,
  `subs_id` binary(16) NOT NULL,
  `start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `end_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `will_expire` tinyint(4) NOT NULL DEFAULT 1,
  `amount` decimal(10,2) NOT NULL,
  `currency_code` varchar(10) NOT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `invoice_id` int(11) NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `um_subs_upgrades`
--

CREATE TABLE `um_subs_upgrades` (
  `id` int(11) NOT NULL,
  `subs_id` binary(16) NOT NULL,
  `from_plan_id` int(11) NOT NULL,
  `to_plan_id` int(11) NOT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `invoice_id` int(11) DEFAULT 0,
  `status_code` varchar(25) NOT NULL DEFAULT 'Pending' COMMENT 'Penging | Active',
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `um_temp_stores`
--

CREATE TABLE `um_temp_stores` (
  `cnt` int(11) DEFAULT 0,
  `last_count` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_temp_stores`
--

INSERT INTO `um_temp_stores` (`cnt`, `last_count`, `branch_id`, `create_user`, `created_at`, `create_uid`, `updated_at`, `update_user`, `update_uid`) VALUES
(50000, '2024-02-20 17:00:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_users`
--

CREATE TABLE `um_users` (
  `id` int(11) NOT NULL,
  `login_name` varchar(50) NOT NULL,
  `phone_number` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `hpwd` varchar(150) DEFAULT NULL,
  `last_login_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `branch_id` int(11) DEFAULT NULL,
  `previlege_type` varchar(20) NOT NULL DEFAULT 'standard' COMMENT 'previlege_type ={standard,admin}',
  `is_locked` tinyint(4) NOT NULL DEFAULT 0,
  `status` varchar(15) NOT NULL DEFAULT 'active' COMMENT 'status ={active,inactive}',
  `full_name` varchar(50) NOT NULL,
  `official_id` int(11) DEFAULT NULL COMMENT 'official_id is the ID value that is used to link to more meaningful details table such as Employees, Students,Parents,Viewers, Customers etc. ',
  `user_class` varchar(25) NOT NULL COMMENT 'user_class { whatever classification that fits each application context }. Example. user_class = {staff,student,parent,customer,...} ',
  `create_user` varchar(35) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `official_code` varchar(35) DEFAULT NULL,
  `work_location_id` int(11) DEFAULT NULL,
  `otp_code` varchar(15) DEFAULT NULL,
  `lang` varchar(15) DEFAULT 'en',
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `photo_file_name` varchar(150) DEFAULT NULL,
  `deleted` int(11) DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `is_master_account` int(11) DEFAULT 0,
  `subs_id` binary(16) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_users`
--

INSERT INTO `um_users` (`id`, `login_name`, `phone_number`, `email`, `hpwd`, `last_login_date`, `branch_id`, `previlege_type`, `is_locked`, `status`, `full_name`, `official_id`, `user_class`, `create_user`, `create_uid`, `create_date`, `official_code`, `work_location_id`, `otp_code`, `lang`, `update_uid`, `update_user`, `update_date`, `updated_at`, `photo_file_name`, `deleted`, `deleted_at`, `is_master_account`, `subs_id`, `created_at`) VALUES
(1, 'admin', NULL, NULL, '$2y$10$nrr/WsHVK4o/Zl4qCr1ucuOn4jRoynaq2q3EEmQMIHgLMZX5pN0Vy', '2025-06-03 03:26:26.000000', NULL, 'standard', 0, 'Active', 'Admin', NULL, 'Admin', NULL, NULL, NULL, NULL, NULL, NULL, 'en', NULL, NULL, '2024-07-21 15:00:52', '2024-07-21 15:00:52', NULL, 0, NULL, 1, 0x1f70f792e749483492d8830538cc77e1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_user_apps`
--

CREATE TABLE `um_user_apps` (
  `user_id` int(11) NOT NULL,
  `is_super_admin` tinyint(4) NOT NULL DEFAULT 0,
  `role_id` int(11) DEFAULT NULL,
  `role_start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `superadmin_start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `create_user` varchar(255) DEFAULT NULL,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `id` int(11) NOT NULL,
  `is_default` tinyint(4) DEFAULT 0,
  `app_id` binary(16) NOT NULL,
  `subs_id` binary(16) NOT NULL,
  `branch_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_user_apps`
--

INSERT INTO `um_user_apps` (`user_id`, `is_super_admin`, `role_id`, `role_start_date`, `superadmin_start_date`, `create_uid`, `update_uid`, `update_user`, `create_user`, `created_at`, `updated_at`, `id`, `is_default`, `app_id`, `subs_id`, `branch_id`) VALUES
(1231, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, 1, 0xb2c3d4e5f6071829a0b1c2d3e4f506a1, 0x00000000000000000000000000000000, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_user_branches`
--

CREATE TABLE `um_user_branches` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `is_branch_admin` tinyint(4) DEFAULT 0,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_user` varchar(50) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `is_default` int(11) NOT NULL DEFAULT 0,
  `subs_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_user_branches`
--

INSERT INTO `um_user_branches` (`id`, `branch_id`, `user_id`, `is_branch_admin`, `created_at`, `create_date`, `updated_at`, `update_date`, `update_user`, `create_user`, `create_uid`, `update_uid`, `is_default`, `subs_id`) VALUES
(3, 1, 1231, 0, '2024-07-12 08:55:57.625668', '2024-07-12 08:55:57.625668', '2024-07-12 08:55:57.625668', NULL, NULL, NULL, NULL, NULL, 1, NULL),
(4, 1, 1233, 0, NULL, '2024-07-12 09:33:06.000000', NULL, '2024-07-12 09:33:06.000000', 'Owner Admin', 'Owner Admin', 1, 1, 1, NULL),
(7, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL),
(8, 1, 1, 0, '2024-08-07 15:13:40.485352', '2024-08-07 15:13:40.485352', '2024-08-07 15:13:40.000000', '2024-08-07 15:13:40.485352', 'Admin', 'Admin', 1, 1, 0, NULL),
(9, 2, 1, 0, '2024-08-04 03:14:42.000000', NULL, '2024-08-04 03:14:42.000000', NULL, 'Admin', 'Admin', 1, 1, 1, NULL),
(10, 2, 1, 0, '2024-08-12 04:12:27.055271', '2024-08-12 04:12:27.055271', '2024-08-12 04:12:27.000000', '2024-08-12 04:12:27.055271', 'Admin', 'Admin', 1, 1, 0, NULL),
(11, 1, 1, 0, '2024-08-12 04:20:44.000000', NULL, '2024-08-12 04:20:44.000000', NULL, 'Admin', 'Admin', 1, 1, 1, NULL),
(12, 1, 1, 0, '2024-08-12 04:23:31.000000', NULL, '2024-08-12 04:23:31.000000', NULL, 'Admin', 'Admin', 1, 1, 1, NULL),
(13, 1, 1234, 0, '2025-02-11 05:35:09.000000', NULL, '2025-02-11 05:35:09.000000', NULL, 'Admin', 'Admin', 1, 1, 1, NULL),
(14, 1, 1234, 0, '2025-02-11 05:35:09.000000', NULL, '2025-02-11 05:35:09.000000', NULL, 'Admin', 'Admin', 1, 1, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_user_modules`
--

CREATE TABLE `um_user_modules` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `module_id` int(11) NOT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `role_id` int(11) DEFAULT NULL,
  `access_type` varchar(15) DEFAULT NULL COMMENT 'access_type = "role | user". If access_type = "role" means user can access the module or permission or app because he or she in particular role',
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_user_modules`
--

INSERT INTO `um_user_modules` (`id`, `user_id`, `module_id`, `update_date`, `update_user`, `update_uid`, `create_date`, `create_uid`, `create_user`, `start_date`, `role_id`, `access_type`, `branch_id`, `created_at`, `updated_at`) VALUES
(109, 188, 102, '2023-11-24 15:48:53.000000', 'Admin', 1, '2023-11-24 15:48:53.000000', 1, 'Admin', '2023-11-24 15:48:53.000000', NULL, NULL, NULL, NULL, NULL),
(110, 188, 103, '2023-11-24 15:48:55.000000', 'Admin', 1, '2023-11-24 15:48:55.000000', 1, 'Admin', '2023-11-24 15:48:55.000000', NULL, NULL, NULL, NULL, NULL),
(111, 188, 201, '2023-11-24 15:48:59.000000', 'Admin', 1, '2023-11-24 15:48:59.000000', 1, 'Admin', '2023-11-24 15:48:59.000000', NULL, NULL, NULL, NULL, NULL),
(112, 188, 202, '2023-11-24 15:49:00.000000', 'Admin', 1, '2023-11-24 15:49:00.000000', 1, 'Admin', '2023-11-24 15:49:00.000000', NULL, NULL, NULL, NULL, NULL),
(113, 188, 104, '2023-11-24 15:49:28.000000', 'Admin', 1, '2023-11-24 15:49:28.000000', 1, 'Admin', '2023-11-24 15:49:28.000000', NULL, NULL, NULL, NULL, NULL),
(114, 182, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(116, 205, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(118, 180, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(119, 193, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(120, 164, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(121, 217, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(122, 263, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(123, 189, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(124, 216, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(125, 327, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(126, 330, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(127, 189, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(128, 216, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(129, 327, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(130, 330, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(131, 188, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(132, 189, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(133, 216, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(134, 327, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(135, 330, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(136, 188, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(137, 189, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(138, 216, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(139, 327, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(140, 330, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(142, 189, 205, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(143, 216, 205, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(144, 327, 205, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(147, 189, 206, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(148, 216, 206, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(149, 327, 206, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(151, 188, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(152, 189, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(153, 216, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(154, 327, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(156, 180, 106, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(157, 193, 106, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(158, 164, 106, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(159, 217, 106, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(160, 263, 106, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(161, 180, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(162, 193, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(163, 164, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(164, 217, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(165, 263, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(166, 180, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(167, 193, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(168, 164, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(169, 217, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(170, 263, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(171, 180, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(172, 193, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(173, 164, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(174, 217, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(175, 263, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(176, 180, 212, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(177, 193, 212, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(178, 164, 212, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(179, 217, 212, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(180, 263, 212, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(181, 180, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(182, 193, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(183, 164, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(184, 217, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(185, 263, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(186, 180, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(187, 193, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(188, 164, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(189, 217, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(190, 263, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(191, 180, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(192, 193, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(193, 164, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(194, 217, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(195, 263, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(196, 180, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(197, 193, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(198, 164, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(199, 217, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(200, 263, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(201, 180, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(202, 193, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(203, 164, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(204, 217, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(205, 263, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(206, 180, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(207, 193, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(208, 164, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(209, 217, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(210, 263, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(211, 180, 218, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(212, 193, 218, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(213, 164, 218, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(214, 217, 218, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(215, 263, 218, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(216, 180, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(217, 193, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(218, 164, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(219, 217, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(221, 180, 215, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(222, 193, 215, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(223, 164, 215, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(224, 217, 215, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(225, 263, 215, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(226, 180, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(227, 193, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(228, 164, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(229, 217, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(230, 263, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(231, 180, 217, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(232, 193, 217, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(233, 164, 217, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(234, 217, 217, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(235, 263, 217, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(236, 180, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(237, 193, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(238, 164, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(239, 217, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(240, 263, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(241, 188, 215, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(243, 216, 215, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(246, 190, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(247, 191, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(248, 190, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(251, 191, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(252, 190, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(253, 191, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(254, 190, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(255, 191, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(256, 190, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(257, 191, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(258, 187, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(259, 194, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(260, 187, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(261, 194, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(262, 187, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(263, 194, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(264, 187, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(265, 194, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(266, 187, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(267, 194, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(268, 187, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(269, 194, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(270, 2, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(271, 16, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(272, 17, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(273, 20, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(274, 27, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(275, 32, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(276, 34, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(277, 51, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(278, 52, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(279, 55, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(280, 57, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(281, 64, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(282, 65, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(283, 66, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(284, 68, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(285, 70, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(286, 72, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(287, 74, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(288, 78, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(289, 82, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(290, 90, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(291, 91, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(292, 92, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(293, 93, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(294, 94, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(295, 95, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(296, 96, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(297, 97, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(298, 109, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(299, 110, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(300, 111, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(301, 112, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(302, 113, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(303, 114, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(304, 115, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(305, 116, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(306, 117, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(307, 118, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(308, 119, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(309, 120, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(310, 121, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(311, 122, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(312, 123, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(313, 124, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(314, 128, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(315, 129, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(316, 130, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(317, 131, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(318, 132, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(319, 133, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(320, 134, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(321, 135, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(322, 137, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(323, 139, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(324, 140, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(325, 142, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(326, 147, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(327, 148, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(328, 149, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(329, 151, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(330, 152, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(331, 153, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(332, 154, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(333, 156, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(334, 158, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(335, 159, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(336, 165, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(337, 166, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(338, 167, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(339, 168, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(340, 169, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(341, 170, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(342, 171, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(343, 172, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(344, 173, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(345, 175, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(346, 176, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(347, 177, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(348, 181, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(349, 196, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(350, 210, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(351, 211, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(352, 213, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(353, 214, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(354, 218, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(355, 219, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(356, 220, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(357, 223, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(358, 225, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(359, 226, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(360, 227, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(361, 228, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(362, 229, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(363, 230, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(364, 231, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(365, 232, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(366, 233, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(367, 234, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(368, 235, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(369, 236, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(370, 239, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(371, 248, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(372, 254, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(373, 266, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(374, 287, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(375, 293, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(376, 294, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(377, 295, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(378, 304, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(379, 305, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(380, 306, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(381, 307, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(382, 314, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(383, 318, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(384, 319, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(385, 322, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(386, 335, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(387, 339, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(388, 340, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(389, 342, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(390, 343, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(391, 345, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(392, 353, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(393, 356, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(394, 365, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(395, 366, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(396, 368, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(397, 371, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(398, 372, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(399, 375, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(400, 376, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(401, 377, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(402, 378, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(403, 379, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(404, 381, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(405, 387, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(406, 390, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(407, 392, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(408, 393, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(409, 394, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(410, 396, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(411, 397, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(412, 404, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(413, 405, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(414, 406, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(415, 407, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(416, 411, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(417, 412, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(418, 415, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(419, 416, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(420, 417, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(421, 419, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(422, 420, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(423, 421, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(424, 422, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(425, 423, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(426, 424, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(427, 425, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(428, 426, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(429, 427, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(430, 428, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(431, 431, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(432, 432, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(433, 433, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(434, 434, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(435, 435, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(436, 436, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(437, 437, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(438, 438, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(439, 440, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(440, 441, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(441, 442, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(442, 443, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(443, 444, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(444, 445, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(445, 446, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(446, 447, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(447, 448, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(448, 449, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(449, 451, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(450, 452, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(451, 453, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(452, 454, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(453, 455, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(454, 456, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(455, 457, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(456, 458, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(457, 459, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(458, 460, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(459, 461, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(460, 462, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(461, 463, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(462, 464, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(463, 466, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(464, 467, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(465, 468, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(466, 469, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(467, 470, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(468, 471, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(469, 474, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(470, 475, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(471, 480, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(472, 481, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(473, 483, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(474, 485, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(475, 486, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(476, 492, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(477, 493, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(478, 495, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(479, 498, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(480, 499, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(481, 502, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(482, 503, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(483, 504, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(484, 505, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(485, 506, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(486, 507, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(487, 508, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(488, 509, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(489, 513, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(490, 514, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(491, 516, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(492, 517, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(493, 519, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(494, 524, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(495, 525, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(496, 526, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(497, 527, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(498, 531, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(499, 532, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(500, 533, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(501, 538, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(502, 539, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(503, 540, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(504, 541, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(505, 544, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(506, 545, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(507, 546, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(508, 548, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(509, 552, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(510, 559, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(511, 560, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(512, 561, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(513, 562, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(514, 563, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(515, 564, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(516, 556, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL),
(517, 184, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL),
(520, 190, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(521, 191, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL),
(522, 180, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(523, 193, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(524, 164, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(525, 217, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(526, 263, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(527, 187, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(528, 194, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(529, 188, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(530, 189, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(531, 216, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(532, 327, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(533, 330, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(534, 180, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(535, 193, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(536, 164, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(537, 217, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(538, 263, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL),
(540, 189, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(541, 216, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(542, 327, 209, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(545, 189, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(546, 216, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(547, 327, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(548, 330, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(550, 189, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(551, 216, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(552, 327, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(554, 187, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(555, 194, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(556, 187, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(557, 194, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(558, 187, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(559, 194, 216, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL),
(560, 188, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(561, 189, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(562, 216, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(563, 327, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(564, 330, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(565, 188, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(566, 189, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(567, 216, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(568, 327, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(569, 330, 211, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(570, 189, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(571, 216, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(572, 327, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(573, 330, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(574, 184, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL),
(575, 182, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(576, 183, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(577, 205, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(579, 328, 106, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(580, 328, 105, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(581, 328, 204, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(582, 328, 210, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(583, 328, 207, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(585, 328, 212, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(586, 328, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(588, 328, 102, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(589, 328, 214, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(591, 328, 208, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(592, 328, 202, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(593, 328, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL),
(600, 182, 213, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(602, 205, 213, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(604, 182, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(606, 205, 203, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(611, 205, 205, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(615, 205, 206, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(617, 182, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(619, 205, 201, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(622, 189, 213, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(623, 216, 213, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(624, 327, 213, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(625, 330, 213, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL),
(628, 205, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL),
(630, 184, 101, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL),
(634, 185, 208, '2023-11-30 09:19:33.000000', 'Admin', 1, '2023-11-30 09:19:33.000000', 1, 'Admin', '2023-11-30 09:19:33.000000', NULL, NULL, NULL, NULL, NULL),
(635, 185, 207, '2023-11-30 09:21:02.000000', 'Admin', 1, '2023-11-30 09:21:02.000000', 1, 'Admin', '2023-11-30 09:21:02.000000', NULL, NULL, NULL, NULL, NULL),
(637, 330, 220, '2023-11-30 10:18:25.000000', 'Hou Admin', 160, '2023-11-30 10:18:25.000000', 160, 'Hou Admin', '2023-11-30 10:18:25.000000', NULL, NULL, NULL, NULL, NULL),
(638, 188, 220, '2023-11-30 10:19:28.000000', 'Hou Admin', 160, '2023-11-30 10:19:28.000000', 160, 'Hou Admin', '2023-11-30 10:19:28.000000', NULL, NULL, NULL, NULL, NULL),
(644, 183, 204, '2023-12-02 08:31:05.000000', 'Hou Admin', 160, '2023-12-02 08:31:05.000000', 160, 'Hou Admin', '2023-12-02 08:31:05.000000', NULL, NULL, NULL, NULL, NULL),
(645, 183, 219, '2023-12-02 08:31:56.000000', 'Hou Admin', 160, '2023-12-02 08:31:56.000000', 160, 'Hou Admin', '2023-12-02 08:31:56.000000', NULL, NULL, NULL, NULL, NULL),
(646, 580, 207, '2023-12-04 08:06:12.000000', 'Admin', 1, '2023-12-04 08:06:12.000000', 1, 'Admin', '2023-12-04 08:06:12.000000', NULL, NULL, NULL, NULL, NULL),
(651, 580, 218, '2023-12-08 10:08:01.000000', 'Hou Admin', 160, '2023-12-08 10:08:01.000000', 160, 'Hou Admin', '2023-12-08 10:08:01.000000', NULL, NULL, NULL, NULL, NULL),
(653, 330, 212, '2023-12-08 10:09:58.000000', 'Hou Admin', 160, '2023-12-08 10:09:58.000000', 160, 'Hou Admin', '2023-12-08 10:09:58.000000', NULL, NULL, NULL, NULL, NULL),
(654, 328, 213, '2023-12-08 10:12:00.000000', 'Hou Admin', 160, '2023-12-08 10:12:00.000000', 160, 'Hou Admin', '2023-12-08 10:12:00.000000', NULL, NULL, NULL, NULL, NULL),
(655, 328, 218, '2023-12-08 10:12:06.000000', 'Hou Admin', 160, '2023-12-08 10:12:06.000000', 160, 'Hou Admin', '2023-12-08 10:12:06.000000', NULL, NULL, NULL, NULL, NULL),
(656, 328, 216, '2023-12-08 10:12:08.000000', 'Hou Admin', 160, '2023-12-08 10:12:08.000000', 160, 'Hou Admin', '2023-12-08 10:12:08.000000', NULL, NULL, NULL, NULL, NULL),
(660, 188, 209, '2023-12-08 16:01:16.000000', 'Admin', 1, '2023-12-08 16:01:16.000000', 1, 'Admin', '2023-12-08 16:01:16.000000', NULL, NULL, NULL, NULL, NULL),
(663, 330, 209, '2023-12-11 18:11:08.000000', 'Hou Admin', 160, '2023-12-11 18:11:08.000000', 160, 'Hou Admin', '2023-12-11 18:11:08.000000', NULL, NULL, NULL, NULL, NULL),
(668, 328, 205, '2023-12-12 09:13:22.000000', 'Admin', 1, '2023-12-12 09:13:22.000000', 1, 'Admin', '2023-12-12 09:13:22.000000', NULL, NULL, NULL, NULL, NULL),
(669, 328, 206, '2023-12-12 09:13:23.000000', 'Admin', 1, '2023-12-12 09:13:23.000000', 1, 'Admin', '2023-12-12 09:13:23.000000', NULL, NULL, NULL, NULL, NULL),
(670, 328, 209, '2023-12-12 09:13:29.000000', 'Admin', 1, '2023-12-12 09:13:29.000000', 1, 'Admin', '2023-12-12 09:13:29.000000', NULL, NULL, NULL, NULL, NULL),
(671, 328, 211, '2023-12-12 09:13:41.000000', 'Admin', 1, '2023-12-12 09:13:41.000000', 1, 'Admin', '2023-12-12 09:13:41.000000', NULL, NULL, NULL, NULL, NULL),
(672, 328, 219, '2023-12-12 09:13:51.000000', 'Admin', 1, '2023-12-12 09:13:51.000000', 1, 'Admin', '2023-12-12 09:13:51.000000', NULL, NULL, NULL, NULL, NULL),
(673, 328, 220, '2023-12-12 09:14:02.000000', 'Admin', 1, '2023-12-12 09:14:02.000000', 1, 'Admin', '2023-12-12 09:14:02.000000', NULL, NULL, NULL, NULL, NULL),
(674, 328, 104, '2023-12-12 09:14:13.000000', 'Admin', 1, '2023-12-12 09:14:13.000000', 1, 'Admin', '2023-12-12 09:14:13.000000', NULL, NULL, NULL, NULL, NULL),
(675, 328, 103, '2023-12-12 09:14:14.000000', 'Admin', 1, '2023-12-12 09:14:14.000000', 1, 'Admin', '2023-12-12 09:14:14.000000', NULL, NULL, NULL, NULL, NULL),
(677, 635, 103, '2023-12-12 09:20:11.000000', 'Admin', 1, '2023-12-12 09:20:11.000000', 1, 'Admin', '2023-12-12 09:20:11.000000', NULL, NULL, NULL, NULL, NULL),
(678, 635, 104, '2023-12-12 09:20:23.000000', 'Admin', 1, '2023-12-12 09:20:23.000000', 1, 'Admin', '2023-12-12 09:20:23.000000', NULL, NULL, NULL, NULL, NULL),
(698, 185, 204, '2023-12-13 10:06:34.000000', 'Hou Admin', 160, '2023-12-13 10:06:34.000000', 160, 'Hou Admin', '2023-12-13 10:06:34.000000', NULL, NULL, NULL, NULL, NULL),
(699, 185, 209, '2023-12-13 10:06:39.000000', 'Hou Admin', 160, '2023-12-13 10:06:39.000000', 160, 'Hou Admin', '2023-12-13 10:06:39.000000', NULL, NULL, NULL, NULL, NULL),
(701, 185, 219, '2023-12-13 10:07:25.000000', 'Hou Admin', 160, '2023-12-13 10:07:25.000000', 160, 'Hou Admin', '2023-12-13 10:07:25.000000', NULL, NULL, NULL, NULL, NULL),
(702, 642, 201, '2023-12-14 15:45:32.000000', 'Hou Admin', 160, '2023-12-14 15:45:32.000000', 160, 'Hou Admin', '2023-12-14 15:45:32.000000', NULL, NULL, NULL, NULL, NULL),
(703, 642, 202, '2023-12-14 15:45:34.000000', 'Hou Admin', 160, '2023-12-14 15:45:34.000000', 160, 'Hou Admin', '2023-12-14 15:45:34.000000', NULL, NULL, NULL, NULL, NULL),
(704, 642, 203, '2023-12-14 15:45:39.000000', 'Hou Admin', 160, '2023-12-14 15:45:39.000000', 160, 'Hou Admin', '2023-12-14 15:45:39.000000', NULL, NULL, NULL, NULL, NULL),
(705, 642, 208, '2023-12-14 15:45:56.000000', 'Hou Admin', 160, '2023-12-14 15:45:56.000000', 160, 'Hou Admin', '2023-12-14 15:45:56.000000', NULL, NULL, NULL, NULL, NULL),
(706, 328, 100, '2023-12-14 22:40:11.000000', 'Admin', 1, '2023-12-14 22:40:11.000000', 1, 'Admin', '2023-12-14 22:40:11.000000', NULL, NULL, NULL, NULL, NULL),
(707, 328, 100, '2023-12-14 22:40:11.000000', 'Admin', 1, '2023-12-14 22:40:11.000000', 1, 'Admin', '2023-12-14 22:40:11.000000', NULL, NULL, NULL, NULL, NULL),
(708, 642, 209, '2023-12-17 12:27:27.000000', 'Hou Admin', 160, '2023-12-17 12:27:27.000000', 160, 'Hou Admin', '2023-12-17 12:27:27.000000', NULL, NULL, NULL, NULL, NULL),
(709, 656, 201, '2023-12-17 12:31:01.000000', 'Hou Admin', 160, '2023-12-17 12:31:01.000000', 160, 'Hou Admin', '2023-12-17 12:31:01.000000', NULL, NULL, NULL, NULL, NULL),
(710, 656, 202, '2023-12-17 12:31:03.000000', 'Hou Admin', 160, '2023-12-17 12:31:03.000000', 160, 'Hou Admin', '2023-12-17 12:31:03.000000', NULL, NULL, NULL, NULL, NULL),
(711, 656, 203, '2023-12-17 12:31:13.000000', 'Hou Admin', 160, '2023-12-17 12:31:13.000000', 160, 'Hou Admin', '2023-12-17 12:31:13.000000', NULL, NULL, NULL, NULL, NULL),
(712, 656, 204, '2023-12-17 12:31:14.000000', 'Hou Admin', 160, '2023-12-17 12:31:14.000000', 160, 'Hou Admin', '2023-12-17 12:31:14.000000', NULL, NULL, NULL, NULL, NULL),
(713, 656, 209, '2023-12-17 12:31:22.000000', 'Hou Admin', 160, '2023-12-17 12:31:22.000000', 160, 'Hou Admin', '2023-12-17 12:31:22.000000', NULL, NULL, NULL, NULL, NULL),
(714, 656, 210, '2023-12-17 12:31:25.000000', 'Hou Admin', 160, '2023-12-17 12:31:25.000000', 160, 'Hou Admin', '2023-12-17 12:31:25.000000', NULL, NULL, NULL, NULL, NULL),
(715, 656, 211, '2023-12-17 12:31:27.000000', 'Hou Admin', 160, '2023-12-17 12:31:27.000000', 160, 'Hou Admin', '2023-12-17 12:31:27.000000', NULL, NULL, NULL, NULL, NULL),
(718, 635, 209, '2023-12-22 11:23:44.000000', 'Admin', 1, '2023-12-22 11:23:44.000000', 1, 'Admin', '2023-12-22 11:23:44.000000', NULL, NULL, NULL, NULL, NULL),
(719, 185, 206, '2023-12-22 12:26:48.000000', 'Hou Admin', 160, '2023-12-22 12:26:48.000000', 160, 'Hou Admin', '2023-12-22 12:26:48.000000', NULL, NULL, NULL, NULL, NULL),
(720, 1, 206, '2023-12-25 12:00:18.000000', 'Admin', 1, '2023-12-25 12:00:18.000000', 1, 'Admin', '2023-12-25 12:00:18.000000', NULL, NULL, NULL, NULL, NULL),
(721, 705, 100, '2023-12-31 14:17:41.000000', 'Punlork', 705, '2023-12-31 14:17:41.000000', 705, 'Punlork', '2023-12-31 14:17:41.000000', NULL, NULL, NULL, NULL, NULL),
(725, 330, 221, '2024-01-05 15:26:33.000000', 'Hou Admin', 160, '2024-01-05 15:26:33.000000', 160, 'Hou Admin', '2024-01-05 15:26:33.000000', NULL, NULL, NULL, NULL, NULL),
(726, 332, 219, '2024-01-05 22:06:10.000000', 'Punlork', 705, '2024-01-05 22:06:10.000000', 705, 'Punlork', '2024-01-05 22:06:10.000000', NULL, NULL, NULL, NULL, NULL),
(728, 705, 203, '2024-01-11 15:31:51.000000', 'Punlork', 705, '2024-01-11 15:31:51.000000', 705, 'Punlork', '2024-01-11 15:31:51.000000', NULL, NULL, NULL, NULL, NULL),
(729, 635, 202, '2024-01-13 14:51:16.000000', 'Admin', 1, '2024-01-13 14:51:16.000000', 1, 'Admin', '2024-01-13 14:51:16.000000', NULL, NULL, NULL, NULL, NULL),
(731, 754, 201, '2024-01-13 14:55:58.000000', 'Admin', 1, '2024-01-13 14:55:58.000000', 1, 'Admin', '2024-01-13 14:55:58.000000', NULL, NULL, NULL, NULL, NULL),
(732, 705, 202, '2024-01-15 09:34:04.000000', 'Punlork', 705, '2024-01-15 09:34:04.000000', 705, 'Punlork', '2024-01-15 09:34:04.000000', NULL, NULL, NULL, NULL, NULL),
(733, 705, 206, '2024-01-15 10:03:12.000000', 'Punlork', 705, '2024-01-15 10:03:12.000000', 705, 'Punlork', '2024-01-15 10:03:12.000000', NULL, NULL, NULL, NULL, NULL),
(734, 705, 205, '2024-01-16 09:49:44.000000', 'Punlork', 705, '2024-01-16 09:49:44.000000', 705, 'Punlork', '2024-01-16 09:49:44.000000', NULL, NULL, NULL, NULL, NULL),
(736, 767, 201, '2024-01-18 14:16:25.000000', 'Punlork', 705, '2024-01-18 14:16:25.000000', 705, 'Punlork', '2024-01-18 14:16:25.000000', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `um_user_modules` (`id`, `user_id`, `module_id`, `update_date`, `update_user`, `update_uid`, `create_date`, `create_uid`, `create_user`, `start_date`, `role_id`, `access_type`, `branch_id`, `created_at`, `updated_at`) VALUES
(737, 767, 203, '2024-01-18 14:19:15.000000', 'Punlork', 705, '2024-01-18 14:19:15.000000', 705, 'Punlork', '2024-01-18 14:19:15.000000', NULL, NULL, NULL, NULL, NULL),
(738, 767, 204, '2024-01-18 14:19:43.000000', 'Punlork', 705, '2024-01-18 14:19:43.000000', 705, 'Punlork', '2024-01-18 14:19:43.000000', NULL, NULL, NULL, NULL, NULL),
(739, 769, 201, '2024-01-18 14:48:29.000000', 'Punlork', 705, '2024-01-18 14:48:29.000000', 705, 'Punlork', '2024-01-18 14:48:29.000000', NULL, NULL, NULL, NULL, NULL),
(740, 769, 202, '2024-01-18 14:49:20.000000', 'Punlork', 705, '2024-01-18 14:49:20.000000', 705, 'Punlork', '2024-01-18 14:49:20.000000', NULL, NULL, NULL, NULL, NULL),
(741, 769, 203, '2024-01-18 14:49:48.000000', 'Punlork', 705, '2024-01-18 14:49:48.000000', 705, 'Punlork', '2024-01-18 14:49:48.000000', NULL, NULL, NULL, NULL, NULL),
(742, 769, 204, '2024-01-18 14:50:04.000000', 'Punlork', 705, '2024-01-18 14:50:04.000000', 705, 'Punlork', '2024-01-18 14:50:04.000000', NULL, NULL, NULL, NULL, NULL),
(743, 769, 219, '2024-01-18 14:50:27.000000', 'Punlork', 705, '2024-01-18 14:50:27.000000', 705, 'Punlork', '2024-01-18 14:50:27.000000', NULL, NULL, NULL, NULL, NULL),
(744, 769, 205, '2024-01-18 14:51:37.000000', 'Punlork', 705, '2024-01-18 14:51:37.000000', 705, 'Punlork', '2024-01-18 14:51:37.000000', NULL, NULL, NULL, NULL, NULL),
(745, 767, 202, '2024-01-18 16:31:52.000000', 'Punlork', 705, '2024-01-18 16:31:52.000000', 705, 'Punlork', '2024-01-18 16:31:52.000000', NULL, NULL, NULL, NULL, NULL),
(746, 772, 201, '2024-01-18 16:41:18.000000', 'Punlork', 705, '2024-01-18 16:41:18.000000', 705, 'Punlork', '2024-01-18 16:41:18.000000', NULL, NULL, NULL, NULL, NULL),
(747, 705, 208, '2024-01-19 13:39:27.000000', 'Punlork', 705, '2024-01-19 13:39:27.000000', 705, 'Punlork', '2024-01-19 13:39:27.000000', NULL, NULL, NULL, NULL, NULL),
(748, 705, 207, '2024-01-19 13:39:28.000000', 'Punlork', 705, '2024-01-19 13:39:28.000000', 705, 'Punlork', '2024-01-19 13:39:28.000000', NULL, NULL, NULL, NULL, NULL),
(749, 705, 201, '2024-01-19 13:39:29.000000', 'Punlork', 705, '2024-01-19 13:39:29.000000', 705, 'Punlork', '2024-01-19 13:39:29.000000', NULL, NULL, NULL, NULL, NULL),
(751, 767, 209, '2024-01-27 12:40:28.000000', 'Hou Admin', 160, '2024-01-27 12:40:28.000000', 160, 'Hou Admin', '2024-01-27 12:40:28.000000', NULL, NULL, NULL, NULL, NULL),
(752, 821, 203, '2024-01-27 12:42:53.000000', 'Hou Admin', 160, '2024-01-27 12:42:53.000000', 160, 'Hou Admin', '2024-01-27 12:42:53.000000', NULL, NULL, NULL, NULL, NULL),
(753, 821, 204, '2024-01-27 12:42:54.000000', 'Hou Admin', 160, '2024-01-27 12:42:54.000000', 160, 'Hou Admin', '2024-01-27 12:42:54.000000', NULL, NULL, NULL, NULL, NULL),
(754, 821, 202, '2024-01-27 12:42:55.000000', 'Hou Admin', 160, '2024-01-27 12:42:55.000000', 160, 'Hou Admin', '2024-01-27 12:42:55.000000', NULL, NULL, NULL, NULL, NULL),
(755, 821, 201, '2024-01-27 12:43:00.000000', 'Hou Admin', 160, '2024-01-27 12:43:00.000000', 160, 'Hou Admin', '2024-01-27 12:43:00.000000', NULL, NULL, NULL, NULL, NULL),
(756, 821, 209, '2024-01-27 12:43:10.000000', 'Hou Admin', 160, '2024-01-27 12:43:10.000000', 160, 'Hou Admin', '2024-01-27 12:43:10.000000', NULL, NULL, NULL, NULL, NULL),
(757, 330, 205, '2024-01-27 12:43:36.000000', 'Hou Admin', 160, '2024-01-27 12:43:36.000000', 160, 'Hou Admin', '2024-01-27 12:43:36.000000', NULL, NULL, NULL, NULL, NULL),
(758, 330, 219, '2024-01-27 12:44:04.000000', 'Hou Admin', 160, '2024-01-27 12:44:04.000000', 160, 'Hou Admin', '2024-01-27 12:44:04.000000', NULL, NULL, NULL, NULL, NULL),
(759, 754, 203, '2024-02-03 21:56:39.000000', 'Punlork', 705, '2024-02-03 21:56:39.000000', 705, 'Punlork', '2024-02-03 21:56:39.000000', NULL, NULL, NULL, NULL, NULL),
(765, 705, 105, '2024-02-13 09:09:38.000000', 'Punlork', 705, '2024-02-13 09:09:38.000000', 705, 'Punlork', '2024-02-13 09:09:38.000000', NULL, NULL, NULL, NULL, NULL),
(766, 705, 101, '2024-02-13 09:09:54.000000', 'Punlork', 705, '2024-02-13 09:09:54.000000', 705, 'Punlork', '2024-02-13 09:09:54.000000', NULL, NULL, NULL, NULL, NULL),
(767, 705, 102, '2024-02-13 09:09:56.000000', 'Punlork', 705, '2024-02-13 09:09:56.000000', 705, 'Punlork', '2024-02-13 09:09:56.000000', NULL, NULL, NULL, NULL, NULL),
(768, 705, 106, '2024-02-13 09:09:57.000000', 'Punlork', 705, '2024-02-13 09:09:57.000000', 705, 'Punlork', '2024-02-13 09:09:57.000000', NULL, NULL, NULL, NULL, NULL),
(769, 705, 200, '2024-02-13 09:09:58.000000', 'Punlork', 705, '2024-02-13 09:09:58.000000', 705, 'Punlork', '2024-02-13 09:09:58.000000', NULL, NULL, NULL, NULL, NULL),
(770, 705, 204, '2024-02-13 09:10:00.000000', 'Punlork', 705, '2024-02-13 09:10:00.000000', 705, 'Punlork', '2024-02-13 09:10:00.000000', NULL, NULL, NULL, NULL, NULL),
(771, 705, 209, '2024-02-13 09:10:03.000000', 'Punlork', 705, '2024-02-13 09:10:03.000000', 705, 'Punlork', '2024-02-13 09:10:03.000000', NULL, NULL, NULL, NULL, NULL),
(772, 705, 210, '2024-02-13 09:10:04.000000', 'Punlork', 705, '2024-02-13 09:10:04.000000', 705, 'Punlork', '2024-02-13 09:10:04.000000', NULL, NULL, NULL, NULL, NULL),
(773, 705, 211, '2024-02-13 09:10:05.000000', 'Punlork', 705, '2024-02-13 09:10:05.000000', 705, 'Punlork', '2024-02-13 09:10:05.000000', NULL, NULL, NULL, NULL, NULL),
(774, 705, 212, '2024-02-13 09:10:06.000000', 'Punlork', 705, '2024-02-13 09:10:06.000000', 705, 'Punlork', '2024-02-13 09:10:06.000000', NULL, NULL, NULL, NULL, NULL),
(775, 705, 213, '2024-02-13 09:10:07.000000', 'Punlork', 705, '2024-02-13 09:10:07.000000', 705, 'Punlork', '2024-02-13 09:10:07.000000', NULL, NULL, NULL, NULL, NULL),
(776, 705, 214, '2024-02-13 09:10:07.000000', 'Punlork', 705, '2024-02-13 09:10:07.000000', 705, 'Punlork', '2024-02-13 09:10:07.000000', NULL, NULL, NULL, NULL, NULL),
(777, 705, 215, '2024-02-13 09:10:18.000000', 'Punlork', 705, '2024-02-13 09:10:18.000000', 705, 'Punlork', '2024-02-13 09:10:18.000000', NULL, NULL, NULL, NULL, NULL),
(778, 705, 216, '2024-02-13 09:10:18.000000', 'Punlork', 705, '2024-02-13 09:10:18.000000', 705, 'Punlork', '2024-02-13 09:10:18.000000', NULL, NULL, NULL, NULL, NULL),
(779, 705, 218, '2024-02-13 09:10:19.000000', 'Punlork', 705, '2024-02-13 09:10:19.000000', 705, 'Punlork', '2024-02-13 09:10:19.000000', NULL, NULL, NULL, NULL, NULL),
(780, 705, 219, '2024-02-13 09:10:19.000000', 'Punlork', 705, '2024-02-13 09:10:19.000000', 705, 'Punlork', '2024-02-13 09:10:19.000000', NULL, NULL, NULL, NULL, NULL),
(781, 705, 221, '2024-02-13 09:10:21.000000', 'Punlork', 705, '2024-02-13 09:10:21.000000', 705, 'Punlork', '2024-02-13 09:10:21.000000', NULL, NULL, NULL, NULL, NULL),
(782, 705, 222, '2024-02-13 09:10:21.000000', 'Punlork', 705, '2024-02-13 09:10:21.000000', 705, 'Punlork', '2024-02-13 09:10:21.000000', NULL, NULL, NULL, NULL, NULL),
(783, 705, 220, '2024-02-13 09:10:23.000000', 'Punlork', 705, '2024-02-13 09:10:23.000000', 705, 'Punlork', '2024-02-13 09:10:23.000000', NULL, NULL, NULL, NULL, NULL),
(784, 705, 223, '2024-02-13 09:10:24.000000', 'Punlork', 705, '2024-02-13 09:10:24.000000', 705, 'Punlork', '2024-02-13 09:10:24.000000', NULL, NULL, NULL, NULL, NULL),
(785, 330, 206, '2024-02-17 12:50:35.000000', 'Hou Admin', 160, '2024-02-17 12:50:35.000000', 160, 'Hou Admin', '2024-02-17 12:50:35.000000', NULL, NULL, NULL, NULL, NULL),
(786, 330, 100, '2024-02-17 13:31:42.000000', 'Hou Admin', 160, '2024-02-17 13:31:42.000000', 160, 'Hou Admin', '2024-02-17 13:31:42.000000', NULL, NULL, NULL, NULL, NULL),
(787, 330, 208, '2024-02-17 14:04:06.000000', 'Hou Admin', 160, '2024-02-17 14:04:06.000000', 160, 'Hou Admin', '2024-02-17 14:04:06.000000', NULL, NULL, NULL, NULL, NULL),
(788, 986, 201, '2024-02-28 07:37:56.000000', 'Pat MengEang', 330, '2024-02-28 07:37:56.000000', 330, 'Pat MengEang', '2024-02-28 07:37:56.000000', NULL, NULL, NULL, NULL, NULL),
(789, 986, 202, '2024-02-28 07:37:58.000000', 'Pat MengEang', 330, '2024-02-28 07:37:58.000000', 330, 'Pat MengEang', '2024-02-28 07:37:58.000000', NULL, NULL, NULL, NULL, NULL),
(790, 986, 203, '2024-02-28 07:37:59.000000', 'Pat MengEang', 330, '2024-02-28 07:37:59.000000', 330, 'Pat MengEang', '2024-02-28 07:37:59.000000', NULL, NULL, NULL, NULL, NULL),
(791, 986, 204, '2024-02-28 07:38:01.000000', 'Pat MengEang', 330, '2024-02-28 07:38:01.000000', 330, 'Pat MengEang', '2024-02-28 07:38:01.000000', NULL, NULL, NULL, NULL, NULL),
(794, 821, 213, '2024-02-28 07:55:33.000000', 'Pat MengEang', 330, '2024-02-28 07:55:33.000000', 330, 'Pat MengEang', '2024-02-28 07:55:33.000000', NULL, NULL, NULL, NULL, NULL),
(795, 821, 220, '2024-02-28 07:55:52.000000', 'Pat MengEang', 330, '2024-02-28 07:55:52.000000', 330, 'Pat MengEang', '2024-02-28 07:55:52.000000', NULL, NULL, NULL, NULL, NULL),
(796, 190, 209, '2024-03-02 09:47:20.000000', 'Hou Admin', 160, '2024-03-02 09:47:20.000000', 160, 'Hou Admin', '2024-03-02 09:47:20.000000', NULL, NULL, NULL, NULL, NULL),
(797, 330, 101, '2024-03-04 19:22:48.000000', 'Hou Admin', 160, '2024-03-04 19:22:48.000000', 160, 'Hou Admin', '2024-03-04 19:22:48.000000', NULL, NULL, NULL, NULL, NULL),
(798, 330, 105, '2024-03-04 19:22:51.000000', 'Hou Admin', 160, '2024-03-04 19:22:51.000000', 160, 'Hou Admin', '2024-03-04 19:22:51.000000', NULL, NULL, NULL, NULL, NULL),
(799, 330, 106, '2024-03-04 19:22:51.000000', 'Hou Admin', 160, '2024-03-04 19:22:51.000000', 160, 'Hou Admin', '2024-03-04 19:22:51.000000', NULL, NULL, NULL, NULL, NULL),
(800, 330, 200, '2024-03-04 19:22:52.000000', 'Hou Admin', 160, '2024-03-04 19:22:52.000000', 160, 'Hou Admin', '2024-03-04 19:22:52.000000', NULL, NULL, NULL, NULL, NULL),
(801, 330, 222, '2024-03-04 19:23:00.000000', 'Hou Admin', 160, '2024-03-04 19:23:00.000000', 160, 'Hou Admin', '2024-03-04 19:23:00.000000', NULL, NULL, NULL, NULL, NULL),
(802, 330, 223, '2024-03-04 19:23:01.000000', 'Hou Admin', 160, '2024-03-04 19:23:01.000000', 160, 'Hou Admin', '2024-03-04 19:23:01.000000', NULL, NULL, NULL, NULL, NULL),
(803, 330, 218, '2024-03-04 19:23:03.000000', 'Hou Admin', 160, '2024-03-04 19:23:03.000000', 160, 'Hou Admin', '2024-03-04 19:23:03.000000', NULL, NULL, NULL, NULL, NULL),
(804, 330, 216, '2024-03-04 19:23:04.000000', 'Hou Admin', 160, '2024-03-04 19:23:04.000000', 160, 'Hou Admin', '2024-03-04 19:23:04.000000', NULL, NULL, NULL, NULL, NULL),
(805, 330, 215, '2024-03-04 19:23:05.000000', 'Hou Admin', 160, '2024-03-04 19:23:05.000000', 160, 'Hou Admin', '2024-03-04 19:23:05.000000', NULL, NULL, NULL, NULL, NULL),
(806, 1012, 219, '2024-03-06 08:29:26.000000', 'Punlork', 705, '2024-03-06 08:29:26.000000', 705, 'Punlork', '2024-03-06 08:29:26.000000', NULL, NULL, NULL, NULL, NULL),
(807, 1012, 202, '2024-03-06 08:53:39.000000', 'Punlork', 705, '2024-03-06 08:53:39.000000', 705, 'Punlork', '2024-03-06 08:53:39.000000', NULL, NULL, NULL, NULL, NULL),
(809, 183, 205, '2024-03-07 11:39:36.000000', 'Pat MengEang', 330, '2024-03-07 11:39:36.000000', 330, 'Pat MengEang', '2024-03-07 11:39:36.000000', NULL, NULL, NULL, NULL, NULL),
(810, 332, 208, '2024-03-08 16:02:31.000000', 'Punlork', 705, '2024-03-08 16:02:31.000000', 705, 'Punlork', '2024-03-08 16:02:31.000000', NULL, NULL, NULL, NULL, NULL),
(811, 1037, 201, '2024-03-14 08:34:53.000000', 'Pat MengEang', 330, '2024-03-14 08:34:53.000000', 330, 'Pat MengEang', '2024-03-14 08:34:53.000000', NULL, NULL, NULL, NULL, NULL),
(812, 1037, 202, '2024-03-14 08:35:07.000000', 'Pat MengEang', 330, '2024-03-14 08:35:07.000000', 330, 'Pat MengEang', '2024-03-14 08:35:07.000000', NULL, NULL, NULL, NULL, NULL),
(813, 1037, 203, '2024-03-14 08:35:14.000000', 'Pat MengEang', 330, '2024-03-14 08:35:14.000000', 330, 'Pat MengEang', '2024-03-14 08:35:14.000000', NULL, NULL, NULL, NULL, NULL),
(814, 188, 219, '2024-03-20 07:43:22.000000', 'Pat MengEang', 330, '2024-03-20 07:43:22.000000', 330, 'Pat MengEang', '2024-03-20 07:43:22.000000', NULL, NULL, NULL, NULL, NULL),
(815, 1053, 201, '2024-03-22 09:03:02.000000', 'Punlork', 705, '2024-03-22 09:03:02.000000', 705, 'Punlork', '2024-03-22 09:03:02.000000', NULL, NULL, NULL, NULL, NULL),
(816, 1053, 202, '2024-03-22 09:03:19.000000', 'Punlork', 705, '2024-03-22 09:03:19.000000', 705, 'Punlork', '2024-03-22 09:03:19.000000', NULL, NULL, NULL, NULL, NULL),
(817, 1053, 203, '2024-03-22 09:03:35.000000', 'Punlork', 705, '2024-03-22 09:03:35.000000', 705, 'Punlork', '2024-03-22 09:03:35.000000', NULL, NULL, NULL, NULL, NULL),
(818, 1062, 201, '2024-03-24 08:01:42.000000', 'Pat MengEang', 330, '2024-03-24 08:01:42.000000', 330, 'Pat MengEang', '2024-03-24 08:01:42.000000', NULL, NULL, NULL, NULL, NULL),
(819, 1062, 202, '2024-03-24 08:01:43.000000', 'Pat MengEang', 330, '2024-03-24 08:01:43.000000', 330, 'Pat MengEang', '2024-03-24 08:01:43.000000', NULL, NULL, NULL, NULL, NULL),
(820, 1062, 203, '2024-03-24 08:01:44.000000', 'Pat MengEang', 330, '2024-03-24 08:01:44.000000', 330, 'Pat MengEang', '2024-03-24 08:01:44.000000', NULL, NULL, NULL, NULL, NULL),
(821, 1062, 204, '2024-03-24 08:01:45.000000', 'Pat MengEang', 330, '2024-03-24 08:01:45.000000', 330, 'Pat MengEang', '2024-03-24 08:01:45.000000', NULL, NULL, NULL, NULL, NULL),
(822, 1062, 211, '2024-03-24 08:48:50.000000', 'Pat MengEang', 330, '2024-03-24 08:48:50.000000', 330, 'Pat MengEang', '2024-03-24 08:48:50.000000', NULL, NULL, NULL, NULL, NULL),
(823, 188, 208, '2024-03-24 08:49:25.000000', 'Pat MengEang', 330, '2024-03-24 08:49:25.000000', 330, 'Pat MengEang', '2024-03-24 08:49:25.000000', NULL, NULL, NULL, NULL, NULL),
(824, 1064, 202, '2024-03-24 08:52:07.000000', 'Pat MengEang', 330, '2024-03-24 08:52:07.000000', 330, 'Pat MengEang', '2024-03-24 08:52:07.000000', NULL, NULL, NULL, NULL, NULL),
(826, 1064, 204, '2024-03-24 08:52:11.000000', 'Pat MengEang', 330, '2024-03-24 08:52:11.000000', 330, 'Pat MengEang', '2024-03-24 08:52:11.000000', NULL, NULL, NULL, NULL, NULL),
(827, 1064, 219, '2024-03-24 08:52:32.000000', 'Pat MengEang', 330, '2024-03-24 08:52:32.000000', 330, 'Pat MengEang', '2024-03-24 08:52:32.000000', NULL, NULL, NULL, NULL, NULL),
(828, 1066, 105, '2024-03-25 17:46:38.000000', 'Admin', 1, '2024-03-25 17:46:38.000000', 1, 'Admin', '2024-03-25 17:46:38.000000', NULL, NULL, NULL, NULL, NULL),
(829, 1066, 106, '2024-03-25 17:47:05.000000', 'Admin', 1, '2024-03-25 17:47:05.000000', 1, 'Admin', '2024-03-25 17:47:05.000000', NULL, NULL, NULL, NULL, NULL),
(830, 1066, 218, '2024-03-25 17:57:05.000000', 'Admin', 1, '2024-03-25 17:57:05.000000', 1, 'Admin', '2024-03-25 17:57:05.000000', NULL, NULL, NULL, NULL, NULL),
(832, 183, 213, '2024-03-28 10:24:07.000000', 'Punlork', 705, '2024-03-28 10:24:07.000000', 705, 'Punlork', '2024-03-28 10:24:07.000000', NULL, NULL, NULL, NULL, NULL),
(833, 183, 209, '2024-03-29 09:34:53.000000', 'Punlork', 705, '2024-03-29 09:34:53.000000', 705, 'Punlork', '2024-03-29 09:34:53.000000', NULL, NULL, NULL, NULL, NULL),
(834, 187, 219, '2024-03-30 08:27:11.000000', 'Pat MengEang', 330, '2024-03-30 08:27:11.000000', 330, 'Pat MengEang', '2024-03-30 08:27:11.000000', NULL, NULL, NULL, NULL, NULL),
(835, 1072, 201, '2024-03-31 07:47:09.000000', 'Punlork', 705, '2024-03-31 07:47:09.000000', 705, 'Punlork', '2024-03-31 07:47:09.000000', NULL, NULL, NULL, NULL, NULL),
(836, 1072, 203, '2024-03-31 07:47:47.000000', 'Punlork', 705, '2024-03-31 07:47:47.000000', 705, 'Punlork', '2024-03-31 07:47:47.000000', NULL, NULL, NULL, NULL, NULL),
(837, 1072, 204, '2024-03-31 07:47:57.000000', 'Punlork', 705, '2024-03-31 07:47:57.000000', 705, 'Punlork', '2024-03-31 07:47:57.000000', NULL, NULL, NULL, NULL, NULL),
(838, 1072, 209, '2024-03-31 07:51:50.000000', 'Punlork', 705, '2024-03-31 07:51:50.000000', 705, 'Punlork', '2024-03-31 07:51:50.000000', NULL, NULL, NULL, NULL, NULL),
(839, 1072, 202, '2024-03-31 08:28:56.000000', 'Punlork', 705, '2024-03-31 08:28:56.000000', 705, 'Punlork', '2024-03-31 08:28:56.000000', NULL, NULL, NULL, NULL, NULL),
(840, 332, 215, '2024-04-01 09:42:18.000000', 'Admin', 1, '2024-04-01 09:42:18.000000', 1, 'Admin', '2024-04-01 09:42:18.000000', NULL, NULL, NULL, NULL, NULL),
(841, 332, 222, '2024-04-01 09:42:24.000000', 'Admin', 1, '2024-04-01 09:42:24.000000', 1, 'Admin', '2024-04-01 09:42:24.000000', NULL, NULL, NULL, NULL, NULL),
(842, 332, 224, '2024-04-01 09:42:33.000000', 'Admin', 1, '2024-04-01 09:42:33.000000', 1, 'Admin', '2024-04-01 09:42:33.000000', NULL, NULL, NULL, NULL, NULL),
(843, 183, 206, '2024-04-02 11:56:55.000000', 'Punlork', 705, '2024-04-02 11:56:55.000000', 705, 'Punlork', '2024-04-02 11:56:55.000000', NULL, NULL, NULL, NULL, NULL),
(844, 188, 207, '2024-04-04 09:13:57.000000', 'Pat MengEang', 330, '2024-04-04 09:13:57.000000', 330, 'Pat MengEang', '2024-04-04 09:13:57.000000', NULL, NULL, NULL, NULL, NULL),
(845, 183, 207, '2024-04-04 10:33:52.000000', 'Hou Admin', 160, '2024-04-04 10:33:52.000000', 160, 'Hou Admin', '2024-04-04 10:33:52.000000', NULL, NULL, NULL, NULL, NULL),
(846, 1066, 215, '2024-04-09 17:19:38.000000', 'Admin', 1, '2024-04-09 17:19:38.000000', 1, 'Admin', '2024-04-09 17:19:38.000000', NULL, NULL, NULL, NULL, NULL),
(847, 1066, 222, '2024-04-09 17:19:41.000000', 'Admin', 1, '2024-04-09 17:19:41.000000', 1, 'Admin', '2024-04-09 17:19:41.000000', NULL, NULL, NULL, NULL, NULL),
(848, 1066, 223, '2024-04-09 17:19:43.000000', 'Admin', 1, '2024-04-09 17:19:43.000000', 1, 'Admin', '2024-04-09 17:19:43.000000', NULL, NULL, NULL, NULL, NULL),
(849, 1066, 224, '2024-04-09 17:19:44.000000', 'Admin', 1, '2024-04-09 17:19:44.000000', 1, 'Admin', '2024-04-09 17:19:44.000000', NULL, NULL, NULL, NULL, NULL),
(850, 1094, 208, '2024-04-10 16:54:19.000000', 'Admin', 1, '2024-04-10 16:54:19.000000', 1, 'Admin', '2024-04-10 16:54:19.000000', NULL, NULL, NULL, NULL, NULL),
(851, 1095, 208, '2024-04-10 17:28:22.000000', 'Admin', 1, '2024-04-10 17:28:22.000000', 1, 'Admin', '2024-04-10 17:28:22.000000', NULL, NULL, NULL, NULL, NULL),
(852, 1095, 206, '2024-04-10 17:28:33.000000', 'Admin', 1, '2024-04-10 17:28:33.000000', 1, 'Admin', '2024-04-10 17:28:33.000000', NULL, NULL, NULL, NULL, NULL),
(853, 1095, 202, '2024-04-17 19:17:26.000000', 'Admin', 1, '2024-04-17 19:17:26.000000', 1, 'Admin', '2024-04-17 19:17:26.000000', NULL, NULL, NULL, NULL, NULL),
(854, 1095, 203, '2024-04-17 19:17:30.000000', 'Admin', 1, '2024-04-17 19:17:30.000000', 1, 'Admin', '2024-04-17 19:17:30.000000', NULL, NULL, NULL, NULL, NULL),
(855, 1100, 202, '2024-04-18 11:31:26.000000', 'Pat MengEang', 330, '2024-04-18 11:31:26.000000', 330, 'Pat MengEang', '2024-04-18 11:31:26.000000', NULL, NULL, NULL, NULL, NULL),
(856, 1100, 204, '2024-04-18 11:31:28.000000', 'Pat MengEang', 330, '2024-04-18 11:31:28.000000', 330, 'Pat MengEang', '2024-04-18 11:31:28.000000', NULL, NULL, NULL, NULL, NULL),
(857, 330, 224, '2024-04-22 09:43:20.000000', 'Pat MengEang', 330, '2024-04-22 09:43:20.000000', 330, 'Pat MengEang', '2024-04-22 09:43:20.000000', NULL, NULL, NULL, NULL, NULL),
(858, 1066, 226, '2024-04-22 16:38:34.000000', 'Admin', 1, '2024-04-22 16:38:34.000000', 1, 'Admin', '2024-04-22 16:38:34.000000', NULL, NULL, NULL, NULL, NULL),
(859, 1066, 227, '2024-04-22 16:38:53.000000', 'Admin', 1, '2024-04-22 16:38:53.000000', 1, 'Admin', '2024-04-22 16:38:53.000000', NULL, NULL, NULL, NULL, NULL),
(860, 1120, 202, '2024-04-23 12:49:15.000000', 'Pat MengEang', 330, '2024-04-23 12:49:15.000000', 330, 'Pat MengEang', '2024-04-23 12:49:15.000000', NULL, NULL, NULL, NULL, NULL),
(862, 1120, 204, '2024-04-23 12:49:17.000000', 'Pat MengEang', 330, '2024-04-23 12:49:17.000000', 330, 'Pat MengEang', '2024-04-23 12:49:17.000000', NULL, NULL, NULL, NULL, NULL),
(863, 1120, 230, '2024-04-23 13:01:10.000000', 'Admin', 1, '2024-04-23 13:01:10.000000', 1, 'Admin', '2024-04-23 13:01:10.000000', NULL, NULL, NULL, NULL, NULL),
(864, 1120, 227, '2024-04-23 13:01:12.000000', 'Admin', 1, '2024-04-23 13:01:12.000000', 1, 'Admin', '2024-04-23 13:01:12.000000', NULL, NULL, NULL, NULL, NULL),
(865, 330, 226, '2024-04-27 10:11:34.000000', 'Pat MengEang', 330, '2024-04-27 10:11:34.000000', 330, 'Pat MengEang', '2024-04-27 10:11:34.000000', NULL, NULL, NULL, NULL, NULL),
(866, 330, 227, '2024-04-27 10:11:35.000000', 'Pat MengEang', 330, '2024-04-27 10:11:35.000000', 330, 'Pat MengEang', '2024-04-27 10:11:35.000000', NULL, NULL, NULL, NULL, NULL),
(867, 330, 228, '2024-04-27 10:11:36.000000', 'Pat MengEang', 330, '2024-04-27 10:11:36.000000', 330, 'Pat MengEang', '2024-04-27 10:11:36.000000', NULL, NULL, NULL, NULL, NULL),
(868, 330, 229, '2024-04-27 10:11:37.000000', 'Pat MengEang', 330, '2024-04-27 10:11:37.000000', 330, 'Pat MengEang', '2024-04-27 10:11:37.000000', NULL, NULL, NULL, NULL, NULL),
(869, 330, 230, '2024-04-27 10:11:38.000000', 'Pat MengEang', 330, '2024-04-27 10:11:38.000000', 330, 'Pat MengEang', '2024-04-27 10:11:38.000000', NULL, NULL, NULL, NULL, NULL),
(870, 330, 225, '2024-04-27 10:12:00.000000', 'Pat MengEang', 330, '2024-04-27 10:12:00.000000', 330, 'Pat MengEang', '2024-04-27 10:12:00.000000', NULL, NULL, NULL, NULL, NULL),
(871, 1137, 202, '2024-04-29 13:41:26.000000', 'Punlork', 705, '2024-04-29 13:41:26.000000', 705, 'Punlork', '2024-04-29 13:41:26.000000', NULL, NULL, NULL, NULL, NULL),
(872, 1137, 203, '2024-04-29 13:41:28.000000', 'Punlork', 705, '2024-04-29 13:41:28.000000', 705, 'Punlork', '2024-04-29 13:41:28.000000', NULL, NULL, NULL, NULL, NULL),
(873, 1137, 204, '2024-04-29 13:41:29.000000', 'Punlork', 705, '2024-04-29 13:41:29.000000', 705, 'Punlork', '2024-04-29 13:41:29.000000', NULL, NULL, NULL, NULL, NULL),
(874, 1137, 208, '2024-04-29 13:41:57.000000', 'Punlork', 705, '2024-04-29 13:41:57.000000', 705, 'Punlork', '2024-04-29 13:41:57.000000', NULL, NULL, NULL, NULL, NULL),
(875, 1137, 206, '2024-04-29 13:42:20.000000', 'Punlork', 705, '2024-04-29 13:42:20.000000', 705, 'Punlork', '2024-04-29 13:42:20.000000', NULL, NULL, NULL, NULL, NULL),
(876, 1137, 201, '2024-04-30 08:16:32.000000', 'Punlork', 705, '2024-04-30 08:16:32.000000', 705, 'Punlork', '2024-04-30 08:16:32.000000', NULL, NULL, NULL, NULL, NULL),
(877, 1137, 209, '2024-04-30 08:16:34.000000', 'Punlork', 705, '2024-04-30 08:16:34.000000', 705, 'Punlork', '2024-04-30 08:16:34.000000', NULL, NULL, NULL, NULL, NULL),
(878, 1100, 203, '2024-05-03 15:14:49.000000', 'Punlork', 705, '2024-05-03 15:14:49.000000', 705, 'Punlork', '2024-05-03 15:14:49.000000', NULL, NULL, NULL, NULL, NULL),
(884, 772, 203, '2024-05-03 15:19:03.000000', 'Punlork', 705, '2024-05-03 15:19:03.000000', 705, 'Punlork', '2024-05-03 15:19:03.000000', NULL, NULL, NULL, NULL, NULL),
(885, 986, 219, '2024-05-05 10:44:36.000000', 'Punlork', 705, '2024-05-05 10:44:36.000000', 705, 'Punlork', '2024-05-05 10:44:36.000000', NULL, NULL, NULL, NULL, NULL),
(886, 986, 205, '2024-05-05 10:45:13.000000', 'Punlork', 705, '2024-05-05 10:45:13.000000', 705, 'Punlork', '2024-05-05 10:45:13.000000', NULL, NULL, NULL, NULL, NULL),
(887, 1163, 201, '2024-05-07 13:25:25.000000', 'Pat MengEang', 330, '2024-05-07 13:25:25.000000', 330, 'Pat MengEang', '2024-05-07 13:25:25.000000', NULL, NULL, NULL, NULL, NULL),
(888, 1163, 202, '2024-05-07 13:25:26.000000', 'Pat MengEang', 330, '2024-05-07 13:25:26.000000', 330, 'Pat MengEang', '2024-05-07 13:25:26.000000', NULL, NULL, NULL, NULL, NULL),
(889, 1163, 204, '2024-05-07 13:25:28.000000', 'Pat MengEang', 330, '2024-05-07 13:25:28.000000', 330, 'Pat MengEang', '2024-05-07 13:25:28.000000', NULL, NULL, NULL, NULL, NULL),
(890, 1163, 205, '2024-05-07 13:25:31.000000', 'Pat MengEang', 330, '2024-05-07 13:25:31.000000', 330, 'Pat MengEang', '2024-05-07 13:25:31.000000', NULL, NULL, NULL, NULL, NULL),
(891, 1163, 206, '2024-05-07 13:25:32.000000', 'Pat MengEang', 330, '2024-05-07 13:25:32.000000', 330, 'Pat MengEang', '2024-05-07 13:25:32.000000', NULL, NULL, NULL, NULL, NULL),
(892, 1163, 213, '2024-05-07 13:25:35.000000', 'Pat MengEang', 330, '2024-05-07 13:25:35.000000', 330, 'Pat MengEang', '2024-05-07 13:25:35.000000', NULL, NULL, NULL, NULL, NULL),
(893, 1163, 219, '2024-05-07 13:25:45.000000', 'Pat MengEang', 330, '2024-05-07 13:25:45.000000', 330, 'Pat MengEang', '2024-05-07 13:25:45.000000', NULL, NULL, NULL, NULL, NULL),
(895, 1164, 201, '2024-05-07 14:35:57.000000', 'Pat MengEang', 330, '2024-05-07 14:35:57.000000', 330, 'Pat MengEang', '2024-05-07 14:35:57.000000', NULL, NULL, NULL, NULL, NULL),
(896, 1164, 205, '2024-05-07 14:36:11.000000', 'Pat MengEang', 330, '2024-05-07 14:36:11.000000', 330, 'Pat MengEang', '2024-05-07 14:36:11.000000', NULL, NULL, NULL, NULL, NULL),
(897, 1164, 206, '2024-05-07 14:36:12.000000', 'Pat MengEang', 330, '2024-05-07 14:36:12.000000', 330, 'Pat MengEang', '2024-05-07 14:36:12.000000', NULL, NULL, NULL, NULL, NULL),
(898, 1164, 219, '2024-05-07 14:36:36.000000', 'Pat MengEang', 330, '2024-05-07 14:36:36.000000', 330, 'Pat MengEang', '2024-05-07 14:36:36.000000', NULL, NULL, NULL, NULL, NULL),
(899, 1164, 213, '2024-05-07 14:36:44.000000', 'Pat MengEang', 330, '2024-05-07 14:36:44.000000', 330, 'Pat MengEang', '2024-05-07 14:36:44.000000', NULL, NULL, NULL, NULL, NULL),
(900, 1053, 219, '2024-05-14 13:39:09.000000', 'Punlork', 705, '2024-05-14 13:39:09.000000', 705, 'Punlork', '2024-05-14 13:39:09.000000', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `um_user_permissions`
--

CREATE TABLE `um_user_permissions` (
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `start_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_date` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `id` int(10) UNSIGNED NOT NULL,
  `access_type` varchar(15) DEFAULT NULL COMMENT 'access_type = "role | user". If access_type = "role" means user can access the module or permission or app because he or she in particular role',
  `branch_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `action_name` varchar(35) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `um_user_permissions`
--

INSERT INTO `um_user_permissions` (`user_id`, `permission_id`, `role_id`, `start_date`, `create_date`, `create_uid`, `create_user`, `update_date`, `update_uid`, `update_user`, `id`, `access_type`, `branch_id`, `created_at`, `updated_at`, `action_name`) VALUES
(1, 100, NULL, '2023-11-20 02:57:34.000000', '2023-11-20 02:57:34.000000', 1, 'Admin', '2023-11-20 02:57:34.000000', 1, 'Admin', 1, NULL, NULL, NULL, NULL, NULL),
(314, 111, NULL, '2023-11-23 03:25:45.000000', '2023-11-23 03:25:45.000000', 314, 'Lilay09', '2023-11-23 03:25:45.000000', 314, 'Lilay09', 23, NULL, NULL, NULL, NULL, NULL),
(314, 100, NULL, '2023-11-23 03:27:06.000000', '2023-11-23 03:27:06.000000', 314, 'Lilay09', '2023-11-23 03:27:06.000000', 314, 'Lilay09', 26, NULL, NULL, NULL, NULL, NULL),
(314, 114, NULL, '2023-11-23 03:31:06.000000', '2023-11-23 03:31:06.000000', 1, 'Admin', '2023-11-23 03:31:06.000000', 1, 'Admin', 27, NULL, NULL, NULL, NULL, NULL),
(314, 115, NULL, '2023-11-23 03:33:54.000000', '2023-11-23 03:33:54.000000', 1, 'Admin', '2023-11-23 03:33:54.000000', 1, 'Admin', 28, NULL, NULL, NULL, NULL, NULL),
(1231, 302, 42, '2024-07-13 07:13:37.000000', '2024-07-13 07:13:37.000000', 1, 'Owner Admin', '2024-07-13 07:13:37.000000', 1, 'Owner Admin', 593, NULL, NULL, NULL, NULL, NULL),
(1233, 302, 42, '2024-07-13 07:13:37.000000', '2024-07-13 07:13:37.000000', 1, 'Owner Admin', '2024-07-13 07:13:37.000000', 1, 'Owner Admin', 594, NULL, NULL, NULL, NULL, NULL),
(1231, 303, 42, '2024-07-13 07:30:50.000000', '2024-07-13 07:30:50.000000', 1, 'Owner Admin', '2024-07-13 07:30:50.000000', 1, 'Owner Admin', 595, NULL, NULL, NULL, NULL, NULL),
(1233, 303, 42, '2024-07-13 07:30:50.000000', '2024-07-13 07:30:50.000000', 1, 'Owner Admin', '2024-07-13 07:30:50.000000', 1, 'Owner Admin', 596, NULL, NULL, NULL, NULL, NULL),
(1231, 305, 42, '2024-07-13 09:51:24.000000', '2024-07-13 09:51:24.000000', 1231, 'Chan Na Rith', '2024-07-13 09:51:24.000000', 1231, 'Chan Na Rith', 597, NULL, NULL, NULL, NULL, NULL),
(1233, 305, 42, '2024-07-13 09:51:24.000000', '2024-07-13 09:51:24.000000', 1231, 'Chan Na Rith', '2024-07-13 09:51:24.000000', 1231, 'Chan Na Rith', 598, NULL, NULL, NULL, NULL, NULL),
(1231, 311, 42, '2024-07-13 10:54:31.000000', '2024-07-13 10:54:31.000000', 1, 'Owner Admin', '2024-07-13 10:54:31.000000', 1, 'Owner Admin', 599, NULL, NULL, NULL, NULL, NULL),
(1233, 311, 42, '2024-07-13 10:54:31.000000', '2024-07-13 10:54:31.000000', 1, 'Owner Admin', '2024-07-13 10:54:31.000000', 1, 'Owner Admin', 600, NULL, NULL, NULL, NULL, NULL),
(1231, 274, 42, '2024-07-13 16:24:11.000000', '2024-07-13 16:24:11.000000', 1, 'Owner Admin', '2024-07-13 16:24:11.000000', 1, 'Owner Admin', 601, NULL, NULL, NULL, NULL, NULL),
(1233, 274, 42, '2024-07-13 16:24:11.000000', '2024-07-13 16:24:11.000000', 1, 'Owner Admin', '2024-07-13 16:24:11.000000', 1, 'Owner Admin', 602, NULL, NULL, NULL, NULL, NULL),
(1231, 221, 42, '2024-07-13 16:24:12.000000', '2024-07-13 16:24:12.000000', 1, 'Owner Admin', '2024-07-13 16:24:12.000000', 1, 'Owner Admin', 603, NULL, NULL, NULL, NULL, NULL),
(1233, 221, 42, '2024-07-13 16:24:12.000000', '2024-07-13 16:24:12.000000', 1, 'Owner Admin', '2024-07-13 16:24:12.000000', 1, 'Owner Admin', 604, NULL, NULL, NULL, NULL, NULL),
(1231, 227, 42, '2024-07-13 16:24:13.000000', '2024-07-13 16:24:13.000000', 1, 'Owner Admin', '2024-07-13 16:24:13.000000', 1, 'Owner Admin', 605, NULL, NULL, NULL, NULL, NULL),
(1233, 227, 42, '2024-07-13 16:24:13.000000', '2024-07-13 16:24:13.000000', 1, 'Owner Admin', '2024-07-13 16:24:13.000000', 1, 'Owner Admin', 606, NULL, NULL, NULL, NULL, NULL),
(1231, 233, 42, '2024-07-13 16:24:17.000000', '2024-07-13 16:24:17.000000', 1, 'Owner Admin', '2024-07-13 16:24:17.000000', 1, 'Owner Admin', 607, NULL, NULL, NULL, NULL, NULL),
(1233, 233, 42, '2024-07-13 16:24:17.000000', '2024-07-13 16:24:17.000000', 1, 'Owner Admin', '2024-07-13 16:24:17.000000', 1, 'Owner Admin', 608, NULL, NULL, NULL, NULL, NULL),
(1231, 262, 42, '2024-07-14 08:52:19.000000', '2024-07-14 08:52:19.000000', 1, 'Owner Admin', '2024-07-14 08:52:19.000000', 1, 'Owner Admin', 609, NULL, NULL, NULL, NULL, NULL),
(1233, 262, 42, '2024-07-14 08:52:19.000000', '2024-07-14 08:52:19.000000', 1, 'Owner Admin', '2024-07-14 08:52:19.000000', 1, 'Owner Admin', 610, NULL, NULL, NULL, NULL, NULL),
(1231, 259, 42, '2024-07-14 08:52:20.000000', '2024-07-14 08:52:20.000000', 1, 'Owner Admin', '2024-07-14 08:52:20.000000', 1, 'Owner Admin', 611, NULL, NULL, NULL, NULL, NULL),
(1233, 259, 42, '2024-07-14 08:52:20.000000', '2024-07-14 08:52:20.000000', 1, 'Owner Admin', '2024-07-14 08:52:20.000000', 1, 'Owner Admin', 612, NULL, NULL, NULL, NULL, NULL),
(1231, 258, 42, '2024-07-14 08:52:20.000000', '2024-07-14 08:52:20.000000', 1, 'Owner Admin', '2024-07-14 08:52:20.000000', 1, 'Owner Admin', 613, NULL, NULL, NULL, NULL, NULL),
(1233, 258, 42, '2024-07-14 08:52:20.000000', '2024-07-14 08:52:20.000000', 1, 'Owner Admin', '2024-07-14 08:52:20.000000', 1, 'Owner Admin', 614, NULL, NULL, NULL, NULL, NULL),
(1, 341, 1, '2024-12-22 12:19:22.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 615, NULL, NULL, '2024-12-22 12:19:22', '2024-12-22 12:19:22', 'primary'),
(1, 342, 1, '2024-12-22 12:19:23.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 616, NULL, NULL, '2024-12-22 12:19:23', '2024-12-22 12:19:23', 'primary'),
(1, 343, 1, '2024-12-22 12:22:54.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 617, NULL, NULL, '2024-12-22 12:22:54', '2024-12-22 12:22:54', 'primary'),
(1, 340, 1, '2024-12-22 16:04:07.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 618, NULL, NULL, '2024-12-22 16:04:07', '2024-12-22 16:04:07', 'primary'),
(1, 206, 1, '2024-12-23 07:43:18.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 620, NULL, NULL, '2024-12-23 07:43:18', '2024-12-23 07:43:18', 'primary'),
(1, 207, 1, '2024-12-23 07:43:19.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 621, NULL, NULL, '2024-12-23 07:43:19', '2024-12-23 07:43:19', 'primary'),
(1, 201, 43, '2025-02-12 17:04:55.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 622, NULL, NULL, '2025-02-12 17:04:55', '2025-02-12 17:04:55', 'primary'),
(1234, 201, 43, '2025-02-12 17:04:55.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 623, NULL, NULL, '2025-02-12 17:04:55', '2025-02-12 17:04:55', 'primary'),
(1, 203, 43, '2025-02-12 17:04:56.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 624, NULL, NULL, '2025-02-12 17:04:56', '2025-02-12 17:04:56', 'primary'),
(1234, 203, 43, '2025-02-12 17:04:56.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 625, NULL, NULL, '2025-02-12 17:04:56', '2025-02-12 17:04:56', 'primary'),
(1, 518, 43, '2025-02-19 04:31:36.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 626, NULL, NULL, '2025-02-19 04:31:36', '2025-02-19 04:31:36', 'primary'),
(1234, 518, 43, '2025-02-19 04:31:36.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 627, NULL, NULL, '2025-02-19 04:31:36', '2025-02-19 04:31:36', 'primary'),
(1, 522, 43, '2025-02-19 04:31:38.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 628, NULL, NULL, '2025-02-19 04:31:38', '2025-02-19 04:31:38', 'primary'),
(1234, 522, 43, '2025-02-19 04:31:38.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 629, NULL, NULL, '2025-02-19 04:31:38', '2025-02-19 04:31:38', 'primary'),
(1, 520, 43, '2025-02-19 04:31:41.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 630, NULL, NULL, '2025-02-19 04:31:41', '2025-02-19 04:31:41', 'print'),
(1234, 520, 43, '2025-02-19 04:31:41.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 631, NULL, NULL, '2025-02-19 04:31:41', '2025-02-19 04:31:41', 'print'),
(1, 523, 43, '2025-02-19 04:39:56.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 632, NULL, NULL, '2025-02-19 04:39:56', '2025-02-19 04:39:56', 'primary'),
(1234, 523, 43, '2025-02-19 04:39:56.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 633, NULL, NULL, '2025-02-19 04:39:56', '2025-02-19 04:39:56', 'primary'),
(1, 519, 43, '2025-02-19 04:39:57.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 634, NULL, NULL, '2025-02-19 04:39:57', '2025-02-19 04:39:57', 'primary'),
(1234, 519, 43, '2025-02-19 04:39:57.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 635, NULL, NULL, '2025-02-19 04:39:57', '2025-02-19 04:39:57', 'primary'),
(1, 524, 43, '2025-02-19 04:39:58.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 636, NULL, NULL, '2025-02-19 04:39:58', '2025-02-19 04:39:58', 'primary'),
(1234, 524, 43, '2025-02-19 04:39:58.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 637, NULL, NULL, '2025-02-19 04:39:58', '2025-02-19 04:39:58', 'primary'),
(1, 521, 1, '2025-02-21 06:24:47.000000', NULL, 1, 'Admin', NULL, 1, 'Admin', 638, NULL, NULL, '2025-02-21 06:24:47', '2025-02-21 06:24:47', 'primary');

-- --------------------------------------------------------

--
-- Table structure for table `um_user_roles`
--

CREATE TABLE `um_user_roles` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `is_primary_role` tinyint(4) NOT NULL DEFAULT 0,
  `start_date` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `create_user` varchar(150) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_date` timestamp NULL DEFAULT NULL,
  `id` int(11) NOT NULL,
  `update_date` timestamp NULL DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(100) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `um_user_roles`
--

INSERT INTO `um_user_roles` (`user_id`, `role_id`, `is_primary_role`, `start_date`, `create_uid`, `create_user`, `created_at`, `create_date`, `id`, `update_date`, `update_uid`, `update_user`, `branch_id`, `updated_at`) VALUES
(1, 1, 0, '2024-08-07 15:02:23', 1, 'Admin', '2024-08-04 04:23:50', NULL, 12, NULL, 1, 'Admin', NULL, '2024-08-07 15:02:23'),
(1, 43, 1, '2024-08-12 04:23:31', 1, 'Admin', '2024-08-12 04:20:44', NULL, 13, NULL, 1, 'Admin', NULL, '2024-08-12 04:23:31');

-- --------------------------------------------------------

--
-- Table structure for table `um_user_sessions`
--

CREATE TABLE `um_user_sessions` (
  `id` int(10) UNSIGNED NOT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `app_id` varchar(50) NOT NULL,
  `login_name` varchar(255) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `start_time` timestamp NULL DEFAULT NULL,
  `last_active_time` timestamp NULL DEFAULT NULL,
  `session_id` varchar(150) DEFAULT NULL,
  `csrf_code` varchar(150) DEFAULT NULL,
  `access_token` varchar(800) DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL COMMENT 'status={online,offline',
  `lang` varchar(50) DEFAULT 'en',
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `um_worklocations`
--

CREATE TABLE `um_worklocations` (
  `id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `company_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL COMMENT 'Location name in Latin',
  `name_native` varchar(150) NOT NULL COMMENT 'location name in Khmer',
  `location_type` varchar(35) NOT NULL DEFAULT 'branch' COMMENT 'location_type ={branch,campus,head branch}',
  `location_map` varchar(200) DEFAULT NULL COMMENT 'Google map location',
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_branches`
--

CREATE TABLE `user_branches` (
  `user_id` int(11) NOT NULL,
  `com_branch_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `create_uid` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_types`
--

CREATE TABLE `vendor_types` (
  `id` int(11) NOT NULL,
  `description` varchar(100) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `updated_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_user` varchar(50) DEFAULT NULL,
  `created_at` timestamp(6) NULL DEFAULT NULL ON UPDATE current_timestamp(6),
  `create_uid` int(11) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendor_types`
--

INSERT INTO `vendor_types` (`id`, `description`, `update_uid`, `update_user`, `updated_at`, `create_user`, `created_at`, `create_uid`, `branch_id`, `subs_id`) VALUES
(1, 'Local', 1, 'Samsethy', '2024-07-27 07:21:42.610474', NULL, '2024-07-27 07:21:42.610474', NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(2, 'Foreign', 1, 'Samsethy', '2024-07-27 07:21:42.610474', NULL, '2024-07-27 07:21:42.610474', NULL, NULL, 0x1f70f792e749483492d8830538cc77e1),
(4, 'New oneDD', 1, 'Samsethy', '2024-07-27 07:21:42.610474', 'Samsethy', '2024-07-27 07:21:42.610474', 1, 1, 0x1f70f792e749483492d8830538cc77e1),
(14, 'ggg', NULL, NULL, '2024-07-27 07:21:42.610474', 'Samsethy', '2024-07-27 07:21:42.610474', 1, 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `wallet_accounts`
--

CREATE TABLE `wallet_accounts` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `account_type` varchar(100) DEFAULT NULL,
  `account_number` varchar(100) DEFAULT NULL,
  `balance` decimal(16,2) DEFAULT 0.00,
  `last_balance_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `currency` varchar(10) DEFAULT NULL,
  `trx_id` binary(16) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wallet_accounts`
--

INSERT INTO `wallet_accounts` (`id`, `emp_id`, `account_type`, `account_number`, `balance`, `last_balance_date`, `currency`, `trx_id`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 1, 'Wallet', '00001001', 4000000.00, '2024-12-04 17:00:00', 'KHR', 0x5733d128579d4e8a87025dad3affd022, '2024-11-19 05:01:50', '2024-12-13 16:57:22', '2024-11-19 05:01:50', '2024-11-19 05:01:50', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 2, 'Wallet', '00001002', 0.00, '2024-12-03 17:00:00', 'KHR', 0x53f377d02fdc4665bd2b9eedf03ec672, '2024-11-19 05:05:43', '2024-11-19 05:05:43', '2024-11-19 05:05:43', '2024-11-19 05:05:43', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 3, 'Wallet', '00001003', 0.00, '2024-12-03 17:00:00', 'KHR', 0x58c0b938bda24601bc45b65c4b322df7, '2024-11-19 05:05:58', '2024-11-19 05:05:58', '2024-11-19 05:05:58', '2024-11-19 05:05:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 4, 'Wallet', '00001004', 0.00, '2024-11-19 05:06:07', 'KHR', NULL, '2024-11-19 05:06:07', '2024-11-19 05:06:07', '2024-11-19 05:06:07', '2024-11-19 05:06:07', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 5, 'Wallet', '00002005', 1000000.00, '2024-12-04 17:00:00', 'KHR', 0x42854b4f2966403e891f6588a91f4a18, '2024-11-19 05:06:21', '2024-11-19 05:06:21', '2024-11-19 05:06:21', '2024-11-19 05:06:21', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 6, 'Wallet', '00001006', 0.00, '2024-11-19 05:07:10', 'KHR', NULL, '2024-11-19 05:07:10', '2024-11-19 05:07:10', '2024-11-19 05:07:10', '2024-11-19 05:07:10', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(7, 7, 'Wallet', '00001007', 0.00, '2024-11-19 05:07:36', 'KHR', NULL, '2024-11-19 05:07:36', '2024-11-19 05:07:36', '2024-11-19 05:07:36', '2024-11-19 05:07:36', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(8, 8, 'Wallet', '00001008', 0.00, '2024-11-19 05:07:48', 'KHR', NULL, '2024-11-19 05:07:48', '2024-11-19 05:07:48', '2024-11-19 05:07:48', '2024-11-19 05:07:48', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(9, 9, 'Wallet', '00001009', 0.00, '2024-11-19 05:08:03', 'KHR', NULL, '2024-11-19 05:08:03', '2024-11-19 05:08:03', '2024-11-19 05:08:03', '2024-11-19 05:08:03', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(10, 10, 'Wallet', '00001010', 0.00, '2024-11-19 05:08:13', 'KHR', NULL, '2024-11-19 05:08:13', '2024-11-19 05:08:13', '2024-11-19 05:08:13', '2024-11-19 05:08:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(11, 11, 'Wallet', '00001011', 0.00, '2024-11-19 05:08:24', 'KHR', NULL, '2024-11-19 05:08:24', '2024-11-19 05:08:24', '2024-11-19 05:08:24', '2024-11-19 05:08:24', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(12, 12, 'Wallet', '0000100180', 0.00, '2024-11-29 02:51:58', 'KHR', NULL, '2024-11-29 02:51:58', '2024-11-29 02:51:58', '2024-11-29 02:51:58', '2024-11-29 02:51:58', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

-- --------------------------------------------------------

--
-- Table structure for table `warnings`
--

CREATE TABLE `warnings` (
  `id` int(10) UNSIGNED NOT NULL,
  `emp_id` int(11) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `issues` varchar(250) DEFAULT NULL,
  `promises` varchar(100) DEFAULT NULL,
  `warning` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob NOT NULL,
  `action_id` int(11) DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `permission_details` varchar(255) DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `warnings`
--

INSERT INTO `warnings` (`id`, `emp_id`, `position`, `issues`, `promises`, `warning`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`, `action_id`, `start_date`, `end_date`, `permission_details`, `remarks`) VALUES
(1, 1, '1', 'Come to work late every day', 'dont come late again', '1', '2024-10-08 04:32:26', '2024-10-08 04:32:26', '2024-10-08 04:32:26', '2024-10-08 04:32:26', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(2, 2, '2', 'waste time', 'must change this habit', '1', '2024-10-08 04:33:10', '2024-10-08 04:33:10', '2024-10-08 04:33:10', '2024-10-08 04:33:10', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(3, 3, '3', 'sleep during working', 'dont sleep during working again', '1', '2024-10-08 04:33:47', '2024-10-08 04:33:47', '2024-10-08 04:33:47', '2024-10-08 04:33:47', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(4, 4, '4', 'dont listen to other', 'improve this habit', '1', '2024-10-08 04:34:59', '2024-10-08 04:34:59', '2024-10-08 04:34:59', '2024-10-08 04:34:59', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(5, 5, '5', 'sleep during working', 'dont come late again', '1', '2024-10-08 04:35:43', '2024-10-08 04:35:43', '2024-10-08 04:35:43', '2024-10-08 04:35:43', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(6, 6, '6', 'dont listen to other', 'must listen to other', '1', '2024-10-08 04:36:14', '2024-10-08 04:36:14', '2024-10-08 04:36:14', '2024-10-08 04:36:14', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(7, 7, '7', 'sleep during working', 'dont sleep during working', '1', '2024-10-08 04:37:05', '2024-10-08 04:37:05', '2024-10-08 04:37:05', '2024-10-08 04:37:05', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(8, 8, '8', 'sleep during working times', 'dont do like this again', '1', '2024-10-08 04:37:56', '2024-10-08 04:37:56', '2024-10-08 04:37:56', '2024-10-08 04:37:56', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL),
(9, 9, '2', 'low time management', 'improve it', '1', '2024-10-08 04:39:26', '2024-10-08 04:39:26', '2024-10-08 04:39:26', '2024-10-08 04:39:26', NULL, NULL, NULL, NULL, NULL, 0x1f70f792e749483492d8830538cc77e1, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `warning_types`
--

CREATE TABLE `warning_types` (
  `id` int(11) NOT NULL,
  `name` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `warning_types`
--

INSERT INTO `warning_types` (`id`, `name`) VALUES
(1, 'First Warning'),
(2, 'Second Warning');

-- --------------------------------------------------------

--
-- Table structure for table `work_shifts`
--

CREATE TABLE `work_shifts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `create_uid` int(11) DEFAULT NULL,
  `update_uid` int(11) DEFAULT NULL,
  `create_user` varchar(50) DEFAULT NULL,
  `update_user` varchar(50) DEFAULT NULL,
  `branch_id` int(11) DEFAULT NULL,
  `subs_id` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `work_shifts`
--

INSERT INTO `work_shifts` (`id`, `name`, `created_at`, `updated_at`, `create_date`, `update_date`, `create_uid`, `update_uid`, `create_user`, `update_user`, `branch_id`, `subs_id`) VALUES
(1, 'Shift_A', '2024-11-20 06:06:56', '2024-11-20 06:06:56', '2024-11-20 06:06:56', '2024-11-20 06:06:56', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(2, 'Shift_B', '2024-11-20 06:07:04', '2024-11-20 06:07:04', '2024-11-20 06:07:04', '2024-11-20 06:07:04', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(3, 'Shift_C', '2024-11-20 06:07:13', '2024-11-20 06:07:13', '2024-11-20 06:07:13', '2024-11-20 06:07:13', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(4, 'Shift_D', '2024-11-20 06:07:19', '2024-11-20 06:07:19', '2024-11-20 06:07:19', '2024-11-20 06:07:19', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(5, 'Shift_E', '2024-11-20 09:19:07', '2024-11-20 09:19:07', '2024-11-20 09:19:07', '2024-11-20 09:19:07', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(6, 'Shift_F', '2024-11-21 03:07:20', '2024-11-21 03:07:40', '2024-11-21 03:07:20', '2024-11-21 03:07:20', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1),
(7, 'we_', '2024-11-25 03:31:28', '2024-11-25 03:31:28', '2024-11-25 03:31:28', '2024-11-25 03:31:28', 1, 1, 'Admin', 'Admin', 1, 0x1f70f792e749483492d8830538cc77e1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absences`
--
ALTER TABLE `absences`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `benefits`
--
ALTER TABLE `benefits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `benefit_categories`
--
ALTER TABLE `benefit_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `benefit_category`
--
ALTER TABLE `benefit_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `benefit_disbursements`
--
ALTER TABLE `benefit_disbursements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `benefit_disburse_policies`
--
ALTER TABLE `benefit_disburse_policies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `branch_changes`
--
ALTER TABLE `branch_changes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `check_points`
--
ALTER TABLE `check_points`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `check_point_categories`
--
ALTER TABLE `check_point_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `document_types`
--
ALTER TABLE `document_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `edu_levels`
--
ALTER TABLE `edu_levels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees_bonus`
--
ALTER TABLE `employees_bonus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_code_control`
--
ALTER TABLE `employee_code_control`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_Log`
--
ALTER TABLE `employee_Log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_statuses`
--
ALTER TABLE `employee_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_attendances`
--
ALTER TABLE `emp_attendances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_benefits`
--
ALTER TABLE `emp_benefits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_bonuses`
--
ALTER TABLE `emp_bonuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_branches`
--
ALTER TABLE `emp_branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_documents`
--
ALTER TABLE `emp_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_educations`
--
ALTER TABLE `emp_educations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_events`
--
ALTER TABLE `emp_events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_experiences`
--
ALTER TABLE `emp_experiences`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_life_insurances`
--
ALTER TABLE `emp_life_insurances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_movements`
--
ALTER TABLE `emp_movements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_positions`
--
ALTER TABLE `emp_positions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_promotions`
--
ALTER TABLE `emp_promotions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_salary_histories`
--
ALTER TABLE `emp_salary_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_seniorities`
--
ALTER TABLE `emp_seniorities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_skills`
--
ALTER TABLE `emp_skills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_warnings`
--
ALTER TABLE `emp_warnings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_work_shifts`
--
ALTER TABLE `emp_work_shifts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_impacts`
--
ALTER TABLE `event_impacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `exchange_rates`
--
ALTER TABLE `exchange_rates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `exit_forms`
--
ALTER TABLE `exit_forms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `exit_form_items`
--
ALTER TABLE `exit_form_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `experience`
--
ALTER TABLE `experience`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ext_partners`
--
ALTER TABLE `ext_partners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_tracks`
--
ALTER TABLE `general_tracks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `holidays`
--
ALTER TABLE `holidays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `holiday_types`
--
ALTER TABLE `holiday_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `imported_files`
--
ALTER TABLE `imported_files`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job_levels`
--
ALTER TABLE `job_levels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leaves`
--
ALTER TABLE `leaves`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leave_changes`
--
ALTER TABLE `leave_changes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leave_statuses`
--
ALTER TABLE `leave_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leave_types`
--
ALTER TABLE `leave_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `loc_cities`
--
ALTER TABLE `loc_cities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `loc_cities_country_id_foreign` (`country_id`);

--
-- Indexes for table `loc_communes`
--
ALTER TABLE `loc_communes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `loc_communes_country_id_foreign` (`country_id`),
  ADD KEY `loc_communes_city_id_foreign` (`city_id`),
  ADD KEY `loc_communes_district_id_foreign` (`district_id`);

--
-- Indexes for table `loc_countries`
--
ALTER TABLE `loc_countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `loc_districts`
--
ALTER TABLE `loc_districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `loc_districts_city_id_foreign` (`city_id`);

--
-- Indexes for table `loc_villages`
--
ALTER TABLE `loc_villages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_reads`
--
ALTER TABLE `notification_reads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notif_categories`
--
ALTER TABLE `notif_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organizations`
--
ALTER TABLE `organizations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `os_shipment_code_control`
--
ALTER TABLE `os_shipment_code_control`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `os_suppliers`
--
ALTER TABLE `os_suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `os_supplier_bills`
--
ALTER TABLE `os_supplier_bills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll_disbursements`
--
ALTER TABLE `payroll_disbursements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll_list`
--
ALTER TABLE `payroll_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll_list_benefits`
--
ALTER TABLE `payroll_list_benefits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll_list_DEL`
--
ALTER TABLE `payroll_list_DEL`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `persons`
--
ALTER TABLE `persons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pmt_status`
--
ALTER TABLE `pmt_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prepaid_trans`
--
ALTER TABLE `prepaid_trans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `price_list_names`
--
ALTER TABLE `price_list_names`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `promotion_tracks`
--
ALTER TABLE `promotion_tracks`
  ADD PRIMARY KEY (`promo_id`);

--
-- Indexes for table `referals`
--
ALTER TABLE `referals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `referrals`
--
ALTER TABLE `referrals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rejoins`
--
ALTER TABLE `rejoins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `resignations`
--
ALTER TABLE `resignations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `salary_histories`
--
ALTER TABLE `salary_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sender_business_types`
--
ALTER TABLE `sender_business_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sender_classes`
--
ALTER TABLE `sender_classes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sender_code_control`
--
ALTER TABLE `sender_code_control`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sender_price_list`
--
ALTER TABLE `sender_price_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sender_statuses`
--
ALTER TABLE `sender_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sender_type`
--
ALTER TABLE `sender_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seniority`
--
ALTER TABLE `seniority`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings_invoice_currency`
--
ALTER TABLE `settings_invoice_currency`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings_number`
--
ALTER TABLE `settings_number`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings_string`
--
ALTER TABLE `settings_string`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shifts`
--
ALTER TABLE `shifts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shift_details`
--
ALTER TABLE `shift_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_media`
--
ALTER TABLE `social_media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staffs`
--
ALTER TABLE `staffs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff_benefits`
--
ALTER TABLE `staff_benefits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tax_allowances`
--
ALTER TABLE `tax_allowances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tax_brackets`
--
ALTER TABLE `tax_brackets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_applications`
--
ALTER TABLE `um_applications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_app_admins`
--
ALTER TABLE `um_app_admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_app_modules`
--
ALTER TABLE `um_app_modules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_branches`
--
ALTER TABLE `um_branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_customers`
--
ALTER TABLE `um_customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_invoices`
--
ALTER TABLE `um_invoices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_linked_users`
--
ALTER TABLE `um_linked_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_permissions`
--
ALTER TABLE `um_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_plans`
--
ALTER TABLE `um_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_roles`
--
ALTER TABLE `um_roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_role_apps`
--
ALTER TABLE `um_role_apps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_role_groups`
--
ALTER TABLE `um_role_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_role_modules`
--
ALTER TABLE `um_role_modules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_role_permissions`
--
ALTER TABLE `um_role_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_sessions`
--
ALTER TABLE `um_sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_subs_apps`
--
ALTER TABLE `um_subs_apps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_subs_renewals`
--
ALTER TABLE `um_subs_renewals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_subs_upgrades`
--
ALTER TABLE `um_subs_upgrades`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_users`
--
ALTER TABLE `um_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_user_apps`
--
ALTER TABLE `um_user_apps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_user_branches`
--
ALTER TABLE `um_user_branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_user_modules`
--
ALTER TABLE `um_user_modules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_user_permissions`
--
ALTER TABLE `um_user_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_user_roles`
--
ALTER TABLE `um_user_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_role_user` (`role_id`,`user_id`);

--
-- Indexes for table `um_user_sessions`
--
ALTER TABLE `um_user_sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `um_worklocations`
--
ALTER TABLE `um_worklocations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendor_types`
--
ALTER TABLE `vendor_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wallet_accounts`
--
ALTER TABLE `wallet_accounts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `warnings`
--
ALTER TABLE `warnings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `warning_types`
--
ALTER TABLE `warning_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `work_shifts`
--
ALTER TABLE `work_shifts`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absences`
--
ALTER TABLE `absences`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `benefits`
--
ALTER TABLE `benefits`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `benefit_categories`
--
ALTER TABLE `benefit_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `benefit_category`
--
ALTER TABLE `benefit_category`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `benefit_disbursements`
--
ALTER TABLE `benefit_disbursements`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `benefit_disburse_policies`
--
ALTER TABLE `benefit_disburse_policies`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `branch_changes`
--
ALTER TABLE `branch_changes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `check_points`
--
ALTER TABLE `check_points`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `check_point_categories`
--
ALTER TABLE `check_point_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `document_types`
--
ALTER TABLE `document_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `edu_levels`
--
ALTER TABLE `edu_levels`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `employees_bonus`
--
ALTER TABLE `employees_bonus`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_code_control`
--
ALTER TABLE `employee_code_control`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `employee_Log`
--
ALTER TABLE `employee_Log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `employee_statuses`
--
ALTER TABLE `employee_statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `emp_attendances`
--
ALTER TABLE `emp_attendances`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `emp_benefits`
--
ALTER TABLE `emp_benefits`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `emp_bonuses`
--
ALTER TABLE `emp_bonuses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `emp_branches`
--
ALTER TABLE `emp_branches`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `emp_documents`
--
ALTER TABLE `emp_documents`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `emp_educations`
--
ALTER TABLE `emp_educations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `emp_events`
--
ALTER TABLE `emp_events`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `emp_experiences`
--
ALTER TABLE `emp_experiences`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `emp_life_insurances`
--
ALTER TABLE `emp_life_insurances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `emp_movements`
--
ALTER TABLE `emp_movements`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `emp_positions`
--
ALTER TABLE `emp_positions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `emp_promotions`
--
ALTER TABLE `emp_promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `emp_salary_histories`
--
ALTER TABLE `emp_salary_histories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `emp_seniorities`
--
ALTER TABLE `emp_seniorities`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `emp_skills`
--
ALTER TABLE `emp_skills`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `emp_warnings`
--
ALTER TABLE `emp_warnings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `emp_work_shifts`
--
ALTER TABLE `emp_work_shifts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `event_impacts`
--
ALTER TABLE `event_impacts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `exchange_rates`
--
ALTER TABLE `exchange_rates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `exit_forms`
--
ALTER TABLE `exit_forms`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `exit_form_items`
--
ALTER TABLE `exit_form_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `experience`
--
ALTER TABLE `experience`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ext_partners`
--
ALTER TABLE `ext_partners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `general_tracks`
--
ALTER TABLE `general_tracks`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1344;

--
-- AUTO_INCREMENT for table `holidays`
--
ALTER TABLE `holidays`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `holiday_types`
--
ALTER TABLE `holiday_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `imported_files`
--
ALTER TABLE `imported_files`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `job_levels`
--
ALTER TABLE `job_levels`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `leaves`
--
ALTER TABLE `leaves`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `leave_changes`
--
ALTER TABLE `leave_changes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leave_statuses`
--
ALTER TABLE `leave_statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `leave_types`
--
ALTER TABLE `leave_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `loc_cities`
--
ALTER TABLE `loc_cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `loc_communes`
--
ALTER TABLE `loc_communes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT for table `loc_countries`
--
ALTER TABLE `loc_countries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `loc_districts`
--
ALTER TABLE `loc_districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `loc_villages`
--
ALTER TABLE `loc_villages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT for table `notification_reads`
--
ALTER TABLE `notification_reads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=126500;

--
-- AUTO_INCREMENT for table `organizations`
--
ALTER TABLE `organizations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `os_shipment_code_control`
--
ALTER TABLE `os_shipment_code_control`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `os_suppliers`
--
ALTER TABLE `os_suppliers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `os_supplier_bills`
--
ALTER TABLE `os_supplier_bills`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `payrolls`
--
ALTER TABLE `payrolls`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `payroll_list`
--
ALTER TABLE `payroll_list`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `payroll_list_benefits`
--
ALTER TABLE `payroll_list_benefits`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `payroll_list_DEL`
--
ALTER TABLE `payroll_list_DEL`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `persons`
--
ALTER TABLE `persons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT for table `pmt_status`
--
ALTER TABLE `pmt_status`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `positions`
--
ALTER TABLE `positions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `prepaid_trans`
--
ALTER TABLE `prepaid_trans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `price_list_names`
--
ALTER TABLE `price_list_names`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `promotion_tracks`
--
ALTER TABLE `promotion_tracks`
  MODIFY `promo_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `referals`
--
ALTER TABLE `referals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `referrals`
--
ALTER TABLE `referrals`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rejoins`
--
ALTER TABLE `rejoins`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `resignations`
--
ALTER TABLE `resignations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `salary_histories`
--
ALTER TABLE `salary_histories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `schools`
--
ALTER TABLE `schools`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sender_business_types`
--
ALTER TABLE `sender_business_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sender_classes`
--
ALTER TABLE `sender_classes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sender_code_control`
--
ALTER TABLE `sender_code_control`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sender_price_list`
--
ALTER TABLE `sender_price_list`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sender_statuses`
--
ALTER TABLE `sender_statuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sender_type`
--
ALTER TABLE `sender_type`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seniority`
--
ALTER TABLE `seniority`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `settings_invoice_currency`
--
ALTER TABLE `settings_invoice_currency`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `settings_number`
--
ALTER TABLE `settings_number`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `settings_string`
--
ALTER TABLE `settings_string`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `shifts`
--
ALTER TABLE `shifts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `shift_details`
--
ALTER TABLE `shift_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `social_media`
--
ALTER TABLE `social_media`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `staffs`
--
ALTER TABLE `staffs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `staff_benefits`
--
ALTER TABLE `staff_benefits`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `status`
--
ALTER TABLE `status`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tax_allowances`
--
ALTER TABLE `tax_allowances`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tax_brackets`
--
ALTER TABLE `tax_brackets`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `um_app_admins`
--
ALTER TABLE `um_app_admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `um_app_modules`
--
ALTER TABLE `um_app_modules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=356;

--
-- AUTO_INCREMENT for table `um_branches`
--
ALTER TABLE `um_branches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `um_invoices`
--
ALTER TABLE `um_invoices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `um_linked_users`
--
ALTER TABLE `um_linked_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `um_permissions`
--
ALTER TABLE `um_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=526;

--
-- AUTO_INCREMENT for table `um_plans`
--
ALTER TABLE `um_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `um_roles`
--
ALTER TABLE `um_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `um_role_apps`
--
ALTER TABLE `um_role_apps`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `um_role_modules`
--
ALTER TABLE `um_role_modules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=255;

--
-- AUTO_INCREMENT for table `um_role_permissions`
--
ALTER TABLE `um_role_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=293;

--
-- AUTO_INCREMENT for table `um_sessions`
--
ALTER TABLE `um_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26767;

--
-- AUTO_INCREMENT for table `um_subs_apps`
--
ALTER TABLE `um_subs_apps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `um_subs_renewals`
--
ALTER TABLE `um_subs_renewals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `um_subs_upgrades`
--
ALTER TABLE `um_subs_upgrades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `um_users`
--
ALTER TABLE `um_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1235;

--
-- AUTO_INCREMENT for table `um_user_apps`
--
ALTER TABLE `um_user_apps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `um_user_branches`
--
ALTER TABLE `um_user_branches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `um_user_modules`
--
ALTER TABLE `um_user_modules`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=901;

--
-- AUTO_INCREMENT for table `um_user_permissions`
--
ALTER TABLE `um_user_permissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=639;

--
-- AUTO_INCREMENT for table `um_user_roles`
--
ALTER TABLE `um_user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `um_user_sessions`
--
ALTER TABLE `um_user_sessions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `um_worklocations`
--
ALTER TABLE `um_worklocations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vendor_types`
--
ALTER TABLE `vendor_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `wallet_accounts`
--
ALTER TABLE `wallet_accounts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `warnings`
--
ALTER TABLE `warnings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `warning_types`
--
ALTER TABLE `warning_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `work_shifts`
--
ALTER TABLE `work_shifts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
