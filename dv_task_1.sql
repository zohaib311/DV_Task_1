-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 25, 2026 at 05:30 PM
-- Server version: 8.4.3
-- PHP Version: 8.2.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dv_task_1`
--

-- --------------------------------------------------------

--
-- Table structure for table `academic_programs`
--

CREATE TABLE `academic_programs` (
  `id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration_years` tinyint UNSIGNED NOT NULL DEFAULT '4',
  `total_semesters` tinyint UNSIGNED NOT NULL DEFAULT '8',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `academic_programs`
--

INSERT INTO `academic_programs` (`id`, `department_id`, `name`, `code`, `duration_years`, `total_semesters`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 5, 'BS COMPUTER SCIENCE', 'BSCS', 4, 8, 1, '2026-10-01 15:56:15', '2026-10-01 15:56:15'),
(2, 9, 'BS INFORMATION TECHNOLOGY', 'BSIT', 4, 8, 1, '2026-10-02 10:55:17', '2026-10-02 10:55:17');

-- --------------------------------------------------------

--
-- Table structure for table `academic_terms`
--

CREATE TABLE `academic_terms` (
  `id` bigint UNSIGNED NOT NULL,
  `academic_year_id` bigint UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `starts_on` date NOT NULL,
  `ends_on` date NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'planned',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `academic_terms`
--

INSERT INTO `academic_terms` (`id`, `academic_year_id`, `name`, `starts_on`, `ends_on`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'DEMO 9C Teaching Term', '2026-08-01', '2027-07-31', 'active', '2026-09-30 14:59:11', '2026-09-30 14:59:11'),
(2, 2, 'FALL', '2027-10-01', '2028-03-30', 'active', '2026-10-01 09:18:07', '2026-10-01 09:18:07'),
(3, 1, 'Fall-2026', '2026-09-02', '2027-06-02', 'active', '2026-10-02 10:41:28', '2026-10-02 10:41:28'),
(4, 1, 'Fall-2026-T-1', '2026-10-02', '2026-10-06', 'active', '2026-10-05 12:17:27', '2026-10-05 12:17:27'),
(5, 1, 'Fall-2026-T-3', '2026-10-05', '2026-10-22', 'active', '2026-10-06 07:33:13', '2026-10-06 07:33:13');

-- --------------------------------------------------------

--
-- Table structure for table `academic_years`
--

CREATE TABLE `academic_years` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `starts_on` date NOT NULL,
  `ends_on` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `academic_years`
--

INSERT INTO `academic_years` (`id`, `name`, `starts_on`, `ends_on`, `created_at`, `updated_at`) VALUES
(1, '2026-2027', '2026-08-01', '2027-07-31', '2026-09-30 14:59:11', '2026-09-30 14:59:11'),
(2, '2027-2028', '2027-10-01', '2028-10-01', '2026-10-01 09:16:22', '2026-10-01 09:16:22');

-- --------------------------------------------------------

--
-- Table structure for table `admission_applications`
--

CREATE TABLE `admission_applications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `application_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnic` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `father_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department_id` bigint UNSIGNED DEFAULT NULL,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `admission_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'regular',
  `inter_degree` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inter_board` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inter_roll_no` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inter_total_marks` decimal(7,2) DEFAULT NULL,
  `inter_obtained_marks` decimal(7,2) DEFAULT NULL,
  `inter_percentage` decimal(5,2) DEFAULT NULL,
  `previous_institution` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `previous_degree` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `previous_cgpa` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transferred_credits` decimal(5,1) DEFAULT '64.0',
  `scholarship_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `applicant_remarks` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `admin_notes` text COLLATE utf8mb4_unicode_ci,
  `enrolled_student_id` bigint UNSIGNED DEFAULT NULL,
  `enrolled_at` timestamp NULL DEFAULT NULL,
  `enrolled_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admission_applications`
--

