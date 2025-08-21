-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 01, 2024 at 11:09 AM
-- Server version: 10.11.9-MariaDB
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u530909508_hacl`
--

-- --------------------------------------------------------

--
-- Table structure for table `abbreviations`
--

CREATE TABLE `abbreviations` (
  `id` bigint(20) NOT NULL,
  `word` text NOT NULL,
  `meaning` text NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `abbreviations`
--

INSERT INTO `abbreviations` (`id`, `word`, `meaning`, `delete_status`) VALUES
(1, 'WBC', 'White Blood Cells', 0),
(2, 'LYM%', 'Lymphocyte%', 0),
(3, 'GRAN%', 'Granulocyte%', 0),
(4, 'LYM#', 'Lymphocyte#', 0),
(5, 'GRAN#', 'Granulocyte#', 0),
(6, 'RBC', 'Red Blood Cell', 0),
(7, 'HGB', 'Hemoglobin', 0),
(8, 'HCT', 'Hematocrit', 0),
(9, 'MCV', 'Mean Corpuscular Volume', 0),
(10, 'MCH', 'Mean Corpuscular Hemoglobin', 0),
(11, 'MCHC', 'Mean Corpuscular Haemoglobin Concentration', 0),
(12, 'RDW-CV', 'Red Cell Distribution Width–Coefficient of Variation', 0),
(13, 'RDW-SD', 'Red cell distribution width - Standard deviation', 0),
(14, 'PLT', 'Platelet Count', 0);

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `employee_id` int(20) NOT NULL,
  `in_time` time NOT NULL,
  `out_time` time NOT NULL,
  `attend_date` date NOT NULL,
  `payroll_status` tinyint(4) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `employee_id`, `in_time`, `out_time`, `attend_date`, `payroll_status`, `delete_status`, `lab_id`) VALUES
(6, 7, '18:22:00', '21:22:00', '2024-02-12', 0, 0, '3');

-- --------------------------------------------------------

--
-- Table structure for table `authorized`
--

CREATE TABLE `authorized` (
  `id` bigint(20) NOT NULL,
  `name` text NOT NULL,
  `role` text NOT NULL,
  `category` text NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT 0,
  `lab_id` text NOT NULL,
  `esign` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `authorized`
--

INSERT INTO `authorized` (`id`, `name`, `role`, `category`, `delete_status`, `lab_id`, `esign`) VALUES
(1, 'authorized name M.sc', 'Assistant professor', 'Biochemistry', 0, '2', ''),
(2, 'new member', 'docs', 'lungs', 0, '2', ''),
(6, 'gfhfghgf', 'fgfg', 'fghfghf', 0, '2', '1708666632.png'),
(7, 'fghfghf', 'fdgdfgd', 'fgdfgdss', 0, '2', '1708666836.png'),
(8, 'dfgdf', 'dfgdf', 'fdgdf', 0, '2', '1708667217.png');

-- --------------------------------------------------------

--
-- Table structure for table `authorized_technician`
--

CREATE TABLE `authorized_technician` (
  `id` bigint(20) NOT NULL,
  `name` text NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT 0,
  `lab_id` text NOT NULL,
  `esign` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `authorized_technician`
--

INSERT INTO `authorized_technician` (`id`, `name`, `delete_status`, `lab_id`, `esign`) VALUES
(1, 'Vijaya pandis', 0, '2', ''),
(2, 'dgdfgdfg', 0, '2', '1708667283.png');

-- --------------------------------------------------------

--
-- Table structure for table `blood_group`
--

CREATE TABLE `blood_group` (
  `id` int(11) NOT NULL,
  `bg_name` varchar(20) NOT NULL,
  `bg_disc` varchar(20) NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `blood_group`
--

INSERT INTO `blood_group` (`id`, `bg_name`, `bg_disc`, `delete_status`) VALUES
(23, 'O-', '', 0),
(24, 'O+', '', 0),
(25, 'A-', '', 0),
(26, 'A+', '', 0),
(27, 'B-', '', 0),
(28, 'B+', '', 0),
(29, 'AB-', '', 0),
(30, 'AB+', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `category` varchar(25) NOT NULL,
  `sh_name` varchar(25) NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `category`, `sh_name`, `delete_status`) VALUES
(1, 'Haematology', 'Biochem', 1),
(2, 'Hematology', 'Hmtlgy', 0),
(5, 'Microbiology', 'Mcb', 0),
(6, 'Biochemistery', 'Hem', 0),
(7, 'Molecular', 'Mol', 0),
(8, 'Chemistries', 'che', 0),
(9, 'Liver Pancreas', 'liver', 0),
(10, 'Lipids', 'Lipids', 0),
(11, 'Others', 'Others', 0),
(12, 'Blood Gases', 'blood gases', 0),
(13, 'Urine', 'urine', 0),
(14, 'CSF', 'csf', 0),
(15, 'Synovial Fluid', 'synoial', 0),
(16, 'Endocrine', 'endocrine', 0),
(17, 'Toxic levels', 'toxic', 0),
(28, 'Serology', '', 0),
(30, 'Clinical Pathology', '', 0),
(33, 'Immunology', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `count`
--

CREATE TABLE `count` (
  `id` bigint(20) NOT NULL,
  `flag` text NOT NULL,
  `lab_id` text NOT NULL,
  `prefix_name` text NOT NULL,
  `lab_code` text NOT NULL,
  `department_code` text NOT NULL,
  `number_digit` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `count`
--

INSERT INTO `count` (`id`, `flag`, `lab_id`, `prefix_name`, `lab_code`, `department_code`, `number_digit`) VALUES
(1, '2', '2', 'HALT', '', '', '5'),
(2, '101', '3', 'GL', '', '', '6'),
(3, '1045', '9', 'HACL', 'TN', '', '5');

-- --------------------------------------------------------

--
-- Table structure for table `count_patient`
--

CREATE TABLE `count_patient` (
  `id` bigint(20) NOT NULL,
  `flag` text NOT NULL,
  `lab_id` text NOT NULL,
  `prefix_name` text NOT NULL,
  `lab_code` text NOT NULL,
  `department_code` text NOT NULL,
  `number_digit` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `count_patient`
--

INSERT INTO `count_patient` (`id`, `flag`, `lab_id`, `prefix_name`, `lab_code`, `department_code`, `number_digit`) VALUES
(1, '2', '2', 'HALM', '', '', '5'),
(2, '1', '3', 'GLMR', '', '', '3'),
(3, '1043', '9', 'HACL', 'PM', '', '5');

-- --------------------------------------------------------

--
-- Table structure for table `count_test`
--

CREATE TABLE `count_test` (
  `id` bigint(20) NOT NULL,
  `flag` text NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `count_test`
--

INSERT INTO `count_test` (`id`, `flag`, `lab_id`) VALUES
(1, '158', '2'),
(2, '1', '3'),
(3, '15', '9');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `id` int(11) NOT NULL,
  `d_name` text NOT NULL,
  `d_disc` text NOT NULL,
  `d_status` tinyint(2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`id`, `d_name`, `d_disc`, `d_status`, `delete_status`, `lab_id`) VALUES
(1, 'Pathologyh', '\n                                                    \n                                                    \n                                                    \n                                                ', 0, 0, '2'),
(3, 'Xray Department', 'Xray Department', 0, 0, '2'),
(6, 'Dylasis ', 'Dylasis Department', 0, 0, '2'),
(10, 'Pathalogys', '\n                                                    \n                                                    \n                                                    \n                                                ', 0, 0, '3'),
(11, 'Chemistrys', '\n                                                    \n                                                    \n                                                    \n                                                ', 0, 0, '3'),
(12, 'Pathologiest', '', 0, 1, '9'),
(13, 'OP Department', '', 0, 0, '9');

-- --------------------------------------------------------

--
-- Table structure for table `designation`
--

CREATE TABLE `designation` (
  `id` int(11) NOT NULL,
  `designation` varchar(20) NOT NULL,
  `description` text NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `designation`
--

INSERT INTO `designation` (`id`, `designation`, `description`, `delete_status`, `lab_id`) VALUES
(1, 'Doctor', 'Doctor', 0, '2'),
(2, 'Pathologiest', 'Pathologiest', 0, '2'),
(3, 'Pathologiest', 'Pathologiest', 0, '2'),
(4, 'scientist', 'sciencess', 1, '3'),
(5, 'scientist', 'science', 1, '2'),
(6, 'scientist', 'science', 1, '2'),
(7, 'Pathalogys', 'dkjfghdkj', 0, '3');

-- --------------------------------------------------------

--
-- Table structure for table `doctor`
--

CREATE TABLE `doctor` (
  `id` int(11) NOT NULL,
  `salutation` varchar(10) NOT NULL,
  `full_name` varchar(25) NOT NULL,
  `mob` varchar(15) NOT NULL,
  `mail` varchar(30) NOT NULL,
  `desig` varchar(20) NOT NULL,
  `d_name` tinyint(2) NOT NULL,
  `specialist` text NOT NULL,
  `qual` varchar(20) NOT NULL,
  `addr` text NOT NULL,
  `h_name` varchar(40) NOT NULL,
  `comission` varchar(15) NOT NULL,
  `total_comission` text NOT NULL,
  `paid_comission` text NOT NULL,
  `doc_status` tinyint(2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `sid` int(11) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `doctor`
--

INSERT INTO `doctor` (`id`, `salutation`, `full_name`, `mob`, `mail`, `desig`, `d_name`, `specialist`, `qual`, `addr`, `h_name`, `comission`, `total_comission`, `paid_comission`, `doc_status`, `delete_status`, `sid`, `lab_id`) VALUES
(173, 'Dr', 'Self', '9999999999', '', 'Doctor', 0, '', '', ' ', ' ', '', '0', '', 0, 0, 59, '9'),
(174, 'Dr', 'Santhanamariyappan', '8148536732', '', 'MS', 13, 'Surgery', 'MBBS.,MS', 'No.6 Sundaram Complex,Satchiyapuram,Sivakasi', 'Karthic Clinic', '30', '', '', 0, 0, 60, '9'),
(175, 'Dr', 'Parthasarathy ', '9442019435', '', '', 0, '', 'MBBS.,MD.,(O&G)', 'Sivakasi', 'Narmatha Hospial', '', '', '', 0, 0, 61, '9'),
(176, 'Dr', 'Narmatha', '00000', '', '', 0, '', 'MBBS.,DNB(O&G)', 'Sivakasi', 'Narmatha Hospital', '', '', '', 0, 0, 62, '9'),
(177, 'Dr', 'Aarti Dargah ', '01', '', '', 0, '', 'MBBS.,MD', ' Vijaya Nursing Home  No 57, Thattu Mettu Street, Sivakasi Ho, Sivakasi - 626123 (Sattur Road) ', 'Vijaya Nursing Home', '', '', '', 0, 0, 63, '9'),
(178, 'Dr', 'ESI SIVAKASI', '0000000000000', '', '00000000', 0, '000000', '', '000', 'ESI SIVAKASI', '', '0', '', 0, 0, 64, '9'),
(179, 'Dr', 'GH SIVAKASI', '1', '', '00000000', 13, '', '111111111', '1111111', 'GH SIVAKASI', '', '0', '', 0, 0, 65, '9');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_comission`
--

