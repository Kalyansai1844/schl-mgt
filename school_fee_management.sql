-- phpMyAdmin SQL Dump
-- version 5.2.1-1.el8.remi
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 23, 2026 at 07:06 AM
-- Server version: 8.0.45
-- PHP Version: 8.2.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `school_fee_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `academic_years`
--

CREATE TABLE `academic_years` (
  `academic_year_id` int NOT NULL,
  `school_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `year_name` varchar(50) NOT NULL,
  `start_date` varchar(100) NOT NULL,
  `end_date` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `academic_years`
--

INSERT INTO `academic_years` (`academic_year_id`, `school_id`, `branch_id`, `year_name`, `start_date`, `end_date`, `is_active`, `created_at`, `created_by`) VALUES
(1, 10, 1, '2026-2027', '2026-06-12', '2027-04-22', 1, '2026-06-17 06:35:18', 3),
(4, 12, 4, '2026-2027', '2026-06-01', '2027-03-31', 1, '2026-06-22 07:39:25', 10);

-- --------------------------------------------------------

--
-- Table structure for table `admissions`
--

CREATE TABLE `admissions` (
  `admission_id` int NOT NULL,
  `school_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `class_id` int NOT NULL,
  `academic_year_id` int NOT NULL,
  `admission_number` varchar(50) NOT NULL,
  `student_name` varchar(255) NOT NULL,
  `dob` date NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `blood_group` varchar(10) DEFAULT NULL,
  `father_name` varchar(255) DEFAULT NULL,
  `mother_name` varchar(255) DEFAULT NULL,
  `mobile_number` varchar(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `status` enum('Submitted','Documents Verified','Payment Pending','Approved','Rejected','Converted') DEFAULT 'Submitted',
  `remarks` text,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `source` varchar(100) DEFAULT 'inside'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admissions`
--

INSERT INTO `admissions` (`admission_id`, `school_id`, `branch_id`, `class_id`, `academic_year_id`, `admission_number`, `student_name`, `dob`, `gender`, `blood_group`, `father_name`, `mother_name`, `mobile_number`, `email`, `status`, `remarks`, `created_by`, `updated_by`, `created_at`, `updated_at`, `source`) VALUES
(1, 10, 1, 1, 1, 'SAP001', 'Srinivas', '2026-06-18', 'Male', 'B+', 'test1', 'test2', '9133477289', 'venu@yopmail.com', 'Converted', 'Nothng', 1, NULL, '2026-06-18 05:43:10', '2026-06-23 05:31:25', 'inside'),
(2, 10, 1, 1, 1, 'ADM-1781766049000', 'test venu', '2026-06-19', 'Male', 'A+', 'test', 'test', '913347728', 'test@gmail.com', 'Submitted', NULL, 3, NULL, '2026-06-18 07:00:49', '2026-06-18 09:33:55', 'outside'),
(13, 12, 4, 14, 4, '1001', 'shashu', '2002-02-20', 'Male', 'A+', 'srinivas', 'aparna', '9701274068', 'vadlamani64@gmail.com', 'Documents Verified', NULL, 1, NULL, '2026-06-22 07:45:15', '2026-06-22 07:47:48', NULL),
(20, 10, 1, 11, 1, 'ADM00020', 'Rahul Sharma', '2012-05-15', 'Male', 'O+', 'Rajesh Sharma', 'Sunita Sharma', '9876543210', 'rahul@gmail.com', 'Submitted', NULL, 3, NULL, '2026-06-22 12:05:56', '2026-06-22 12:05:56', 'excel_import'),
(21, 10, 1, 11, 1, 'ADM00021', 'Priya Reddy', '2013-08-22', 'Female', 'A+', 'Srinivas Reddy', 'Lakshmi Reddy', '9876543211', 'priya@gmail.com', 'Submitted', NULL, 3, NULL, '2026-06-22 12:05:56', '2026-06-22 12:05:56', 'excel_import'),
(22, 10, 1, 11, 1, 'ADM00022', 'Arjun Kumar', '2011-01-10', 'Male', 'B+', 'Ravi Kumar', 'Meena Kumar', '9876543212', 'arjun@gmail.com', 'Submitted', NULL, 3, NULL, '2026-06-22 12:05:56', '2026-06-22 12:05:56', 'excel_import'),
(23, 10, 1, 11, 1, 'ADM00023', 'Sneha Patel', '2014-11-05', 'Female', 'AB+', 'Mahesh Patel', 'Kavita Patel', '9876543213', 'sneha@gmail.com', 'Submitted', NULL, 3, NULL, '2026-06-22 12:05:56', '2026-06-22 12:05:56', 'excel_import'),
(24, 10, 1, 11, 1, 'ADM00024', 'Kiran Rao', '2012-09-18', 'Male', 'O-', 'Prakash Rao', 'Anitha Rao', '9876543214', 'kiran@gmail.com', 'Converted', NULL, 3, NULL, '2026-06-22 12:05:56', '2026-06-23 05:33:41', 'excel_import');

-- --------------------------------------------------------

--
-- Table structure for table `admission_documents`
--

CREATE TABLE `admission_documents` (
  `document_id` int NOT NULL,
  `admission_id` int NOT NULL,
  `photograph` varchar(500) DEFAULT NULL,
  `birth_certificate` varchar(500) DEFAULT NULL,
  `previous_school_certificate` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admission_documents`
--

INSERT INTO `admission_documents` (`document_id`, `admission_id`, `photograph`, `birth_certificate`, `previous_school_certificate`, `created_at`) VALUES
(1, 1, NULL, 'https://web1024.docmaster.in:5050/uploads/1781761390340-635094571.jpeg', NULL, '2026-06-18 05:43:10'),
(2, 2, NULL, NULL, 'https://web1024.docmaster.in:5050/uploads/1781766049084-475186740.png', '2026-06-18 07:00:49'),
(3, 13, NULL, 'https://web1024.docmaster.in:5050/uploads/1782114314935-597138945.png', 'https://web1024.docmaster.in:5050/uploads/1782114315133-777540337.png', '2026-06-22 07:45:15');

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `branch_id` int NOT NULL,
  `school_id` int NOT NULL,
  `branch_name` varchar(255) NOT NULL,
  `branch_code` varchar(50) DEFAULT NULL,
  `address` text,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `pincode` varchar(20) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `principal_name` varchar(255) DEFAULT NULL,
  `upi_id` varchar(200) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`branch_id`, `school_id`, `branch_name`, `branch_code`, `address`, `city`, `state`, `pincode`, `contact_number`, `email`, `principal_name`, `upi_id`, `created_by`, `created_at`, `updated_at`, `status`) VALUES
(1, 10, 'Himayatnagar', 'CNU', 'Thimmapur,\nKarimnagar.\n', 'Karimnagar', 'Telangana', '505481', '9133477289', 'cnu@yopmail.com', 'srinivas', '9133477289@ybl', 1, '2026-06-16 10:22:43', '2026-06-18 09:34:44', 1),
(3, 10, 'Kukatpally', 'WEST-HYD', 'KNR', 'Cyberabad', 'Telangana', '505481', '9133477289', 'yaswadasrinivas028@gmail.com', 'srinivas', '', 1, '2026-06-16 11:00:34', '2026-06-18 09:34:42', 1),
(4, 12, 'suchitra', '101', 'suchitra', 'Hyderabad', 'Telangana', '500055', '9701274065', 'rao1@testmail.com', 'raj', '9701274068@ibl', 6, '2026-06-22 06:33:11', '2026-06-22 09:00:17', 1),
(5, 12, 'boinapally', '102', 'boinapally', 'Hyderabad', 'Telangana', '500067', '9701274061', 'rao2@testmail.com', 'kavitha', '9701274068@ibl', 6, '2026-06-22 06:36:12', '2026-06-22 06:36:12', 1),
(6, 12, 'kompally', '103', 'kompally', 'Hyderabad', 'Telangana', '500065', '9701274060', 'rao3@testmail.com', 'james', '9701274068@ibl', 6, '2026-06-22 07:58:32', '2026-06-22 07:58:32', 1);

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `class_id` int NOT NULL,
  `school_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `class_name` varchar(100) NOT NULL,
  `seats` int DEFAULT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int NOT NULL,
  `status` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`class_id`, `school_id`, `branch_id`, `class_name`, `seats`, `description`, `created_at`, `created_by`, `status`) VALUES
(1, 10, 1, 'Class 1', 40, 'Class 1', '2026-06-17 09:24:58', 3, 1),
(3, 10, 1, 'Class 3', 40, 'Class 3', '2026-06-17 10:33:39', 3, 1),
(4, 10, 1, 'Class 2', 40, 'Class 2', '2026-06-17 11:40:36', 3, 1),
(5, 10, 1, 'Class 4', 40, 'Class 4', '2026-06-17 11:40:42', 3, 1),
(6, 10, 1, 'Class 6', 40, 'Class 6', '2026-06-17 11:40:54', 3, 1),
(7, 10, 1, 'Class 5', 40, 'Class 5', '2026-06-17 11:41:01', 3, 1),
(8, 10, 1, 'Class 7', 40, 'Class 7', '2026-06-17 11:41:11', 3, 1),
(9, 10, 1, 'Class 8', 40, 'Class 8\n', '2026-06-17 11:41:18', 3, 1),
(10, 10, 1, 'Class 9', 40, 'Class 9\n', '2026-06-17 11:41:24', 3, 1),
(11, 10, 1, 'Class 10', 40, 'Class 10', '2026-06-17 11:41:32', 3, 1),
(14, 12, 4, '10', 50, 'tenth class', '2026-06-22 07:40:18', 10, 1);

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `enquiry_id` int NOT NULL,
  `school_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `enquiry_date` varchar(20) NOT NULL,
  `lead_source` enum('Walk-In','Phone Call','Website','Social Media','Reference','Advertisement') NOT NULL,
  `status` enum('New','Contacted','Interested','Admission Confirmed','Closed') DEFAULT 'New',
  `class_interested` varchar(100) DEFAULT NULL,
  `student_name` varchar(255) NOT NULL,
  `dob` date DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `parent_name` varchar(255) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `next_followup_date` varchar(200) DEFAULT NULL,
  `discussion` text,
  `closing_reason` text,
  `remarks` text,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `enquiries`
--

INSERT INTO `enquiries` (`enquiry_id`, `school_id`, `branch_id`, `enquiry_date`, `lead_source`, `status`, `class_interested`, `student_name`, `dob`, `gender`, `parent_name`, `mobile`, `email`, `next_followup_date`, `discussion`, `closing_reason`, `remarks`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 10, 1, '2026-06-16', 'Phone Call', 'New', '7', 'test venu', '2026-06-17', 'Male', 'test ', '7287976788', 'venu@yopmail.com', NULL, 'thank you.', NULL, NULL, 3, NULL, '2026-06-16 12:39:29', '2026-06-16 12:39:29'),
(2, 10, 1, '2026-06-17', 'Social Media', 'Contacted', '8', 'jyoshitha', '2026-06-03', 'Female', 'test 2', '121212121', 'test1@yopmail.com', '2026-06-25', 'test descriptin', NULL, NULL, 3, NULL, '2026-06-16 12:46:22', '2026-06-16 12:46:22'),
(3, 10, 1, '2026-06-19', 'Website', 'New', '11', 'test venu', '2026-06-19', 'Male', 'test ', '7287976788', 'test@gmail.com', NULL, 'Hello', NULL, NULL, 3, NULL, '2026-06-18 07:14:54', '2026-06-18 07:14:54'),
(5, 10, 1, '2026-06-22', 'Website', 'New', '1', 'test', '2002-08-30', 'Male', 'hero', '7287976788', NULL, NULL, 'no', NULL, NULL, NULL, NULL, '2026-06-22 11:28:58', '2026-06-22 11:28:58'),
(6, 10, 1, '2026-06-22', 'Website', 'New', '1', 'sr', '2002-08-30', 'Male', 'ggg', '9639639633', NULL, NULL, 'fdv', NULL, NULL, NULL, NULL, '2026-06-22 11:53:17', '2026-06-22 11:53:17');

-- --------------------------------------------------------

--
-- Table structure for table `fee_heads`
--

CREATE TABLE `fee_heads` (
  `fee_head_id` int NOT NULL,
  `school_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `fee_name` varchar(100) NOT NULL,
  `description` text,
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `fee_heads`
--

INSERT INTO `fee_heads` (`fee_head_id`, `school_id`, `branch_id`, `fee_name`, `description`, `status`, `created_at`, `created_by`) VALUES
(1, 10, 1, 'Admission Fee', 'Admission Fee', 1, '2026-06-17 10:09:35', 3),
(2, 10, 1, 'Tution Fee', 'Tution Fee', 1, '2026-06-17 10:11:05', 3),
(6, 12, 4, 'Tution Fee', 'Tution Fee', 1, '2026-06-22 07:41:36', 10),
(7, 12, 4, 'Admission Fee', NULL, 1, '2026-06-22 08:31:59', 10);

-- --------------------------------------------------------

--
-- Table structure for table `fee_receipts`
--

CREATE TABLE `fee_receipts` (
  `receipt_id` int NOT NULL,
  `school_id` int NOT NULL,
  `student_id` int NOT NULL,
  `receipt_number` varchar(100) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_mode` enum('Cash','UPI','Card','Bank Transfer','Cheque') NOT NULL,
  `transaction_reference` varchar(150) DEFAULT NULL,
  `payment_date` datetime NOT NULL,
  `remarks` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fee_structures`
--

CREATE TABLE `fee_structures` (
  `fee_structure_id` int NOT NULL,
  `school_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `academic_year_id` int NOT NULL,
  `class_id` int NOT NULL,
  `fee_head_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `frequency` enum('Monthly','Quarterly','Half-Yearly','Yearly','One-Time') NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `fee_structures`
--

INSERT INTO `fee_structures` (`fee_structure_id`, `school_id`, `branch_id`, `academic_year_id`, `class_id`, `fee_head_id`, `amount`, `frequency`, `is_active`, `created_at`, `created_by`) VALUES
(3, 10, 1, 1, 1, 1, 1000.00, 'One-Time', 1, '2026-06-17 10:42:44', 3),
(6, 12, 4, 4, 14, 6, 2000.00, 'Half-Yearly', 1, '2026-06-22 07:42:03', 10),
(7, 12, 4, 4, 14, 7, 3000.00, 'One-Time', 1, '2026-06-22 08:32:31', 10);

-- --------------------------------------------------------

--
-- Table structure for table `master_schools`
--

CREATE TABLE `master_schools` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `school_name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `master_schools`
--

INSERT INTO `master_schools` (`id`, `name`, `email`, `phone`, `school_name`, `created_at`, `updated_at`) VALUES
(10, 'Yaswada Srinivas', 'yaswadasrinivas028@gmail.com', '9133477289', 'Sri Rama High School', '2026-06-16 07:13:14', '2026-06-22 11:12:17'),
(12, 'rao', 'rao@testmail.com', '9701274068', 'Vivekananda High School', '2026-06-17 04:39:52', '2026-06-22 11:26:21'),
(15, 'rao1', 'rao1@testmail.com', '9701274069', 'Crazy kids', '2026-06-20 03:44:17', '2026-06-22 11:26:33');

-- --------------------------------------------------------

--
-- Table structure for table `parents`
--

CREATE TABLE `parents` (
  `parent_id` int NOT NULL,
  `father_name` varchar(150) DEFAULT NULL,
  `mother_name` varchar(150) DEFAULT NULL,
  `mobile` varchar(20) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` varchar(100) DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `parents`
--

INSERT INTO `parents` (`parent_id`, `father_name`, `mother_name`, `mobile`, `email`, `address`, `created_at`, `created_by`, `updated_by`, `updated_at`) VALUES
(4, 'Prakash Rao', 'Anitha Rao', '9876543214', 'kiran@gmail.com', NULL, '2026-06-23 05:33:40', '3', NULL, '2026-06-23 11:03:40');

-- --------------------------------------------------------

--
-- Table structure for table `parent_student_mapping`
--

CREATE TABLE `parent_student_mapping` (
  `id` int NOT NULL,
  `parent_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `permission_id` int NOT NULL,
  `module_name` varchar(100) NOT NULL,
  `action_name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'super_admin', 'Super Administrator', '2026-06-15 09:39:28'),
(2, 'branch_admin', 'Branch Admin', '2026-06-15 09:39:28'),
(3, 'student', 'Student', '2026-06-15 09:39:28'),
(4, 'parent', 'Parent', '2026-06-15 09:39:28');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_permission_id` int NOT NULL,
  `role_id` int NOT NULL,
  `permission_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sections`
--

CREATE TABLE `sections` (
  `section_id` int NOT NULL,
  `class_id` int NOT NULL,
  `school_id` int NOT NULL,
  `section_name` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `branch_id` int NOT NULL,
  `created_by` int NOT NULL,
  `status` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sections`
--

INSERT INTO `sections` (`section_id`, `class_id`, `school_id`, `section_name`, `created_at`, `branch_id`, `created_by`, `status`) VALUES
(1, 1, 10, 'A', '2026-06-17 10:06:54', 1, 3, 1),
(2, 1, 10, 'C', '2026-06-17 10:34:45', 1, 1, 1),
(3, 3, 10, 'A', '2026-06-17 10:40:07', 1, 3, 1),
(4, 3, 10, 'B', '2026-06-17 10:42:39', 1, 3, 1),
(5, 1, 11, 'A', '2026-06-18 05:59:59', 0, 1, 1),
(6, 4, 10, 'A', '2026-06-18 06:44:13', 0, 1, 1),
(7, 14, 12, 'A', '2026-06-22 07:40:36', 4, 10, 1);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `student_id` int NOT NULL,
  `admission_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `blood_group` varchar(10) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `status` enum('Active','Inactive','Transferred') DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `admission_id`, `first_name`, `last_name`, `dob`, `gender`, `blood_group`, `photo`, `status`, `created_at`, `created_by`, `updated_by`, `updated_at`) VALUES
(4, '24', 'Kiran', 'Rao', '2012-09-18', 'Male', 'O-', NULL, 'Active', '2026-06-23 05:33:40', 3, NULL, '2026-06-23 11:03:40');

-- --------------------------------------------------------

--
-- Table structure for table `student_enrollments`
--

CREATE TABLE `student_enrollments` (
  `enrollment_id` int NOT NULL,
  `student_id` int NOT NULL,
  `academic_year_id` int NOT NULL,
  `class_id` int NOT NULL,
  `section_id` int NOT NULL,
  `roll_number` varchar(50) DEFAULT NULL,
  `status` enum('Active','Completed','Transferred') DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_fees`
--

CREATE TABLE `student_fees` (
  `student_fee_id` int NOT NULL,
  `student_id` int NOT NULL,
  `fee_structure_id` int NOT NULL,
  `due_date` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `paid_amount` decimal(10,2) DEFAULT '0.00',
  `balance_amount` decimal(10,2) NOT NULL,
  `status` enum('Pending','Partial','Paid') DEFAULT 'Pending',
  `remarks` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_parents`
--

CREATE TABLE `student_parents` (
  `id` int NOT NULL,
  `student_id` int NOT NULL,
  `parent_id` int NOT NULL,
  `school_id` varchar(100) NOT NULL,
  `branch_id` varchar(100) NOT NULL,
  `relationship` enum('Father','Mother','Guardian') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `student_parents`
--

INSERT INTO `student_parents` (`id`, `student_id`, `parent_id`, `school_id`, `branch_id`, `relationship`, `created_at`, `created_by`) VALUES
(4, 4, 4, '10', '1', 'Father', '2026-06-23 05:33:40', 3);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int NOT NULL,
  `school_id` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  `role_id` int NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `status` tinyint(1) DEFAULT '1',
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `parent_id` int DEFAULT NULL,
  `student_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `school_id`, `branch_id`, `role_id`, `full_name`, `email`, `mobile`, `password_hash`, `status`, `last_login`, `created_at`, `parent_id`, `student_id`) VALUES
(1, 10, NULL, 1, 'Yaswada Srinivas', 'srinu@yopmail.com', '9133477289', '$2b$10$coYoZ.VmYo6QaBFgLE2n5.Chij9Um66lYesEVFlFfHRPc2fwTsxoC', 1, '2026-06-23 06:28:44', '2026-06-16 07:13:14', NULL, NULL),
(3, 10, 1, 2, 'Himayatnagar', 'cnu@yopmail.com', '9133477289', '$2b$10$suFT1f0yPdIJwQAzAJIjveFC.waMbICc6MC6lLuTz0m/e/Rt/2d22', 1, '2026-06-23 06:59:33', '2026-06-16 10:22:43', NULL, NULL),
(5, 10, 3, 2, 'Kukatpally', 'yaswadasrinivas028@gmail.com', '9133477289', '$2b$10$jSO5.dd9H2e.b.zQRmWOFO51LM25qcl6tItkFMgNfXMNhEdizfU/G', 1, NULL, '2026-06-16 11:00:34', 1, NULL),
(6, 12, NULL, 1, 'rao', 'rao@testmail.com', '9701274068', '$2b$10$HvZn1AaVl.j3vkek1ijcceGR.2MVMmMzXRx3s9mrTTo8e7ZSSazfm', 1, '2026-06-22 11:38:28', '2026-06-17 04:39:52', NULL, NULL),
(10, 12, 4, 2, 'suchitra', 'rao1@testmail.com', '9701274065', '$2b$10$YGSqJCCJfMql97ZdzzatPekPUJBHpmF1H9Ra4o0D1ZmK41.TptqwO', 1, '2026-06-22 11:33:28', '2026-06-22 06:33:11', 6, NULL),
(11, 12, 5, 2, 'boinapally', 'rao2@testmail.com', '9701274061', '$2b$10$5u5yhUpDgFrxZnXRl2hJf.hyJvu2gm34gMfBx.Sk7dOQukSwBzIX2', 1, '2026-06-22 11:21:14', '2026-06-22 06:36:12', 6, NULL),
(12, 12, 6, 2, 'kompally', 'rao3@testmail.com', '9701274060', '$2b$10$CjAeNgSyNHXZVM82qy3bMevg2MmZP9c8KPl4HdVvcUEJt8qAbQf1K', 1, '2026-06-22 08:27:41', '2026-06-22 07:58:32', 6, NULL),
(14, 10, 1, 4, 'test 1', 'venu@yopmail.com', '9133477289', '$2b$10$6lbRtPgFyDRBQzk5ugYTV.KLt8f6Wy0d5Czs3NwTGjA/BkQKGDEw6', 1, '2026-06-23 07:02:04', '2026-06-23 05:29:00', 3, 3),
(15, 10, 1, 4, 'Prakash Rao', 'kiran@gmail.com', '9876543214', '$2b$10$YtQiODBpWlDa9cDJP9wSOOb2YIbAu/aH99ziGBwqcbC7m.EGUG5mK', 1, NULL, '2026-06-23 05:33:41', 4, 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_years`
--
ALTER TABLE `academic_years`
  ADD PRIMARY KEY (`academic_year_id`),
  ADD KEY `fk_academic_school` (`school_id`);

--
-- Indexes for table `admissions`
--
ALTER TABLE `admissions`
  ADD PRIMARY KEY (`admission_id`),
  ADD UNIQUE KEY `admission_number` (`admission_number`);

--
-- Indexes for table `admission_documents`
--
ALTER TABLE `admission_documents`
  ADD PRIMARY KEY (`document_id`);

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`branch_id`),
  ADD UNIQUE KEY `branch_code` (`branch_code`);

--
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`class_id`),
  ADD KEY `fk_class_school` (`school_id`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`enquiry_id`);

--
-- Indexes for table `fee_heads`
--
ALTER TABLE `fee_heads`
  ADD PRIMARY KEY (`fee_head_id`),
  ADD KEY `fk_fee_head_school` (`school_id`);

--
-- Indexes for table `fee_receipts`
--
ALTER TABLE `fee_receipts`
  ADD PRIMARY KEY (`receipt_id`),
  ADD UNIQUE KEY `receipt_number` (`receipt_number`),
  ADD KEY `fk_receipt_school` (`school_id`),
  ADD KEY `fk_receipt_student` (`student_id`);

--
-- Indexes for table `fee_structures`
--
ALTER TABLE `fee_structures`
  ADD PRIMARY KEY (`fee_structure_id`),
  ADD KEY `fk_fee_structure_school` (`school_id`),
  ADD KEY `fk_fee_structure_year` (`academic_year_id`),
  ADD KEY `fk_fee_structure_class` (`class_id`),
  ADD KEY `fk_fee_structure_head` (`fee_head_id`);

--
-- Indexes for table `master_schools`
--
ALTER TABLE `master_schools`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `parents`
--
ALTER TABLE `parents`
  ADD PRIMARY KEY (`parent_id`);

--
-- Indexes for table `parent_student_mapping`
--
ALTER TABLE `parent_student_mapping`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`permission_id`),
  ADD UNIQUE KEY `module_name` (`module_name`,`action_name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_permission_id`),
  ADD UNIQUE KEY `role_id` (`role_id`,`permission_id`),
  ADD KEY `fk_role_permission_permission` (`permission_id`);

--
-- Indexes for table `sections`
--
ALTER TABLE `sections`
  ADD PRIMARY KEY (`section_id`),
  ADD KEY `fk_section_class` (`class_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `admission_no` (`admission_id`);

--
-- Indexes for table `student_enrollments`
--
ALTER TABLE `student_enrollments`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD KEY `fk_enrollment_student` (`student_id`),
  ADD KEY `fk_enrollment_year` (`academic_year_id`),
  ADD KEY `fk_enrollment_class` (`class_id`),
  ADD KEY `fk_enrollment_section` (`section_id`);

--
-- Indexes for table `student_fees`
--
ALTER TABLE `student_fees`
  ADD PRIMARY KEY (`student_fee_id`),
  ADD KEY `fk_student_fee_student` (`student_id`),
  ADD KEY `fk_student_fee_structure` (`fee_structure_id`);

--
-- Indexes for table `student_parents`
--
ALTER TABLE `student_parents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`,`parent_id`),
  ADD KEY `fk_sp_parent` (`parent_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_user_school` (`school_id`),
  ADD KEY `fk_user_role` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `academic_years`
--
ALTER TABLE `academic_years`
  MODIFY `academic_year_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `admissions`
--
ALTER TABLE `admissions`
  MODIFY `admission_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `admission_documents`
--
ALTER TABLE `admission_documents`
  MODIFY `document_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `branch_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `class_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `enquiry_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `fee_heads`
--
ALTER TABLE `fee_heads`
  MODIFY `fee_head_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `fee_receipts`
--
ALTER TABLE `fee_receipts`
  MODIFY `receipt_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fee_structures`
--
ALTER TABLE `fee_structures`
  MODIFY `fee_structure_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `master_schools`
--
ALTER TABLE `master_schools`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `parents`
--
ALTER TABLE `parents`
  MODIFY `parent_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `permission_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `role_permission_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sections`
--
ALTER TABLE `sections`
  MODIFY `section_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `student_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `student_enrollments`
--
ALTER TABLE `student_enrollments`
  MODIFY `enrollment_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_fees`
--
ALTER TABLE `student_fees`
  MODIFY `student_fee_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_parents`
--
ALTER TABLE `student_parents`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `academic_years`
--
ALTER TABLE `academic_years`
  ADD CONSTRAINT `fk_academic_school` FOREIGN KEY (`school_id`) REFERENCES `master_schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `classes`
--
ALTER TABLE `classes`
  ADD CONSTRAINT `fk_class_school` FOREIGN KEY (`school_id`) REFERENCES `master_schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_heads`
--
ALTER TABLE `fee_heads`
  ADD CONSTRAINT `fk_fee_head_school` FOREIGN KEY (`school_id`) REFERENCES `master_schools` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_receipts`
--
ALTER TABLE `fee_receipts`
  ADD CONSTRAINT `fk_receipt_school` FOREIGN KEY (`school_id`) REFERENCES `master_schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_receipt_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_structures`
--
ALTER TABLE `fee_structures`
  ADD CONSTRAINT `fk_fee_structure_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_fee_structure_head` FOREIGN KEY (`fee_head_id`) REFERENCES `fee_heads` (`fee_head_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_fee_structure_school` FOREIGN KEY (`school_id`) REFERENCES `master_schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_fee_structure_year` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`academic_year_id`) ON DELETE CASCADE;

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `fk_role_permission_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_role_permission_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sections`
--
ALTER TABLE `sections`
  ADD CONSTRAINT `fk_section_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`) ON DELETE CASCADE;

--
-- Constraints for table `student_enrollments`
--
ALTER TABLE `student_enrollments`
  ADD CONSTRAINT `fk_enrollment_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_enrollment_section` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_enrollment_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_enrollment_year` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`academic_year_id`) ON DELETE CASCADE;

--
-- Constraints for table `student_fees`
--
ALTER TABLE `student_fees`
  ADD CONSTRAINT `fk_student_fee_structure` FOREIGN KEY (`fee_structure_id`) REFERENCES `fee_structures` (`fee_structure_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_student_fee_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `student_parents`
--
ALTER TABLE `student_parents`
  ADD CONSTRAINT `fk_sp_parent` FOREIGN KEY (`parent_id`) REFERENCES `parents` (`parent_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sp_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_user_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  ADD CONSTRAINT `fk_user_school` FOREIGN KEY (`school_id`) REFERENCES `master_schools` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