INSERT INTO `admission_applications` (`id`, `user_id`, `application_no`, `name`, `email`, `phone`, `cnic`, `father_name`, `gender`, `dob`, `address`, `city`, `department_id`, `program_id`, `admission_type`, `inter_degree`, `inter_board`, `inter_roll_no`, `inter_total_marks`, `inter_obtained_marks`, `inter_percentage`, `previous_institution`, `previous_degree`, `previous_cgpa`, `transferred_credits`, `scholarship_name`, `document_path`, `document_name`, `applicant_remarks`, `status`, `admin_notes`, `enrolled_student_id`, `enrolled_at`, `enrolled_by`, `created_at`, `updated_at`) VALUES
(1, 14, 'APP-2026-0101', 'Hamza Tariq', 'applicant.pending@example.test', '03001110001', '35202-1110001-1', 'Tariq Mehmood', 'male', '2005-03-12', 'House 45, Street 12, Gulberg III, Lahore', 'Lahore', 7, 1, 'regular', 'FSc Pre-Engineering', 'BISE Lahore', '412098', 1100.00, 960.00, 87.27, NULL, NULL, NULL, 64.0, 'Merit Scholarship', NULL, NULL, NULL, 'pending', NULL, NULL, NULL, NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:32'),
(2, 15, 'APP-2026-0102', 'Ayesha Bibi', 'applicant.review@example.test', '03002220002', '35201-2220002-2', 'Muhammad Aslam', 'female', '2005-07-25', 'Model Town Block B, Gujranwala', 'Gujranwala', 9, 2, 'regular', 'ICS (Physics & Stats)', 'BISE Gujranwala', '518920', 1100.00, 920.00, 83.64, NULL, NULL, NULL, 64.0, 'Need Based Financial Aid', NULL, NULL, NULL, 'under_review', 'Intermediate marks verified with BISE board online portal. Under department committee review.', NULL, NULL, NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:32'),
(3, 16, 'APP-2026-0103', 'Zeeshan Ali', 'applicant.approved@example.test', '03003330003', '35202-3330003-1', 'Ali Raza', 'male', '2004-11-18', 'Canal View Society, Lahore', 'Lahore', 7, 1, 'regular', 'FSc Pre-Engineering', 'BISE Lahore', '309871', 1100.00, 995.00, 90.45, NULL, NULL, NULL, 64.0, 'Presidential Merit Scholarship', NULL, NULL, NULL, 'approved', 'Top merit candidate. Approved by Academic Board. Click Enroll to assign section.', NULL, NULL, NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:32'),
(4, 17, 'APP-2026-0104', 'Bilal Ahmed', 'applicant.lateral@example.test', '03004440004', '35202-4440004-1', 'Ahmed Saeed', 'male', '2003-05-14', 'Allama Iqbal Town, Lahore', 'Lahore', 7, 1, 'lateral_adp', 'ICS', 'BISE Lahore', '221190', 1100.00, 880.00, 80.00, 'Punjab College of Information Technology', 'Associate Degree in Computer Science (ADP CS)', '3.65', 64.0, NULL, NULL, NULL, NULL, 'approved', 'ADP transcript verified with 64 transfer credits. Eligible for direct Semester 5 admission.', NULL, NULL, NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:32'),
(5, 18, 'APP-2026-0105', 'Fatima Noor', 'applicant.enrolled@example.test', '03005550005', '35201-5550005-2', 'Noor Muhammad', 'female', '2005-01-30', 'DHA Phase 5, Lahore', 'Lahore', 7, 1, 'regular', 'FSc Pre-Medical', 'BISE Federal', '994411', 1100.00, 975.00, 88.64, NULL, NULL, NULL, 64.0, 'Merit Waiver', NULL, NULL, NULL, 'enrolled', 'Enrolled in Fall 2026 CS Section. Student portal credentials active.', 22, '2026-11-19 13:50:55', NULL, '2026-11-20 13:50:55', '2026-11-20 13:50:55');

-- --------------------------------------------------------

--
-- Table structure for table `admission_inquiries`
--

CREATE TABLE `admission_inquiries` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `program_interest` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'new',
  `admin_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admission_inquiries`
--

INSERT INTO `admission_inquiries` (`id`, `name`, `email`, `phone`, `program_interest`, `message`, `status`, `admin_notes`, `created_at`, `updated_at`) VALUES
(1, 'This is Dome from me', 'demome@gmail.com', '03117524522', 'BS Information Technology', 'Tell me Something about BSIT Please', 'new', NULL, '2026-11-20 13:48:50', '2026-11-20 13:48:50'),
(2, 'Tahir Khan', 'tahir.inquiry@example.test', '03119876543', 'BS Computer Science', 'Hello, I want to inquire about the evening shift classes and entry test schedule for Fall 2026.', 'new', NULL, '2026-11-20 13:50:55', '2026-11-20 13:50:55'),
(3, 'Sana Malik', 'sana.inquiry@example.test', '03224445566', 'BS Information Technology', 'Are there any merit scholarships available for female students with above 85% in FSc?', 'contacted', 'Counselor contacted via phone, shared scholarship policy PDF on WhatsApp.', '2026-11-20 13:50:55', '2026-11-20 13:50:55'),
(4, 'Usman Ghani', 'usman.inquiry@example.test', '03337778899', 'ADP Lateral Entry', 'I have completed ADP in Computer Science with 3.5 CGPA from BZU. Can I transfer directly to Semester 5?', 'closed', 'Candidate counseled and registered an online application for ADP Lateral Entry.', '2026-11-20 13:50:55', '2026-11-20 13:50:55');

-- --------------------------------------------------------

--
-- Table structure for table `assessments`
--

CREATE TABLE `assessments` (
  `id` bigint UNSIGNED NOT NULL,
  `assessment_component_id` bigint UNSIGNED NOT NULL,
  `title` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `instructions` text COLLATE utf8mb4_unicode_ci,
  `question_file_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `question_original_filename` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `question_mime_type` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `question_file_size` bigint UNSIGNED DEFAULT NULL,
  `held_on` date NOT NULL,
  `maximum` decimal(7,2) NOT NULL,
  `weight` decimal(7,2) NOT NULL,
  `submission_required` tinyint(1) NOT NULL DEFAULT '0',
  `submissions_due_at` datetime DEFAULT NULL,
  `marks_released_at` timestamp NULL DEFAULT NULL,
  `revision` int UNSIGNED NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessments`
--

INSERT INTO `assessments` (`id`, `assessment_component_id`, `title`, `instructions`, `question_file_path`, `question_original_filename`, `question_mime_type`, `question_file_size`, `held_on`, `maximum`, `weight`, `submission_required`, `submissions_due_at`, `marks_released_at`, `revision`, `created_at`, `updated_at`) VALUES
(1, 17, 'Assignment No 1', NULL, NULL, NULL, NULL, NULL, '2027-10-01', 10.00, 10.00, 0, NULL, NULL, 8, '2026-10-02 09:12:44', '2026-10-02 10:01:20'),
(2, 27, 'Assignment No 1', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 10.00, 10.00, 0, NULL, NULL, 3, '2026-10-03 09:11:22', '2026-10-03 11:50:45'),
(3, 28, 'Quiz 1', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 5.00, 5.00, 0, NULL, NULL, 2, '2026-10-03 12:18:23', '2026-10-03 12:18:34'),
(4, 29, 'MD', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 38.00, 25.00, 0, NULL, NULL, 2, '2026-10-03 12:19:15', '2026-10-03 12:19:27'),
(5, 30, 'FINAL', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 60.00, 50.00, 0, NULL, NULL, 2, '2026-10-03 12:19:53', '2026-10-03 12:20:02'),
(6, 36, 'Assignment 1', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 10.00, 5.00, 0, NULL, NULL, 2, '2026-10-03 13:32:30', '2026-10-03 13:32:38'),
(7, 36, 'Assignment 2', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 20.00, 5.00, 0, NULL, NULL, 2, '2026-10-03 13:33:30', '2026-10-03 13:33:38'),
(8, 37, 'Quiz 1', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 10.00, 5.00, 0, NULL, NULL, 3, '2026-10-03 13:34:25', '2026-10-03 13:39:28'),
(9, 37, 'Quiz 2', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 10.00, 5.00, 0, NULL, NULL, 2, '2026-10-03 13:35:00', '2026-10-03 13:35:07'),
(10, 38, 'MID', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 40.00, 20.00, 0, NULL, NULL, 2, '2026-10-03 13:35:49', '2026-10-03 13:35:53'),
(11, 39, 'FINAL', NULL, NULL, NULL, NULL, NULL, '2026-10-03', 60.00, 50.00, 0, NULL, NULL, 2, '2026-10-03 13:36:20', '2026-10-03 13:36:32'),
(12, 32, 'Assignment 1', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 20.00, 10.00, 0, NULL, NULL, 2, '2026-10-05 06:27:04', '2026-10-05 06:27:25'),
(13, 33, 'MID', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 38.00, 30.00, 0, NULL, NULL, 3, '2026-10-05 06:28:17', '2026-10-05 06:28:50'),
(14, 34, 'FINAL', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 65.00, 50.00, 0, NULL, NULL, 2, '2026-10-05 06:29:27', '2026-10-05 06:29:34'),
(15, 57, 'Assignment No 1', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 10.00, 10.00, 0, NULL, NULL, 2, '2026-10-05 12:31:33', '2026-10-05 12:31:42'),
(16, 58, 'MID', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 30.00, 30.00, 0, NULL, NULL, 2, '2026-10-05 12:32:45', '2026-10-05 12:32:57'),
(17, 59, 'FINAL', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 40.00, 50.00, 0, NULL, NULL, 2, '2026-10-05 12:33:19', '2026-10-05 12:33:30'),
(18, 61, 'Assignment No 1', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 10.00, 5.00, 0, NULL, NULL, 2, '2026-10-05 12:36:14', '2026-10-05 12:36:20'),
(19, 62, 'Quiz 1', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 10.00, 5.00, 0, NULL, NULL, 2, '2026-10-05 12:36:57', '2026-10-05 12:37:01'),
(20, 63, 'MID', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 40.00, 30.00, 0, NULL, NULL, 3, '2026-10-05 12:37:22', '2026-10-05 12:37:49'),
(21, 64, 'FINAL', NULL, NULL, NULL, NULL, NULL, '2026-10-05', 60.00, 50.00, 0, NULL, NULL, 2, '2026-10-05 12:38:05', '2026-10-05 12:38:16'),
(22, 67, 'Quiz 1', NULL, NULL, NULL, NULL, NULL, '2026-10-06', 10.00, 5.00, 1, '2026-10-06 19:00:00', '2026-10-06 08:44:53', 4, '2026-10-06 08:39:19', '2026-10-06 09:17:17'),
(23, 66, 'Assignment 1', NULL, 'assessment-questions/B8oOVEEB0ZxFKBQqMg43SI8xYyzO9ZJgoEv7l0So.png', 'ChatGPT Image Oct 1, 2026, 12_59_44 PM-2.png', 'image/png', 2580644, '2026-10-06', 20.00, 5.00, 1, '2026-10-06 19:23:00', '2026-10-06 09:20:24', 2, '2026-10-06 09:18:29', '2026-10-06 09:20:24'),
(24, 68, 'MID', NULL, 'assessment-questions/lcbpOA1JZyNh5VG4btnfPgeYbDOa9ZLDAvw2nKKe.png', 'green mocup (1).png', 'image/png', 2061250, '2026-10-06', 40.00, 25.00, 1, '2026-10-06 21:40:00', '2026-10-06 11:37:09', 3, '2026-10-06 11:36:33', '2026-10-06 11:37:09'),
(25, 66, 'Assignment 2', NULL, 'assessment-questions/gWkhYxg3mF1ajn71IFNyusr7AHKIfFsFfOOgGcoM.png', 'green mocup (1).png', 'image/png', 2061250, '2026-10-06', 10.00, 5.00, 1, '2026-10-06 21:42:00', '2026-10-07 11:25:27', 2, '2026-10-06 11:41:08', '2026-10-07 11:25:27'),
(26, 69, 'Final', NULL, 'assessment-questions/B6rmgKIY9YmmRYXlnDU52dKv6Jq5cx6AqY0wftOb.png', 'review img.png', 'image/png', 1752802, '2026-10-07', 30.00, 50.00, 1, '2026-10-07 17:00:00', '2026-10-07 11:58:34', 5, '2026-10-07 11:49:11', '2026-10-07 11:58:34'),
(27, 75, 'MID', NULL, 'assessment-questions/z5PsT2AGQwRGdZDSBA8JPqHhAWexDJscWzMrIwXF.pdf', 'UMS_Documentation.pdf', 'application/pdf', 241745, '2026-10-19', 27.00, 10.00, 1, '2026-10-19 18:37:00', '2026-10-19 13:35:20', 2, '2026-10-19 13:33:55', '2026-10-19 13:35:20'),
(28, 76, 'Final', NULL, NULL, NULL, NULL, NULL, '2026-10-19', 40.00, 60.00, 0, NULL, '2026-10-19 13:37:13', 2, '2026-10-19 13:36:37', '2026-10-19 13:37:13'),
(29, 75, 'MID 2', NULL, NULL, NULL, NULL, NULL, '2026-10-19', 20.00, 20.00, 0, NULL, '2026-10-19 13:40:09', 2, '2026-10-19 13:39:58', '2026-10-19 13:40:09'),
(30, 71, 'Assignment 1', NULL, 'assessment-questions/A64hTT25UFegD78Uj4SCLhcw8qGScBHX4WYlJqmD.pdf', 'UMS_Documentation.pdf', 'application/pdf', 241745, '2026-10-19', 10.00, 10.00, 0, NULL, '2026-10-19 13:52:54', 2, '2026-10-19 13:52:20', '2026-10-19 13:52:54'),
(31, 72, 'MID', NULL, 'assessment-questions/gK519UpWa0oy5zLlidL5pB0uMO1lNqJOHVPOoCr0.pdf', 'UMS_Documentation.pdf', 'application/pdf', 241745, '2026-10-19', 30.00, 30.00, 1, '2026-10-19 18:56:00', '2026-10-19 13:55:48', 2, '2026-10-19 13:53:51', '2026-10-19 13:55:48'),
(32, 73, 'Final', NULL, NULL, NULL, NULL, NULL, '2026-10-19', 40.00, 50.00, 0, NULL, '2026-10-19 14:04:20', 2, '2026-10-19 14:03:55', '2026-10-19 14:04:20');

-- --------------------------------------------------------

--
-- Table structure for table `assessment_audits`
--

CREATE TABLE `assessment_audits` (
  `id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `action` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `before` json DEFAULT NULL,
  `after` json NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessment_audits`
--

INSERT INTO `assessment_audits` (`id`, `course_offering_id`, `user_id`, `action`, `reason`, `before`, `after`, `created_at`) VALUES
(1, 1, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"60\", \"midterm\": \"20\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"5\", \"attendance\": \"10\"}', '2026-10-01 06:18:52'),
(2, 4, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"60\", \"midterm\": \"15\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"5\", \"attendance\": \"15\"}', '2026-10-01 17:44:44'),
(3, 7, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"60\", \"midterm\": \"20\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"5\", \"attendance\": \"10\"}', '2026-10-02 14:05:38'),
(4, 8, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"50\", \"midterm\": \"25\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"10\"}', '2026-10-02 14:09:32'),
(5, 8, 4, 'assessment_saved', NULL, NULL, '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2027-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:12:44.000000Z\", \"assessment_component_id\": 17}', '2026-10-02 14:12:44'),
(6, 8, 4, 'assessment_saved', NULL, '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2027-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:12:44.000000Z\", \"assessment_component_id\": 17}', '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2027-10-01T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 2, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:13:01.000000Z\", \"assessment_component_id\": 17}', '2026-10-02 14:13:01'),
(7, 8, 4, 'assessment_saved', NULL, '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2027-10-01T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 2, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:13:01.000000Z\", \"assessment_component_id\": 17}', '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2027-10-02T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 3, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:13:11.000000Z\", \"assessment_component_id\": 17}', '2026-10-02 14:13:11'),
(8, 8, 4, 'assessment_saved', NULL, '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2027-10-02T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 3, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:13:11.000000Z\", \"assessment_component_id\": 17}', '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2027-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 4, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:13:25.000000Z\", \"assessment_component_id\": 17}', '2026-10-02 14:13:25'),
(9, 8, 4, 'assessment_saved', NULL, '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2027-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 4, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:13:25.000000Z\", \"assessment_component_id\": 17}', '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2027-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 5, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:55:01.000000Z\", \"assessment_component_id\": 17}', '2026-10-02 14:55:01'),
(10, 8, 4, 'assessment_saved', NULL, '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2027-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 5, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T14:55:01.000000Z\", \"assessment_component_id\": 17}', '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2027-10-01T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 6, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T15:00:56.000000Z\", \"assessment_component_id\": 17}', '2026-10-02 15:00:56'),
(11, 8, 4, 'assessment_saved', NULL, '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2027-10-01T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 6, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T15:00:56.000000Z\", \"assessment_component_id\": 17}', '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2027-10-02T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 7, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T15:01:08.000000Z\", \"assessment_component_id\": 17}', '2026-10-02 15:01:08'),
(12, 8, 4, 'assessment_saved', NULL, '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2027-10-02T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 7, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T15:01:08.000000Z\", \"assessment_component_id\": 17}', '{\"id\": 1, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2027-10-01T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 8, \"created_at\": \"2026-10-02T14:12:44.000000Z\", \"updated_at\": \"2026-10-02T15:01:20.000000Z\", \"assessment_component_id\": 17}', '2026-10-02 15:01:20'),
(13, 9, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"50\", \"midterm\": \"20\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"15\"}', '2026-10-02 16:02:00'),
(14, 11, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"50\", \"midterm\": \"25\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"10\"}', '2026-10-03 14:10:39'),
(15, 11, 4, 'assessment_saved', NULL, NULL, '{\"id\": 2, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-03T14:11:22.000000Z\", \"updated_at\": \"2026-10-03T14:11:22.000000Z\", \"assessment_component_id\": 27}', '2026-10-03 14:11:22'),
(16, 11, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 1, \"obtained\": \"8.00\", \"created_at\": \"2026-10-03T16:17:59.000000Z\", \"updated_at\": \"2026-10-03T16:17:59.000000Z\", \"assessment_id\": 2, \"student_enrollment_course_id\": 30}], \"assessment_id\": 2}', '2026-10-03 16:18:00'),
(17, 11, 4, 'marks_saved', NULL, '[{\"id\": 1, \"obtained\": \"8.00\", \"created_at\": \"2026-10-03T16:17:59.000000Z\", \"updated_at\": \"2026-10-03T16:17:59.000000Z\", \"assessment_id\": 2, \"student_enrollment_course_id\": 30}]', '{\"marks\": [{\"id\": 1, \"obtained\": \"8.00\", \"created_at\": \"2026-10-03T16:17:59.000000Z\", \"updated_at\": \"2026-10-03T16:17:59.000000Z\", \"assessment_id\": 2, \"student_enrollment_course_id\": 30}], \"assessment_id\": 2}', '2026-10-03 16:50:45'),
(18, 11, 4, 'assessment_saved', NULL, NULL, '{\"id\": 3, \"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"5.00\", \"revision\": 1, \"created_at\": \"2026-10-03T17:18:23.000000Z\", \"updated_at\": \"2026-10-03T17:18:23.000000Z\", \"assessment_component_id\": 28}', '2026-10-03 17:18:23'),
(19, 11, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 2, \"obtained\": \"5.00\", \"created_at\": \"2026-10-03T17:18:34.000000Z\", \"updated_at\": \"2026-10-03T17:18:34.000000Z\", \"assessment_id\": 3, \"student_enrollment_course_id\": 30}], \"assessment_id\": 3}', '2026-10-03 17:18:34'),
(20, 11, 4, 'assessment_saved', NULL, NULL, '{\"id\": 4, \"title\": \"MD\", \"weight\": \"25.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"38.00\", \"revision\": 1, \"created_at\": \"2026-10-03T17:19:15.000000Z\", \"updated_at\": \"2026-10-03T17:19:15.000000Z\", \"assessment_component_id\": 29}', '2026-10-03 17:19:15'),
(21, 11, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 3, \"obtained\": \"31.00\", \"created_at\": \"2026-10-03T17:19:27.000000Z\", \"updated_at\": \"2026-10-03T17:19:27.000000Z\", \"assessment_id\": 4, \"student_enrollment_course_id\": 30}], \"assessment_id\": 4}', '2026-10-03 17:19:27'),
(22, 11, 4, 'assessment_saved', NULL, NULL, '{\"id\": 5, \"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"60.00\", \"revision\": 1, \"created_at\": \"2026-10-03T17:19:53.000000Z\", \"updated_at\": \"2026-10-03T17:19:53.000000Z\", \"assessment_component_id\": 30}', '2026-10-03 17:19:53'),
(23, 11, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 4, \"obtained\": \"48.00\", \"created_at\": \"2026-10-03T17:20:02.000000Z\", \"updated_at\": \"2026-10-03T17:20:02.000000Z\", \"assessment_id\": 5, \"student_enrollment_course_id\": 30}], \"assessment_id\": 5}', '2026-10-03 17:20:02'),
(24, 11, 4, 'submitted', NULL, NULL, '{\"submission_id\": 1}', '2026-10-03 18:17:49'),
(25, 11, 1, 'approved', 'Approved', NULL, '{\"submission_id\": 1}', '2026-10-03 18:21:50'),
(26, 12, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"0\", \"final\": \"50\", \"midterm\": \"30\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"10\"}', '2026-10-03 18:30:05'),
(27, 13, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"10\", \"final\": \"50\", \"midterm\": \"20\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"10\"}', '2026-10-03 18:30:52'),
(28, 13, 3, 'assessment_saved', NULL, NULL, '{\"id\": 6, \"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-03T18:32:30.000000Z\", \"updated_at\": \"2026-10-03T18:32:30.000000Z\", \"assessment_component_id\": 36}', '2026-10-03 18:32:30'),
(29, 13, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 5, \"obtained\": \"9.00\", \"created_at\": \"2026-10-03T18:32:38.000000Z\", \"updated_at\": \"2026-10-03T18:32:38.000000Z\", \"assessment_id\": 6, \"student_enrollment_course_id\": 32}], \"assessment_id\": 6}', '2026-10-03 18:32:38'),
(30, 13, 3, 'assessment_saved', NULL, NULL, '{\"id\": 7, \"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"20.00\", \"revision\": 1, \"created_at\": \"2026-10-03T18:33:30.000000Z\", \"updated_at\": \"2026-10-03T18:33:30.000000Z\", \"assessment_component_id\": 36}', '2026-10-03 18:33:30'),
(31, 13, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 6, \"obtained\": \"17.00\", \"created_at\": \"2026-10-03T18:33:38.000000Z\", \"updated_at\": \"2026-10-03T18:33:38.000000Z\", \"assessment_id\": 7, \"student_enrollment_course_id\": 32}], \"assessment_id\": 7}', '2026-10-03 18:33:38'),
(32, 13, 3, 'assessment_saved', NULL, NULL, '{\"id\": 8, \"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-03T18:34:25.000000Z\", \"updated_at\": \"2026-10-03T18:34:25.000000Z\", \"assessment_component_id\": 37}', '2026-10-03 18:34:25'),
(33, 13, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 7, \"obtained\": \"8.00\", \"created_at\": \"2026-10-03T18:34:29.000000Z\", \"updated_at\": \"2026-10-03T18:34:29.000000Z\", \"assessment_id\": 8, \"student_enrollment_course_id\": 32}], \"assessment_id\": 8}', '2026-10-03 18:34:29'),
(34, 13, 3, 'assessment_saved', NULL, NULL, '{\"id\": 9, \"title\": \"Quiz 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-03T18:35:00.000000Z\", \"updated_at\": \"2026-10-03T18:35:00.000000Z\", \"assessment_component_id\": 37}', '2026-10-03 18:35:00'),
(35, 13, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 8, \"obtained\": \"9.00\", \"created_at\": \"2026-10-03T18:35:07.000000Z\", \"updated_at\": \"2026-10-03T18:35:07.000000Z\", \"assessment_id\": 9, \"student_enrollment_course_id\": 32}], \"assessment_id\": 9}', '2026-10-03 18:35:07'),
(36, 13, 3, 'assessment_saved', NULL, NULL, '{\"id\": 10, \"title\": \"MID\", \"weight\": \"20.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"40.00\", \"revision\": 1, \"created_at\": \"2026-10-03T18:35:49.000000Z\", \"updated_at\": \"2026-10-03T18:35:49.000000Z\", \"assessment_component_id\": 38}', '2026-10-03 18:35:49'),
(37, 13, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 9, \"obtained\": \"40.00\", \"created_at\": \"2026-10-03T18:35:53.000000Z\", \"updated_at\": \"2026-10-03T18:35:53.000000Z\", \"assessment_id\": 10, \"student_enrollment_course_id\": 32}], \"assessment_id\": 10}', '2026-10-03 18:35:53'),
(38, 13, 3, 'assessment_saved', NULL, NULL, '{\"id\": 11, \"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03T00:00:00.000000Z\", \"maximum\": \"60.00\", \"revision\": 1, \"created_at\": \"2026-10-03T18:36:20.000000Z\", \"updated_at\": \"2026-10-03T18:36:20.000000Z\", \"assessment_component_id\": 39}', '2026-10-03 18:36:20'),
(39, 13, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 10, \"obtained\": \"54.00\", \"created_at\": \"2026-10-03T18:36:32.000000Z\", \"updated_at\": \"2026-10-03T18:36:32.000000Z\", \"assessment_id\": 11, \"student_enrollment_course_id\": 32}], \"assessment_id\": 11}', '2026-10-03 18:36:32'),
(40, 13, 3, 'submitted', NULL, NULL, '{\"submission_id\": 2}', '2026-10-03 18:36:52'),
(41, 13, 1, 'returned', 'Increase Quiz Marks', NULL, '{\"submission_id\": 2}', '2026-10-03 18:38:06'),
(42, 13, 3, 'marks_saved', 'Marks Increased As per Request!', '[{\"id\": 7, \"obtained\": \"8.00\", \"created_at\": \"2026-10-03T18:34:29.000000Z\", \"updated_at\": \"2026-10-03T18:34:29.000000Z\", \"assessment_id\": 8, \"student_enrollment_course_id\": 32}]', '{\"marks\": [{\"id\": 7, \"obtained\": \"8.50\", \"created_at\": \"2026-10-03T18:34:29.000000Z\", \"updated_at\": \"2026-10-03T18:39:28.000000Z\", \"assessment_id\": 8, \"student_enrollment_course_id\": 32}], \"assessment_id\": 8}', '2026-10-03 18:39:28'),
(43, 13, 3, 'submitted', NULL, NULL, '{\"submission_id\": 3}', '2026-10-03 18:39:37'),
(44, 13, 1, 'approved', 'Approved', NULL, '{\"submission_id\": 3}', '2026-10-03 18:40:10'),
(45, 12, 3, 'assessment_saved', NULL, NULL, '{\"id\": 12, \"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"20.00\", \"revision\": 1, \"created_at\": \"2026-10-05T11:27:04.000000Z\", \"updated_at\": \"2026-10-05T11:27:04.000000Z\", \"assessment_component_id\": 32}', '2026-10-05 11:27:04'),
(46, 12, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 11, \"obtained\": \"17.00\", \"created_at\": \"2026-10-05T11:27:25.000000Z\", \"updated_at\": \"2026-10-05T11:27:25.000000Z\", \"assessment_id\": 12, \"student_enrollment_course_id\": 31}], \"assessment_id\": 12}', '2026-10-05 11:27:25'),
(47, 12, 3, 'assessment_saved', NULL, NULL, '{\"id\": 13, \"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"38.00\", \"revision\": 1, \"created_at\": \"2026-10-05T11:28:17.000000Z\", \"updated_at\": \"2026-10-05T11:28:17.000000Z\", \"assessment_component_id\": 33}', '2026-10-05 11:28:17'),
(48, 12, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 12, \"obtained\": \"35.00\", \"created_at\": \"2026-10-05T11:28:46.000000Z\", \"updated_at\": \"2026-10-05T11:28:46.000000Z\", \"assessment_id\": 13, \"student_enrollment_course_id\": 31}], \"assessment_id\": 13}', '2026-10-05 11:28:46'),
(49, 12, 3, 'marks_saved', NULL, '[{\"id\": 12, \"obtained\": \"35.00\", \"created_at\": \"2026-10-05T11:28:46.000000Z\", \"updated_at\": \"2026-10-05T11:28:46.000000Z\", \"assessment_id\": 13, \"student_enrollment_course_id\": 31}]', '{\"marks\": [{\"id\": 12, \"obtained\": \"35.00\", \"created_at\": \"2026-10-05T11:28:46.000000Z\", \"updated_at\": \"2026-10-05T11:28:46.000000Z\", \"assessment_id\": 13, \"student_enrollment_course_id\": 31}], \"assessment_id\": 13}', '2026-10-05 11:28:50'),
(50, 12, 3, 'assessment_saved', NULL, NULL, '{\"id\": 14, \"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"65.00\", \"revision\": 1, \"created_at\": \"2026-10-05T11:29:27.000000Z\", \"updated_at\": \"2026-10-05T11:29:27.000000Z\", \"assessment_component_id\": 34}', '2026-10-05 11:29:27'),
(51, 12, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 13, \"obtained\": \"60.00\", \"created_at\": \"2026-10-05T11:29:34.000000Z\", \"updated_at\": \"2026-10-05T11:29:34.000000Z\", \"assessment_id\": 14, \"student_enrollment_course_id\": 31}], \"assessment_id\": 14}', '2026-10-05 11:29:35'),
(52, 12, 3, 'submitted', NULL, NULL, '{\"submission_id\": 4}', '2026-10-05 11:30:00'),
(53, 12, 1, 'approved', 'Approved', NULL, '{\"submission_id\": 4}', '2026-10-05 11:30:20'),
(54, 11, 1, 'offering_completed', 'All enrolled semester results are published.', '{\"status\": \"reviewed\"}', '{\"status\": \"completed\", \"semester_result_id\": 4}', '2026-10-05 11:34:11'),
(55, 12, 1, 'offering_completed', 'All enrolled semester results are published.', '{\"status\": \"reviewed\"}', '{\"status\": \"completed\", \"semester_result_id\": 4}', '2026-10-05 11:34:11'),
(56, 13, 1, 'offering_completed', 'All enrolled semester results are published.', '{\"status\": \"reviewed\"}', '{\"status\": \"completed\", \"semester_result_id\": 4}', '2026-10-05 11:34:11'),
(57, 17, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"0\", \"final\": \"60\", \"midterm\": \"30\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"0\", \"attendance\": \"10\"}', '2026-10-05 16:24:48'),
(58, 16, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"50\", \"midterm\": \"30\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"5\", \"attendance\": \"10\"}', '2026-10-05 16:25:40'),
(59, 23, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"0\", \"final\": \"60\", \"midterm\": \"30\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"0\", \"attendance\": \"10\"}', '2026-10-05 16:25:54'),
(60, 22, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"50\", \"midterm\": \"25\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"10\"}', '2026-10-05 16:26:25'),
(61, 24, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"0\", \"final\": \"50\", \"midterm\": \"30\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"10\"}', '2026-10-05 17:24:21'),
(62, 25, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"50\", \"midterm\": \"30\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"5\", \"attendance\": \"10\"}', '2026-10-05 17:24:52'),
(63, 24, 3, 'assessment_saved', NULL, NULL, '{\"id\": 15, \"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-05T17:31:33.000000Z\", \"updated_at\": \"2026-10-05T17:31:33.000000Z\", \"assessment_component_id\": 57}', '2026-10-05 17:31:33'),
(64, 24, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 14, \"obtained\": \"2.00\", \"created_at\": \"2026-10-05T17:31:42.000000Z\", \"updated_at\": \"2026-10-05T17:31:42.000000Z\", \"assessment_id\": 15, \"student_enrollment_course_id\": 34}], \"assessment_id\": 15}', '2026-10-05 17:31:42'),
(65, 24, 3, 'assessment_saved', NULL, NULL, '{\"id\": 16, \"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 1, \"created_at\": \"2026-10-05T17:32:45.000000Z\", \"updated_at\": \"2026-10-05T17:32:45.000000Z\", \"assessment_component_id\": 58}', '2026-10-05 17:32:45'),
(66, 24, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 15, \"obtained\": \"10.00\", \"created_at\": \"2026-10-05T17:32:57.000000Z\", \"updated_at\": \"2026-10-05T17:32:57.000000Z\", \"assessment_id\": 16, \"student_enrollment_course_id\": 34}], \"assessment_id\": 16}', '2026-10-05 17:32:57'),
(67, 24, 3, 'assessment_saved', NULL, NULL, '{\"id\": 17, \"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"40.00\", \"revision\": 1, \"created_at\": \"2026-10-05T17:33:19.000000Z\", \"updated_at\": \"2026-10-05T17:33:19.000000Z\", \"assessment_component_id\": 59}', '2026-10-05 17:33:19'),
(68, 24, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 16, \"obtained\": \"18.00\", \"created_at\": \"2026-10-05T17:33:30.000000Z\", \"updated_at\": \"2026-10-05T17:33:30.000000Z\", \"assessment_id\": 17, \"student_enrollment_course_id\": 34}], \"assessment_id\": 17}', '2026-10-05 17:33:30'),
(69, 24, 3, 'submitted', NULL, NULL, '{\"submission_id\": 5}', '2026-10-05 17:34:24'),
(70, 25, 4, 'assessment_saved', NULL, NULL, '{\"id\": 18, \"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-05T17:36:14.000000Z\", \"updated_at\": \"2026-10-05T17:36:14.000000Z\", \"assessment_component_id\": 61}', '2026-10-05 17:36:14'),
(71, 25, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 17, \"obtained\": \"8.00\", \"created_at\": \"2026-10-05T17:36:20.000000Z\", \"updated_at\": \"2026-10-05T17:36:20.000000Z\", \"assessment_id\": 18, \"student_enrollment_course_id\": 33}], \"assessment_id\": 18}', '2026-10-05 17:36:20'),
(72, 25, 4, 'assessment_saved', NULL, NULL, '{\"id\": 19, \"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-05T17:36:57.000000Z\", \"updated_at\": \"2026-10-05T17:36:57.000000Z\", \"assessment_component_id\": 62}', '2026-10-05 17:36:57'),
(73, 25, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 18, \"obtained\": \"9.00\", \"created_at\": \"2026-10-05T17:37:01.000000Z\", \"updated_at\": \"2026-10-05T17:37:01.000000Z\", \"assessment_id\": 19, \"student_enrollment_course_id\": 33}], \"assessment_id\": 19}', '2026-10-05 17:37:01'),
(74, 25, 4, 'assessment_saved', NULL, NULL, '{\"id\": 20, \"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"40.00\", \"revision\": 1, \"created_at\": \"2026-10-05T17:37:22.000000Z\", \"updated_at\": \"2026-10-05T17:37:22.000000Z\", \"assessment_component_id\": 63}', '2026-10-05 17:37:22'),
(75, 25, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 19, \"obtained\": \"38.00\", \"created_at\": \"2026-10-05T17:37:42.000000Z\", \"updated_at\": \"2026-10-05T17:37:42.000000Z\", \"assessment_id\": 20, \"student_enrollment_course_id\": 33}], \"assessment_id\": 20}', '2026-10-05 17:37:42'),
(76, 25, 4, 'marks_saved', NULL, '[{\"id\": 19, \"obtained\": \"38.00\", \"created_at\": \"2026-10-05T17:37:42.000000Z\", \"updated_at\": \"2026-10-05T17:37:42.000000Z\", \"assessment_id\": 20, \"student_enrollment_course_id\": 33}]', '{\"marks\": [{\"id\": 19, \"obtained\": \"38.00\", \"created_at\": \"2026-10-05T17:37:42.000000Z\", \"updated_at\": \"2026-10-05T17:37:42.000000Z\", \"assessment_id\": 20, \"student_enrollment_course_id\": 33}], \"assessment_id\": 20}', '2026-10-05 17:37:49'),
(77, 25, 4, 'assessment_saved', NULL, NULL, '{\"id\": 21, \"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05T00:00:00.000000Z\", \"maximum\": \"60.00\", \"revision\": 1, \"created_at\": \"2026-10-05T17:38:05.000000Z\", \"updated_at\": \"2026-10-05T17:38:05.000000Z\", \"assessment_component_id\": 64}', '2026-10-05 17:38:05'),
(78, 25, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 20, \"obtained\": \"60.00\", \"created_at\": \"2026-10-05T17:38:16.000000Z\", \"updated_at\": \"2026-10-05T17:38:16.000000Z\", \"assessment_id\": 21, \"student_enrollment_course_id\": 33}], \"assessment_id\": 21}', '2026-10-05 17:38:16'),
(79, 25, 4, 'submitted', NULL, NULL, '{\"submission_id\": 6}', '2026-10-05 17:38:56'),
(80, 25, 1, 'approved', 'Approved Pass', NULL, '{\"submission_id\": 6}', '2026-10-05 17:41:54'),
(81, 24, 1, 'approved', 'Approved Fail', NULL, '{\"submission_id\": 5}', '2026-10-05 17:42:28'),
(82, 24, 1, 'offering_completed', 'All enrolled semester results are published.', '{\"status\": \"reviewed\"}', '{\"status\": \"completed\", \"semester_result_id\": 5}', '2026-10-05 17:44:37'),
(83, 25, 1, 'offering_completed', 'All enrolled semester results are published.', '{\"status\": \"reviewed\"}', '{\"status\": \"completed\", \"semester_result_id\": 5}', '2026-10-05 17:44:37'),
(84, 28, 1, 'repeat_offering_carried_forward', 'Prepared automatically from the student\'s latest failed attempt.', NULL, '{\"teacher_ids\": [6], \"source_offering_id\": 24}', '2026-10-06 13:03:08'),
(85, 26, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"5\", \"final\": \"50\", \"midterm\": \"25\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"10\"}', '2026-10-06 13:37:48'),
(86, 26, 4, 'assessment_saved', NULL, NULL, '{\"id\": 22, \"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-06T13:39:19.000000Z\", \"updated_at\": \"2026-10-06T13:39:19.000000Z\", \"instructions\": null, \"submissions_due_at\": \"2026-10-06T19:00:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 67}', '2026-10-06 13:39:19'),
(87, 26, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 21, \"obtained\": \"9.00\", \"created_at\": \"2026-10-06T13:43:57.000000Z\", \"updated_at\": \"2026-10-06T13:43:57.000000Z\", \"assessment_id\": 22, \"student_enrollment_course_id\": 35}], \"assessment_id\": 22}', '2026-10-06 13:43:57'),
(88, 26, 4, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-06T13:44:53.000000Z\", \"assessment_id\": 22}', '2026-10-06 13:44:53'),
(89, 26, 4, 'marks_saved', 'Test kay liye', '[{\"id\": 21, \"obtained\": \"9.00\", \"created_at\": \"2026-10-06T13:43:57.000000Z\", \"updated_at\": \"2026-10-06T13:43:57.000000Z\", \"assessment_id\": 22, \"student_enrollment_course_id\": 35}]', '{\"marks\": [{\"id\": 21, \"obtained\": \"8.00\", \"created_at\": \"2026-10-06T13:43:57.000000Z\", \"updated_at\": \"2026-10-06T14:16:45.000000Z\", \"assessment_id\": 22, \"student_enrollment_course_id\": 35}], \"assessment_id\": 22}', '2026-10-06 14:16:45'),
(90, 26, 4, 'marks_saved', 'Test 2', '[{\"id\": 21, \"obtained\": \"8.00\", \"created_at\": \"2026-10-06T13:43:57.000000Z\", \"updated_at\": \"2026-10-06T14:16:45.000000Z\", \"assessment_id\": 22, \"student_enrollment_course_id\": 35}]', '{\"marks\": [{\"id\": 21, \"obtained\": \"9.00\", \"created_at\": \"2026-10-06T13:43:57.000000Z\", \"updated_at\": \"2026-10-06T14:17:17.000000Z\", \"assessment_id\": 22, \"student_enrollment_course_id\": 35}], \"assessment_id\": 22}', '2026-10-06 14:17:17'),
(91, 26, 4, 'assessment_saved', NULL, NULL, '{\"id\": 23, \"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06T00:00:00.000000Z\", \"maximum\": \"20.00\", \"revision\": 1, \"created_at\": \"2026-10-06T14:18:29.000000Z\", \"updated_at\": \"2026-10-06T14:18:29.000000Z\", \"instructions\": null, \"question_file_path\": \"assessment-questions/B8oOVEEB0ZxFKBQqMg43SI8xYyzO9ZJgoEv7l0So.png\", \"question_file_size\": 2580644, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-06T19:23:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 66, \"question_original_filename\": \"ChatGPT Image Oct 1, 2026, 12_59_44 PM-2.png\"}', '2026-10-06 14:18:29'),
(92, 26, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 22, \"obtained\": \"17.00\", \"created_at\": \"2026-10-06T14:20:06.000000Z\", \"updated_at\": \"2026-10-06T14:20:06.000000Z\", \"assessment_id\": 23, \"student_enrollment_course_id\": 35}], \"assessment_id\": 23}', '2026-10-06 14:20:06'),
(93, 26, 4, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-06T14:20:24.000000Z\", \"assessment_id\": 23}', '2026-10-06 14:20:24'),
(94, 26, 4, 'assessment_saved', NULL, NULL, '{\"id\": 24, \"title\": \"MID\", \"weight\": \"25.00\", \"held_on\": \"2026-10-06T00:00:00.000000Z\", \"maximum\": \"40.00\", \"revision\": 1, \"created_at\": \"2026-10-06T16:36:33.000000Z\", \"updated_at\": \"2026-10-06T16:36:33.000000Z\", \"instructions\": null, \"question_file_path\": \"assessment-questions/lcbpOA1JZyNh5VG4btnfPgeYbDOa9ZLDAvw2nKKe.png\", \"question_file_size\": 2061250, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-06T21:40:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 68, \"question_original_filename\": \"green mocup (1).png\"}', '2026-10-06 16:36:33'),
(95, 26, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 23, \"obtained\": \"38.00\", \"created_at\": \"2026-10-06T16:36:45.000000Z\", \"updated_at\": \"2026-10-06T16:36:45.000000Z\", \"assessment_id\": 24, \"student_enrollment_course_id\": 35}], \"assessment_id\": 24}', '2026-10-06 16:36:45'),
(96, 26, 4, 'marks_saved', NULL, '[{\"id\": 23, \"obtained\": \"38.00\", \"created_at\": \"2026-10-06T16:36:45.000000Z\", \"updated_at\": \"2026-10-06T16:36:45.000000Z\", \"assessment_id\": 24, \"student_enrollment_course_id\": 35}]', '{\"marks\": [{\"id\": 23, \"obtained\": \"38.00\", \"created_at\": \"2026-10-06T16:36:45.000000Z\", \"updated_at\": \"2026-10-06T16:36:45.000000Z\", \"assessment_id\": 24, \"student_enrollment_course_id\": 35}], \"assessment_id\": 24}', '2026-10-06 16:37:02'),
(97, 26, 4, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-06T16:37:09.000000Z\", \"assessment_id\": 24}', '2026-10-06 16:37:09'),
(98, 26, 4, 'assessment_saved', NULL, NULL, '{\"id\": 25, \"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06T00:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-06T16:41:08.000000Z\", \"updated_at\": \"2026-10-06T16:41:08.000000Z\", \"instructions\": null, \"question_file_path\": \"assessment-questions/gWkhYxg3mF1ajn71IFNyusr7AHKIfFsFfOOgGcoM.png\", \"question_file_size\": 2061250, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-06T21:42:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 66, \"question_original_filename\": \"green mocup (1).png\"}', '2026-10-06 16:41:08'),
(99, 26, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 24, \"obtained\": \"8.00\", \"created_at\": \"2026-10-07T11:24:54.000000Z\", \"updated_at\": \"2026-10-07T11:24:54.000000Z\", \"assessment_id\": 25, \"student_enrollment_course_id\": 35}], \"assessment_id\": 25}', '2026-10-07 11:24:54'),
(100, 26, 4, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-07T11:25:27.000000Z\", \"assessment_id\": 25}', '2026-10-07 11:25:27'),
(101, 26, 4, 'assessment_saved', NULL, NULL, '{\"id\": 26, \"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05T19:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 1, \"created_at\": \"2026-10-07T11:49:11.000000Z\", \"updated_at\": \"2026-10-07T11:49:11.000000Z\", \"instructions\": null, \"question_file_path\": \"assessment-questions/B6rmgKIY9YmmRYXlnDU52dKv6Jq5cx6AqY0wftOb.png\", \"question_file_size\": 1752802, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-06T11:51:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 69, \"question_original_filename\": \"review img.png\"}', '2026-10-07 11:49:11'),
(102, 26, 4, 'assessment_saved', NULL, '{\"id\": 26, \"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05T19:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 1, \"created_at\": \"2026-10-07T11:49:11.000000Z\", \"updated_at\": \"2026-10-07T11:49:11.000000Z\", \"instructions\": null, \"marks_released_at\": null, \"question_file_path\": \"assessment-questions/B6rmgKIY9YmmRYXlnDU52dKv6Jq5cx6AqY0wftOb.png\", \"question_file_size\": 1752802, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-06T11:51:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 69, \"question_original_filename\": \"review img.png\"}', '{\"id\": 26, \"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-06T19:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 2, \"created_at\": \"2026-10-07T11:49:11.000000Z\", \"updated_at\": \"2026-10-07T11:54:33.000000Z\", \"instructions\": null, \"marks_released_at\": null, \"question_file_path\": \"assessment-questions/B6rmgKIY9YmmRYXlnDU52dKv6Jq5cx6AqY0wftOb.png\", \"question_file_size\": 1752802, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-07T11:57:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 69, \"question_original_filename\": \"review img.png\"}', '2026-10-07 11:54:33'),
(103, 26, 4, 'assessment_saved', NULL, '{\"id\": 26, \"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-06T19:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 2, \"created_at\": \"2026-10-07T11:49:11.000000Z\", \"updated_at\": \"2026-10-07T11:54:33.000000Z\", \"instructions\": null, \"marks_released_at\": null, \"question_file_path\": \"assessment-questions/B6rmgKIY9YmmRYXlnDU52dKv6Jq5cx6AqY0wftOb.png\", \"question_file_size\": 1752802, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-07T11:57:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 69, \"question_original_filename\": \"review img.png\"}', '{\"id\": 26, \"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05T19:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 3, \"created_at\": \"2026-10-07T11:49:11.000000Z\", \"updated_at\": \"2026-10-07T11:55:16.000000Z\", \"instructions\": null, \"marks_released_at\": null, \"question_file_path\": \"assessment-questions/B6rmgKIY9YmmRYXlnDU52dKv6Jq5cx6AqY0wftOb.png\", \"question_file_size\": 1752802, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-06T11:57:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 69, \"question_original_filename\": \"review img.png\"}', '2026-10-07 11:55:16'),
(104, 26, 4, 'assessment_saved', NULL, '{\"id\": 26, \"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05T19:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 3, \"created_at\": \"2026-10-07T11:49:11.000000Z\", \"updated_at\": \"2026-10-07T11:55:16.000000Z\", \"instructions\": null, \"marks_released_at\": null, \"question_file_path\": \"assessment-questions/B6rmgKIY9YmmRYXlnDU52dKv6Jq5cx6AqY0wftOb.png\", \"question_file_size\": 1752802, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-06T11:57:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 69, \"question_original_filename\": \"review img.png\"}', '{\"id\": 26, \"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-06T19:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 4, \"created_at\": \"2026-10-07T11:49:11.000000Z\", \"updated_at\": \"2026-10-07T11:56:01.000000Z\", \"instructions\": null, \"marks_released_at\": null, \"question_file_path\": \"assessment-questions/B6rmgKIY9YmmRYXlnDU52dKv6Jq5cx6AqY0wftOb.png\", \"question_file_size\": 1752802, \"question_mime_type\": \"image/png\", \"submissions_due_at\": \"2026-10-07T12:00:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 69, \"question_original_filename\": \"review img.png\"}', '2026-10-07 11:56:01'),
(105, 26, 4, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 25, \"obtained\": \"28.00\", \"created_at\": \"2026-10-07T11:58:32.000000Z\", \"updated_at\": \"2026-10-07T11:58:32.000000Z\", \"assessment_id\": 26, \"student_enrollment_course_id\": 35}], \"assessment_id\": 26}', '2026-10-07 11:58:32'),
(106, 26, 4, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-07T11:58:34.000000Z\", \"assessment_id\": 26}', '2026-10-07 11:58:34'),
(107, 26, 4, 'submitted', NULL, NULL, '{\"submission_id\": 7}', '2026-10-08 11:32:17'),
(108, 26, 1, 'approved', 'Approved', NULL, '{\"submission_id\": 7}', '2026-10-08 12:44:00'),
(109, 28, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"0\", \"final\": \"50\", \"midterm\": \"30\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"10\", \"attendance\": \"10\"}', '2026-10-19 12:49:26'),
(110, 27, 1, 'scheme_approved', NULL, NULL, '{\"quiz\": \"0\", \"final\": \"60\", \"midterm\": \"30\", \"project\": \"0\", \"practical\": \"0\", \"assignment\": \"0\", \"attendance\": \"10\"}', '2026-10-19 13:15:54'),
(111, 27, 3, 'assessment_saved', NULL, NULL, '{\"id\": 27, \"title\": \"MID\", \"weight\": \"10.00\", \"held_on\": \"2026-10-18T19:00:00.000000Z\", \"maximum\": \"27.00\", \"revision\": 1, \"created_at\": \"2026-10-19T13:33:55.000000Z\", \"updated_at\": \"2026-10-19T13:33:55.000000Z\", \"instructions\": null, \"question_file_path\": \"assessment-questions/z5PsT2AGQwRGdZDSBA8JPqHhAWexDJscWzMrIwXF.pdf\", \"question_file_size\": 241745, \"question_mime_type\": \"application/pdf\", \"submissions_due_at\": \"2026-10-19T13:37:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 75, \"question_original_filename\": \"UMS_Documentation.pdf\"}', '2026-10-19 13:33:55'),
(112, 27, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 26, \"obtained\": \"26.00\", \"created_at\": \"2026-10-19T13:35:15.000000Z\", \"updated_at\": \"2026-10-19T13:35:15.000000Z\", \"assessment_id\": 27, \"student_enrollment_course_id\": 36}], \"assessment_id\": 27}', '2026-10-19 13:35:15'),
(113, 27, 3, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-19T13:35:20.000000Z\", \"assessment_id\": 27}', '2026-10-19 13:35:20'),
(114, 27, 3, 'assessment_saved', NULL, NULL, '{\"id\": 28, \"title\": \"Final\", \"weight\": \"60.00\", \"held_on\": \"2026-10-18T19:00:00.000000Z\", \"maximum\": \"40.00\", \"revision\": 1, \"created_at\": \"2026-10-19T13:36:37.000000Z\", \"updated_at\": \"2026-10-19T13:36:37.000000Z\", \"instructions\": null, \"submissions_due_at\": null, \"submission_required\": false, \"assessment_component_id\": 76}', '2026-10-19 13:36:37'),
(115, 27, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 27, \"obtained\": \"38.00\", \"created_at\": \"2026-10-19T13:37:00.000000Z\", \"updated_at\": \"2026-10-19T13:37:00.000000Z\", \"assessment_id\": 28, \"student_enrollment_course_id\": 36}], \"assessment_id\": 28}', '2026-10-19 13:37:00'),
(116, 27, 3, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-19T13:37:13.000000Z\", \"assessment_id\": 28}', '2026-10-19 13:37:13'),
(117, 27, 3, 'assessment_saved', NULL, NULL, '{\"id\": 29, \"title\": \"MID 2\", \"weight\": \"20.00\", \"held_on\": \"2026-10-18T19:00:00.000000Z\", \"maximum\": \"20.00\", \"revision\": 1, \"created_at\": \"2026-10-19T13:39:58.000000Z\", \"updated_at\": \"2026-10-19T13:39:58.000000Z\", \"instructions\": null, \"submissions_due_at\": null, \"submission_required\": false, \"assessment_component_id\": 75}', '2026-10-19 13:39:58'),
(118, 27, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 28, \"obtained\": \"19.00\", \"created_at\": \"2026-10-19T13:40:05.000000Z\", \"updated_at\": \"2026-10-19T13:40:05.000000Z\", \"assessment_id\": 29, \"student_enrollment_course_id\": 36}], \"assessment_id\": 29}', '2026-10-19 13:40:05'),
(119, 27, 3, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-19T13:40:09.000000Z\", \"assessment_id\": 29}', '2026-10-19 13:40:09'),
(120, 27, 3, 'submitted', NULL, NULL, '{\"submission_id\": 8}', '2026-10-19 13:40:18'),
(121, 27, 1, 'approved', 'Approved', NULL, '{\"submission_id\": 8}', '2026-10-19 13:40:39'),
(122, 28, 3, 'assessment_saved', NULL, NULL, '{\"id\": 30, \"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-18T19:00:00.000000Z\", \"maximum\": \"10.00\", \"revision\": 1, \"created_at\": \"2026-10-19T13:52:20.000000Z\", \"updated_at\": \"2026-10-19T13:52:20.000000Z\", \"instructions\": null, \"question_file_path\": \"assessment-questions/A64hTT25UFegD78Uj4SCLhcw8qGScBHX4WYlJqmD.pdf\", \"question_file_size\": 241745, \"question_mime_type\": \"application/pdf\", \"submissions_due_at\": null, \"submission_required\": false, \"assessment_component_id\": 71, \"question_original_filename\": \"UMS_Documentation.pdf\"}', '2026-10-19 13:52:20'),
(123, 28, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 29, \"obtained\": \"10.00\", \"created_at\": \"2026-10-19T13:52:50.000000Z\", \"updated_at\": \"2026-10-19T13:52:50.000000Z\", \"assessment_id\": 30, \"student_enrollment_course_id\": 37}], \"assessment_id\": 30}', '2026-10-19 13:52:50'),
(124, 28, 3, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-19T13:52:54.000000Z\", \"assessment_id\": 30}', '2026-10-19 13:52:54'),
(125, 28, 3, 'assessment_saved', NULL, NULL, '{\"id\": 31, \"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-18T19:00:00.000000Z\", \"maximum\": \"30.00\", \"revision\": 1, \"created_at\": \"2026-10-19T13:53:51.000000Z\", \"updated_at\": \"2026-10-19T13:53:51.000000Z\", \"instructions\": null, \"question_file_path\": \"assessment-questions/gK519UpWa0oy5zLlidL5pB0uMO1lNqJOHVPOoCr0.pdf\", \"question_file_size\": 241745, \"question_mime_type\": \"application/pdf\", \"submissions_due_at\": \"2026-10-19T13:56:00.000000Z\", \"submission_required\": true, \"assessment_component_id\": 72, \"question_original_filename\": \"UMS_Documentation.pdf\"}', '2026-10-19 13:53:51'),
(126, 28, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 30, \"obtained\": \"12.00\", \"created_at\": \"2026-10-19T13:55:44.000000Z\", \"updated_at\": \"2026-10-19T13:55:44.000000Z\", \"assessment_id\": 31, \"student_enrollment_course_id\": 37}], \"assessment_id\": 31}', '2026-10-19 13:55:44'),
(127, 28, 3, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-19T13:55:48.000000Z\", \"assessment_id\": 31}', '2026-10-19 13:55:48'),
(128, 28, 3, 'assessment_saved', NULL, NULL, '{\"id\": 32, \"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-18T19:00:00.000000Z\", \"maximum\": \"40.00\", \"revision\": 1, \"created_at\": \"2026-10-19T14:03:55.000000Z\", \"updated_at\": \"2026-10-19T14:03:55.000000Z\", \"instructions\": null, \"submissions_due_at\": null, \"submission_required\": false, \"assessment_component_id\": 73}', '2026-10-19 14:03:55'),
(129, 28, 3, 'marks_saved', NULL, '[]', '{\"marks\": [{\"id\": 31, \"obtained\": \"17.00\", \"created_at\": \"2026-10-19T14:04:17.000000Z\", \"updated_at\": \"2026-10-19T14:04:17.000000Z\", \"assessment_id\": 32, \"student_enrollment_course_id\": 37}], \"assessment_id\": 32}', '2026-10-19 14:04:17'),
(130, 28, 3, 'assessment_marks_released', NULL, NULL, '{\"released_at\": \"2026-10-19T14:04:20.000000Z\", \"assessment_id\": 32}', '2026-10-19 14:04:20'),
(131, 28, 3, 'submitted', NULL, NULL, '{\"submission_id\": 9}', '2026-10-19 14:06:35'),
(132, 28, 1, 'approved', 'Approved', NULL, '{\"submission_id\": 9}', '2026-10-19 14:07:16'),
(133, 26, 1, 'offering_completed', 'All enrolled semester results are published.', '{\"status\": \"reviewed\"}', '{\"status\": \"completed\", \"semester_result_id\": 6}', '2026-10-19 14:14:27'),
(134, 27, 1, 'offering_completed', 'All enrolled semester results are published.', '{\"status\": \"reviewed\"}', '{\"status\": \"completed\", \"semester_result_id\": 6}', '2026-10-19 14:14:27'),
(135, 28, 1, 'offering_completed', 'All enrolled semester results are published.', '{\"status\": \"reviewed\"}', '{\"status\": \"completed\", \"semester_result_id\": 6}', '2026-10-19 14:14:27');

-- --------------------------------------------------------

--
-- Table structure for table `assessment_components`
--

CREATE TABLE `assessment_components` (
  `id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `allocation` decimal(7,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessment_components`
--

INSERT INTO `assessment_components` (`id`, `course_offering_id`, `code`, `allocation`, `created_at`, `updated_at`) VALUES
(1, 1, 'attendance', 10.00, '2026-10-01 01:18:52', '2026-10-01 01:18:52'),
(2, 1, 'assignment', 5.00, '2026-10-01 01:18:52', '2026-10-01 01:18:52'),
(3, 1, 'quiz', 5.00, '2026-10-01 01:18:52', '2026-10-01 01:18:52'),
(4, 1, 'midterm', 20.00, '2026-10-01 01:18:52', '2026-10-01 01:18:52'),
(5, 1, 'final', 60.00, '2026-10-01 01:18:52', '2026-10-01 01:18:52'),
(6, 4, 'attendance', 15.00, '2026-10-01 12:44:44', '2026-10-01 12:44:44'),
(7, 4, 'assignment', 5.00, '2026-10-01 12:44:44', '2026-10-01 12:44:44'),
(8, 4, 'quiz', 5.00, '2026-10-01 12:44:44', '2026-10-01 12:44:44'),
(9, 4, 'midterm', 15.00, '2026-10-01 12:44:44', '2026-10-01 12:44:44'),
(10, 4, 'final', 60.00, '2026-10-01 12:44:44', '2026-10-01 12:44:44'),
(11, 7, 'attendance', 10.00, '2026-10-02 09:05:38', '2026-10-02 09:05:38'),
(12, 7, 'assignment', 5.00, '2026-10-02 09:05:38', '2026-10-02 09:05:38'),
(13, 7, 'quiz', 5.00, '2026-10-02 09:05:38', '2026-10-02 09:05:38'),
(14, 7, 'midterm', 20.00, '2026-10-02 09:05:38', '2026-10-02 09:05:38'),
(15, 7, 'final', 60.00, '2026-10-02 09:05:38', '2026-10-02 09:05:38'),
(16, 8, 'attendance', 10.00, '2026-10-02 09:09:32', '2026-10-02 09:09:32'),
(17, 8, 'assignment', 10.00, '2026-10-02 09:09:32', '2026-10-02 09:09:32'),
(18, 8, 'quiz', 5.00, '2026-10-02 09:09:32', '2026-10-02 09:09:32'),
(19, 8, 'midterm', 25.00, '2026-10-02 09:09:32', '2026-10-02 09:09:32'),
(20, 8, 'final', 50.00, '2026-10-02 09:09:32', '2026-10-02 09:09:32'),
(21, 9, 'attendance', 15.00, '2026-10-02 11:02:00', '2026-10-02 11:02:00'),
(22, 9, 'assignment', 10.00, '2026-10-02 11:02:00', '2026-10-02 11:02:00'),
(23, 9, 'quiz', 5.00, '2026-10-02 11:02:00', '2026-10-02 11:02:00'),
(24, 9, 'midterm', 20.00, '2026-10-02 11:02:00', '2026-10-02 11:02:00'),
(25, 9, 'final', 50.00, '2026-10-02 11:02:00', '2026-10-02 11:02:00'),
(26, 11, 'attendance', 10.00, '2026-10-03 09:10:38', '2026-10-03 09:10:38'),
(27, 11, 'assignment', 10.00, '2026-10-03 09:10:39', '2026-10-03 09:10:39'),
(28, 11, 'quiz', 5.00, '2026-10-03 09:10:39', '2026-10-03 09:10:39'),
(29, 11, 'midterm', 25.00, '2026-10-03 09:10:39', '2026-10-03 09:10:39'),
(30, 11, 'final', 50.00, '2026-10-03 09:10:39', '2026-10-03 09:10:39'),
(31, 12, 'attendance', 10.00, '2026-10-03 13:30:05', '2026-10-03 13:30:05'),
(32, 12, 'assignment', 10.00, '2026-10-03 13:30:05', '2026-10-03 13:30:05'),
(33, 12, 'midterm', 30.00, '2026-10-03 13:30:05', '2026-10-03 13:30:05'),
(34, 12, 'final', 50.00, '2026-10-03 13:30:05', '2026-10-03 13:30:05'),
(35, 13, 'attendance', 10.00, '2026-10-03 13:30:52', '2026-10-03 13:30:52'),
(36, 13, 'assignment', 10.00, '2026-10-03 13:30:52', '2026-10-03 13:30:52'),
(37, 13, 'quiz', 10.00, '2026-10-03 13:30:52', '2026-10-03 13:30:52'),
(38, 13, 'midterm', 20.00, '2026-10-03 13:30:52', '2026-10-03 13:30:52'),
(39, 13, 'final', 50.00, '2026-10-03 13:30:52', '2026-10-03 13:30:52'),
(40, 17, 'attendance', 10.00, '2026-10-05 11:24:48', '2026-10-05 11:24:48'),
(41, 17, 'midterm', 30.00, '2026-10-05 11:24:48', '2026-10-05 11:24:48'),
(42, 17, 'final', 60.00, '2026-10-05 11:24:48', '2026-10-05 11:24:48'),
(43, 16, 'attendance', 10.00, '2026-10-05 11:25:40', '2026-10-05 11:25:40'),
(44, 16, 'assignment', 5.00, '2026-10-05 11:25:40', '2026-10-05 11:25:40'),
(45, 16, 'quiz', 5.00, '2026-10-05 11:25:40', '2026-10-05 11:25:40'),
(46, 16, 'midterm', 30.00, '2026-10-05 11:25:40', '2026-10-05 11:25:40'),
(47, 16, 'final', 50.00, '2026-10-05 11:25:40', '2026-10-05 11:25:40'),
(48, 23, 'attendance', 10.00, '2026-10-05 11:25:54', '2026-10-05 11:25:54'),
(49, 23, 'midterm', 30.00, '2026-10-05 11:25:54', '2026-10-05 11:25:54'),
(50, 23, 'final', 60.00, '2026-10-05 11:25:54', '2026-10-05 11:25:54'),
(51, 22, 'attendance', 10.00, '2026-10-05 11:26:25', '2026-10-05 11:26:25'),
(52, 22, 'assignment', 10.00, '2026-10-05 11:26:25', '2026-10-05 11:26:25'),
(53, 22, 'quiz', 5.00, '2026-10-05 11:26:25', '2026-10-05 11:26:25'),
(54, 22, 'midterm', 25.00, '2026-10-05 11:26:25', '2026-10-05 11:26:25'),
(55, 22, 'final', 50.00, '2026-10-05 11:26:25', '2026-10-05 11:26:25'),
(56, 24, 'attendance', 10.00, '2026-10-05 12:24:21', '2026-10-05 12:24:21'),
(57, 24, 'assignment', 10.00, '2026-10-05 12:24:21', '2026-10-05 12:24:21'),
(58, 24, 'midterm', 30.00, '2026-10-05 12:24:21', '2026-10-05 12:24:21'),
(59, 24, 'final', 50.00, '2026-10-05 12:24:21', '2026-10-05 12:24:21'),
(60, 25, 'attendance', 10.00, '2026-10-05 12:24:52', '2026-10-05 12:24:52'),
(61, 25, 'assignment', 5.00, '2026-10-05 12:24:52', '2026-10-05 12:24:52'),
(62, 25, 'quiz', 5.00, '2026-10-05 12:24:52', '2026-10-05 12:24:52'),
(63, 25, 'midterm', 30.00, '2026-10-05 12:24:52', '2026-10-05 12:24:52'),
(64, 25, 'final', 50.00, '2026-10-05 12:24:52', '2026-10-05 12:24:52'),
(65, 26, 'attendance', 10.00, '2026-10-06 08:37:48', '2026-10-06 08:37:48'),
(66, 26, 'assignment', 10.00, '2026-10-06 08:37:48', '2026-10-06 08:37:48'),
(67, 26, 'quiz', 5.00, '2026-10-06 08:37:48', '2026-10-06 08:37:48'),
(68, 26, 'midterm', 25.00, '2026-10-06 08:37:48', '2026-10-06 08:37:48'),
(69, 26, 'final', 50.00, '2026-10-06 08:37:48', '2026-10-06 08:37:48'),
(70, 28, 'attendance', 10.00, '2026-10-19 12:49:26', '2026-10-19 12:49:26'),
(71, 28, 'assignment', 10.00, '2026-10-19 12:49:26', '2026-10-19 12:49:26'),
(72, 28, 'midterm', 30.00, '2026-10-19 12:49:26', '2026-10-19 12:49:26'),
(73, 28, 'final', 50.00, '2026-10-19 12:49:26', '2026-10-19 12:49:26'),
(74, 27, 'attendance', 10.00, '2026-10-19 13:15:54', '2026-10-19 13:15:54'),
(75, 27, 'midterm', 30.00, '2026-10-19 13:15:54', '2026-10-19 13:15:54'),
(76, 27, 'final', 60.00, '2026-10-19 13:15:54', '2026-10-19 13:15:54');

-- --------------------------------------------------------

--
-- Table structure for table `assessment_marks`
--

CREATE TABLE `assessment_marks` (
  `id` bigint UNSIGNED NOT NULL,
  `assessment_id` bigint UNSIGNED NOT NULL,
  `student_enrollment_course_id` bigint UNSIGNED NOT NULL,
  `obtained` decimal(7,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessment_marks`
--

INSERT INTO `assessment_marks` (`id`, `assessment_id`, `student_enrollment_course_id`, `obtained`, `created_at`, `updated_at`) VALUES
(1, 2, 30, 8.00, '2026-10-03 11:17:59', '2026-10-03 11:17:59'),
(2, 3, 30, 5.00, '2026-10-03 12:18:34', '2026-10-03 12:18:34'),
(3, 4, 30, 31.00, '2026-10-03 12:19:27', '2026-10-03 12:19:27'),
(4, 5, 30, 48.00, '2026-10-03 12:20:02', '2026-10-03 12:20:02'),
(5, 6, 32, 9.00, '2026-10-03 13:32:38', '2026-10-03 13:32:38'),
(6, 7, 32, 17.00, '2026-10-03 13:33:38', '2026-10-03 13:33:38'),
(7, 8, 32, 8.50, '2026-10-03 13:34:29', '2026-10-03 13:39:28'),
(8, 9, 32, 9.00, '2026-10-03 13:35:07', '2026-10-03 13:35:07'),
(9, 10, 32, 40.00, '2026-10-03 13:35:53', '2026-10-03 13:35:53'),
(10, 11, 32, 54.00, '2026-10-03 13:36:32', '2026-10-03 13:36:32'),
(11, 12, 31, 17.00, '2026-10-05 06:27:25', '2026-10-05 06:27:25'),
(12, 13, 31, 35.00, '2026-10-05 06:28:46', '2026-10-05 06:28:46'),
(13, 14, 31, 60.00, '2026-10-05 06:29:34', '2026-10-05 06:29:34'),
(14, 15, 34, 2.00, '2026-10-05 12:31:42', '2026-10-05 12:31:42'),
(15, 16, 34, 10.00, '2026-10-05 12:32:57', '2026-10-05 12:32:57'),
(16, 17, 34, 18.00, '2026-10-05 12:33:30', '2026-10-05 12:33:30'),
(17, 18, 33, 8.00, '2026-10-05 12:36:20', '2026-10-05 12:36:20'),
(18, 19, 33, 9.00, '2026-10-05 12:37:01', '2026-10-05 12:37:01'),
(19, 20, 33, 38.00, '2026-10-05 12:37:42', '2026-10-05 12:37:42'),
(20, 21, 33, 60.00, '2026-10-05 12:38:16', '2026-10-05 12:38:16'),
(21, 22, 35, 9.00, '2026-10-06 08:43:57', '2026-10-06 09:17:17'),
(22, 23, 35, 17.00, '2026-10-06 09:20:06', '2026-10-06 09:20:06'),
(23, 24, 35, 38.00, '2026-10-06 11:36:45', '2026-10-06 11:36:45'),
(24, 25, 35, 8.00, '2026-10-07 11:24:54', '2026-10-07 11:24:54'),
(25, 26, 35, 28.00, '2026-10-07 11:58:32', '2026-10-07 11:58:32'),
(26, 27, 36, 26.00, '2026-10-19 13:35:15', '2026-10-19 13:35:15'),
(27, 28, 36, 38.00, '2026-10-19 13:37:00', '2026-10-19 13:37:00'),
(28, 29, 36, 19.00, '2026-10-19 13:40:05', '2026-10-19 13:40:05'),
(29, 30, 37, 10.00, '2026-10-19 13:52:50', '2026-10-19 13:52:50'),
(30, 31, 37, 12.00, '2026-10-19 13:55:44', '2026-10-19 13:55:44'),
(31, 32, 37, 17.00, '2026-10-19 14:04:17', '2026-10-19 14:04:17');

-- --------------------------------------------------------

--
-- Table structure for table `assessment_submissions`
--

CREATE TABLE `assessment_submissions` (
  `id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `submitted_by` bigint UNSIGNED DEFAULT NULL,
  `reviewed_by` bigint UNSIGNED DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'submitted',
  `snapshot` json NOT NULL,
  `review_note` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assessment_submissions`
--

INSERT INTO `assessment_submissions` (`id`, `course_offering_id`, `submitted_by`, `reviewed_by`, `status`, `snapshot`, `review_note`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 11, 4, 1, 'approved', '{\"issues\": [], \"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"complete\": true, \"semester\": \"Semester 1\", \"students\": [{\"maximum\": 100, \"obtained\": 83.39, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 5, \"final\": 40, \"midterm\": 20.39, \"assignment\": 8, \"attendance\": 10}, \"percentage\": 83.39, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 2}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"48.00\", \"component\": \"final\", \"assessment_id\": 5}, {\"title\": \"MD\", \"weight\": \"25.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"38.00\", \"obtained\": \"31.00\", \"component\": \"midterm\", \"assessment_id\": 4}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"5.00\", \"obtained\": \"5.00\", \"component\": \"quiz\", \"assessment_id\": 3}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 30}], \"term_name\": \"Fall-2026\", \"section_id\": 10, \"course_code\": \"CS501\", \"course_name\": \"Management\", \"offering_id\": 11, \"department_id\": 9, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T14:10:39+00:00\"}', 'Approved', '2026-10-03 13:21:50', '2026-10-03 13:17:49', '2026-10-03 13:21:50'),
(2, 13, 3, 1, 'returned', '{\"issues\": [], \"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"20.00\"}, {\"code\": \"quiz\", \"allocation\": \"10.00\"}], \"complete\": true, \"semester\": \"Semester 1\", \"students\": [{\"maximum\": 100, \"obtained\": 89.75, \"attendance\": {\"marks\": 7.5, \"counts\": {\"absent\": 1, \"present\": 3}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 75, \"valid_sessions\": 4}, \"components\": {\"quiz\": 8.5, \"final\": 45, \"midterm\": 20, \"assignment\": 8.75, \"attendance\": 7.5}, \"percentage\": 89.75, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"assignment\", \"assessment_id\": 6}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 7}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"54.00\", \"component\": \"final\", \"assessment_id\": 11}, {\"title\": \"MID\", \"weight\": \"20.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"40.00\", \"obtained\": \"40.00\", \"component\": \"midterm\", \"assessment_id\": 10}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"quiz\", \"assessment_id\": 8}, {\"title\": \"Quiz 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 9}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 32}], \"term_name\": \"Fall-2026\", \"section_id\": 10, \"course_code\": \"DEMO-CS102\", \"course_name\": \"Demo Mathematics\", \"offering_id\": 13, \"department_id\": 9, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:52+00:00\"}', 'Increase Quiz Marks', '2026-10-03 13:38:06', '2026-10-03 13:36:52', '2026-10-03 13:38:06'),
(3, 13, 3, 1, 'approved', '{\"issues\": [], \"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"20.00\"}, {\"code\": \"quiz\", \"allocation\": \"10.00\"}], \"complete\": true, \"semester\": \"Semester 1\", \"students\": [{\"maximum\": 100, \"obtained\": 90, \"attendance\": {\"marks\": 7.5, \"counts\": {\"absent\": 1, \"present\": 3}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 75, \"valid_sessions\": 4}, \"components\": {\"quiz\": 8.75, \"final\": 45, \"midterm\": 20, \"assignment\": 8.75, \"attendance\": 7.5}, \"percentage\": 90, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"assignment\", \"assessment_id\": 6}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 7}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"54.00\", \"component\": \"final\", \"assessment_id\": 11}, {\"title\": \"MID\", \"weight\": \"20.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"40.00\", \"obtained\": \"40.00\", \"component\": \"midterm\", \"assessment_id\": 10}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.50\", \"component\": \"quiz\", \"assessment_id\": 8}, {\"title\": \"Quiz 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 9}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 32}], \"term_name\": \"Fall-2026\", \"section_id\": 10, \"course_code\": \"DEMO-CS102\", \"course_name\": \"Demo Mathematics\", \"offering_id\": 13, \"department_id\": 9, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:52+00:00\"}', 'Approved', '2026-10-03 13:40:10', '2026-10-03 13:39:37', '2026-10-03 13:40:10'),
(4, 12, 3, 1, 'approved', '{\"issues\": [], \"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"complete\": true, \"semester\": \"Semester 1\", \"students\": [{\"maximum\": 100, \"obtained\": 92.28, \"attendance\": {\"marks\": 10, \"counts\": {\"excused\": 1, \"present\": 2}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 2}, \"components\": {\"final\": 46.15, \"midterm\": 27.63, \"assignment\": 8.5, \"attendance\": 10}, \"percentage\": 92.28, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 12}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"65.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 14}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"38.00\", \"obtained\": \"35.00\", \"component\": \"midterm\", \"assessment_id\": 13}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 31}], \"term_name\": \"Fall-2026\", \"section_id\": 10, \"course_code\": \"DEMO-CS101\", \"course_name\": \"Demo Programming\", \"offering_id\": 12, \"department_id\": 9, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:05+00:00\"}', 'Approved', '2026-10-05 06:30:20', '2026-10-05 06:30:00', '2026-10-05 06:30:20'),
(5, 24, 3, 1, 'approved', '{\"issues\": [], \"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"complete\": true, \"semester\": \"Semester 2\", \"students\": [{\"maximum\": 100, \"obtained\": 44.5, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 22.5, \"midterm\": 10, \"assignment\": 2, \"attendance\": 10}, \"percentage\": 44.5, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"2.00\", \"component\": \"assignment\", \"assessment_id\": 15}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"18.00\", \"component\": \"final\", \"assessment_id\": 17}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"30.00\", \"obtained\": \"10.00\", \"component\": \"midterm\", \"assessment_id\": 16}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 34}], \"term_name\": \"Fall-2026-T-1\", \"section_id\": 10, \"course_code\": \"MTH101\", \"course_name\": \"Intro To Mathematics\", \"offering_id\": 24, \"department_id\": 9, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:21+00:00\"}', 'Approved Fail', '2026-10-05 12:42:28', '2026-10-05 12:34:24', '2026-10-05 12:42:28'),
(6, 25, 4, 1, 'approved', '{\"issues\": [], \"scheme\": [{\"code\": \"assignment\", \"allocation\": \"5.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"complete\": true, \"semester\": \"Semester 2\", \"students\": [{\"maximum\": 100, \"obtained\": 97, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 50, \"midterm\": 28.5, \"assignment\": 4, \"attendance\": 10}, \"percentage\": 97, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 18}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"60.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 21}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 20}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 19}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 33}], \"term_name\": \"Fall-2026-T-1\", \"section_id\": 10, \"course_code\": \"IT401\", \"course_name\": \"Computer Networks & Security\", \"offering_id\": 25, \"department_id\": 9, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:52+00:00\"}', 'Approved Pass', '2026-10-05 12:41:54', '2026-10-05 12:38:56', '2026-10-05 12:41:54'),
(7, 26, 4, 1, 'approved', '{\"issues\": [], \"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"complete\": true, \"semester\": \"Semester 3\", \"students\": [{\"maximum\": 100, \"obtained\": 93.17, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 46.67, \"midterm\": 23.75, \"assignment\": 8.25, \"attendance\": 10}, \"percentage\": 93.17, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 23}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 25}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-07\", \"maximum\": \"30.00\", \"obtained\": \"28.00\", \"component\": \"final\", \"assessment_id\": 26}, {\"title\": \"MID\", \"weight\": \"25.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 24}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 22}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 35}], \"term_name\": \"Fall-2026-T-3\", \"section_id\": 10, \"course_code\": \"BBA101\", \"course_name\": \"Principles of Management\", \"offering_id\": 26, \"department_id\": 9, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-06T13:37:48+05:00\"}', 'Approved', '2026-10-08 12:44:00', '2026-10-08 11:32:17', '2026-10-08 12:44:00'),
(8, 27, 3, 1, 'approved', '{\"issues\": [], \"scheme\": [{\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"60.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"complete\": true, \"semester\": \"Semester 3\", \"students\": [{\"maximum\": 100, \"obtained\": 95.63, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 57, \"midterm\": 28.63, \"attendance\": 10}, \"percentage\": 95.63, \"student_id\": 16, \"assessments\": [{\"title\": \"Final\", \"weight\": \"60.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"final\", \"assessment_id\": 28}, {\"title\": \"MID\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"27.00\", \"obtained\": \"26.00\", \"component\": \"midterm\", \"assessment_id\": 27}, {\"title\": \"MID 2\", \"weight\": \"20.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"20.00\", \"obtained\": \"19.00\", \"component\": \"midterm\", \"assessment_id\": 29}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 36}], \"term_name\": \"Fall-2026-T-3\", \"section_id\": 10, \"course_code\": \"DEMO-CS103\", \"course_name\": \"Practical Lab\", \"offering_id\": 27, \"department_id\": 9, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T18:15:54+05:00\"}', 'Approved', '2026-10-19 13:40:39', '2026-10-19 13:40:18', '2026-10-19 13:40:39'),
(9, 28, 3, 1, 'approved', '{\"issues\": [], \"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"complete\": true, \"semester\": \"Semester 2\", \"students\": [{\"maximum\": 100, \"obtained\": 43.25, \"attendance\": {\"marks\": 0, \"counts\": {\"absent\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 0, \"valid_sessions\": 1}, \"components\": {\"final\": 21.25, \"midterm\": 12, \"assignment\": 10, \"attendance\": 0}, \"percentage\": 43.25, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"10.00\", \"obtained\": \"10.00\", \"component\": \"assignment\", \"assessment_id\": 30}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"17.00\", \"component\": \"final\", \"assessment_id\": 32}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"30.00\", \"obtained\": \"12.00\", \"component\": \"midterm\", \"assessment_id\": 31}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 37}], \"term_name\": \"Fall-2026-T-3\", \"section_id\": 10, \"course_code\": \"MTH101\", \"course_name\": \"Intro To Mathematics\", \"offering_id\": 28, \"department_id\": 9, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T17:49:26+05:00\"}', 'Approved', '2026-10-19 14:07:16', '2026-10-19 14:06:35', '2026-10-19 14:07:16');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_audits`
--

CREATE TABLE `attendance_audits` (
  `id` bigint UNSIGNED NOT NULL,
  `attendance_session_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `action` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `before` json DEFAULT NULL,
  `after` json NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance_audits`
--

INSERT INTO `attendance_audits` (`id`, `attendance_session_id`, `user_id`, `action`, `reason`, `before`, `after`, `created_at`) VALUES
(1, 1, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 1, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 12}, {\"id\": 2, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 15}, {\"id\": 3, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 18}, {\"id\": 4, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 21}, {\"id\": 5, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 24}, {\"id\": 6, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 27}], \"revision\": null}', '2026-09-30 20:49:27'),
(2, 1, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 1, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 12}, {\"id\": 2, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 15}, {\"id\": 3, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 18}, {\"id\": 4, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 21}, {\"id\": 5, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 24}, {\"id\": 6, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 27}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 1, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 12}, {\"id\": 2, \"note\": null, \"status\": \"excused\", \"student_enrollment_course_id\": 15}, {\"id\": 3, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 18}, {\"id\": 4, \"note\": null, \"status\": \"late\", \"student_enrollment_course_id\": 21}, {\"id\": 5, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 24}, {\"id\": 6, \"note\": null, \"status\": \"absent\", \"student_enrollment_course_id\": 27}], \"revision\": 2}', '2026-09-30 20:50:06'),
(3, 2, 4, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 7, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 30}], \"revision\": null}', '2026-10-03 17:23:22'),
(4, 2, 4, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 7, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 30}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 7, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 30}], \"revision\": 2}', '2026-10-03 17:23:38'),
(5, 3, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 8, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 32}], \"revision\": null}', '2026-10-03 18:26:05'),
(6, 3, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 8, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 32}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 8, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 32}], \"revision\": 2}', '2026-10-03 18:26:17'),
(7, 4, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 9, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 32}], \"revision\": null}', '2026-10-03 18:26:28'),
(8, 4, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 9, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 32}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 9, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 32}], \"revision\": 2}', '2026-10-03 18:26:33'),
(9, 5, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 10, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 32}], \"revision\": null}', '2026-10-03 18:26:40'),
(10, 5, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 10, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 32}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 10, \"note\": null, \"status\": \"absent\", \"student_enrollment_course_id\": 32}], \"revision\": 2}', '2026-10-03 18:26:47'),
(11, 5, 3, 'saved', 'He is Ill', '{\"status\": \"completed\", \"records\": [{\"id\": 10, \"note\": null, \"status\": \"absent\", \"student_enrollment_course_id\": 32}], \"revision\": 2}', '{\"status\": \"completed\", \"records\": [{\"id\": 10, \"note\": null, \"status\": \"absent\", \"student_enrollment_course_id\": 32}], \"revision\": 3}', '2026-10-03 18:27:01'),
(12, 6, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 11, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 32}], \"revision\": null}', '2026-10-03 18:27:46'),
(13, 6, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 11, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 32}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 11, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 32}], \"revision\": 2}', '2026-10-03 18:27:51'),
(14, 7, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 12, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 31}], \"revision\": null}', '2026-10-03 18:42:08'),
(15, 7, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 12, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 31}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 12, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 31}], \"revision\": 2}', '2026-10-03 18:42:17'),
(16, 8, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 13, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 31}], \"revision\": null}', '2026-10-03 18:42:26'),
(17, 8, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 13, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 31}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 13, \"note\": null, \"status\": \"late\", \"student_enrollment_course_id\": 31}], \"revision\": 2}', '2026-10-03 18:42:29'),
(18, 9, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 14, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 31}], \"revision\": null}', '2026-10-03 18:42:39'),
(19, 9, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 14, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 31}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 14, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 31}], \"revision\": 2}', '2026-10-03 18:42:52'),
(20, 8, 3, 'saved', 'He Gives Excuses', '{\"status\": \"completed\", \"records\": [{\"id\": 13, \"note\": null, \"status\": \"late\", \"student_enrollment_course_id\": 31}], \"revision\": 2}', '{\"status\": \"completed\", \"records\": [{\"id\": 13, \"note\": null, \"status\": \"excused\", \"student_enrollment_course_id\": 31}], \"revision\": 3}', '2026-10-03 18:43:39'),
(21, 10, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 15, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 34}], \"revision\": null}', '2026-10-05 17:30:20'),
(22, 10, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 15, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 34}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 15, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 34}], \"revision\": 2}', '2026-10-05 17:30:25'),
(23, 11, 4, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 16, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 33}], \"revision\": null}', '2026-10-05 17:35:32'),
(24, 11, 4, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 16, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 33}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 16, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 33}], \"revision\": 2}', '2026-10-05 17:35:35'),
(25, 12, 4, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 17, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 35}], \"revision\": null}', '2026-10-06 13:35:36'),
(26, 12, 4, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 17, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 35}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 17, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 35}], \"revision\": 2}', '2026-10-06 13:35:42'),
(27, 13, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 18, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 36}], \"revision\": null}', '2026-10-19 13:38:27'),
(28, 13, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 18, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 36}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 18, \"note\": null, \"status\": \"present\", \"student_enrollment_course_id\": 36}], \"revision\": 2}', '2026-10-19 13:38:33'),
(29, 14, 3, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 19, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 37}], \"revision\": null}', '2026-10-19 14:05:03'),
(30, 14, 3, 'saved', NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 19, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 37}], \"revision\": 1}', '{\"status\": \"completed\", \"records\": [{\"id\": 19, \"note\": null, \"status\": \"absent\", \"student_enrollment_course_id\": 37}], \"revision\": 2}', '2026-10-19 14:05:07'),
(31, 15, 4, 'created', NULL, NULL, '{\"status\": \"draft\", \"records\": [{\"id\": 20, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 11}, {\"id\": 21, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 14}, {\"id\": 22, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 17}, {\"id\": 23, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 20}, {\"id\": 24, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 23}, {\"id\": 25, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 26}], \"revision\": null}', '2026-11-02 13:39:39'),
(32, 15, 4, 'cancelled', 'Awain hi Test', '{\"status\": \"draft\", \"records\": [{\"id\": 20, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 11}, {\"id\": 21, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 14}, {\"id\": 22, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 17}, {\"id\": 23, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 20}, {\"id\": 24, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 23}, {\"id\": 25, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 26}], \"revision\": 1}', '{\"status\": \"cancelled\", \"records\": [{\"id\": 20, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 11}, {\"id\": 21, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 14}, {\"id\": 22, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 17}, {\"id\": 23, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 20}, {\"id\": 24, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 23}, {\"id\": 25, \"note\": null, \"status\": null, \"student_enrollment_course_id\": 26}], \"revision\": 2}', '2026-11-02 13:40:00');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_records`
--

CREATE TABLE `attendance_records` (
  `id` bigint UNSIGNED NOT NULL,
  `attendance_session_id` bigint UNSIGNED NOT NULL,
  `student_enrollment_course_id` bigint UNSIGNED NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance_records`
--

INSERT INTO `attendance_records` (`id`, `attendance_session_id`, `student_enrollment_course_id`, `status`, `note`, `created_at`, `updated_at`) VALUES
(1, 1, 12, 'present', NULL, '2026-09-30 15:49:27', '2026-09-30 15:50:06'),
(2, 1, 15, 'excused', NULL, '2026-09-30 15:49:27', '2026-09-30 15:50:06'),
(3, 1, 18, 'present', NULL, '2026-09-30 15:49:27', '2026-09-30 15:50:06'),
(4, 1, 21, 'late', NULL, '2026-09-30 15:49:27', '2026-09-30 15:50:06'),
(5, 1, 24, 'present', NULL, '2026-09-30 15:49:27', '2026-09-30 15:50:06'),
(6, 1, 27, 'absent', NULL, '2026-09-30 15:49:27', '2026-09-30 15:50:06'),
(7, 2, 30, 'present', NULL, '2026-10-03 12:23:22', '2026-10-03 12:23:38'),
(8, 3, 32, 'present', NULL, '2026-10-03 13:26:05', '2026-10-03 13:26:17'),
(9, 4, 32, 'present', NULL, '2026-10-03 13:26:28', '2026-10-03 13:26:33'),
(10, 5, 32, 'absent', NULL, '2026-10-03 13:26:40', '2026-10-03 13:26:47'),
(11, 6, 32, 'present', NULL, '2026-10-03 13:27:46', '2026-10-03 13:27:51'),
(12, 7, 31, 'present', NULL, '2026-10-03 13:42:08', '2026-10-03 13:42:17'),
(13, 8, 31, 'excused', NULL, '2026-10-03 13:42:26', '2026-10-03 13:43:39'),
(14, 9, 31, 'present', NULL, '2026-10-03 13:42:39', '2026-10-03 13:42:52'),
(15, 10, 34, 'present', NULL, '2026-10-05 12:30:20', '2026-10-05 12:30:25'),
(16, 11, 33, 'present', NULL, '2026-10-05 12:35:32', '2026-10-05 12:35:35'),
(17, 12, 35, 'present', NULL, '2026-10-06 08:35:36', '2026-10-06 08:35:42'),
(18, 13, 36, 'present', NULL, '2026-10-19 13:38:27', '2026-10-19 13:38:33'),
(19, 14, 37, 'absent', NULL, '2026-10-19 14:05:03', '2026-10-19 14:05:07'),
(20, 15, 11, NULL, NULL, '2026-11-02 13:39:39', '2026-11-02 13:39:39'),
(21, 15, 14, NULL, NULL, '2026-11-02 13:39:39', '2026-11-02 13:39:39'),
(22, 15, 17, NULL, NULL, '2026-11-02 13:39:39', '2026-11-02 13:39:39'),
(23, 15, 20, NULL, NULL, '2026-11-02 13:39:39', '2026-11-02 13:39:39'),
(24, 15, 23, NULL, NULL, '2026-11-02 13:39:39', '2026-11-02 13:39:39'),
(25, 15, 26, NULL, NULL, '2026-11-02 13:39:39', '2026-11-02 13:39:39');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_sessions`
--

CREATE TABLE `attendance_sessions` (
  `id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `teacher_id` bigint UNSIGNED NOT NULL,
  `held_on` date NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slot` smallint UNSIGNED NOT NULL DEFAULT '1',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `revision` int UNSIGNED NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance_sessions`
--

INSERT INTO `attendance_sessions` (`id`, `course_offering_id`, `teacher_id`, `held_on`, `type`, `slot`, `status`, `revision`, `created_at`, `updated_at`) VALUES
(1, 3, 6, '2026-09-30', 'lecture', 1, 'completed', 2, '2026-09-30 15:49:27', '2026-09-30 15:50:06'),
(2, 11, 7, '2026-10-03', 'lecture', 1, 'completed', 2, '2026-10-03 12:23:22', '2026-10-03 12:23:38'),
(3, 13, 6, '2026-10-03', 'lecture', 1, 'completed', 2, '2026-10-03 13:26:05', '2026-10-03 13:26:17'),
(4, 13, 6, '2026-10-03', 'lab', 1, 'completed', 2, '2026-10-03 13:26:28', '2026-10-03 13:26:33'),
(5, 13, 6, '2026-10-03', 'tutorial', 1, 'completed', 3, '2026-10-03 13:26:40', '2026-10-03 13:27:01'),
(6, 13, 6, '2026-10-03', 'lecture', 2, 'completed', 2, '2026-10-03 13:27:46', '2026-10-03 13:27:51'),
(7, 12, 6, '2026-10-03', 'lecture', 1, 'completed', 2, '2026-10-03 13:42:08', '2026-10-03 13:42:17'),
(8, 12, 6, '2026-10-03', 'tutorial', 1, 'completed', 3, '2026-10-03 13:42:26', '2026-10-03 13:43:39'),
(9, 12, 6, '2026-10-03', 'lab', 1, 'completed', 2, '2026-10-03 13:42:39', '2026-10-03 13:42:52'),
(10, 24, 6, '2026-10-05', 'lecture', 1, 'completed', 2, '2026-10-05 12:30:20', '2026-10-05 12:30:25'),
(11, 25, 7, '2026-10-05', 'lecture', 1, 'completed', 2, '2026-10-05 12:35:32', '2026-10-05 12:35:35'),
(12, 26, 7, '2026-10-06', 'lecture', 1, 'completed', 2, '2026-10-06 08:35:36', '2026-10-06 08:35:42'),
(13, 27, 6, '2026-10-19', 'lecture', 1, 'completed', 2, '2026-10-19 13:38:27', '2026-10-19 13:38:33'),
(14, 28, 6, '2026-10-19', 'lecture', 1, 'completed', 2, '2026-10-19 14:05:03', '2026-10-19 14:05:07'),
(15, 2, 7, '2026-11-02', 'lecture', 1, 'cancelled', 2, '2026-11-02 13:39:39', '2026-11-02 13:40:00');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-1b6453892473a467d07372d45eb05abc2031647a', 'i:2;', 1794591133),
('laravel-cache-1b6453892473a467d07372d45eb05abc2031647a:timer', 'i:1794591133;', 1794591133),
('laravel-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', 1795627391),
('laravel-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1795627391;', 1795627391),
('laravel-cache-77de68daecd823babbb58edb1c8e14d7106e83bb', 'i:1;', 1792504943),
('laravel-cache-77de68daecd823babbb58edb1c8e14d7106e83bb:timer', 'i:1792504943;', 1792504943),
('laravel-cache-902ba3cda1883801594b6e1b452790cc53948fda', 'i:2;', 1792760421),
('laravel-cache-902ba3cda1883801594b6e1b452790cc53948fda:timer', 'i:1792760421;', 1792760421),
('laravel-cache-9e6a55b6b4563e652a23be9d623ca5055c356940', 'i:2;', 1795610599),
('laravel-cache-9e6a55b6b4563e652a23be9d623ca5055c356940:timer', 'i:1795610599;', 1795610599),
('laravel-cache-b1d5781111d84f7b3fe45a0852e59758cd7a87e5', 'i:1;', 1794330335),
('laravel-cache-b1d5781111d84f7b3fe45a0852e59758cd7a87e5:timer', 'i:1794330335;', 1794330335),
('laravel-cache-c1dfd96eea8cc2b62785275bca38ac261256e278', 'i:1;', 1794593220),
('laravel-cache-c1dfd96eea8cc2b62785275bca38ac261256e278:timer', 'i:1794593220;', 1794593220),
('laravel-cache-f1abd670358e036c31296e66b3b66c382ac00812', 'i:1;', 1795183591),
('laravel-cache-f1abd670358e036c31296e66b3b66c382ac00812:timer', 'i:1795183590;', 1795183591),
('laravel-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:52:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:14:\"dashboard.view\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;i:4;i:6;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:10:\"roles.view\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:12:\"roles.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:18:\"permissions.assign\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:17:\"users.assign-role\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:12:\"users.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:18:\"departments.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:15:\"sections.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:14:\"courses.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:17:\"curriculum.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:12:\"terms.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:15:\"students.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:15:\"teachers.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:13:\"events.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:16:\"enrollments.view\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:18:\"enrollments.create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:19:\"enrollments.promote\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:26:\"enrollments.manage-courses\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:23:\"offerings.view-assigned\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:4;i:2;i:6;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:26:\"attendance.manage-assigned\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:4;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:27:\"assessments.manage-assigned\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:4;i:2;i:6;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:21:\"marks.manage-assigned\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:4;i:2;i:6;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:16:\"results.view-all\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:14:\"results.create\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:12:\"results.edit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:14:\"results.submit\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:4;i:2;i:6;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:15:\"results.approve\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:15:\"results.publish\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:22:\"results.edit-published\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:24:\"student.profile.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:27:\"student.attendance.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:23:\"student.result.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:21:\"academic-history.view\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:10:\"audit.view\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:3;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:16:\"offerings.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:18:\"assessments.review\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:24:\"student.courses.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:28:\"student.assessments.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:22:\"notifications.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:2;i:1;i:3;i:2;i:4;i:3;i:5;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:12:\"reports.view\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:31:\"student.registration.manage-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:30:\"student.assessments.submit-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:25:\"student.leaves.manage-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:22:\"leaves.review-assigned\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:21:\"student.fees.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:23:\"student.fees.submit-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:2;i:1;i:5;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:11:\"fees.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:47;a:4:{s:1:\"a\";i:48;s:1:\"b\";s:11:\"fees.review\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:48;a:4:{s:1:\"a\";i:49;s:1:\"b\";s:27:\"student.admit-card.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:5;}}i:49;a:4:{s:1:\"a\";i:50;s:1:\"b\";s:16:\"timetable.manage\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:2;}}i:50;a:4:{s:1:\"a\";i:51;s:1:\"b\";s:19:\"lms.manage-assigned\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:2;i:1;i:4;i:2;i:6;}}i:51;a:4:{s:1:\"a\";i:52;s:1:\"b\";s:20:\"student.lms.view-own\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:5;}}}s:5:\"roles\";a:5:{i:0;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:14:\"Academic Admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:25:\"HOD / Program Coordinator\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:7:\"Teacher\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:7:\"Student\";s:1:\"c\";s:3:\"web\";}i:4;a:3:{s:1:\"a\";i:6;s:1:\"b\";s:17:\"Demo Teacher (9C)\";s:1:\"c\";s:3:\"web\";}}}', 1795696778);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `credit_hours` decimal(4,1) NOT NULL DEFAULT '3.0',
  `total_marks` int UNSIGNED NOT NULL DEFAULT '100',
  `attendance_marks` int UNSIGNED NOT NULL DEFAULT '10',
  `mid_marks` int UNSIGNED NOT NULL DEFAULT '30',
  `final_marks` int UNSIGNED NOT NULL DEFAULT '60',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `code`, `name`, `description`, `credit_hours`, `total_marks`, `attendance_marks`, `mid_marks`, `final_marks`, `is_active`, `created_at`, `updated_at`) VALUES
(2, 'CS101', 'Intro To Computing', 'Intro To Computing', 3.0, 100, 15, 25, 60, 1, '2026-09-11 06:19:09', '2026-09-29 09:08:51'),
(3, 'CS102', 'Intro To Computer', 'Intro To Computer', 3.0, 100, 10, 30, 60, 1, '2026-09-14 09:38:34', '2026-09-14 09:38:34'),
(4, 'CS501', 'Management', 'Intro To Management', 3.0, 100, 10, 30, 60, 1, '2026-09-14 09:38:53', '2026-09-14 09:38:53'),
(5, 'MTH101', 'Intro To Mathematics', 'Intro To Mathematics', 3.0, 100, 10, 30, 60, 1, '2026-09-23 08:02:35', '2026-09-23 08:02:35'),
(6, 'BIO101', 'Biology', 'Intro to Biology', 3.0, 100, 10, 30, 60, 1, '2026-09-26 08:53:33', '2026-09-26 08:53:33'),
(7, 'CS201', 'Data Structures & Algorithms', 'Arrays, Linked Lists, Trees, Graphs, and Sorting.', 3.0, 100, 10, 30, 60, 1, '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(8, 'SE301', 'Web Application Development', 'HTML, CSS, JS, PHP, Laravel and modern web tech.', 3.0, 100, 10, 30, 60, 1, '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(9, 'SE302', 'Software Architecture & Design', 'Design patterns, OOP concepts, UML.', 3.0, 100, 10, 30, 60, 1, '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(10, 'IT202', 'Database Management Systems', 'Relational databases, SQL, ER Diagrams, Normalization.', 3.0, 100, 10, 30, 60, 1, '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(11, 'IT401', 'Computer Networks & Security', 'TCP/IP Model, Routing protocols, Network Security.', 3.0, 100, 10, 30, 60, 1, '2026-09-26 12:13:24', '2026-09-26 12:13:24'),
(12, 'BBA101', 'Principles of Management', 'Fundamental concepts of business management.', 3.0, 100, 10, 30, 60, 1, '2026-09-26 12:13:24', '2026-09-26 12:13:24'),
(13, 'EE101', 'Linear Circuit Analysis', 'Basic laws of electric circuits, Ohm\'s law, Kirchhoff\'s laws.', 3.0, 100, 10, 30, 60, 1, '2026-09-26 12:13:24', '2026-09-26 12:13:24'),
(15, 'DEMO-CS101', 'Demo Programming', 'Local Phase 9C testing course.', 3.0, 100, 10, 30, 60, 1, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(16, 'DEMO-CS102', 'Demo Mathematics', 'Local Phase 9C testing course.', 3.0, 100, 10, 30, 60, 1, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(17, 'DEMO-CS103', 'Demo Computing Lab', 'Local Phase 9C testing course.', 3.0, 100, 10, 30, 60, 1, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(18, 'TEST-CS101', 'Intro To Computing Test', 'Intro To Computing Test', 3.0, 100, 10, 30, 60, 1, '2026-10-01 09:14:38', '2026-10-01 09:14:38'),
(25, 'CS301', 'Operating Systems', 'Operating Systems core course for Semester 5', 3.0, 100, 10, 30, 60, 1, '2026-11-10 14:18:30', '2026-11-10 14:18:30'),
(26, 'CS302', 'Software Engineering', 'Software Engineering core course for Semester 5', 3.0, 100, 10, 30, 60, 1, '2026-11-10 14:18:30', '2026-11-10 14:18:30'),
(27, 'CS303', 'Computer Networks', 'Computer Networks core course for Semester 5', 3.0, 100, 10, 30, 60, 1, '2026-11-10 14:18:30', '2026-11-10 14:18:30'),
(28, 'MT101', 'Calculus & Analytical Geometry', 'Differential and integral calculus with analytical geometry.', 3.0, 100, 10, 30, 60, 1, '2026-11-12 13:57:02', '2026-11-12 13:57:02');

-- --------------------------------------------------------

--
-- Table structure for table `course_announcements`
--

CREATE TABLE `course_announcements` (
  `id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_announcements`
--

INSERT INTO `course_announcements` (`id`, `course_offering_id`, `title`, `content`, `priority`, `created_by`, `created_at`, `updated_at`) VALUES
(3, 1, 'Welcome to Demo Programming!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(4, 1, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(5, 2, 'Welcome to Demo Mathematics!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(6, 2, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(7, 3, 'Welcome to Demo Computing Lab!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(8, 3, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(9, 4, 'Welcome to Intro To Computing!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(10, 4, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(11, 5, 'Welcome to Intro To Computing!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(12, 5, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(13, 6, 'Welcome to Intro To Computer!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(14, 6, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(15, 7, 'Welcome to Data Structures & Algorithms!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(16, 7, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(17, 8, 'Welcome to Principles of Management!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(18, 8, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(19, 9, 'Welcome to Intro To Computing!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(20, 9, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(21, 10, 'Welcome to Intro To Computer!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(22, 10, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(23, 11, 'Welcome to Management!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(24, 11, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(25, 12, 'Welcome to Demo Programming!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(26, 12, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(27, 13, 'Welcome to Demo Mathematics!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(28, 13, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(29, 14, 'Welcome to Intro To Mathematics!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(30, 14, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(31, 15, 'Welcome to Computer Networks & Security!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(32, 15, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(33, 16, 'Welcome to Intro To Mathematics!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(34, 16, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(35, 17, 'Welcome to Computer Networks & Security!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(36, 17, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(37, 22, 'Welcome to Principles of Management!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(38, 22, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(39, 23, 'Welcome to Practical Lab!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(40, 23, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(41, 24, 'Welcome to Intro To Mathematics!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(42, 24, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(43, 25, 'Welcome to Computer Networks & Security!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(44, 25, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(45, 26, 'Welcome to Principles of Management!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(46, 26, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(47, 27, 'Welcome to Practical Lab!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(48, 27, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(49, 28, 'Welcome to Intro To Mathematics!', 'Welcome all students! Please download the Week 1 and Week 2 materials from the LMS portal and check the timetable for lecture schedules.', 'normal', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(50, 28, '📢 Quiz 1 Announcement — Read Carefully', 'Quiz 1 has been scheduled and published. It is a 10-minute online timed MCQ quiz. Once started, the timer cannot be paused. Make sure to complete before the deadline.', 'urgent', 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07');

-- --------------------------------------------------------

--
-- Table structure for table `course_materials`
--

CREATE TABLE `course_materials` (
  `id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `week_number` smallint UNSIGNED DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_size` bigint UNSIGNED DEFAULT NULL,
  `external_url` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_materials`
--

INSERT INTO `course_materials` (`id`, `course_offering_id`, `title`, `week_number`, `description`, `file_path`, `file_name`, `file_type`, `file_size`, `external_url`, `is_published`, `created_by`, `created_at`, `updated_at`) VALUES
(4, 1, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(5, 1, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(6, 1, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(7, 2, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(8, 2, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(9, 2, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(10, 3, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(11, 3, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(12, 3, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(13, 4, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(14, 4, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(15, 4, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(16, 5, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(17, 5, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(18, 5, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(19, 6, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(20, 6, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(21, 6, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(22, 7, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(23, 7, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(24, 7, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(25, 8, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(26, 8, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(27, 8, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(28, 9, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(29, 9, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(30, 9, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(31, 10, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(32, 10, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(33, 10, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(34, 11, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(35, 11, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(36, 11, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(37, 12, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(38, 12, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(39, 12, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(40, 13, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(41, 13, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(42, 13, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(43, 14, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(44, 14, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(45, 14, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(46, 15, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(47, 15, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(48, 15, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(49, 16, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(50, 16, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(51, 16, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(52, 17, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(53, 17, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(54, 17, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(55, 22, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(56, 22, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(57, 22, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(58, 23, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(59, 23, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(60, 23, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(61, 24, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(62, 24, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(63, 24, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(64, 25, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(65, 25, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(66, 25, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(67, 26, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(68, 26, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(69, 26, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(70, 27, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(71, 27, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(72, 27, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(73, 28, 'Lecture 01 - Course Overview & Foundations', 1, 'Orientation lecture notes and basic introductory concepts.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_01_sample_slides.txt', 'document', 1024, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(74, 28, 'Lecture 02 - Core Principles & Methodology', 2, 'In-depth breakdown of standard algorithms and architectural patterns.', 'course_materials/lecture_01_sample_slides.txt', 'lecture_02_principles.txt', 'document', 2048, NULL, 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(75, 28, 'Official Reference Documentation', 3, 'Comprehensive external documentation and development guide.', NULL, NULL, 'external_link', NULL, 'https://laravel.com/docs', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07');

-- --------------------------------------------------------

--
-- Table structure for table `course_offerings`
--

CREATE TABLE `course_offerings` (
  `id` bigint UNSIGNED NOT NULL,
  `academic_term_id` bigint UNSIGNED NOT NULL,
  `curriculum_course_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `section_id` bigint UNSIGNED NOT NULL,
  `semester` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credit_hours` decimal(4,1) NOT NULL,
  `total_marks` int UNSIGNED NOT NULL,
  `attendance_marks` int UNSIGNED NOT NULL,
  `mid_marks` int UNSIGNED NOT NULL,
  `final_marks` int UNSIGNED NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'planned',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `attendance_policy` json DEFAULT NULL,
  `assessment_scheme_approved_at` timestamp NULL DEFAULT NULL,
  `assessment_scheme_approved_by` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_offerings`
--

INSERT INTO `course_offerings` (`id`, `academic_term_id`, `curriculum_course_id`, `course_id`, `department_id`, `program_id`, `section_id`, `semester`, `course_code`, `course_name`, `credit_hours`, `total_marks`, `attendance_marks`, `mid_marks`, `final_marks`, `status`, `created_at`, `updated_at`, `attendance_policy`, `assessment_scheme_approved_at`, `assessment_scheme_approved_by`) VALUES
(1, 1, 1, 15, 12, NULL, 16, 'Semester 1', 'DEMO-CS101', 'Demo Programming', 3.0, 100, 10, 30, 60, 'active', '2026-09-30 14:59:12', '2026-10-01 01:18:52', NULL, '2026-10-01 01:18:52', 1),
(2, 1, 2, 16, 12, NULL, 16, 'Semester 1', 'DEMO-CS102', 'Demo Mathematics', 3.0, 100, 10, 30, 60, 'active', '2026-09-30 14:59:12', '2026-11-02 13:39:39', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', NULL, NULL),
(3, 1, 3, 17, 12, NULL, 16, 'Semester 1', 'DEMO-CS103', 'Demo Computing Lab', 3.0, 100, 10, 30, 60, 'active', '2026-09-30 14:59:12', '2026-09-30 15:49:27', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', NULL, NULL),
(4, 2, 4, 2, 13, NULL, 17, 'Semester 1', 'CS101', 'Intro To Computing', 3.0, 100, 15, 25, 60, 'active', '2026-10-01 09:33:49', '2026-10-01 12:44:44', NULL, '2026-10-01 12:44:44', 1),
(5, 2, 9, 2, 5, 1, 1, 'Semester 1', 'CS101', 'Intro To Computing', 3.0, 100, 15, 25, 60, 'active', '2026-10-02 06:39:30', '2026-10-02 06:39:30', NULL, NULL, NULL),
(6, 2, 10, 3, 5, 1, 1, 'Semester 1', 'CS102', 'Intro To Computer', 3.0, 100, 10, 30, 60, 'active', '2026-10-02 06:39:30', '2026-10-02 06:39:30', NULL, NULL, NULL),
(7, 2, 11, 7, 5, 1, 1, 'Semester 1', 'CS201', 'Data Structures & Algorithms', 3.0, 100, 10, 30, 60, 'active', '2026-10-02 06:39:30', '2026-10-02 09:05:38', NULL, '2026-10-02 09:05:38', 1),
(8, 2, 12, 12, 5, 1, 1, 'Semester 1', 'BBA101', 'Principles of Management', 3.0, 100, 10, 30, 60, 'active', '2026-10-02 06:39:30', '2026-10-02 09:09:32', NULL, '2026-10-02 09:09:32', 1),
(9, 3, 16, 2, 9, 2, 10, 'Semester 1', 'CS101', 'Intro To Computing', 3.0, 100, 15, 25, 60, 'active', '2026-10-02 11:00:13', '2026-10-02 11:02:00', NULL, '2026-10-02 11:02:00', 1),
(10, 3, 17, 3, 9, 2, 10, 'Semester 1', 'CS102', 'Intro To Computer', 3.0, 100, 10, 30, 60, 'active', '2026-10-02 11:00:13', '2026-10-02 11:00:13', NULL, NULL, NULL),
(11, 3, 18, 4, 9, 2, 10, 'Semester 1', 'CS501', 'Management', 3.0, 100, 10, 30, 60, 'completed', '2026-10-02 11:00:13', '2026-10-05 06:34:11', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', '2026-10-03 09:10:39', 1),
(12, 3, 19, 15, 9, 2, 10, 'Semester 1', 'DEMO-CS101', 'Demo Programming', 3.0, 100, 10, 30, 60, 'completed', '2026-10-02 11:00:13', '2026-10-05 06:34:11', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', '2026-10-03 13:30:05', 1),
(13, 3, 20, 16, 9, 2, 10, 'Semester 1', 'DEMO-CS102', 'Demo Mathematics', 3.0, 100, 10, 30, 60, 'completed', '2026-10-02 11:00:13', '2026-10-05 06:34:11', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', '2026-10-03 13:30:52', 1),
(14, 1, 21, 5, 9, 2, 10, 'Semester 2', 'MTH101', 'Intro To Mathematics', 3.0, 100, 10, 30, 60, 'active', '2026-10-05 07:01:35', '2026-10-05 07:01:35', NULL, NULL, NULL),
(15, 1, 22, 11, 9, 2, 10, 'Semester 2', 'IT401', 'Computer Networks & Security', 3.0, 100, 10, 30, 60, 'active', '2026-10-05 07:01:35', '2026-10-05 07:01:35', NULL, NULL, NULL),
(16, 3, 21, 5, 9, 2, 10, 'Semester 2', 'MTH101', 'Intro To Mathematics', 3.0, 100, 10, 30, 60, 'active', '2026-10-05 07:39:13', '2026-10-05 11:25:40', NULL, '2026-10-05 11:25:40', 1),
(17, 3, 22, 11, 9, 2, 10, 'Semester 2', 'IT401', 'Computer Networks & Security', 3.0, 100, 10, 30, 60, 'active', '2026-10-05 07:39:13', '2026-10-05 11:24:48', NULL, '2026-10-05 11:24:48', 1),
(22, 3, 26, 12, 9, 2, 10, 'Semester 3', 'BBA101', 'Principles of Management', 3.0, 100, 10, 30, 60, 'active', '2026-10-05 11:20:52', '2026-10-05 11:26:25', NULL, '2026-10-05 11:26:25', 1),
(23, 3, 25, 17, 9, 2, 10, 'Semester 3', 'DEMO-CS103', 'Practical Lab', 3.0, 100, 10, 30, 60, 'active', '2026-10-05 11:20:52', '2026-10-05 11:25:54', NULL, '2026-10-05 11:25:54', 1),
(24, 4, 21, 5, 9, 2, 10, 'Semester 2', 'MTH101', 'Intro To Mathematics', 3.0, 100, 10, 30, 60, 'completed', '2026-10-05 12:23:31', '2026-10-05 12:44:37', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', '2026-10-05 12:24:21', 1),
(25, 4, 22, 11, 9, 2, 10, 'Semester 2', 'IT401', 'Computer Networks & Security', 3.0, 100, 10, 30, 60, 'completed', '2026-10-05 12:23:31', '2026-10-05 12:44:37', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', '2026-10-05 12:24:52', 1),
(26, 5, 26, 12, 9, 2, 10, 'Semester 3', 'BBA101', 'Principles of Management', 3.0, 100, 10, 30, 60, 'completed', '2026-10-06 07:36:57', '2026-10-19 14:14:27', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', '2026-10-06 08:37:48', 1),
(27, 5, 25, 17, 9, 2, 10, 'Semester 3', 'DEMO-CS103', 'Practical Lab', 3.0, 100, 10, 30, 60, 'completed', '2026-10-06 07:36:57', '2026-10-19 14:14:27', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', '2026-10-19 13:15:54', 1),
(28, 5, 21, 5, 9, 2, 10, 'Semester 2', 'MTH101', 'Intro To Mathematics', 3.0, 100, 10, 30, 60, 'completed', '2026-10-06 08:03:08', '2026-10-19 14:14:27', '{\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}', '2026-10-19 12:49:26', 1),
(35, 5, 33, 25, 5, 1, 1, 'Semester 5', 'CS301', 'Operating Systems', 3.0, 100, 10, 30, 60, 'active', '2026-11-10 14:18:30', '2026-11-10 14:18:30', NULL, NULL, NULL),
(36, 5, 34, 26, 5, 1, 1, 'Semester 5', 'CS302', 'Software Engineering', 3.0, 100, 10, 30, 60, 'active', '2026-11-10 14:18:30', '2026-11-10 14:18:30', NULL, NULL, NULL),
(37, 5, 35, 27, 5, 1, 1, 'Semester 5', 'CS303', 'Computer Networks', 3.0, 100, 10, 30, 60, 'active', '2026-11-10 14:18:30', '2026-11-10 14:18:30', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `course_offering_teacher`
--

CREATE TABLE `course_offering_teacher` (
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `teacher_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_offering_teacher`
--

INSERT INTO `course_offering_teacher` (`course_offering_id`, `teacher_id`, `created_at`, `updated_at`) VALUES
(1, 6, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(2, 7, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(3, 6, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(3, 7, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(4, 6, '2026-10-01 09:33:49', '2026-10-01 09:33:49'),
(5, 6, '2026-10-02 06:39:30', '2026-10-02 06:39:30'),
(6, 6, '2026-10-02 06:39:30', '2026-10-02 06:39:30'),
(7, 7, '2026-10-02 06:39:30', '2026-10-02 06:39:30'),
(8, 7, '2026-10-02 06:39:30', '2026-10-02 06:39:30'),
(9, 6, '2026-10-02 11:00:13', '2026-10-02 11:00:13'),
(10, 6, '2026-10-02 11:00:13', '2026-10-02 11:00:13'),
(11, 7, '2026-10-02 11:00:13', '2026-10-02 11:00:13'),
(12, 6, '2026-10-02 11:00:13', '2026-10-02 11:00:13'),
(13, 6, '2026-10-02 11:00:13', '2026-10-02 11:00:13'),
(14, 6, '2026-10-05 07:01:35', '2026-10-05 07:01:35'),
(15, 7, '2026-10-05 07:01:35', '2026-10-05 07:01:35'),
(16, 6, '2026-10-05 07:39:13', '2026-10-05 07:39:13'),
(17, 7, '2026-10-05 07:39:13', '2026-10-05 07:39:13'),
(22, 6, '2026-10-05 11:20:52', '2026-10-05 11:20:52'),
(23, 7, '2026-10-05 11:20:52', '2026-10-05 11:20:52'),
(24, 6, '2026-10-05 12:23:31', '2026-10-05 12:23:31'),
(25, 7, '2026-10-05 12:23:31', '2026-10-05 12:23:31'),
(26, 7, '2026-10-06 07:36:57', '2026-10-06 07:36:57'),
(27, 6, '2026-10-06 07:36:57', '2026-10-06 07:36:57'),
(28, 6, '2026-10-06 08:03:08', '2026-10-06 08:03:08'),
(35, 3, '2026-11-10 14:18:30', '2026-11-10 14:18:30'),
(36, 3, '2026-11-10 14:18:30', '2026-11-10 14:18:30'),
(37, 3, '2026-11-10 14:18:30', '2026-11-10 14:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `curriculum_courses`
--

CREATE TABLE `curriculum_courses` (
  `id` bigint UNSIGNED NOT NULL,
  `semester_curriculum_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'required',
  `course_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credit_hours` decimal(4,1) NOT NULL,
  `total_marks` int UNSIGNED NOT NULL,
  `attendance_marks` int UNSIGNED NOT NULL,
  `mid_marks` int UNSIGNED NOT NULL,
  `final_marks` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `curriculum_courses`
--

INSERT INTO `curriculum_courses` (`id`, `semester_curriculum_id`, `course_id`, `type`, `course_code`, `course_name`, `credit_hours`, `total_marks`, `attendance_marks`, `mid_marks`, `final_marks`, `created_at`, `updated_at`) VALUES
(1, 1, 15, 'required', 'DEMO-CS101', 'Demo Programming', 3.0, 100, 10, 30, 60, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(2, 1, 16, 'required', 'DEMO-CS102', 'Demo Mathematics', 3.0, 100, 10, 30, 60, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(3, 1, 17, 'required', 'DEMO-CS103', 'Demo Computing Lab', 3.0, 100, 10, 30, 60, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(4, 2, 2, 'elective', 'CS101', 'Intro To Computing', 3.0, 100, 15, 25, 60, '2026-10-01 09:27:45', '2026-10-01 09:27:45'),
(5, 2, 3, 'elective', 'CS102', 'Intro To Computer', 3.0, 100, 10, 30, 60, '2026-10-01 09:27:45', '2026-10-01 09:27:45'),
(6, 2, 6, 'required', 'BIO101', 'Biology', 3.0, 100, 10, 30, 60, '2026-10-01 09:27:45', '2026-10-01 09:27:45'),
(7, 2, 7, 'required', 'CS201', 'Data Structures & Algorithms', 3.0, 100, 10, 30, 60, '2026-10-01 09:27:45', '2026-10-01 09:27:45'),
(8, 2, 12, 'required', 'BBA101', 'Principles of Management', 3.0, 100, 10, 30, 60, '2026-10-01 09:27:45', '2026-10-01 09:27:45'),
(9, 3, 2, 'elective', 'CS101', 'Intro To Computing', 3.0, 100, 15, 25, 60, '2026-10-01 15:57:59', '2026-10-01 15:57:59'),
(10, 3, 3, 'elective', 'CS102', 'Intro To Computer', 3.0, 100, 10, 30, 60, '2026-10-01 15:57:59', '2026-10-01 15:57:59'),
(11, 3, 7, 'required', 'CS201', 'Data Structures & Algorithms', 3.0, 100, 10, 30, 60, '2026-10-01 15:57:59', '2026-10-01 15:57:59'),
(12, 3, 12, 'required', 'BBA101', 'Principles of Management', 3.0, 100, 10, 30, 60, '2026-10-01 15:57:59', '2026-10-01 15:57:59'),
(13, 4, 4, 'required', 'CS501', 'Management', 3.0, 100, 10, 30, 60, '2026-10-02 06:11:51', '2026-10-02 06:11:51'),
(14, 4, 15, 'required', 'DEMO-CS101', 'Demo Programming', 3.0, 100, 10, 30, 60, '2026-10-02 06:11:51', '2026-10-02 06:11:51'),
(15, 4, 16, 'required', 'DEMO-CS102', 'Demo Mathematics', 3.0, 100, 10, 30, 60, '2026-10-02 06:11:51', '2026-10-02 06:11:51'),
(16, 5, 2, 'elective', 'CS101', 'Intro To Computing', 3.0, 100, 15, 25, 60, '2026-10-02 10:57:04', '2026-10-02 10:57:04'),
(17, 5, 3, 'elective', 'CS102', 'Intro To Computer', 3.0, 100, 10, 30, 60, '2026-10-02 10:57:04', '2026-10-02 10:57:04'),
(18, 5, 4, 'required', 'CS501', 'Management', 3.0, 100, 10, 30, 60, '2026-10-02 10:57:04', '2026-10-02 10:57:04'),
(19, 5, 15, 'required', 'DEMO-CS101', 'Demo Programming', 3.0, 100, 10, 30, 60, '2026-10-02 10:57:04', '2026-10-02 10:57:04'),
(20, 5, 16, 'required', 'DEMO-CS102', 'Demo Mathematics', 3.0, 100, 10, 30, 60, '2026-10-02 10:57:04', '2026-10-02 10:57:04'),
(21, 6, 5, 'required', 'MTH101', 'Intro To Mathematics', 3.0, 100, 10, 30, 60, '2026-10-05 06:55:43', '2026-10-05 06:55:43'),
(22, 6, 11, 'required', 'IT401', 'Computer Networks & Security', 3.0, 100, 10, 30, 60, '2026-10-05 06:55:43', '2026-10-05 06:55:43'),
(23, 7, 7, 'required', 'CS201', 'Data Structures & Algorithms', 3.0, 100, 10, 30, 60, '2026-10-05 06:56:51', '2026-10-05 06:56:51'),
(24, 7, 12, 'required', 'BBA101', 'Principles of Management', 3.0, 100, 10, 30, 60, '2026-10-05 06:56:51', '2026-10-05 06:56:51'),
(25, 8, 17, 'required', 'DEMO-CS103', 'Practical Lab', 3.0, 100, 10, 30, 60, '2026-10-05 06:59:10', '2026-10-05 06:59:10'),
(26, 8, 12, 'required', 'BBA101', 'Principles of Management', 3.0, 100, 10, 30, 60, '2026-10-05 06:59:10', '2026-10-05 06:59:10'),
(33, 11, 25, 'required', 'CS301', 'Operating Systems', 3.0, 100, 10, 30, 60, '2026-11-10 14:18:30', '2026-11-10 14:18:30'),
(34, 11, 26, 'required', 'CS302', 'Software Engineering', 3.0, 100, 10, 30, 60, '2026-11-10 14:18:30', '2026-11-10 14:18:30'),
(35, 11, 27, 'required', 'CS303', 'Computer Networks', 3.0, 100, 10, 30, 60, '2026-11-10 14:18:30', '2026-11-10 14:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Finance and Accounts', NULL, '2026-09-17 06:49:23'),
(2, 'Administration', NULL, '2026-09-17 06:48:40'),
(3, 'Mathematics', '2026-09-17 06:46:42', '2026-09-17 06:46:42'),
(4, 'Academic', '2026-09-17 06:48:21', '2026-09-17 06:48:21'),
(5, 'Computer Section (IT)', '2026-09-17 06:49:50', '2026-09-17 06:49:50'),
(6, 'Biochemistry & Biotechnology', '2026-09-17 06:54:28', '2026-09-17 06:54:28'),
(7, 'Computer Science', '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(8, 'Software Engineering', '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(9, 'Information Technology', '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(10, 'Business Administration', '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(11, 'Electrical Engineering', '2026-09-26 12:13:23', '2026-09-26 12:13:23'),
(12, 'DEMO - Computing (9C)', '2026-09-30 14:59:11', '2026-09-30 14:59:11'),
(13, 'Computer Section Test', '2026-10-01 09:11:56', '2026-10-01 09:11:56');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint UNSIGNED NOT NULL,
  `event_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `day` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `event_name`, `start_time`, `end_time`, `day`, `date`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Students Intro', '12:30:00', '12:35:00', 'Friday', '2026-09-11', 'Student Intro With Teachers', '2026-09-11 02:30:25', '2026-09-11 02:30:25');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fee_payments`
--

CREATE TABLE `fee_payments` (
  `id` bigint UNSIGNED NOT NULL,
  `student_fee_invoice_id` bigint UNSIGNED NOT NULL,
  `submitted_by` bigint UNSIGNED NOT NULL,
  `reviewed_by` bigint UNSIGNED DEFAULT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `paid_at` date NOT NULL,
  `proof_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'submitted',
  `review_note` text COLLATE utf8mb4_unicode_ci,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fee_payments`
--

INSERT INTO `fee_payments` (`id`, `student_fee_invoice_id`, `submitted_by`, `reviewed_by`, `payment_method`, `reference_number`, `amount`, `paid_at`, `proof_path`, `status`, `review_note`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 1, 6, 1, 'bank_transfer', NULL, 29000.00, '2026-10-22', 'fee-proofs/89WfXQfgT0mrJZILDq3UA1r5WH6R7kHqd5VKFhaB.png', 'approved', 'Approved', '2026-10-22 13:51:49', '2026-10-22 13:50:55', '2026-10-22 13:51:49');

-- --------------------------------------------------------

--
-- Table structure for table `fee_structures`
--

CREATE TABLE `fee_structures` (
  `id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED NOT NULL,
  `academic_term_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `admission_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `registration_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `security_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `processing_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `enrollment_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `tuition_per_credit_hour` decimal(12,2) NOT NULL DEFAULT '0.00',
  `exam_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `convocation_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `late_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `due_days` smallint UNSIGNED NOT NULL DEFAULT '14',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fee_structures`
--

INSERT INTO `fee_structures` (`id`, `program_id`, `academic_term_id`, `name`, `admission_fee`, `registration_fee`, `security_fee`, `processing_fee`, `enrollment_fee`, `tuition_per_credit_hour`, `exam_fee`, `convocation_fee`, `late_fee`, `due_days`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 2, 5, 'BSIT-T-3', 0.00, 0.00, 0.00, 0.00, 0.00, 3000.00, 2000.00, 0.00, 4000.00, 10, 1, '2026-10-22 13:42:52', '2026-10-22 13:44:39'),
(2, 1, 5, 'BSCS Standard Academic Fee Structure', 5000.00, 2000.00, 3000.00, 1000.00, 2000.00, 2500.00, 1500.00, 0.00, 500.00, 14, 1, '2026-11-12 13:57:02', '2026-11-12 13:57:02');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(2, 'default', '{\"uuid\":\"4f757f2e-38c5-49a8-a490-848a73e2cb0e\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:17:\\\"New leave request\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:67:\\\"Dawood requested Medical (19 Oct – 19 Oct 2026) leave for MTH101.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:39:\\\"http:\\/\\/localhost:8001\\/teaching\\/leaves\\/1\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:13:\\\"leave-request\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:16:\\\"leave_request_id\\\";i:1;s:18:\\\"course_offering_id\\\";i:28;}s:2:\\\"id\\\";s:36:\\\"56f2f1b8-09da-4081-8bda-b7dab78fa494\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:17:\\\"New leave request\\\";s:7:\\\"message\\\";s:67:\\\"Dawood requested Medical (19 Oct – 19 Oct 2026) leave for MTH101.\\\";s:3:\\\"url\\\";s:39:\\\"http:\\/\\/localhost:8001\\/teaching\\/leaves\\/1\\\";s:8:\\\"category\\\";s:13:\\\"leave-request\\\";s:7:\\\"context\\\";a:2:{s:16:\\\"leave_request_id\\\";i:1;s:18:\\\"course_offering_id\\\";i:28;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/56f2f1b8-09da-4081-8bda-b7dab78fa494\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792413680,\"delay\":null}', 0, NULL, 1792413680, 1792413680),
(3, 'default', '{\"uuid\":\"3abb582f-8a59-4b4b-8d45-2b9986edf7b8\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:22:\\\"Leave request approved\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:76:\\\"Your Medical (19 Oct – 19 Oct 2026) leave request for MTH101 was approved.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:43:\\\"http:\\/\\/localhost:8001\\/student-portal\\/leaves\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:13:\\\"leave-request\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:16:\\\"leave_request_id\\\";i:1;s:6:\\\"status\\\";s:8:\\\"approved\\\";}s:2:\\\"id\\\";s:36:\\\"410dd69b-f687-4dec-a4ce-0b6b18293024\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:22:\\\"Leave request approved\\\";s:7:\\\"message\\\";s:76:\\\"Your Medical (19 Oct – 19 Oct 2026) leave request for MTH101 was approved.\\\";s:3:\\\"url\\\";s:43:\\\"http:\\/\\/localhost:8001\\/student-portal\\/leaves\\\";s:8:\\\"category\\\";s:13:\\\"leave-request\\\";s:7:\\\"context\\\";a:2:{s:16:\\\"leave_request_id\\\";i:1;s:6:\\\"status\\\";s:8:\\\"approved\\\";}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/410dd69b-f687-4dec-a4ce-0b6b18293024\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792413767,\"delay\":null}', 0, NULL, 1792413767, 1792413767),
(4, 'default', '{\"uuid\":\"dc90dbf6-c956-415b-a133-5cf8de32dd76\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:26:\\\"Assessment scheme approved\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:77:\\\"The assessment scheme for MTH101 is approved. You can create assessments now.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:45:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"assessment\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:1:{s:11:\\\"offering_id\\\";i:28;}s:2:\\\"id\\\";s:36:\\\"b4358442-f5f0-4166-bee1-fbfe97e07d52\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:26:\\\"Assessment scheme approved\\\";s:7:\\\"message\\\";s:77:\\\"The assessment scheme for MTH101 is approved. You can create assessments now.\\\";s:3:\\\"url\\\";s:45:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\\\";s:8:\\\"category\\\";s:10:\\\"assessment\\\";s:7:\\\"context\\\";a:1:{s:11:\\\"offering_id\\\";i:28;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/b4358442-f5f0-4166-bee1-fbfe97e07d52\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792414166,\"delay\":null}', 0, NULL, 1792414166, 1792414166),
(5, 'default', '{\"uuid\":\"41fc8479-ae4f-42e6-bad9-81b270624b37\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:26:\\\"Assessment scheme approved\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:81:\\\"The assessment scheme for DEMO-CS103 is approved. You can create assessments now.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:45:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"assessment\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:1:{s:11:\\\"offering_id\\\";i:27;}s:2:\\\"id\\\";s:36:\\\"3bc7dbd8-a3eb-48ce-88ff-e16326cffa76\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:26:\\\"Assessment scheme approved\\\";s:7:\\\"message\\\";s:81:\\\"The assessment scheme for DEMO-CS103 is approved. You can create assessments now.\\\";s:3:\\\"url\\\";s:45:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\\\";s:8:\\\"category\\\";s:10:\\\"assessment\\\";s:7:\\\"context\\\";a:1:{s:11:\\\"offering_id\\\";i:27;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/3bc7dbd8-a3eb-48ce-88ff-e16326cffa76\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792415754,\"delay\":null}', 0, NULL, 1792415754, 1792415754),
(6, 'default', '{\"uuid\":\"cf078d5c-844c-4b80-bfc2-205a268bc1a6\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:24:\\\"New assessment available\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:47:\\\"MID for DEMO-CS103 is scheduled on 19 Oct 2026.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"assessment\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:27;s:18:\\\"course_offering_id\\\";i:27;}s:2:\\\"id\\\";s:36:\\\"902b28d0-43d6-4ae0-b9dc-85c1307d596b\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:24:\\\"New assessment available\\\";s:7:\\\"message\\\";s:47:\\\"MID for DEMO-CS103 is scheduled on 19 Oct 2026.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:8:\\\"category\\\";s:10:\\\"assessment\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:27;s:18:\\\"course_offering_id\\\";i:27;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/902b28d0-43d6-4ae0-b9dc-85c1307d596b\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792416837,\"delay\":null}', 0, NULL, 1792416837, 1792416837),
(7, 'default', '{\"uuid\":\"4e1a7e51-0a48-41bc-bda0-d9c067b355eb\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:28:\\\"Student assessment submitted\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:36:\\\"Dawood submitted MID for DEMO-CS103.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:76:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\\/items\\/27\\/student-submissions\\/6\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"submission\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:27;s:13:\\\"submission_id\\\";i:6;}s:2:\\\"id\\\";s:36:\\\"73b86c48-12f4-42af-b531-3e87efea1ebd\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:28:\\\"Student assessment submitted\\\";s:7:\\\"message\\\";s:36:\\\"Dawood submitted MID for DEMO-CS103.\\\";s:3:\\\"url\\\";s:76:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\\/items\\/27\\/student-submissions\\/6\\\";s:8:\\\"category\\\";s:10:\\\"submission\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:27;s:13:\\\"submission_id\\\";i:6;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/73b86c48-12f4-42af-b531-3e87efea1ebd\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792416872,\"delay\":null}', 0, NULL, 1792416872, 1792416872),
(8, 'default', '{\"uuid\":\"399add64-64a8-4df7-876b-5a40760faf50\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:25:\\\"Assessment marks released\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:46:\\\"Marks for MID in DEMO-CS103 are now available.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:5:\\\"marks\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:27;s:18:\\\"course_offering_id\\\";i:27;}s:2:\\\"id\\\";s:36:\\\"52f073e7-046c-428d-8455-dbe8f5e6f935\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:25:\\\"Assessment marks released\\\";s:7:\\\"message\\\";s:46:\\\"Marks for MID in DEMO-CS103 are now available.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:8:\\\"category\\\";s:5:\\\"marks\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:27;s:18:\\\"course_offering_id\\\";i:27;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/52f073e7-046c-428d-8455-dbe8f5e6f935\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792416920,\"delay\":null}', 0, NULL, 1792416920, 1792416920),
(9, 'default', '{\"uuid\":\"a2138de7-1f93-4c8c-85e9-c000d2a67be2\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:24:\\\"New assessment available\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:49:\\\"Final for DEMO-CS103 is scheduled on 19 Oct 2026.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"assessment\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:28;s:18:\\\"course_offering_id\\\";i:27;}s:2:\\\"id\\\";s:36:\\\"334bc939-7abc-438b-808a-6a78d07364a3\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:24:\\\"New assessment available\\\";s:7:\\\"message\\\";s:49:\\\"Final for DEMO-CS103 is scheduled on 19 Oct 2026.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:8:\\\"category\\\";s:10:\\\"assessment\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:28;s:18:\\\"course_offering_id\\\";i:27;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/334bc939-7abc-438b-808a-6a78d07364a3\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792416997,\"delay\":null}', 0, NULL, 1792416997, 1792416997),
(10, 'default', '{\"uuid\":\"d12ea739-1c00-4364-8f52-844c9367a5ba\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:25:\\\"Assessment marks released\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:48:\\\"Marks for Final in DEMO-CS103 are now available.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:5:\\\"marks\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:28;s:18:\\\"course_offering_id\\\";i:27;}s:2:\\\"id\\\";s:36:\\\"871b85bf-f0dc-4d59-b5cd-fe65e011d995\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:25:\\\"Assessment marks released\\\";s:7:\\\"message\\\";s:48:\\\"Marks for Final in DEMO-CS103 are now available.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:8:\\\"category\\\";s:5:\\\"marks\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:28;s:18:\\\"course_offering_id\\\";i:27;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/871b85bf-f0dc-4d59-b5cd-fe65e011d995\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792417033,\"delay\":null}', 0, NULL, 1792417033, 1792417033),
(11, 'default', '{\"uuid\":\"14ba6085-cf4e-4e2a-bfa1-ebbdfb231956\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:24:\\\"New assessment available\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:49:\\\"MID 2 for DEMO-CS103 is scheduled on 19 Oct 2026.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"assessment\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:29;s:18:\\\"course_offering_id\\\";i:27;}s:2:\\\"id\\\";s:36:\\\"75ad02c0-7c14-4ccd-9aa5-1aaf91f44bae\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:24:\\\"New assessment available\\\";s:7:\\\"message\\\";s:49:\\\"MID 2 for DEMO-CS103 is scheduled on 19 Oct 2026.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:8:\\\"category\\\";s:10:\\\"assessment\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:29;s:18:\\\"course_offering_id\\\";i:27;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/75ad02c0-7c14-4ccd-9aa5-1aaf91f44bae\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792417198,\"delay\":null}', 0, NULL, 1792417198, 1792417198),
(12, 'default', '{\"uuid\":\"f641e558-cd84-4a68-a309-54a35e83053f\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:25:\\\"Assessment marks released\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:48:\\\"Marks for MID 2 in DEMO-CS103 are now available.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:5:\\\"marks\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:29;s:18:\\\"course_offering_id\\\";i:27;}s:2:\\\"id\\\";s:36:\\\"02d19df4-0303-4503-af77-b12c2e77845f\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:25:\\\"Assessment marks released\\\";s:7:\\\"message\\\";s:48:\\\"Marks for MID 2 in DEMO-CS103 are now available.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\\\";s:8:\\\"category\\\";s:5:\\\"marks\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:29;s:18:\\\"course_offering_id\\\";i:27;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/02d19df4-0303-4503-af77-b12c2e77845f\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792417209,\"delay\":null}', 0, NULL, 1792417209, 1792417209),
(13, 'default', '{\"uuid\":\"8558bc5b-d19e-4828-904f-016696800423\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:28:\\\"Course marks awaiting review\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:52:\\\"DEMO-CS103 marks were submitted for academic review.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/academic\\/assessment-reviews\\/8\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:6:\\\"review\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:1:{s:13:\\\"submission_id\\\";i:8;}s:2:\\\"id\\\";s:36:\\\"50f6dcb8-756e-4152-8573-3a7f0e6b28c2\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:28:\\\"Course marks awaiting review\\\";s:7:\\\"message\\\";s:52:\\\"DEMO-CS103 marks were submitted for academic review.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/academic\\/assessment-reviews\\/8\\\";s:8:\\\"category\\\";s:6:\\\"review\\\";s:7:\\\"context\\\";a:1:{s:13:\\\"submission_id\\\";i:8;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/50f6dcb8-756e-4152-8573-3a7f0e6b28c2\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792417218,\"delay\":null}', 0, NULL, 1792417218, 1792417218),
(14, 'default', '{\"uuid\":\"96a1cf9c-2875-4823-a07c-c60521883991\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:22:\\\"Course review approved\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:40:\\\"DEMO-CS103 marks were approved. Approved\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:45:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:6:\\\"review\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:1:{s:13:\\\"submission_id\\\";i:8;}s:2:\\\"id\\\";s:36:\\\"9d111158-23b9-4dc2-b2e1-2a71d270f202\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:22:\\\"Course review approved\\\";s:7:\\\"message\\\";s:40:\\\"DEMO-CS103 marks were approved. Approved\\\";s:3:\\\"url\\\";s:45:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\\\";s:8:\\\"category\\\";s:6:\\\"review\\\";s:7:\\\"context\\\";a:1:{s:13:\\\"submission_id\\\";i:8;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/9d111158-23b9-4dc2-b2e1-2a71d270f202\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792417239,\"delay\":null}', 0, NULL, 1792417239, 1792417239),
(15, 'default', '{\"uuid\":\"8c3e4bbd-67a1-4803-b0cb-a4988200bf8a\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:24:\\\"New assessment available\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:52:\\\"Assignment 1 for MTH101 is scheduled on 19 Oct 2026.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"assessment\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:30;s:18:\\\"course_offering_id\\\";i:28;}s:2:\\\"id\\\";s:36:\\\"4abe5386-4496-40d2-881b-40d242da0fff\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:24:\\\"New assessment available\\\";s:7:\\\"message\\\";s:52:\\\"Assignment 1 for MTH101 is scheduled on 19 Oct 2026.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:8:\\\"category\\\";s:10:\\\"assessment\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:30;s:18:\\\"course_offering_id\\\";i:28;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/4abe5386-4496-40d2-881b-40d242da0fff\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792417940,\"delay\":null}', 0, NULL, 1792417940, 1792417940),
(16, 'default', '{\"uuid\":\"881e1e6b-2580-4f4f-8cd5-92825e413a0e\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:25:\\\"Assessment marks released\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:51:\\\"Marks for Assignment 1 in MTH101 are now available.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:5:\\\"marks\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:30;s:18:\\\"course_offering_id\\\";i:28;}s:2:\\\"id\\\";s:36:\\\"534d9979-5a93-477d-afca-1ce5305566d3\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:25:\\\"Assessment marks released\\\";s:7:\\\"message\\\";s:51:\\\"Marks for Assignment 1 in MTH101 are now available.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:8:\\\"category\\\";s:5:\\\"marks\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:30;s:18:\\\"course_offering_id\\\";i:28;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/534d9979-5a93-477d-afca-1ce5305566d3\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792417974,\"delay\":null}', 0, NULL, 1792417974, 1792417974),
(17, 'default', '{\"uuid\":\"7768b5e4-d7f2-48b2-aafa-ef3ead34a19a\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:24:\\\"New assessment available\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:43:\\\"MID for MTH101 is scheduled on 19 Oct 2026.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"assessment\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:31;s:18:\\\"course_offering_id\\\";i:28;}s:2:\\\"id\\\";s:36:\\\"9d4b0aa8-5842-4615-b3f0-6a4625d2bfd6\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:24:\\\"New assessment available\\\";s:7:\\\"message\\\";s:43:\\\"MID for MTH101 is scheduled on 19 Oct 2026.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:8:\\\"category\\\";s:10:\\\"assessment\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:31;s:18:\\\"course_offering_id\\\";i:28;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/9d4b0aa8-5842-4615-b3f0-6a4625d2bfd6\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792418031,\"delay\":null}', 0, NULL, 1792418031, 1792418031),
(18, 'default', '{\"uuid\":\"7a80a074-dd7d-48d3-8a1c-c92a121e4b9e\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:28:\\\"Student assessment submitted\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:32:\\\"Dawood submitted MID for MTH101.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:76:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\\/items\\/31\\/student-submissions\\/7\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"submission\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:31;s:13:\\\"submission_id\\\";i:7;}s:2:\\\"id\\\";s:36:\\\"0ebba3bb-f1f4-48be-a5a4-952be51af09d\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:28:\\\"Student assessment submitted\\\";s:7:\\\"message\\\";s:32:\\\"Dawood submitted MID for MTH101.\\\";s:3:\\\"url\\\";s:76:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\\/items\\/31\\/student-submissions\\/7\\\";s:8:\\\"category\\\";s:10:\\\"submission\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:31;s:13:\\\"submission_id\\\";i:7;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/0ebba3bb-f1f4-48be-a5a4-952be51af09d\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792418064,\"delay\":null}', 0, NULL, 1792418064, 1792418064);
INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(19, 'default', '{\"uuid\":\"1ba3069f-ac6b-4516-9365-04a5b821bd05\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:25:\\\"Assessment marks released\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:42:\\\"Marks for MID in MTH101 are now available.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:5:\\\"marks\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:31;s:18:\\\"course_offering_id\\\";i:28;}s:2:\\\"id\\\";s:36:\\\"66f3b955-e298-4510-884a-e84fdd3c70b4\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:25:\\\"Assessment marks released\\\";s:7:\\\"message\\\";s:42:\\\"Marks for MID in MTH101 are now available.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:8:\\\"category\\\";s:5:\\\"marks\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:31;s:18:\\\"course_offering_id\\\";i:28;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/66f3b955-e298-4510-884a-e84fdd3c70b4\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792418148,\"delay\":null}', 0, NULL, 1792418148, 1792418148),
(20, 'default', '{\"uuid\":\"dc46f162-318f-46f7-b83b-6899d6f06c39\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:24:\\\"New assessment available\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:45:\\\"Final for MTH101 is scheduled on 19 Oct 2026.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:10:\\\"assessment\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:32;s:18:\\\"course_offering_id\\\";i:28;}s:2:\\\"id\\\";s:36:\\\"5c2b1857-db76-4530-a28d-49474101d568\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:24:\\\"New assessment available\\\";s:7:\\\"message\\\";s:45:\\\"Final for MTH101 is scheduled on 19 Oct 2026.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:8:\\\"category\\\";s:10:\\\"assessment\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:32;s:18:\\\"course_offering_id\\\";i:28;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/5c2b1857-db76-4530-a28d-49474101d568\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792418635,\"delay\":null}', 0, NULL, 1792418635, 1792418635),
(21, 'default', '{\"uuid\":\"199e28b0-6701-4a68-a295-7c31cdbffcb9\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:25:\\\"Assessment marks released\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:44:\\\"Marks for Final in MTH101 are now available.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:5:\\\"marks\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:13:\\\"assessment_id\\\";i:32;s:18:\\\"course_offering_id\\\";i:28;}s:2:\\\"id\\\";s:36:\\\"19a7f72f-6f86-4db3-a69d-52d2b3bb08a7\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:25:\\\"Assessment marks released\\\";s:7:\\\"message\\\";s:44:\\\"Marks for Final in MTH101 are now available.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\\\";s:8:\\\"category\\\";s:5:\\\"marks\\\";s:7:\\\"context\\\";a:2:{s:13:\\\"assessment_id\\\";i:32;s:18:\\\"course_offering_id\\\";i:28;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/19a7f72f-6f86-4db3-a69d-52d2b3bb08a7\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792418660,\"delay\":null}', 0, NULL, 1792418660, 1792418660),
(22, 'default', '{\"uuid\":\"6457b401-cadb-4399-963a-5a370e6ef9cb\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:28:\\\"Course marks awaiting review\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:48:\\\"MTH101 marks were submitted for academic review.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/academic\\/assessment-reviews\\/9\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:6:\\\"review\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:1:{s:13:\\\"submission_id\\\";i:9;}s:2:\\\"id\\\";s:36:\\\"f7480e2f-d7cb-4e04-90d0-e5461e0b61b3\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:28:\\\"Course marks awaiting review\\\";s:7:\\\"message\\\";s:48:\\\"MTH101 marks were submitted for academic review.\\\";s:3:\\\"url\\\";s:51:\\\"http:\\/\\/localhost:8001\\/academic\\/assessment-reviews\\/9\\\";s:8:\\\"category\\\";s:6:\\\"review\\\";s:7:\\\"context\\\";a:1:{s:13:\\\"submission_id\\\";i:9;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/f7480e2f-d7cb-4e04-90d0-e5461e0b61b3\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792418795,\"delay\":null}', 0, NULL, 1792418795, 1792418795),
(23, 'default', '{\"uuid\":\"8a2ee616-1cae-4d14-8bb5-4efcd83081b4\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:3;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:22:\\\"Course review approved\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:36:\\\"MTH101 marks were approved. Approved\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:45:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:6:\\\"review\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:1:{s:13:\\\"submission_id\\\";i:9;}s:2:\\\"id\\\";s:36:\\\"c281948d-31bb-45a3-a062-e8f3466a5603\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:22:\\\"Course review approved\\\";s:7:\\\"message\\\";s:36:\\\"MTH101 marks were approved. Approved\\\";s:3:\\\"url\\\";s:45:\\\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\\\";s:8:\\\"category\\\";s:6:\\\"review\\\";s:7:\\\"context\\\";a:1:{s:13:\\\"submission_id\\\";i:9;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/c281948d-31bb-45a3-a062-e8f3466a5603\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792418836,\"delay\":null}', 0, NULL, 1792418836, 1792418836),
(24, 'default', '{\"uuid\":\"15f7b1d5-8c7b-4c32-abb0-84d8317ac33a\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:25:\\\"Semester result published\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:40:\\\"Your Semester 3 result is now available.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:46:\\\"http:\\/\\/localhost:8001\\/student-portal\\/results\\/6\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:8:\\\"academic\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:0:{}s:2:\\\"id\\\";s:36:\\\"0a011cf9-09b2-44d1-b7bd-8ce6ed1cb01c\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:25:\\\"Semester result published\\\";s:7:\\\"message\\\";s:40:\\\"Your Semester 3 result is now available.\\\";s:3:\\\"url\\\";s:46:\\\"http:\\/\\/localhost:8001\\/student-portal\\/results\\/6\\\";s:8:\\\"category\\\";s:8:\\\"academic\\\";s:7:\\\"context\\\";a:0:{}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/0a011cf9-09b2-44d1-b7bd-8ce6ed1cb01c\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792419267,\"delay\":null}', 0, NULL, 1792419267, 1792419267),
(25, 'default', '{\"uuid\":\"ccb6aeb2-b40b-4568-b0a9-f5d1085c898f\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:1;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:21:\\\"Fee payment submitted\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:50:\\\"Dawood submitted PKR 29,000.00 for INV-2026-00015.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:35:\\\"http:\\/\\/localhost:8001\\/fees\\/payments\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:3:\\\"fee\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:2:{s:10:\\\"invoice_id\\\";i:1;s:10:\\\"payment_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"7dc86522-3237-4350-b420-d5c7d70bf0fd\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:21:\\\"Fee payment submitted\\\";s:7:\\\"message\\\";s:50:\\\"Dawood submitted PKR 29,000.00 for INV-2026-00015.\\\";s:3:\\\"url\\\";s:35:\\\"http:\\/\\/localhost:8001\\/fees\\/payments\\\";s:8:\\\"category\\\";s:3:\\\"fee\\\";s:7:\\\"context\\\";a:2:{s:10:\\\"invoice_id\\\";i:1;s:10:\\\"payment_id\\\";i:1;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/7dc86522-3237-4350-b420-d5c7d70bf0fd\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792677055,\"delay\":null}', 0, NULL, 1792677055, 1792677055),
(26, 'default', '{\"uuid\":\"282db985-928e-454e-b9da-34ec98ede17c\",\"displayName\":\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":17:{s:5:\\\"event\\\";O:60:\\\"Illuminate\\\\Notifications\\\\Events\\\\BroadcastNotificationCreated\\\":3:{s:10:\\\"notifiable\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:44:\\\"App\\\\Notifications\\\\AcademicUpdateNotification\\\":6:{s:51:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000title\\\";s:20:\\\"Fee payment approved\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000message\\\";s:50:\\\"Your payment for INV-2026-00015 has been approved.\\\";s:49:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000url\\\";s:41:\\\"http:\\/\\/localhost:8001\\/student-portal\\/fees\\\";s:54:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000category\\\";s:3:\\\"fee\\\";s:53:\\\"\\u0000App\\\\Notifications\\\\AcademicUpdateNotification\\u0000context\\\";a:1:{s:10:\\\"invoice_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"93d56fa8-ab9e-4bf0-ab14-5f7fbcfb1a41\\\";}s:4:\\\"data\\\";a:8:{s:5:\\\"title\\\";s:20:\\\"Fee payment approved\\\";s:7:\\\"message\\\";s:50:\\\"Your payment for INV-2026-00015 has been approved.\\\";s:3:\\\"url\\\";s:41:\\\"http:\\/\\/localhost:8001\\/student-portal\\/fees\\\";s:8:\\\"category\\\";s:3:\\\"fee\\\";s:7:\\\"context\\\";a:1:{s:10:\\\"invoice_id\\\";i:1;}s:4:\\\"read\\\";b:0;s:13:\\\"created_label\\\";s:8:\\\"Just now\\\";s:8:\\\"read_url\\\";s:56:\\\"\\/notifications\\/93d56fa8-ab9e-4bf0-ab14-5f7fbcfb1a41\\/read\\\";}}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:23:\\\"deleteWhenMissingModels\\\";b:1;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:12:\\\"messageGroup\\\";N;s:12:\\\"deduplicator\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\",\"batchId\":null},\"createdAt\":1792677109,\"delay\":null}', 0, NULL, 1792677109, 1792677109);

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_08_21_172936_create_students_table', 1),
(5, '2026_08_28_145118_create_teachers_table', 1),
(6, '2026_09_01_112320_creat_courses_table', 1),
(7, '2026_09_09_115341_create_events_table', 1),
(8, '2026_09_11_125706_create_sections_table', 2),
(9, '2026_09_14_115200_create_results_table', 3),
(10, '2026_09_16_143104_create_departments_table', 4),
(11, '2026_09_16_165258_update_department_in_sections_table', 5),
(12, '2026_09_22_112510_update_fields_in_students_table', 6),
(13, '2026_09_26_133946_add_registration_no_and_semester_to_students_table', 7),
(14, '2026_09_29_000000_add_academic_fields_to_courses_table', 8),
(15, '2026_09_29_000001_create_student_semester_enrollments_table', 9),
(16, '2026_09_29_000002_create_student_enrollment_courses_table', 10),
(17, '2026_09_29_000003_create_semester_results_table', 11),
(18, '2026_09_29_000004_create_semester_result_items_table', 11),
(19, '2026_09_29_000005_add_assessment_fields_to_courses_table', 12),
(20, '2026_09_29_000006_add_assessment_snapshots_to_enrollment_courses_table', 12),
(21, '2026_09_29_000007_add_assessment_breakdown_to_semester_result_items_table', 12),
(22, '2026_09_29_000008_create_semester_result_audits_table', 13),
(23, '2026_09_30_141950_create_permission_tables', 14),
(24, '2026_09_30_142000_add_user_links_to_student_and_teacher_profiles', 14),
(25, '2026_09_30_150000_create_academic_offering_structure', 15),
(26, '2026_09_30_150100_add_academic_setup_permissions', 15),
(27, '2026_10_01_120000_create_attendance_tables', 16),
(28, '2026_10_01_150000_create_assessment_workflow', 17),
(29, '2026_10_01_150100_add_assessment_review_permission', 17),
(30, '2026_10_01_160000_add_result_moderation_snapshots', 18),
(31, '2026_10_01_170000_add_student_portal_permissions', 19),
(32, '2026_10_01_180000_create_academic_notifications_table', 20),
(33, '2026_10_01_120000_make_teacher_specialization_optional', 21),
(34, '2026_10_02_090000_create_academic_programs_and_link_academics', 22),
(35, '2026_10_05_120000_add_student_learning_permissions', 23),
(36, '2026_10_05_121000_create_student_assessment_submissions', 24),
(37, '2026_10_06_090000_enable_notifications_for_academic_roles', 25),
(38, '2026_10_06_100000_add_question_file_to_assessments', 26),
(39, '2026_10_19_100000_create_student_leave_requests_table', 27),
(40, '2026_10_19_100100_add_leave_request_permissions', 27),
(41, '2026_10_22_090000_create_fee_management_tables', 28),
(42, '2026_11_01_000000_add_verification_hash_to_results_and_invoices', 29),
(43, '2026_11_01_000001_add_admit_card_permission', 30),
(44, '2026_11_03_000000_create_rooms_table', 31),
(45, '2026_11_03_000001_create_time_slots_table', 31),
(46, '2026_11_03_000002_create_timetable_allocations_table', 31),
(47, '2026_11_03_000003_add_timetable_permission', 31),
(48, '2026_11_04_000000_create_course_materials_table', 32),
(49, '2026_11_04_000001_create_course_announcements_table', 32),
(50, '2026_11_04_000002_create_quizzes_tables', 32),
(51, '2026_11_04_000003_add_lms_permissions', 32),
(52, '2026_11_10_170526_create_student_credit_transfers_table', 33),
(53, '2026_11_12_183000_add_scholarship_and_academic_fields_to_students_table', 34),
(54, '2026_11_20_180000_create_admission_applications_and_inquiries_tables', 35),
(55, '2026_11_20_183000_add_user_id_to_admission_applications_table', 36);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(4, 'App\\Models\\User', 3),
(4, 'App\\Models\\User', 4),
(5, 'App\\Models\\User', 6),
(4, 'App\\Models\\User', 7),
(5, 'App\\Models\\User', 10),
(5, 'App\\Models\\User', 11),
(5, 'App\\Models\\User', 12),
(7, 'App\\Models\\User', 13),
(7, 'App\\Models\\User', 14),
(7, 'App\\Models\\User', 15),
(7, 'App\\Models\\User', 16),
(7, 'App\\Models\\User', 17),
(5, 'App\\Models\\User', 18);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('02c328f2-e038-4966-b815-5c4c7829a48c', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 1, '{\"title\":\"Student course registration\",\"message\":\"Dawood registered: MTH101.\",\"url\":\"http:\\/\\/localhost:8001\\/enrollment\\/show\",\"category\":\"registration\",\"context\":{\"enrollment_id\":15}}', '2026-10-06 09:33:46', '2026-10-06 08:28:58', '2026-10-06 09:33:46'),
('02d19df4-0303-4503-af77-b12c2e77845f', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for MID 2 in DEMO-CS103 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\",\"category\":\"marks\",\"context\":{\"assessment_id\":29,\"course_offering_id\":27}}', '2026-10-19 13:44:51', '2026-10-19 13:40:09', '2026-10-19 13:44:51'),
('08c55081-6566-4784-9ed4-48a9deb2fad8', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"Student assessment submitted\",\"message\":\"Dawood submitted Assignment 2 for BBA101.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/26\\/items\\/25\\/student-submissions\\/4\",\"category\":\"submission\",\"context\":{\"assessment_id\":25,\"submission_id\":4}}', '2026-10-08 11:13:07', '2026-10-06 12:50:12', '2026-10-08 11:13:07'),
('0a011cf9-09b2-44d1-b7bd-8ce6ed1cb01c', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Semester result published\",\"message\":\"Your Semester 3 result is now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/results\\/6\",\"category\":\"academic\",\"context\":[]}', '2026-10-19 14:14:54', '2026-10-19 14:14:27', '2026-10-19 14:14:54'),
('0bf8467b-69b9-4d81-b7e5-21dc4f1276d9', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"Student assessment submitted\",\"message\":\"Dawood submitted Assignment 1 for BBA101.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/26\\/items\\/23\\/student-submissions\\/2\",\"category\":\"submission\",\"context\":{\"assessment_id\":23,\"submission_id\":2}}', '2026-10-06 09:19:47', '2026-10-06 09:19:25', '2026-10-06 09:19:47'),
('0d070d6e-6ce2-4db4-b98a-6b8e4db97c45', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"Student roster updated\",\"message\":\"Dawood (REG-2026-0016) joined BBA101 in Fall-2026-T-3.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/offerings\\/26\",\"category\":\"enrollment\",\"context\":{\"offering_id\":26,\"student_id\":16}}', '2026-10-06 08:43:28', '2026-10-06 08:03:19', '2026-10-06 08:43:28'),
('0ebba3bb-f1f4-48be-a5a4-952be51af09d', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Student assessment submitted\",\"message\":\"Dawood submitted MID for MTH101.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\\/items\\/31\\/student-submissions\\/7\",\"category\":\"submission\",\"context\":{\"assessment_id\":31,\"submission_id\":7}}', '2026-10-19 13:54:33', '2026-10-19 13:54:24', '2026-10-19 13:54:33'),
('19a7f72f-6f86-4db3-a69d-52d2b3bb08a7', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for Final in MTH101 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\",\"category\":\"marks\",\"context\":{\"assessment_id\":32,\"course_offering_id\":28}}', '2026-10-19 14:07:29', '2026-10-19 14:04:20', '2026-10-19 14:07:29'),
('334bc939-7abc-438b-808a-6a78d07364a3', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"Final for DEMO-CS103 is scheduled on 19 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\",\"category\":\"assessment\",\"context\":{\"assessment_id\":28,\"course_offering_id\":27}}', '2026-10-19 13:36:45', '2026-10-19 13:36:37', '2026-10-19 13:36:45'),
('3bc7dbd8-a3eb-48ce-88ff-e16326cffa76', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Assessment scheme approved\",\"message\":\"The assessment scheme for DEMO-CS103 is approved. You can create assessments now.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\",\"category\":\"assessment\",\"context\":{\"offering_id\":27}}', '2026-10-19 13:32:18', '2026-10-19 13:15:54', '2026-10-19 13:32:18'),
('3dbced73-72bd-4023-9ae7-402bd60a1a8a', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"Assessment scheme approved\",\"message\":\"The assessment scheme for BBA101 is approved. You can create assessments now.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/26\",\"category\":\"assessment\",\"context\":{\"offering_id\":26}}', '2026-10-06 08:43:28', '2026-10-06 08:37:49', '2026-10-06 08:43:28'),
('410dd69b-f687-4dec-a4ce-0b6b18293024', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Leave request approved\",\"message\":\"Your Medical (19 Oct \\u2013 19 Oct 2026) leave request for MTH101 was approved.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/leaves\",\"category\":\"leave-request\",\"context\":{\"leave_request_id\":1,\"status\":\"approved\"}}', '2026-10-19 12:43:17', '2026-10-19 12:42:47', '2026-10-19 12:43:17'),
('4abe5386-4496-40d2-881b-40d242da0fff', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"Assignment 1 for MTH101 is scheduled on 19 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\",\"category\":\"assessment\",\"context\":{\"assessment_id\":30,\"course_offering_id\":28}}', '2026-10-19 13:52:26', '2026-10-19 13:52:20', '2026-10-19 13:52:26'),
('50f6dcb8-756e-4152-8573-3a7f0e6b28c2', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 1, '{\"title\":\"Course marks awaiting review\",\"message\":\"DEMO-CS103 marks were submitted for academic review.\",\"url\":\"http:\\/\\/localhost:8001\\/academic\\/assessment-reviews\\/8\",\"category\":\"review\",\"context\":{\"submission_id\":8}}', '2026-10-19 13:40:28', '2026-10-19 13:40:18', '2026-10-19 13:40:28'),
('52f073e7-046c-428d-8455-dbe8f5e6f935', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for MID in DEMO-CS103 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\",\"category\":\"marks\",\"context\":{\"assessment_id\":27,\"course_offering_id\":27}}', '2026-10-19 13:35:26', '2026-10-19 13:35:20', '2026-10-19 13:35:26'),
('534d9979-5a93-477d-afca-1ce5305566d3', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for Assignment 1 in MTH101 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\",\"category\":\"marks\",\"context\":{\"assessment_id\":30,\"course_offering_id\":28}}', '2026-10-19 15:01:24', '2026-10-19 13:52:54', '2026-10-19 15:01:24'),
('5678e5dc-06b5-463e-8c46-8a4c5dbd306e', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for Quiz 1 in BBA101 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"marks\",\"context\":{\"assessment_id\":22,\"course_offering_id\":26}}', '2026-10-06 08:45:17', '2026-10-06 08:44:53', '2026-10-06 08:45:17'),
('56f2f1b8-09da-4081-8bda-b7dab78fa494', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"New leave request\",\"message\":\"Dawood requested Medical (19 Oct \\u2013 19 Oct 2026) leave for MTH101.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/leaves\\/1\",\"category\":\"leave-request\",\"context\":{\"leave_request_id\":1,\"course_offering_id\":28}}', '2026-10-19 12:42:04', '2026-10-19 12:41:20', '2026-10-19 12:42:04'),
('5c2b1857-db76-4530-a28d-49474101d568', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"Final for MTH101 is scheduled on 19 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\",\"category\":\"assessment\",\"context\":{\"assessment_id\":32,\"course_offering_id\":28}}', '2026-10-19 14:04:30', '2026-10-19 14:03:55', '2026-10-19 14:04:30'),
('5fc3bf94-e8b0-4207-82ff-660ac7446faf', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment updated\",\"message\":\"Final for BBA101 is scheduled on 07 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"assessment\",\"context\":{\"assessment_id\":26,\"course_offering_id\":26}}', '2026-10-08 11:09:27', '2026-10-07 11:56:01', '2026-10-08 11:09:27'),
('60124e4d-bf3a-4aca-bea5-8b86540fc36c', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"MID for BBA101 is scheduled on 06 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"assessment\",\"context\":{\"assessment_id\":24,\"course_offering_id\":26}}', '2026-10-06 11:38:58', '2026-10-06 11:36:33', '2026-10-06 11:38:58'),
('61316724-7a16-4870-a7bb-73e0f5fd865b', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 5, '{\"title\":\"Semester enrollment updated\",\"message\":\"You are enrolled in Semester 1 for 2027-2028.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/courses?enrollment=12\"}', NULL, '2026-10-02 07:44:56', '2026-10-02 07:44:56'),
('618d9d8d-eee0-4ea8-a77f-467f925913b8', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"Assignment 1 for BBA101 is scheduled on 06 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"assessment\",\"context\":{\"assessment_id\":23,\"course_offering_id\":26}}', '2026-10-06 09:18:41', '2026-10-06 09:18:29', '2026-10-06 09:18:41'),
('65a734c0-6e40-4495-b32f-41ebf2610a06', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Course registration updated\",\"message\":\"Registered courses: MTH101.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/courses?enrollment=15\",\"category\":\"registration\",\"context\":{\"enrollment_id\":15}}', '2026-10-06 08:44:27', '2026-10-06 08:28:58', '2026-10-06 08:44:27'),
('66f3b955-e298-4510-884a-e84fdd3c70b4', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for MID in MTH101 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\",\"category\":\"marks\",\"context\":{\"assessment_id\":31,\"course_offering_id\":28}}', '2026-10-19 13:55:54', '2026-10-19 13:55:48', '2026-10-19 13:55:54'),
('67c41070-be81-4693-843d-c42d29974827', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"Student assessment submitted\",\"message\":\"Dawood submitted Final for BBA101.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/26\\/items\\/26\\/student-submissions\\/5\",\"category\":\"submission\",\"context\":{\"assessment_id\":26,\"submission_id\":5}}', '2026-10-07 11:58:18', '2026-10-07 11:57:06', '2026-10-07 11:58:18'),
('6b1e64e3-c764-4a3d-8f77-9d3048a5cfff', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"Assignment 2 for BBA101 is scheduled on 06 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"assessment\",\"context\":{\"assessment_id\":25,\"course_offering_id\":26}}', '2026-10-06 11:42:23', '2026-10-06 11:41:08', '2026-10-06 11:42:23'),
('6d0a411b-77de-4baf-852b-8de18b28fa87', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for MID in BBA101 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"marks\",\"context\":{\"assessment_id\":24,\"course_offering_id\":26}}', '2026-10-06 11:38:58', '2026-10-06 11:37:09', '2026-10-06 11:38:58'),
('6dfa3b60-3c9e-4bc8-ac6d-7e2d43968e42', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment updated\",\"message\":\"Final for BBA101 is scheduled on 07 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"assessment\",\"context\":{\"assessment_id\":26,\"course_offering_id\":26}}', '2026-10-07 11:54:43', '2026-10-07 11:54:33', '2026-10-07 11:54:43'),
('7396294f-87f6-46c7-bdac-1cafbad7384d', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"Student assessment submitted\",\"message\":\"Dawood submitted Quiz 1 for BBA101.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/26\\/items\\/22\\/student-submissions\\/1\",\"category\":\"submission\",\"context\":{\"assessment_id\":22,\"submission_id\":1}}', '2026-10-06 08:41:12', '2026-10-06 08:40:42', '2026-10-06 08:41:12'),
('73b86c48-12f4-42af-b531-3e87efea1ebd', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Student assessment submitted\",\"message\":\"Dawood submitted MID for DEMO-CS103.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\\/items\\/27\\/student-submissions\\/6\",\"category\":\"submission\",\"context\":{\"assessment_id\":27,\"submission_id\":6}}', '2026-10-19 13:34:50', '2026-10-19 13:34:32', '2026-10-19 13:34:50'),
('75ad02c0-7c14-4ccd-9aa5-1aaf91f44bae', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"MID 2 for DEMO-CS103 is scheduled on 19 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\",\"category\":\"assessment\",\"context\":{\"assessment_id\":29,\"course_offering_id\":27}}', '2026-10-19 13:44:51', '2026-10-19 13:39:58', '2026-10-19 13:44:51'),
('760986d6-7382-4a27-94b4-50cd0b7450cd', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"Student assessment submitted\",\"message\":\"Dawood submitted MID for BBA101.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/26\\/items\\/24\\/student-submissions\\/3\",\"category\":\"submission\",\"context\":{\"assessment_id\":24,\"submission_id\":3}}', '2026-10-06 11:39:32', '2026-10-06 11:38:43', '2026-10-06 11:39:32'),
('7dc86522-3237-4350-b420-d5c7d70bf0fd', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 1, '{\"title\":\"Fee payment submitted\",\"message\":\"Dawood submitted PKR 29,000.00 for INV-2026-00015.\",\"url\":\"http:\\/\\/localhost:8001\\/fees\\/payments\",\"category\":\"fee\",\"context\":{\"invoice_id\":1,\"payment_id\":1}}', '2026-10-22 13:51:01', '2026-10-22 13:50:55', '2026-10-22 13:51:01'),
('80e0fe8d-0bb1-468d-a83d-c3145be9af62', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for Final in BBA101 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"marks\",\"context\":{\"assessment_id\":26,\"course_offering_id\":26}}', '2026-10-07 11:58:38', '2026-10-07 11:58:34', '2026-10-07 11:58:38'),
('871b85bf-f0dc-4d59-b5cd-fe65e011d995', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for Final in DEMO-CS103 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\",\"category\":\"marks\",\"context\":{\"assessment_id\":28,\"course_offering_id\":27}}', '2026-10-19 13:37:17', '2026-10-19 13:37:13', '2026-10-19 13:37:17'),
('8b828cae-3ab2-4524-8c48-a3c3528edb63', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 1, '{\"title\":\"Student promoted\",\"message\":\"Dawood is enrolled in Semester 3 for Fall-2026-T-3.\",\"url\":\"http:\\/\\/localhost:8001\\/enrollment\\/show\",\"category\":\"enrollment\",\"context\":{\"enrollment_id\":15}}', '2026-10-06 09:33:51', '2026-10-06 08:03:19', '2026-10-06 09:33:51'),
('902b28d0-43d6-4ae0-b9dc-85c1307d596b', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"MID for DEMO-CS103 is scheduled on 19 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/36\",\"category\":\"assessment\",\"context\":{\"assessment_id\":27,\"course_offering_id\":27}}', '2026-10-19 13:34:16', '2026-10-19 13:33:57', '2026-10-19 13:34:16'),
('91013c31-ffbf-47ab-aac6-2994eee584b1', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"Final for BBA101 is scheduled on 06 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"assessment\",\"context\":{\"assessment_id\":26,\"course_offering_id\":26}}', '2026-10-07 11:49:20', '2026-10-07 11:49:12', '2026-10-07 11:49:20'),
('93d56fa8-ab9e-4bf0-ab14-5f7fbcfb1a41', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Fee payment approved\",\"message\":\"Your payment for INV-2026-00015 has been approved.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/fees\",\"category\":\"fee\",\"context\":{\"invoice_id\":1}}', '2026-10-22 13:51:54', '2026-10-22 13:51:49', '2026-10-22 13:51:54'),
('966e22f6-e093-4e7e-ae59-d19c73316ac8', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Student roster updated\",\"message\":\"Dawood (REG-2026-0016) joined DEMO-CS103 in Fall-2026-T-3.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/offerings\\/27\",\"category\":\"enrollment\",\"context\":{\"offering_id\":27,\"student_id\":16}}', '2026-10-06 08:30:10', '2026-10-06 08:03:19', '2026-10-06 08:30:10'),
('9d111158-23b9-4dc2-b2e1-2a71d270f202', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Course review approved\",\"message\":\"DEMO-CS103 marks were approved. Approved\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/27\",\"category\":\"review\",\"context\":{\"submission_id\":8}}', '2026-10-19 13:46:00', '2026-10-19 13:40:39', '2026-10-19 13:46:00'),
('9d4b0aa8-5842-4615-b3f0-6a4625d2bfd6', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"MID for MTH101 is scheduled on 19 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/37\",\"category\":\"assessment\",\"context\":{\"assessment_id\":31,\"course_offering_id\":28}}', '2026-10-19 13:54:00', '2026-10-19 13:53:51', '2026-10-19 13:54:00'),
('9f7d0cda-e636-4980-97c2-f8b6a93b4e72', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"Course review approved\",\"message\":\"BBA101 marks were approved. Approved\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/26\",\"category\":\"review\",\"context\":{\"submission_id\":7}}', '2026-10-08 12:44:16', '2026-10-08 12:44:00', '2026-10-08 12:44:16'),
('b4358442-f5f0-4166-bee1-fbfe97e07d52', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Assessment scheme approved\",\"message\":\"The assessment scheme for MTH101 is approved. You can create assessments now.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\",\"category\":\"assessment\",\"context\":{\"offering_id\":28}}', NULL, '2026-10-19 12:49:26', '2026-10-19 12:49:26'),
('baccdfbd-b405-4635-a1b4-55dc195d244d', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for Assignment 2 in BBA101 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"marks\",\"context\":{\"assessment_id\":25,\"course_offering_id\":26}}', '2026-10-08 11:09:27', '2026-10-07 11:25:28', '2026-10-08 11:09:27'),
('bc1854d9-5668-4768-a6af-323f32dd8fef', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"New course assigned\",\"message\":\"DEMO-CS103 \\u2014 Practical Lab has been assigned to you for IT-A in Fall-2026-T-3.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/offerings\\/27\",\"category\":\"teaching\",\"context\":{\"offering_id\":27}}', '2026-10-06 08:30:10', '2026-10-06 07:36:57', '2026-10-06 08:30:10'),
('c281948d-31bb-45a3-a062-e8f3466a5603', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Course review approved\",\"message\":\"MTH101 marks were approved. Approved\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/assessments\\/28\",\"category\":\"review\",\"context\":{\"submission_id\":9}}', '2026-10-19 14:07:43', '2026-10-19 14:07:16', '2026-10-19 14:07:43'),
('cb0c6d37-c89b-4102-bf59-c90004ece221', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 1, '{\"title\":\"Course marks awaiting review\",\"message\":\"BBA101 marks were submitted for academic review.\",\"url\":\"http:\\/\\/localhost:8001\\/academic\\/assessment-reviews\\/7\",\"category\":\"review\",\"context\":{\"submission_id\":7}}', '2026-10-12 13:19:08', '2026-10-08 11:32:18', '2026-10-12 13:19:08'),
('ce8ee51f-2073-4bf2-a195-a40a546da3b9', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"New assessment available\",\"message\":\"Quiz 1 for BBA101 is scheduled on 06 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"assessment\",\"context\":{\"assessment_id\":22,\"course_offering_id\":26}}', '2026-10-06 08:39:49', '2026-10-06 08:39:19', '2026-10-06 08:39:49'),
('db173f1f-20b9-4cb7-94cc-7badb3954120', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment updated\",\"message\":\"Final for BBA101 is scheduled on 06 Oct 2026.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"assessment\",\"context\":{\"assessment_id\":26,\"course_offering_id\":26}}', '2026-10-08 11:09:27', '2026-10-07 11:55:16', '2026-10-08 11:09:27'),
('e0105b62-3ae2-4e59-9fab-3537c8bbad60', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Student roster updated\",\"message\":\"Dawood (REG-2026-0016) registered in MTH101.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/offerings\\/28\",\"category\":\"registration\",\"context\":{\"offering_id\":28,\"student_id\":16}}', '2026-10-06 08:30:10', '2026-10-06 08:28:58', '2026-10-06 08:30:10'),
('e21fd33b-d8b1-4741-bc0b-f9b02b2bea3f', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 4, '{\"title\":\"New course assigned\",\"message\":\"BBA101 \\u2014 Principles of Management has been assigned to you for IT-A in Fall-2026-T-3.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/offerings\\/26\",\"category\":\"teaching\",\"context\":{\"offering_id\":26}}', '2026-10-06 08:43:28', '2026-10-06 07:36:57', '2026-10-06 08:43:28'),
('eb28ceb9-bc12-4f50-8df4-722208799c7d', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 3, '{\"title\":\"Repeat course assigned\",\"message\":\"MTH101 was carried forward to Fall-2026-T-3 with your previous teacher assignment.\",\"url\":\"http:\\/\\/localhost:8001\\/teaching\\/offerings\\/28\",\"category\":\"teaching\",\"context\":{\"offering_id\":28,\"source_offering_id\":24}}', '2026-10-06 08:30:10', '2026-10-06 08:03:08', '2026-10-06 08:30:10'),
('ef334123-7f82-46db-a835-b8b020be626a', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Semester enrollment updated\",\"message\":\"You are enrolled in Semester 3 for 2026-2027.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/courses?enrollment=15\",\"category\":\"academic\",\"context\":[]}', '2026-10-06 08:05:14', '2026-10-06 08:03:19', '2026-10-06 08:05:14'),
('f6811a8d-269a-4a2b-ac39-3d34a63d4f23', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 6, '{\"title\":\"Assessment marks released\",\"message\":\"Marks for Assignment 1 in BBA101 are now available.\",\"url\":\"http:\\/\\/localhost:8001\\/student-portal\\/assessments\\/35\",\"category\":\"marks\",\"context\":{\"assessment_id\":23,\"course_offering_id\":26}}', '2026-10-06 09:20:33', '2026-10-06 09:20:24', '2026-10-06 09:20:33'),
('f7480e2f-d7cb-4e04-90d0-e5461e0b61b3', 'App\\Notifications\\AcademicUpdateNotification', 'App\\Models\\User', 1, '{\"title\":\"Course marks awaiting review\",\"message\":\"MTH101 marks were submitted for academic review.\",\"url\":\"http:\\/\\/localhost:8001\\/academic\\/assessment-reviews\\/9\",\"category\":\"review\",\"context\":{\"submission_id\":9}}', '2026-10-19 14:06:54', '2026-10-19 14:06:35', '2026-10-19 14:06:54');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'dashboard.view', 'web', '2026-09-30 09:27:20', '2026-09-30 09:27:20'),
(2, 'roles.view', 'web', '2026-09-30 09:27:20', '2026-09-30 09:27:20'),
(3, 'roles.manage', 'web', '2026-09-30 09:27:20', '2026-09-30 09:27:20'),
(4, 'permissions.assign', 'web', '2026-09-30 09:27:20', '2026-09-30 09:27:20'),
(5, 'users.assign-role', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(6, 'users.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(7, 'departments.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(8, 'sections.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(9, 'courses.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(10, 'curriculum.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(11, 'terms.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(12, 'students.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(13, 'teachers.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(14, 'events.manage', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(15, 'enrollments.view', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(16, 'enrollments.create', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(17, 'enrollments.promote', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(18, 'enrollments.manage-courses', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(19, 'offerings.view-assigned', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(20, 'attendance.manage-assigned', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(21, 'assessments.manage-assigned', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(22, 'marks.manage-assigned', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(23, 'results.view-all', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(24, 'results.create', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(25, 'results.edit', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(26, 'results.submit', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(27, 'results.approve', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(28, 'results.publish', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(29, 'results.edit-published', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(30, 'student.profile.view-own', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(31, 'student.attendance.view-own', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(32, 'student.result.view-own', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(33, 'academic-history.view', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(34, 'audit.view', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(35, 'offerings.manage', 'web', '2026-09-30 10:08:02', '2026-09-30 10:08:02'),
(36, 'assessments.review', 'web', '2026-09-30 16:19:59', '2026-09-30 16:19:59'),
(37, 'student.courses.view-own', 'web', '2026-10-01 02:02:01', '2026-10-01 02:02:01'),
(38, 'student.assessments.view-own', 'web', '2026-10-01 02:02:02', '2026-10-01 02:02:02'),
(39, 'notifications.view-own', 'web', '2026-10-01 07:44:24', '2026-10-01 07:44:24'),
(40, 'reports.view', 'web', '2026-10-01 07:44:24', '2026-10-01 07:44:24'),
(41, 'student.registration.manage-own', 'web', '2026-10-05 13:53:33', '2026-10-05 13:53:33'),
(42, 'student.assessments.submit-own', 'web', '2026-10-05 13:53:33', '2026-10-05 13:53:33'),
(43, 'student.leaves.manage-own', 'web', '2026-10-19 12:12:09', '2026-10-19 12:12:09'),
(44, 'leaves.review-assigned', 'web', '2026-10-19 12:12:09', '2026-10-19 12:12:09'),
(45, 'student.fees.view-own', 'web', '2026-10-22 13:31:12', '2026-10-22 13:31:12'),
(46, 'student.fees.submit-own', 'web', '2026-10-22 13:31:12', '2026-10-22 13:31:12'),
(47, 'fees.manage', 'web', '2026-10-22 13:31:12', '2026-10-22 13:31:12'),
(48, 'fees.review', 'web', '2026-10-22 13:31:12', '2026-10-22 13:31:12'),
(49, 'student.admit-card.view-own', 'web', '2026-10-29 13:01:13', '2026-10-29 13:01:13'),
(50, 'timetable.manage', 'web', '2026-11-02 12:08:03', '2026-11-02 12:08:03'),
(51, 'lms.manage-assigned', 'web', '2026-11-05 14:06:39', '2026-11-05 14:06:39'),
(52, 'student.lms.view-own', 'web', '2026-11-05 14:06:39', '2026-11-05 14:06:39');

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `assessment_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `duration_minutes` smallint UNSIGNED NOT NULL DEFAULT '15',
  `total_points` decimal(7,2) NOT NULL DEFAULT '0.00',
  `starts_at` timestamp NULL DEFAULT NULL,
  `ends_at` timestamp NULL DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quizzes`
--

INSERT INTO `quizzes` (`id`, `course_offering_id`, `assessment_id`, `title`, `description`, `duration_minutes`, `total_points`, `starts_at`, `ends_at`, `is_published`, `created_by`, `created_at`, `updated_at`) VALUES
(2, 1, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:31:59', '2026-11-12 14:31:59', 1, 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(3, 2, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:31:59', '2026-11-12 14:31:59', 1, 4, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(4, 3, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:31:59', '2026-11-12 14:31:59', 1, 3, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(5, 4, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:06', '2026-11-12 14:46:06', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(6, 5, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:06', '2026-11-12 14:46:06', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(7, 6, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:06', '2026-11-12 14:46:06', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(8, 7, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:06', '2026-11-12 14:46:06', 1, 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(9, 8, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:06', '2026-11-12 14:46:06', 1, 4, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(10, 9, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:06', '2026-11-12 14:46:06', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(11, 10, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:06', '2026-11-12 14:46:06', 1, 3, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(12, 11, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(13, 12, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(14, 13, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(15, 14, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(16, 15, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(17, 16, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(18, 17, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(19, 22, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(20, 23, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(21, 24, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(22, 25, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(23, 26, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 4, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(24, 27, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(25, 28, NULL, 'Quiz 1 — Fundamentals & Concepts', '10-minute timed quiz covering introductory course concepts. 3 MCQs.', 10, 15.00, '2026-11-04 14:46:07', '2026-11-12 14:46:07', 1, 3, '2026-11-05 14:46:07', '2026-11-05 14:46:07');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `id` bigint UNSIGNED NOT NULL,
  `quiz_id` bigint UNSIGNED NOT NULL,
  `question_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_a` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_b` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_c` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_d` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correct_option` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `points` decimal(5,2) NOT NULL DEFAULT '1.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quiz_questions`
--

INSERT INTO `quiz_questions` (`id`, `quiz_id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_option`, `points`, `created_at`, `updated_at`) VALUES
(1, 2, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(2, 2, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(3, 2, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(4, 3, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(5, 3, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(6, 3, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(7, 4, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(8, 4, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(9, 4, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:31:59', '2026-11-05 14:31:59'),
(10, 5, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(11, 5, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(12, 5, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(13, 6, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(14, 6, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(15, 6, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(16, 7, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(17, 7, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(18, 7, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(19, 8, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(20, 8, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(21, 8, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(22, 9, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(23, 9, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(24, 9, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(25, 10, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(26, 10, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(27, 10, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(28, 11, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(29, 11, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(30, 11, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:06', '2026-11-05 14:46:06'),
(31, 12, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(32, 12, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(33, 12, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(34, 13, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(35, 13, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(36, 13, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(37, 14, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(38, 14, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(39, 14, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(40, 15, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(41, 15, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(42, 15, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(43, 16, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(44, 16, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(45, 16, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(46, 17, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(47, 17, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(48, 17, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(49, 18, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(50, 18, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(51, 18, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(52, 19, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(53, 19, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(54, 19, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(55, 20, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(56, 20, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(57, 20, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(58, 21, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(59, 21, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(60, 21, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(61, 22, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(62, 22, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(63, 22, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(64, 23, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(65, 23, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(66, 23, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(67, 24, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(68, 24, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(69, 24, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(70, 25, 'Which data structure follows the First-In, First-Out (FIFO) principle?', 'Stack', 'Queue', 'Tree', 'Graph', 'b', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(71, 25, 'What is the standard time complexity of accessing an array element by index?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'a', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07'),
(72, 25, 'In database management, what does the \"A\" in ACID transaction properties stand for?', 'Availability', 'Accuracy', 'Atomicity', 'Authentication', 'c', 5.00, '2026-11-05 14:46:07', '2026-11-05 14:46:07');

-- --------------------------------------------------------

--
-- Table structure for table `results`
--

CREATE TABLE `results` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `section_id` bigint UNSIGNED NOT NULL,
  `percentage` decimal(5,2) NOT NULL,
  `gpa` decimal(3,2) NOT NULL,
  `cgpa` decimal(3,2) NOT NULL,
  `grade` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Pass','Fail') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pass',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `results`
--

INSERT INTO `results` (`id`, `student_id`, `course_id`, `section_id`, `percentage`, `gpa`, `cgpa`, `grade`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 1, 70.00, 3.21, 3.10, 'B+', 'Pass', '2026-09-14 09:18:33', '2026-09-14 09:18:33'),
(4, 6, 5, 4, 78.00, 2.98, 2.98, 'B+', 'Pass', '2026-09-24 08:38:14', '2026-09-24 08:38:14');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(2, 'Academic Admin', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(3, 'HOD / Program Coordinator', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(4, 'Teacher', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(5, 'Student', 'web', '2026-09-30 09:27:21', '2026-09-30 09:27:21'),
(6, 'Demo Teacher (9C)', 'web', '2026-09-30 14:59:11', '2026-09-30 14:59:11'),
(7, 'Applicant', 'web', '2026-11-20 13:20:09', '2026-11-20 13:20:09');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(5, 2),
(6, 2),
(7, 2),
(8, 2),
(9, 2),
(10, 2),
(11, 2),
(12, 2),
(13, 2),
(14, 2),
(15, 2),
(16, 2),
(17, 2),
(18, 2),
(19, 2),
(20, 2),
(21, 2),
(22, 2),
(23, 2),
(24, 2),
(25, 2),
(26, 2),
(27, 2),
(28, 2),
(29, 2),
(30, 2),
(31, 2),
(32, 2),
(33, 2),
(34, 2),
(35, 2),
(36, 2),
(37, 2),
(38, 2),
(39, 2),
(40, 2),
(41, 2),
(42, 2),
(43, 2),
(44, 2),
(45, 2),
(46, 2),
(47, 2),
(48, 2),
(50, 2),
(51, 2),
(1, 3),
(9, 3),
(15, 3),
(18, 3),
(23, 3),
(27, 3),
(33, 3),
(34, 3),
(39, 3),
(1, 4),
(19, 4),
(20, 4),
(21, 4),
(22, 4),
(26, 4),
(39, 4),
(44, 4),
(51, 4),
(1, 5),
(30, 5),
(31, 5),
(32, 5),
(37, 5),
(38, 5),
(39, 5),
(41, 5),
(42, 5),
(43, 5),
(45, 5),
(46, 5),
(49, 5),
(52, 5),
(1, 6),
(19, 6),
(21, 6),
(22, 6),
(26, 6),
(51, 6);

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `building` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'lecture_hall',
  `capacity` int UNSIGNED NOT NULL DEFAULT '40',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `name`, `code`, `building`, `type`, `capacity`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Software lab 1', 'CS101', 'Block B', 'computer_lab', 40, 1, '2026-11-02 13:25:21', '2026-11-02 13:25:21'),
(2, 'Software Engineering Lab 1', 'CS-LAB-01', 'Block C (IT Wing)', 'computer_lab', 45, 1, '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(3, 'AI & Systems Lab 2', 'CS-LAB-02', 'Block C (IT Wing)', 'computer_lab', 40, 1, '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(4, 'Lecture Hall 101', 'LH-101', 'Academic Block 1', 'lecture_hall', 60, 1, '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(5, 'Lecture Hall 102', 'LH-102', 'Academic Block 1', 'lecture_hall', 55, 1, '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(6, 'Main Auditorium', 'AUD-01', 'Central Complex', 'auditorium', 250, 1, '2026-11-02 13:37:16', '2026-11-02 13:37:16');

-- --------------------------------------------------------

--
-- Table structure for table `sections`
--

CREATE TABLE `sections` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `department_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sections`
--

INSERT INTO `sections` (`id`, `name`, `created_at`, `updated_at`, `department_id`) VALUES
(1, 'Computer Section', '2026-09-11 08:32:52', '2026-09-17 06:50:14', 5),
(2, 'Biology', '2026-09-14 09:40:01', '2026-09-17 06:54:41', 6),
(3, 'Management', '2026-09-14 09:40:29', '2026-09-17 06:50:28', 2),
(4, 'Mathematics', '2026-09-23 08:03:13', '2026-09-23 08:03:13', 3),
(5, 'CS-A', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 7),
(6, 'CS-B', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 7),
(7, 'CS-C', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 7),
(8, 'SE-A', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 8),
(9, 'SE-B', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 8),
(10, 'IT-A', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 9),
(11, 'IT-B', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 9),
(12, 'BBA-A', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 10),
(13, 'BBA-B', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 10),
(14, 'EE-A', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 11),
(15, 'EE-B', '2026-09-26 12:13:23', '2026-09-26 12:13:23', 11),
(16, 'DEMO-A', '2026-09-30 14:59:11', '2026-09-30 14:59:11', 12),
(17, 'BSCS-A Test', '2026-10-01 09:12:29', '2026-10-01 09:12:29', 13);

-- --------------------------------------------------------

--
-- Table structure for table `semester_curricula`
--

CREATE TABLE `semester_curricula` (
  `id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `semester` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `approved_at` timestamp NULL DEFAULT NULL,
  `approved_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `semester_curricula`
--

INSERT INTO `semester_curricula` (`id`, `department_id`, `program_id`, `semester`, `version`, `status`, `approved_at`, `approved_by`, `created_at`, `updated_at`) VALUES
(1, 12, NULL, 'Semester 1', 'DEMO-9C', 'approved', '2026-09-30 14:59:11', NULL, '2026-09-30 14:59:11', '2026-09-30 14:59:11'),
(2, 13, NULL, 'Semester 1', '2026-INTAKE', 'approved', '2026-10-01 09:28:15', 1, '2026-10-01 09:27:45', '2026-10-01 09:28:15'),
(3, 5, 1, 'Semester 1', '2026-INTAKE', 'approved', '2026-10-01 15:58:10', 1, '2026-10-01 15:57:59', '2026-10-01 15:58:10'),
(4, 5, 1, 'Semester 2', 'Spring-2027', 'approved', '2026-10-02 06:11:56', 1, '2026-10-02 06:11:51', '2026-10-02 06:11:56'),
(5, 9, 2, 'Semester 1', 'FALL-2026', 'approved', '2026-10-02 10:57:43', 1, '2026-10-02 10:57:03', '2026-10-02 10:57:43'),
(6, 9, 2, 'Semester 2', 'FALL-2026-1', 'approved', '2026-10-05 06:55:51', 1, '2026-10-05 06:55:43', '2026-10-05 06:55:51'),
(7, 5, 1, 'Semester 3', 'FALL-2026-2', 'approved', '2026-10-05 06:56:56', 1, '2026-10-05 06:56:51', '2026-10-05 06:56:56'),
(8, 9, 2, 'Semester 3', 'FALL-2026-2', 'approved', '2026-10-05 06:59:14', 1, '2026-10-05 06:59:10', '2026-10-05 06:59:14'),
(11, 5, 1, 'Semester 5', '2026-v1', 'approved', '2026-11-10 14:18:30', NULL, '2026-11-10 14:18:30', '2026-11-10 14:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `semester_results`
--

CREATE TABLE `semester_results` (
  `id` bigint UNSIGNED NOT NULL,
  `student_semester_enrollment_id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `semester_percentage` decimal(5,2) DEFAULT NULL,
  `sgpa` decimal(3,2) DEFAULT NULL,
  `cgpa` decimal(3,2) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Draft',
  `verification_hash` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `source` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manual',
  `revision` int UNSIGNED NOT NULL DEFAULT '1',
  `reviewed_by` bigint UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `semester_results`
--

INSERT INTO `semester_results` (`id`, `student_semester_enrollment_id`, `student_id`, `semester_percentage`, `sgpa`, `cgpa`, `status`, `verification_hash`, `published_at`, `created_at`, `updated_at`, `source`, `revision`, `reviewed_by`, `reviewed_at`) VALUES
(1, 1, 1, 94.00, 4.00, 4.00, 'Pass', '4344dd47a95e0c797c1d5d8070a37f9fda1b826ecc4935aebe2ea66bd9838500', '2026-09-29 12:34:26', '2026-09-29 09:09:42', '2026-10-01 13:31:22', 'manual', 1, NULL, NULL),
(2, 3, 7, 96.50, 4.00, 4.00, 'Pass', 'c78fa615ff55cc9f0a0c23d85e1a5c30f928e17a327a69b718eddc3be74dec2f', '2026-09-29 12:44:56', '2026-09-29 12:44:56', '2026-09-29 12:44:56', 'manual', 1, NULL, NULL),
(3, 5, 1, 69.00, 2.70, 3.35, 'Pass', '55acf25a9310afb23a70486d0ee799075642fec68ea97bac58030b3137a7ebab', '2026-09-29 13:48:45', '2026-09-29 13:48:45', '2026-09-29 13:48:45', 'manual', 1, NULL, NULL),
(4, 13, 16, 88.56, 3.90, 3.90, 'Pass', '2b95d8582ea93f07a05b54752725a08a301924c65fa4bd92e2857653e1a949ed', '2026-10-05 06:34:11', '2026-10-05 06:32:46', '2026-10-05 06:34:11', 'teacher', 2, 1, '2026-10-05 06:32:46'),
(5, 14, 16, 70.75, 2.00, 3.14, 'Fail', '9caf76f06d5e244e39b91fb7cdbf021d5011a970a0a823b788691d8560a2ceb6', '2026-10-05 12:44:37', '2026-10-05 12:44:29', '2026-10-05 12:44:37', 'teacher', 2, 1, '2026-10-05 12:44:29'),
(6, 15, 16, 77.35, 2.67, 3.39, 'Fail', '8d18bfb538b1654567c4503a9e8385f78a15ba63e2c3ad8cc9ae766b2635eb63', '2026-10-19 14:14:27', '2026-10-19 14:14:22', '2026-10-19 14:14:27', 'teacher', 2, 1, '2026-10-19 14:14:22'),
(8, 18, 19, 84.50, 3.67, 3.67, 'Pass', '031b7a72374571be658b9730cddf9e5120e6cbc50a141ef0b9faed65a0fb821b', '2026-11-10 14:18:32', '2026-11-10 14:18:32', '2026-11-10 14:18:32', 'manual', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `semester_result_audits`
--

CREATE TABLE `semester_result_audits` (
  `id` bigint UNSIGNED NOT NULL,
  `semester_result_id` bigint UNSIGNED NOT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `action` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `before` json DEFAULT NULL,
  `after` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `semester_result_audits`
--

INSERT INTO `semester_result_audits` (`id`, `semester_result_id`, `updated_by`, `action`, `before`, `after`, `created_at`, `updated_at`, `reason`) VALUES
(1, 1, 1, 'saved_and_published', '{\"items\": [{\"grade\": null, \"status\": \"Draft\", \"percentage\": null, \"grade_point\": null, \"obtained_marks\": null, \"mid_obtained_marks\": null, \"final_obtained_marks\": null, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 1}, {\"grade\": null, \"status\": \"Draft\", \"percentage\": null, \"grade_point\": null, \"obtained_marks\": null, \"mid_obtained_marks\": null, \"final_obtained_marks\": null, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 2}], \"summary\": {\"cgpa\": null, \"sgpa\": null, \"status\": \"Draft\", \"published_at\": null, \"semester_percentage\": null}}', '{\"items\": [{\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"95.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"95.00\", \"mid_obtained_marks\": \"28.00\", \"final_obtained_marks\": \"59.00\", \"attendance_obtained_marks\": \"8.00\", \"student_enrollment_course_id\": 1}, {\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"93.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"93.00\", \"mid_obtained_marks\": \"27.00\", \"final_obtained_marks\": \"57.00\", \"attendance_obtained_marks\": \"9.00\", \"student_enrollment_course_id\": 2}], \"summary\": {\"cgpa\": \"4.00\", \"sgpa\": \"4.00\", \"status\": \"Pass\", \"published_at\": \"2026-09-29T17:34:26.000000Z\", \"semester_percentage\": \"94.00\"}}', '2026-09-29 12:34:26', '2026-09-29 12:34:26', NULL),
(2, 1, 1, 'saved_and_published', '{\"items\": [{\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"95.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"95.00\", \"mid_obtained_marks\": \"28.00\", \"final_obtained_marks\": \"59.00\", \"attendance_obtained_marks\": \"8.00\", \"student_enrollment_course_id\": 1}, {\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"93.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"93.00\", \"mid_obtained_marks\": \"27.00\", \"final_obtained_marks\": \"57.00\", \"attendance_obtained_marks\": \"9.00\", \"student_enrollment_course_id\": 2}], \"summary\": {\"cgpa\": \"4.00\", \"sgpa\": \"4.00\", \"status\": \"Pass\", \"published_at\": \"2026-09-29T17:34:26.000000Z\", \"semester_percentage\": \"94.00\"}}', '{\"items\": [{\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"95.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"95.00\", \"mid_obtained_marks\": \"28.00\", \"final_obtained_marks\": \"59.00\", \"attendance_obtained_marks\": \"8.00\", \"student_enrollment_course_id\": 1}, {\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"93.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"93.00\", \"mid_obtained_marks\": \"27.00\", \"final_obtained_marks\": \"57.00\", \"attendance_obtained_marks\": \"9.00\", \"student_enrollment_course_id\": 2}], \"summary\": {\"cgpa\": \"4.00\", \"sgpa\": \"4.00\", \"status\": \"Pass\", \"published_at\": \"2026-09-29T17:34:26.000000Z\", \"semester_percentage\": \"94.00\"}}', '2026-10-01 13:31:16', '2026-10-01 13:31:16', NULL),
(3, 1, 1, 'saved_and_published', '{\"items\": [{\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"95.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"95.00\", \"mid_obtained_marks\": \"28.00\", \"final_obtained_marks\": \"59.00\", \"attendance_obtained_marks\": \"8.00\", \"student_enrollment_course_id\": 1}, {\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"93.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"93.00\", \"mid_obtained_marks\": \"27.00\", \"final_obtained_marks\": \"57.00\", \"attendance_obtained_marks\": \"9.00\", \"student_enrollment_course_id\": 2}], \"summary\": {\"cgpa\": \"4.00\", \"sgpa\": \"4.00\", \"status\": \"Pass\", \"published_at\": \"2026-09-29T17:34:26.000000Z\", \"semester_percentage\": \"94.00\"}}', '{\"items\": [{\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"95.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"95.00\", \"mid_obtained_marks\": \"28.00\", \"final_obtained_marks\": \"59.00\", \"attendance_obtained_marks\": \"8.00\", \"student_enrollment_course_id\": 1}, {\"grade\": \"A\", \"status\": \"Pass\", \"percentage\": \"93.00\", \"grade_point\": \"4.00\", \"obtained_marks\": \"93.00\", \"mid_obtained_marks\": \"27.00\", \"final_obtained_marks\": \"57.00\", \"attendance_obtained_marks\": \"9.00\", \"student_enrollment_course_id\": 2}], \"summary\": {\"cgpa\": \"4.00\", \"sgpa\": \"4.00\", \"status\": \"Pass\", \"published_at\": \"2026-09-29T17:34:26.000000Z\", \"semester_percentage\": \"94.00\"}}', '2026-10-01 13:31:22', '2026-10-01 13:31:22', NULL),
(4, 4, 1, 'semester_approved', NULL, '{\"id\": 4, \"cgpa\": null, \"sgpa\": \"3.90\", \"items\": [{\"id\": 7, \"grade\": \"A-\", \"status\": \"Pass\", \"course_id\": 4, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"83.39\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"CS501\", \"course_name\": \"Management\", \"final_marks\": null, \"grade_point\": \"3.70\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"83.39\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 83.39, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 5, \"final\": 40, \"midterm\": 20.39, \"assignment\": 8, \"attendance\": 10}, \"percentage\": 83.39, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 2}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"48.00\", \"component\": \"final\", \"assessment_id\": 5}, {\"title\": \"MD\", \"weight\": \"25.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"38.00\", \"obtained\": \"31.00\", \"component\": \"midterm\", \"assessment_id\": 4}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"5.00\", \"obtained\": \"5.00\", \"component\": \"quiz\", \"assessment_id\": 3}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 30}, \"offering_id\": 11, \"reviewed_at\": \"2026-10-03T18:21:50+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-03T18:17:49+00:00\", \"submitted_by\": 4, \"submission_id\": 1, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T14:10:39+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 1, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 30}, {\"id\": 8, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 15, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"92.28\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"DEMO-CS101\", \"course_name\": \"Demo Programming\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"92.28\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 92.28, \"attendance\": {\"marks\": 10, \"counts\": {\"excused\": 1, \"present\": 2}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 2}, \"components\": {\"final\": 46.15, \"midterm\": 27.63, \"assignment\": 8.5, \"attendance\": 10}, \"percentage\": 92.28, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 12}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"65.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 14}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"38.00\", \"obtained\": \"35.00\", \"component\": \"midterm\", \"assessment_id\": 13}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 31}, \"offering_id\": 12, \"reviewed_at\": \"2026-10-05T11:30:20+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T11:30:00+00:00\", \"submitted_by\": 3, \"submission_id\": 4, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:05+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 4, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 31}, {\"id\": 9, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 16, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"90.00\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"DEMO-CS102\", \"course_name\": \"Demo Mathematics\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"90.00\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"20.00\"}, {\"code\": \"quiz\", \"allocation\": \"10.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 90, \"attendance\": {\"marks\": 7.5, \"counts\": {\"absent\": 1, \"present\": 3}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 75, \"valid_sessions\": 4}, \"components\": {\"quiz\": 8.75, \"final\": 45, \"midterm\": 20, \"assignment\": 8.75, \"attendance\": 7.5}, \"percentage\": 90, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"assignment\", \"assessment_id\": 6}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 7}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"54.00\", \"component\": \"final\", \"assessment_id\": 11}, {\"title\": \"MID\", \"weight\": \"20.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"40.00\", \"obtained\": \"40.00\", \"component\": \"midterm\", \"assessment_id\": 10}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.50\", \"component\": \"quiz\", \"assessment_id\": 8}, {\"title\": \"Quiz 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 9}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 32}, \"offering_id\": 13, \"reviewed_at\": \"2026-10-03T18:40:10+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-03T18:39:37+00:00\", \"submitted_by\": 3, \"submission_id\": 3, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:52+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 3, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 32}], \"source\": \"teacher\", \"status\": \"Draft\", \"revision\": 1, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"reviewed_at\": \"2026-10-05T11:32:46.000000Z\", \"reviewed_by\": 1, \"published_at\": null, \"semester_percentage\": \"88.56\", \"student_semester_enrollment_id\": 13}', '2026-10-05 06:32:46', '2026-10-05 06:32:46', 'Semester Sheet Approved'),
(5, 4, 1, 'semester_published', '{\"id\": 4, \"cgpa\": null, \"sgpa\": \"3.90\", \"items\": [{\"id\": 7, \"grade\": \"A-\", \"status\": \"Pass\", \"course_id\": 4, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"83.39\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"CS501\", \"course_name\": \"Management\", \"final_marks\": null, \"grade_point\": \"3.70\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"83.39\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 83.39, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 5, \"final\": 40, \"midterm\": 20.39, \"assignment\": 8, \"attendance\": 10}, \"percentage\": 83.39, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 2}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"48.00\", \"component\": \"final\", \"assessment_id\": 5}, {\"title\": \"MD\", \"weight\": \"25.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"38.00\", \"obtained\": \"31.00\", \"component\": \"midterm\", \"assessment_id\": 4}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"5.00\", \"obtained\": \"5.00\", \"component\": \"quiz\", \"assessment_id\": 3}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 30}, \"offering_id\": 11, \"reviewed_at\": \"2026-10-03T18:21:50+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-03T18:17:49+00:00\", \"submitted_by\": 4, \"submission_id\": 1, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T14:10:39+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 1, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 30}, {\"id\": 8, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 15, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"92.28\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"DEMO-CS101\", \"course_name\": \"Demo Programming\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"92.28\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 92.28, \"attendance\": {\"marks\": 10, \"counts\": {\"excused\": 1, \"present\": 2}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 2}, \"components\": {\"final\": 46.15, \"midterm\": 27.63, \"assignment\": 8.5, \"attendance\": 10}, \"percentage\": 92.28, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 12}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"65.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 14}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"38.00\", \"obtained\": \"35.00\", \"component\": \"midterm\", \"assessment_id\": 13}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 31}, \"offering_id\": 12, \"reviewed_at\": \"2026-10-05T11:30:20+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T11:30:00+00:00\", \"submitted_by\": 3, \"submission_id\": 4, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:05+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 4, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 31}, {\"id\": 9, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 16, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"90.00\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"DEMO-CS102\", \"course_name\": \"Demo Mathematics\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"90.00\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"20.00\"}, {\"code\": \"quiz\", \"allocation\": \"10.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 90, \"attendance\": {\"marks\": 7.5, \"counts\": {\"absent\": 1, \"present\": 3}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 75, \"valid_sessions\": 4}, \"components\": {\"quiz\": 8.75, \"final\": 45, \"midterm\": 20, \"assignment\": 8.75, \"attendance\": 7.5}, \"percentage\": 90, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"assignment\", \"assessment_id\": 6}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 7}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"54.00\", \"component\": \"final\", \"assessment_id\": 11}, {\"title\": \"MID\", \"weight\": \"20.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"40.00\", \"obtained\": \"40.00\", \"component\": \"midterm\", \"assessment_id\": 10}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.50\", \"component\": \"quiz\", \"assessment_id\": 8}, {\"title\": \"Quiz 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 9}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 32}, \"offering_id\": 13, \"reviewed_at\": \"2026-10-03T18:40:10+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-03T18:39:37+00:00\", \"submitted_by\": 3, \"submission_id\": 3, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:52+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 3, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 32}], \"source\": \"teacher\", \"status\": \"Draft\", \"revision\": 1, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"reviewed_at\": \"2026-10-05T11:32:46.000000Z\", \"reviewed_by\": 1, \"published_at\": null, \"semester_percentage\": \"88.56\", \"student_semester_enrollment_id\": 13}', '{\"id\": 4, \"cgpa\": \"3.90\", \"sgpa\": \"3.90\", \"items\": [{\"id\": 7, \"grade\": \"A-\", \"status\": \"Pass\", \"course_id\": 4, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"83.39\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"CS501\", \"course_name\": \"Management\", \"final_marks\": null, \"grade_point\": \"3.70\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"83.39\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 83.39, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 5, \"final\": 40, \"midterm\": 20.39, \"assignment\": 8, \"attendance\": 10}, \"percentage\": 83.39, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 2}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"48.00\", \"component\": \"final\", \"assessment_id\": 5}, {\"title\": \"MD\", \"weight\": \"25.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"38.00\", \"obtained\": \"31.00\", \"component\": \"midterm\", \"assessment_id\": 4}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"5.00\", \"obtained\": \"5.00\", \"component\": \"quiz\", \"assessment_id\": 3}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 30}, \"offering_id\": 11, \"reviewed_at\": \"2026-10-03T18:21:50+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-03T18:17:49+00:00\", \"submitted_by\": 4, \"submission_id\": 1, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T14:10:39+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 1, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 30}, {\"id\": 8, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 15, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"92.28\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"DEMO-CS101\", \"course_name\": \"Demo Programming\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"92.28\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 92.28, \"attendance\": {\"marks\": 10, \"counts\": {\"excused\": 1, \"present\": 2}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 2}, \"components\": {\"final\": 46.15, \"midterm\": 27.63, \"assignment\": 8.5, \"attendance\": 10}, \"percentage\": 92.28, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 12}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"65.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 14}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"38.00\", \"obtained\": \"35.00\", \"component\": \"midterm\", \"assessment_id\": 13}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 31}, \"offering_id\": 12, \"reviewed_at\": \"2026-10-05T11:30:20+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T11:30:00+00:00\", \"submitted_by\": 3, \"submission_id\": 4, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:05+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 4, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 31}, {\"id\": 9, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 16, \"mid_marks\": null, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"percentage\": \"90.00\", \"updated_at\": \"2026-10-05T11:32:46.000000Z\", \"course_code\": \"DEMO-CS102\", \"course_name\": \"Demo Mathematics\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"90.00\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 4, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"20.00\"}, {\"code\": \"quiz\", \"allocation\": \"10.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 90, \"attendance\": {\"marks\": 7.5, \"counts\": {\"absent\": 1, \"present\": 3}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 75, \"valid_sessions\": 4}, \"components\": {\"quiz\": 8.75, \"final\": 45, \"midterm\": 20, \"assignment\": 8.75, \"attendance\": 7.5}, \"percentage\": 90, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"assignment\", \"assessment_id\": 6}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 7}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"54.00\", \"component\": \"final\", \"assessment_id\": 11}, {\"title\": \"MID\", \"weight\": \"20.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"40.00\", \"obtained\": \"40.00\", \"component\": \"midterm\", \"assessment_id\": 10}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.50\", \"component\": \"quiz\", \"assessment_id\": 8}, {\"title\": \"Quiz 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 9}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 32}, \"offering_id\": 13, \"reviewed_at\": \"2026-10-03T18:40:10+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-03T18:39:37+00:00\", \"submitted_by\": 3, \"submission_id\": 3, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:52+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 3, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 32}], \"source\": \"teacher\", \"status\": \"Pass\", \"revision\": 2, \"created_at\": \"2026-10-05T11:32:46.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-05T11:34:11.000000Z\", \"reviewed_at\": \"2026-10-05T11:32:46.000000Z\", \"reviewed_by\": 1, \"published_at\": \"2026-10-05T11:34:11.000000Z\", \"semester_percentage\": \"88.56\", \"student_semester_enrollment_id\": 13}', '2026-10-05 06:34:11', '2026-10-05 06:34:11', 'Published the approved semester sheet.'),
(6, 5, 1, 'semester_approved', NULL, '{\"id\": 5, \"cgpa\": null, \"sgpa\": \"2.00\", \"items\": [{\"id\": 11, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 11, \"mid_marks\": null, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"percentage\": \"97.00\", \"updated_at\": \"2026-10-05T17:44:29.000000Z\", \"course_code\": \"IT401\", \"course_name\": \"Computer Networks & Security\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"97.00\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 5, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"5.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 97, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 50, \"midterm\": 28.5, \"assignment\": 4, \"attendance\": 10}, \"percentage\": 97, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 18}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"60.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 21}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 20}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 19}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 33}, \"offering_id\": 25, \"reviewed_at\": \"2026-10-05T17:41:54+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T17:38:56+00:00\", \"submitted_by\": 4, \"submission_id\": 6, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:52+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 6, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 33}, {\"id\": 10, \"grade\": \"F\", \"status\": \"Fail\", \"course_id\": 5, \"mid_marks\": null, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"percentage\": \"44.50\", \"updated_at\": \"2026-10-05T17:44:29.000000Z\", \"course_code\": \"MTH101\", \"course_name\": \"Intro To Mathematics\", \"final_marks\": null, \"grade_point\": \"0.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"44.50\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 5, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 44.5, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 22.5, \"midterm\": 10, \"assignment\": 2, \"attendance\": 10}, \"percentage\": 44.5, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"2.00\", \"component\": \"assignment\", \"assessment_id\": 15}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"18.00\", \"component\": \"final\", \"assessment_id\": 17}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"30.00\", \"obtained\": \"10.00\", \"component\": \"midterm\", \"assessment_id\": 16}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 34}, \"offering_id\": 24, \"reviewed_at\": \"2026-10-05T17:42:28+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T17:34:24+00:00\", \"submitted_by\": 3, \"submission_id\": 5, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:21+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 5, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 34}], \"source\": \"teacher\", \"status\": \"Draft\", \"revision\": 1, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-05T17:44:29.000000Z\", \"reviewed_at\": \"2026-10-05T17:44:29.000000Z\", \"reviewed_by\": 1, \"published_at\": null, \"semester_percentage\": \"70.75\", \"student_semester_enrollment_id\": 14}', '2026-10-05 12:44:29', '2026-10-05 12:44:29', 'Semester Sheet Approved');
INSERT INTO `semester_result_audits` (`id`, `semester_result_id`, `updated_by`, `action`, `before`, `after`, `created_at`, `updated_at`, `reason`) VALUES
(7, 5, 1, 'semester_published', '{\"id\": 5, \"cgpa\": null, \"sgpa\": \"2.00\", \"items\": [{\"id\": 11, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 11, \"mid_marks\": null, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"percentage\": \"97.00\", \"updated_at\": \"2026-10-05T17:44:29.000000Z\", \"course_code\": \"IT401\", \"course_name\": \"Computer Networks & Security\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"97.00\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 5, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"5.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 97, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 50, \"midterm\": 28.5, \"assignment\": 4, \"attendance\": 10}, \"percentage\": 97, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 18}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"60.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 21}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 20}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 19}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 33}, \"offering_id\": 25, \"reviewed_at\": \"2026-10-05T17:41:54+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T17:38:56+00:00\", \"submitted_by\": 4, \"submission_id\": 6, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:52+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 6, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 33}, {\"id\": 10, \"grade\": \"F\", \"status\": \"Fail\", \"course_id\": 5, \"mid_marks\": null, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"percentage\": \"44.50\", \"updated_at\": \"2026-10-05T17:44:29.000000Z\", \"course_code\": \"MTH101\", \"course_name\": \"Intro To Mathematics\", \"final_marks\": null, \"grade_point\": \"0.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"44.50\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 5, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 44.5, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 22.5, \"midterm\": 10, \"assignment\": 2, \"attendance\": 10}, \"percentage\": 44.5, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"2.00\", \"component\": \"assignment\", \"assessment_id\": 15}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"18.00\", \"component\": \"final\", \"assessment_id\": 17}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"30.00\", \"obtained\": \"10.00\", \"component\": \"midterm\", \"assessment_id\": 16}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 34}, \"offering_id\": 24, \"reviewed_at\": \"2026-10-05T17:42:28+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T17:34:24+00:00\", \"submitted_by\": 3, \"submission_id\": 5, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:21+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 5, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 34}], \"source\": \"teacher\", \"status\": \"Draft\", \"revision\": 1, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-05T17:44:29.000000Z\", \"reviewed_at\": \"2026-10-05T17:44:29.000000Z\", \"reviewed_by\": 1, \"published_at\": null, \"semester_percentage\": \"70.75\", \"student_semester_enrollment_id\": 14}', '{\"id\": 5, \"cgpa\": \"3.14\", \"sgpa\": \"2.00\", \"items\": [{\"id\": 11, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 11, \"mid_marks\": null, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"percentage\": \"97.00\", \"updated_at\": \"2026-10-05T17:44:29.000000Z\", \"course_code\": \"IT401\", \"course_name\": \"Computer Networks & Security\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"97.00\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 5, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"5.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 97, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 50, \"midterm\": 28.5, \"assignment\": 4, \"attendance\": 10}, \"percentage\": 97, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 18}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"60.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 21}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 20}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 19}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 33}, \"offering_id\": 25, \"reviewed_at\": \"2026-10-05T17:41:54+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T17:38:56+00:00\", \"submitted_by\": 4, \"submission_id\": 6, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:52+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 6, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 33}, {\"id\": 10, \"grade\": \"F\", \"status\": \"Fail\", \"course_id\": 5, \"mid_marks\": null, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"percentage\": \"44.50\", \"updated_at\": \"2026-10-05T17:44:29.000000Z\", \"course_code\": \"MTH101\", \"course_name\": \"Intro To Mathematics\", \"final_marks\": null, \"grade_point\": \"0.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"44.50\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 5, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 44.5, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 22.5, \"midterm\": 10, \"assignment\": 2, \"attendance\": 10}, \"percentage\": 44.5, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"2.00\", \"component\": \"assignment\", \"assessment_id\": 15}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"18.00\", \"component\": \"final\", \"assessment_id\": 17}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"30.00\", \"obtained\": \"10.00\", \"component\": \"midterm\", \"assessment_id\": 16}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 34}, \"offering_id\": 24, \"reviewed_at\": \"2026-10-05T17:42:28+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T17:34:24+00:00\", \"submitted_by\": 3, \"submission_id\": 5, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:21+00:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 5, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 34}], \"source\": \"teacher\", \"status\": \"Fail\", \"revision\": 2, \"created_at\": \"2026-10-05T17:44:29.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-05T17:44:37.000000Z\", \"reviewed_at\": \"2026-10-05T17:44:29.000000Z\", \"reviewed_by\": 1, \"published_at\": \"2026-10-05T17:44:37.000000Z\", \"semester_percentage\": \"70.75\", \"student_semester_enrollment_id\": 14}', '2026-10-05 12:44:37', '2026-10-05 12:44:37', 'Published the approved semester sheet.'),
(8, 6, 1, 'semester_approved', NULL, '{\"id\": 6, \"cgpa\": null, \"sgpa\": \"2.67\", \"items\": [{\"id\": 13, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 12, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"93.17\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"BBA101\", \"course_name\": \"Principles of Management\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"93.17\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 93.17, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 46.67, \"midterm\": 23.75, \"assignment\": 8.25, \"attendance\": 10}, \"percentage\": 93.17, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 23}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 25}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-07\", \"maximum\": \"30.00\", \"obtained\": \"28.00\", \"component\": \"final\", \"assessment_id\": 26}, {\"title\": \"MID\", \"weight\": \"25.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 24}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 22}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 35}, \"offering_id\": 26, \"reviewed_at\": \"2026-10-08T17:44:00+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-08T16:32:17+05:00\", \"submitted_by\": 4, \"submission_id\": 7, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-06T13:37:48+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 7, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 35}, {\"id\": 14, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 17, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"95.63\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"DEMO-CS103\", \"course_name\": \"Practical Lab\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"95.63\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"60.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 95.63, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 57, \"midterm\": 28.63, \"attendance\": 10}, \"percentage\": 95.63, \"student_id\": 16, \"assessments\": [{\"title\": \"Final\", \"weight\": \"60.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"final\", \"assessment_id\": 28}, {\"title\": \"MID\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"27.00\", \"obtained\": \"26.00\", \"component\": \"midterm\", \"assessment_id\": 27}, {\"title\": \"MID 2\", \"weight\": \"20.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"20.00\", \"obtained\": \"19.00\", \"component\": \"midterm\", \"assessment_id\": 29}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 36}, \"offering_id\": 27, \"reviewed_at\": \"2026-10-19T18:40:39+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-19T18:40:18+05:00\", \"submitted_by\": 3, \"submission_id\": 8, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T18:15:54+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 8, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 36}, {\"id\": 12, \"grade\": \"F\", \"status\": \"Fail\", \"course_id\": 5, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"43.25\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"MTH101\", \"course_name\": \"Intro To Mathematics\", \"final_marks\": null, \"grade_point\": \"0.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"43.25\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 43.25, \"attendance\": {\"marks\": 0, \"counts\": {\"absent\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 0, \"valid_sessions\": 1}, \"components\": {\"final\": 21.25, \"midterm\": 12, \"assignment\": 10, \"attendance\": 0}, \"percentage\": 43.25, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"10.00\", \"obtained\": \"10.00\", \"component\": \"assignment\", \"assessment_id\": 30}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"17.00\", \"component\": \"final\", \"assessment_id\": 32}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"30.00\", \"obtained\": \"12.00\", \"component\": \"midterm\", \"assessment_id\": 31}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 37}, \"offering_id\": 28, \"reviewed_at\": \"2026-10-19T19:07:16+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-19T19:06:35+05:00\", \"submitted_by\": 3, \"submission_id\": 9, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T17:49:26+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 9, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 37}], \"source\": \"teacher\", \"status\": \"Draft\", \"revision\": 1, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"reviewed_at\": \"2026-10-19T14:14:22.000000Z\", \"reviewed_by\": 1, \"published_at\": null, \"semester_percentage\": \"77.35\", \"student_semester_enrollment_id\": 15}', '2026-10-19 14:14:22', '2026-10-19 14:14:22', '3rd semester Approved'),
(9, 6, 1, 'semester_published', '{\"id\": 6, \"cgpa\": null, \"sgpa\": \"2.67\", \"items\": [{\"id\": 13, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 12, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"93.17\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"BBA101\", \"course_name\": \"Principles of Management\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"93.17\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 93.17, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 46.67, \"midterm\": 23.75, \"assignment\": 8.25, \"attendance\": 10}, \"percentage\": 93.17, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 23}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 25}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-07\", \"maximum\": \"30.00\", \"obtained\": \"28.00\", \"component\": \"final\", \"assessment_id\": 26}, {\"title\": \"MID\", \"weight\": \"25.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 24}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 22}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 35}, \"offering_id\": 26, \"reviewed_at\": \"2026-10-08T17:44:00+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-08T16:32:17+05:00\", \"submitted_by\": 4, \"submission_id\": 7, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-06T13:37:48+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 7, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 35}, {\"id\": 14, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 17, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"95.63\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"DEMO-CS103\", \"course_name\": \"Practical Lab\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"95.63\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"60.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 95.63, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 57, \"midterm\": 28.63, \"attendance\": 10}, \"percentage\": 95.63, \"student_id\": 16, \"assessments\": [{\"title\": \"Final\", \"weight\": \"60.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"final\", \"assessment_id\": 28}, {\"title\": \"MID\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"27.00\", \"obtained\": \"26.00\", \"component\": \"midterm\", \"assessment_id\": 27}, {\"title\": \"MID 2\", \"weight\": \"20.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"20.00\", \"obtained\": \"19.00\", \"component\": \"midterm\", \"assessment_id\": 29}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 36}, \"offering_id\": 27, \"reviewed_at\": \"2026-10-19T18:40:39+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-19T18:40:18+05:00\", \"submitted_by\": 3, \"submission_id\": 8, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T18:15:54+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 8, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 36}, {\"id\": 12, \"grade\": \"F\", \"status\": \"Fail\", \"course_id\": 5, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"43.25\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"MTH101\", \"course_name\": \"Intro To Mathematics\", \"final_marks\": null, \"grade_point\": \"0.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"43.25\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 43.25, \"attendance\": {\"marks\": 0, \"counts\": {\"absent\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 0, \"valid_sessions\": 1}, \"components\": {\"final\": 21.25, \"midterm\": 12, \"assignment\": 10, \"attendance\": 0}, \"percentage\": 43.25, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"10.00\", \"obtained\": \"10.00\", \"component\": \"assignment\", \"assessment_id\": 30}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"17.00\", \"component\": \"final\", \"assessment_id\": 32}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"30.00\", \"obtained\": \"12.00\", \"component\": \"midterm\", \"assessment_id\": 31}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 37}, \"offering_id\": 28, \"reviewed_at\": \"2026-10-19T19:07:16+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-19T19:06:35+05:00\", \"submitted_by\": 3, \"submission_id\": 9, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T17:49:26+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 9, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 37}], \"source\": \"teacher\", \"status\": \"Draft\", \"revision\": 1, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"reviewed_at\": \"2026-10-19T14:14:22.000000Z\", \"reviewed_by\": 1, \"published_at\": null, \"semester_percentage\": \"77.35\", \"student_semester_enrollment_id\": 15}', '{\"id\": 6, \"cgpa\": \"3.39\", \"sgpa\": \"2.67\", \"items\": [{\"id\": 13, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 12, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"93.17\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"BBA101\", \"course_name\": \"Principles of Management\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"93.17\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 93.17, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 46.67, \"midterm\": 23.75, \"assignment\": 8.25, \"attendance\": 10}, \"percentage\": 93.17, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 23}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 25}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-07\", \"maximum\": \"30.00\", \"obtained\": \"28.00\", \"component\": \"final\", \"assessment_id\": 26}, {\"title\": \"MID\", \"weight\": \"25.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 24}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 22}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 35}, \"offering_id\": 26, \"reviewed_at\": \"2026-10-08T17:44:00+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-08T16:32:17+05:00\", \"submitted_by\": 4, \"submission_id\": 7, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-06T13:37:48+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 7, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 35}, {\"id\": 14, \"grade\": \"A\", \"status\": \"Pass\", \"course_id\": 17, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"95.63\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"DEMO-CS103\", \"course_name\": \"Practical Lab\", \"final_marks\": null, \"grade_point\": \"4.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"95.63\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"60.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 95.63, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 57, \"midterm\": 28.63, \"attendance\": 10}, \"percentage\": 95.63, \"student_id\": 16, \"assessments\": [{\"title\": \"Final\", \"weight\": \"60.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"final\", \"assessment_id\": 28}, {\"title\": \"MID\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"27.00\", \"obtained\": \"26.00\", \"component\": \"midterm\", \"assessment_id\": 27}, {\"title\": \"MID 2\", \"weight\": \"20.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"20.00\", \"obtained\": \"19.00\", \"component\": \"midterm\", \"assessment_id\": 29}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 36}, \"offering_id\": 27, \"reviewed_at\": \"2026-10-19T18:40:39+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-19T18:40:18+05:00\", \"submitted_by\": 3, \"submission_id\": 8, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T18:15:54+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 8, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 36}, {\"id\": 12, \"grade\": \"F\", \"status\": \"Fail\", \"course_id\": 5, \"mid_marks\": null, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"percentage\": \"43.25\", \"updated_at\": \"2026-10-19T14:14:22.000000Z\", \"course_code\": \"MTH101\", \"course_name\": \"Intro To Mathematics\", \"final_marks\": null, \"grade_point\": \"0.00\", \"total_marks\": 100, \"credit_hours\": \"3.0\", \"obtained_marks\": \"43.25\", \"attendance_marks\": null, \"mid_obtained_marks\": null, \"semester_result_id\": 6, \"assessment_snapshot\": {\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 43.25, \"attendance\": {\"marks\": 0, \"counts\": {\"absent\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 0, \"valid_sessions\": 1}, \"components\": {\"final\": 21.25, \"midterm\": 12, \"assignment\": 10, \"attendance\": 0}, \"percentage\": 43.25, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"10.00\", \"obtained\": \"10.00\", \"component\": \"assignment\", \"assessment_id\": 30}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"17.00\", \"component\": \"final\", \"assessment_id\": 32}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"30.00\", \"obtained\": \"12.00\", \"component\": \"midterm\", \"assessment_id\": 31}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 37}, \"offering_id\": 28, \"reviewed_at\": \"2026-10-19T19:07:16+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-19T19:06:35+05:00\", \"submitted_by\": 3, \"submission_id\": 9, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T17:49:26+05:00\"}, \"final_obtained_marks\": null, \"assessment_submission_id\": 9, \"attendance_obtained_marks\": null, \"student_enrollment_course_id\": 37}], \"source\": \"teacher\", \"status\": \"Fail\", \"revision\": 2, \"created_at\": \"2026-10-19T14:14:22.000000Z\", \"student_id\": 16, \"updated_at\": \"2026-10-19T14:14:27.000000Z\", \"reviewed_at\": \"2026-10-19T14:14:22.000000Z\", \"reviewed_by\": 1, \"published_at\": \"2026-10-19T14:14:27.000000Z\", \"semester_percentage\": \"77.35\", \"student_semester_enrollment_id\": 15}', '2026-10-19 14:14:27', '2026-10-19 14:14:27', 'Published the approved semester sheet.');

-- --------------------------------------------------------

--
-- Table structure for table `semester_result_items`
--

CREATE TABLE `semester_result_items` (
  `id` bigint UNSIGNED NOT NULL,
  `semester_result_id` bigint UNSIGNED NOT NULL,
  `student_enrollment_course_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `course_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credit_hours` decimal(4,1) NOT NULL,
  `total_marks` int UNSIGNED NOT NULL,
  `attendance_marks` int UNSIGNED DEFAULT NULL,
  `mid_marks` int UNSIGNED DEFAULT NULL,
  `final_marks` int UNSIGNED DEFAULT NULL,
  `obtained_marks` decimal(6,2) DEFAULT NULL,
  `attendance_obtained_marks` decimal(6,2) DEFAULT NULL,
  `mid_obtained_marks` decimal(6,2) DEFAULT NULL,
  `final_obtained_marks` decimal(6,2) DEFAULT NULL,
  `percentage` decimal(5,2) DEFAULT NULL,
  `grade` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grade_point` decimal(3,2) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `assessment_submission_id` bigint UNSIGNED DEFAULT NULL,
  `assessment_snapshot` json DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `semester_result_items`
--

INSERT INTO `semester_result_items` (`id`, `semester_result_id`, `student_enrollment_course_id`, `course_id`, `course_code`, `course_name`, `credit_hours`, `total_marks`, `attendance_marks`, `mid_marks`, `final_marks`, `obtained_marks`, `attendance_obtained_marks`, `mid_obtained_marks`, `final_obtained_marks`, `percentage`, `grade`, `grade_point`, `status`, `created_at`, `updated_at`, `assessment_submission_id`, `assessment_snapshot`) VALUES
(1, 1, 1, 2, 'CS101', 'Intro To Computing', 3.0, 100, 10, 30, 60, 95.00, 8.00, 28.00, 59.00, 95.00, 'A', 4.00, 'Pass', '2026-09-29 09:09:42', '2026-09-29 12:34:26', NULL, NULL),
(2, 1, 2, 3, 'CS102', 'Intro To Computer', 3.0, 100, 10, 30, 60, 93.00, 9.00, 27.00, 57.00, 93.00, 'A', 4.00, 'Pass', '2026-09-29 09:09:42', '2026-09-29 12:34:26', NULL, NULL),
(3, 2, 5, 2, 'CS101', 'Intro To Computing', 3.0, 100, 15, 25, 60, 97.00, 15.00, 23.00, 59.00, 97.00, 'A', 4.00, 'Pass', '2026-09-29 12:44:56', '2026-09-29 12:44:56', NULL, NULL),
(4, 2, 6, 3, 'CS102', 'Intro To Computer', 3.0, 100, 10, 30, 60, 96.00, 9.00, 27.00, 60.00, 96.00, 'A', 4.00, 'Pass', '2026-09-29 12:44:56', '2026-09-29 12:44:56', NULL, NULL),
(5, 3, 8, 7, 'CS201', 'Data Structures & Algorithms', 3.0, 100, 10, 30, 60, 69.00, 9.00, 20.00, 40.00, 69.00, 'B-', 2.70, 'Pass', '2026-09-29 13:48:45', '2026-09-29 13:48:45', NULL, NULL),
(6, 3, 9, 12, 'BBA101', 'Principles of Management', 3.0, 100, 10, 30, 60, 69.00, 9.00, 20.00, 40.00, 69.00, 'B-', 2.70, 'Pass', '2026-09-29 13:48:45', '2026-09-29 13:48:45', NULL, NULL),
(7, 4, 30, 4, 'CS501', 'Management', 3.0, 100, NULL, NULL, NULL, 83.39, NULL, NULL, NULL, 83.39, 'A-', 3.70, 'Pass', '2026-10-05 06:32:46', '2026-10-05 06:32:46', 1, '{\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 83.39, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 5, \"final\": 40, \"midterm\": 20.39, \"assignment\": 8, \"attendance\": 10}, \"percentage\": 83.39, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 2}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"48.00\", \"component\": \"final\", \"assessment_id\": 5}, {\"title\": \"MD\", \"weight\": \"25.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"38.00\", \"obtained\": \"31.00\", \"component\": \"midterm\", \"assessment_id\": 4}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"5.00\", \"obtained\": \"5.00\", \"component\": \"quiz\", \"assessment_id\": 3}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 30}, \"offering_id\": 11, \"reviewed_at\": \"2026-10-03T18:21:50+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-03T18:17:49+00:00\", \"submitted_by\": 4, \"submission_id\": 1, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T14:10:39+00:00\"}'),
(8, 4, 31, 15, 'DEMO-CS101', 'Demo Programming', 3.0, 100, NULL, NULL, NULL, 92.28, NULL, NULL, NULL, 92.28, 'A', 4.00, 'Pass', '2026-10-05 06:32:46', '2026-10-05 06:32:46', 4, '{\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 92.28, \"attendance\": {\"marks\": 10, \"counts\": {\"excused\": 1, \"present\": 2}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 2}, \"components\": {\"final\": 46.15, \"midterm\": 27.63, \"assignment\": 8.5, \"attendance\": 10}, \"percentage\": 92.28, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 12}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"65.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 14}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"38.00\", \"obtained\": \"35.00\", \"component\": \"midterm\", \"assessment_id\": 13}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 31}, \"offering_id\": 12, \"reviewed_at\": \"2026-10-05T11:30:20+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T11:30:00+00:00\", \"submitted_by\": 3, \"submission_id\": 4, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:05+00:00\"}'),
(9, 4, 32, 16, 'DEMO-CS102', 'Demo Mathematics', 3.0, 100, NULL, NULL, NULL, 90.00, NULL, NULL, NULL, 90.00, 'A', 4.00, 'Pass', '2026-10-05 06:32:46', '2026-10-05 06:32:46', 3, '{\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"20.00\"}, {\"code\": \"quiz\", \"allocation\": \"10.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 90, \"attendance\": {\"marks\": 7.5, \"counts\": {\"absent\": 1, \"present\": 3}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 75, \"valid_sessions\": 4}, \"components\": {\"quiz\": 8.75, \"final\": 45, \"midterm\": 20, \"assignment\": 8.75, \"attendance\": 7.5}, \"percentage\": 90, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"assignment\", \"assessment_id\": 6}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 7}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"60.00\", \"obtained\": \"54.00\", \"component\": \"final\", \"assessment_id\": 11}, {\"title\": \"MID\", \"weight\": \"20.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"40.00\", \"obtained\": \"40.00\", \"component\": \"midterm\", \"assessment_id\": 10}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"8.50\", \"component\": \"quiz\", \"assessment_id\": 8}, {\"title\": \"Quiz 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-03\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 9}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 13, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 32}, \"offering_id\": 13, \"reviewed_at\": \"2026-10-03T18:40:10+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-03T18:39:37+00:00\", \"submitted_by\": 3, \"submission_id\": 3, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 3, \"scheme_approved_at\": \"2026-10-03T18:30:52+00:00\"}'),
(10, 5, 34, 5, 'MTH101', 'Intro To Mathematics', 3.0, 100, NULL, NULL, NULL, 44.50, NULL, NULL, NULL, 44.50, 'F', 0.00, 'Fail', '2026-10-05 12:44:29', '2026-10-05 12:44:29', 5, '{\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 44.5, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 22.5, \"midterm\": 10, \"assignment\": 2, \"attendance\": 10}, \"percentage\": 44.5, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"2.00\", \"component\": \"assignment\", \"assessment_id\": 15}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"18.00\", \"component\": \"final\", \"assessment_id\": 17}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"30.00\", \"obtained\": \"10.00\", \"component\": \"midterm\", \"assessment_id\": 16}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 34}, \"offering_id\": 24, \"reviewed_at\": \"2026-10-05T17:42:28+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T17:34:24+00:00\", \"submitted_by\": 3, \"submission_id\": 5, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:21+00:00\"}'),
(11, 5, 33, 11, 'IT401', 'Computer Networks & Security', 3.0, 100, NULL, NULL, NULL, 97.00, NULL, NULL, NULL, 97.00, 'A', 4.00, 'Pass', '2026-10-05 12:44:29', '2026-10-05 12:44:29', 6, '{\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"5.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 97, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 50, \"midterm\": 28.5, \"assignment\": 4, \"attendance\": 10}, \"percentage\": 97, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment No 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 18}, {\"title\": \"FINAL\", \"weight\": \"50.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"60.00\", \"obtained\": \"60.00\", \"component\": \"final\", \"assessment_id\": 21}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 20}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-05\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 19}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 14, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 33}, \"offering_id\": 25, \"reviewed_at\": \"2026-10-05T17:41:54+00:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-05T17:38:56+00:00\", \"submitted_by\": 4, \"submission_id\": 6, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 4, \"scheme_approved_at\": \"2026-10-05T17:24:52+00:00\"}'),
(12, 6, 37, 5, 'MTH101', 'Intro To Mathematics', 3.0, 100, NULL, NULL, NULL, 43.25, NULL, NULL, NULL, 43.25, 'F', 0.00, 'Fail', '2026-10-19 14:14:22', '2026-10-19 14:14:22', 9, '{\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 43.25, \"attendance\": {\"marks\": 0, \"counts\": {\"absent\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 0, \"valid_sessions\": 1}, \"components\": {\"final\": 21.25, \"midterm\": 12, \"assignment\": 10, \"attendance\": 0}, \"percentage\": 43.25, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"10.00\", \"obtained\": \"10.00\", \"component\": \"assignment\", \"assessment_id\": 30}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"17.00\", \"component\": \"final\", \"assessment_id\": 32}, {\"title\": \"MID\", \"weight\": \"30.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"30.00\", \"obtained\": \"12.00\", \"component\": \"midterm\", \"assessment_id\": 31}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 37}, \"offering_id\": 28, \"reviewed_at\": \"2026-10-19T19:07:16+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-19T19:06:35+05:00\", \"submitted_by\": 3, \"submission_id\": 9, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T17:49:26+05:00\"}'),
(13, 6, 35, 12, 'BBA101', 'Principles of Management', 3.0, 100, NULL, NULL, NULL, 93.17, NULL, NULL, NULL, 93.17, 'A', 4.00, 'Pass', '2026-10-19 14:14:22', '2026-10-19 14:14:22', 7, '{\"scheme\": [{\"code\": \"assignment\", \"allocation\": \"10.00\"}, {\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"50.00\"}, {\"code\": \"midterm\", \"allocation\": \"25.00\"}, {\"code\": \"quiz\", \"allocation\": \"5.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 93.17, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"quiz\": 4.5, \"final\": 46.67, \"midterm\": 23.75, \"assignment\": 8.25, \"attendance\": 10}, \"percentage\": 93.17, \"student_id\": 16, \"assessments\": [{\"title\": \"Assignment 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"20.00\", \"obtained\": \"17.00\", \"component\": \"assignment\", \"assessment_id\": 23}, {\"title\": \"Assignment 2\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"8.00\", \"component\": \"assignment\", \"assessment_id\": 25}, {\"title\": \"Final\", \"weight\": \"50.00\", \"held_on\": \"2026-10-07\", \"maximum\": \"30.00\", \"obtained\": \"28.00\", \"component\": \"final\", \"assessment_id\": 26}, {\"title\": \"MID\", \"weight\": \"25.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"midterm\", \"assessment_id\": 24}, {\"title\": \"Quiz 1\", \"weight\": \"5.00\", \"held_on\": \"2026-10-06\", \"maximum\": \"10.00\", \"obtained\": \"9.00\", \"component\": \"quiz\", \"assessment_id\": 22}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 35}, \"offering_id\": 26, \"reviewed_at\": \"2026-10-08T17:44:00+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-08T16:32:17+05:00\", \"submitted_by\": 4, \"submission_id\": 7, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-06T13:37:48+05:00\"}'),
(14, 6, 36, 17, 'DEMO-CS103', 'Practical Lab', 3.0, 100, NULL, NULL, NULL, 95.63, NULL, NULL, NULL, 95.63, 'A', 4.00, 'Pass', '2026-10-19 14:14:22', '2026-10-19 14:14:22', 8, '{\"scheme\": [{\"code\": \"attendance\", \"allocation\": \"10.00\"}, {\"code\": \"final\", \"allocation\": \"60.00\"}, {\"code\": \"midterm\", \"allocation\": \"30.00\"}], \"student\": {\"maximum\": 100, \"obtained\": 95.63, \"attendance\": {\"marks\": 10, \"counts\": {\"present\": 1}, \"policy\": {\"late_credit\": 0.5, \"absent_credit\": 0, \"present_credit\": 1, \"excused_excluded\": true}, \"maximum\": 10, \"percentage\": 100, \"valid_sessions\": 1}, \"components\": {\"final\": 57, \"midterm\": 28.63, \"attendance\": 10}, \"percentage\": 95.63, \"student_id\": 16, \"assessments\": [{\"title\": \"Final\", \"weight\": \"60.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"40.00\", \"obtained\": \"38.00\", \"component\": \"final\", \"assessment_id\": 28}, {\"title\": \"MID\", \"weight\": \"10.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"27.00\", \"obtained\": \"26.00\", \"component\": \"midterm\", \"assessment_id\": 27}, {\"title\": \"MID 2\", \"weight\": \"20.00\", \"held_on\": \"2026-10-19\", \"maximum\": \"20.00\", \"obtained\": \"19.00\", \"component\": \"midterm\", \"assessment_id\": 29}], \"credit_hours\": \"3.0\", \"student_name\": \"Dawood\", \"enrollment_id\": 15, \"registration_no\": \"REG-2026-0016\", \"student_enrollment_course_id\": 36}, \"offering_id\": 27, \"reviewed_at\": \"2026-10-19T18:40:39+05:00\", \"reviewed_by\": 1, \"submitted_at\": \"2026-10-19T18:40:18+05:00\", \"submitted_by\": 3, \"submission_id\": 8, \"grading_policy\": {\"grade_scale\": [{\"grade\": \"A\", \"status\": \"Pass\", \"grade_point\": 4, \"minimum_percentage\": 85}, {\"grade\": \"A-\", \"status\": \"Pass\", \"grade_point\": 3.7, \"minimum_percentage\": 80}, {\"grade\": \"B+\", \"status\": \"Pass\", \"grade_point\": 3.3, \"minimum_percentage\": 75}, {\"grade\": \"B\", \"status\": \"Pass\", \"grade_point\": 3, \"minimum_percentage\": 70}, {\"grade\": \"B-\", \"status\": \"Pass\", \"grade_point\": 2.7, \"minimum_percentage\": 65}, {\"grade\": \"C+\", \"status\": \"Pass\", \"grade_point\": 2.3, \"minimum_percentage\": 61}, {\"grade\": \"C\", \"status\": \"Pass\", \"grade_point\": 2, \"minimum_percentage\": 58}, {\"grade\": \"C-\", \"status\": \"Pass\", \"grade_point\": 1.7, \"minimum_percentage\": 55}, {\"grade\": \"D\", \"status\": \"Pass\", \"grade_point\": 1, \"minimum_percentage\": 50}, {\"grade\": \"F\", \"status\": \"Fail\", \"grade_point\": 0, \"minimum_percentage\": 0}], \"final_minimum\": {\"enabled\": false, \"minimum_percentage\": 50}}, \"academic_term_id\": 5, \"scheme_approved_at\": \"2026-10-19T18:15:54+05:00\"}'),
(15, 8, 44, 25, 'CS301', 'Operating Systems', 3.0, 100, NULL, NULL, NULL, 85.00, NULL, NULL, NULL, 85.00, 'A', 4.00, 'Pass', '2026-11-10 14:18:32', '2026-11-10 14:18:32', NULL, NULL),
(16, 8, 45, 26, 'CS302', 'Software Engineering', 3.0, 100, NULL, NULL, NULL, 82.00, NULL, NULL, NULL, 82.00, 'A-', 3.70, 'Pass', '2026-11-10 14:18:32', '2026-11-10 14:18:32', NULL, NULL),
(17, 8, 46, 27, 'CS303', 'Computer Networks', 3.0, 100, NULL, NULL, NULL, 86.50, NULL, NULL, NULL, 86.50, 'A', 4.00, 'Pass', '2026-11-10 14:18:32', '2026-11-10 14:18:32', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `registration_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnic` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `department_id` bigint UNSIGNED DEFAULT NULL,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `section_id` bigint UNSIGNED DEFAULT NULL,
  `admission_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'regular',
  `inter_degree` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inter_board` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inter_roll_no` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inter_total_marks` decimal(7,2) DEFAULT NULL,
  `inter_obtained_marks` decimal(7,2) DEFAULT NULL,
  `inter_percentage` decimal(5,2) DEFAULT NULL,
  `scholarship_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scholarship_percentage` decimal(5,2) NOT NULL DEFAULT '0.00',
  `scholarship_status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `admitted_semester` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `semester` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `course_ids` json DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `user_id`, `registration_no`, `name`, `email`, `phone`, `cnic`, `image`, `remember_token`, `created_at`, `updated_at`, `department_id`, `program_id`, `section_id`, `admission_type`, `inter_degree`, `inter_board`, `inter_roll_no`, `inter_total_marks`, `inter_obtained_marks`, `inter_percentage`, `scholarship_name`, `scholarship_percentage`, `scholarship_status`, `admitted_semester`, `semester`, `course_ids`) VALUES
(1, NULL, 'REG-2026-0001', 'Student 1', 'student1@gmail.com', '03117524530', NULL, 'default-user.png', NULL, '2026-09-11 06:14:10', '2026-09-29 13:34:28', 5, NULL, 1, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 2', '[12, 7]'),
(3, NULL, 'REG-2026-0003', 'Student 2', 'student2@gmail.com', '12345678910', NULL, 'default-user.png', NULL, '2026-09-14 09:37:21', '2026-09-29 13:10:01', 3, NULL, 1, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 4', '[2]'),
(6, NULL, 'REG-2026-0006', 'Student 5', 'student5@gmail.com', '03117524530', NULL, 'default-user.png', NULL, '2026-09-23 08:03:52', '2026-09-26 08:44:58', 3, NULL, 4, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 1', '[\"5\"]'),
(7, NULL, 'REG-2026-0007', 'Student 3', 'student3@gmail.com', '03117524530', NULL, 'default-user.png', NULL, '2026-09-26 12:26:43', '2026-09-29 09:11:33', 9, NULL, 10, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 8', '[2, 3]'),
(8, NULL, 'REG-2026-0008', 'Student 6', 'student6@gmail.com', '03117524530', NULL, 'default-user.png', NULL, '2026-09-26 14:44:50', '2026-09-26 14:45:23', 8, NULL, 8, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 2', '[\"2\", \"7\", \"9\"]'),
(9, 2, 'REG-2026-0009', 'Demo Student Ali', 'demo.student1@example.test', '03999100001', NULL, 'default-user.png', NULL, '2026-09-30 14:59:12', '2026-10-01 08:51:46', 12, NULL, 16, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 1', '[15, 16, 17]'),
(10, NULL, 'REG-2026-0010', 'Demo Student Sara', 'demo.student2@example.test', '03999100002', NULL, 'default-user.png', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 12, NULL, 16, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 1', '[15, 16, 17]'),
(11, NULL, 'REG-2026-0011', 'Demo Student Ahmed', 'demo.student3@example.test', '03999100003', NULL, 'default-user.png', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 12, NULL, 16, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 1', '[15, 16, 17]'),
(12, NULL, 'REG-2026-0012', 'Demo Student Hina', 'demo.student4@example.test', '03999100004', NULL, 'default-user.png', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 12, NULL, 16, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 1', '[15, 16, 17]'),
(13, NULL, 'REG-2026-0013', 'Demo Student Bilal', 'demo.student5@example.test', '03999100005', NULL, 'default-user.png', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 12, NULL, 16, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 1', '[15, 16, 17]'),
(14, NULL, 'REG-2026-0014', 'Demo Student Noor', 'demo.student6@example.test', '03999100006', NULL, 'default-user.png', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 12, NULL, 16, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 1', '[15, 16, 17]'),
(15, 5, 'REG-2026-0015', 'Student Akbar', 'student.akbar@gmail.com', '03117524578', NULL, 'default-user.png', NULL, '2026-10-01 12:42:33', '2026-10-02 07:44:56', 5, 1, 1, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 1', '[12, 7]'),
(16, 6, 'REG-2026-0016', 'Dawood', 'dawood@gmail.com', '03117524531', NULL, 'default-user.png', NULL, '2026-10-03 11:15:31', '2026-10-06 08:28:58', 9, 2, 10, 'regular', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', NULL, 'Semester 3', '[5, 12, 17]'),
(19, 10, 'REG-2026-0017', 'Zubair Ahmed (ADP Graduate)', 'adp.student@gmail.com', '03009876543', NULL, 'default-user.png', NULL, '2026-11-10 14:18:32', '2026-11-10 14:18:32', 5, 1, 1, 'lateral_adp', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, 'none', 'Semester 5', 'Semester 5', NULL),
(20, 11, 'REG-2026-0020', 'Sara Ahmed (Merit Gold Scholar)', 'sara.merit@example.test', '03001234568', '35201-8899771-2', 'default-user.png', NULL, '2026-11-12 13:57:02', '2026-11-12 13:57:02', 5, 1, 1, 'regular', 'F.Sc Pre-Engineering', 'BISE Lahore', '654321', 1100.00, 968.00, 88.00, 'Merit Scholarship (Gold - 50% Tuition Waiver)', 50.00, 'active', 'Semester 1', 'Semester 1', NULL),
(21, 12, 'REG-2026-0021', 'Bilal Hassan (Merit Silver Scholar)', 'bilal.merit@example.test', '03001234569', '35202-1122334-1', 'default-user.png', NULL, '2026-11-12 13:57:03', '2026-11-12 13:57:03', 5, 1, 1, 'regular', 'ICS (Computer Science)', 'Federal Board Islamabad', '789012', 1100.00, 858.00, 78.00, 'Merit Scholarship (Silver - 30% Tuition Waiver)', 30.00, 'active', 'Semester 1', 'Semester 1', NULL),
(22, 18, 'REG-2026-0022', 'Fatima Noor', 'applicant.enrolled@example.test', '03005550005', '35201-5550005-2', 'default-user.png', NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:32', 7, 1, 5, 'regular', 'FSc Pre-Medical (Additional Math)', 'BISE Federal', '994411', 1100.00, 975.00, 88.64, 'Merit Waiver', 25.00, 'active', 'Semester 1', 'Semester 1', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `student_assessment_submissions`
--

CREATE TABLE `student_assessment_submissions` (
  `id` bigint UNSIGNED NOT NULL,
  `assessment_id` bigint UNSIGNED NOT NULL,
  `student_enrollment_course_id` bigint UNSIGNED NOT NULL,
  `submitted_by` bigint UNSIGNED DEFAULT NULL,
  `answer_text` text COLLATE utf8mb4_unicode_ci,
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `original_filename` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'submitted',
  `submitted_at` timestamp NOT NULL,
  `teacher_feedback` text COLLATE utf8mb4_unicode_ci,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_assessment_submissions`
--

INSERT INTO `student_assessment_submissions` (`id`, `assessment_id`, `student_enrollment_course_id`, `submitted_by`, `answer_text`, `attachment_path`, `original_filename`, `status`, `submitted_at`, `teacher_feedback`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 22, 35, 6, '', 'student-assessments/OeX6JPIUldSGhqNSeSXzkj6ZRzMFGmF4XOr4wanO.png', 'green mocup.png', 'reviewed', '2026-10-06 08:40:42', 'Good', '2026-10-06 09:17:17', '2026-10-06 08:40:42', '2026-10-06 09:17:17'),
(2, 23, 35, 6, '', 'student-assessments/sAgckgLQSMGAUimBXAlTszHVwdLkL2xQzRDODzlu.png', 'green mocup (1).png', 'submitted', '2026-10-06 09:19:25', NULL, NULL, '2026-10-06 09:19:25', '2026-10-06 09:19:25'),
(3, 24, 35, 6, '', 'student-assessments/W4XmlpvydFjRhrouUPoWeMTu4NE84ijxiGqzyDWA.png', 'green mocup (1).png', 'submitted', '2026-10-06 11:38:43', NULL, NULL, '2026-10-06 11:38:43', '2026-10-06 11:38:43'),
(4, 25, 35, 6, '', 'student-assessments/mSXkf7QVGi4VScST9BLipCoCtmIQlPH5BLPRgqLv.png', 'green mocup (1).png', 'submitted', '2026-10-06 12:50:12', NULL, NULL, '2026-10-06 12:50:12', '2026-10-06 12:50:12'),
(5, 26, 35, 6, '', 'student-assessments/E7UqxcnZtTPfFAPQqcE4aLbl28GdAiDIm8OFaEDu.png', 'review img.png', 'submitted', '2026-10-07 11:57:06', NULL, NULL, '2026-10-07 11:57:06', '2026-10-07 11:57:06'),
(6, 27, 36, 6, '', 'student-assessments/WxDoNKMrM1ph0vjwPDyZBYde2ODuNEkD1CuIXpee.pdf', 'UMS_Documentation.pdf', 'submitted', '2026-10-19 13:34:32', NULL, NULL, '2026-10-19 13:34:32', '2026-10-19 13:34:32'),
(7, 31, 37, 6, 'This is response', NULL, NULL, 'submitted', '2026-10-19 13:54:24', NULL, NULL, '2026-10-19 13:54:24', '2026-10-19 13:54:24');

-- --------------------------------------------------------

--
-- Table structure for table `student_credit_transfers`
--

CREATE TABLE `student_credit_transfers` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `transfer_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'adp_lateral',
  `previous_institution` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `previous_degree` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `previous_cgpa` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transferred_credits` decimal(5,1) NOT NULL DEFAULT '64.0',
  `admitted_to_semester` tinyint UNSIGNED NOT NULL DEFAULT '5',
  `document_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remarks` text COLLATE utf8mb4_unicode_ci,
  `verified_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_credit_transfers`
--

INSERT INTO `student_credit_transfers` (`id`, `student_id`, `transfer_type`, `previous_institution`, `previous_degree`, `previous_cgpa`, `transferred_credits`, `admitted_to_semester`, `document_path`, `document_name`, `remarks`, `verified_by`, `created_at`, `updated_at`) VALUES
(3, 19, 'lateral_adp', 'Govt Post Graduate College Lahore', 'Associate Degree in Computer Science (ADCS)', '3.45', 64.0, 5, NULL, NULL, 'Equivalence Committee Approval Notification # EC-2026/08', NULL, '2026-11-10 14:18:32', '2026-11-10 14:18:32');

-- --------------------------------------------------------

--
-- Table structure for table `student_enrollment_courses`
--

CREATE TABLE `student_enrollment_courses` (
  `id` bigint UNSIGNED NOT NULL,
  `student_semester_enrollment_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `credit_hours` decimal(4,1) NOT NULL,
  `total_marks` int UNSIGNED NOT NULL,
  `attendance_marks` int UNSIGNED NOT NULL DEFAULT '10',
  `mid_marks` int UNSIGNED NOT NULL DEFAULT '30',
  `final_marks` int UNSIGNED NOT NULL DEFAULT '60',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `course_offering_id` bigint UNSIGNED DEFAULT NULL,
  `course_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `course_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `registration_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_enrollment_courses`
--

INSERT INTO `student_enrollment_courses` (`id`, `student_semester_enrollment_id`, `course_id`, `credit_hours`, `total_marks`, `attendance_marks`, `mid_marks`, `final_marks`, `created_at`, `updated_at`, `course_offering_id`, `course_code`, `course_name`, `registration_type`) VALUES
(1, 1, 2, 3.0, 100, 10, 30, 60, '2026-09-28 14:45:55', '2026-09-28 14:45:55', NULL, NULL, NULL, NULL),
(2, 1, 3, 3.0, 100, 10, 30, 60, '2026-09-28 14:45:55', '2026-09-28 14:45:55', NULL, NULL, NULL, NULL),
(3, 2, 7, 3.0, 100, 10, 30, 60, '2026-09-28 15:01:30', '2026-09-28 15:01:30', NULL, NULL, NULL, NULL),
(4, 2, 12, 3.0, 100, 10, 30, 60, '2026-09-28 15:01:30', '2026-09-28 15:01:30', NULL, NULL, NULL, NULL),
(5, 3, 2, 3.0, 100, 15, 25, 60, '2026-09-29 09:11:33', '2026-09-29 09:11:33', NULL, NULL, NULL, NULL),
(6, 3, 3, 3.0, 100, 10, 30, 60, '2026-09-29 09:11:33', '2026-09-29 09:11:33', NULL, NULL, NULL, NULL),
(7, 4, 2, 3.0, 100, 15, 25, 60, '2026-09-29 13:10:01', '2026-09-29 13:10:01', NULL, NULL, NULL, NULL),
(8, 5, 7, 3.0, 100, 10, 30, 60, '2026-09-29 13:34:28', '2026-09-29 13:34:28', NULL, NULL, NULL, NULL),
(9, 5, 12, 3.0, 100, 10, 30, 60, '2026-09-29 13:34:28', '2026-09-29 13:34:28', NULL, NULL, NULL, NULL),
(10, 6, 15, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:12', '2026-09-30 14:59:12', 1, 'DEMO-CS101', 'Demo Programming', 'required'),
(11, 6, 16, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:12', '2026-09-30 14:59:12', 2, 'DEMO-CS102', 'Demo Mathematics', 'required'),
(12, 6, 17, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:12', '2026-09-30 14:59:12', 3, 'DEMO-CS103', 'Demo Computing Lab', 'required'),
(13, 7, 15, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 'DEMO-CS101', 'Demo Programming', 'required'),
(14, 7, 16, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 2, 'DEMO-CS102', 'Demo Mathematics', 'required'),
(15, 7, 17, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 3, 'DEMO-CS103', 'Demo Computing Lab', 'required'),
(16, 8, 15, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 'DEMO-CS101', 'Demo Programming', 'required'),
(17, 8, 16, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 2, 'DEMO-CS102', 'Demo Mathematics', 'required'),
(18, 8, 17, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 3, 'DEMO-CS103', 'Demo Computing Lab', 'required'),
(19, 9, 15, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 'DEMO-CS101', 'Demo Programming', 'required'),
(20, 9, 16, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 2, 'DEMO-CS102', 'Demo Mathematics', 'required'),
(21, 9, 17, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 3, 'DEMO-CS103', 'Demo Computing Lab', 'required'),
(22, 10, 15, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 'DEMO-CS101', 'Demo Programming', 'required'),
(23, 10, 16, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 2, 'DEMO-CS102', 'Demo Mathematics', 'required'),
(24, 10, 17, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 3, 'DEMO-CS103', 'Demo Computing Lab', 'required'),
(25, 11, 15, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 'DEMO-CS101', 'Demo Programming', 'required'),
(26, 11, 16, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 2, 'DEMO-CS102', 'Demo Mathematics', 'required'),
(27, 11, 17, 3.0, 100, 10, 30, 60, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 3, 'DEMO-CS103', 'Demo Computing Lab', 'required'),
(28, 12, 12, 3.0, 100, 10, 30, 60, '2026-10-02 07:44:56', '2026-10-02 07:44:56', 8, 'BBA101', 'Principles of Management', 'required'),
(29, 12, 7, 3.0, 100, 10, 30, 60, '2026-10-02 07:44:56', '2026-10-02 07:44:56', 7, 'CS201', 'Data Structures & Algorithms', 'required'),
(30, 13, 4, 3.0, 100, 10, 30, 60, '2026-10-03 11:16:28', '2026-10-03 11:16:28', 11, 'CS501', 'Management', 'required'),
(31, 13, 15, 3.0, 100, 10, 30, 60, '2026-10-03 11:16:28', '2026-10-03 11:16:28', 12, 'DEMO-CS101', 'Demo Programming', 'required'),
(32, 13, 16, 3.0, 100, 10, 30, 60, '2026-10-03 11:16:28', '2026-10-03 11:16:28', 13, 'DEMO-CS102', 'Demo Mathematics', 'required'),
(33, 14, 11, 3.0, 100, 10, 30, 60, '2026-10-05 12:26:18', '2026-10-05 12:26:18', 25, 'IT401', 'Computer Networks & Security', 'required'),
(34, 14, 5, 3.0, 100, 10, 30, 60, '2026-10-05 12:26:18', '2026-10-05 12:26:18', 24, 'MTH101', 'Intro To Mathematics', 'required'),
(35, 15, 12, 3.0, 100, 10, 30, 60, '2026-10-06 08:03:19', '2026-10-06 08:03:19', 26, 'BBA101', 'Principles of Management', 'required'),
(36, 15, 17, 3.0, 100, 10, 30, 60, '2026-10-06 08:03:19', '2026-10-06 08:03:19', 27, 'DEMO-CS103', 'Practical Lab', 'required'),
(37, 15, 5, 3.0, 100, 10, 30, 60, '2026-10-06 08:28:58', '2026-10-06 08:28:58', 28, 'MTH101', 'Intro To Mathematics', 'repeat'),
(44, 18, 25, 3.0, 100, 10, 30, 60, '2026-11-10 14:18:32', '2026-11-10 14:18:32', 35, 'CS301', 'Operating Systems', 'required'),
(45, 18, 26, 3.0, 100, 10, 30, 60, '2026-11-10 14:18:32', '2026-11-10 14:18:32', 36, 'CS302', 'Software Engineering', 'required'),
(46, 18, 27, 3.0, 100, 10, 30, 60, '2026-11-10 14:18:32', '2026-11-10 14:18:32', 37, 'CS303', 'Computer Networks', 'required'),
(47, 19, 2, 3.0, 100, 15, 25, 60, '2026-11-12 13:57:02', '2026-11-12 13:57:02', NULL, 'CS101', 'Intro To Computing', 'required'),
(48, 19, 3, 3.0, 100, 10, 30, 60, '2026-11-12 13:57:02', '2026-11-12 13:57:02', NULL, 'CS102', 'Intro To Computer', 'required'),
(49, 19, 28, 3.0, 100, 10, 30, 60, '2026-11-12 13:57:02', '2026-11-12 13:57:02', NULL, 'MT101', 'Calculus & Analytical Geometry', 'required'),
(50, 20, 2, 3.0, 100, 15, 25, 60, '2026-11-12 13:57:03', '2026-11-12 13:57:03', NULL, 'CS101', 'Intro To Computing', 'required'),
(51, 20, 3, 3.0, 100, 10, 30, 60, '2026-11-12 13:57:03', '2026-11-12 13:57:03', NULL, 'CS102', 'Intro To Computer', 'required'),
(52, 20, 28, 3.0, 100, 10, 30, 60, '2026-11-12 13:57:03', '2026-11-12 13:57:03', NULL, 'MT101', 'Calculus & Analytical Geometry', 'required');

-- --------------------------------------------------------

--
-- Table structure for table `student_fee_invoices`
--

CREATE TABLE `student_fee_invoices` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `student_semester_enrollment_id` bigint UNSIGNED NOT NULL,
  `fee_structure_id` bigint UNSIGNED DEFAULT NULL,
  `invoice_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `verification_hash` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PKR',
  `credit_hours` decimal(6,1) NOT NULL DEFAULT '0.0',
  `line_items` json NOT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `late_fee_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `amount_paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `due_date` date DEFAULT NULL,
  `generated_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_fee_invoices`
--

INSERT INTO `student_fee_invoices` (`id`, `student_id`, `student_semester_enrollment_id`, `fee_structure_id`, `invoice_number`, `status`, `verification_hash`, `currency`, `credit_hours`, `line_items`, `subtotal`, `discount_amount`, `late_fee_amount`, `total_amount`, `amount_paid`, `due_date`, `generated_at`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 16, 15, 1, 'INV-2026-00015', 'approved', '24e2e9ba68df2902b1d05842b66dfa00d67921ea27875bfd064a669214255cfa', 'PKR', 9.0, '[{\"label\": \"Admission fee\", \"amount\": 0}, {\"label\": \"Registration fee\", \"amount\": 0}, {\"label\": \"Security fee (refundable)\", \"amount\": 0}, {\"label\": \"Admission processing fee\", \"amount\": 0}, {\"label\": \"Enrollment fee\", \"amount\": 0}, {\"label\": \"Tuition fee (9.0 credit hours × 3,000.00)\", \"amount\": 27000}, {\"label\": \"Examination fee\", \"amount\": 2000}]', 29000.00, 0.00, 0.00, 29000.00, 29000.00, '2026-11-01', '2026-10-22 13:50:37', '2026-10-22 13:51:49', '2026-10-22 13:43:07', '2026-10-22 13:51:49'),
(2, 20, 19, 2, 'INV-2026-00019', 'unpaid', '834e7e4f04d5441671a9924284601fd0723039912a747d697b86fe60d9b0bc06', 'PKR', 9.0, '[{\"label\": \"Admission fee\", \"amount\": 5000}, {\"label\": \"Registration fee\", \"amount\": 2000}, {\"label\": \"Security fee (refundable)\", \"amount\": 3000}, {\"label\": \"Admission processing fee\", \"amount\": 1000}, {\"label\": \"Enrollment fee\", \"amount\": 2000}, {\"label\": \"Tuition fee (9.0 credit hours × 2,500.00)\", \"amount\": 22500}, {\"label\": \"Examination fee\", \"amount\": 1500}, {\"label\": \"Merit Scholarship (Gold - 50% Tuition Waiver) (-50% on Tuition Fee)\", \"amount\": -11250, \"is_discount\": true}]', 37000.00, 11250.00, 0.00, 25750.00, 0.00, '2026-11-26', '2026-11-12 13:57:02', NULL, '2026-11-12 13:57:02', '2026-11-12 13:57:02'),
(3, 21, 20, 2, 'INV-2026-00020', 'unpaid', 'b5838c1dacdd0935f76d68eadc7791789ef598af53222522388701243b63f49e', 'PKR', 9.0, '[{\"label\": \"Admission fee\", \"amount\": 5000}, {\"label\": \"Registration fee\", \"amount\": 2000}, {\"label\": \"Security fee (refundable)\", \"amount\": 3000}, {\"label\": \"Admission processing fee\", \"amount\": 1000}, {\"label\": \"Enrollment fee\", \"amount\": 2000}, {\"label\": \"Tuition fee (9.0 credit hours × 2,500.00)\", \"amount\": 22500}, {\"label\": \"Examination fee\", \"amount\": 1500}, {\"label\": \"Merit Scholarship (Silver - 30% Tuition Waiver) (-30% on Tuition Fee)\", \"amount\": -6750, \"is_discount\": true}]', 37000.00, 6750.00, 0.00, 30250.00, 0.00, '2026-11-26', '2026-11-12 13:57:03', NULL, '2026-11-12 13:57:03', '2026-11-12 13:57:03');

-- --------------------------------------------------------

--
-- Table structure for table `student_leave_requests`
--

CREATE TABLE `student_leave_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `student_enrollment_course_id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `requested_by` bigint UNSIGNED NOT NULL,
  `reviewed_by` bigint UNSIGNED DEFAULT NULL,
  `starts_on` date NOT NULL,
  `ends_on` date NOT NULL,
  `leave_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_mime` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_size` int UNSIGNED DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `teacher_remark` text COLLATE utf8mb4_unicode_ci,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_leave_requests`
--

INSERT INTO `student_leave_requests` (`id`, `student_enrollment_course_id`, `course_offering_id`, `requested_by`, `reviewed_by`, `starts_on`, `ends_on`, `leave_type`, `reason`, `attachment_path`, `attachment_name`, `attachment_mime`, `attachment_size`, `status`, `teacher_remark`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(1, 37, 28, 6, 3, '2026-10-19', '2026-10-19', 'medical', 'Treatement', NULL, NULL, NULL, NULL, 'approved', NULL, '2026-10-19 12:42:47', '2026-10-19 12:41:20', '2026-10-19 12:42:47');

-- --------------------------------------------------------

--
-- Table structure for table `student_quiz_attempts`
--

CREATE TABLE `student_quiz_attempts` (
  `id` bigint UNSIGNED NOT NULL,
  `quiz_id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `started_at` timestamp NOT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `score_obtained` decimal(7,2) NOT NULL DEFAULT '0.00',
  `total_points` decimal(7,2) NOT NULL DEFAULT '0.00',
  `answers` json DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'in_progress',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_semester_enrollments`
--

CREATE TABLE `student_semester_enrollments` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `section_id` bigint UNSIGNED NOT NULL,
  `semester` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `academic_year` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `enrolled_at` date NOT NULL,
  `completed_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `academic_term_id` bigint UNSIGNED DEFAULT NULL,
  `semester_curriculum_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_semester_enrollments`
--

INSERT INTO `student_semester_enrollments` (`id`, `student_id`, `department_id`, `program_id`, `section_id`, `semester`, `academic_year`, `status`, `enrolled_at`, `completed_at`, `created_at`, `updated_at`, `academic_term_id`, `semester_curriculum_id`) VALUES
(1, 1, 5, NULL, 1, 'Semester 1', '2026-2027', 'promoted', '2026-09-28', '2026-09-29', '2026-09-28 14:45:55', '2026-09-29 13:34:28', NULL, NULL),
(2, 3, 3, NULL, 1, 'Semester 3', '2026-2027', 'active', '2026-09-28', NULL, '2026-09-28 15:01:30', '2026-09-28 15:01:30', NULL, NULL),
(3, 7, 9, NULL, 10, 'Semester 8', '2026-2027', 'active', '2026-09-29', NULL, '2026-09-29 09:11:33', '2026-09-29 09:11:33', NULL, NULL),
(4, 3, 3, NULL, 1, 'Semester 4', '2026-2027', 'active', '2026-09-29', NULL, '2026-09-29 13:10:01', '2026-09-29 13:10:01', NULL, NULL),
(5, 1, 5, NULL, 1, 'Semester 2', '2026-2027', 'active', '2026-09-29', NULL, '2026-09-29 13:34:28', '2026-09-29 13:34:28', NULL, NULL),
(6, 9, 12, NULL, 16, 'Semester 1', '2026-2027', 'active', '2026-09-30', NULL, '2026-09-30 14:59:12', '2026-09-30 14:59:12', 1, 1),
(7, 10, 12, NULL, 16, 'Semester 1', '2026-2027', 'active', '2026-09-30', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 1),
(8, 11, 12, NULL, 16, 'Semester 1', '2026-2027', 'active', '2026-09-30', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 1),
(9, 12, 12, NULL, 16, 'Semester 1', '2026-2027', 'active', '2026-09-30', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 1),
(10, 13, 12, NULL, 16, 'Semester 1', '2026-2027', 'active', '2026-09-30', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 1),
(11, 14, 12, NULL, 16, 'Semester 1', '2026-2027', 'active', '2026-09-30', NULL, '2026-09-30 14:59:13', '2026-09-30 14:59:13', 1, 1),
(12, 15, 5, 1, 1, 'Semester 1', '2027-2028', 'active', '2026-10-02', NULL, '2026-10-02 07:44:56', '2026-10-02 07:44:56', 2, 3),
(13, 16, 9, 2, 10, 'Semester 1', '2026-2027', 'promoted', '2026-10-03', '2026-10-05', '2026-10-03 11:16:28', '2026-10-05 12:26:18', 3, 5),
(14, 16, 9, 2, 10, 'Semester 2', '2026-2027', 'promoted', '2026-10-05', '2026-10-06', '2026-10-05 12:26:18', '2026-10-06 08:03:19', 4, 6),
(15, 16, 9, 2, 10, 'Semester 3', '2026-2027', 'active', '2026-10-06', NULL, '2026-10-06 08:03:19', '2026-10-06 08:03:19', 5, 8),
(18, 19, 5, 1, 1, 'Semester 5', '2026-2027', 'active', '2026-11-10', NULL, '2026-11-10 14:18:32', '2026-11-10 14:18:32', 5, 11),
(19, 20, 5, 1, 1, 'Semester 1', '2026-2027', 'active', '2026-11-12', NULL, '2026-11-12 13:57:02', '2026-11-12 13:57:02', 5, NULL),
(20, 21, 5, 1, 1, 'Semester 1', '2026-2027', 'active', '2026-11-12', NULL, '2026-11-12 13:57:03', '2026-11-12 13:57:03', 5, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(11) COLLATE utf8mb4_unicode_ci NOT NULL,
  `course` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default-user.png',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `user_id`, `name`, `email`, `phone`, `course`, `image`, `created_at`, `updated_at`) VALUES
(3, NULL, 'Teacher 1', 'teacher1@gmail.com', '03117524530', 'Intro To Computing', 'default-user.png', '2026-09-11 06:17:32', '2026-09-11 06:17:32'),
(4, NULL, 'Teacher 2', 'teacher2@gmail.com', '03117524530', 'Computing', 'default-user.png', '2026-09-14 09:38:08', '2026-11-13 13:18:24'),
(5, NULL, 'Teacher 3', 'teacher3@gmail.com', '12345678910', 'Management', 'default-user.png', '2026-09-14 09:39:25', '2026-09-14 09:39:25'),
(6, 3, 'Demo Teacher Ayesha', 'demo.teacher1@example.test', '03999000001', 'DEMO', '9X0fX2pLyLX3XVUkuRMbTWNEN96eeMNfZrfStd3g.jpg', '2026-09-30 14:59:12', '2026-11-18 10:39:26'),
(7, 4, 'Demo Teacher Hamza', 'demo.teacher2@example.test', '03999000002', 'DEMO', 'default-user.png', '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(8, 7, 'Teacher Ali', 'ali@gmail.com', '12345678912', 'Management', 'default-user.png', '2026-10-23 12:16:07', '2026-10-23 12:16:07');

-- --------------------------------------------------------

--
-- Table structure for table `timetable_allocations`
--

CREATE TABLE `timetable_allocations` (
  `id` bigint UNSIGNED NOT NULL,
  `course_offering_id` bigint UNSIGNED NOT NULL,
  `room_id` bigint UNSIGNED NOT NULL,
  `time_slot_id` bigint UNSIGNED NOT NULL,
  `teacher_id` bigint UNSIGNED NOT NULL,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `timetable_allocations`
--

INSERT INTO `timetable_allocations` (`id`, `course_offering_id`, `room_id`, `time_slot_id`, `teacher_id`, `created_by`, `notes`, `created_at`, `updated_at`) VALUES
(1, 15, 1, 1, 7, 1, NULL, '2026-11-02 13:28:51', '2026-11-02 13:28:51'),
(2, 1, 2, 2, 6, 1, 'Weekly Lab Lecture - Section DEMO-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(3, 2, 4, 3, 7, 1, 'Theory Class - Section DEMO-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(4, 15, 3, 4, 7, 1, 'Network Architecture - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(5, 14, 4, 9, 6, 1, 'Calculus & Algebra - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(6, 1, 2, 10, 6, 1, 'Coding Exercises - Section DEMO-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(7, 2, 5, 11, 7, 1, 'Problem Solving Session - Section DEMO-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(8, 15, 3, 17, 7, 1, 'Security Protocols - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(9, 3, 2, 20, 6, 1, 'Computing Practical Lab Part 1 - Section DEMO-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(10, 3, 2, 21, 7, 1, 'Computing Practical Lab Part 2 - Section DEMO-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(11, 2, 4, 23, 7, 1, 'Differential Equations - Section DEMO-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(12, 14, 5, 24, 6, 1, 'Analytical Geometry - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(13, 1, 2, 30, 6, 1, 'Project Code Review - Section DEMO-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(14, 15, 3, 31, 7, 1, 'Packet Tracing Lab - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(15, 28, 4, 142, 6, 1, 'Mathematics Lecture 1 - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(16, 26, 5, 143, 7, 1, 'Principles of Management - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(17, 28, 4, 151, 6, 1, 'Mathematics Tutorial - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(18, 27, 2, 160, 6, 1, 'Practical Lab Session Part 1 - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(19, 27, 2, 161, 6, 1, 'Practical Lab Session Part 2 - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(20, 26, 5, 164, 7, 1, 'Strategic Management & Case Studies - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(21, 28, 4, 170, 6, 1, 'Weekly Quiz & Review - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(22, 26, 5, 171, 7, 1, 'Management Presentation - Section IT-A', '2026-11-02 13:37:17', '2026-11-02 13:37:17');

-- --------------------------------------------------------

--
-- Table structure for table `time_slots`
--

CREATE TABLE `time_slots` (
  `id` bigint UNSIGNED NOT NULL,
  `academic_term_id` bigint UNSIGNED NOT NULL,
  `day_of_week` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `slot_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'regular',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `time_slots`
--

INSERT INTO `time_slots` (`id`, `academic_term_id`, `day_of_week`, `start_time`, `end_time`, `slot_type`, `created_at`, `updated_at`) VALUES
(1, 1, 'Monday', '18:30:00', '19:00:00', 'regular', '2026-11-02 13:26:19', '2026-11-02 13:26:19'),
(2, 1, 'Monday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(3, 1, 'Monday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(4, 1, 'Monday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(5, 1, 'Monday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(6, 1, 'Monday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(7, 1, 'Monday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(8, 1, 'Monday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(9, 1, 'Tuesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(10, 1, 'Tuesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(11, 1, 'Tuesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(12, 1, 'Tuesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(13, 1, 'Tuesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(14, 1, 'Tuesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(15, 1, 'Tuesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(16, 1, 'Wednesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(17, 1, 'Wednesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(18, 1, 'Wednesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(19, 1, 'Wednesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(20, 1, 'Wednesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(21, 1, 'Wednesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(22, 1, 'Wednesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(23, 1, 'Thursday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(24, 1, 'Thursday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(25, 1, 'Thursday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(26, 1, 'Thursday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(27, 1, 'Thursday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(28, 1, 'Thursday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(29, 1, 'Thursday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(30, 1, 'Friday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(31, 1, 'Friday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(32, 1, 'Friday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(33, 1, 'Friday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(34, 1, 'Friday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(35, 1, 'Friday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(36, 1, 'Friday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(37, 2, 'Monday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(38, 2, 'Monday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(39, 2, 'Monday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(40, 2, 'Monday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(41, 2, 'Monday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(42, 2, 'Monday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(43, 2, 'Monday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(44, 2, 'Tuesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(45, 2, 'Tuesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(46, 2, 'Tuesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(47, 2, 'Tuesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(48, 2, 'Tuesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(49, 2, 'Tuesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(50, 2, 'Tuesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(51, 2, 'Wednesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(52, 2, 'Wednesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(53, 2, 'Wednesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(54, 2, 'Wednesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(55, 2, 'Wednesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(56, 2, 'Wednesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(57, 2, 'Wednesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(58, 2, 'Thursday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(59, 2, 'Thursday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(60, 2, 'Thursday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(61, 2, 'Thursday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(62, 2, 'Thursday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(63, 2, 'Thursday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(64, 2, 'Thursday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(65, 2, 'Friday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(66, 2, 'Friday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(67, 2, 'Friday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(68, 2, 'Friday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(69, 2, 'Friday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(70, 2, 'Friday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(71, 2, 'Friday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(72, 3, 'Monday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(73, 3, 'Monday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(74, 3, 'Monday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(75, 3, 'Monday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(76, 3, 'Monday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(77, 3, 'Monday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(78, 3, 'Monday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(79, 3, 'Tuesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(80, 3, 'Tuesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(81, 3, 'Tuesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(82, 3, 'Tuesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:16', '2026-11-02 13:37:16'),
(83, 3, 'Tuesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(84, 3, 'Tuesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(85, 3, 'Tuesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(86, 3, 'Wednesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(87, 3, 'Wednesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(88, 3, 'Wednesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(89, 3, 'Wednesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(90, 3, 'Wednesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(91, 3, 'Wednesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(92, 3, 'Wednesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(93, 3, 'Thursday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(94, 3, 'Thursday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(95, 3, 'Thursday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(96, 3, 'Thursday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(97, 3, 'Thursday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(98, 3, 'Thursday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(99, 3, 'Thursday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(100, 3, 'Friday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(101, 3, 'Friday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(102, 3, 'Friday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(103, 3, 'Friday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(104, 3, 'Friday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(105, 3, 'Friday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(106, 3, 'Friday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(107, 4, 'Monday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(108, 4, 'Monday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(109, 4, 'Monday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(110, 4, 'Monday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(111, 4, 'Monday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(112, 4, 'Monday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(113, 4, 'Monday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(114, 4, 'Tuesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(115, 4, 'Tuesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(116, 4, 'Tuesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(117, 4, 'Tuesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(118, 4, 'Tuesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(119, 4, 'Tuesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(120, 4, 'Tuesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(121, 4, 'Wednesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(122, 4, 'Wednesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(123, 4, 'Wednesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(124, 4, 'Wednesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(125, 4, 'Wednesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(126, 4, 'Wednesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(127, 4, 'Wednesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(128, 4, 'Thursday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(129, 4, 'Thursday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(130, 4, 'Thursday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(131, 4, 'Thursday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(132, 4, 'Thursday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(133, 4, 'Thursday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(134, 4, 'Thursday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(135, 4, 'Friday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(136, 4, 'Friday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(137, 4, 'Friday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(138, 4, 'Friday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(139, 4, 'Friday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(140, 4, 'Friday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(141, 4, 'Friday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(142, 5, 'Monday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(143, 5, 'Monday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(144, 5, 'Monday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(145, 5, 'Monday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(146, 5, 'Monday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(147, 5, 'Monday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(148, 5, 'Monday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(149, 5, 'Tuesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(150, 5, 'Tuesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(151, 5, 'Tuesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(152, 5, 'Tuesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(153, 5, 'Tuesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(154, 5, 'Tuesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(155, 5, 'Tuesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(156, 5, 'Wednesday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(157, 5, 'Wednesday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(158, 5, 'Wednesday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(159, 5, 'Wednesday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(160, 5, 'Wednesday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(161, 5, 'Wednesday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(162, 5, 'Wednesday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(163, 5, 'Thursday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(164, 5, 'Thursday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(165, 5, 'Thursday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(166, 5, 'Thursday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(167, 5, 'Thursday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(168, 5, 'Thursday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(169, 5, 'Thursday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(170, 5, 'Friday', '08:30:00', '10:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(171, 5, 'Friday', '10:00:00', '11:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(172, 5, 'Friday', '11:30:00', '13:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(173, 5, 'Friday', '13:00:00', '14:00:00', 'break', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(174, 5, 'Friday', '14:00:00', '15:30:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(175, 5, 'Friday', '15:30:00', '17:00:00', 'regular', '2026-11-02 13:37:17', '2026-11-02 13:37:17'),
(176, 5, 'Friday', '14:00:00', '17:00:00', 'lab_double', '2026-11-02 13:37:17', '2026-11-02 13:37:17');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `image`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', '03117524530', '$2y$12$mGPmb2bKCQP.GmrmphNo8Oy15CpygU5nnjOxsEDzFcTGcbL4TcnfK', 'aybbdQrqZTyNIOE31kaGrWAWInOzcCMQWJa1oVGw.jpg', NULL, '2026-09-11 02:29:16', '2026-09-11 02:29:16'),
(2, 'User 1', 'user1@gmail.com', '12345678910', '$2y$12$JXddMOTnvPvU68SI/0NF7uJNuJJ/etI4xtcIPVAw4GxhXZwwndpPC', 'default-user.png', NULL, '2026-09-11 06:20:12', '2026-09-11 06:20:30'),
(3, 'Demo Teacher Ayesha', 'demo.teacher1@example.test', '03999000001', '$2y$12$FWXD9m/4Q1Rw.9.UOrXDy.2kG3p81Nb0z1uwXNqIxlPx.25h1Mta6', 'default-user.png', NULL, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(4, 'Demo Teacher Hamza', 'demo.teacher2@example.test', '03999000002', '$2y$12$MBwZI1xrUse6S8siKeGdk.j3TNRm/SBO1UIpaIIxX7R7JKhT4QuZu', 'default-user.png', NULL, '2026-09-30 14:59:12', '2026-09-30 14:59:12'),
(5, 'Student Akbar', 'student.akbar@gmail.com', '03117524578', '$2y$12$6nszmIUsMUyxQM6.6ptPJOnz3lMgsUfamSJRbBn7n2L31Qcd5I2KC', 'default-user.png', NULL, '2026-10-01 09:47:23', '2026-10-01 09:47:23'),
(6, 'Dawood', 'dawood@gmail.com', '03117524531', '$2y$12$PcaBWb0ZZVY.WhRBDiTCJedKMq/jcrLcdSchkualuq1/02z2kOWb.', 'default-user.png', NULL, '2026-10-06 05:38:06', '2026-10-06 05:38:06'),
(7, 'Teacher Ali', 'ali@gmail.com', '12345678912', '$2y$12$Zn7EvVH6rcAzv6n2HG3p1.QkXISdkDFNxg3LXOKXKJhzpFxbdujru', 'default-user.png', NULL, '2026-10-23 12:11:02', '2026-10-23 12:11:02'),
(10, 'Zubair Ahmed (ADP Graduate)', 'adp.student@gmail.com', '03009876543', '$2y$12$iq00magxJD.Qw6jHYGCBUuhA7b7ScekuBkFmEl2etjkgL5MQLxT4a', 'default-user.png', NULL, '2026-11-10 14:18:32', '2026-11-10 14:18:32'),
(11, 'Sara Ahmed (Merit Gold Scholar)', 'sara.merit@example.test', '03001234568', '$2y$12$Y2XYldyrEZ97lJ.MvUH05u.lQfQasK9MU2Yi85LYhOIDOYWl19Y/.', 'default-user.png', NULL, '2026-11-12 13:57:02', '2026-11-12 13:57:02'),
(12, 'Bilal Hassan (Merit Silver Scholar)', 'bilal.merit@example.test', '03001234569', '$2y$12$Ev1YrkMzyL7LCy/OZd2QDOfIXSy9BbEnnJyGBeIUdzTmn8JyhXrhe', 'default-user.png', NULL, '2026-11-12 13:57:03', '2026-11-12 13:57:03'),
(13, 'Admission', 'admission@gmail.com', '03117524534', '$2y$12$Tlw3TL.ASS0kQvYIs5L5E.G7VT/OI95RJX6HIaqZtpfInyrTw6hYG', 'default-user.png', NULL, '2026-11-20 13:37:55', '2026-11-20 13:37:55'),
(14, 'Hamza Tariq', 'applicant.pending@example.test', '03001110001', '$2y$12$f4UFMV2EX1XmDFbon8u5Fe1pDetcFLaH9PHV6k4y27BW.3BaVoiU6', 'default-user.png', NULL, '2026-11-20 13:49:08', '2026-11-20 13:50:55'),
(15, 'Ayesha Bibi', 'applicant.review@example.test', '03002220002', '$2y$12$f4UFMV2EX1XmDFbon8u5Fe1pDetcFLaH9PHV6k4y27BW.3BaVoiU6', 'default-user.png', NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:55'),
(16, 'Zeeshan Ali', 'applicant.approved@example.test', '03003330003', '$2y$12$f4UFMV2EX1XmDFbon8u5Fe1pDetcFLaH9PHV6k4y27BW.3BaVoiU6', 'default-user.png', NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:55'),
(17, 'Bilal Ahmed', 'applicant.lateral@example.test', '03004440004', '$2y$12$f4UFMV2EX1XmDFbon8u5Fe1pDetcFLaH9PHV6k4y27BW.3BaVoiU6', 'default-user.png', NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:55'),
(18, 'Fatima Noor', 'applicant.enrolled@example.test', '03005550005', '$2y$12$f4UFMV2EX1XmDFbon8u5Fe1pDetcFLaH9PHV6k4y27BW.3BaVoiU6', 'default-user.png', NULL, '2026-11-20 13:50:32', '2026-11-20 13:50:55');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_programs`
--
ALTER TABLE `academic_programs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `academic_programs_code_unique` (`code`),
  ADD KEY `academic_programs_department_id_foreign` (`department_id`);

--
-- Indexes for table `academic_terms`
--
ALTER TABLE `academic_terms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `academic_terms_academic_year_id_name_unique` (`academic_year_id`,`name`);

--
-- Indexes for table `academic_years`
--
ALTER TABLE `academic_years`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `academic_years_name_unique` (`name`);

--
-- Indexes for table `admission_applications`
--
ALTER TABLE `admission_applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admission_applications_application_no_unique` (`application_no`),
  ADD KEY `admission_applications_department_id_foreign` (`department_id`),
  ADD KEY `admission_applications_program_id_foreign` (`program_id`),
  ADD KEY `admission_applications_enrolled_student_id_foreign` (`enrolled_student_id`),
  ADD KEY `admission_applications_enrolled_by_foreign` (`enrolled_by`),
  ADD KEY `admission_applications_user_id_foreign` (`user_id`);

--
-- Indexes for table `admission_inquiries`
--
ALTER TABLE `admission_inquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assessments`
--
ALTER TABLE `assessments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `assessments_assessment_component_id_title_unique` (`assessment_component_id`,`title`);

--
-- Indexes for table `assessment_audits`
--
ALTER TABLE `assessment_audits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_audits_course_offering_id_foreign` (`course_offering_id`),
  ADD KEY `assessment_audits_user_id_foreign` (`user_id`);

--
-- Indexes for table `assessment_components`
--
ALTER TABLE `assessment_components`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `assessment_components_course_offering_id_code_unique` (`course_offering_id`,`code`);

--
-- Indexes for table `assessment_marks`
--
ALTER TABLE `assessment_marks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `assessment_student_unique` (`assessment_id`,`student_enrollment_course_id`),
  ADD KEY `assessment_marks_student_enrollment_course_id_foreign` (`student_enrollment_course_id`);

--
-- Indexes for table `assessment_submissions`
--
ALTER TABLE `assessment_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_submissions_course_offering_id_foreign` (`course_offering_id`),
  ADD KEY `assessment_submissions_submitted_by_foreign` (`submitted_by`),
  ADD KEY `assessment_submissions_reviewed_by_foreign` (`reviewed_by`);

--
-- Indexes for table `attendance_audits`
--
ALTER TABLE `attendance_audits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendance_audits_attendance_session_id_foreign` (`attendance_session_id`),
  ADD KEY `attendance_audits_user_id_foreign` (`user_id`);

--
-- Indexes for table `attendance_records`
--
ALTER TABLE `attendance_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attendance_student_session_unique` (`attendance_session_id`,`student_enrollment_course_id`),
  ADD KEY `attendance_records_student_enrollment_course_id_foreign` (`student_enrollment_course_id`);

--
-- Indexes for table `attendance_sessions`
--
ALTER TABLE `attendance_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attendance_session_slot_unique` (`course_offering_id`,`held_on`,`type`,`slot`),
  ADD KEY `attendance_sessions_teacher_id_foreign` (`teacher_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `courses_code_unique` (`code`);

--
-- Indexes for table `course_announcements`
--
ALTER TABLE `course_announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_announcements_created_by_foreign` (`created_by`),
  ADD KEY `course_announcements_course_offering_id_priority_index` (`course_offering_id`,`priority`);

--
-- Indexes for table `course_materials`
--
ALTER TABLE `course_materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_materials_created_by_foreign` (`created_by`),
  ADD KEY `course_materials_course_offering_id_week_number_index` (`course_offering_id`,`week_number`);

--
-- Indexes for table `course_offerings`
--
ALTER TABLE `course_offerings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `term_program_section_course_unique` (`academic_term_id`,`program_id`,`section_id`,`course_id`),
  ADD KEY `course_offerings_curriculum_course_id_foreign` (`curriculum_course_id`),
  ADD KEY `course_offerings_course_id_foreign` (`course_id`),
  ADD KEY `course_offerings_department_id_foreign` (`department_id`),
  ADD KEY `course_offerings_section_id_foreign` (`section_id`),
  ADD KEY `course_offerings_assessment_scheme_approved_by_foreign` (`assessment_scheme_approved_by`),
  ADD KEY `course_offerings_program_id_foreign` (`program_id`),
  ADD KEY `course_offerings_academic_term_id_index` (`academic_term_id`);

--
-- Indexes for table `course_offering_teacher`
--
ALTER TABLE `course_offering_teacher`
  ADD PRIMARY KEY (`course_offering_id`,`teacher_id`),
  ADD KEY `course_offering_teacher_teacher_id_foreign` (`teacher_id`);

--
-- Indexes for table `curriculum_courses`
--
ALTER TABLE `curriculum_courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `curriculum_courses_semester_curriculum_id_course_id_unique` (`semester_curriculum_id`,`course_id`),
  ADD KEY `curriculum_courses_course_id_foreign` (`course_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `fee_payments`
--
ALTER TABLE `fee_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fee_payments_submitted_by_foreign` (`submitted_by`),
  ADD KEY `fee_payments_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `fee_payments_student_fee_invoice_id_status_index` (`student_fee_invoice_id`,`status`);

--
-- Indexes for table `fee_structures`
--
ALTER TABLE `fee_structures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fee_structures_academic_term_id_foreign` (`academic_term_id`),
  ADD KEY `fee_structures_program_id_academic_term_id_is_active_index` (`program_id`,`academic_term_id`,`is_active`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quizzes_assessment_id_foreign` (`assessment_id`),
  ADD KEY `quizzes_created_by_foreign` (`created_by`),
  ADD KEY `quizzes_course_offering_id_is_published_index` (`course_offering_id`,`is_published`);

--
-- Indexes for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quiz_questions_quiz_id_foreign` (`quiz_id`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `results_student_id_foreign` (`student_id`),
  ADD KEY `results_course_id_foreign` (`course_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rooms_code_unique` (`code`);

--
-- Indexes for table `sections`
--
ALTER TABLE `sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `semester_curricula`
--
ALTER TABLE `semester_curricula`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `program_curriculum_version_unique` (`program_id`,`semester`,`version`),
  ADD KEY `semester_curricula_approved_by_foreign` (`approved_by`),
  ADD KEY `semester_curricula_department_id_index` (`department_id`);

--
-- Indexes for table `semester_results`
--
ALTER TABLE `semester_results`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `semester_result_enrollment_unique` (`student_semester_enrollment_id`),
  ADD UNIQUE KEY `semester_results_verification_hash_unique` (`verification_hash`),
  ADD KEY `semester_results_student_index` (`student_id`),
  ADD KEY `semester_results_reviewed_by_foreign` (`reviewed_by`);

--
-- Indexes for table `semester_result_audits`
--
ALTER TABLE `semester_result_audits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `semester_result_audits_updated_by_foreign` (`updated_by`),
  ADD KEY `semester_result_audits_semester_result_id_created_at_index` (`semester_result_id`,`created_at`);

--
-- Indexes for table `semester_result_items`
--
ALTER TABLE `semester_result_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `result_item_enrollment_course_unique` (`semester_result_id`,`student_enrollment_course_id`),
  ADD KEY `semester_result_items_enroll_course_fk` (`student_enrollment_course_id`),
  ADD KEY `semester_result_items_course_fk` (`course_id`),
  ADD KEY `semester_result_items_assessment_submission_id_foreign` (`assessment_submission_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_email_unique` (`email`),
  ADD UNIQUE KEY `students_registration_no_unique` (`registration_no`),
  ADD UNIQUE KEY `students_user_id_unique` (`user_id`),
  ADD KEY `students_department_id_foreign` (`department_id`),
  ADD KEY `students_section_id_foreign` (`section_id`),
  ADD KEY `students_program_id_foreign` (`program_id`);

--
-- Indexes for table `student_assessment_submissions`
--
ALTER TABLE `student_assessment_submissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_assessment_submission_unique` (`assessment_id`,`student_enrollment_course_id`),
  ADD KEY `student_submission_course_fk` (`student_enrollment_course_id`),
  ADD KEY `student_assessment_submissions_submitted_by_foreign` (`submitted_by`);

--
-- Indexes for table `student_credit_transfers`
--
ALTER TABLE `student_credit_transfers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_credit_transfers_student_id_unique` (`student_id`),
  ADD KEY `student_credit_transfers_verified_by_foreign` (`verified_by`),
  ADD KEY `student_credit_transfers_student_id_transfer_type_index` (`student_id`,`transfer_type`);

--
-- Indexes for table `student_enrollment_courses`
--
ALTER TABLE `student_enrollment_courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `enrollment_course_unique` (`student_semester_enrollment_id`,`course_id`),
  ADD KEY `enrollment_courses_course_fk` (`course_id`),
  ADD KEY `student_enrollment_courses_course_offering_id_foreign` (`course_offering_id`);

--
-- Indexes for table `student_fee_invoices`
--
ALTER TABLE `student_fee_invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_fee_invoices_student_semester_enrollment_id_unique` (`student_semester_enrollment_id`),
  ADD UNIQUE KEY `student_fee_invoices_invoice_number_unique` (`invoice_number`),
  ADD UNIQUE KEY `student_fee_invoices_verification_hash_unique` (`verification_hash`),
  ADD KEY `student_fee_invoices_fee_structure_id_foreign` (`fee_structure_id`),
  ADD KEY `student_fee_invoices_student_id_status_index` (`student_id`,`status`);

--
-- Indexes for table `student_leave_requests`
--
ALTER TABLE `student_leave_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_leave_requests_requested_by_foreign` (`requested_by`),
  ADD KEY `student_leave_requests_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `student_leave_requests_course_offering_id_status_index` (`course_offering_id`,`status`),
  ADD KEY `student_leave_requests_student_enrollment_course_id_status_index` (`student_enrollment_course_id`,`status`),
  ADD KEY `student_leave_requests_starts_on_ends_on_index` (`starts_on`,`ends_on`);

--
-- Indexes for table `student_quiz_attempts`
--
ALTER TABLE `student_quiz_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_quiz_attempts_quiz_id_student_id_unique` (`quiz_id`,`student_id`),
  ADD KEY `student_quiz_attempts_student_id_status_index` (`student_id`,`status`);

--
-- Indexes for table `student_semester_enrollments`
--
ALTER TABLE `student_semester_enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_academic_semester_unique` (`student_id`,`academic_year`,`semester`),
  ADD KEY `student_semester_enrollments_department_id_foreign` (`department_id`),
  ADD KEY `student_semester_enrollments_section_id_foreign` (`section_id`),
  ADD KEY `student_semester_enrollments_academic_term_id_foreign` (`academic_term_id`),
  ADD KEY `student_semester_enrollments_semester_curriculum_id_foreign` (`semester_curriculum_id`),
  ADD KEY `student_semester_enrollments_program_id_foreign` (`program_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teachers_email_unique` (`email`),
  ADD UNIQUE KEY `teachers_user_id_unique` (`user_id`);

--
-- Indexes for table `timetable_allocations`
--
ALTER TABLE `timetable_allocations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tt_room_slot_unique` (`room_id`,`time_slot_id`),
  ADD UNIQUE KEY `tt_teacher_slot_unique` (`teacher_id`,`time_slot_id`),
  ADD UNIQUE KEY `tt_offering_slot_unique` (`course_offering_id`,`time_slot_id`),
  ADD KEY `timetable_allocations_time_slot_id_foreign` (`time_slot_id`),
  ADD KEY `timetable_allocations_created_by_foreign` (`created_by`);

--
-- Indexes for table `time_slots`
--
ALTER TABLE `time_slots`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `term_day_time_unique` (`academic_term_id`,`day_of_week`,`start_time`,`end_time`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `academic_programs`
--
ALTER TABLE `academic_programs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `academic_terms`
--
ALTER TABLE `academic_terms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `academic_years`
--
ALTER TABLE `academic_years`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admission_applications`
--
ALTER TABLE `admission_applications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `admission_inquiries`
--
ALTER TABLE `admission_inquiries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `assessments`
--
ALTER TABLE `assessments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `assessment_audits`
--
ALTER TABLE `assessment_audits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=136;

--
-- AUTO_INCREMENT for table `assessment_components`
--
ALTER TABLE `assessment_components`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `assessment_marks`
--
ALTER TABLE `assessment_marks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `assessment_submissions`
--
ALTER TABLE `assessment_submissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `attendance_audits`
--
ALTER TABLE `attendance_audits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `attendance_records`
--
ALTER TABLE `attendance_records`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `attendance_sessions`
--
ALTER TABLE `attendance_sessions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `course_announcements`
--
ALTER TABLE `course_announcements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `course_materials`
--
ALTER TABLE `course_materials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `course_offerings`
--
ALTER TABLE `course_offerings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `curriculum_courses`
--
ALTER TABLE `curriculum_courses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fee_payments`
--
ALTER TABLE `fee_payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `fee_structures`
--
ALTER TABLE `fee_structures`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `sections`
--
ALTER TABLE `sections`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `semester_curricula`
--
ALTER TABLE `semester_curricula`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `semester_results`
--
ALTER TABLE `semester_results`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `semester_result_audits`
--
ALTER TABLE `semester_result_audits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `semester_result_items`
--
ALTER TABLE `semester_result_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `student_assessment_submissions`
--
ALTER TABLE `student_assessment_submissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `student_credit_transfers`
--
ALTER TABLE `student_credit_transfers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `student_enrollment_courses`
--
ALTER TABLE `student_enrollment_courses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `student_fee_invoices`
--
ALTER TABLE `student_fee_invoices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `student_leave_requests`
--
ALTER TABLE `student_leave_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student_quiz_attempts`
--
ALTER TABLE `student_quiz_attempts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_semester_enrollments`
--
ALTER TABLE `student_semester_enrollments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `timetable_allocations`
--
ALTER TABLE `timetable_allocations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `time_slots`
--
ALTER TABLE `time_slots`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=177;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `academic_programs`
--
ALTER TABLE `academic_programs`
  ADD CONSTRAINT `academic_programs_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `academic_terms`
--
ALTER TABLE `academic_terms`
  ADD CONSTRAINT `academic_terms_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `admission_applications`
--
ALTER TABLE `admission_applications`
  ADD CONSTRAINT `admission_applications_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `admission_applications_enrolled_by_foreign` FOREIGN KEY (`enrolled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `admission_applications_enrolled_student_id_foreign` FOREIGN KEY (`enrolled_student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `admission_applications_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `admission_applications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `assessments`
--
ALTER TABLE `assessments`
  ADD CONSTRAINT `assessments_assessment_component_id_foreign` FOREIGN KEY (`assessment_component_id`) REFERENCES `assessment_components` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `assessment_audits`
--
ALTER TABLE `assessment_audits`
  ADD CONSTRAINT `assessment_audits_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `assessment_audits_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `assessment_components`
--
ALTER TABLE `assessment_components`
  ADD CONSTRAINT `assessment_components_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `assessment_marks`
--
ALTER TABLE `assessment_marks`
  ADD CONSTRAINT `assessment_marks_assessment_id_foreign` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `assessment_marks_student_enrollment_course_id_foreign` FOREIGN KEY (`student_enrollment_course_id`) REFERENCES `student_enrollment_courses` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `assessment_submissions`
--
ALTER TABLE `assessment_submissions`
  ADD CONSTRAINT `assessment_submissions_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `assessment_submissions_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `assessment_submissions_submitted_by_foreign` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `attendance_audits`
--
ALTER TABLE `attendance_audits`
  ADD CONSTRAINT `attendance_audits_attendance_session_id_foreign` FOREIGN KEY (`attendance_session_id`) REFERENCES `attendance_sessions` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `attendance_audits_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `attendance_records`
--
ALTER TABLE `attendance_records`
  ADD CONSTRAINT `attendance_records_attendance_session_id_foreign` FOREIGN KEY (`attendance_session_id`) REFERENCES `attendance_sessions` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `attendance_records_student_enrollment_course_id_foreign` FOREIGN KEY (`student_enrollment_course_id`) REFERENCES `student_enrollment_courses` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `attendance_sessions`
--
ALTER TABLE `attendance_sessions`
  ADD CONSTRAINT `attendance_sessions_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `attendance_sessions_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `course_announcements`
--
ALTER TABLE `course_announcements`
  ADD CONSTRAINT `course_announcements_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `course_announcements_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `course_materials`
--
ALTER TABLE `course_materials`
  ADD CONSTRAINT `course_materials_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `course_materials_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `course_offerings`
--
ALTER TABLE `course_offerings`
  ADD CONSTRAINT `course_offerings_academic_term_id_foreign` FOREIGN KEY (`academic_term_id`) REFERENCES `academic_terms` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `course_offerings_assessment_scheme_approved_by_foreign` FOREIGN KEY (`assessment_scheme_approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `course_offerings_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `course_offerings_curriculum_course_id_foreign` FOREIGN KEY (`curriculum_course_id`) REFERENCES `curriculum_courses` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `course_offerings_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `course_offerings_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `course_offerings_section_id_foreign` FOREIGN KEY (`section_id`) REFERENCES `sections` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `course_offering_teacher`
--
ALTER TABLE `course_offering_teacher`
  ADD CONSTRAINT `course_offering_teacher_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `course_offering_teacher_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `curriculum_courses`
--
ALTER TABLE `curriculum_courses`
  ADD CONSTRAINT `curriculum_courses_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `curriculum_courses_semester_curriculum_id_foreign` FOREIGN KEY (`semester_curriculum_id`) REFERENCES `semester_curricula` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `fee_payments`
--
ALTER TABLE `fee_payments`
  ADD CONSTRAINT `fee_payments_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fee_payments_student_fee_invoice_id_foreign` FOREIGN KEY (`student_fee_invoice_id`) REFERENCES `student_fee_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fee_payments_submitted_by_foreign` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_structures`
--
ALTER TABLE `fee_structures`
  ADD CONSTRAINT `fee_structures_academic_term_id_foreign` FOREIGN KEY (`academic_term_id`) REFERENCES `academic_terms` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fee_structures_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `quizzes_assessment_id_foreign` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `quizzes_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quizzes_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD CONSTRAINT `quiz_questions_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `results`
--
ALTER TABLE `results`
  ADD CONSTRAINT `results_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `results_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `semester_curricula`
--
ALTER TABLE `semester_curricula`
  ADD CONSTRAINT `semester_curricula_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `semester_curricula_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `semester_curricula_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `semester_results`
--
ALTER TABLE `semester_results`
  ADD CONSTRAINT `semester_results_enrollment_fk` FOREIGN KEY (`student_semester_enrollment_id`) REFERENCES `student_semester_enrollments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `semester_results_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `semester_results_student_fk` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `semester_result_audits`
--
ALTER TABLE `semester_result_audits`
  ADD CONSTRAINT `semester_result_audits_semester_result_id_foreign` FOREIGN KEY (`semester_result_id`) REFERENCES `semester_results` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `semester_result_audits_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `semester_result_items`
--
ALTER TABLE `semester_result_items`
  ADD CONSTRAINT `semester_result_items_assessment_submission_id_foreign` FOREIGN KEY (`assessment_submission_id`) REFERENCES `assessment_submissions` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `semester_result_items_course_fk` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `semester_result_items_enroll_course_fk` FOREIGN KEY (`student_enrollment_course_id`) REFERENCES `student_enrollment_courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `semester_result_items_result_fk` FOREIGN KEY (`semester_result_id`) REFERENCES `semester_results` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `students_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `students_section_id_foreign` FOREIGN KEY (`section_id`) REFERENCES `sections` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `students_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `student_assessment_submissions`
--
ALTER TABLE `student_assessment_submissions`
  ADD CONSTRAINT `student_assessment_submissions_submitted_by_foreign` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `student_submission_assessment_fk` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `student_submission_course_fk` FOREIGN KEY (`student_enrollment_course_id`) REFERENCES `student_enrollment_courses` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `student_credit_transfers`
--
ALTER TABLE `student_credit_transfers`
  ADD CONSTRAINT `student_credit_transfers_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_credit_transfers_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `student_enrollment_courses`
--
ALTER TABLE `student_enrollment_courses`
  ADD CONSTRAINT `enrollment_courses_course_fk` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `enrollment_courses_enrollment_fk` FOREIGN KEY (`student_semester_enrollment_id`) REFERENCES `student_semester_enrollments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_enrollment_courses_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `student_fee_invoices`
--
ALTER TABLE `student_fee_invoices`
  ADD CONSTRAINT `student_fee_invoices_fee_structure_id_foreign` FOREIGN KEY (`fee_structure_id`) REFERENCES `fee_structures` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `student_fee_invoices_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_fee_invoices_student_semester_enrollment_id_foreign` FOREIGN KEY (`student_semester_enrollment_id`) REFERENCES `student_semester_enrollments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_leave_requests`
--
ALTER TABLE `student_leave_requests`
  ADD CONSTRAINT `student_leave_requests_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `student_leave_requests_requested_by_foreign` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `student_leave_requests_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `student_leave_requests_student_enrollment_course_id_foreign` FOREIGN KEY (`student_enrollment_course_id`) REFERENCES `student_enrollment_courses` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `student_quiz_attempts`
--
ALTER TABLE `student_quiz_attempts`
  ADD CONSTRAINT `student_quiz_attempts_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_quiz_attempts_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_semester_enrollments`
--
ALTER TABLE `student_semester_enrollments`
  ADD CONSTRAINT `student_semester_enrollments_academic_term_id_foreign` FOREIGN KEY (`academic_term_id`) REFERENCES `academic_terms` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `student_semester_enrollments_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `student_semester_enrollments_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `academic_programs` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `student_semester_enrollments_section_id_foreign` FOREIGN KEY (`section_id`) REFERENCES `sections` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `student_semester_enrollments_semester_curriculum_id_foreign` FOREIGN KEY (`semester_curriculum_id`) REFERENCES `semester_curricula` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `student_semester_enrollments_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `teachers`
--
ALTER TABLE `teachers`
  ADD CONSTRAINT `teachers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `timetable_allocations`
--
ALTER TABLE `timetable_allocations`
  ADD CONSTRAINT `timetable_allocations_course_offering_id_foreign` FOREIGN KEY (`course_offering_id`) REFERENCES `course_offerings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `timetable_allocations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `timetable_allocations_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `timetable_allocations_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `timetable_allocations_time_slot_id_foreign` FOREIGN KEY (`time_slot_id`) REFERENCES `time_slots` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `time_slots`
--
ALTER TABLE `time_slots`
  ADD CONSTRAINT `time_slots_academic_term_id_foreign` FOREIGN KEY (`academic_term_id`) REFERENCES `academic_terms` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