CREATE TABLE `doctor_comission` (
  `id` bigint(20) NOT NULL,
  `d_id` text NOT NULL,
  `comission` text NOT NULL,
  `charge` text NOT NULL,
  `receipt_no` text NOT NULL,
  `date` date NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `doctor_comission`
--

INSERT INTO `doctor_comission` (`id`, `d_id`, `comission`, `charge`, `receipt_no`, `date`, `created_on`) VALUES
(249, '173', '', '0', '790', '2024-04-15', '2024-04-15 10:31:19'),
(250, '173', '', '0', '791', '2024-04-15', '2024-04-15 10:31:31'),
(251, '173', '', '0', '792', '2024-04-15', '2024-04-15 10:33:57'),
(252, '173', '', '0', '793', '2024-04-18', '2024-04-18 06:25:55'),
(253, '173', '', '0', '794', '2024-04-18', '2024-04-18 06:28:05'),
(254, '173', '', '0', '795', '2024-04-30', '2024-04-30 07:14:59'),
(255, '173', '', '0', '796', '2024-04-30', '2024-04-30 08:05:04'),
(256, '173', '', '0', '797', '2024-04-30', '2024-04-30 08:17:03'),
(257, '173', '', '0', '798', '2024-04-30', '2024-04-30 12:31:48'),
(258, '173', '', '0', '799', '2024-05-02', '2024-05-02 07:14:58'),
(259, '173', '', '0', '800', '2024-05-02', '2024-05-02 07:16:52'),
(260, '173', '', '0', '801', '2024-05-14', '2024-05-14 06:15:28'),
(261, '173', '', '0', '802', '2024-05-14', '2024-05-14 06:17:42'),
(262, '173', '', '0', '803', '2024-05-14', '2024-05-14 10:29:31'),
(263, '173', '', '0', '804', '2024-05-15', '2024-05-15 07:17:40'),
(264, '173', '', '0', '805', '2024-05-16', '2024-05-16 01:38:41'),
(265, '173', '', '0', '806', '2024-05-16', '2024-05-16 06:22:03'),
(266, '173', '', '0', '807', '2024-05-16', '2024-05-16 06:25:28'),
(267, '173', '', '0', '808', '2024-05-16', '2024-05-16 06:33:00'),
(268, '173', '', '0', '809', '2024-05-16', '2024-05-16 06:40:28'),
(269, '173', '', '0', '810', '2024-05-16', '2024-05-16 06:42:55'),
(270, '173', '', '0', '811', '2024-05-16', '2024-05-16 06:47:56'),
(271, '173', '', '0', '812', '2024-05-16', '2024-05-16 06:51:47'),
(272, '173', '', '0', '813', '2024-05-16', '2024-05-16 10:53:34'),
(273, '173', '', '0', '814', '2024-05-16', '2024-05-16 11:58:28'),
(274, '173', '', '0', '815', '2024-05-16', '2024-05-16 12:43:00'),
(275, '173', '', '0', '816', '2024-05-16', '2024-05-16 12:46:40'),
(276, '173', '', '0', '817', '2024-05-16', '2024-05-16 12:49:39'),
(277, '173', '', '0', '818', '2024-05-17', '2024-05-17 03:36:57'),
(278, '173', '', '0', '819', '2024-05-17', '2024-05-17 03:46:40'),
(279, '173', '', '0', '820', '2024-05-27', '2024-05-27 05:19:31'),
(280, '173', '', '0', '821', '2024-05-27', '2024-05-27 06:06:46'),
(281, '173', '', '0', '822', '2024-05-31', '2024-05-31 04:55:38'),
(282, '173', '', '0', '823', '2024-06-01', '2024-06-01 02:21:42'),
(283, '173', '', '0', '824', '2024-06-03', '2024-06-03 11:54:13'),
(284, '173', '', '0', '825', '2024-06-03', '2024-06-03 11:55:50'),
(285, '173', '', '0', '826', '2024-06-03', '2024-06-03 11:58:20'),
(286, '173', '', '0', '827', '2024-06-03', '2024-06-03 12:01:46'),
(287, '173', '', '0', '828', '2024-06-03', '2024-06-03 12:02:51'),
(288, '173', '', '0', '829', '2024-06-03', '2024-06-03 12:03:37'),
(289, '173', '', '0', '830', '2024-06-03', '2024-06-03 12:07:11'),
(290, '179', '', '0', '831', '2024-06-03', '2024-06-03 12:17:25'),
(291, '178', '', '0', '832', '2024-06-03', '2024-06-03 12:22:38');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_comission_history`
--

CREATE TABLE `doctor_comission_history` (
  `id` bigint(20) NOT NULL,
  `d_id` text NOT NULL,
  `paid_amount` text NOT NULL,
  `date` date NOT NULL,
  `updated_by` text NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `due_history`
--

CREATE TABLE `due_history` (
  `id` bigint(20) NOT NULL,
  `bill_id` text NOT NULL,
  `amount` text NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `due_history`
--

INSERT INTO `due_history` (`id`, `bill_id`, `amount`, `created_on`) VALUES
(1, '792', '100', '2024-04-15 10:33:57'),
(2, '792', '20', '2024-04-16 06:27:17'),
(3, '792', '35', '2024-04-16 06:28:01'),
(4, '793', '400', '2024-04-18 06:25:55'),
(5, '794', '', '2024-04-18 06:28:05'),
(6, '795', '', '2024-04-30 07:14:59'),
(7, '796', '', '2024-04-30 08:05:04'),
(8, '797', '', '2024-04-30 08:17:03'),
(9, '798', '', '2024-04-30 12:31:48'),
(10, '799', '', '2024-05-02 07:14:58'),
(11, '800', '', '2024-05-02 07:16:52'),
(12, '801', '', '2024-05-14 06:15:28'),
(13, '802', '100', '2024-05-14 06:17:42'),
(14, '802', '100', '2024-05-14 06:18:36'),
(15, '803', '100', '2024-05-14 10:29:31'),
(16, '804', '', '2024-05-15 07:17:40'),
(17, '805', '', '2024-05-16 01:38:41'),
(18, '806', '', '2024-05-16 06:22:03'),
(19, '807', '', '2024-05-16 06:25:28'),
(20, '808', '', '2024-05-16 06:33:00'),
(21, '809', '', '2024-05-16 06:40:28'),
(22, '810', '', '2024-05-16 06:42:55'),
(23, '811', '', '2024-05-16 06:47:56'),
(24, '812', '', '2024-05-16 06:51:47'),
(25, '813', '', '2024-05-16 10:53:34'),
(26, '814', '', '2024-05-16 11:58:28'),
(27, '815', '', '2024-05-16 12:43:00'),
(28, '816', '', '2024-05-16 12:46:40'),
(29, '817', '', '2024-05-16 12:49:39'),
(30, '818', '', '2024-05-17 03:36:57'),
(31, '819', '', '2024-05-17 03:46:40'),
(32, '820', '', '2024-05-27 05:19:31'),
(33, '821', '', '2024-05-27 06:06:46'),
(34, '822', '', '2024-05-31 04:55:38'),
(35, '823', '', '2024-06-01 02:21:42'),
(36, '824', '', '2024-06-03 11:54:13'),
(37, '825', '', '2024-06-03 11:55:50'),
(38, '826', '', '2024-06-03 11:58:20'),
(39, '827', '', '2024-06-03 12:01:46'),
(40, '828', '', '2024-06-03 12:02:51'),
(41, '829', '', '2024-06-03 12:03:37'),
(42, '830', '', '2024-06-03 12:07:11'),
(43, '831', '', '2024-06-03 12:17:25'),
(44, '832', '', '2024-06-03 12:22:38');

-- --------------------------------------------------------

--
-- Table structure for table `emp_experience`
--

CREATE TABLE `emp_experience` (
  `id` int(11) NOT NULL,
  `c_name` text NOT NULL,
  `exp` int(10) NOT NULL,
  `job_nat` varchar(12) NOT NULL,
  `salary` varchar(20) NOT NULL,
  `addr` text NOT NULL,
  `dpt` varchar(15) NOT NULL,
  `ph_no` varchar(12) NOT NULL,
  `des` varchar(15) NOT NULL,
  `f_year` date NOT NULL,
  `job_pro` text NOT NULL,
  `t_year` date NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `emp_experience`
--

INSERT INTO `emp_experience` (`id`, `c_name`, `exp`, `job_nat`, `salary`, `addr`, `dpt`, `ph_no`, `des`, `f_year`, `job_pro`, `t_year`, `delete_status`, `lab_id`) VALUES
(7, 'djfkhkdjh', 0, 'Part Time', '10000', 'dbfkjdbjk', '11', '5656565656', '----Select Desi', '1997-10-10', 'dbgkjdbkj', '1997-10-10', 0, '3'),
(8, '', 0, '---Select Jo', '', '', '----Select Depa', '', '----Select Desi', '0000-00-00', '', '0000-00-00', 1, '2');

-- --------------------------------------------------------

--
-- Table structure for table `emp_profile`
--

CREATE TABLE `emp_profile` (
  `id` int(11) NOT NULL,
  `res_no` varchar(10) NOT NULL,
  `dob` date NOT NULL,
  `photo` varchar(150) NOT NULL,
  `emp_code` varchar(20) NOT NULL,
  `father_name` text NOT NULL,
  `sal` varchar(20) NOT NULL,
  `mother_name` text NOT NULL,
  `emp_fname` text NOT NULL,
  `job_type` varchar(30) NOT NULL,
  `emp_lname` text NOT NULL,
  `dept` varchar(20) NOT NULL,
  `desig` varchar(20) NOT NULL,
  `emp_type` varchar(10) NOT NULL,
  `esi_no` varchar(15) NOT NULL,
  `address` varchar(30) NOT NULL,
  `j_date` date NOT NULL,
  `pf_no` varchar(15) NOT NULL,
  `state` varchar(15) NOT NULL,
  `gender` varchar(20) NOT NULL,
  `pan_no` varchar(15) NOT NULL,
  `city` text NOT NULL,
  `mar_status` varchar(25) NOT NULL,
  `nation` varchar(20) NOT NULL,
  `pin` varchar(10) NOT NULL,
  `bank_ano` varchar(15) NOT NULL,
  `b_group` varchar(20) NOT NULL,
  `ph_no` varchar(12) NOT NULL,
  `bank_name` text NOT NULL,
  `cur_emp` varchar(15) NOT NULL,
  `email` varchar(25) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `emp_profile`
--

INSERT INTO `emp_profile` (`id`, `res_no`, `dob`, `photo`, `emp_code`, `father_name`, `sal`, `mother_name`, `emp_fname`, `job_type`, `emp_lname`, `dept`, `desig`, `emp_type`, `esi_no`, `address`, `j_date`, `pf_no`, `state`, `gender`, `pan_no`, `city`, `mar_status`, `nation`, `pin`, `bank_ano`, `b_group`, `ph_no`, `bank_name`, `cur_emp`, `email`, `delete_status`, `lab_id`) VALUES
(7, 'jkjkkj  kj', '1997-12-10', '', 'jbgkjdfbk', 'kjbkjb', 'Master', 'bkjbkjb', 'kjbjkb', 'Permanent', 'bkbkj kdjgkdj', '11', '7', '---Select ', 'jkjbjkb', 'bkjbk', '1997-12-12', 'kjkjbkj', 'jbkjbk', 'Male', 'kjkh', 'hjkhk', 'Married', '8', 'kjkjhjk', 'jkhkjhkj', '24', '5656565656', 'kjbkjbjk', 'Yes', 'kdjfhgkjd@Jkj.co', 0, '3'),
(8, '', '0000-00-00', '', '', '', '---Please Select Sal', '', '', '---Please Select Job Type---', '', '----Select Departmen', '----Select Designati', '---Select ', '', '', '0000-00-00', '', '', '---Select Gender---', '', '', '---Select Gender---', '----Select Nationali', '', '', '----Select Blood Gro', '', '', '---Select Statu', '', 1, '2');

-- --------------------------------------------------------

--
-- Table structure for table `emp_qualification`
--

CREATE TABLE `emp_qualification` (
  `id` int(11) NOT NULL,
  `qual` text NOT NULL,
  `sub` text NOT NULL,
  `board` text NOT NULL,
  `specialization` text NOT NULL,
  `yop` varchar(10) NOT NULL,
  `remark` varchar(20) NOT NULL,
  `grade` varchar(10) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `emp_qualification`
--

INSERT INTO `emp_qualification` (`id`, `qual`, `sub`, `board`, `specialization`, `yop`, `remark`, `grade`, `delete_status`, `lab_id`) VALUES
(7, 'kjbdkj', 'kjkjgdfgkj', 'kjbjkbkjbk', 'kjbkbjk', 'kjbkjbk', 'kjbkj', 'kjbkjbk', 0, '3'),
(8, '', '', '', '', '', '', '', 1, '2');

-- --------------------------------------------------------

--
-- Table structure for table `final_report`
--

CREATE TABLE `final_report` (
  `id` int(11) NOT NULL,
  `report` int(11) NOT NULL,
  `check` int(11) NOT NULL,
  `print_report` int(11) NOT NULL,
  `test` int(11) NOT NULL,
  `result` text NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gender`
--

CREATE TABLE `gender` (
  `id` bigint(20) NOT NULL,
  `value` text NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT 0,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gender`
--

INSERT INTO `gender` (`id`, `value`, `delete_status`, `lab_id`) VALUES
(1, 'Male', 0, '2'),
(2, 'Female', 0, '2'),
(3, 'Male', 0, '9'),
(4, 'Female', 0, '9');

-- --------------------------------------------------------

--
-- Table structure for table `groups`
--

CREATE TABLE `groups` (
  `id` int(11) NOT NULL,
  `role_name` varchar(25) NOT NULL,
  `role_disc` varchar(25) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `power` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `groups`
--

INSERT INTO `groups` (`id`, `role_name`, `role_disc`, `delete_status`, `power`) VALUES
(1, 'superadmin', 'Super Admin', 0, 1),
(8, 'labassistant', 'assistanr', 0, 0),
(9, 'doctor', 'Doctor', 0, 2);

-- --------------------------------------------------------

--
-- Table structure for table `import_excel`
--

CREATE TABLE `import_excel` (
  `id` int(11) NOT NULL,
  `emp_code` varchar(15) NOT NULL,
  `emp_fname` text NOT NULL,
  `emp_lname` text NOT NULL,
  `dept` varchar(15) NOT NULL,
  `desig` varchar(15) NOT NULL,
  `j_date` date NOT NULL,
  `gender` varchar(15) NOT NULL,
  `city` text NOT NULL,
  `ph_no` varchar(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `id` bigint(20) NOT NULL,
  `d_name` varchar(25) NOT NULL,
  `mob` varchar(12) NOT NULL,
  `cur_date` date NOT NULL,
  `receipt_no` varchar(50) NOT NULL,
  `patientcode` varchar(15) NOT NULL,
  `f_name` text NOT NULL,
  `l_name` text NOT NULL,
  `age` text NOT NULL,
  `mobile` varchar(12) NOT NULL,
  `email` text NOT NULL,
  `gender` varchar(15) NOT NULL,
  `discount` double(10,2) NOT NULL,
  `paid` double(10,2) NOT NULL,
  `due` double(10,2) NOT NULL,
  `subtotal` double(10,2) NOT NULL,
  `final_total` double(10,2) NOT NULL,
  `month` varchar(25) NOT NULL,
  `payment` text NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `approve_status` text NOT NULL DEFAULT 'Pending',
  `approve_date` text NOT NULL,
  `childtype` text NOT NULL,
  `agechild` text NOT NULL,
  `sample_time` text NOT NULL,
  `report_time` text NOT NULL,
  `patienttype` text NOT NULL,
  `lab_id` text NOT NULL,
  `service_tax` text NOT NULL,
  `dob` text NOT NULL,
  `notes` text NOT NULL,
  `auth_name` text NOT NULL,
  `auth_role` text NOT NULL,
  `auth_category` text NOT NULL,
  `prefix_name` text NOT NULL,
  `lab_code` text NOT NULL,
  `department_code` text NOT NULL,
  `number_digit` text NOT NULL,
  `receipt_no_full` text NOT NULL,
  `patient_prefix` text NOT NULL,
  `patient_labcode` text NOT NULL,
  `patient_department_code` text NOT NULL,
  `patient_number_digit` text NOT NULL,
  `patient_code_full` text NOT NULL,
  `invoice_no` text NOT NULL,
  `submitted_time` text NOT NULL,
  `auth_technician` text NOT NULL,
  `auth_doc_esign` text NOT NULL,
  `auth_tech_sign` text NOT NULL,
  `due_amount` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`id`, `d_name`, `mob`, `cur_date`, `receipt_no`, `patientcode`, `f_name`, `l_name`, `age`, `mobile`, `email`, `gender`, `discount`, `paid`, `due`, `subtotal`, `final_total`, `month`, `payment`, `delete_status`, `approve_status`, `approve_date`, `childtype`, `agechild`, `sample_time`, `report_time`, `patienttype`, `lab_id`, `service_tax`, `dob`, `notes`, `auth_name`, `auth_role`, `auth_category`, `prefix_name`, `lab_code`, `department_code`, `number_digit`, `receipt_no_full`, `patient_prefix`, `patient_labcode`, `patient_department_code`, `patient_number_digit`, `patient_code_full`, `invoice_no`, `submitted_time`, `auth_technician`, `auth_doc_esign`, `auth_tech_sign`, `due_amount`) VALUES
(792, '173', '9999999999', '2024-04-15', '01005', '01003', 'Ganesh Kumar', '', '25', '', '', 'Male', 0.00, 185.00, 0.00, 185.00, 185.00, '', 'Credit', 0, 'Approved', '2024-04-18T11:27:45', 'Years', '', '2024-04-15T16:03:33', '2024-04-18T11:27:34', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01005', 'HACL', 'PM', '', '5', 'HACLPM01004', 'HACLIN01003', '', 'Authorised Technician', '', '', '155'),
(793, '173', '9999999999', '2024-04-18', '01006', '01004', 'Ganesh', '', '25', '', '', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', 'Cash', 0, 'Pending', '', 'Years', '', '2024-04-18T11:31:56', '2024-04-18T11:31:56', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01006', 'HACL', 'PM', '', '5', 'HACLPM01004', 'HACLIN01004', '', '', '', '', '400'),
(794, '173', '9999999999', '2024-04-18', '01007', '01005', 'Banumathi', '', '48', '', '', 'Female', 0.00, 400.00, 0.00, 400.00, 400.00, '', '', 0, 'Approved', '2024-04-18T11:58:05', 'Years', '', '2024-04-18T11:57:30', '2024-04-18T11:58:05', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01007', 'HACL', 'PM', '', '5', 'HACLPM01005', 'HACLIN01005', '', '', '', '', ''),
(795, '173', '9999999999', '2024-04-30', '01008', '01006', 'gaesh kumar', '', '26', '', '', 'Male', 0.00, 0.00, 0.00, 0.00, 0.00, '', 'Cash', 0, 'Approved', '2024-04-30T12:47:09', 'Years', '', '2024-04-30T12:44:17', '2024-04-30T12:46:31', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01008', 'HACL', 'PM', '', '5', 'HACLPM01006', 'HACLIN01006', '', 'Authorised Technician', '', '', ''),
(796, '173', '9999999999', '2024-04-30', '01009', '01007', 'hghfghf', '', '26', '', '', 'Male', 0.00, 0.00, 0.00, 0.00, 0.00, '', '', 0, 'Approved', '2024-04-30T13:35:04', 'Years', '', '2024-04-30T13:34:44', '2024-04-30T13:35:04', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01009', 'HACL', 'PM', '', '5', 'HACLPM01007', 'HACLIN01007', '', '', '', '', ''),
(797, '173', '9999999999', '2024-04-30', '01010', '01008', 'jfghkjhk', '', '24', '', '', 'Male', 0.00, 0.00, 0.00, 0.00, 0.00, '', '', 0, 'Approved', '2024-04-30T13:47:03', 'Years', '', '2024-04-30T13:46:46', '2024-04-30T13:47:03', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01010', 'HACL', 'PM', '', '5', 'HACLPM01008', 'HACLIN01008', '', '', '', '', ''),
(798, '173', '9999999999', '2024-04-30', '01011', '01009', 'vijaya padian', '', '24', '', '', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', '', 0, 'Approved', '2024-04-30T18:01:48', 'Years', '', '2024-04-30T18:01:24', '2024-04-30T18:01:48', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01011', 'HACL', 'PM', '', '5', 'HACLPM01009', 'HACLIN01009', '', '', '', '', ''),
(799, '173', '9999999999', '2024-05-02', '01012', '01010', 'vxjx', '', '28', '8586587854', '', 'Male', 0.00, 0.00, 0.00, 0.00, 0.00, '', '', 0, 'Pending', '', 'Years', '', '2024-05-02T12:44:04', '2024-05-02T12:44:04', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01012', 'HACL', 'PM', '', '5', 'HACLPM01010', 'HACLIN01010', '', '', '', '', ''),
(800, '173', '9999999999', '2024-05-02', '01013', '01011', 'testing', '', '32', '5856589585', '', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', '', 0, 'Approved', '2024-05-02T12:47:47', 'Years', '', '2024-05-02T12:46:09', '2024-05-02T12:47:14', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01013', 'HACL', 'PM', '', '5', 'HACLPM01011', 'HACLIN01011', '', 'Authorised Technician', '', '', ''),
(801, '173', '9999999999', '2024-05-14', '01014', '01012', 'mosey', '', '28', '', '', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', '', 0, 'Pending', '', 'Years', '', '2024-05-14T11:44:32', '2024-05-14T11:20:28', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01014', 'HACL', 'PM', '', '5', 'HACLPM01012', 'HACLIN01012', '', '', '', '', ''),
(802, '173', '9999999999', '2024-05-14', '01015', '01013', 'mohan', '', '28', '', '', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', '', 0, 'Pending', '', 'Years', '', '2024-05-14T11:47:03', '2024-05-14T11:47:03', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01015', 'HACL', 'PM', '', '5', 'HACLPM01013', 'HACLIN01013', '', '', '', '', '200'),
(803, '173', '9999999999', '2024-05-14', '01016', '01014', 'Ganesh', '', '15', '08667616275', '', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', 'Credit', 0, 'Pending', '', 'Years', '', '2024-05-14T15:55:00', '2024-05-14T15:55', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01016', 'HACL', 'PM', '', '5', 'HACLPM01014', 'HACLIN01014', '', '', '', '', '100'),
(804, '173', '9999999999', '2024-05-15', '01017', '01015', 'Ganesh', '', '25', '08667616275', '', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', 'Cash', 0, 'Approved', '2024-05-15T12:48:30', 'Years', '', '2024-05-15T12:47:21', '2024-05-15T12:48:19', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01017', 'HACL', 'PM', '', '5', 'HACLPM01015', 'HACLIN01015', '', 'Authorised Technician', '', '', ''),
(805, '173', '9999999999', '2024-05-16', '01018', '01016', 'Karthikeswari', '', '64', '', '', 'Female', 0.00, 0.00, 0.00, 0.00, 0.00, '', '', 0, 'Pending', '', 'Years', '', '2024-05-16T07:04:45', '2024-05-16T07:04:45', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01018', 'HACL', 'PM', '', '5', 'HACLPM01016', 'HACLIN01016', '', '', '', '', ''),
(814, '173', '9999999999', '2024-05-16', '01027', '01025', 'sadasd', '', '23', '232312321', 'sadsdsad@dasdsd', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', '', 0, 'Approved', '2024-05-16T17:28:28', 'Years', '', '2024-05-16T17:27:57', '2024-05-16T17:28:28', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01027', 'HACL', 'PM', '', '5', 'HACLPM01025', 'HACLIN01025', '', '', '', '', ''),
(817, '173', '9999999999', '2024-05-16', '01030', '01028', 'Azar', '', '21', '1234567890', 'azar@gmail.com', 'Male', 0.00, 400.00, 0.00, 400.00, 400.00, '', '', 0, 'Approved', '2024-05-16T18:19:39', 'Years', '', '2024-05-16T18:18:57', '2024-05-16T18:19:39', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01030', 'HACL', 'PM', '', '5', 'HACLPM01028', 'HACLIN01028', '', '', '', '', ''),
(818, '173', '9999999999', '2024-05-17', '01031', '01029', 'Rajkumar', '', '51', '9047752499', '', 'Male', 0.00, 500.00, 0.00, 500.00, 500.00, '', '', 0, 'Pending', '', 'Years', '', '2024-05-17T09:05:55', '2024-05-17T09:05:55', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01031', 'HACL', 'PM', '', '5', 'HACLPM01029', 'HACLIN01029', '', '', '', '', ''),
(819, '173', '9999999999', '2024-05-17', '01032', '01030', 'Muthurajan ', '', '51', '', '', 'Male', 0.00, 900.00, 0.00, 900.00, 900.00, '', '', 0, 'Approved', '2024-05-17T09:16:40', 'Years', '', '2024-05-17T09:15:30', '2024-05-17T09:16:40', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01032', 'HACL', 'PM', '', '5', 'HACLPM01030', 'HACLIN01030', '', '', '', '', ''),
(820, '173', '9999999999', '2024-05-27', '01033', '01031', 'ganesh kumar cgk', '', '25', '8787858589', '', 'Male', 0.00, 0.00, 0.00, 0.00, 0.00, '', '', 0, 'Approved', '2024-05-27T11:21:47', 'Years', '', '2024-05-27T10:48:27', '2024-05-27T11:19:33', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01033', 'HACL', 'PM', '', '5', 'HACLPM01031', 'HACLIN01031', '', 'Authorised Technician', '', '', ''),
(821, '173', '9999999999', '2024-05-27', '01034', '01032', 'vijaya panian', '', '21', '8562584526', '', 'Male', 0.00, 0.00, 0.00, 0.00, 0.00, '', '', 0, 'Approved', '2024-05-27T11:36:46', 'Years', '', '2024-05-27T11:34:22', '2024-05-27T11:36:46', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01034', 'HACL', 'PM', '', '5', 'HACLPM01032', 'HACLIN01032', '', '', '', '', ''),
(822, '173', '9999999999', '2024-05-31', '01035', '01033', 'Ganesh Kumar', '', '25', '7678787678', '', 'Male', 0.00, 200.00, 0.00, 200.00, 200.00, '', 'Cash', 0, 'Approved', '2024-05-31T10:25:38', 'Years', '', '2024-05-31T10:21:02', '2024-05-31T10:25:38', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01035', 'HACL', 'PM', '', '5', 'HACLPM01033', 'HACLIN01033', '', '', '', '', ''),
(823, '173', '', '2024-06-01', '01036', '01034', 'BALASARASSWATHI', '', '48', '+91 86374066', '', 'Female', 0.00, 50.00, 0.00, 50.00, 50.00, '', '', 0, 'Approved', '2024-06-01T07:51:42', 'Years', '', '2024-06-01T07:49:55', '2024-06-01T07:51:42', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01036', 'HACL', 'PM', '', '5', 'HACLPM01034', 'HACLIN01034', '', '', '', '', ''),
(824, '173', '9999999999', '2024-06-03', '01037', '01035', 'Maheswari', '', '48', '', '', 'Female', 0.00, 0.00, 0.00, 0.00, 0.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03T17:22:57', '2024-06-03T17:22:57', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01037', 'HACL', 'PM', '', '5', 'HACLPM01035', 'HACLIN01035', '', '', '', '', ''),
(825, '173', '9999999999', '2024-06-03', '01038', '01036', 'RAJAGOPAL', '', '58', '', '', 'Male', 0.00, 50.00, 0.00, 50.00, 50.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03T17:25:24', '2024-06-03T17:25:24', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01038', 'HACL', 'PM', '', '5', 'HACLPM01036', 'HACLIN01036', '', '', '', '', ''),
(826, '173', '9999999999', '2024-06-03', '01039', '01037', 'JEBARAJ', '', '50', '', '', 'Male', 0.00, 50.00, 0.00, 50.00, 50.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03T17:27:13', '2024-06-03T17:27:13', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01039', 'HACL', 'PM', '', '5', 'HACLPM01037', 'HACLIN01037', '', '', '', '', ''),
(827, '173', '9999999999', '2024-06-03', '01040', '01038', 'DEVA SAGAYAM', '', '55', '', '', 'Male', 0.00, 50.00, 0.00, 50.00, 50.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03T17:29:04', '2024-06-03T17:29:04', 'Mr', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01040', 'HACL', 'PM', '', '5', 'HACLPM01038', 'HACLIN01038', '', '', '', '', ''),
(828, '173', '9999999999', '2024-06-03', '01041', '01039', 'HEMA', '', '36', '', '', 'Female', 0.00, 200.00, 0.00, 200.00, 200.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03 17:31:46', '2024-06-03T17:31:46', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01040', 'HACL', 'PM', '', '5', 'HACLPM01039', 'HACLIN01039', '', '', '', '', ''),
(829, '173', '9999999999', '2024-06-03', '01042', '01040', 'SANGAREESWARI', '', '71', '', '', 'Female', 0.00, 500.00, 0.00, 500.00, 500.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03 17:32:51', '2024-06-03T17:32:51', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01040', 'HACL', 'PM', '', '5', 'HACLPM01040', 'HACLIN01040', '', '', '', '', ''),
(830, '173', '9999999999', '2024-06-03', '01043', '01041', 'PARASAKTHI', '', '73', '', '', 'Female', 0.00, 50.00, 0.00, 50.00, 50.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03T17:36:21', '2024-06-03T17:36:21', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01043', 'HACL', 'PM', '', '5', 'HACLPM01041', 'HACLIN01041', '', '', '', '', ''),
(831, '179', '1', '2024-06-03', '01044', '01042', 'KARUPAYEE', '', '58', '', '', 'Female', 0.00, 650.00, 0.00, 650.00, 650.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03T17:44:34', '2024-06-03T17:44:34', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01044', 'HACL', 'PM', '', '5', 'HACLPM01042', 'HACLIN01042', '', '', '', '', ''),
(832, '178', '', '2024-06-03', '01045', '01043', 'BACKIYALAKSHMI', '', '51', '', '', 'Female', 0.00, 400.00, 0.00, 400.00, 400.00, '', '', 0, 'Pending', '', 'Years', '', '2024-06-03 17:47:25', '2024-06-03T17:47:25', 'Mrs', '9', '', '', '', '', '', '', 'HACL', 'TN', '', '5', 'HACLTN01044', 'HACL', 'PM', '', '5', 'HACLPM01043', 'HACLIN01043', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `item_inward`
--

CREATE TABLE `item_inward` (
  `id` int(11) NOT NULL,
  `inw_date` date NOT NULL,
  `bill` int(20) NOT NULL,
  `vendor` tinyint(2) NOT NULL,
  `final_total` double(10,2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `item_inward`
--

INSERT INTO `item_inward` (`id`, `inw_date`, `bill`, `vendor`, `final_total`, `delete_status`, `lab_id`) VALUES
(23, '2024-02-06', 2186, 6, 12500.00, 0, '2'),
(24, '2024-02-12', 1054, 7, 500.00, 0, '2'),
(25, '2024-02-12', 2427, 7, 200.00, 0, '3');

-- --------------------------------------------------------

--
-- Table structure for table `item_master`
--

CREATE TABLE `item_master` (
  `id` int(11) NOT NULL,
  `itm_type` tinyint(2) NOT NULL,
  `item_name` text NOT NULL,
  `item_disc` text NOT NULL,
  `opening_balance` int(15) NOT NULL,
  `item_rate` int(15) NOT NULL,
  `stock` int(11) NOT NULL,
  `item_status` tinyint(2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `item_master`
--

INSERT INTO `item_master` (`id`, `itm_type`, `item_name`, `item_disc`, `opening_balance`, `item_rate`, `stock`, `item_status`, `delete_status`, `lab_id`) VALUES
(6, 9, '1mm Tube', '', 0, 25, 499, 0, 0, '2'),
(7, 10, 'test tube 6mms', '', 0, 100, 11, 0, 0, '3');

-- --------------------------------------------------------

--
-- Table structure for table `item_master_history`
--

CREATE TABLE `item_master_history` (
  `item_master_history_id` bigint(20) NOT NULL,
  `item_master_id` text NOT NULL,
  `qty` text NOT NULL,
  `reason` text NOT NULL,
  `p_bill` text NOT NULL,
  `date` date NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_master_history`
--

INSERT INTO `item_master_history` (`item_master_history_id`, `item_master_id`, `qty`, `reason`, `p_bill`, `date`, `created_on`) VALUES
(37, '6', '500', 'purchase', '23', '2024-02-06', '2024-02-06 10:12:30'),
(38, '7', '5', 'purchase', '24', '2024-02-12', '2024-02-12 11:12:16'),
(39, '7', '2', 'purchase', '25', '2024-02-12', '2024-02-12 11:13:40');

-- --------------------------------------------------------

--
-- Table structure for table `item_type`
--

CREATE TABLE `item_type` (
  `id` int(11) NOT NULL,
  `i_type` varchar(30) NOT NULL,
  `item_disc` text NOT NULL,
  `i_status` tinyint(2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `item_type`
--

INSERT INTO `item_type` (`id`, `i_type`, `item_disc`, `i_status`, `delete_status`, `lab_id`) VALUES
(9, 'Tubes', '', 0, 0, '2'),
(10, 'test tubes name', '\n                                                    \n                                                    \n                                                    \n                                                ', 0, 0, '3');

-- --------------------------------------------------------

--
-- Table structure for table `i_inward`
--

CREATE TABLE `i_inward` (
  `id` int(11) NOT NULL,
  `itm_type` tinyint(2) NOT NULL,
  `item_name` varchar(15) NOT NULL,
  `quantity` int(11) NOT NULL,
  `item_rate` int(10) NOT NULL,
  `expiry_date` text NOT NULL,
  `adjust_stock` text NOT NULL,
  `itm_inward_l_id` int(11) NOT NULL,
  `total` double(10,2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `i_inward`
--

INSERT INTO `i_inward` (`id`, `itm_type`, `item_name`, `quantity`, `item_rate`, `expiry_date`, `adjust_stock`, `itm_inward_l_id`, `total`, `delete_status`) VALUES
(56, 9, '6', 500, 25, '', '500', 23, 12500.00, 0),
(57, 10, '7', 5, 100, '2024-02-23', '5', 24, 500.00, 0),
(58, 10, '7', 2, 100, '2024-02-15', '2', 25, 200.00, 0);

--
-- Triggers `i_inward`
--
DELIMITER $$
CREATE TRIGGER `add_stock` AFTER INSERT ON `i_inward` FOR EACH ROW BEGIN
    DECLARE item_quantity INT;
    DECLARE item_names VARCHAR(255);

    SELECT quantity, item_name INTO item_quantity, item_names
    FROM i_inward
    WHERE id = NEW.id;

    UPDATE item_master
    SET stock = stock + item_quantity
    WHERE id = item_names;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `delete_stock` AFTER DELETE ON `i_inward` FOR EACH ROW BEGIN  
    UPDATE item_master
    SET stock = stock - old.quantity
    WHERE id = old.item_name;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `leaves`
--

CREATE TABLE `leaves` (
  `id` int(11) NOT NULL,
  `emp_id` tinyint(2) NOT NULL,
  `desig` varchar(20) NOT NULL,
  `leave_date` date NOT NULL,
  `leave_typ` int(11) NOT NULL,
  `reason` text NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `leaves`
--

INSERT INTO `leaves` (`id`, `emp_id`, `desig`, `leave_date`, `leave_typ`, `reason`, `delete_status`, `lab_id`) VALUES
(3, 7, 'Pathalogys', '2024-02-12', 0, 'dgdgdg', 0, '3');

-- --------------------------------------------------------

--
-- Table structure for table `ledger_group`
--

CREATE TABLE `ledger_group` (
  `id` int(11) NOT NULL,
  `ledger_name` text NOT NULL,
  `under_group` varchar(25) NOT NULL,
  `trial_balance` varchar(10) NOT NULL,
  `profit_loss` varchar(10) NOT NULL,
  `balance_sheet` varchar(10) NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `l_group`
--

CREATE TABLE `l_group` (
  `id` int(11) NOT NULL,
  `gr_name` varchar(20) NOT NULL,
  `gr_disc` text NOT NULL,
  `gr_status` tinyint(2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `nationality`
--

CREATE TABLE `nationality` (
  `id` int(11) NOT NULL,
  `nationality` text NOT NULL,
  `nsh_name` varchar(15) NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `nationality`
--

INSERT INTO `nationality` (`id`, `nationality`, `nsh_name`, `delete_status`) VALUES
(1, 'Indain ', 'Ind', 1),
(6, 'USA', 'USA', 1),
(7, 'australiasdfsdf', 'audfs', 1),
(8, 'Indian', '\n              ', 0),
(9, 'jjgjhg', '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `notes`
--

CREATE TABLE `notes` (
  `id` bigint(20) NOT NULL,
  `notes_values` text NOT NULL,
  `lab_id` text NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notes`
--

INSERT INTO `notes` (`id`, `notes_values`, `lab_id`, `delete_status`) VALUES
(2, 'notes details comes here and edited', '2', 0),
(3, 'Report Notes Come Here', '9', 0);

-- --------------------------------------------------------

--
-- Table structure for table `pathology_stock`
--

CREATE TABLE `pathology_stock` (
  `id` bigint(20) NOT NULL,
  `master_id` text NOT NULL,
  `test_id` text NOT NULL,
  `qty` text NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pathology_stock`
--

INSERT INTO `pathology_stock` (`id`, `master_id`, `test_id`, `qty`, `lab_id`) VALUES
(18, '7', '155', '1', '3');

-- --------------------------------------------------------

--
-- Table structure for table `pathology_test`
--

CREATE TABLE `pathology_test` (
  `id` bigint(20) NOT NULL,
  `testcode` varchar(30) NOT NULL,
  `t_disc` text NOT NULL,
  `category` tinyint(2) NOT NULL,
  `report_heading` varchar(25) NOT NULL,
  `charge` double(10,2) NOT NULL,
  `c_out` text NOT NULL,
  `report_delivery` text NOT NULL,
  `type` text NOT NULL,
  `t_status` tinyint(2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pathology_test`
--

INSERT INTO `pathology_test` (`id`, `testcode`, `t_disc`, `category`, `report_heading`, `charge`, `c_out`, `report_delivery`, `type`, `t_status`, `delete_status`, `lab_id`) VALUES
(595, 'TEST-00151', 'CBC - Complete Blood Count', 2, 'Quantitative', 200.00, 'yes', '', 'Whole Blood', 0, 0, '9'),
(604, 'TEST-003', 'Differential Count', 2, 'Quantitative', 0.00, 'yes', '', 'Blood', 0, 0, '9'),
(605, 'TEST-004', 'Haemoglobin', 6, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(606, 'TEST-005', 'ESR', 2, 'Quantitative', 0.00, 'yes', '', 'Blood', 0, 0, '9'),
(607, 'TEST-006', 'Glucose Fasting', 6, 'Quantitative', 50.00, '', '', 'Plasma', 0, 0, '9'),
(608, 'TEST-007', 'Glucose Post prandial', 6, 'Quantitative', 50.00, '', '', 'Plasma', 0, 0, '9'),
(609, 'TEST-008', 'Random  Blood Glucose', 6, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(610, 'TEST-009', 'Blood Urea', 6, 'Quantitative', 0.00, '', '', 'Serum', 0, 0, '9'),
(611, 'TEST-0010', 'Serum Creatinine', 6, 'Quantitative', 0.00, '', '', 'Serum', 0, 0, '9'),
(612, 'TEST-0011', 'LIPID PROFILE', 6, 'Quantitative', 450.00, 'yes', '', 'Serum', 0, 0, '9'),
(613, 'TEST-0012', 'Serum Total cholesterol', 6, 'Quantitative', 0.00, '', '', 'serum', 0, 0, '9'),
(614, 'TEST-0013', 'LIVER FUNCTION TEST', 6, 'Quantitative', 0.00, 'yes', '', 'Serum', 0, 0, '9'),
(615, 'TEST-0014', 'Serum Total Bilirubin', 6, 'Quantitative', 0.00, '', '', 'serum', 0, 0, '9'),
(616, 'TEST-0015', 'Serum Direct Bilirubin', 6, 'Quantitative', 0.00, '', '', 'serum', 0, 0, '9'),
(617, 'TEST-0016', 'Serum indirect Bilirubin', 6, 'Quantitative', 0.00, '', '', 'serum', 0, 0, '9'),
(618, 'TEST-0017', 'CRP', 28, 'Quantitative', 0.00, '', '', 'Serology', 0, 0, '9'),
(619, 'TEST-0018', 'Uric Acid', 6, 'Quantitative', 0.00, '', '', 'Serum', 0, 0, '9'),
(620, 'TEST-0019', 'Polymorphs', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(621, 'TEST-0020', 'Lymphocytes', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(622, 'TEST-0021', 'Eosinophils', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(623, 'TEST-0022', 'Total RBC Count', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(624, 'TEST-0023', 'PCV', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(625, 'TEST-0024', 'MCV', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(626, 'TEST-0025', 'MCH', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(627, 'TEST-0026', 'MCHC', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(628, 'TEST-0027', 'Platelet Count', 2, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(629, 'TEST-0028', 'URINE ROUTINE', 13, 'Qualitative', 100.00, 'yes', '', 'Urine', 0, 0, '9'),
(630, 'TEST-0029', 'BILE SALT', 13, 'Qualitative', 0.00, '', '', 'Urine', 0, 0, '9'),
(631, 'TEST-0030', 'BILE PIGMENT', 13, 'Qualitative', 0.00, '', '', 'Urine', 0, 0, '9'),
(632, 'TEST-0031', 'BLOOD TEST', 12, 'Quantitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(633, 'TEST-0032', 'Macroscopic & Microscopic Method', 34, 'Quantitative', 0.00, 'yes', '', 'Semen', 0, 0, '9'),
(634, 'TEST-0033', 'Microscopy', 34, 'Quantitative', 0.00, 'yes', '', 'Semen', 0, 0, '9'),
(635, 'TEST-0034', 'Motility', 34, 'Quantitative', 0.00, 'yes', '', 'Semen', 0, 0, '9'),
(636, 'TEST-0035', 'HCV', 28, 'Qualitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(637, 'TEST-0036', 'HBsAg', 28, 'Qualitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(638, 'TEST-0037', 'HIV  I& II', 28, 'Qualitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(639, 'TEST-0038', 'DENGUE ( Card Test)', 28, 'Qualitative', 0.00, 'yes', '', 'Blood', 0, 0, '9'),
(640, 'TEST-0039', 'ORAL GLUCOSE CHALLENGE TEST', 6, 'Quantitative', 0.00, 'yes', '', 'Blood', 0, 0, '9'),
(641, 'TEST-0040', 'Widal Test ', 28, 'Qualitative', 0.00, 'yes', '', 'Blood', 0, 0, '9'),
(642, 'TEST-0041', 'ELECTROLYTES', 6, 'Quantitative', 450.00, 'yes', '', 'Serum', 0, 0, '9'),
(643, 'TEST-003', 'SYPHILIS', 28, 'Qualitative', 0.00, '', '', 'Blood', 0, 0, '9'),
(644, 'TEST-004', 'HbA1c', 6, 'Quantitative', 400.00, '', '', 'Blood', 0, 0, '9'),
(645, 'TEST-005', 'eAG', 6, 'Quantitative', 0.00, '', '', 'Whole Blood', 0, 0, '9'),
(646, 'TEST-006', 'UREABUNNITROGEN', 6, 'Quantitative', 0.00, '', '', 'Serum', 0, 0, '9'),
(647, 'TEST-007', 'BUN CREATININE/RADIO', 6, 'Quantitative', 0.00, '', '', 'Serum', 0, 0, '9'),
(648, 'TEST-008', 'BLOOD GROUP', 2, 'Quantitative', 30.00, '', '', 'Whole Blood', 0, 0, '9'),
(649, 'TEST-009', 'TFT-Thyroid Function Test', 28, 'Qualitative', 400.00, '', '', 'Serology', 0, 0, '9'),
(650, 'TEST-0010', 'Anti HSV IgG', 28, 'Quantitative', 535.00, '', '', 'Blood', 0, 0, '9'),
(651, 'TEST-0011', 'Anti HSV IgM', 28, 'Quantitative', 535.00, '', '', 'Blood', 0, 0, '9'),
(652, 'TEST-0012', 'Seum bilirubin', 6, 'Quantitative', 200.00, '', '', 'Blood', 0, 0, '9'),
(653, 'TEST-0013', 'NIPT ', 7, 'Quantitative', 8000.00, '', '', 'Blood', 0, 0, '9'),
(654, 'TEST-0014', 'RENAL FUNCTION TEST', 6, 'Quantitative', 0.00, 'yes', '', 'Serum', 0, 0, '9'),
(655, 'TEST-0015', 'CA 125', 28, 'Quantitative', 650.00, '', '', 'Serum', 0, 0, '9');

-- --------------------------------------------------------

--
-- Table structure for table `patient`
--

CREATE TABLE `patient` (
  `id` int(11) NOT NULL,
  `patientcode` varchar(15) NOT NULL,
  `f_name` varchar(20) NOT NULL,
  `l_name` varchar(20) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `photo` varchar(150) NOT NULL,
  `email` varchar(30) NOT NULL,
  `patient_bg` varchar(15) NOT NULL,
  `gender` varchar(15) NOT NULL,
  `dob` text NOT NULL,
  `age` text NOT NULL,
  `address` text NOT NULL,
  `p_status` tinyint(2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `agechild` text NOT NULL,
  `type` text NOT NULL,
  `lab_id` text NOT NULL,
  `prefix_name` text NOT NULL,
  `lab_code` text NOT NULL,
  `department_code` text NOT NULL,
  `number_digit` text NOT NULL,
  `patientcode_full` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `patient`
--

INSERT INTO `patient` (`id`, `patientcode`, `f_name`, `l_name`, `mobile`, `photo`, `email`, `patient_bg`, `gender`, `dob`, `age`, `address`, `p_status`, `delete_status`, `agechild`, `type`, `lab_id`, `prefix_name`, `lab_code`, `department_code`, `number_digit`, `patientcode_full`) VALUES
(30, 'MR0001', 'patientname', '', '7777777777', '', 'patientname@gmail.com', 'O+', 'Female', '0000-00-00', '35', '', 0, 0, '', '', '2', '', '', '', '', ''),
(31, 'MR00031', 'Vijayapandi', '', '8508475639', '', 'vxjxnew@gmail.com', 'B-', 'Male', '0000-00-00', '24', '', 0, 0, '', '', '2', '', '', '', '', ''),
(32, 'MR00032', 'vijay', '', '8489497496', '', '', '', 'Male', '0000-00-00', '27', '', 0, 0, '', '', '2', '', '', '', '', ''),
(33, 'MR00032', 'vijaykumar', '', '7395885831', '', '', '', 'Male', '0000-00-00', '27', '', 0, 0, '', '', '2', '', '', '', '', ''),
(34, 'MR00034', 'anbu', '', '', '', '', '', 'Female', '0000-00-00', '19', '', 0, 0, '', '', '2', '', '', '', '', ''),
(35, 'MR00035', 'testing patient', '', '8667616275', '', 'test@gmail.com', 'A+', 'Child', '', '0', 'Month', 0, 0, '5', '', '2', '', '', '', '', ''),
(36, 'MR00036', 'ananth', '', '88499990898', '', '', '', 'Male', '', '45', '', 0, 0, '', '', '2', '', '', '', '', ''),
(37, 'MR00037', 'Ganesh', '', '08667616275', '', 'dfdgkdkjhk@Kjhk.com', 'A-', 'Male', '', '12', 'Month', 0, 0, '', '', '2', '', '', '', '', ''),
(38, 'MR00038', 'Ganesh kumar', '', '08667616275', '', 'ganeshkumarcgk97@gmail.com', 'A+', 'Male', '', '26', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(39, 'MR00039', 'rajammal', '', '....', '', '', '', 'Female', '', '50', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(40, 'MR00040', 'palaniyammal', '', '.', '', '', '', 'Female', '', '56', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(41, 'MR00041', 'rajammal', '', '.', '', '', '', 'Female', '', '50', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(42, 'MR00042', 'palni', '', '.', '', '', '', 'Male', '', '34', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(43, 'MR00043', 'Ganesh', '', '8667616275', '', 'kjhgkjh@Kjkjk.com', '', 'Male', '', '35', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(44, 'MR00044', 'ananthi', '', '7878787878', '', '', '', 'Female', '', '18', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(45, 'MR00045', 'patient nam', '', '8985658658', '', 'jkjhkhkj@fdfd.co', 'A+', 'Male', '', '35', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(46, 'MR00046', 'kjdhkdhk', '', '5448455258', '', '', '', 'Male', '', '10', 'Date', 0, 0, '', '', '2', '', '', '', '', ''),
(47, 'MR00047', 'vijay', '', '8508475639', '', '', '', 'Female', '', '10', 'Month', 0, 0, '', '', '2', '', '', '', '', ''),
(48, 'MR00048', 'kjgdkjfgk', '', '8565859856', '', '', 'A+', 'Female', '', '12', 'Month', 0, 0, '', '', '2', '', '', '', '', ''),
(49, 'MR00049', 'kjvkdvkkj', '', '7854858595', '', 'jkkjkj@Kjkj.com', 'A+', 'Male', '', '10', 'Date', 0, 0, '', '', '2', '', '', '', '', ''),
(50, 'MR00050', 'roja', '', '7810087364', '', '', '', 'Female', '', '24', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(51, 'MR00051', 'Ganesh', '', '5858985485', '', '', 'A+', 'Male', '', '26', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(52, 'MR00052', 'rijola', '', '8489763816', '', '', '', 'Female', '', '1', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(53, 'MR00053', 'rani', '', '7687656579', '', '', '', 'Female', '', '56', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(54, 'MR00054', 'mani', '', '55654715425', '', '', '', 'Male', '', '34', 'Year', 0, 0, '', '', '2', '', '', '', '', ''),
(55, 'MR00055', 'antony', '', '8589585958', '', 'djgdjb@jk.com', 'A+', 'Male', '', '2', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(56, 'MR00056', 'partibaa', '', '5865845625', '', '', 'A+', 'Male', '', '2', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(57, 'MR00057', 'mrx', '', '8508475639', '', '', '', 'Male', '', '1.5', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(58, 'MR00058', 'kjddjkh', '', '8565859854', '', '', '', 'Male', '', '2', 'Month', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(59, 'MR00059', 'ananthi', '', '7777777777', '', '', '', 'Male', '', '55', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(60, 'MR00060', 'karthick', '', '8548568595', '', '', 'A+', 'Male', '', '12', 'Year', 0, 0, '', 'Master', '2', '', '', '', '', ''),
(61, 'MR00061', 'ananth', '', '5658595856', '', '', 'A+', 'Male', '', '45', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(62, 'MR00062', 'anitha', '', '....', '', '', '', 'Female', '', '15', 'Date', 0, 0, '', 'Mrs', '2', '', '', '', '', ''),
(63, 'MR00063', 'vijay', '', '...', '', '', '', 'Male', '', '67', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(64, 'MR00064', 'KARPAGAVALLI', '', '9698423656', '', '', '', 'Female', '', '36', 'Year', 0, 0, '', 'Mrs', '2', '', '', '', '', ''),
(65, 'MR00065', 'Ganesh', '', '8667616275', '', '', '', 'Male', '', '15', 'Year', 0, 0, '', 'Mr', '3', '', '', '', '', ''),
(66, 'MR00066', 'jhgkdjghdkj', '', '78878878878', '', '', '', 'Male', '', '15', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(67, 'MR00067', 'Ganesh', '', '7777777777', '', '', '', 'Male', '', '', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(68, 'MR00068', 'kfkjshfjk', '', '5859875895', '', '', 'A+', 'Child', '2023-12-10', '2', 'Month', 0, 0, '', 'Child', '2', '', '', '', '', ''),
(69, 'MR00069', 'vijaya', '', '9150310555', '', '', 'A+', 'Female', '1991-05-10', '32', 'Year', 0, 0, '', 'Miss', '2', '', '', '', '', ''),
(70, 'MR00070', 'knahe vel', '', '5458985632', '', '', '', 'Female', '2021-01-05', '3', 'Year', 0, 0, '', 'Mrs', '2', '', '', '', '', ''),
(71, 'MR00071', 'ananthi', '', '4747474747', '', 'anan@gmail.com', 'A+', 'Female', '1997-12-10', '26', 'Year', 0, 0, '', 'Miss', '2', '', '', '', '', ''),
(72, 'MR00072', 'vijaya', '', '8585858585', '', '', 'A+', 'Female', '', '10', 'Date', 0, 0, '', 'Mrs', '2', '', '', '', '', ''),
(73, 'MR0001', 'Vijayapandi', '', '8508475639', '', '', 'B-', 'Male', '', '24', 'Year', 0, 0, '', 'Mr', '9', '', '', '', '', ''),
(74, 'MR0002', 'VIJAY', '', '8508475639', '', '', 'B+', 'Male', '', '24', 'Year', 0, 0, '', 'Mr', '9', '', '', '', '', ''),
(75, 'MR00073', 'vijaya', '', '4787458585', '', '', '', 'Female', '1997-12-10', '26', 'Year', 0, 0, '', 'Mrs', '2', '', '', '', '', ''),
(76, 'MR00074', 'kjsdfhk', '', '08667616275', '', '', 'A+', 'Male', '1991-12-10', '32', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(77, 'MR00075', 'jhdfkjdhk', '', '2585456585', '', '', '', 'Male', '1993-12-10', '30', 'Year', 0, 0, '', 'Mr', '2', '', '', '', '', ''),
(78, '000076', 'fgghfghfh', '', '2124585895', '', '', '', 'Male', '1993-11-10', '30', 'Year', 0, 0, '', 'Mr', '2', '2024-02-16T15:56:05', '2024-02-16T15:56:05', '2024-02-16T15:56:05', '2024-02-16T15:56:05', 'HLMR000076'),
(79, '000077', 'anwar', '', '1212121212', '', 'djfjsdgj@jhghj.com', 'A+', 'Male', '1994-12-10', '29', 'Year', 0, 0, '', 'Mr', '2', 'HLMR', '', '', '6', 'HLMR000077'),
(80, '00002', 'VijayapandiG', '', '8508475639', '', '', 'B+', 'Male', '', '30', 'Year', 0, 0, '', 'Mr', '9', 'IN', '', '', '5', 'IN00002'),
(81, '00002', 'Vijaya', '', '8508475639', '', '', 'A+', 'Male', '', '24', 'Year', 0, 0, '', 'Mr', '9', 'IN', '', '', '5', 'IN00002'),
(82, '00002', 'balamurugan', '', '8220412432', '', '', 'B-', 'Male', '', '24', 'Year', 0, 0, '', 'Mr', '9', 'IN', '', '', '5', 'IN00002'),
(83, '00003', 'Vijayapandig', '', '8508475639', '', '', 'B+', 'Male', '2006-02-01', '18', 'Year', 0, 0, '', 'Mr', '2', 'SS', '', '', '5', 'SS00003'),
(84, '00003', 'Vijayapdnig', '', '8508475639', '', '', 'B-', 'Male', '', '24', 'Year', 0, 0, '', 'Mr', '2', 'SS', '', '', '5', 'SS00003'),
(85, '0004', 'fgfdgd', '', '8565865895', '', '', '', 'Female', '1994-11-10', '29', 'Year', 0, 0, '', 'Miss', '2', 'MRTN', '', '', '4', 'MRTN0004'),
(86, '0005', 'kjkhfkdjfhgk', '', '5658658958', '', '', '', 'Male', '1989-12-18', '34', 'Year', 0, 0, '', 'Mr', '2', 'MRTN', '', '', '4', 'MRTN0005'),
(87, '0006', 'rterterte', '', '1254788585', '', '', '', 'Female', '1994-11-10', '29', 'Year', 0, 0, '', 'Miss', '2', 'MRTN', '', '', '4', 'MRTN0006'),
(88, '0007', 'Ganesh', '', '8598589589', '', '', 'A+', 'Male', '1997-12-10', '26', 'Year', 0, 0, '', 'Mr', '2', 'MRTN', '', '', '4', 'MRTN0007'),
(89, '0008', 'jjdshfjfj', '', '8585858745', '', '', 'A+', 'Female', '1991-11-10', '32', 'Year', 0, 0, '', 'Miss', '2', 'MRTN', '', '', '4', 'MRTN0008'),
(90, '0009', 'kgjhdkfghk', '', '8565858985', '', '', '', 'Male', '1998-11-10', '25', 'Year', 0, 0, '', 'Mr', '2', 'MRTN', '', '', '4', 'MRTN0009'),
(91, '0010', 'ananthi', '', '8585485658', '', '', '', 'Male', '2024-02-10', '11', 'Days', 0, 0, '', 'Mr', '2', 'MRTN', '', '', '4', 'MRTN0010'),
(92, '0011', 'Ganesh', '', '5487858595', '', '', '', 'Female', '1991-11-10', '32', 'Years', 0, 0, '', 'Miss', '2', 'MRTN', '', '', '4', 'MRTN0011'),
(93, '0012', 'dfgdfg', '', '85898589658', '', '', '', 'Male', '1992-11-10', '31', 'Years', 0, 0, '', 'Mr', '2', 'MRTN', '', '', '4', 'MRTN0012'),
(94, '0013', 'kjjhkdfhgk', '', '5898568598', '', '', '', 'Male', '2020-11-10', '3', 'Years', 0, 0, '', 'Mr', '2', 'MRTN', '', '', '4', 'MRTN0013'),
(95, '00002', 'Vijay', '', '7894561230', '', '', 'B+', 'Male', '', '24', 'Years', 0, 0, '', 'Mr', '2', 'HALM', '', '', '5', 'HALM00002'),
(96, '00005', 'mr x', '', '8585858585', '', '', '', 'Male', '', '25', 'Years', 0, 0, '', 'Mr', '9', 'PN', '', '', '5', 'PN00005'),
(97, '00006', 'mr y', '', '8585858585', '', '', '', 'Female', '1997-12-10', '26', 'Years', 0, 0, '', 'Mr', '9', 'PN', '', '', '5', 'PN00006'),
(98, '00007', 'MOHAMED', '', '9876543210', '', '', '', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'PN', '', '', '5', 'PN00007'),
(99, '01001', 'Hilda Pandian', '', '8148536732', '', '', '', 'Female', '', '65', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01001'),
(100, '01002', 'hildapandian', '', '8148536732', '', '', 'A+', 'Male', '', '22', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01002'),
(101, '01003', 'Ganesh Kumar', '', '', '', '', '', 'Male', '', '25', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01003'),
(102, '01004', 'Ganesh', '', '', '', '', '', 'Male', '', '25', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01004'),
(103, '01005', 'Banumathi', '', '', '', '', '', 'Female', '', '48', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01005'),
(104, '01006', 'gaesh kumar', '', '', '', '', '', 'Male', '', '26', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01006'),
(105, '01007', 'hghfghf', '', '', '', '', '', 'Male', '', '26', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01007'),
(106, '01008', 'jfghkjhk', '', '', '', '', '', 'Male', '', '24', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01008'),
(107, '01009', 'vijaya padian', '', '', '', '', '', 'Male', '', '24', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01009'),
(108, '01010', 'vxjx', '', '8586587854', '', '', '', 'Male', '', '28', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01010'),
(109, '01011', 'testing', '', '5856589585', '', '', '', 'Male', '', '32', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01011'),
(110, '01012', 'mosey', '', '', '', '', '', 'Male', '', '28', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01012'),
(111, '01013', 'mohan', '', '', '', '', '', 'Male', '', '28', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01013'),
(112, '01014', 'Ganesh', '', '08667616275', '', '', 'A+', 'Male', '', '15', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01014'),
(113, '01015', 'Ganesh', '', '08667616275', '', '', '', 'Male', '', '25', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01015'),
(114, '01016', 'Karthikeswari', '', '', '', '', '', 'Female', '', '64', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01016'),
(115, '01017', 'Anwar', '', '8637413971', '', 'anwarmydheen.k@gmail.com', 'B+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01017'),
(116, '01018', 'Anwar', '', '1234567890', '', 'anwar@gmail,com', 'B+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01018'),
(117, '01019', 'anwar', '', '1234567890', '', 'anwar@gmail.com', 'B+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01019'),
(118, '01020', 'Anwar Mydheen K', '', '1234567890', '', 'anwarmydheen.k@gmail.com', 'B+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01020'),
(119, '01021', 'Anwar', '', '1234567890', '', 'asdsdsad@gmail.com', 'O+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01021'),
(120, '01022', 'Anwar', '', '1234567890', '', 'anwarmydheen.k2gmail.com', '', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01022'),
(121, '01023', 'Anwar', '', '8637413971', '', 'anwarmydheen.k@gmial.com', '', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01023'),
(122, '01024', 'Anwar Mydheen', '', '1234567890', '', 'anwarmydheen.k@gmail.com', 'B+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01024'),
(123, '01025', 'sadasd', '', '232312321', '', 'sadsdsad@dasdsd', 'A+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01025'),
(124, '01026', 'Azar', '', '1234567890', '', 'azar@gmail.com', 'O+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01026'),
(125, '01027', 'Azar', '', '123456789', '', 'azar@gmail.com', 'O+', 'Male', '', '23', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01027'),
(126, '01028', 'Azar', '', '1234567890', '', 'azar@gmail.com', 'O-', 'Male', '', '21', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01028'),
(127, '01029', 'Rajkumar', '', '9047752499', '', '', 'O-', 'Male', '', '51', '', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01029'),
(128, '01030', 'Muthurajan ', '', '', '', '', '', 'Male', '', '51', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01030'),
(129, '01031', 'ganesh kumar cgk', '', '8787858589', '', '', '', 'Male', '', '25', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01031'),
(130, '01032', 'vijaya panian', '', '8562584526', '', '', '', 'Male', '', '21', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01032'),
(131, '01033', 'Ganesh Kumar', '', '7678787678', '', '', '', 'Male', '', '25', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01033'),
(132, '01034', 'BALASARASSWATHI', '', '+91 8637406625', '', '', '', 'Female', '', '48', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01034'),
(133, '01035', 'Maheswari', '', '', '', '', '', 'Female', '', '48', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01035'),
(134, '01036', 'RAJAGOPAL', '', '', '', '', '', 'Male', '', '58', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01036'),
(135, '01037', 'JEBARAJ', '', '', '', '', '', 'Male', '', '50', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01037'),
(136, '01038', 'DEVA SAGAYAM', '', '', '', '', '', 'Male', '', '55', 'Years', 0, 0, '', 'Mr', '9', 'HACL', 'PM', '', '5', 'HACLPM01038'),
(137, '01039', 'HEMA', '', '', '', '', '', 'Female', '', '36', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01039'),
(138, '01040', 'SANGAREESWARI', '', '', '', '', '', 'Female', '', '71', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01040'),
(139, '01041', 'PARASAKTHI', '', '', '', '', '', 'Female', '', '73', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01041'),
(140, '01042', 'KARUPAYEE', '', '', '', '', '', 'Female', '', '58', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01042'),
(141, '01043', 'BACKIYALAKSHMI', '', '', '', '', '', 'Female', '', '51', 'Years', 0, 0, '', 'Mrs', '9', 'HACL', 'PM', '', '5', 'HACLPM01043');

-- --------------------------------------------------------

--
-- Table structure for table `patient_type_master`
--

CREATE TABLE `patient_type_master` (
  `id` bigint(20) NOT NULL,
  `type` text NOT NULL,
  `active` text NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patient_type_master`
--

INSERT INTO `patient_type_master` (`id`, `type`, `active`, `lab_id`) VALUES
(1, 'Mr', '1', '2'),
(2, 'MR', '0', '2'),
(3, 'Miss', '1', '2'),
(4, 'Child', '1', '2'),
(5, 'Mr', '1', '9'),
(6, 'Miss', '1', '9'),
(7, 'Mrs', '1', '9'),
(8, 'Child', '1', '9'),
(9, 'Mas', '1', '9'),
(10, 'B/o', '1', '9');

-- --------------------------------------------------------

--
-- Table structure for table `pay`
--

CREATE TABLE `pay` (
  `id` int(11) NOT NULL,
  `advance_date` date NOT NULL,
  `paid_amt` varchar(10) NOT NULL,
  `p_mode` varchar(10) NOT NULL,
  `py_mode` varchar(15) NOT NULL,
  `bank` varchar(15) NOT NULL,
  `remark` varchar(10) NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pay`
--

INSERT INTO `pay` (`id`, `advance_date`, `paid_amt`, `p_mode`, `py_mode`, `bank`, `remark`, `delete_status`) VALUES
(1, '2022-05-12', '100', 'cash', '2', 'State Bank Of I', 'paid', 0);

-- --------------------------------------------------------

--
-- Table structure for table `payment_mode`
--

CREATE TABLE `payment_mode` (
  `id` int(11) NOT NULL,
  `pay_mode` varchar(20) NOT NULL,
  `pay_disc` text NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `payment_mode`
--

INSERT INTO `payment_mode` (`id`, `pay_mode`, `pay_disc`, `delete_status`, `lab_id`) VALUES
(1, 'Google Pay', 'Google Pay', 0, '2'),
(2, 'Cash', 'Cash', 0, '2'),
(4, 'Phonepe', '\n                                                    \n                                                    \n                                                    \n                                                ', 0, '2'),
(5, 'dgdfgddfgdfg fdgdg', 'dfgdgdfgfgdf', 1, '2'),
(6, 'paytms', '\n                                                    \n                                                    \n                                                    \n                                                ', 1, '2'),
(7, 'paytm', '', 0, '2'),
(8, 'Cashs', '\n                                                    \n                                                    \n                                                    \n                                                ', 0, '3'),
(9, 'Paytms', '\n                                                    \n                                                    \n                                                    \n                                                ', 0, '3'),
(10, 'gpay', '', 1, '3'),
(11, 'Cash', '', 0, '9'),
(12, 'Gpay', '', 0, '9'),
(13, 'PhonePe', '', 0, '9'),
(14, 'Paytm', '', 0, '9'),
(15, 'Credit', '', 0, '9');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `display_name` varchar(50) NOT NULL,
  `operations` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `display_name`, `operations`) VALUES
(1, 'manage_masters', 'manage_masters', 'manage_masters'),
(2, 'manage_category', 'manage_category', 'manage_category'),
(3, 'add_category', 'add_category', 'add_category'),
(4, 'edit_category', 'edit_category', 'edit_category'),
(5, 'delete_category', 'delete_category', 'delete_category'),
(37, 'manage_unit', 'manage_unit', 'manage_unit'),
(38, 'add_unit', 'add_unit', 'add_unit'),
(39, 'edit_unit', 'edit_unit', 'edit_unit'),
(40, 'delete_unit', 'delete_unit', 'delete_unit'),
(41, 'manage_dept', 'manage_dept', 'manage_dept'),
(42, 'add_dept', 'add_dept', 'add_dept'),
(43, 'edit_dept', 'edit_dept', 'edit_dept'),
(44, 'delete_dept', 'delete_dept', 'delete_dept'),
(45, 'manage_test', 'manage_test', 'manage_test'),
(46, 'add_test', 'add_test', 'add_test'),
(47, 'edit_test', 'edit_test', 'edit_test'),
(48, 'delete_test', 'delete_test', 'delete_test'),
(49, 'manage test_particular', 'manage test_particular', 'manage test_particular'),
(50, 'add_test_particular', 'add_test_particular', 'add_test_particular'),
(51, 'edit_test_particular', 'edit_test_particular', 'edit_test_particular'),
(52, 'delete_test_particular', 'delete_test_particular', 'delete_test_particular'),
(53, 'manage_blood_group', 'manage_blood_group', 'manage_blood_group'),
(54, 'add_blood_group', 'add_blood_group', 'add_blood_group'),
(55, 'edit_blood_group', 'edit_blood_group', 'edit_blood_group'),
(56, 'delete_blood_group', 'delete_blood_group', 'delete_blood_group'),
(57, 'manage_payment', 'manage_payment', 'manage_payment'),
(58, 'add_payment', 'add_payment', 'add_payment'),
(59, 'edit_payment', 'edit_payment', 'edit_payment'),
(60, 'delete_payment', 'delete_payment', 'delete_payment'),
(61, 'manage_nationality', 'manage_nationality', 'manage_nationality'),
(62, 'add_nationality', 'add_nationality', 'add_nationality'),
(63, 'edit_nationality', 'edit_nationality', 'edit_nationality'),
(64, 'delete_nationality', 'delete_nationality', 'delete_nationality');

-- --------------------------------------------------------

--
-- Table structure for table `permission_role`
--

CREATE TABLE `permission_role` (
  `id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `permission_role`
--

INSERT INTO `permission_role` (`id`, `permission_id`, `group_id`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1),
(9, 3, 1),
(38, 1, 2),
(39, 2, 2),
(40, 2, 4),
(41, 3, 4),
(42, 2, 5),
(43, 3, 5),
(55, 55, 7),
(56, 1, 6),
(57, 2, 6),
(58, 3, 6),
(75, 1, 8),
(76, 2, 8),
(77, 3, 8),
(78, 4, 8),
(79, 5, 8),
(80, 37, 8),
(81, 38, 8),
(82, 39, 8),
(83, 40, 8),
(84, 41, 8),
(85, 42, 8),
(86, 43, 8),
(87, 44, 8),
(88, 45, 8),
(89, 46, 8),
(90, 47, 8),
(91, 48, 8),
(92, 49, 8),
(93, 50, 8),
(94, 51, 8),
(95, 52, 8),
(96, 54, 8),
(97, 55, 8),
(98, 56, 8);

-- --------------------------------------------------------

--
-- Table structure for table `print_invoice`
--

CREATE TABLE `print_invoice` (
  `id` int(11) NOT NULL,
  `test` text NOT NULL,
  `charge` int(15) NOT NULL,
  `l_id` int(11) NOT NULL,
  `result_status` int(11) NOT NULL,
  `timestamp` varchar(15) NOT NULL,
  `test_type` text NOT NULL,
  `profile_name` text NOT NULL,
  `profile_category` text NOT NULL,
  `test_category` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `print_invoice`
--

INSERT INTO `print_invoice` (`id`, `test`, `charge`, `l_id`, `result_status`, `timestamp`, `test_type`, `profile_name`, `profile_category`, `test_category`) VALUES
(607, '595', 185, 792, 1, '171317723728797', '', '', '', '2'),
(608, '595', 400, 793, 0, '171342155583334', '', '', '', '2'),
(609, '595', 400, 794, 1, '171342168516422', '', '', '', '2'),
(610, '612', 0, 795, 1, '171446129998637', '', '', '', '6'),
(611, '614', 0, 795, 1, '171446129998667', '', '', '', '6'),
(612, '612', 0, 796, 1, '171446430477533', '', '', '', '6'),
(613, '614', 0, 796, 1, '171446430477572', '', '', '', '6'),
(614, '612', 0, 797, 1, '171446502385588', '', '', '', '6'),
(615, '614', 0, 797, 1, '171446502385643', '', '', '', '6'),
(616, '595', 400, 798, 1, '171448030806795', '', '', '', '2'),
(617, '614', 0, 798, 1, '171448030806831', '', '', '', '6'),
(618, '612', 0, 798, 1, '171448030806887', '', '', '', '6'),
(619, '614', 0, 799, 0, '171463409841107', '', '', '', '6'),
(620, '612', 0, 799, 0, '171463409841143', '', '', '', '6'),
(621, '619', 0, 799, 0, '171463409841206', '', '', '', '6'),
(622, '629', 0, 799, 0, '171463409841239', '', '', '', '13'),
(623, '644', 0, 799, 0, '171463409841271', '', '', '', '6'),
(624, '614', 0, 800, 1, '171463421257670', '', '', '', '6'),
(625, '612', 0, 800, 1, '171463421257856', '', '', '', '6'),
(626, '595', 400, 800, 1, '171463421257895', '', '', '', '2'),
(627, '619', 0, 800, 1, '171463421257926', '', '', '', '6'),
(628, '629', 0, 800, 1, '171463421257956', '', '', '', '13'),
(629, '641', 0, 800, 1, '171463421257991', '', '', '', '28'),
(630, '595', 400, 801, 0, '171566732814576', '', '', '', '2'),
(631, '595', 400, 802, 0, '171566746204777', '', '', '', '2'),
(632, '595', 400, 803, 0, '171568257130526', '', '', '', '2'),
(633, '595', 400, 804, 1, '171575746006136', '', '', '', '2'),
(634, '607', 0, 805, 0, '171582352159283', '', '', '', '6'),
(635, '608', 0, 805, 0, '171582352159333', '', '', '', '6'),
(636, '612', 0, 805, 0, '171582352159368', '', '', '', '6'),
(637, '595', 400, 806, 1, '171584052334333', '', '', '', '2'),
(638, '595', 400, 807, 1, '171584072881354', '', '', '', '2'),
(639, '595', 400, 808, 0, '171584118073449', '', '', '', '2'),
(640, '595', 400, 809, 1, '171584162892595', '', '', '', '2'),
(641, '595', 400, 810, 0, '171584177565486', '', '', '', '2'),
(642, '595', 400, 811, 0, '171584207676469', '', '', '', '2'),
(643, '595', 400, 812, 1, '171584230750311', '', '', '', '2'),
(644, '595', 400, 813, 1, '171585681453836', '', '', '', '2'),
(645, '595', 400, 814, 1, '171586070866824', '', '', '', '2'),
(646, '595', 400, 815, 1, '171586338015287', '', '', '', '2'),
(647, '595', 400, 816, 1, '171586360088265', '', '', '', '2'),
(648, '595', 400, 817, 1, '171586377940858', '', '', '', '2'),
(649, '607', 50, 818, 0, '171591701766975', '', '', '', '6'),
(650, '608', 50, 818, 0, '171591701767041', '', '', '', '6'),
(651, '644', 400, 818, 0, '171591701767088', '', '', '', '6'),
(652, '607', 50, 819, 1, '171591760061900', '', '', '', '6'),
(653, '608', 50, 819, 1, '171591760061938', '', '', '', '6'),
(654, '644', 400, 819, 1, '171591760061973', '', '', '', '6'),
(655, '595', 400, 819, 1, '171591760062006', '', '', '', '2'),
(656, '654', 0, 820, 1, '171678717141713', '', '', '', '6'),
(657, '614', 0, 820, 1, '171678717141757', '', '', '', '6'),
(658, '614', 0, 821, 1, '171679000605962', '', '', '', '6'),
(659, '654', 0, 821, 1, '171679000606005', '', '', '', '6'),
(660, '595', 200, 822, 1, '171713133881380', '', '', '', '2'),
(661, '614', 0, 822, 1, '171713133881414', '', '', '', '6'),
(662, '654', 0, 822, 1, '171713133881445', '', '', '', '6'),
(663, '607', 50, 823, 1, '171720850233734', '', '', '', '6'),
(664, '605', 0, 824, 0, '171741565303467', '', '', '', '6'),
(665, '607', 50, 825, 0, '171741575061564', '', '', '', '6'),
(666, '607', 50, 826, 0, '171741590058909', '', '', '', '6'),
(667, '610', 0, 826, 0, '171741590058942', '', '', '', '6'),
(668, '611', 0, 826, 0, '171741590058973', '', '', '', '6'),
(669, '607', 50, 827, 0, '171741610686743', '', '', '', '6'),
(670, '610', 0, 827, 0, '171741610686784', '', '', '', '6'),
(671, '611', 0, 827, 0, '171741610686820', '', '', '', '6'),
(672, '607', 50, 828, 0, '171741617150246', '', '', '', '6'),
(673, '608', 50, 828, 0, '171741617150290', '', '', '', '6'),
(674, '610', 0, 828, 0, '171741617150332', '', '', '', '6'),
(675, '611', 0, 828, 0, '171741617150375', '', '', '', '6'),
(676, '629', 100, 828, 0, '171741617150416', '', '', '', '13'),
(677, '607', 50, 829, 0, '171741621771868', '', '', '', '6'),
(678, '608', 50, 829, 0, '171741621771910', '', '', '', '6'),
(679, '644', 400, 829, 0, '171741621771948', '', '', '', '6'),
(680, '607', 50, 830, 0, '171741643193806', '', '', '', '6'),
(681, '610', 0, 830, 0, '171741643193849', '', '', '', '6'),
(682, '611', 0, 830, 0, '171741643193892', '', '', '', '6'),
(683, '619', 0, 830, 0, '171741643193931', '', '', '', '6'),
(684, '655', 650, 831, 0, '171741704528559', '', '', '', '28'),
(685, '649', 400, 832, 0, '171741735899173', '', '', '', '28');

-- --------------------------------------------------------

--
-- Table structure for table `report_data`
--

CREATE TABLE `report_data` (
  `id` bigint(20) NOT NULL,
  `invoice_id` text NOT NULL,
  `test_id` text NOT NULL,
  `test_particular_id` text NOT NULL,
  `testpartname` text NOT NULL,
  `testpartunit` text NOT NULL,
  `testpartstart` text NOT NULL,
  `testpartend` text NOT NULL,
  `testvalue` text NOT NULL,
  `interpre` text NOT NULL,
  `is_critical` int(11) NOT NULL,
  `created_user` text NOT NULL,
  `created_on` date NOT NULL,
  `report_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `report_data`
--

INSERT INTO `report_data` (`id`, `invoice_id`, `test_id`, `test_particular_id`, `testpartname`, `testpartunit`, `testpartstart`, `testpartend`, `testvalue`, `interpre`, `is_critical`, `created_user`, `created_on`, `report_time`) VALUES
(4705, '792', '595', '1561', 'WBC', 'cells/cumm', '4', '11', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4706, '792', '595', '1562', 'LYM#', '10^3/ul', '20', '50', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4707, '792', '595', '1563', 'LYM%', '%', '20', '45', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4708, '792', '595', '1564', 'RBC', 'million/cu', '4.5', '6.0', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4709, '792', '595', '1565', 'HGB', 'gms/dl', '12.0', '17.0', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4710, '792', '595', '1566', 'MCV', 'fL', '80', '92', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4711, '792', '595', '1567', 'MCH', 'pg', '28', '32', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4712, '792', '595', '1568', 'MCHC', '%', '32', '35', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4713, '792', '595', '1569', 'RDW-CV', '%', '13', '17.5', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4714, '792', '595', '1570', 'RDW-SD', 'fL', '40', '50', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4715, '792', '595', '1571', 'HCT', '%', '40', '52', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4716, '792', '595', '1572', 'PLT', 'lakhs/cumm', '1.5', '4.0', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4717, '792', '595', '1573', 'MPV', 'f/L', '31.6', '35.4', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4718, '792', '595', '1574', 'PDW', '%', '11.5', '14.5', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4719, '792', '595', '1575', 'PCT', 'mL/L', '35', '56', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4720, '792', '595', '1576', 'MID#', '10^3/ul', '125', '350', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4721, '792', '595', '1577', 'MID%', '%', '2', '8', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4722, '792', '595', '1578', 'GRAN#', '10^3/ul', '9', '17', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4723, '792', '595', '1579', 'GRAN%', '%', '40', '65', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4724, '792', '595', '1580', 'PLCC', '10^9/ul', '0.108', '0.282', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4725, '792', '595', '1581', 'PLCR', '%', '11', '45', '1', '', 0, '', '0000-00-00', '2024-04-18 05:57:45'),
(4726, '793', '595', '1760', 'WBC', 'cells/cumm', '4', '11', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4727, '793', '595', '1761', 'LYM#', '10^3/ul', '20', '50', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4728, '793', '595', '1762', 'LYM%', '%', '20', '45', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4729, '793', '595', '1763', 'RBC', 'million/cu', '4.5', '6.0', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4730, '793', '595', '1764', 'HGB', 'gms/dl', '12.0', '17.0', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4731, '793', '595', '1765', 'MCV', 'fL', '80', '92', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4732, '793', '595', '1766', 'MCH', 'pg', '28', '32', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4733, '793', '595', '1767', 'MCHC', '%', '32', '35', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4734, '793', '595', '1768', 'RDW-CV', '%', '13', '17.5', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4735, '793', '595', '1769', 'RDW-SD', 'fL', '40', '50', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4736, '793', '595', '1770', 'HCT', '%', '40', '52', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4737, '793', '595', '1771', 'PLT', 'lakhs/cumm', '1.5', '4.0', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4738, '793', '595', '1772', 'MPV', 'f/L', '31.6', '35.4', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4739, '793', '595', '1773', 'PDW', '%', '11.5', '14.5', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4740, '793', '595', '1774', 'PCT', 'mL/L', '35', '56', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4741, '793', '595', '1775', 'MID#', '10^3/ul', '125', '350', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4742, '793', '595', '1776', 'MID%', '%', '2', '8', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4743, '793', '595', '1777', 'GRAN#', '10^3/ul', '9', '17', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4744, '793', '595', '1778', 'GRAN%', '%', '40', '65', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4745, '793', '595', '1779', 'PLCC', '10^9/ul', '0.108', '0.282', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4746, '793', '595', '1780', 'PLCR', '%', '11', '45', '', '', 0, 'Male', '0000-00-00', '2024-04-18 06:25:55'),
(4768, '794', '595', '1760', 'WBC', 'cells/cumm', '4', '11', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4769, '794', '595', '1761', 'LYM#', '10^3/ul', '20', '50', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4770, '794', '595', '1762', 'LYM%', '%', '20', '45', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4771, '794', '595', '1763', 'RBC', 'million/cu', '4.5', '6.0', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4772, '794', '595', '1764', 'HGB', 'gms/dl', '12.0', '17.0', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4773, '794', '595', '1765', 'MCV', 'fL', '80', '92', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4774, '794', '595', '1766', 'MCH', 'pg', '28', '32', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4775, '794', '595', '1767', 'MCHC', '%', '32', '35', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4776, '794', '595', '1768', 'RDW-CV', '%', '13', '17.5', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4777, '794', '595', '1769', 'RDW-SD', 'fL', '40', '50', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4778, '794', '595', '1770', 'HCT', '%', '40', '52', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4779, '794', '595', '1771', 'PLT', 'lakhs/cumm', '1.5', '4.0', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4780, '794', '595', '1772', 'MPV', 'f/L', '31.6', '35.4', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4781, '794', '595', '1773', 'PDW', '%', '11.5', '14.5', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4782, '794', '595', '1774', 'PCT', 'mL/L', '35', '56', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4783, '794', '595', '1775', 'MID#', '10^3/ul', '125', '350', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4784, '794', '595', '1776', 'MID%', '%', '2', '8', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4785, '794', '595', '1777', 'GRAN#', '10^3/ul', '9', '17', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4786, '794', '595', '1778', 'GRAN%', '%', '40', '65', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4787, '794', '595', '1779', 'PLCC', '10^9/ul', '0.108', '0.282', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4788, '794', '595', '1780', 'PLCR', '%', '11', '45', '', '', 0, '', '0000-00-00', '2024-04-18 06:28:53'),
(4825, '795', '612', '1732', 'Total cholesterol', 'mg/dl', '< 200 Desirable, 200 - 239 BorderlineHigh,>/=240High', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4826, '795', '612', '1733', 'Triglycerides', 'mg/dl', '<150Normal,150-199Borderline High,200-499High,>/=500Very High', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4827, '795', '612', '1734', 'High Density lipoprotein', 'mg/dl', '<40Low', '>/=60High', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4828, '795', '612', '1735', 'Low Density lipoprotein', 'mg/dl', '<100Optimal,100-129Near or aboveoptimal,130-159Borderline High,160-189High,>/190 VeryHigh', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4829, '795', '612', '1736', 'Very low Density lipoprotein', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4830, '795', '612', '1737', 'LDL/HDLRATIO', 'mg/dl', '0.5-3.0Desirable/LowRisk,3.1 - 6.0Borderline/ModerateRisk,>6.0 High Risk', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4831, '795', '612', '1738', 'CHOL/HDLRATIO', 'mg/dl', '3.3-4.4LowRisk,4.5-7.0 AverageRisk,7.1-11.0Moderate Risk, >11.0 High Risk', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4832, '795', '614', '1739', 'Total Bilirubin', 'mg/dl', '0', '2.0', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4833, '795', '614', '1740', 'Direct Bilirubin', 'mg/dl', '0', '0.3', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4834, '795', '614', '1741', 'indirect Bilirubin', 'mg/dl', '0', '1.0', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4835, '795', '614', '1742', 'SGOT', 'IU/L', '<35', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4836, '795', '614', '1743', 'SGPT', 'IU/L', '<45', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4837, '795', '614', '1744', 'Alkaline Phosphatase', 'IU/L', '54', '369', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4838, '795', '614', '1745', 'Total Protein', 'g/dl', '6.4', '8.3', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4839, '795', '614', '1746', 'Albumin', 'g/dl', '3.', '4.5', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4840, '795', '614', '1747', 'Globulin', 'g/dl', '2.0', '3.5', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4841, '795', '614', '1748', 'GGT', '<55', '<55', '', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4842, '795', '614', '1749', 'A:G RATIO', 'g/dL', '0.8', '2.0', '1', '', 0, '', '0000-00-00', '2024-04-30 07:17:09'),
(4861, '796', '612', '1802', 'Total cholesterol', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4862, '796', '612', '1803', 'Triglycerides', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4863, '796', '612', '1804', 'High Density lipoprotein', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4864, '796', '612', '1805', 'Low Density lipoprotein', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4865, '796', '612', '1806', 'Very low Density lipoprotein', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4866, '796', '612', '1807', 'LDL/HDLRATIO', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4867, '796', '612', '1808', 'CHOL/HDLRATIO', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4868, '796', '614', '1739', 'Total Bilirubin', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4869, '796', '614', '1740', 'Direct Bilirubin', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4870, '796', '614', '1741', 'indirect Bilirubin', 'mg/dl', '0.0', '0.9', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4871, '796', '614', '1742', 'SGOT', 'IU/L', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4872, '796', '614', '1743', 'SGPT', 'IU/L', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4873, '796', '614', '1744', 'Alkaline Phosphatase', 'IU/L', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4874, '796', '614', '1745', 'Total Protein', 'g/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4875, '796', '614', '1746', 'Albumin', 'g/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4876, '796', '614', '1747', 'Globulin', 'g/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4877, '796', '614', '1748', 'GGT', '<55', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4878, '796', '614', '1749', 'A:G RATIO', 'g/dL', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:05:51'),
(4897, '797', '612', '1802', 'Total cholesterol', 'mg/dl', '< 200 Desirable, >/=240High', '200 - 239 BorderlineHigh', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4898, '797', '612', '1803', 'Triglycerides', 'mg/dl', '<150Normal,150-199Borderline High,', '200-499High,>/=500Very High', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4899, '797', '612', '1804', 'High Density lipoprotein', 'mg/dl', '<40Low', '>/=60High', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4900, '797', '612', '1805', 'Low Density lipoprotein', 'mg/dl', '<100Optimal,100-129Near or aboveoptimal,', '130-159Borderline High,160-189High,>/190 VeryHigh', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4901, '797', '612', '1806', 'Very low Density lipoprotein', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4902, '797', '612', '1807', 'LDL/HDLRATIO', 'mg/dl', '0.5-3.0Desirable/LowRisk,>6.0 High Risk', '3.1 - 6.0Borderline/ModerateRisk', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4903, '797', '612', '1808', 'CHOL/HDLRATIO', 'mg/dl', '3.3-4.4LowRisk, >11.0 High Risk', '4.5-7.0 AverageRisk,7.1-11.0Moderate Risk', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4904, '797', '614', '1739', 'Total Bilirubin', 'mg/dl', '0', '2.0', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4905, '797', '614', '1740', 'Direct Bilirubin', 'mg/dl', '0', '0.3', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4906, '797', '614', '1741', 'indirect Bilirubin', 'mg/dl', '0', '1.0', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4907, '797', '614', '1742', 'SGOT', 'IU/L', '<35', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4908, '797', '614', '1743', 'SGPT', 'IU/L', '<45', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4909, '797', '614', '1744', 'Alkaline Phosphatase', 'IU/L', '54', '369', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4910, '797', '614', '1745', 'Total Protein', 'g/dl', '6.4', '8.3', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4911, '797', '614', '1746', 'Albumin', 'g/dl', '3.', '4.5', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4912, '797', '614', '1747', 'Globulin', 'g/dl', '2.0', '3.5', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4913, '797', '614', '1748', 'GGT', '<55', '<55', '', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4914, '797', '614', '1749', 'A:G RATIO', 'g/dL', '0.8', '2.0', '1', '', 0, '', '0000-00-00', '2024-04-30 08:17:21'),
(4954, '798', '595', '1781', 'WBC', 'cells/cumm', '4', '11', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4955, '798', '595', '1782', 'LYM#', '10^3/ul', '20', '50', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4956, '798', '595', '1783', 'LYM%', '%', '20', '45', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4957, '798', '595', '1784', 'RBC', 'million/cu', '4.5', '6.0', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4958, '798', '595', '1785', 'HGB', 'gms/dl', '12.0', '17.0', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4959, '798', '595', '1786', 'MCV', 'fL', '80', '92', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4960, '798', '595', '1787', 'MCH', 'pg', '28', '32', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4961, '798', '595', '1788', 'MCHC', '%', '32', '35', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4962, '798', '595', '1789', 'RDW-CV', '%', '13', '17.5', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4963, '798', '595', '1790', 'RDW-SD', 'fL', '40', '50', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4964, '798', '595', '1791', 'HCT', '%', '40', '52', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4965, '798', '595', '1792', 'PLT', 'lakhs/cumm', '1.5', '4.0', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4966, '798', '595', '1793', 'MPV', 'f/L', '31.6', '35.4', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4967, '798', '595', '1794', 'PDW', '%', '11.5', '14.5', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4968, '798', '595', '1795', 'PCT', 'mL/L', '35', '56', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4969, '798', '595', '1796', 'MID#', '10^3/ul', '125', '350', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4970, '798', '595', '1797', 'MID%', '%', '2', '8', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4971, '798', '595', '1798', 'GRAN#', '10^3/ul', '9', '17', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4972, '798', '595', '1799', 'GRAN%', '%', '40', '65', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4973, '798', '595', '1800', 'PLCC', '10^9/ul', '0.108', '0.282', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4974, '798', '595', '1801', 'PLCR', '%', '11', '45', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4975, '798', '614', '1739', 'Total Bilirubin', 'mg/dl', '0', '2.0', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4976, '798', '614', '1740', 'Direct Bilirubin', 'mg/dl', '0', '0.3', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4977, '798', '614', '1741', 'indirect Bilirubin', 'mg/dl', '0', '1.0', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4978, '798', '614', '1742', 'SGOT', 'IU/L', '<35', '', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4979, '798', '614', '1743', 'SGPT', 'IU/L', '<45', '', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4980, '798', '614', '1744', 'Alkaline Phosphatase', 'IU/L', '54', '369', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4981, '798', '614', '1745', 'Total Protein', 'g/dl', '6.4', '8.3', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4982, '798', '614', '1746', 'Albumin', 'g/dl', '3.', '4.5', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4983, '798', '614', '1747', 'Globulin', 'g/dl', '2.0', '3.5', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4984, '798', '614', '1748', 'GGT', '<55', '<55', '', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4985, '798', '614', '1749', 'A:G RATIO', 'g/dL', '0.8', '2.0', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4986, '798', '612', '1802', 'Total cholesterol', 'mg/dl', '< 200 Desirable, >/=240High', '200 - 239 BorderlineHigh', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4987, '798', '612', '1803', 'Triglycerides', 'mg/dl', '<150Normal,150-199Borderline High,', '200-499High,>/=500Very High', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4988, '798', '612', '1804', 'High Density lipoprotein', 'mg/dl', '<40Low', '>/=60High', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4989, '798', '612', '1805', 'Low Density lipoprotein', 'mg/dl', '<100Optimal,100-129Near or aboveoptimal,', '130-159Borderline High,160-189High,>/190 VeryHigh', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4990, '798', '612', '1806', 'Very low Density lipoprotein', 'mg/dl', '', '', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4991, '798', '612', '1807', 'LDL/HDLRATIO', 'mg/dl', '0.5-3.0Desirable/LowRisk,>6.0 High Risk', '3.1 - 6.0Borderline/ModerateRisk', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4992, '798', '612', '1808', 'CHOL/HDLRATIO', 'mg/dl', '3.3-4.4LowRisk, >11.0 High Risk', '4.5-7.0 AverageRisk,7.1-11.0Moderate Risk', '1', '', 0, '', '0000-00-00', '2024-04-30 12:32:12'),
(4993, '799', '614', '1739', 'Total Bilirubin', 'mg/dl', '0', '2.0', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(4994, '799', '614', '1740', 'Direct Bilirubin', 'mg/dl', '0', '0.3', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(4995, '799', '614', '1741', 'indirect Bilirubin', 'mg/dl', '0', '1.0', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(4996, '799', '614', '1742', 'SGOT', 'IU/L', '<35', '', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(4997, '799', '614', '1743', 'SGPT', 'IU/L', '<45', '', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(4998, '799', '614', '1744', 'Alkaline Phosphatase', 'IU/L', '54', '369', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(4999, '799', '614', '1745', 'Total Protein', 'g/dl', '6.4', '8.3', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5000, '799', '614', '1746', 'Albumin', 'g/dl', '3.', '4.5', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5001, '799', '614', '1747', 'Globulin', 'g/dl', '2.0', '3.5', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5002, '799', '614', '1748', 'GGT', '<55', '<55', '', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5003, '799', '614', '1749', 'A:G RATIO', 'g/dL', '0.8', '2.0', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5004, '799', '612', '1802', 'Total cholesterol', 'mg/dl', '< 200 Desirable, >/=240High', '200 - 239 BorderlineHigh', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5005, '799', '612', '1803', 'Triglycerides', 'mg/dl', '<150Normal,150-199Borderline High,', '200-499High,>/=500Very High', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5006, '799', '612', '1804', 'High Density lipoprotein', 'mg/dl', '<40Low', '>/=60High', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5007, '799', '612', '1805', 'Low Density lipoprotein', 'mg/dl', '<100Optimal,100-129Near or aboveoptimal,', '130-159Borderline High,160-189High,>/190 VeryHigh', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5008, '799', '612', '1806', 'Very low Density lipoprotein', 'mg/dl', '', '', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5009, '799', '612', '1807', 'LDL/HDLRATIO', 'mg/dl', '0.5-3.0Desirable/LowRisk,>6.0 High Risk', '3.1 - 6.0Borderline/ModerateRisk', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5010, '799', '612', '1808', 'CHOL/HDLRATIO', 'mg/dl', '3.3-4.4LowRisk, >11.0 High Risk', '4.5-7.0 AverageRisk,7.1-11.0Moderate Risk', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5011, '799', '619', '1750', 'Uric Acid', 'mg/dl', 'Female:2.6-6.0', 'Male:3.5-7.2', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5012, '799', '629', '1686', 'Albumin', '', '', '', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5013, '799', '629', '1687', 'Sugar', '', '', '', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5014, '799', '629', '1688', 'DEPOSITE', '', '', '', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5015, '799', '644', '1719', 'HBA1C', '%', 'Non-diabetic <5.7', 'Pre-diabetic5.7-6.5, Diabetic >6.5', '', '', 0, 'Male', '0000-00-00', '2024-05-02 07:14:58'),
(5063, '800', '614', '1739', 'Total Bilirubin', 'mg/dl', '0', '2.0', '1', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5064, '800', '614', '1740', 'Direct Bilirubin', 'mg/dl', '0', '0.3', '2', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5065, '800', '614', '1741', 'indirect Bilirubin', 'mg/dl', '0', '1.0', '3', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5066, '800', '614', '1742', 'SGOT', 'IU/L', '<35', '', '4', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5067, '800', '614', '1743', 'SGPT', 'IU/L', '<45', '', '5', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5068, '800', '614', '1744', 'Alkaline Phosphatase', 'IU/L', '54', '369', '6', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5069, '800', '614', '1745', 'Total Protein', 'g/dl', '6.4', '8.3', '7', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5070, '800', '614', '1746', 'Albumin', 'g/dl', '3.', '4.5', '8', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5071, '800', '614', '1747', 'Globulin', 'g/dl', '2.0', '3.5', '9', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5072, '800', '614', '1748', 'GGT', '<55', '<55', '', '10', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5073, '800', '614', '1749', 'A:G RATIO', 'g/dL', '0.8', '2.0', '11', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5074, '800', '612', '1802', 'Total cholesterol', 'mg/dl', '< 200 Desirable, >/=240High', '200 - 239 BorderlineHigh', '12', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5075, '800', '612', '1803', 'Triglycerides', 'mg/dl', '<150Normal,150-199Borderline High,', '200-499High,>/=500Very High', '13', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5076, '800', '612', '1804', 'High Density lipoprotein', 'mg/dl', '<40Low', '>/=60High', '14', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5077, '800', '612', '1805', 'Low Density lipoprotein', 'mg/dl', '<100Optimal,100-129Near or aboveoptimal,', '130-159Borderline High,160-189High,>/190 VeryHigh', '15', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5078, '800', '612', '1806', 'Very low Density lipoprotein', 'mg/dl', '', '', '16', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5079, '800', '612', '1807', 'LDL/HDLRATIO', 'mg/dl', '0.5-3.0Desirable/LowRisk,>6.0 High Risk', '3.1 - 6.0Borderline/ModerateRisk', '17', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5080, '800', '612', '1808', 'CHOL/HDLRATIO', 'mg/dl', '3.3-4.4LowRisk, >11.0 High Risk', '4.5-7.0 AverageRisk,7.1-11.0Moderate Risk', '18', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5081, '800', '595', '1781', 'WBC', 'cells/cumm', '4', '11', '14.7', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5082, '800', '595', '1782', 'LYM#', '10^3/ul', '20', '50', '3.4', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5083, '800', '595', '1783', 'LYM%', '%', '20', '45', '22.9', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5084, '800', '595', '1784', 'RBC', 'million/cu', '4.5', '6.0', '5.51', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5085, '800', '595', '1785', 'HGB', 'gms/dl', '12.0', '17.0', '16.3', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5086, '800', '595', '1786', 'MCV', 'fL', '80', '92', '90.3', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5087, '800', '595', '1787', 'MCH', 'pg', '28', '32', '29.5', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5088, '800', '595', '1788', 'MCHC', '%', '32', '35', '327', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5089, '800', '595', '1789', 'RDW-CV', '%', '13', '17.5', '12.9', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5090, '800', '595', '1790', 'RDW-SD', 'fL', '40', '50', '41.1', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5091, '800', '595', '1791', 'HCT', '%', '40', '52', '49.8', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5092, '800', '595', '1792', 'PLT', 'lakhs/cumm', '1.5', '4.0', '391', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5093, '800', '595', '1793', 'MPV', 'f/L', '31.6', '35.4', '7.5', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5094, '800', '595', '1794', 'PDW', '%', '11.5', '14.5', '16.2', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5095, '800', '595', '1795', 'PCT', 'mL/L', '35', '56', '2.92', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5096, '800', '595', '1796', 'MID#', '10^3/ul', '125', '350', '0.9', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5097, '800', '595', '1797', 'MID%', '%', '2', '8', '6.2', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5098, '800', '595', '1798', 'GRAN#', '10^3/ul', '9', '17', '10.4', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5099, '800', '595', '1799', 'GRAN%', '%', '40', '65', '70.9', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5100, '800', '595', '1800', 'PLCC', '10^9/ul', '0.108', '0.282', '51', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5101, '800', '595', '1801', 'PLCR', '%', '11', '45', '0.129', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5102, '800', '619', '1750', 'Uric Acid', 'mg/dl', 'Female:2.6-6.0', 'Male:3.5-7.2', '19', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5103, '800', '629', '1686', 'Albumin', '', '', '', '20', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5104, '800', '629', '1687', 'Sugar', '', '', '', '21', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5105, '800', '629', '1688', 'DEPOSITE', '', '', '', '22', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5106, '800', '641', '1712', 'Salmonella typhi ``O`` Antigen ', '', '', '', '23', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5107, '800', '641', '1713', 'Salmonella typhi ``H`` Antigen', '', '', '', '24', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5108, '800', '641', '1714', 'Salmonella typhi ``AH`` Antigen ', '', '', '', '25', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5109, '800', '641', '1715', 'Salmonella typhi ``BH`` Antigen ', '', '', '', '26', '', 0, '', '0000-00-00', '2024-05-02 07:17:47'),
(5110, '801', '595', '1781', 'WBC', 'cells/cumm', '4', '11', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5111, '801', '595', '1782', 'LYM#', '10^3/ul', '20', '50', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5112, '801', '595', '1783', 'LYM%', '%', '20', '45', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5113, '801', '595', '1784', 'RBC', 'million/cu', '4.5', '6.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5114, '801', '595', '1785', 'HGB', 'gms/dl', '12.0', '17.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5115, '801', '595', '1786', 'MCV', 'fL', '80', '92', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5116, '801', '595', '1787', 'MCH', 'pg', '28', '32', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5117, '801', '595', '1788', 'MCHC', '%', '32', '35', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5118, '801', '595', '1789', 'RDW-CV', '%', '13', '17.5', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5119, '801', '595', '1790', 'RDW-SD', 'fL', '40', '50', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5120, '801', '595', '1791', 'HCT', '%', '40', '52', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5121, '801', '595', '1792', 'PLT', 'lakhs/cumm', '1.5', '4.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5122, '801', '595', '1793', 'MPV', 'f/L', '31.6', '35.4', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5123, '801', '595', '1794', 'PDW', '%', '11.5', '14.5', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5124, '801', '595', '1795', 'PCT', 'mL/L', '35', '56', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5125, '801', '595', '1796', 'MID#', '10^3/ul', '125', '350', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5126, '801', '595', '1797', 'MID%', '%', '2', '8', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5127, '801', '595', '1798', 'GRAN#', '10^3/ul', '9', '17', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5128, '801', '595', '1799', 'GRAN%', '%', '40', '65', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5129, '801', '595', '1800', 'PLCC', '10^9/ul', '0.108', '0.282', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5130, '801', '595', '1801', 'PLCR', '%', '11', '45', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:15:28'),
(5131, '802', '595', '1781', 'WBC', 'cells/cumm', '4', '11', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5132, '802', '595', '1782', 'LYM#', '10^3/ul', '20', '50', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5133, '802', '595', '1783', 'LYM%', '%', '20', '45', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5134, '802', '595', '1784', 'RBC', 'million/cu', '4.5', '6.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5135, '802', '595', '1785', 'HGB', 'gms/dl', '12.0', '17.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5136, '802', '595', '1786', 'MCV', 'fL', '80', '92', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5137, '802', '595', '1787', 'MCH', 'pg', '28', '32', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5138, '802', '595', '1788', 'MCHC', '%', '32', '35', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5139, '802', '595', '1789', 'RDW-CV', '%', '13', '17.5', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5140, '802', '595', '1790', 'RDW-SD', 'fL', '40', '50', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5141, '802', '595', '1791', 'HCT', '%', '40', '52', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5142, '802', '595', '1792', 'PLT', 'lakhs/cumm', '1.5', '4.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5143, '802', '595', '1793', 'MPV', 'f/L', '31.6', '35.4', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5144, '802', '595', '1794', 'PDW', '%', '11.5', '14.5', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5145, '802', '595', '1795', 'PCT', 'mL/L', '35', '56', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5146, '802', '595', '1796', 'MID#', '10^3/ul', '125', '350', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5147, '802', '595', '1797', 'MID%', '%', '2', '8', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5148, '802', '595', '1798', 'GRAN#', '10^3/ul', '9', '17', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5149, '802', '595', '1799', 'GRAN%', '%', '40', '65', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5150, '802', '595', '1800', 'PLCC', '10^9/ul', '0.108', '0.282', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5151, '802', '595', '1801', 'PLCR', '%', '11', '45', '', '', 0, 'Male', '0000-00-00', '2024-05-14 06:17:42'),
(5152, '803', '595', '1781', 'WBC', 'cells/cumm', '4', '11', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5153, '803', '595', '1782', 'LYM#', '10^3/ul', '20', '50', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5154, '803', '595', '1783', 'LYM%', '%', '20', '45', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5155, '803', '595', '1784', 'RBC', 'million/cu', '4.5', '6.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5156, '803', '595', '1785', 'HGB', 'gms/dl', '12.0', '17.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5157, '803', '595', '1786', 'MCV', 'fL', '80', '92', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5158, '803', '595', '1787', 'MCH', 'pg', '28', '32', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5159, '803', '595', '1788', 'MCHC', '%', '32', '35', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5160, '803', '595', '1789', 'RDW-CV', '%', '13', '17.5', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5161, '803', '595', '1790', 'RDW-SD', 'fL', '40', '50', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5162, '803', '595', '1791', 'HCT', '%', '40', '52', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5163, '803', '595', '1792', 'PLT', 'lakhs/cumm', '1.5', '4.0', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5164, '803', '595', '1793', 'MPV', 'f/L', '31.6', '35.4', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5165, '803', '595', '1794', 'PDW', '%', '11.5', '14.5', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5166, '803', '595', '1795', 'PCT', 'mL/L', '35', '56', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5167, '803', '595', '1796', 'MID#', '10^3/ul', '125', '350', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5168, '803', '595', '1797', 'MID%', '%', '2', '8', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5169, '803', '595', '1798', 'GRAN#', '10^3/ul', '9', '17', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5170, '803', '595', '1799', 'GRAN%', '%', '40', '65', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5171, '803', '595', '1800', 'PLCC', '10^9/ul', '0.108', '0.282', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5172, '803', '595', '1801', 'PLCR', '%', '11', '45', '', '', 0, 'Male', '0000-00-00', '2024-05-14 10:29:31'),
(5194, '804', '595', '1758', 'HGB', 'gms/dl', '12', '17', '16.3', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5195, '804', '595', '1759', 'WBC', 'cells/cumm', '4', '11', '14.7', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5196, '804', '595', '1760', 'RBC', 'million/cu', '4.5', '6', '5.51', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5197, '804', '595', '1761', 'HCT', '%', '40', '52', '49.8', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5198, '804', '595', '1762', 'MCV', 'fL', '80', '92', '90.3', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5199, '804', '595', '1763', 'MCH', 'pg', '28', '32', '29.5', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5200, '804', '595', '1764', 'MCHC', '%', '32', '35', '327', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5201, '804', '595', '1765', 'RDW-CV', '%', '13', '17.5', '12.9', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5202, '804', '595', '1766', 'RDW-SD', 'fL', '40', '50', '41.1', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5203, '804', '595', '1767', 'PLT', 'lakhs/cumm', '1.5', '4', '391', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5204, '804', '595', '1768', 'PCT', 'mL/L', '35', '56', '2.92', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5205, '804', '595', '1769', 'MPV', 'f/L', '31.6', '35.4', '7.5', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5206, '804', '595', '1770', 'PDW', '%', '11.5', '14.5', '16.2', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5207, '804', '595', '1771', 'PLCC', '10^9/ul', '0.108', '0.282', '51', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5208, '804', '595', '1772', 'PLCR', '%', '11', '45', '0.129', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5209, '804', '595', '1773', 'LYM%', '%', '20', '45', '22.9', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5210, '804', '595', '1774', 'MID#', '10^3/ul', '125', '350', '0.9', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5211, '804', '595', '1775', 'MID%', '%', '2', '8', '6.2', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5212, '804', '595', '1776', 'GRAN#', '10^3/ul', '9', '17', '10.4', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5213, '804', '595', '1777', 'GRAN%', '%', '40', '65', '70.9', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5214, '804', '595', '1778', 'LYM#', '10^3/ul', '20', '50', '3.4', '', 0, '', '0000-00-00', '2024-05-15 07:18:30'),
(5215, '805', '607', '1756', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5216, '805', '608', '1755', 'Glucose Post prandial', 'mg/dl', 'Normal <140', 'Prediabetes -140 - 199, Diabetes- >200', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5217, '805', '612', '1779', 'Total cholesterol', 'mg/dl', '< 200 Desirable, >/=240High', '200 - 239 BorderlineHigh', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5218, '805', '612', '1780', 'Triglycerides', 'mg/dl', '<150Normal,150-199Borderline High,', '200-499High,>/=500Very High', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5219, '805', '612', '1781', 'High Density lipoprotein', 'mg/dl', '<40Low', '>/=60High', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5220, '805', '612', '1782', 'Low Density lipoprotein', 'mg/dl', '<100Optimal,100-129Near or aboveoptimal,', '130-159Borderline High,160-189High,>/190 VeryHigh', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5221, '805', '612', '1783', 'Very low Density lipoprotein', 'mg/dl', '', '', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5222, '805', '612', '1784', 'LDL/HDLRATIO', 'mg/dl', '0.5-3.0Desirable/LowRisk,>6.0 High Risk', '3.1 - 6.0Borderline/ModerateRisk', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5223, '805', '612', '1785', 'CHOL/HDLRATIO', 'mg/dl', '3.3-4.4LowRisk, >11.0 High Risk', '4.5-7.0 AverageRisk,7.1-11.0Moderate Risk', '', '', 0, 'Female', '0000-00-00', '2024-05-16 01:38:41'),
(5939, '814', '5', '1758', 'HGB', 'g/dl', '12', '17', '1', '', 1, '', '2024-05-16', '2024-05-16 12:27:58'),
(5940, '814', '5', '1759', 'WBC', '10^3/uL', '4', '11', '2', '', 1, '', '2024-05-16', '2024-05-16 12:27:58'),
(5941, '814', '5', '1760', 'RBC', '10^36/uL', '4.5', '6', '3', '', 1, '', '2024-05-16', '2024-05-16 12:27:58'),
(5942, '814', '5', '1761', 'HCT', '%', '40', '52', '4', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5943, '814', '5', '1762', 'MCV', 'fL', '80', '92', '5', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5944, '814', '5', '1763', 'MCH', 'pg', '28', '32', '6', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5945, '814', '5', '1764', 'MCHC', 'g/dl', '32', '35', '7', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5946, '814', '5', '1765', 'RDW-CV', '%', '13', '17.5', '8', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5947, '814', '5', '1766', 'RDW-SD', 'fL', '40', '50', '9', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5948, '814', '5', '1767', 'PLT', '10^3/uL', '1.5', '4', '10', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5949, '814', '5', '1768', 'PCT', '%', '35', '56', '11', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5950, '814', '5', '1769', 'MPV', 'Fl', '31.6', '35.4', '12', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5951, '814', '5', '1770', 'PDW', '%', '11.5', '14.5', '13', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5952, '814', '5', '1771', 'PLCC', '10^3/uL', '0.108', '0.282', '14', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5953, '814', '5', '1772', 'PLCR', '', '11', '45', '15', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5954, '814', '5', '1773', 'LYM%', '%', '20', '45', '16', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5955, '814', '5', '1774', 'MID#', '10^3/ul', '125', '350', '17', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5956, '814', '5', '1775', 'MID%', '%', '2', '8', '18', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5957, '814', '5', '1776', 'GRAN#', '10^3/ul', '9', '17', '19', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5958, '814', '5', '1777', 'GRAN%', '%', '40', '65', '20', '', 0, '', '2024-05-16', '2024-05-16 12:27:58'),
(5959, '814', '5', '1778', 'LYM#', '10^3/ul', '20', '50', '21', '', 1, '', '2024-05-16', '2024-05-16 12:27:58'),
(6065, '817', '595', '1758', 'HGB', 'g/dl', '12', '17', '1', '', 1, '', '0000-00-00', '2024-05-16 12:50:22'),
(6066, '817', '595', '1759', 'WBC', '10^3/uL', '4', '11', '2', '', 1, '', '0000-00-00', '2024-05-16 12:50:22'),
(6067, '817', '595', '1760', 'RBC', '10^36/uL', '4.5', '6', '3', '', 1, '', '0000-00-00', '2024-05-16 12:50:22'),
(6068, '817', '595', '1761', 'HCT', '%', '40', '52', '4', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6069, '817', '595', '1762', 'MCV', 'fL', '80', '92', '5', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6070, '817', '595', '1763', 'MCH', 'pg', '28', '32', '6', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6071, '817', '595', '1764', 'MCHC', 'g/dl', '32', '35', '7', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6072, '817', '595', '1765', 'RDW-CV', '%', '13', '17.5', '8', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6073, '817', '595', '1766', 'RDW-SD', 'fL', '40', '50', '9', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6074, '817', '595', '1767', 'PLT', '10^3/uL', '1.5', '4', '10', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6075, '817', '595', '1768', 'PCT', '%', '35', '56', '11', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6076, '817', '595', '1769', 'MPV', 'Fl', '31.6', '35.4', '12', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6077, '817', '595', '1770', 'PDW', '%', '11.5', '14.5', '13', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6078, '817', '595', '1771', 'PLCC', '10^3/uL', '0.108', '0.282', '14', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6079, '817', '595', '1772', 'PLCR', '', '11', '45', '15', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6080, '817', '595', '1773', 'LYM%', '%', '20', '45', '16', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6081, '817', '595', '1774', 'MID#', '10^3/ul', '125', '350', '17', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6082, '817', '595', '1775', 'MID%', '%', '2', '8', '18', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6083, '817', '595', '1776', 'GRAN#', '10^3/ul', '9', '17', '19', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6084, '817', '595', '1777', 'GRAN%', '%', '40', '65', '20', '', 0, '', '0000-00-00', '2024-05-16 12:50:22'),
(6085, '817', '595', '1778', 'LYM#', '10^3/ul', '20', '50', '21', '', 1, '', '0000-00-00', '2024-05-16 12:50:22'),
(6086, '818', '607', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', 0, 'Male', '0000-00-00', '2024-05-17 03:36:57'),
(6087, '818', '608', '1820', 'Glucose Post prandial', 'mg/dl', 'Normal <140', 'Prediabetes -140 - 199, Diabetes- >200', '', '', 0, 'Male', '0000-00-00', '2024-05-17 03:36:57'),
(6088, '818', '644', '1786', 'HBA1C', '%', 'Non-diabetic <5.7', 'Pre-diabetic5.7-6.5, Diabetic >6.5', '', '', 0, 'Male', '0000-00-00', '2024-05-17 03:36:57'),
(6185, '819', '6', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '11', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6186, '819', '6', '1820', 'Glucose Post prandial', 'mg/dl', 'Normal <140', 'Prediabetes -140 - 199, Diabetes- >200', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6187, '819', '6', '1786', 'HBA1C', '%', 'Non-diabetic <5.7', 'Pre-diabetic5.7-6.5, Diabetic >6.5', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6188, '819', '5', '1758', 'HGB', 'g/dl', '12', '17', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6189, '819', '5', '1759', 'WBC', '10^3/uL', '4', '11', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6190, '819', '5', '1760', 'RBC', '10^36/uL', '4.5', '6', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6191, '819', '5', '1761', 'HCT', '%', '40', '52', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6192, '819', '5', '1762', 'MCV', 'fL', '80', '92', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6193, '819', '5', '1763', 'MCH', 'pg', '28', '32', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6194, '819', '5', '1764', 'MCHC', 'g/dl', '32', '35', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6195, '819', '5', '1765', 'RDW-CV', '%', '13', '17.5', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6196, '819', '5', '1766', 'RDW-SD', 'fL', '40', '50', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6197, '819', '5', '1767', 'PLT', '10^3/uL', '1.5', '4', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6198, '819', '5', '1768', 'PCT', '%', '35', '56', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6199, '819', '5', '1769', 'MPV', 'Fl', '31.6', '35.4', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6200, '819', '5', '1770', 'PDW', '%', '11.5', '14.5', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6201, '819', '5', '1771', 'PLCC', '10^3/uL', '0.108', '0.282', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6202, '819', '5', '1772', 'PLCR', '', '11', '45', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6203, '819', '5', '1773', 'LYM%', '%', '20', '45', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6204, '819', '5', '1774', 'MID#', '10^3/ul', '125', '350', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6205, '819', '5', '1775', 'MID%', '%', '2', '8', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6206, '819', '5', '1776', 'GRAN#', '10^3/ul', '9', '17', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6207, '819', '5', '1777', 'GRAN%', '%', '40', '65', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6208, '819', '5', '1778', 'LYM#', '10^3/ul', '20', '50', '1', '', 0, '', '2024-05-23', '2024-05-23 14:47:32'),
(6241, '820', '654', '1880', 'BLOOD UREA', 'mg/dl', '10', '50', '28.4', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6242, '820', '654', '1881', 'CREATININE', 'mg/dl', 'Female:0.6–1.2', 'Male:0.6–1.3 Child:0.3–0.7', '0.9', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6243, '820', '654', '1882', 'UREABUNNITROGEN', 'mg/dl', '7', '20', '13.27', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6244, '820', '654', '1883', 'BUN CREATININE/RADIO', 'mg/dl', '', '', '14.7', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6245, '820', '654', '1884', 'URICACID', 'mg/dl', 'Male:3.5-7.2', 'Female:2.6-6.0', '4.5', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6246, '820', '614', '1739', 'Total Bilirubin', 'mg/dl', '0', '2', '0.5', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6247, '820', '614', '1740', 'Direct Bilirubin', 'mg/dl', '0', '0.3', '0.2', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6248, '820', '614', '1741', 'indirect Bilirubin', 'mg/dl', '0', '1', '0.3', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6249, '820', '614', '1742', 'SGOT', 'IU/L', '<35', '', '49.6', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6250, '820', '614', '1743', 'SGPT', 'IU/L', '<45', '', '35.2', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6251, '820', '614', '1744', 'Alkaline Phosphatase', 'IU/L', '54', '369', '187', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6252, '820', '614', '1745', 'Total Protein', 'g/dl', '6.4', '8.3', '7.3', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6253, '820', '614', '1746', 'Albumin', 'g/dl', '3', '4.5', '3.9', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6254, '820', '614', '1747', 'Globulin', 'g/dl', '2', '3.5', '3.4', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6255, '820', '614', '1748', 'GGT', '<55', '<55', '', '11.1', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6256, '820', '614', '1749', 'A:G RATIO', 'g/dL', '0.8', '2', '1.1', '', 0, '', '0000-00-00', '2024-05-27 05:51:47'),
(6273, '821', '614', '1739', 'Total Bilirubin', 'mg/dl', '0', '2', '0.5', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6274, '821', '614', '1740', 'Direct Bilirubin', 'mg/dl', '0', '0.3', '0.3', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6275, '821', '614', '1741', 'indirect Bilirubin', 'mg/dl', '0', '1', '0.2', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6276, '821', '614', '1742', 'SGOT', 'IU/L', '<35', '', '49.6', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6277, '821', '614', '1743', 'SGPT', 'IU/L', '<45', '', '35.2', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6278, '821', '614', '1744', 'Alkaline Phosphatase', 'IU/L', '54', '369', '187', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6279, '821', '614', '1745', 'Total Protein', 'g/dl', '6.4', '8.3', '7.3', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6280, '821', '614', '1746', 'Albumin', 'g/dl', '3', '4.5', '3.9', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6281, '821', '614', '1747', 'Globulin', 'g/dl', '2', '3.5', '3.4', '', 0, '', '0000-00-00', '2024-05-27 06:06:59');
INSERT INTO `report_data` (`id`, `invoice_id`, `test_id`, `test_particular_id`, `testpartname`, `testpartunit`, `testpartstart`, `testpartend`, `testvalue`, `interpre`, `is_critical`, `created_user`, `created_on`, `report_time`) VALUES
(6282, '821', '614', '1748', 'GGT', '<55', '<55', '', '11.1', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6283, '821', '614', '1749', 'A:G RATIO', 'g/dL', '0.8', '2', '1.1', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6284, '821', '654', '1880', 'BLOOD UREA', 'mg/dl', '10', '50', '28.4', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6285, '821', '654', '1881', 'CREATININE', 'mg/dl', 'Female:0.6–1.2', 'Male:0.6–1.3 Child:0.3–0.7', '0.9', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6286, '821', '654', '1882', 'UREABUNNITROGEN', 'mg/dl', '7', '20', '13.27', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6287, '821', '654', '1883', 'BUN CREATININE/RADIO', 'mg/dl', '', '', '14.7', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6288, '821', '654', '1884', 'URICACID', 'mg/dl', 'Male:3.5-7.2', 'Female:2.6-6.0', '4.5', '', 0, '', '0000-00-00', '2024-05-27 06:06:59'),
(6329, '822', '595', '1853', 'HGB', 'g/dl', '12', '17', '16.3', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6330, '822', '595', '1854', 'WBC', '10^3/uL', '4', '11', '14.7', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6331, '822', '595', '1855', 'RBC', '10^36/uL', '4.5', '6', '5.51', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6332, '822', '595', '1856', 'HCT', '%', '40', '52', '49.8', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6333, '822', '595', '1857', 'MCV', 'fL', '80', '92', '90.3', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6334, '822', '595', '1858', 'MCH', 'pg', '28', '32', '29.5', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6335, '822', '595', '1859', 'MCHC', 'g/dl', '32', '35', '327', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6336, '822', '595', '1860', 'RDW-CV', '%', '13', '17.5', '12.9', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6337, '822', '595', '1861', 'RDW-SD', 'fL', '40', '50', '41.1', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6338, '822', '595', '1862', 'PLT', '10^3/uL', '1.5', '4', '391', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6339, '822', '595', '1863', 'PCT', '%', '35', '56', '2.92', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6340, '822', '595', '1864', 'MPV', 'Fl', '31.6', '35.4', '7.5', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6341, '822', '595', '1865', 'PDW', '%', '11.5', '14.5', '16.2', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6342, '822', '595', '1866', 'PLCC', '10^3/uL', '0.108', '0.282', '51', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6343, '822', '595', '1867', 'PLCR', '', '11', '45', '0.129', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6344, '822', '595', '1868', 'LYM%', '%', '20', '45', '22.9', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6345, '822', '595', '1869', 'MID#', '10^3/ul', '125', '350', '0.9', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6346, '822', '595', '1870', 'MID%', '%', '2', '8', '6.2', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6347, '822', '595', '1871', 'GRAN#', '10^3/ul', '9', '17', '10.4', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6348, '822', '595', '1872', 'GRAN%', '%', '40', '65', '70.9', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6349, '822', '595', '1873', 'LYM#', '10^3/ul', '20', '50', '3.4', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6350, '822', '595', '1874', '', 'Select Uni', '', '', '', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6351, '822', '595', '1875', '', 'null', '', '', '', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6352, '822', '595', '1876', '', 'Select Uni', '', '', '', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6353, '822', '614', '1885', 'Total Bilirubin(METHOD:DIAZO)', 'mg/dl', '0', '2', '0.5', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6354, '822', '614', '1886', 'Direct Bilirubin(METHOD:DIAZO)', 'mg/dl', '0', '0.3', '0.3', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6355, '822', '614', '1887', 'indirect Bilirubin(METHOD:CALCULATED)', 'mg/dl', '0', '1', '0.2', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6356, '822', '614', '1888', 'SGOT(METHOD:IFCC)', 'IU/L', '<35', '', '49.6', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6357, '822', '614', '1889', 'SGPT(METHOD:IFCC)', 'IU/L', '<45', '', '35.2', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6358, '822', '614', '1890', 'Alkaline Phosphatase(METHOD:ALP/AMP)', 'IU/L', '54', '369', '187', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6359, '822', '614', '1891', 'Total Protein(METHOD:BIURET)', 'g/dl', '6.4', '8.3', '7.3', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6360, '822', '614', '1892', 'Albumin(METHOD:BCG)', 'g/dl', '3', '4.5', '3.9', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6361, '822', '614', '1893', 'Globulin(METHOD:CALCULATED)', 'g/dl', '2', '3.5', '3.4', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6362, '822', '614', '1894', 'GGT(METHOD:GLUPAC)', '<55', '<55', '', '11.1', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6363, '822', '614', '1895', 'A:G RATIO(METHOD:CALCULATED)', 'g/dL', '0.8', '2', '1.1', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6364, '822', '654', '1897', 'BLOOD UREA(METHOD:GLDH/UREASE/SPHECTROPHOTOMETRY)', 'mg/dl', '10', '50', '28.4', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6365, '822', '654', '1898', 'CREATININE(METHOD:MODIFIEDJAFFE`S)', 'mg/dl', 'Female:0.6–1.2', 'Male:0.6–1.3,Child:0.3–0.7', '0.9', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6366, '822', '654', '1899', 'UREABUNNITROGEN(BUN)(METHOD:CALCULATED)', 'mg/dl', '7', '20', '13.27', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6367, '822', '654', '1900', 'BUN CREATININE/RADIO(METHOD:CALCULATED)', 'mg/dl', '', '', '14.7', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6368, '822', '654', '1901', 'URICACID (Method:Enzymetic/ColorimetricMethod)', 'mg/dl', 'Male:3.5-7.2', 'Female:2.6-6.0', '4.5', '', 0, '', '0000-00-00', '2024-05-31 04:55:47'),
(6370, '823', '607', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '310.0', '', 0, '', '0000-00-00', '2024-06-01 02:35:39'),
(6371, '824', '605', '1649', 'Haemoglobin', 'gms/dl', 'Male : 12.5 – 17.0 ', 'Female: 12.0 - 15.5 ', '', '', 0, 'Female', '0000-00-00', '2024-06-03 11:54:13'),
(6372, '825', '607', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', 0, 'Male', '0000-00-00', '2024-06-03 11:55:50'),
(6373, '826', '607', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', 0, 'Male', '0000-00-00', '2024-06-03 11:58:20'),
(6374, '826', '610', '1751', 'Blood Urea', 'mg/dl', '10', '50', '', '', 0, 'Male', '0000-00-00', '2024-06-03 11:58:20'),
(6375, '826', '611', '1752', 'Serum Creatinine', 'mg/dl', 'Male:0.6–1.3', 'Female:0.6–1.2,Child:0.3–0.7', '', '', 0, 'Male', '0000-00-00', '2024-06-03 11:58:20'),
(6376, '827', '607', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', 0, 'Male', '0000-00-00', '2024-06-03 12:01:46'),
(6377, '827', '610', '1751', 'Blood Urea', 'mg/dl', '10', '50', '', '', 0, 'Male', '0000-00-00', '2024-06-03 12:01:46'),
(6378, '827', '611', '1752', 'Serum Creatinine', 'mg/dl', 'Male:0.6–1.3', 'Female:0.6–1.2,Child:0.3–0.7', '', '', 0, 'Male', '0000-00-00', '2024-06-03 12:01:46'),
(6379, '828', '607', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:02:51'),
(6380, '828', '608', '1820', 'Glucose Post prandial', 'mg/dl', 'Normal <140', 'Prediabetes -140 - 199, Diabetes- >200', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:02:51'),
(6381, '828', '610', '1751', 'Blood Urea', 'mg/dl', '10', '50', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:02:51'),
(6382, '828', '611', '1752', 'Serum Creatinine', 'mg/dl', 'Male:0.6–1.3', 'Female:0.6–1.2,Child:0.3–0.7', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:02:51'),
(6383, '828', '629', '1787', 'Albumin', '', '', '', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:02:51'),
(6384, '828', '629', '1788', 'Sugar', '', '', '', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:02:51'),
(6385, '828', '629', '1789', 'DEPOSITE', '', '', '', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:02:51'),
(6386, '829', '607', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:03:37'),
(6387, '829', '608', '1820', 'Glucose Post prandial', 'mg/dl', 'Normal <140', 'Prediabetes -140 - 199, Diabetes- >200', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:03:37'),
(6388, '829', '644', '1786', 'HBA1C', '%', 'Non-diabetic <5.7', 'Pre-diabetic5.7-6.5, Diabetic >6.5', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:03:37'),
(6389, '830', '607', '1822', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:07:11'),
(6390, '830', '610', '1751', 'Blood Urea', 'mg/dl', '10', '50', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:07:11'),
(6391, '830', '611', '1752', 'Serum Creatinine', 'mg/dl', 'Male:0.6–1.3', 'Female:0.6–1.2,Child:0.3–0.7', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:07:11'),
(6392, '830', '619', '1750', 'Uric Acid', 'mg/dl', 'Female:2.6-6.0', 'Male:3.5-7.2', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:07:11'),
(6393, '831', '655', '1902', '', 'Select Uni', '', '', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:17:25'),
(6394, '831', '655', '1903', '', 'null', '', '', '', '', 0, 'Female', '0000-00-00', '2024-06-03 12:17:25');

-- --------------------------------------------------------

--
-- Table structure for table `report_number_format`
--

CREATE TABLE `report_number_format` (
  `id` bigint(20) NOT NULL,
  `prefix_name` text NOT NULL,
  `hpl_code` text NOT NULL,
  `dp_code` text NOT NULL,
  `n_digit` text NOT NULL,
  `lab_id` text NOT NULL,
  `flag` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `report_number_format`
--

INSERT INTO `report_number_format` (`id`, `prefix_name`, `hpl_code`, `dp_code`, `n_digit`, `lab_id`, `flag`) VALUES
(1, 'HAL', '', '', '5', '2', '1001'),
(2, 'HACL', 'IN', '', '5', '9', '1043');

-- --------------------------------------------------------

--
-- Table structure for table `rs232`
--

CREATE TABLE `rs232` (
  `id` bigint(20) NOT NULL,
  `data` text NOT NULL,
  `exp_id` text NOT NULL,
  `machine` text NOT NULL,
  `lab_id` text NOT NULL DEFAULT '9',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rs232`
--

INSERT INTO `rs232` (`id`, `data`, `exp_id`, `machine`, `lab_id`, `created_at`) VALUES
(513, '{\n    \"patient_info\": {\n        \"patient_id\": \"\",\n        \"name\": \"^^^^MR\",\n        \"dob\": \"^^^^MR\",\n        \"gender\": \"^^^^MR\"\n    },\n    \"observations\": [\n        {\n            \"code\": \"Age\",\n            \"description\": \"Age\",\n            \"value\": \"28\",\n            \"units\": \"yr\"\n        },\n        {\n            \"code\": \"WBC\",\n            \"description\": \"WBC\",\n            \"value\": \"14.7\",\n            \"units\": \"10*3/uL\"\n        },\n        {\n            \"code\": \"LYM#\",\n            \"description\": \"LYM#\",\n            \"value\": \"3.4\",\n            \"units\": \"10*3/uL\"\n        },\n        {\n            \"code\": \"LYM%\",\n            \"description\": \"LYM%\",\n            \"value\": \"22.9\",\n            \"units\": \"%\"\n        },\n        {\n            \"code\": \"RBC\",\n            \"description\": \"RBC\",\n            \"value\": \"5.51\",\n            \"units\": \"10*6/uL\"\n        },\n        {\n            \"code\": \"HGB\",\n            \"description\": \"HGB\",\n            \"value\": \"16.3\",\n            \"units\": \"g/dL\"\n        },\n        {\n            \"code\": \"MCV\",\n            \"description\": \"MCV\",\n            \"value\": \"90.3\",\n            \"units\": \"fL\"\n        },\n        {\n            \"code\": \"MCH\",\n            \"description\": \"MCH\",\n            \"value\": \"29.5\",\n            \"units\": \"pg\"\n        },\n        {\n            \"code\": \"MCHC\",\n            \"description\": \"MCHC\",\n            \"value\": \"327\",\n            \"units\": \"g/L\"\n        },\n        {\n            \"code\": \"RDW-CV\",\n            \"description\": \"RDW-CV\",\n            \"value\": \"12.9\",\n            \"units\": \"%\"\n        },\n        {\n            \"code\": \"RDW-SD\",\n            \"description\": \"RDW-SD\",\n            \"value\": \"41.1\",\n            \"units\": \"fL\"\n        },\n        {\n            \"code\": \"HCT\",\n            \"description\": \"HCT\",\n            \"value\": \"49.8\",\n            \"units\": \"%\"\n        },\n        {\n            \"code\": \"PLT\",\n            \"description\": \"PLT\",\n            \"value\": \"391\",\n            \"units\": \"10*3/uL\"\n        },\n        {\n            \"code\": \"MPV\",\n            \"description\": \"MPV\",\n            \"value\": \"7.5\",\n            \"units\": \"fL\"\n        },\n        {\n            \"code\": \"PDW\",\n            \"description\": \"PDW\",\n            \"value\": \"16.2\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"PCT\",\n            \"description\": \"PCT\",\n            \"value\": \"2.92\",\n            \"units\": \"mL/L\"\n        },\n        {\n            \"code\": \"MID#\",\n            \"description\": \"MID#\",\n            \"value\": \"0.9\",\n            \"units\": \"10*3/uL\"\n        },\n        {\n            \"code\": \"MID%\",\n            \"description\": \"MID%\",\n            \"value\": \"6.2\",\n            \"units\": \"%\"\n        },\n        {\n            \"code\": \"GRAN#\",\n            \"description\": \"GRAN#\",\n            \"value\": \"10.4\",\n            \"units\": \"10*3/uL\"\n        },\n        {\n            \"code\": \"GRAN%\",\n            \"description\": \"GRAN%\",\n            \"value\": \"70.9\",\n            \"units\": \"%\"\n        },\n        {\n            \"code\": \"PLCC\",\n            \"description\": \"PLCC\",\n            \"value\": \"51\",\n            \"units\": \"10*9/L\"\n        },\n        {\n            \"code\": \"PLCR\",\n            \"description\": \"PLCR\",\n            \"value\": \"0.129\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"WBC Histogram. Meta Length\",\n            \"description\": \"WBC Histogram. Meta Length\",\n            \"value\": \"1\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"WBC Histogram. Total\",\n            \"description\": \"WBC Histogram. Total\",\n            \"value\": \"128\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"WBC Lym left line.\",\n            \"description\": \"WBC Lym left line.\",\n            \"value\": \"10\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"WBC Lym Mid line.\",\n            \"description\": \"WBC Lym Mid line.\",\n            \"value\": \"45\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"WBC Mid Gran line.\",\n            \"description\": \"WBC Mid Gran line.\",\n            \"value\": \"56\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"WBC Gran right line\",\n            \"description\": \"WBC Gran right line\",\n            \"value\": \"154\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"\",\n            \"description\": \"15000\",\n            \"value\": \"AAAAAAIGECM/YoWgq6ibintwaGJdWVZUVVhdZW97iJemtMHN1+Dp8Pf7/fv1697OvauaiHdnWExCOTIrJB4YFBEODAoIBwYFBAQDAwICAgICAgICAgIBAQEBAQEBAQEBAQEAAAAAAAAAAAAAAAABAQAAAAAAAAAAAAAAAAAAAAA=\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"RBC Histogram. Left Line\",\n            \"description\": \"RBC Histogram. Left Line\",\n            \"value\": \"32\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"RBC Histogram. Right Line\",\n            \"description\": \"RBC Histogram. Right Line\",\n            \"value\": \"155\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"RBC Histogram. Binary Meta Length\",\n            \"description\": \"RBC Histogram. Binary Meta Length\",\n            \"value\": \"1\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"RBC Histogram. Total\",\n            \"description\": \"RBC Histogram. Total\",\n            \"value\": \"128\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"\",\n            \"description\": \"15050\",\n            \"value\": \"AAAAAAAAAAAAAAAAAAAAAQECAwQHCxIbJzdLYnyXssrf7/j69erZxa+XgWtZSDswJx8aFRIPDQsKCQgHBgYFBQUFBQUFBQUEBAQEAwMDAgICAgEBAQEBAQEBAQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"PLT Histogram. Left Line\",\n            \"description\": \"PLT Histogram. Left Line\",\n            \"value\": \"6\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"PLT Histogram. Right Line\",\n            \"description\": \"PLT Histogram. Right Line\",\n            \"value\": \"186\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"PLT Histogram. Binary Meta Length\",\n            \"description\": \"PLT Histogram. Binary Meta Length\",\n            \"value\": \"1\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"PLT Histogram. Total\",\n            \"description\": \"PLT Histogram. Total\",\n            \"value\": \"128\",\n            \"units\": \"\"\n        },\n        {\n            \"code\": \"\",\n            \"description\": \"15100\",\n            \"value\": \"FhocKTZEUmJygpKiscHR3+v0+v38+/j07ujg2dDHv7atpZyTioF5cWpjXVdRTEZCPTo2My8sKiclIyEfHRwaGRgXFhUUFBISERAPDw8ODQ0NDAsLCwoKCQkJCAcHBwYGBgYGBgUFBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQ=\",\n            \"units\": \"\"\n        }\n    ]\n}', '01011', 'ethernet', '9', '2024-05-02 07:15:15'),
(514, '{\r\n    \"patient_info\": {\r\n        \"patient_id\": \"\",\r\n        \"name\": \"^^^^MR\",\r\n        \"dob\": \"^^^^MR\",\r\n        \"gender\": \"^^^^MR\"\r\n    },\r\n    \"observations\": [\r\n        {\r\n            \"code\": \"Age\",\r\n            \"description\": \"Age\",\r\n            \"value\": \"28\",\r\n            \"units\": \"yr\"\r\n        },\r\n        {\r\n            \"code\": \"WBC\",\r\n            \"description\": \"WBC\",\r\n            \"value\": \"14.7\",\r\n            \"units\": \"10*3/uL\"\r\n        },\r\n        {\r\n            \"code\": \"LYM#\",\r\n            \"description\": \"LYM#\",\r\n            \"value\": \"3.4\",\r\n            \"units\": \"10*3/uL\"\r\n        },\r\n        {\r\n            \"code\": \"LYM%\",\r\n            \"description\": \"LYM%\",\r\n            \"value\": \"22.9\",\r\n            \"units\": \"%\"\r\n        },\r\n        {\r\n            \"code\": \"RBC\",\r\n            \"description\": \"RBC\",\r\n            \"value\": \"5.51\",\r\n            \"units\": \"10*6/uL\"\r\n        },\r\n        {\r\n            \"code\": \"HGB\",\r\n            \"description\": \"HGB\",\r\n            \"value\": \"16.3\",\r\n            \"units\": \"g/dL\"\r\n        },\r\n        {\r\n            \"code\": \"MCV\",\r\n            \"description\": \"MCV\",\r\n            \"value\": \"90.3\",\r\n            \"units\": \"fL\"\r\n        },\r\n        {\r\n            \"code\": \"MCH\",\r\n            \"description\": \"MCH\",\r\n            \"value\": \"29.5\",\r\n            \"units\": \"pg\"\r\n        },\r\n        {\r\n            \"code\": \"MCHC\",\r\n            \"description\": \"MCHC\",\r\n            \"value\": \"327\",\r\n            \"units\": \"g/L\"\r\n        },\r\n        {\r\n            \"code\": \"RDW-CV\",\r\n            \"description\": \"RDW-CV\",\r\n            \"value\": \"12.9\",\r\n            \"units\": \"%\"\r\n        },\r\n        {\r\n            \"code\": \"RDW-SD\",\r\n            \"description\": \"RDW-SD\",\r\n            \"value\": \"41.1\",\r\n            \"units\": \"fL\"\r\n        },\r\n        {\r\n            \"code\": \"HCT\",\r\n            \"description\": \"HCT\",\r\n            \"value\": \"49.8\",\r\n            \"units\": \"%\"\r\n        },\r\n        {\r\n            \"code\": \"PLT\",\r\n            \"description\": \"PLT\",\r\n            \"value\": \"391\",\r\n            \"units\": \"10*3/uL\"\r\n        },\r\n        {\r\n            \"code\": \"MPV\",\r\n            \"description\": \"MPV\",\r\n            \"value\": \"7.5\",\r\n            \"units\": \"fL\"\r\n        },\r\n        {\r\n            \"code\": \"PDW\",\r\n            \"description\": \"PDW\",\r\n            \"value\": \"16.2\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"PCT\",\r\n            \"description\": \"PCT\",\r\n            \"value\": \"2.92\",\r\n            \"units\": \"mL/L\"\r\n        },\r\n        {\r\n            \"code\": \"MID#\",\r\n            \"description\": \"MID#\",\r\n            \"value\": \"0.9\",\r\n            \"units\": \"10*3/uL\"\r\n        },\r\n        {\r\n            \"code\": \"MID%\",\r\n            \"description\": \"MID%\",\r\n            \"value\": \"6.2\",\r\n            \"units\": \"%\"\r\n        },\r\n        {\r\n            \"code\": \"GRAN#\",\r\n            \"description\": \"GRAN#\",\r\n            \"value\": \"10.4\",\r\n            \"units\": \"10*3/uL\"\r\n        },\r\n        {\r\n            \"code\": \"GRAN%\",\r\n            \"description\": \"GRAN%\",\r\n            \"value\": \"70.9\",\r\n            \"units\": \"%\"\r\n        },\r\n        {\r\n            \"code\": \"PLCC\",\r\n            \"description\": \"PLCC\",\r\n            \"value\": \"51\",\r\n            \"units\": \"10*9/L\"\r\n        },\r\n        {\r\n            \"code\": \"PLCR\",\r\n            \"description\": \"PLCR\",\r\n            \"value\": \"0.129\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"WBC Histogram. Meta Length\",\r\n            \"description\": \"WBC Histogram. Meta Length\",\r\n            \"value\": \"1\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"WBC Histogram. Total\",\r\n            \"description\": \"WBC Histogram. Total\",\r\n            \"value\": \"128\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"WBC Lym left line.\",\r\n            \"description\": \"WBC Lym left line.\",\r\n            \"value\": \"10\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"WBC Lym Mid line.\",\r\n            \"description\": \"WBC Lym Mid line.\",\r\n            \"value\": \"45\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"WBC Mid Gran line.\",\r\n            \"description\": \"WBC Mid Gran line.\",\r\n            \"value\": \"56\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"WBC Gran right line\",\r\n            \"description\": \"WBC Gran right line\",\r\n            \"value\": \"154\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"\",\r\n            \"description\": \"15000\",\r\n            \"value\": \"AAAAAAIGECM/YoWgq6ibintwaGJdWVZUVVhdZW97iJemtMHN1+Dp8Pf7/fv1697OvauaiHdnWExCOTIrJB4YFBEODAoIBwYFBAQDAwICAgICAgICAgIBAQEBAQEBAQEBAQEAAAAAAAAAAAAAAAABAQAAAAAAAAAAAAAAAAAAAAA=\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"RBC Histogram. Left Line\",\r\n            \"description\": \"RBC Histogram. Left Line\",\r\n            \"value\": \"32\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"RBC Histogram. Right Line\",\r\n            \"description\": \"RBC Histogram. Right Line\",\r\n            \"value\": \"155\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"RBC Histogram. Binary Meta Length\",\r\n            \"description\": \"RBC Histogram. Binary Meta Length\",\r\n            \"value\": \"1\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"RBC Histogram. Total\",\r\n            \"description\": \"RBC Histogram. Total\",\r\n            \"value\": \"128\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"\",\r\n            \"description\": \"15050\",\r\n            \"value\": \"AAAAAAAAAAAAAAAAAAAAAQECAwQHCxIbJzdLYnyXssrf7/j69erZxa+XgWtZSDswJx8aFRIPDQsKCQgHBgYFBQUFBQUFBQUEBAQEAwMDAgICAgEBAQEBAQEBAQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"PLT Histogram. Left Line\",\r\n            \"description\": \"PLT Histogram. Left Line\",\r\n            \"value\": \"6\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"PLT Histogram. Right Line\",\r\n            \"description\": \"PLT Histogram. Right Line\",\r\n            \"value\": \"186\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"PLT Histogram. Binary Meta Length\",\r\n            \"description\": \"PLT Histogram. Binary Meta Length\",\r\n            \"value\": \"1\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"PLT Histogram. Total\",\r\n            \"description\": \"PLT Histogram. Total\",\r\n            \"value\": \"128\",\r\n            \"units\": \"\"\r\n        },\r\n        {\r\n            \"code\": \"\",\r\n            \"description\": \"15100\",\r\n            \"value\": \"FhocKTZEUmJygpKiscHR3+v0+v38+/j07ujg2dDHv7atpZyTioF5cWpjXVdRTEZCPTo2My8sKiclIyEfHRwaGRgXFhUUFBISERAPDw8ODQ0NDAsLCwoKCQkJCAcHBwYGBgYGBgUFBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQ=\",\r\n            \"units\": \"\"\r\n        }\r\n    ]\r\n}', '01035', 'ethernet', '9', '2024-05-31 04:53:04');

-- --------------------------------------------------------

--
-- Table structure for table `setting`
--

CREATE TABLE `setting` (
  `id` int(11) NOT NULL,
  `lab_name` varchar(100) NOT NULL,
  `l_address` text NOT NULL,
  `ph_no1` varchar(12) NOT NULL,
  `ph_no2` varchar(12) NOT NULL,
  `tag_line` text NOT NULL,
  `email` varchar(25) NOT NULL,
  `website` varchar(25) NOT NULL,
  `regd_no` varchar(12) NOT NULL,
  `lab_no` varchar(12) NOT NULL,
  `logo` varchar(150) NOT NULL,
  `t_name` text NOT NULL,
  `t_qual` varchar(20) NOT NULL,
  `cur` varchar(50) NOT NULL,
  `site_key` varchar(350) NOT NULL,
  `secret_key` varchar(350) NOT NULL,
  `default_techician` text NOT NULL DEFAULT 'Off',
  `default_doctor` text NOT NULL,
  `report_header` text NOT NULL,
  `report_footer` text NOT NULL,
  `d_expiry` text NOT NULL,
  `d_license` text NOT NULL,
  `d_name` text NOT NULL,
  `d_address` text NOT NULL,
  `dob_enable` text NOT NULL DEFAULT 'On',
  `service_tax` text NOT NULL DEFAULT 'include',
  `report_pages` text NOT NULL DEFAULT 'Single',
  `report_auth` text NOT NULL DEFAULT 'Single'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `setting`
--

INSERT INTO `setting` (`id`, `lab_name`, `l_address`, `ph_no1`, `ph_no2`, `tag_line`, `email`, `website`, `regd_no`, `lab_no`, `logo`, `t_name`, `t_qual`, `cur`, `site_key`, `secret_key`, `default_techician`, `default_doctor`, `report_header`, `report_footer`, `d_expiry`, `d_license`, `d_name`, `d_address`, `dob_enable`, `service_tax`, `report_pages`, `report_auth`) VALUES
(9, 'Health Assure Clinical Lab', 'Asia Complex, No. 1008, Kamaraj Nagar, Opposite to District Court, Tirunelveli - 627 002.', '8148536732', '', '', 'healthassureclinicallab@g', '', '', '', 'HEALTH.png', '', '', '', '', '', 'Off', 'On', 'invoicetop.png', 'footer.png', '2025-02-15', 'qWeWWoKqHRGi', 'Vel murugan', 'thirunelveli', 'On', '', 'Single', 'Single');

-- --------------------------------------------------------

--
-- Table structure for table `sign_up`
--

CREATE TABLE `sign_up` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `uname` text NOT NULL,
  `pass` varchar(150) NOT NULL,
  `cpass` varchar(150) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `name` varchar(25) NOT NULL,
  `token` text NOT NULL,
  `admin_user` int(11) NOT NULL,
  `phoneno` text NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `sign_up`
--

INSERT INTO `sign_up` (`id`, `role_id`, `email`, `uname`, `pass`, `cpass`, `photo`, `name`, `token`, `admin_user`, `phoneno`, `lab_id`) VALUES
(58, 0, 'hacl@gmail.com', 'HACL', '4c4386267ea327ba61144595ec00bb0cdeb4ea7ff603597fafc0f28513811c68', '4c4386267ea327ba61144595ec00bb0cdeb4ea7ff603597fafc0f28513811c68', '', 'HACL', '65fd9ca181f4d', 1, '1234567890', '9'),
(59, 9, '', 'Self', '', '', '', 'Self', '', 2, '9999999999', '9'),
(60, 9, '', 'Santhanamariyappan', '', '', '', 'Santhanamariyappan', '', 2, '8148536732', '9'),
(61, 9, '', 'Parthasarathy ', '', '', '', 'Parthasarathy ', '', 2, '9442019435', '9'),
(62, 9, '', 'Narmatha', '', '', '', 'Narmatha', '', 2, '00000', '9'),
(63, 9, '', 'Aarti Dargah ', '', '', '', 'Aarti Dargah ', '', 2, '01', '9'),
(64, 9, '', 'ESI SIVAKASI', '', '', '', 'ESI SIVAKASI', '', 2, '0000000000000', '9'),
(65, 9, '', 'GH SIVAKASI', '', '', '', 'GH SIVAKASI', '', 2, '1', '9');

-- --------------------------------------------------------

--
-- Table structure for table `specimen`
--

CREATE TABLE `specimen` (
  `id` bigint(20) NOT NULL,
  `title` text NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT 0,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `specimen`
--

INSERT INTO `specimen` (`id`, `title`, `delete_status`, `lab_id`) VALUES
(1, 'Blood', 0, '2'),
(2, 'Serology', 0, '2'),
(3, 'Urine', 0, '2'),
(4, 'serology', 0, '3'),
(5, 'serum', 0, '3'),
(6, 'bloods', 0, '3'),
(7, 'Blood', 0, '9'),
(8, 'Serology', 0, '9'),
(9, 'Urine', 0, '9'),
(10, 'Serum', 0, '9'),
(11, 'Pus', 0, '9'),
(12, 'Whole Blood', 0, '9'),
(13, 'Fluoride Plasma', 0, '9'),
(14, 'Plasma', 0, '9');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_info`
--

CREATE TABLE `tbl_info` (
  `website_name` varchar(255) NOT NULL,
  `slogan` varchar(255) NOT NULL,
  `welcome_note` varchar(255) NOT NULL,
  `email_address` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `facebook` varchar(255) NOT NULL,
  `twitter` varchar(255) NOT NULL,
  `instagram` varchar(255) NOT NULL,
  `paypal_id` varchar(255) NOT NULL,
  `smtp_server` varchar(255) NOT NULL,
  `smtp_username` varchar(255) NOT NULL,
  `smtp_password` varchar(255) NOT NULL,
  `stmp_port` varchar(255) NOT NULL,
  `smtp_type` varchar(255) NOT NULL,
  `keywords` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_info`
--

INSERT INTO `tbl_info` (`website_name`, `slogan`, `welcome_note`, `email_address`, `phone`, `address`, `facebook`, `twitter`, `instagram`, `paypal_id`, `smtp_server`, `smtp_username`, `smtp_password`, `stmp_port`, `smtp_type`, `keywords`) VALUES
('SGPME', 'Website Slogan', 'Welcome Note (Something Short And Leading About The Products)', 'ndbhalerao91@gmail.com', '0689 938 643', 'MH, India', 'https://web.facebook.com/#', 'https://twitter/#', 'https://instagram.com/#', 'sddas', 'mail.raghavinfocom.com', 'no_reply@raghavinfocom.com', 'zo?n6BDVGtdo', '587', 'tls', 'sadad');

-- --------------------------------------------------------

--
-- Table structure for table `test_interpretations`
--

CREATE TABLE `test_interpretations` (
  `id` bigint(20) NOT NULL,
  `cat_id` text NOT NULL,
  `inter` text NOT NULL,
  `test_id` text NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `test_interpretations`
--

INSERT INTO `test_interpretations` (`id`, `cat_id`, `inter`, `test_id`, `lab_id`) VALUES
(1, '2', 'cat1 ', '778', '2'),
(2, '28', 'cat2', '778', '2'),
(3, '6', 'cat3', '778', '2'),
(4, '2', 'dgdfgd', '780', '2'),
(5, '28', 'fdgdfgdf', '780', '2'),
(6, '2', 'dgdfgd', '782', '2'),
(7, '2', 'otes or interpre', '783', '2');

-- --------------------------------------------------------

--
-- Table structure for table `test_particulars`
--

CREATE TABLE `test_particulars` (
  `id` bigint(20) NOT NULL,
  `testcode` varchar(15) NOT NULL,
  `test_particular` text NOT NULL,
  `p_unit` varchar(10) NOT NULL,
  `m_value` varchar(100) NOT NULL,
  `m_value_end` text NOT NULL,
  `f_value` varchar(100) NOT NULL,
  `f_value_end` text NOT NULL,
  `p_head` text NOT NULL,
  `a_start_value` text NOT NULL,
  `a_end_value` text NOT NULL,
  `delete_status` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `test_particulars`
--

INSERT INTO `test_particulars` (`id`, `testcode`, `test_particular`, `p_unit`, `m_value`, `m_value_end`, `f_value`, `f_value_end`, `p_head`, `a_start_value`, `a_end_value`, `delete_status`) VALUES
(1582, '604', 'GRAN%', '%', '40', '65', '40', '65', '', '40', '65', 0),
(1583, '604', 'LYM%', '%', '20', '45', '20', '45', '', '20', '45', 0),
(1584, '604', 'MID%', '%', '2', '8', '2', '8', '', '2', '8', 0),
(1585, '604', 'RBC', 'million/cu', '4.5', '6', '4.5', '6', '', '4.5', '6', 0),
(1586, '604', 'MCV', 'fL', '80', '92', '80', '92', '', '80', '92', 0),
(1587, '604', 'MCH', 'pg', '28', '32', '28', '32', '', '28', '32', 0),
(1588, '604', 'MCHC', '%', '32', '35', '32', '35', '', '32', '35', 0),
(1589, '604', 'PLT', 'lakhs/cumm', '1.5', '4', '1.5', '4', '', '1.5', '4', 0),
(1590, '604', 'HCT', '%', '40', '52', '40', '52', '', '40', '52', 0),
(1633, '613', 'Serum Total cholesterol', 'mg/dl', '150', '220', '150', '220', '', '150', '220', 0),
(1645, '617', 'Serum indirect Bilirubin', 'mg/dl', '0', '0.9', '0', '0.9', '', '0', '0.9', 0),
(1646, '618', 'CRP', 'mg/L', 'Up to 6', '', 'Up to 6', '', '', 'Up to 6', '', 0),
(1649, '605', 'Haemoglobin', 'gms/dl', 'Male : 12.5 – 17.0 ', 'Female: 12.0 - 15.5 ', '', '', '', '', '', 0),
(1650, '606', '½  Hour ', 'mm', 'Male : 1 hour < 15 mm', '', '', '', '', '', '', 0),
(1651, '606', '1 Hour', 'mm', 'Female : 1 hour < 20 mm', '', '', '', '', '', '', 0),
(1672, '615', 'Serum Total Bilirubin', 'mg/dl', 'Adult : up to 1.2', 'Infants : 0.2 – 8.0', '', '', '', '', '', 0),
(1673, '616', 'Serum Direct Bilirubin', 'mg/dl', 'Upto 0.4', '', '', '', '', '', '', 0),
(1676, '620', 'GRAN%', '%', '40', '65', '40', '65', '', '40', '65', 0),
(1677, '621', 'LYM%', '%', '20', '45', '20', '45', '', '20', '45', 0),
(1678, '622', 'MID%', '%', '2', '8', '2', '8', '', '2', '8', 0),
(1679, '623', 'RBC', 'million/cu', '4.5', '6', '4.5', '6', '', '4.5', '6', 0),
(1680, '624', 'HCT', '%', '40', '52', '40', '52', '', '40', '52', 0),
(1681, '625', 'MCV', 'fL', '80', '92', '80', '92', '', '80', '92', 0),
(1682, '626', 'MCH', 'pg', '28', '32', '28', '32', '', '28', '32', 0),
(1683, '627', 'MCHC', '%', '32', '35', '32', '35', '', '32', '35', 0),
(1684, '628', 'PLT', 'lakhs/cumm', '1.5', '4', '1.5', '4', '', '1.5', '4', 0),
(1689, '630', 'BILE SALT', '', '', '', '', '', '', '', '', 0),
(1690, '631', 'BILE PIGMENT', 'Select Uni', '', '', '', '', '', '', '', 0),
(1691, '632', 'BLOOD GROUP', '', '', '', '', '', '', '', '', 0),
(1692, '633', 'Time Of Collection', '', '', '', '', '', '', '', '', 0),
(1693, '633', 'Colour', '', '', '', '', '', '', '', '', 0),
(1694, '633', 'Liquification Time', '', '', '', '', '', '', '', '', 0),
(1695, '633', 'Volume', 'mm', '1.5', '5', '1.5', '5', '', '1.5', '5', 0),
(1696, '633', 'Viscosity', '', '', '', '', '', '', '', '', 0),
(1697, '633', 'PH', '', '7.1', '8.5', '7.1', '8.5', '', '7.1', '8.5', 0),
(1698, '633', 'Reaction', '', '', '', '', '', '', '', '', 0),
(1699, '634', 'Sperm Concentration', 'million/ml', '>15', '', '>15', '', '', '>15', '', 0),
(1700, '634', 'Sperm count', 'million', '> 39', '', '> 39', '', '', '> 39', '', 0),
(1701, '635', 'Active Motile', '%', '', '', '', '', '', '', '', 0),
(1702, '635', 'Sluggish Motile', '%', '', '', '', '', '', '', '', 0),
(1703, '635', 'Non Motile', '%', '', '', '', '', '', '', '', 0),
(1704, '635', 'Others', 'Cells seen', '', '', '', '', '', '', '', 0),
(1705, '636', 'HCV', '', '', '', '', '', '', '', '', 0),
(1706, '637', 'HBsAg', '', '', '', '', '', '', '', '', 0),
(1707, '638', 'HIV  I& II', '', '', '', '', '', '', '', '', 0),
(1708, '639', 'NS 1  Ag', '', '', '', '', '', '', '', '', 0),
(1709, '639', 'IgG/IgM', '', '', '', '', '', '', '', '', 0),
(1710, '640', 'Fasting Blood Glucose', 'mg/dl', '70', '110', '70', '110', '', '70', '110', 0),
(1711, '640', 'Post prandial Blood Glucose(OGCT)', 'mg/dl', '90', '140', '90', '140', '', '90', '140', 0),
(1712, '641', 'Salmonella typhi ``O`` Antigen ', '', '', '', '', '', '', '', '', 0),
(1713, '641', 'Salmonella typhi ``H`` Antigen', '', '', '', '', '', '', '', '', 0),
(1714, '641', 'Salmonella typhi ``AH`` Antigen ', '', '', '', '', '', '', '', '', 0),
(1715, '641', 'Salmonella typhi ``BH`` Antigen ', '', '', '', '', '', '', '', '', 0),
(1718, '643', 'SYPHILIS', '', '', '', '', '', '', '', '', 0),
(1720, '645', 'eAG', 'mg/dl', '', '', '', '', '', '', '', 0),
(1750, '619', 'Uric Acid', 'mg/dl', 'Female:2.6-6.0', 'Male:3.5-7.2', '', '', '', '', '', 0),
(1751, '610', 'Blood Urea', 'mg/dl', '10', '50', '10', '50', '', '10', '50', 0),
(1752, '611', 'Serum Creatinine', 'mg/dl', 'Male:0.6–1.3', 'Female:0.6–1.2,Child:0.3–0.7', '', '', '', '', '', 0),
(1753, '646', 'UREABUNNITROGEN', 'mg/dl', '7', '20', '7', '20', '', '7', '20', 0),
(1754, '647', 'BUN CREATININE/RADIO', 'mg/dl', '', '', '', '', '', '', '', 0),
(1757, '609', 'Random  Blood Glucose', 'mg/dl', '< 140', '', '', '', '', '', '', 0),
(1786, '644', 'HBA1C', '%', 'Non-diabetic <5.7', 'Pre-diabetic5.7-6.5, Diabetic >6.5', 'Non-diabetic <5.7', 'Pre-diabetic5.7-6.5, Diabetic >6.5', '', 'Non-diabetic <5.7', 'Pre-diabetic5.7-6.5, Diabetic >6.5', 0),
(1787, '629', 'Albumin', '', '', '', '', '', '', '', '', 0),
(1788, '629', 'Sugar', '', '', '', '', '', '', '', '', 0),
(1789, '629', 'DEPOSITE', '', '', '', '', '', '', '', '', 0),
(1820, '608', 'Glucose Post prandial', 'mg/dl', 'Normal <140', 'Prediabetes -140 - 199, Diabetes- >200', '', '', '', '', '', 0),
(1822, '607', 'Glucose Fasting', 'mg/dl', 'Normal - 74 - 99', 'Prediabetes -100 - 125,Diabetes- >126', '', '', '', '', '', 0),
(1823, '612', 'Total cholesterol', 'mg/dl', '< 200 Desirable, >/=240High', '200 - 239 BorderlineHigh', '', '', '', '', '', 0),
(1824, '612', 'Triglycerides', 'mg/dl', '<150Normal,150-199Borderline High,', '200-499High,>/=500Very High', '', '', '', '', '', 0),
(1825, '612', 'High Density lipoprotein', 'mg/dl', '<40Low', '>/=60High', '', '', '', '', '', 0),
(1826, '612', 'Low Density lipoprotein', 'mg/dl', '<100Optimal,100-129Near or aboveoptimal,', '130-159Borderline High,160-189High,>/190 VeryHigh', '', '', '', '', '', 0),
(1827, '612', 'Very low Density lipoprotein', 'mg/dl', '', '', '', '', '', '', '', 0),
(1828, '612', 'LDL/HDLRATIO', 'mg/dl', '0.5-3.0Desirable/LowRisk,>6.0 High Risk', '3.1 - 6.0Borderline/ModerateRisk', '', '', '', '', '', 0),
(1829, '612', 'CHOL/HDLRATIO', 'mg/dl', '3.3-4.4LowRisk, >11.0 High Risk', '4.5-7.0 AverageRisk,7.1-11.0Moderate Risk', '', '', '', '', '', 0),
(1853, '595', 'HGB', 'g/dl', '12', '17', '12', '17', '', '1.1', '3.2', 0),
(1854, '595', 'WBC', '10^3/uL', '4', '11', '4', '11', '', '3.5', '9.5', 0),
(1855, '595', 'RBC', '10^36/uL', '4.5', '6', '4.5', '6', '', '3', '9', 0),
(1856, '595', 'HCT', '%', '40', '52', '40', '52', '', '40', '52', 0),
(1857, '595', 'MCV', 'fL', '80', '92', '80', '92', '', '2', '7', 0),
(1858, '595', 'MCH', 'pg', '28', '32', '28', '32', '', '0.1', '0.9', 0),
(1859, '595', 'MCHC', 'g/dl', '32', '35', '32', '35', '', '4.3', '5.8', 0),
(1860, '595', 'RDW-CV', '%', '13', '17.5', '13', '17.5', '', '13', '17.5', 0),
(1861, '595', 'RDW-SD', 'fL', '40', '50', '40', '50', '', '40', '50', 0),
(1862, '595', 'PLT', '10^3/uL', '1.5', '4', '1.5', '4', '', '27', '34', 0),
(1863, '595', 'PCT', '%', '35', '56', '35', '56', '', '35', '56', 0),
(1864, '595', 'MPV', 'Fl', '31.6', '35.4', '31.6', '35.4', '', '31.6', '35.4', 0),
(1865, '595', 'PDW', '%', '11.5', '14.5', '11.5', '14.5', '', '11.5', '14.5', 0),
(1866, '595', 'PLCC', '10^3/uL', '0.108', '0.282', '0.108', '0.282', '', '0.108', '0.282', 0),
(1867, '595', 'PLCR', '', '11', '45', '11', '45', '', '11', '45', 0),
(1868, '595', 'LYM%', '%', '20', '45', '20', '45', '', '50', '70', 0),
(1869, '595', 'MID#', '10^3/ul', '125', '350', '125', '350', '', '125', '350', 0),
(1870, '595', 'MID%', '%', '2', '8', '2', '8', '', '7', '11', 0),
(1871, '595', 'GRAN#', '10^3/ul', '9', '17', '9', '17', '', '9', '17', 0),
(1872, '595', 'GRAN%', '%', '40', '65', '40', '65', '', '10', '17.9', 0),
(1873, '595', 'LYM#', '10^3/ul', '20', '50', '20', '50', '', '20', '50', 0),
(1874, '595', '', 'Select Uni', '', '', '', '', '', '', '', 0),
(1875, '595', '', 'null', '', '', '', '', '', '', '', 0),
(1876, '595', '', 'Select Uni', '', '', '', '', '', '', '', 0),
(1877, '642', 'Sodium', 'mEq/L', '133', '155', '133', '155', '', '133', '155', 0),
(1878, '642', 'Potassium', 'mEq/L', '3.5', '5.5', '3.5', '5.5', '', '3.5', '5.5', 0),
(1879, '653', '', 'Select Uni', '', '', '', '', '', '', '', 0),
(1885, '614', 'Total Bilirubin(METHOD:DIAZO)', 'mg/dl', '0', '2', '', '', '', '', '', 0),
(1886, '614', 'Direct Bilirubin(METHOD:DIAZO)', 'mg/dl', '0', '0.3', '', '', '', '', '', 0),
(1887, '614', 'indirect Bilirubin(METHOD:CALCULATED)', 'mg/dl', '0', '1', '0', '0.9', '', '0', '0.9', 0),
(1888, '614', 'SGOT(METHOD:IFCC)', 'IU/L', '<35', '', '', '', '', '', '', 0),
(1889, '614', 'SGPT(METHOD:IFCC)', 'IU/L', '<45', '', '', '', '', '', '', 0),
(1890, '614', 'Alkaline Phosphatase(METHOD:ALP/AMP)', 'IU/L', '54', '369', '', '', '', '', '', 0),
(1891, '614', 'Total Protein(METHOD:BIURET)', 'g/dl', '6.4', '8.3', '', '', '', '', '', 0),
(1892, '614', 'Albumin(METHOD:BCG)', 'g/dl', '3', '4.5', '', '', '', '', '', 0),
(1893, '614', 'Globulin(METHOD:CALCULATED)', 'g/dl', '2', '3.5', '', '', '', '', '', 0),
(1894, '614', 'GGT(METHOD:GLUPAC)', '<55', '<55', '', '', '', '', '', '', 0),
(1895, '614', 'A:G RATIO(METHOD:CALCULATED)', 'g/dL', '0.8', '2', '', '', '', '', '', 0),
(1897, '654', 'BLOOD UREA(METHOD:GLDH/UREASE/SPHECTROPHOTOMETRY)', 'mg/dl', '10', '50', '10', '50', '', '10', '50', 0),
(1898, '654', 'CREATININE(METHOD:MODIFIEDJAFFE`S)', 'mg/dl', 'Female:0.6–1.2', 'Male:0.6–1.3,Child:0.3–0.7', 'Female:0.6–1.2', 'Male:0.6–1.3,Child:0.3–0.7', '', 'Female:0.6–1.2', 'Male:0.6–1.3,Child:0.3–0.7', 0),
(1899, '654', 'UREABUNNITROGEN(BUN)(METHOD:CALCULATED)', 'mg/dl', '7', '20', '7', '20', '', '7', '20', 0),
(1900, '654', 'BUN CREATININE/RADIO(METHOD:CALCULATED)', 'mg/dl', '', '', '', '', '', '', '', 0),
(1901, '654', 'URICACID (Method:Enzymetic/ColorimetricMethod)', 'mg/dl', 'Male:3.5-7.2', 'Female:2.6-6.0', 'Male:3.5-7.2', 'Female:2.6-6.0', '', 'Male:3.5-7.2', 'Female:2.6-6.0', 0),
(1902, '655', '', 'Select Uni', '', '', '', '', '', '', '', 0),
(1903, '655', '', 'null', '', '', '', '', '', '', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `test_profile`
--

CREATE TABLE `test_profile` (
  `id` bigint(20) NOT NULL,
  `profile_name` text NOT NULL,
  `test_id` text NOT NULL,
  `p_category` text NOT NULL,
  `delete_status` int(11) NOT NULL,
  `lab_id` text NOT NULL,
  `amount` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `test_profile`
--

INSERT INTO `test_profile` (`id`, `profile_name`, `test_id`, `p_category`, `delete_status`, `lab_id`, `amount`) VALUES
(1, 'testing 1', '8,9,11', '1', 1, '2', '250'),
(2, 'testing sample', '8,14,21', '1', 1, '2', '250'),
(3, 'bio chemistry', '28,32', '6', 1, '2', '250'),
(4, 'Liver Profile', '64', '6', 0, '2', '20'),
(5, 'Lipid Profile', '53,54,55,56', '6', 0, '2', '250'),
(6, 'Diabetic Profile', '57,58,59', '6', 0, '2', '250'),
(7, 'jhgjhg', '9,10,11', '7', 1, '2', '250'),
(8, 'testings', '9,10,99', '2', 1, '2', '250'),
(9, 'profile new', '8,9,10,11,21', '2', 1, '2', '250'),
(10, 'Widal Test', '102,103,104,105', '28', 0, '2', '250'),
(11, 'Urine Complete', '109,110,111,112,113,114,115,116,117,118,119,120,121,122', '30', 0, '2', '250'),
(12, 'GLUCOSE CHALLENGE TEST', '123', '6', 0, '2', '250'),
(13, 'GLUCOSE TOLERANCE TEST', '125,126,127', '6', 0, '2', '250'),
(14, 'Renal Function Test (RFT)', '140,141,142', '6', 0, '2', '222'),
(15, 'Glycosylated Hemoglobin - HbA1c', '145,146', '6', 0, '2', '250'),
(16, 'Sample Profile', '8,10,11', '2', 0, '2', '250'),
(17, 'new prdofiles', '155', '2', 0, '3', '250'),
(18, 'ss profile', '8,9,10,11', '5', 0, '2', '56'),
(20, 'fjgdkjfgdk', '602', '7', 0, '2', '10');

-- --------------------------------------------------------

--
-- Table structure for table `unilis_distributor`
--

CREATE TABLE `unilis_distributor` (
  `id` bigint(20) NOT NULL,
  `d_name` text NOT NULL,
  `d_address` text NOT NULL,
  `d_expiry` text NOT NULL,
  `d_expiry_date` text NOT NULL,
  `d_license` text NOT NULL,
  `date` text NOT NULL,
  `status` text NOT NULL DEFAULT 'Created',
  `created_on` text NOT NULL,
  `active_on` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unilis_distributor`
--

INSERT INTO `unilis_distributor` (`id`, `d_name`, `d_address`, `d_expiry`, `d_expiry_date`, `d_license`, `date`, `status`, `created_on`, `active_on`) VALUES
(2, 'distributor name', 'distributor address ', '7', '2024-02-15', 'qPYymZKtrJYt', '08-02-2024', 'Activated', '', '2024-02-08'),
(3, 'sun shine', 'vnr', '7', '2024-02-19', 'eTXgEXYjgLBV', '12-02-2024', 'Activated', '', '2024-02-12'),
(4, 'Vel murugan', 'thirunelveli', '365', '2025-02-15', 'qWeWWoKqHRGi', '15-02-2024', 'Activated', '', '2024-02-15');

-- --------------------------------------------------------

--
-- Table structure for table `unilis_login`
--

CREATE TABLE `unilis_login` (
  `id` bigint(20) NOT NULL,
  `email` text NOT NULL,
  `password` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unilis_login`
--

INSERT INTO `unilis_login` (`id`, `email`, `password`) VALUES
(1, 'unilis@gmail.com', 'aa7f019c326413d5b8bcad4314228bcd33ef557f5d81c7cc977f7728156f4357');

-- --------------------------------------------------------

--
-- Table structure for table `unit`
--

CREATE TABLE `unit` (
  `id` int(11) NOT NULL,
  `unit` varchar(25) NOT NULL,
  `u_disc` varchar(25) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `unit`
--

INSERT INTO `unit` (`id`, `unit`, `u_disc`, `delete_status`, `lab_id`) VALUES
(1, 'gms', 'gmgdfdd', 0, '2'),
(4, '%', 'percent', 0, '2'),
(5, '10^3/ul', 'unit range', 0, '2'),
(6, '10^9/L', 'Unit Range', 1, '2'),
(7, '10^9/L', 'gdfgdfg', 0, '2'),
(8, 'ewee', 'ertert', 1, '2'),
(9, '10^12/L', '10^12/L', 0, '2'),
(10, 'g/dL', 'g/dL', 0, '2'),
(11, 'fL', 'fL', 0, '2'),
(12, 'pg', 'pg', 0, '2'),
(13, 'ml/L', 'ml/L', 0, '2'),
(14, 'mg/dl', 'mg/dl', 0, '2'),
(15, 'g/l', 'g/l', 0, '2'),
(16, 'mmol/L', 'mmol/L', 0, '2'),
(17, 'u/L', '', 0, '2'),
(18, 'IU/L', '', 0, '2'),
(19, 'mg/L', '', 0, '2'),
(20, 'IU/ml', '', 0, '2'),
(21, 'ng/ml', '', 0, '2'),
(22, 'µg FEU/ml', '', 0, '2'),
(23, 'dgdfgdfgd', '', 1, '2'),
(24, 'unit namesss', '\n                        ', 0, '2'),
(25, 'mg/L', '', 1, '2'),
(26, 'mm/Hr', '', 0, '2'),
(27, 'unit1', '', 0, '2'),
(28, '%', '', 0, '3'),
(29, '10^9/Ls', '\n                        ', 1, '3'),
(30, '10^9/L', '', 0, '3'),
(31, 'mg/L', '\n                        ', 0, '3'),
(32, 'gms', 'gmgdfdd', 0, '9'),
(33, '%', 'percent', 0, '9'),
(34, '10^3/ul', 'unit range', 0, '9'),
(35, '10^9/L', 'Unit Range', 1, '9'),
(36, '10^9/L', 'gdfgdfg', 0, '9'),
(37, 'ewee', 'ertert', 1, '9'),
(38, '10^12/L', '10^12/L', 0, '9'),
(39, 'g/dL', 'g/dL', 0, '9'),
(40, 'fL', 'fL', 0, '9'),
(41, 'pg', 'pg', 0, '9'),
(42, 'ml/L', 'ml/L', 0, '9'),
(43, 'mg/dl', 'mg/dl', 0, '9'),
(44, 'g/l', 'g/l', 0, '9'),
(45, 'mmol/L', 'mmol/L', 0, '9'),
(46, 'u/L', '', 0, '9'),
(47, 'IU/L', '', 0, '9'),
(48, 'mg/L', '', 0, '9'),
(49, 'IU/ml', '', 0, '9'),
(50, 'ng/ml', '', 0, '9'),
(51, 'µg FEU/ml', '', 0, '9'),
(52, 'dgdfgdfgd', '', 1, '9'),
(53, 'unit namesss', '\n                        ', 0, '9'),
(54, 'mg/L', '', 1, '9'),
(55, 'mm/Hr', '', 0, '9'),
(56, 'unit1', '', 0, '9'),
(57, '%', '', 0, '9'),
(58, '10^9/Ls', '\n                        ', 1, '9'),
(59, '10^9/L', '', 0, '9'),
(60, 'mg/L', '\n                        ', 0, '9');

-- --------------------------------------------------------

--
-- Table structure for table `vendor`
--

CREATE TABLE `vendor` (
  `id` int(11) NOT NULL,
  `v_name` text NOT NULL,
  `v_add` text NOT NULL,
  `contact` varchar(15) NOT NULL,
  `company_name` varchar(20) NOT NULL,
  `vendor_group` tinyint(2) NOT NULL,
  `v_status` tinyint(2) NOT NULL,
  `delete_status` tinyint(2) NOT NULL,
  `lab_id` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vendor`
--

INSERT INTO `vendor` (`id`, `v_name`, `v_add`, `contact`, `company_name`, `vendor_group`, `v_status`, `delete_status`, `lab_id`) VALUES
(6, 'Dx', 'Dx ', '8508475639', 'DX', 0, 0, 0, ''),
(7, 'new vendor', 'vnr', '9878787878', 'sun electronicss', 0, 0, 0, '3');

-- --------------------------------------------------------

--
-- Table structure for table `web`
--

CREATE TABLE `web` (
  `id` int(11) NOT NULL,
  `title` varchar(50) NOT NULL,
  `fevicon` varchar(100) NOT NULL,
  `footer` varchar(100) NOT NULL,
  `site_key` varchar(100) NOT NULL,
  `secret_key` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `web`
--

INSERT INTO `web` (`id`, `title`, `fevicon`, `footer`, `site_key`, `secret_key`) VALUES
(1, 'Health Assure Clinical Lab', 'unobi_tech_web_logo.png', 'Laboratary Management System', '6LeVbtoaAAAAAOmZDt0_CfnWn_jvtIhnHGRCn_jB', '6LeVbtoaAAAAAPiCAEXRNGeHfeide64wgWajt596');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `abbreviations`
--
ALTER TABLE `abbreviations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `authorized`
--
ALTER TABLE `authorized`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `authorized_technician`
--
ALTER TABLE `authorized_technician`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blood_group`
--
ALTER TABLE `blood_group`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `count`
--
ALTER TABLE `count`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `count_patient`
--
ALTER TABLE `count_patient`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `count_test`
--
ALTER TABLE `count_test`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `designation`
--
ALTER TABLE `designation`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctor_comission`
--
ALTER TABLE `doctor_comission`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctor_comission_history`
--
ALTER TABLE `doctor_comission_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `due_history`
--
ALTER TABLE `due_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_experience`
--
ALTER TABLE `emp_experience`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_profile`
--
ALTER TABLE `emp_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emp_qualification`
--
ALTER TABLE `emp_qualification`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `final_report`
--
ALTER TABLE `final_report`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gender`
--
ALTER TABLE `gender`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `import_excel`
--
ALTER TABLE `import_excel`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `item_inward`
--
ALTER TABLE `item_inward`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `item_master`
--
ALTER TABLE `item_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `item_master_history`
--
ALTER TABLE `item_master_history`
  ADD PRIMARY KEY (`item_master_history_id`);

--
-- Indexes for table `item_type`
--
ALTER TABLE `item_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `i_inward`
--
ALTER TABLE `i_inward`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leaves`
--
ALTER TABLE `leaves`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ledger_group`
--
ALTER TABLE `ledger_group`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `l_group`
--
ALTER TABLE `l_group`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nationality`
--
ALTER TABLE `nationality`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notes`
--
ALTER TABLE `notes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pathology_stock`
--
ALTER TABLE `pathology_stock`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pathology_test`
--
ALTER TABLE `pathology_test`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patient_type_master`
--
ALTER TABLE `patient_type_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pay`
--
ALTER TABLE `pay`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_mode`
--
ALTER TABLE `payment_mode`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permission_role`
--
ALTER TABLE `permission_role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `print_invoice`
--
ALTER TABLE `print_invoice`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `report_data`
--
ALTER TABLE `report_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `report_number_format`
--
ALTER TABLE `report_number_format`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rs232`
--
ALTER TABLE `rs232`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `setting`
--
ALTER TABLE `setting`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sign_up`
--
ALTER TABLE `sign_up`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `specimen`
--
ALTER TABLE `specimen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_info`
--
ALTER TABLE `tbl_info`
  ADD PRIMARY KEY (`website_name`);

--
-- Indexes for table `test_interpretations`
--
ALTER TABLE `test_interpretations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `test_particulars`
--
ALTER TABLE `test_particulars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `test_profile`
--
ALTER TABLE `test_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unilis_distributor`
--
ALTER TABLE `unilis_distributor`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unilis_login`
--
ALTER TABLE `unilis_login`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unit`
--
ALTER TABLE `unit`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendor`
--
ALTER TABLE `vendor`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `web`
--
ALTER TABLE `web`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `abbreviations`
--
ALTER TABLE `abbreviations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `authorized`
--
ALTER TABLE `authorized`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `authorized_technician`
--
ALTER TABLE `authorized_technician`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `blood_group`
--
ALTER TABLE `blood_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `count`
--
ALTER TABLE `count`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `count_patient`
--
ALTER TABLE `count_patient`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `count_test`
--
ALTER TABLE `count_test`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `designation`
--
ALTER TABLE `designation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `doctor`
--
ALTER TABLE `doctor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=180;

--
-- AUTO_INCREMENT for table `doctor_comission`
--
ALTER TABLE `doctor_comission`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=292;

--
-- AUTO_INCREMENT for table `doctor_comission_history`
--
ALTER TABLE `doctor_comission_history`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `due_history`
--
ALTER TABLE `due_history`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `emp_experience`
--
ALTER TABLE `emp_experience`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `emp_profile`
--
ALTER TABLE `emp_profile`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `emp_qualification`
--
ALTER TABLE `emp_qualification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `final_report`
--
ALTER TABLE `final_report`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=336;

--
-- AUTO_INCREMENT for table `gender`
--
ALTER TABLE `gender`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `groups`
--
ALTER TABLE `groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `import_excel`
--
ALTER TABLE `import_excel`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `invoice`
--
ALTER TABLE `invoice`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=833;

--
-- AUTO_INCREMENT for table `item_inward`
--
ALTER TABLE `item_inward`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `item_master`
--
ALTER TABLE `item_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `item_master_history`
--
ALTER TABLE `item_master_history`
  MODIFY `item_master_history_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `item_type`
--
ALTER TABLE `item_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `i_inward`
--
ALTER TABLE `i_inward`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `leaves`
--
ALTER TABLE `leaves`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ledger_group`
--
ALTER TABLE `ledger_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `l_group`
--
ALTER TABLE `l_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `nationality`
--
ALTER TABLE `nationality`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `notes`
--
ALTER TABLE `notes`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pathology_stock`
--
ALTER TABLE `pathology_stock`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `pathology_test`
--
ALTER TABLE `pathology_test`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=656;

--
-- AUTO_INCREMENT for table `patient`
--
ALTER TABLE `patient`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT for table `patient_type_master`
--
ALTER TABLE `patient_type_master`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pay`
--
ALTER TABLE `pay`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payment_mode`
--
ALTER TABLE `payment_mode`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `permission_role`
--
ALTER TABLE `permission_role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `print_invoice`
--
ALTER TABLE `print_invoice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=686;

--
-- AUTO_INCREMENT for table `report_data`
--
ALTER TABLE `report_data`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6395;

--
-- AUTO_INCREMENT for table `report_number_format`
--
ALTER TABLE `report_number_format`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `rs232`
--
ALTER TABLE `rs232`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=515;

--
-- AUTO_INCREMENT for table `setting`
--
ALTER TABLE `setting`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `sign_up`
--
ALTER TABLE `sign_up`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `specimen`
--
ALTER TABLE `specimen`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `test_interpretations`
--
ALTER TABLE `test_interpretations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `test_particulars`
--
ALTER TABLE `test_particulars`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1904;

--
-- AUTO_INCREMENT for table `test_profile`
--
ALTER TABLE `test_profile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `unilis_distributor`
--
ALTER TABLE `unilis_distributor`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `unilis_login`
--
ALTER TABLE `unilis_login`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `unit`
--
ALTER TABLE `unit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `vendor`
--
ALTER TABLE `vendor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `web`
--
ALTER TABLE `web`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
