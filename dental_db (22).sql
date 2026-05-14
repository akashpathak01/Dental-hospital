-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 14, 2026 at 06:58 AM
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
-- Database: `dental_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `case_logs`
--

CREATE TABLE `case_logs` (
  `id` int(11) NOT NULL,
  `lab_case_id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `created_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `case_logs`
--

INSERT INTO `case_logs` (`id`, `lab_case_id`, `type`, `note`, `created_at`, `created_by`) VALUES
(8, 40, 'Delivery', '', '2026-04-17 05:44:24.434', 7),
(9, 40, 'Delivery', 'chack', '2026-04-17 05:46:15.394', 7),
(10, 40, 'Pickup', 'ok', '2026-04-17 05:50:42.900', 7),
(11, 40, 'Delivery', 'okk', '2026-04-20 06:33:00.000', 7),
(12, 41, 'Delivery', 'ok', '2026-04-18 06:36:00.000', 7),
(13, 41, 'Pickup', 'gg', '2026-04-18 08:40:00.000', 7),
(14, 41, 'Delivery', 'ok', '2026-04-17 06:56:00.000', 7),
(15, 42, 'Delivery', 'chak', '2026-04-22 11:04:00.000', 7);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `module` varchar(50) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `module`, `created_at`, `updated_at`) VALUES
(5, 'right', 'VENDOR', '2026-04-04 07:48:42.403', '2026-04-04 07:48:42.403'),
(10, 'wrong', 'VENDOR', '2026-04-07 09:26:59.289', '2026-04-07 09:26:59.289'),
(14, 'aaa', 'DOCUMENT', '2026-04-09 06:48:47.549', '2026-04-09 06:48:47.549');

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` int(11) NOT NULL,
  `file_name` varchar(300) NOT NULL,
  `file_url` varchar(600) NOT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_size_kb` int(11) DEFAULT NULL,
  `category` varchar(100) NOT NULL DEFAULT 'OTHER',
  `title` varchar(200) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `vendor_id` int(11) DEFAULT NULL,
  `lab_case_id` int(11) DEFAULT NULL,
  `expense_id` int(11) DEFAULT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `uploaded_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `branch` varchar(100) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `laboratory_id` int(11) DEFAULT NULL,
  `uploaded_by` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `documents`
--

INSERT INTO `documents` (`id`, `file_name`, `file_url`, `file_type`, `file_size_kb`, `category`, `title`, `description`, `vendor_id`, `lab_case_id`, `expense_id`, `payment_id`, `uploaded_at`, `created_at`, `updated_at`, `branch`, `employee_id`, `laboratory_id`, `uploaded_by`) VALUES
(102, 'custom-report (2).pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/custom-report__2___9rec-P75.pdf', 'application/pdf', 11, 'OTHER', 'Equipment Service', NULL, NULL, NULL, NULL, NULL, '2026-04-09 05:48:30.825', '2026-04-09 05:48:30.825', '2026-04-09 05:48:30.825', 'Manama Branch', 4, NULL, NULL),
(103, 'custom-report (2).pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/custom-report__2__Z5xwkaegP.pdf', 'application/pdf', 11, 'Expense', 'test', NULL, NULL, NULL, NULL, NULL, '2026-04-09 05:51:35.527', '2026-04-09 05:51:35.527', '2026-04-09 05:51:35.527', 'Manama Branch', 4, NULL, NULL),
(106, 'custom-report (2).pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/custom-report__2__lnjZhs98w.pdf', 'application/pdf', 11, 'Vendor', 'custom-report (2).pdf', NULL, 15, NULL, NULL, NULL, '2026-04-09 07:09:03.126', '2026-04-09 07:09:03.126', '2026-04-09 07:09:03.126', NULL, NULL, NULL, NULL),
(116, 'custom-report (2).pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/custom-report__2__O5J4icKgS.pdf', 'application/pdf', 11, 'OTHER', 'License Renewal', NULL, NULL, NULL, NULL, NULL, '2026-04-09 07:39:55.564', '2026-04-09 07:39:55.564', '2026-04-09 07:39:55.564', 'Manama Branch', 2, NULL, NULL),
(118, 'screencapture-localhost-5173-employees-2026-04-09-12_57_26.png', 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/screencapture-localhost-5173-employees-2026-04-09-12_57_26_5hw7GTfRQ.png', 'image/png', 159, 'OTHER', 'patiernt chackup', NULL, NULL, NULL, NULL, NULL, '2026-04-10 06:50:02.621', '2026-04-10 06:50:02.621', '2026-04-10 06:50:02.621', 'All Branches', 4, NULL, NULL),
(119, 'screencapture-localhost-5173-work-schedule-2026-04-09-15_54_59.png', 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/screencapture-localhost-5173-work-schedule-2026-04-09-15_54_59_iYD0gbE_i.png', 'image/png', 102, 'OTHER', 'new test', NULL, NULL, NULL, NULL, NULL, '2026-04-10 11:47:59.434', '2026-04-10 11:47:59.434', '2026-04-10 11:47:59.434', 'All Branches', 31, NULL, NULL),
(120, 'WhatsApp Image 2026-03-16 at 11.24.33 AM.jpeg', 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/WhatsApp_Image_2026-03-16_at_11.24.33_AM_fg7nGiCg85.jpeg', 'image/jpeg', 116, 'OTHER', 'document chack', NULL, NULL, NULL, NULL, NULL, '2026-04-10 12:02:19.846', '2026-04-10 12:02:19.846', '2026-04-10 12:02:19.846', 'All Branches', 31, NULL, NULL),
(128, 'WhatsApp Image 2026-03-16 at 11.24.33 AM.jpeg', 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/WhatsApp_Image_2026-03-16_at_11.24.33_AM_wWSTePGn1.jpeg', 'image/jpeg', 116, 'OTHER', 'update chack', NULL, NULL, NULL, NULL, NULL, '2026-04-13 10:40:27.496', '2026-04-13 10:40:27.496', '2026-04-13 10:40:27.496', 'All Branches', 31, NULL, NULL),
(148, 'blob_ashcEJS3k', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_ashcEJS3k', 'image/jpeg', NULL, 'ID', 'ID/Doc - newEmp', NULL, NULL, NULL, NULL, NULL, '2026-04-14 10:00:23.091', '2026-04-14 10:00:23.091', '2026-04-14 10:00:23.091', NULL, NULL, NULL, NULL),
(149, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_4YsWyLIiA', 'image/png', 74, 'Vendor', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', NULL, 71, NULL, NULL, NULL, '2026-04-14 10:10:54.204', '2026-04-14 10:10:54.204', '2026-04-14 10:10:54.204', NULL, NULL, NULL, NULL),
(150, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_wNVmjgW_k.pdf', 'application/pdf', 10, 'Expense', 'Lab_Cases_Report_2026-04-13.pdf', NULL, NULL, NULL, NULL, NULL, '2026-04-14 10:11:28.919', '2026-04-14 10:11:28.919', '2026-04-14 10:11:28.919', NULL, NULL, NULL, NULL),
(151, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_euZhobwoN', 'image/png', 74, 'Payment', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', NULL, NULL, NULL, NULL, NULL, '2026-04-14 10:11:43.770', '2026-04-14 10:11:43.770', '2026-04-14 10:11:43.770', NULL, NULL, NULL, NULL),
(152, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_kB0nLuqp1.pdf', 'application/pdf', 10, 'Lab Case', 'Lab_Cases_Report_2026-04-13.pdf', NULL, NULL, NULL, NULL, NULL, '2026-04-14 10:12:19.790', '2026-04-14 10:12:19.790', '2026-04-14 10:12:19.790', NULL, NULL, NULL, NULL),
(153, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_6jZDiAWjl.pdf', 'application/pdf', 10, 'Payment', 'Lab_Cases_Report_2026-04-13.pdf', NULL, NULL, NULL, NULL, NULL, '2026-04-14 10:12:31.473', '2026-04-14 10:12:31.473', '2026-04-14 10:12:31.473', NULL, NULL, NULL, NULL),
(158, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_F_9mdt6pP', 'image/jpeg', 453, 'Expense', '1000456370.jpg.jpeg', NULL, NULL, NULL, NULL, NULL, '2026-04-14 12:22:57.758', '2026-04-14 12:22:57.758', '2026-04-14 12:22:57.758', NULL, NULL, NULL, NULL),
(159, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_7lcvOer0l', 'image/png', 126, 'Payment', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_54_42.png', NULL, NULL, NULL, NULL, NULL, '2026-04-14 12:23:46.832', '2026-04-14 12:23:46.832', '2026-04-14 12:23:46.832', NULL, NULL, NULL, NULL),
(160, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_Q2QOpeL0D.pdf', 'application/pdf', 10, 'Work Permit', 'ghf', NULL, NULL, NULL, NULL, NULL, '2026-04-14 12:24:13.713', '2026-04-14 12:24:13.713', '2026-04-14 12:24:13.713', '', NULL, NULL, NULL),
(161, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_HHfUM4WSb', 'image/png', 74, 'ID', 'hello', NULL, NULL, NULL, NULL, NULL, '2026-04-14 12:25:33.806', '2026-04-14 12:25:33.806', '2026-04-14 12:25:33.806', 'Manama Branch', NULL, NULL, NULL),
(163, 'expence4.png', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_ZuG_MVAWA', 'image/png', 52, 'INVOICE', 'expence4.png', NULL, NULL, NULL, NULL, NULL, '2026-04-14 12:30:57.524', '2026-04-14 12:30:57.524', '2026-04-14 12:30:57.524', NULL, NULL, NULL, NULL),
(164, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_9g-CmW3_L.pdf', 'application/pdf', 10, 'Daily Income Sheet', 'test', NULL, NULL, NULL, NULL, NULL, '2026-04-14 12:52:06.920', '2026-04-14 12:52:06.920', '2026-04-14 12:52:06.920', 'Manama Branch', NULL, NULL, NULL),
(167, '1000456370.jpg.jpeg', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_Y61j8xAqF', 'image/jpeg', 453, 'INVOICE', '1000456370.jpg.jpeg', NULL, NULL, NULL, NULL, NULL, '2026-04-14 12:54:18.860', '2026-04-14 12:54:18.860', '2026-04-14 12:54:18.860', NULL, NULL, NULL, NULL),
(168, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_R4maq2h4H.pdf', 'application/pdf', 10, 'Lab Case', 'Lab_Cases_Report_2026-04-13.pdf', NULL, NULL, NULL, NULL, NULL, '2026-04-14 12:55:02.988', '2026-04-14 12:55:02.988', '2026-04-14 12:55:02.988', NULL, NULL, NULL, NULL),
(172, 'blob_ENtLeAa3C', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_ENtLeAa3C', 'image/jpeg', NULL, 'ID', 'ID/Doc - ugg', NULL, NULL, NULL, NULL, NULL, '2026-04-14 13:14:29.623', '2026-04-14 13:14:29.623', '2026-04-14 13:14:29.623', NULL, NULL, NULL, NULL),
(173, 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_B9NMPzaMB', 'image/png', 74, 'INVOICE', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', NULL, NULL, NULL, NULL, NULL, '2026-04-14 13:15:09.645', '2026-04-14 13:15:09.645', '2026-04-14 13:15:09.645', NULL, NULL, NULL, NULL),
(174, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_bfIM1hOz2', 'image/jpeg', 453, 'Expense', '1000456370.jpg (1).jpeg', NULL, NULL, NULL, NULL, NULL, '2026-04-14 13:15:37.988', '2026-04-14 13:15:37.988', '2026-04-14 13:15:37.988', NULL, NULL, NULL, NULL),
(176, 'blob_e0RC_Xw_d', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_e0RC_Xw_d', 'image/jpeg', NULL, 'ID', 'ID/Doc - kjl', NULL, NULL, NULL, NULL, NULL, '2026-04-15 05:06:56.321', '2026-04-15 05:06:56.321', '2026-04-15 05:06:56.321', NULL, NULL, NULL, NULL),
(177, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_D6BcmZcVg.pdf', 'application/pdf', 10, 'Lab Case', 'Lab_Cases_Report_2026-04-13.pdf', NULL, NULL, NULL, NULL, NULL, '2026-04-15 05:08:17.419', '2026-04-15 05:08:17.419', '2026-04-15 05:08:17.419', NULL, NULL, NULL, NULL),
(178, 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_joRQ_aKDY', 'image/png', 74, 'INVOICE', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', NULL, NULL, NULL, NULL, NULL, '2026-04-15 05:09:13.582', '2026-04-15 05:09:13.582', '2026-04-15 05:09:13.582', NULL, NULL, NULL, NULL),
(181, 'blob_bh84_2IYf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_bh84_2IYf', 'image/jpeg', NULL, 'ID', 'ID/Doc - ujhi', NULL, NULL, NULL, NULL, NULL, '2026-04-15 05:37:05.136', '2026-04-15 05:37:05.136', '2026-04-15 05:37:05.136', NULL, NULL, NULL, NULL),
(182, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_eTnsBWI0i', 'image/png', 74, 'Expense', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', NULL, NULL, NULL, 33, NULL, '2026-04-15 11:01:06.178', '2026-04-15 11:01:06.178', '2026-04-15 11:01:06.178', NULL, NULL, NULL, NULL),
(183, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_Uq4UIAkf8', 'image/png', 126, 'Payment', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_54_42.png', NULL, NULL, NULL, NULL, 53, '2026-04-15 11:01:24.007', '2026-04-15 11:01:24.007', '2026-04-15 11:01:24.007', NULL, NULL, NULL, NULL),
(184, 'custom-report (2).pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/custom-report__2__x7KrMMUwl.pdf', 'application/pdf', 11, 'Lab Case', 'custom-report (2).pdf', NULL, NULL, 31, NULL, NULL, '2026-04-15 11:02:22.350', '2026-04-15 11:02:22.350', '2026-04-15 11:02:22.350', NULL, NULL, NULL, NULL),
(185, 'screencapture-localhost-5173-documents-2026-04-15-10_47_19.png', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/screencapture-localhost-5173-documents-2026-04-15-10_47_19_ctN22Eu2l.png', 'image/png', 222, 'Lab Case', 'screencapture-localhost-5173-documents-2026-04-15-10_47_19.png', NULL, NULL, 32, NULL, NULL, '2026-04-16 06:38:51.700', '2026-04-16 06:38:51.700', '2026-04-16 06:38:51.700', NULL, NULL, NULL, NULL),
(186, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_MxY2RdBmF.pdf', 'application/pdf', 10, 'Expense', 'Lab_Cases_Report_2026-04-13.pdf', NULL, NULL, NULL, 34, NULL, '2026-04-16 06:39:42.259', '2026-04-16 06:39:42.259', '2026-04-16 06:39:42.259', NULL, NULL, NULL, NULL),
(187, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_AkwJG9p_r', 'image/png', 74, 'Expense', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', NULL, NULL, NULL, 35, NULL, '2026-04-16 08:36:51.034', '2026-04-16 08:36:51.034', '2026-04-16 08:36:51.034', NULL, NULL, NULL, NULL),
(188, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_GBUsYXHu5', 'image/png', 61, 'Payment', 'screencapture-localhost-5173-leave-balance-2026-04-13-18_10_12.png', NULL, NULL, NULL, NULL, 55, '2026-04-16 08:39:39.614', '2026-04-16 08:39:39.614', '2026-04-16 08:39:39.614', NULL, NULL, NULL, NULL),
(189, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_e3CiycGNg', 'image/png', 61, 'Payment', 'screencapture-localhost-5173-leave-balance-2026-04-13-18_10_12.png', NULL, NULL, NULL, NULL, 56, '2026-04-16 08:39:41.053', '2026-04-16 08:39:41.053', '2026-04-16 08:39:41.053', NULL, NULL, NULL, NULL),
(190, 'dental_full_flow.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/dental_full_flow_oRoN3QCVt.pdf', 'application/pdf', 2, 'Lab Case', 'dental_full_flow.pdf', NULL, NULL, 33, NULL, NULL, '2026-04-16 08:43:43.613', '2026-04-16 08:43:43.613', '2026-04-16 08:43:43.613', NULL, NULL, NULL, NULL),
(191, 'screencapture-localhost-5173-leave-balance-2026-04-13-18_10_12.png', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_uNnI62MO2', 'image/png', 62, 'INVOICE', 'screencapture-localhost-5173-leave-balance-2026-04-13-18_10_12.png', NULL, NULL, NULL, NULL, NULL, '2026-04-16 08:49:36.552', '2026-04-16 08:49:36.552', '2026-04-16 08:49:36.552', NULL, NULL, NULL, NULL),
(193, 'Lab_Cases_Report_2026-04-14.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-14_wDYCtfxGN.pdf', 'application/pdf', 19, 'Lab Case', 'Lab_Cases_Report_2026-04-14.pdf', NULL, NULL, NULL, NULL, NULL, '2026-04-16 09:33:27.885', '2026-04-16 09:33:27.885', '2026-04-16 09:33:27.885', NULL, NULL, NULL, NULL),
(194, 'Lab_Cases_Report_2026-04-14.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-14_885XbL9Wa.pdf', 'application/pdf', 19, 'Lab Case', 'Lab_Cases_Report_2026-04-14.pdf', NULL, NULL, NULL, NULL, NULL, '2026-04-16 09:33:28.476', '2026-04-16 09:33:28.476', '2026-04-16 09:33:28.476', NULL, NULL, NULL, NULL),
(195, 'Lab_Cases_Report_2026-04-14.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-14_1ta6rRoZo.pdf', 'application/pdf', 19, 'Lab Case', 'Lab_Cases_Report_2026-04-14.pdf', NULL, NULL, 38, NULL, NULL, '2026-04-16 09:33:29.181', '2026-04-16 09:33:29.181', '2026-04-16 09:33:29.181', NULL, NULL, NULL, NULL),
(196, 'Lab_Cases_Report_2026-04-14.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-14_cxN25MDOY.pdf', 'application/pdf', 19, 'Lab Case', 'Lab_Cases_Report_2026-04-14.pdf', NULL, NULL, NULL, NULL, NULL, '2026-04-16 09:36:43.261', '2026-04-16 09:36:43.261', '2026-04-16 09:36:43.261', NULL, NULL, NULL, NULL),
(197, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_YDqlwXlPY', 'image/png', 126, 'Expense', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_54_42.png', NULL, NULL, NULL, 38, NULL, '2026-04-16 09:40:04.286', '2026-04-16 09:40:04.286', '2026-04-16 09:40:04.286', NULL, NULL, NULL, NULL),
(198, 'blob_G347FxjlX', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_G347FxjlX', 'image/jpeg', NULL, 'ID', 'ID/Doc - jh', NULL, NULL, NULL, NULL, NULL, '2026-04-16 09:41:19.564', '2026-04-16 09:41:19.564', '2026-04-16 09:41:19.564', NULL, NULL, NULL, NULL),
(202, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_E4GFqD7avi', 'image/png', 74, 'License', 'test secretary', '[source:document_center]', NULL, NULL, NULL, NULL, '2026-04-16 12:20:09.672', '2026-04-16 12:20:09.672', '2026-04-16 12:20:09.672', NULL, 3, NULL, 'Secretary User'),
(203, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_wJ3Rt-0kW', 'image/jpeg', 719, 'Daily Income Sheet', 'adminchack', '[source:document_center]', NULL, NULL, NULL, NULL, '2026-04-16 12:22:05.154', '2026-04-16 12:22:05.154', '2026-04-16 12:22:05.154', NULL, 7, NULL, 'Admin User'),
(204, 'Lab_Cases_Report_2026-04-14.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-14_3_XysEoVe.pdf', 'application/pdf', 19, 'Agreement', 'managerchack', '[source:document_center]', NULL, NULL, NULL, NULL, '2026-04-16 12:28:05.375', '2026-04-16 12:28:05.375', '2026-04-16 12:28:05.375', NULL, 2, NULL, 'Manager User'),
(205, 'Lab_Cases_Report_2026-04-13.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-13_PJOXGtLoH.pdf', 'application/pdf', 10, 'Visa', 'acountend chack', '[source:document_center]', NULL, NULL, NULL, NULL, '2026-04-16 12:34:59.813', '2026-04-16 12:34:59.813', '2026-04-16 12:34:59.813', NULL, 2, NULL, 'Accountant User'),
(206, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_vgCHvH5sN', 'image/png', 74, 'Expense', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_55_15.png', NULL, NULL, NULL, 39, NULL, '2026-04-16 12:47:11.209', '2026-04-16 12:47:11.209', '2026-04-16 12:47:11.209', NULL, NULL, NULL, 'Admin User'),
(207, 'screencapture-localhost-5173-leave-balance-2026-04-13-14_54_42.png', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_BvTbNAKlB', 'image/png', 126, 'INVOICE', 'screencapture-localhost-5173-leave-balance-2026-04-13-14_54_42.png', NULL, NULL, NULL, NULL, NULL, '2026-04-16 12:48:56.210', '2026-04-16 12:48:56.210', '2026-04-16 12:48:56.210', NULL, NULL, NULL, NULL),
(208, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_hvqc_bgCU', 'image/png', 130, 'Payment', 'screencapture-localhost-5173-documents-2026-04-15-10_47_19.png', NULL, NULL, NULL, NULL, 59, '2026-04-17 05:40:10.217', '2026-04-17 05:40:10.217', '2026-04-17 05:40:10.217', NULL, NULL, NULL, 'Admin User'),
(209, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_ZjJxO3FXi', 'image/png', 130, 'Payment', 'screencapture-localhost-5173-documents-2026-04-15-10_47_19.png', NULL, NULL, NULL, NULL, 60, '2026-04-17 05:40:11.706', '2026-04-17 05:40:11.706', '2026-04-17 05:40:11.706', NULL, NULL, NULL, 'Admin User'),
(210, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_EEAd7FcBr', 'image/png', 130, 'Payment', 'screencapture-localhost-5173-documents-2026-04-15-10_47_19.png', NULL, NULL, NULL, NULL, 61, '2026-04-17 05:40:13.251', '2026-04-17 05:40:13.251', '2026-04-17 05:40:13.251', NULL, NULL, NULL, 'Admin User'),
(211, 'blob', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/blob_upqqjh89b', 'image/png', 130, 'Payment', 'screencapture-localhost-5173-documents-2026-04-15-10_47_19.png', NULL, NULL, NULL, NULL, 62, '2026-04-17 05:40:14.720', '2026-04-17 05:40:14.720', '2026-04-17 05:40:14.720', NULL, NULL, NULL, 'Admin User'),
(212, 'Lab_Cases_Report_2026-04-14.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-14_2LS0B4kWc.pdf', 'application/pdf', 19, 'Lab Case', 'Lab_Cases_Report_2026-04-14.pdf', NULL, NULL, 40, NULL, NULL, '2026-04-17 05:43:43.005', '2026-04-17 05:43:43.005', '2026-04-17 05:43:43.005', NULL, NULL, NULL, 'Admin User'),
(213, 'Lab_Cases_Report_2026-04-14.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-14_MDnu12Bmw.pdf', 'application/pdf', 19, 'Lab Case', 'Lab_Cases_Report_2026-04-14.pdf', NULL, NULL, 41, NULL, NULL, '2026-04-17 06:36:07.696', '2026-04-17 06:36:07.696', '2026-04-17 06:36:07.696', NULL, NULL, NULL, 'Admin User'),
(214, 'Lab_Cases_Report_2026-04-14.pdf', 'https://ik.imagekit.io/skwz3tmxw/dental-documents/Lab_Cases_Report_2026-04-14_STI6vMMMF.pdf', 'application/pdf', 19, 'Lab Case', 'Lab_Cases_Report_2026-04-14.pdf', NULL, NULL, 42, NULL, NULL, '2026-04-17 06:58:40.951', '2026-04-17 06:58:40.951', '2026-04-17 06:58:40.951', NULL, NULL, NULL, 'Admin User');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('MALE','FEMALE','OTHER') DEFAULT NULL,
  `address` text DEFAULT NULL,
  `national_id` varchar(50) DEFAULT NULL,
  `profile_image_url` varchar(500) DEFAULT NULL,
  `specialization` varchar(200) DEFAULT NULL,
  `license_number` varchar(100) DEFAULT NULL,
  `employment_type` enum('FULL_TIME','PART_TIME','CONTRACT') NOT NULL DEFAULT 'FULL_TIME',
  `status` enum('ACTIVE','INACTIVE','TERMINATED','ON_LEAVE') NOT NULL DEFAULT 'ACTIVE',
  `joining_date` date NOT NULL,
  `leaving_date` date DEFAULT NULL,
  `basic_salary` decimal(10,2) NOT NULL DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `job_title` varchar(100) DEFAULT NULL,
  `license_expiry` date DEFAULT NULL,
  `visa_expiry` date DEFAULT NULL,
  `work_permit_expiry` date DEFAULT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `user_id`, `first_name`, `last_name`, `phone`, `date_of_birth`, `gender`, `address`, `national_id`, `profile_image_url`, `specialization`, `license_number`, `employment_type`, `status`, `joining_date`, `leaving_date`, `basic_salary`, `notes`, `created_at`, `updated_at`, `job_title`, `license_expiry`, `visa_expiry`, `work_permit_expiry`, `end_date`) VALUES
(2, 2, 'Manager', 'User', '+973-00000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'FULL_TIME', 'ACTIVE', '2026-04-03', NULL, 0.00, NULL, '2026-04-02 09:03:00.845', '2026-04-03 06:58:33.011', NULL, NULL, NULL, NULL, NULL),
(3, 3, 'Secretary', 'User', '+973-00000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'FULL_TIME', 'ACTIVE', '2026-04-03', NULL, 0.00, NULL, '2026-04-02 09:03:00.956', '2026-04-03 06:58:33.120', NULL, NULL, NULL, NULL, NULL),
(4, 4, 'Dentist', 'User', '+973-00000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'FULL_TIME', 'ACTIVE', '2026-04-03', NULL, 0.00, NULL, '2026-04-02 09:03:01.066', '2026-04-03 06:58:33.228', NULL, NULL, NULL, NULL, NULL),
(5, 5, 'Assistant', 'user', '+973-00000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'FULL_TIME', 'ACTIVE', '2026-04-03', NULL, 0.00, NULL, '2026-04-02 09:03:01.180', '2026-04-09 07:36:49.091', 'Dental Assistant', NULL, NULL, NULL, NULL),
(6, 6, 'Accountant', 'User', '+973-00000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'FULL_TIME', 'ACTIVE', '2026-04-03', NULL, 0.00, NULL, '2026-04-02 09:03:01.289', '2026-04-03 06:58:33.452', NULL, NULL, NULL, NULL, NULL),
(7, 7, 'Admin', 'User', '+973-00000000', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'FULL_TIME', 'ACTIVE', '2026-04-03', NULL, 0.00, NULL, '2026-04-02 09:36:02.911', '2026-04-03 06:58:32.900', NULL, NULL, NULL, NULL, NULL),
(31, 31, 'testEmployee', '.', '1212121212', NULL, NULL, NULL, 'e.g1', 'https://ik.imagekit.io/skwz3tmxw/dental-profiles/logo_dY9epHjrA.png', NULL, NULL, 'FULL_TIME', 'ACTIVE', '2026-04-10', NULL, 0.00, NULL, '2026-04-10 11:25:45.433', '2026-04-14 09:16:28.728', 'General Dentist', '2026-04-23', '2026-04-28', '2026-05-02', '2026-05-09');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `vendor_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `expense_date` date NOT NULL,
  `due_date` date DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `invoice_number` varchar(100) DEFAULT NULL,
  `status` enum('PENDING','APPROVED','REJECTED','PAID') NOT NULL DEFAULT 'PENDING',
  `payment_status` enum('PENDING','PARTIAL','PAID','REFUNDED','OVERDUE') NOT NULL DEFAULT 'PENDING',
  `notes` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `branch` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `vendor_id`, `title`, `description`, `amount`, `amount_paid`, `expense_date`, `due_date`, `category`, `invoice_number`, `status`, `payment_status`, `notes`, `created_at`, `updated_at`, `branch`) VALUES
(33, 15, 'Cleaning - inv', NULL, 300.00, 300.00, '2026-04-15', NULL, 'Cleaning', 'inv', 'PAID', 'PAID', 'okkk done', '2026-04-15 11:01:04.324', '2026-04-15 11:01:34.589', 'Manama Branch'),
(34, 15, 'Repair - inv-2', NULL, 300.00, 300.00, '2026-04-16', NULL, 'Repair', 'inv-2', 'PAID', 'PAID', 'ok', '2026-04-16 06:39:40.589', '2026-04-16 08:39:38.045', 'Tubli Branch'),
(35, 71, 'Cleaning - Expense', NULL, 100.00, 100.00, '2026-04-16', NULL, 'Cleaning', '', 'PAID', 'PAID', 'order chack', '2026-04-16 08:36:49.303', '2026-04-16 08:39:38.031', 'Tubli Branch'),
(36, 15, 'Materials - inv0', NULL, 10.00, 0.00, '2026-04-16', NULL, 'Materials', 'inv0', 'PENDING', 'PENDING', 'chack fi', '2026-04-16 08:46:09.497', '2026-04-16 08:46:09.497', 'Tubli Branch'),
(37, 15, 'Materials - Expense', NULL, 14.00, 0.00, '2026-04-16', NULL, 'Materials', '', 'PENDING', 'PENDING', 'aa', '2026-04-16 09:39:20.105', '2026-04-16 09:39:20.105', 'Tubli Branch'),
(38, 15, 'Others - s', NULL, 33.00, 0.00, '2026-04-16', NULL, 'Others', 's', 'PENDING', 'PENDING', 'a', '2026-04-16 09:40:02.185', '2026-04-16 09:40:02.185', 'Tubli Branch'),
(39, 15, 'Groceries - Expense', NULL, 60.00, 0.00, '2026-04-16', NULL, 'Groceries', '', 'PENDING', 'PENDING', 'ok', '2026-04-16 12:47:09.618', '2026-04-16 12:47:09.618', 'Tubli Branch');

-- --------------------------------------------------------

--
-- Table structure for table `laboratories`
--

CREATE TABLE `laboratories` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `contact_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `notes` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `laboratories`
--

INSERT INTO `laboratories` (`id`, `name`, `contact_name`, `phone`, `email`, `address`, `is_active`, `notes`, `created_at`, `updated_at`) VALUES
(3, 'Demolab', NULL, '1231235401', 'demolab@gamil.com', NULL, 1, NULL, '2026-04-06 06:05:35.537', '2026-04-06 06:05:35.537'),
(14, 'star', NULL, '1212345678', 'star@gmail.com', NULL, 1, NULL, '2026-04-07 09:25:21.275', '2026-04-07 09:25:21.275');

-- --------------------------------------------------------

--
-- Table structure for table `lab_cases`
--

CREATE TABLE `lab_cases` (
  `id` int(11) NOT NULL,
  `case_number` varchar(50) NOT NULL,
  `dentist_id` int(11) NOT NULL,
  `laboratory_id` int(11) NOT NULL,
  `patient_name` varchar(200) NOT NULL,
  `case_description` text DEFAULT NULL,
  `shade` varchar(50) DEFAULT NULL,
  `tooth_numbers` varchar(100) DEFAULT NULL,
  `sent_date` date DEFAULT NULL,
  `expected_date` date DEFAULT NULL,
  `received_date` date DEFAULT NULL,
  `cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('PENDING','PICKED_UP','IN_LAB','DELIVERED','COMPLETED','CANCELLED') NOT NULL DEFAULT 'PENDING',
  `payment_status` enum('PENDING','PARTIAL','PAID','REFUNDED','OVERDUE') NOT NULL DEFAULT 'PENDING',
  `notes` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `patient_number` varchar(50) DEFAULT NULL,
  `prosthesis_type` varchar(100) DEFAULT NULL,
  `branch` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lab_cases`
--

INSERT INTO `lab_cases` (`id`, `case_number`, `dentist_id`, `laboratory_id`, `patient_name`, `case_description`, `shade`, `tooth_numbers`, `sent_date`, `expected_date`, `received_date`, `cost`, `amount_paid`, `status`, `payment_status`, `notes`, `created_at`, `updated_at`, `patient_number`, `prosthesis_type`, `branch`) VALUES
(31, 'LC-1776250940677', 4, 14, 'hin', NULL, NULL, '8', NULL, NULL, NULL, 600.00, 600.00, 'COMPLETED', 'PAID', 'done all changes', '2026-04-15 00:00:00.000', '2026-04-15 11:03:05.476', 'ui', 'Night Guard', 'Manama Branch'),
(32, 'LC-1776321529315', 31, 14, 'demoD', NULL, NULL, '4', NULL, NULL, NULL, 200.00, 200.00, 'PENDING', 'PAID', 'this is note', '2026-04-16 00:00:00.000', '2026-04-16 08:46:54.652', 'pt-02', 'Night Guard', 'Manama Branch'),
(33, 'LC-1776329021769', 4, 14, 'oderchack', NULL, NULL, '11', NULL, NULL, NULL, 100.00, 100.00, 'PENDING', 'PAID', 'ok', '2026-04-16 00:00:00.000', '2026-04-16 08:46:54.663', 'p-3', 'Bridge', 'Tubli Branch'),
(34, 'LC-1776329970373', 4, 14, 'ff', NULL, NULL, '7', NULL, NULL, NULL, 20.00, 20.00, 'PENDING', 'PAID', 'ok', '2026-04-16 00:00:00.000', '2026-04-17 05:40:08.474', 'pt-4', 'Whitening Trays', 'Tubli Branch'),
(35, 'LC-1776331939463', 4, 14, 'bbbb', NULL, NULL, '2', NULL, NULL, NULL, 1.00, 1.00, 'COMPLETED', 'PAID', '', '2026-04-16 00:00:00.000', '2026-04-17 05:40:08.482', 'p', 'Whitening Trays', 'Manama Branch'),
(38, 'LC-1776332007499', 4, 3, 'hng', NULL, NULL, '2', NULL, NULL, NULL, 12.00, 12.00, 'PENDING', 'PAID', 'd', '2026-04-16 00:00:00.000', '2026-04-17 05:40:08.489', 'q', 'Night Guard', 'Manama Branch'),
(40, 'LC-1776404621259', 4, 14, 'mman nn', NULL, NULL, '9', NULL, NULL, NULL, 40.00, 0.00, 'COMPLETED', 'PENDING', 'kk', '2026-04-17 00:00:00.000', '2026-04-17 06:34:36.519', 'pt-1', 'Other', 'Manama Branch'),
(41, 'LC-1776407765771', 31, 3, 'annu', NULL, NULL, '8', NULL, NULL, NULL, 500.00, 0.00, 'COMPLETED', 'PENDING', 'done', '2026-04-17 00:00:00.000', '2026-04-17 06:56:57.039', 'pp', 'Whitening Trays', 'Manama Branch'),
(42, 'LC-1776409119156', 31, 14, 'jnn', NULL, NULL, 'jnn', NULL, NULL, NULL, 50.00, 0.00, 'COMPLETED', 'PENDING', 'uh', '2026-04-24 00:00:00.000', '2026-04-17 06:59:36.691', 'ikn', 'Whitening Trays', 'Tubli Branch');

-- --------------------------------------------------------

--
-- Table structure for table `leave_balances`
--

CREATE TABLE `leave_balances` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `leave_type` enum('ANNUAL','SICK','EMERGENCY','UNPAID','MATERNITY','PATERNITY','CASUAL','RELATIVES_DEATH','HAJJ','MARRIAGE','OTHERS') NOT NULL,
  `year` int(11) NOT NULL,
  `total_allotted` double NOT NULL DEFAULT 0,
  `total_used` double NOT NULL DEFAULT 0,
  `total_remaining` double NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leave_balances`
--

INSERT INTO `leave_balances` (`id`, `employee_id`, `leave_type`, `year`, `total_allotted`, `total_used`, `total_remaining`, `created_at`, `updated_at`) VALUES
(7, 2, 'ANNUAL', 2026, 35, 17, 18, '2026-04-02 10:00:04.903', '2026-04-14 06:02:09.618'),
(8, 2, 'SICK', 2026, 17.5, 8, 9.5, '2026-04-02 10:00:04.908', '2026-04-14 06:02:09.621'),
(9, 2, 'RELATIVES_DEATH', 2026, 3, 0, 3, '2026-04-02 10:00:04.912', '2026-04-14 05:59:50.883'),
(10, 2, 'HAJJ', 2026, 10, 0, 10, '2026-04-02 10:00:04.914', '2026-04-14 05:59:50.885'),
(11, 2, 'MARRIAGE', 2026, 15, 0, 15, '2026-04-02 10:00:04.916', '2026-04-14 05:59:50.887'),
(12, 2, 'OTHERS', 2026, 5, 0, 5, '2026-04-02 10:00:04.918', '2026-04-14 05:59:50.888'),
(57, 4, 'SICK', 2026, 17.5, 10, 7.5, '2026-04-08 08:44:56.346', '2026-04-14 06:02:09.636'),
(72, 3, 'ANNUAL', 2026, 5, 0, 5, '2026-04-14 05:59:24.140', '2026-04-14 06:02:09.623'),
(73, 3, 'SICK', 2026, 2.5, 0, 2.5, '2026-04-14 05:59:24.146', '2026-04-14 06:02:09.629'),
(74, 4, 'ANNUAL', 2026, 5, 0, 5, '2026-04-14 05:59:24.151', '2026-04-14 06:02:09.633'),
(75, 5, 'ANNUAL', 2026, 5, 0, 5, '2026-04-14 05:59:24.157', '2026-04-14 06:02:09.639'),
(76, 5, 'SICK', 2026, 2.5, 0, 2.5, '2026-04-14 05:59:24.159', '2026-04-14 06:02:09.648'),
(77, 6, 'ANNUAL', 2026, 5, 0, 5, '2026-04-14 05:59:24.161', '2026-04-14 06:02:09.653'),
(78, 6, 'SICK', 2026, 2.5, 0, 2.5, '2026-04-14 05:59:24.169', '2026-04-14 06:02:09.655'),
(79, 7, 'ANNUAL', 2026, 5, 0, 5, '2026-04-14 05:59:24.173', '2026-04-14 06:02:09.657'),
(80, 7, 'SICK', 2026, 2.5, 0, 2.5, '2026-04-14 05:59:24.176', '2026-04-14 06:02:09.663'),
(81, 31, 'ANNUAL', 2026, 5, 0, 5, '2026-04-14 05:59:24.189', '2026-04-14 06:02:09.671'),
(82, 31, 'SICK', 2026, 2.5, 0, 2.5, '2026-04-14 05:59:24.191', '2026-04-14 06:02:09.674'),
(83, 2, 'MATERNITY', 2026, 60, 0, 60, '2026-04-14 05:59:50.890', '2026-04-14 05:59:50.890');

-- --------------------------------------------------------

--
-- Table structure for table `leave_requests`
--

CREATE TABLE `leave_requests` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `leave_type` enum('ANNUAL','SICK','EMERGENCY','UNPAID','MATERNITY','PATERNITY','CASUAL','RELATIVES_DEATH','HAJJ','MARRIAGE','OTHERS') NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_days` double NOT NULL,
  `reason` text DEFAULT NULL,
  `status` enum('PENDING','APPROVED','REJECTED','CANCELLED') NOT NULL DEFAULT 'PENDING',
  `reviewed_by` int(11) DEFAULT NULL,
  `reviewed_at` datetime(3) DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leave_requests`
--

INSERT INTO `leave_requests` (`id`, `employee_id`, `leave_type`, `start_date`, `end_date`, `total_days`, `reason`, `status`, `reviewed_by`, `reviewed_at`, `review_notes`, `created_at`, `updated_at`) VALUES
(1, 3, 'ANNUAL', '2026-04-02', '2026-04-17', 16, 'ok', 'APPROVED', 7, '2026-04-02 10:17:04.981', 'ok', '2026-04-02 10:16:47.719', '2026-04-02 10:17:04.982'),
(7, 3, 'SICK', '2026-04-03', '2026-04-06', 4, 'okd', 'APPROVED', 7, '2026-04-03 12:31:39.086', 'ok', '2026-04-03 12:30:50.509', '2026-04-03 12:31:39.087'),
(8, 4, 'SICK', '2026-04-06', '2026-04-15', 10, 'ok', 'APPROVED', 7, '2026-04-06 06:16:03.819', 'ok', '2026-04-06 06:15:46.475', '2026-04-06 06:16:03.820'),
(10, 4, 'SICK', '2026-04-08', '2026-04-17', 10, 'u', 'APPROVED', 7, '2026-04-08 08:45:16.049', 'e', '2026-04-08 08:44:56.349', '2026-04-08 08:45:16.051'),
(13, 2, 'SICK', '2026-04-09', '2026-04-13', 5, 'ok', 'APPROVED', 7, '2026-04-09 09:36:55.595', 'ok', '2026-04-09 09:36:40.239', '2026-04-09 09:36:55.596'),
(14, 2, 'ANNUAL', '2026-04-09', '2026-04-21', 13, 'ok', 'APPROVED', 7, '2026-04-09 09:38:47.789', 'done', '2026-04-09 09:38:14.550', '2026-04-09 09:38:47.793');

-- --------------------------------------------------------

--
-- Table structure for table `monthly_financials`
--

CREATE TABLE `monthly_financials` (
  `id` int(11) NOT NULL,
  `type` varchar(20) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `month` varchar(10) NOT NULL,
  `year` int(11) NOT NULL,
  `branch` varchar(100) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `monthly_financials`
--

INSERT INTO `monthly_financials` (`id`, `type`, `amount`, `month`, `year`, `branch`, `created_at`, `updated_at`) VALUES
(9, 'REVENUE', 2000.00, 'Apr', 2026, 'Tubli Branch', '2026-04-16 06:22:30.280', '2026-04-16 06:22:30.280'),
(11, 'SALARY', 1000.00, 'Apr', 2026, 'Tubli Branch', '2026-04-16 06:36:44.712', '2026-04-16 06:36:44.712');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `payment_type` enum('EXPENSE_PAYMENT','LABCASE_PAYMENT') NOT NULL,
  `expense_id` int(11) DEFAULT NULL,
  `lab_case_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` enum('CASH','BANK_TRANSFER','CHEQUE','CREDIT_CARD','ONLINE') NOT NULL DEFAULT 'CASH',
  `reference_number` varchar(100) DEFAULT NULL,
  `status` enum('PENDING','PARTIAL','PAID','REFUNDED','OVERDUE') NOT NULL DEFAULT 'PAID',
  `notes` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `payment_type`, `expense_id`, `lab_case_id`, `amount`, `payment_date`, `payment_method`, `reference_number`, `status`, `notes`, `created_at`, `updated_at`) VALUES
(53, 'EXPENSE_PAYMENT', 33, NULL, 300.00, '2026-04-15', 'CASH', NULL, 'PAID', 'ok', '2026-04-15 11:01:22.368', '2026-04-15 11:01:22.368'),
(54, 'LABCASE_PAYMENT', NULL, 31, 600.00, '2026-04-15', 'CASH', NULL, 'PAID', 'ok', '2026-04-15 11:03:05.469', '2026-04-15 11:03:05.469'),
(55, 'EXPENSE_PAYMENT', 35, NULL, 100.00, '2026-04-16', 'CASH', NULL, 'PAID', 'okkkk', '2026-04-16 08:39:38.027', '2026-04-16 08:39:38.027'),
(56, 'EXPENSE_PAYMENT', 34, NULL, 300.00, '2026-04-16', 'CASH', NULL, 'PAID', 'okkkk', '2026-04-16 08:39:38.041', '2026-04-16 08:39:38.041'),
(57, 'LABCASE_PAYMENT', NULL, 32, 200.00, '2026-04-16', 'BANK_TRANSFER', NULL, 'PAID', 'ok', '2026-04-16 08:46:54.648', '2026-04-16 08:46:54.648'),
(58, 'LABCASE_PAYMENT', NULL, 33, 100.00, '2026-04-16', 'BANK_TRANSFER', NULL, 'PAID', 'ok', '2026-04-16 08:46:54.658', '2026-04-16 08:46:54.658'),
(59, 'LABCASE_PAYMENT', NULL, 34, 20.00, '2026-04-17', 'CHEQUE', NULL, 'PAID', 'okkkkk', '2026-04-17 05:40:08.467', '2026-04-17 05:40:08.467'),
(60, 'LABCASE_PAYMENT', NULL, 35, 1.00, '2026-04-17', 'CHEQUE', NULL, 'PAID', 'okkkkk', '2026-04-17 05:40:08.480', '2026-04-17 05:40:08.480'),
(61, 'LABCASE_PAYMENT', NULL, 38, 12.00, '2026-04-17', 'CHEQUE', NULL, 'PAID', 'okkkkk', '2026-04-17 05:40:08.487', '2026-04-17 05:40:08.487'),
(62, 'LABCASE_PAYMENT', NULL, NULL, 0.00, '2026-04-17', 'CHEQUE', NULL, 'PAID', 'okkkkk', '2026-04-17 05:40:08.491', '2026-04-17 05:40:08.491');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `module` varchar(50) NOT NULL,
  `can_view` tinyint(1) NOT NULL DEFAULT 0,
  `can_create` tinyint(1) NOT NULL DEFAULT 0,
  `can_update` tinyint(1) NOT NULL DEFAULT 0,
  `can_delete` tinyint(1) NOT NULL DEFAULT 0,
  `can_export` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `role_id`, `module`, `can_view`, `can_create`, `can_update`, `can_delete`, `can_export`) VALUES
(1, 1, 'dashboard', 1, 1, 1, 1, 1),
(2, 1, 'lab_cases', 1, 1, 1, 1, 1),
(3, 1, 'expenses', 1, 1, 1, 1, 1),
(4, 1, 'vendors', 1, 1, 1, 1, 1),
(5, 1, 'employees', 1, 1, 1, 1, 1),
(6, 1, 'leaves', 1, 1, 1, 1, 1),
(7, 1, 'payments', 1, 1, 1, 1, 1),
(8, 1, 'schedules', 1, 1, 1, 1, 1),
(9, 1, 'reminders', 1, 1, 1, 1, 1),
(10, 1, 'documents', 1, 1, 1, 1, 1),
(11, 1, 'finance', 1, 1, 1, 1, 1),
(12, 1, 'permissions', 1, 1, 1, 1, 1),
(13, 2, 'dashboard', 1, 1, 1, 1, 1),
(14, 2, 'lab_cases', 1, 1, 1, 1, 1),
(15, 2, 'expenses', 1, 1, 1, 1, 1),
(16, 2, 'vendors', 1, 1, 1, 1, 1),
(17, 2, 'employees', 1, 1, 1, 1, 1),
(18, 2, 'leaves', 1, 1, 1, 1, 1),
(19, 2, 'payments', 1, 1, 1, 1, 1),
(20, 2, 'schedules', 1, 1, 1, 0, 1),
(21, 2, 'reminders', 1, 1, 1, 1, 1),
(22, 2, 'documents', 1, 1, 1, 1, 1),
(23, 2, 'finance', 1, 0, 0, 0, 1),
(24, 2, 'permissions', 0, 0, 0, 0, 0),
(25, 3, 'dashboard', 1, 1, 1, 0, 0),
(26, 3, 'lab_cases', 1, 1, 1, 1, 1),
(27, 3, 'expenses', 0, 0, 0, 0, 0),
(28, 3, 'vendors', 1, 1, 1, 1, 1),
(29, 3, 'employees', 1, 1, 1, 1, 1),
(30, 3, 'leaves', 1, 1, 0, 0, 0),
(31, 3, 'payments', 0, 0, 0, 0, 0),
(32, 3, 'schedules', 1, 0, 0, 0, 0),
(33, 3, 'reminders', 1, 1, 1, 0, 0),
(34, 3, 'documents', 1, 1, 1, 1, 1),
(35, 3, 'finance', 0, 0, 0, 0, 0),
(36, 3, 'permissions', 0, 0, 0, 0, 0),
(37, 4, 'dashboard', 1, 0, 0, 0, 0),
(38, 4, 'lab_cases', 1, 0, 1, 0, 0),
(39, 4, 'expenses', 0, 0, 0, 0, 0),
(40, 4, 'vendors', 0, 0, 0, 0, 0),
(41, 4, 'employees', 0, 0, 0, 0, 0),
(42, 4, 'leaves', 1, 1, 0, 0, 0),
(43, 4, 'payments', 0, 0, 0, 0, 0),
(44, 4, 'schedules', 1, 1, 1, 1, 1),
(45, 4, 'reminders', 1, 1, 1, 0, 0),
(46, 4, 'documents', 0, 0, 0, 0, 0),
(47, 4, 'finance', 0, 0, 0, 0, 0),
(48, 4, 'permissions', 0, 0, 0, 0, 0),
(49, 5, 'dashboard', 1, 0, 0, 0, 0),
(50, 5, 'lab_cases', 1, 0, 1, 0, 0),
(51, 5, 'expenses', 0, 0, 0, 0, 0),
(52, 5, 'vendors', 0, 0, 0, 0, 0),
(53, 5, 'employees', 1, 0, 0, 0, 0),
(54, 5, 'leaves', 1, 1, 0, 0, 0),
(55, 5, 'payments', 0, 0, 0, 0, 0),
(56, 5, 'schedules', 1, 0, 0, 0, 0),
(57, 5, 'reminders', 1, 1, 0, 0, 0),
(58, 5, 'documents', 1, 1, 1, 1, 1),
(59, 5, 'finance', 0, 0, 0, 0, 0),
(60, 5, 'permissions', 0, 0, 0, 0, 0),
(61, 6, 'dashboard', 1, 0, 0, 0, 0),
(62, 6, 'lab_cases', 1, 0, 0, 0, 0),
(63, 6, 'expenses', 1, 1, 1, 0, 1),
(64, 6, 'vendors', 1, 1, 1, 1, 1),
(65, 6, 'employees', 1, 1, 1, 1, 1),
(66, 6, 'leaves', 1, 1, 0, 0, 0),
(67, 6, 'payments', 1, 1, 1, 0, 1),
(68, 6, 'schedules', 1, 0, 0, 0, 1),
(69, 6, 'reminders', 1, 0, 0, 0, 0),
(70, 6, 'documents', 1, 1, 1, 1, 1),
(71, 6, 'finance', 1, 0, 0, 0, 1),
(72, 6, 'permissions', 0, 0, 0, 0, 1),
(73, 1, 'laboratories', 1, 1, 1, 1, 1),
(74, 1, 'schedule', 1, 1, 1, 1, 1),
(75, 1, 'financials', 1, 1, 1, 1, 1),
(76, 1, 'reports', 1, 1, 1, 1, 1),
(77, 1, 'leave_balance', 1, 1, 1, 1, 1),
(78, 1, 'settings', 1, 1, 1, 1, 1),
(79, 2, 'laboratories', 1, 1, 1, 1, 1),
(80, 2, 'schedule', 1, 1, 1, 1, 1),
(81, 2, 'financials', 1, 1, 1, 1, 1),
(82, 2, 'reports', 1, 1, 1, 1, 1),
(83, 2, 'leave_balance', 0, 0, 0, 0, 0),
(84, 2, 'settings', 1, 1, 1, 1, 1),
(85, 3, 'laboratories', 1, 1, 1, 1, 1),
(86, 3, 'schedule', 1, 0, 1, 0, 0),
(87, 3, 'financials', 0, 0, 0, 0, 0),
(88, 3, 'reports', 0, 0, 0, 0, 0),
(89, 3, 'leave_balance', 0, 0, 0, 0, 0),
(90, 3, 'settings', 1, 0, 0, 0, 0),
(91, 4, 'laboratories', 0, 0, 0, 0, 0),
(92, 4, 'schedule', 1, 0, 0, 0, 0),
(93, 4, 'financials', 0, 0, 0, 0, 0),
(94, 4, 'reports', 0, 0, 0, 0, 0),
(95, 4, 'leave_balance', 0, 0, 0, 0, 0),
(96, 4, 'settings', 1, 0, 0, 0, 0),
(97, 5, 'laboratories', 0, 0, 0, 0, 0),
(98, 5, 'schedule', 1, 0, 0, 0, 0),
(99, 5, 'financials', 0, 0, 0, 0, 0),
(100, 5, 'reports', 0, 0, 0, 0, 0),
(101, 5, 'leave_balance', 0, 0, 0, 0, 0),
(102, 5, 'settings', 1, 0, 0, 0, 0),
(103, 6, 'laboratories', 1, 1, 1, 1, 1),
(104, 6, 'schedule', 1, 0, 0, 0, 0),
(105, 6, 'financials', 1, 1, 1, 0, 1),
(106, 6, 'reports', 1, 0, 0, 0, 0),
(107, 6, 'leave_balance', 0, 0, 0, 0, 0),
(108, 6, 'settings', 1, 0, 0, 0, 0),
(109, 1, 'work_schedule', 1, 1, 1, 1, 1),
(110, 2, 'work_schedule', 1, 1, 1, 1, 1),
(111, 3, 'work_schedule', 1, 1, 1, 1, 1),
(112, 4, 'work_schedule', 1, 1, 1, 1, 1),
(113, 5, 'work_schedule', 1, 1, 0, 0, 0),
(114, 6, 'work_schedule', 1, 1, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `reminders`
--

CREATE TABLE `reminders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `reminder_type` enum('LABCASE','PAYMENT','LEAVE','SCHEDULE','EXPENSE','GENERAL') NOT NULL DEFAULT 'GENERAL',
  `title` varchar(200) NOT NULL,
  `body` text DEFAULT NULL,
  `due_at` datetime(3) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `is_sent` tinyint(1) NOT NULL DEFAULT 0,
  `related_id` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `branch` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `method` varchar(50) DEFAULT 'In-App',
  `notify_at` datetime(3) DEFAULT NULL,
  `severity` varchar(20) DEFAULT 'info',
  `target_user_id` int(11) DEFAULT NULL,
  `attachment_url` varchar(600) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reminders`
--

INSERT INTO `reminders` (`id`, `user_id`, `reminder_type`, `title`, `body`, `due_at`, `is_read`, `is_sent`, `related_id`, `created_at`, `updated_at`, `branch`, `description`, `method`, `notify_at`, `severity`, `target_user_id`, `attachment_url`) VALUES
(33, 7, 'GENERAL', 'document chack', 'Work Permit', '2026-04-10 00:00:00.000', 0, 0, NULL, '2026-04-10 12:02:16.387', '2026-04-10 12:02:16.387', 'All Branches', 'document upload ', 'Email', '2026-04-10 00:00:00.000', 'info', 31, 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/WhatsApp_Image_2026-03-16_at_11.24.33_AM_fg7nGiCg85.jpeg'),
(35, 7, 'GENERAL', 'update chack', 'License Renewal', '2026-04-13 00:00:00.000', 0, 0, NULL, '2026-04-13 10:40:23.722', '2026-04-13 10:40:23.722', 'All Branches', 'this is all good in project', 'Email', '2026-04-13 00:00:00.000', 'warning', 31, 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/WhatsApp_Image_2026-03-16_at_11.24.33_AM_wWSTePGn1.jpeg'),
(42, 7, 'GENERAL', 'testing all', 'Others', '2026-04-15 00:00:00.000', 0, 0, NULL, '2026-04-15 05:40:42.466', '2026-04-15 05:40:42.466', 'Manama Branch', 'try', 'In-App', '2026-04-15 00:00:00.000', 'info', 31, 'https://ik.imagekit.io/skwz3tmxw/dental-reminders/Lab_Cases_Report_2026-04-14_U5KkQeZbT.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'ADMIN', 'System Administrator - Full Access', '2026-04-02 09:03:00.392', '2026-04-03 06:58:32.593'),
(2, 'MANAGER', 'Clinic Manager - Operational Oversight', '2026-04-02 09:03:00.399', '2026-04-03 06:58:32.604'),
(3, 'SECRETARY', 'Clinic Secretary - Patient and Case Coordination', '2026-04-02 09:03:00.402', '2026-04-03 06:58:32.607'),
(4, 'DENTIST', 'Specialist Dentist - Clinical focus', '2026-04-02 09:03:00.405', '2026-04-03 06:58:32.611'),
(5, 'ASSISTANT', 'Dental Assistant - Operational Support', '2026-04-02 09:03:00.408', '2026-04-03 06:58:32.614'),
(6, 'ACCOUNTANT', 'Financial Officer - Billing and Expenses', '2026-04-02 09:03:00.411', '2026-04-03 06:58:32.617');

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `schedule_type` enum('SHIFT','APPOINTMENT','OFF_DAY','MEETING') NOT NULL DEFAULT 'SHIFT',
  `title` varchar(200) DEFAULT NULL,
  `start_time` datetime(3) NOT NULL,
  `end_time` datetime(3) NOT NULL,
  `is_recurring` tinyint(1) NOT NULL DEFAULT 0,
  `recurrence_rule` varchar(200) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `branch` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `employee_id`, `schedule_type`, `title`, `start_time`, `end_time`, `is_recurring`, `recurrence_rule`, `notes`, `created_at`, `updated_at`, `branch`) VALUES
(47, 4, 'SHIFT', 'Work Shift', '2026-05-03 03:30:00.000', '2026-05-03 11:30:00.000', 0, NULL, NULL, '2026-04-02 11:21:08.542', '2026-04-02 11:21:08.542', 'Tubli'),
(79, 3, 'SHIFT', 'Work Shift', '2026-05-03 03:30:00.000', '2026-05-03 11:30:00.000', 0, NULL, NULL, '2026-04-02 11:41:19.427', '2026-04-02 11:41:19.427', 'Tubli'),
(80, 3, 'SHIFT', 'Work Shift', '2026-05-04 03:30:00.000', '2026-05-04 11:30:00.000', 0, NULL, NULL, '2026-04-02 11:41:19.427', '2026-04-02 11:41:19.427', 'Tubli'),
(81, 3, 'SHIFT', 'Work Shift', '2026-05-05 03:30:00.000', '2026-05-05 11:30:00.000', 0, NULL, NULL, '2026-04-02 11:41:19.427', '2026-04-02 11:41:19.427', 'Tubli'),
(82, 3, 'SHIFT', 'Work Shift', '2026-05-06 03:30:00.000', '2026-05-06 11:30:00.000', 0, NULL, NULL, '2026-04-02 11:41:19.427', '2026-04-02 11:41:19.427', 'Tubli'),
(83, 3, 'SHIFT', 'Work Shift', '2026-05-07 03:30:00.000', '2026-05-07 11:30:00.000', 0, NULL, NULL, '2026-04-02 11:41:19.427', '2026-04-02 11:41:19.427', 'Tubli'),
(135, 6, 'SHIFT', 'Work Shift', '2026-05-03 03:30:00.000', '2026-05-03 11:30:00.000', 0, NULL, NULL, '2026-04-04 09:31:37.786', '2026-04-04 09:31:37.786', 'Tubli'),
(136, 6, 'SHIFT', 'Work Shift', '2026-05-04 03:30:00.000', '2026-05-04 11:30:00.000', 0, NULL, NULL, '2026-04-04 09:31:37.786', '2026-04-04 09:31:37.786', 'Tubli'),
(137, 6, 'SHIFT', 'Work Shift', '2026-05-05 03:30:00.000', '2026-05-05 11:30:00.000', 0, NULL, NULL, '2026-04-04 09:31:37.786', '2026-04-04 09:31:37.786', 'Tubli'),
(138, 6, 'SHIFT', 'Work Shift', '2026-05-10 03:30:00.000', '2026-05-10 11:30:00.000', 0, NULL, NULL, '2026-04-04 09:31:37.786', '2026-04-04 09:31:37.786', 'Tubli'),
(139, 6, 'SHIFT', 'Work Shift', '2026-05-11 03:30:00.000', '2026-05-11 11:30:00.000', 0, NULL, NULL, '2026-04-04 09:31:37.786', '2026-04-04 09:31:37.786', 'Tubli'),
(140, 4, 'SHIFT', 'Work Shift', '2026-04-06 03:30:00.000', '2026-04-06 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(141, 4, 'SHIFT', 'Work Shift', '2026-04-07 03:30:00.000', '2026-04-07 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(142, 4, 'SHIFT', 'Work Shift', '2026-04-08 03:30:00.000', '2026-04-08 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(143, 4, 'SHIFT', 'Work Shift', '2026-04-13 03:30:00.000', '2026-04-13 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(144, 4, 'SHIFT', 'Work Shift', '2026-04-14 03:30:00.000', '2026-04-14 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(145, 4, 'SHIFT', 'Work Shift', '2026-04-15 03:30:00.000', '2026-04-15 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(146, 4, 'SHIFT', 'Work Shift', '2026-04-20 03:30:00.000', '2026-04-20 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(147, 4, 'SHIFT', 'Work Shift', '2026-04-21 03:30:00.000', '2026-04-21 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(148, 4, 'SHIFT', 'Work Shift', '2026-04-22 03:30:00.000', '2026-04-22 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(149, 4, 'SHIFT', 'Work Shift', '2026-04-27 03:30:00.000', '2026-04-27 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(150, 4, 'SHIFT', 'Work Shift', '2026-04-28 03:30:00.000', '2026-04-28 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(151, 4, 'SHIFT', 'Work Shift', '2026-04-29 03:30:00.000', '2026-04-29 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(152, 4, 'SHIFT', 'Work Shift', '2026-05-04 03:30:00.000', '2026-05-04 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(153, 4, 'SHIFT', 'Work Shift', '2026-05-05 03:30:00.000', '2026-05-05 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(154, 4, 'SHIFT', 'Work Shift', '2026-05-06 03:30:00.000', '2026-05-06 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(155, 4, 'SHIFT', 'Work Shift', '2026-05-11 03:30:00.000', '2026-05-11 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(156, 4, 'SHIFT', 'Work Shift', '2026-05-12 03:30:00.000', '2026-05-12 11:30:00.000', 0, NULL, NULL, '2026-04-06 06:14:13.065', '2026-04-06 06:14:13.065', 'Tubli'),
(187, 5, 'SHIFT', 'Work Shift', '2026-04-10 03:30:00.000', '2026-04-10 11:30:00.000', 0, NULL, NULL, '2026-04-09 05:45:17.805', '2026-04-09 05:45:17.805', 'Tubli'),
(188, 5, 'SHIFT', 'Work Shift', '2026-04-13 03:30:00.000', '2026-04-13 11:30:00.000', 0, NULL, NULL, '2026-04-09 05:45:17.805', '2026-04-09 05:45:17.805', 'Tubli'),
(189, 5, 'SHIFT', 'Work Shift', '2026-04-15 03:30:00.000', '2026-04-15 11:30:00.000', 0, NULL, NULL, '2026-04-09 05:45:17.805', '2026-04-09 05:45:17.805', 'Tubli'),
(193, 2, 'SHIFT', 'Work Shift', '2026-04-12 03:30:00.000', '2026-04-12 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(194, 2, 'SHIFT', 'Work Shift', '2026-04-13 03:30:00.000', '2026-04-13 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(195, 2, 'SHIFT', 'Work Shift', '2026-04-14 03:30:00.000', '2026-04-14 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(196, 2, 'SHIFT', 'Work Shift', '2026-04-19 03:30:00.000', '2026-04-19 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(197, 2, 'SHIFT', 'Work Shift', '2026-04-20 03:30:00.000', '2026-04-20 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(198, 2, 'SHIFT', 'Work Shift', '2026-04-21 03:30:00.000', '2026-04-21 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(199, 2, 'SHIFT', 'Work Shift', '2026-04-26 03:30:00.000', '2026-04-26 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(200, 2, 'SHIFT', 'Work Shift', '2026-04-27 03:30:00.000', '2026-04-27 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(201, 2, 'SHIFT', 'Work Shift', '2026-04-28 03:30:00.000', '2026-04-28 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(202, 2, 'SHIFT', 'Work Shift', '2026-05-03 03:30:00.000', '2026-05-03 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(203, 2, 'SHIFT', 'Work Shift', '2026-05-04 03:30:00.000', '2026-05-04 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(204, 2, 'SHIFT', 'Work Shift', '2026-05-05 03:30:00.000', '2026-05-05 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(205, 2, 'SHIFT', 'Work Shift', '2026-05-10 03:30:00.000', '2026-05-10 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(206, 2, 'SHIFT', 'Work Shift', '2026-05-11 03:30:00.000', '2026-05-11 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli'),
(207, 2, 'SHIFT', 'Work Shift', '2026-05-12 03:30:00.000', '2026-05-12 11:30:00.000', 0, NULL, NULL, '2026-04-09 09:40:51.497', '2026-04-09 09:40:51.497', 'Tubli');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password_hash` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `role_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password_hash`, `is_active`, `last_login_at`, `created_at`, `updated_at`, `role_id`) VALUES
(2, 'manager@gmail.com', '$2b$10$cuxZip8fJWZtyfbmFJuEReSHDJqEs55cXONB3Z9heCJs0hFVez1Vy', 1, '2026-04-16 12:27:35.931', '2026-04-02 09:03:00.842', '2026-04-16 12:27:35.932', 2),
(3, 'secretary@gmail.com', '$2b$10$Qit2qjhLwrQ9x8WmRLbLiO2b/rsRFW7YUxJJ9gEUIaTFkPoVqWsTK', 1, '2026-04-16 12:19:08.430', '2026-04-02 09:03:00.952', '2026-04-16 12:19:08.431', 3),
(4, 'dentist@gmail.com', '$2b$10$ms52/mNxyrYGYcKW2FAjN.hyaBb2KYU1Ey3DENtpQpCid0f3f8E0y', 1, '2026-04-10 06:51:56.696', '2026-04-02 09:03:01.063', '2026-04-10 06:51:56.697', 4),
(5, 'assistant@gmail.com', '$2b$10$eSJJ42EefkXBwOfQm7QwjurYTRAz9hNW9j5/rfzZ2p430XHSVIL0C', 1, '2026-04-16 10:38:34.701', '2026-04-02 09:03:01.174', '2026-04-16 10:38:34.703', 5),
(6, 'accountant@gmail.com', '$2b$10$Oq1qBj7ebNeI1beTT2/HdeFEceEL.Y4oXt1gHF.EW0mx0nQsHmI.6', 1, '2026-04-16 12:34:13.745', '2026-04-02 09:03:01.287', '2026-04-16 12:34:13.747', 6),
(7, 'drtalal@alawidental.com', '$2b$10$8ulUONhuETu8GhVEfGAksOaNr8GtaFeRS9GuSlTksKk8EXSU27oMa', 1, '2026-04-16 12:46:36.675', '2026-04-02 09:36:02.903', '2026-04-16 12:46:36.677', 1),
(31, 'lightlabcreation@gmail.com', '$2b$10$DynbAxlryOboIi72I/48V.j1fewcwXIXINw9E4hHsJtKt1d3dsenu', 1, '2026-04-13 07:52:57.054', '2026-04-10 11:25:45.427', '2026-04-14 09:16:28.725', 4);

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `categories` varchar(500) DEFAULT NULL,
  `contact_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `tax_id` varchar(50) DEFAULT NULL,
  `bank_name` varchar(100) DEFAULT NULL,
  `bank_account` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `notes` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`id`, `name`, `categories`, `contact_name`, `phone`, `email`, `address`, `tax_id`, `bank_name`, `bank_account`, `is_active`, `notes`, `created_at`, `updated_at`) VALUES
(15, 'superVensor', 'Materials,Repair,Service,Groceries,Cleaning,Electricity & Water Bills,Equipment Purchase,Rent,Phone Bills,right,Others,wrong', '', '1212121345', 'superVendor@gmail.com', 'main bulding', '', '', '', 1, '', '2026-04-09 07:09:01.445', '2026-04-09 07:09:01.445'),
(71, 'ven', 'Cleaning', 'ven', '777777889', 'ven@gmail.com', '8n', '', '', '', 1, '', '2026-04-14 10:10:52.605', '2026-04-14 10:10:52.605');

-- --------------------------------------------------------

--
-- Table structure for table `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('0d3fce69-0483-400e-bc67-3ea2b6683a68', '50108ebd772824862a6969c244c51f76606c3313f2a76d4b67b3d7ae35f54fa9', '2026-04-02 09:02:55.821', '20260327061353_update_leave_types', NULL, NULL, '2026-04-02 09:02:55.809', 1),
('331da78f-f9fb-496e-8d4e-037db27b48a2', 'fbba58ebc5fd9b76641dadcd400a6fa4e30147239d01c83255a7b1f8f5732349', '2026-04-02 09:02:55.735', '20260326070339_add_branch_to_expense', NULL, NULL, '2026-04-02 09:02:55.727', 1),
('396ed67d-a3aa-4321-8936-68682bd23337', '3d5ead16266c9766826fe460ae578f4cf8550afee59ed203742ba1789cf78cee', '2026-04-02 09:02:55.980', '20260328102420_add_target_user_to_reminder', NULL, NULL, '2026-04-02 09:02:55.940', 1),
('538621a2-5a89-4dc2-82dc-c11ba364cd27', '1a30164f83a1d36bd8631d2ffa4eb8a6dbe5c06ae9f4479867b2ddf9a32f8c99', '2026-04-02 09:02:55.771', '20260326113012_add_reminder_fields', NULL, NULL, '2026-04-02 09:02:55.762', 1),
('64feb682-5660-4783-a3fa-e5316a740674', '26d3b8a977e4ebc974419d504d4d25a968a8a21bd915e8748c668af16db47b46', '2026-04-02 09:02:55.808', '20260326131135_add_expense_document_category', NULL, NULL, '2026-04-02 09:02:55.772', 1),
('6a17f40f-7879-40d8-bdc8-4138c09416e3', '558f8c695698e7badbedfa46b52101f882da464424d25afd8666bae784e02e93', '2026-04-02 09:02:55.939', '20260327071844_add_rbac_system', NULL, NULL, '2026-04-02 09:02:55.822', 1),
('8475e503-ea65-4882-9969-7ff66a4319bd', '9e84564d60b47734b6d27dc9f4514d69b2f267048abf662fba718b2bbe46d860', '2026-04-02 09:02:55.665', '20260325090848_update_lab_case_status', NULL, NULL, '2026-04-02 09:02:55.593', 1),
('97610053-0c51-4c96-a026-20c8488dc5f1', '8ca2fbe07df6428f3d065216cf0dd8027c378215edd56336133f00bab3af0a97', '2026-04-02 09:02:55.741', '20260326071936_add_branch_to_payment', NULL, NULL, '2026-04-02 09:02:55.735', 1),
('a1acf634-d946-4702-ae2b-9a4f4a730295', '74c7ae171cb6af8c60f692b5b2a35d2a6ce29aa30ce4dff849a7a38217aa819f', '2026-04-02 09:02:58.802', '20260402090258_enhance_docs_and_reminders', NULL, NULL, '2026-04-02 09:02:58.662', 1),
('a77a617d-aefc-4a70-b574-f508b2d9f0bf', '5f6b0f34354e62cd605312d861656169cd6a1e9cb0be2b73b9ba100b432a8a1e', '2026-04-02 09:02:55.725', '20260326062445_add_branch_to_labcase', NULL, NULL, '2026-04-02 09:02:55.718', 1),
('b7fc26fd-2187-4fb5-8956-4d1c8c61486f', '7f0505b3066784353088bcd46f8419442464b264d87157a991a0e94d81b5b631', '2026-04-02 09:02:55.761', '20260326111107_add_monthly_financials', NULL, NULL, '2026-04-02 09:02:55.753', 1),
('ba641fe5-a713-4255-b112-f9424e46de4c', 'f91aa53c9db021ddf493a1ac3e03228a92d2fce4aead95f7dcf266d5ccd4129e', '2026-04-02 09:02:55.717', '20260326054038_add_case_log', NULL, NULL, '2026-04-02 09:02:55.666', 1),
('d3a45f47-ea99-4972-858c-b61bc8a07c03', 'fc736949fc3033fd6cdd16fe75dce67f181da2b2fb91488f1fc89085d438d316', '2026-04-02 09:02:55.591', '20260325055224_init', NULL, NULL, '2026-04-02 09:02:54.649', 1),
('e6841c5b-85ab-4981-a6d2-71435f15f689', 'a3a5f3689baee6f50985046fed7cd275ef45493b7831c0d93ecbf39a7702b3e8', '2026-04-04 06:58:59.912', '20260404065859_add_dynamic_categories', NULL, NULL, '2026-04-04 06:58:59.850', 1),
('f29b427c-ba44-484c-b2e5-4bc204b089a5', '553365d9b7afa9958330513b3f0f01f13fa33ce328d692b07bf5ccb24c885fd2', '2026-04-02 09:02:55.752', '20260326090444_add_branch_to_schedule', NULL, NULL, '2026-04-02 09:02:55.742', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `case_logs`
--
ALTER TABLE `case_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_logs_lab_case_id_fkey` (`lab_case_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_module_key` (`name`,`module`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documents_vendor_id_fkey` (`vendor_id`),
  ADD KEY `documents_lab_case_id_fkey` (`lab_case_id`),
  ADD KEY `documents_expense_id_fkey` (`expense_id`),
  ADD KEY `documents_payment_id_fkey` (`payment_id`),
  ADD KEY `documents_employee_id_fkey` (`employee_id`),
  ADD KEY `documents_laboratory_id_fkey` (`laboratory_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_user_id_key` (`user_id`),
  ADD UNIQUE KEY `employees_national_id_key` (`national_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_vendor_id_fkey` (`vendor_id`);

--
-- Indexes for table `laboratories`
--
ALTER TABLE `laboratories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lab_cases`
--
ALTER TABLE `lab_cases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `lab_cases_case_number_key` (`case_number`),
  ADD KEY `lab_cases_dentist_id_fkey` (`dentist_id`),
  ADD KEY `lab_cases_laboratory_id_fkey` (`laboratory_id`);

--
-- Indexes for table `leave_balances`
--
ALTER TABLE `leave_balances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `leave_balances_employee_id_leave_type_year_key` (`employee_id`,`leave_type`,`year`);

--
-- Indexes for table `leave_requests`
--
ALTER TABLE `leave_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leave_requests_employee_id_fkey` (`employee_id`);

--
-- Indexes for table `monthly_financials`
--
ALTER TABLE `monthly_financials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_expense_id_fkey` (`expense_id`),
  ADD KEY `payments_lab_case_id_fkey` (`lab_case_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_role_id_module_key` (`role_id`,`module`);

--
-- Indexes for table `reminders`
--
ALTER TABLE `reminders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reminders_user_id_fkey` (`user_id`),
  ADD KEY `reminders_target_user_id_fkey` (`target_user_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_key` (`name`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `schedules_employee_id_fkey` (`employee_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_key` (`email`),
  ADD KEY `users_role_id_fkey` (`role_id`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `case_logs`
--
ALTER TABLE `case_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=215;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `laboratories`
--
ALTER TABLE `laboratories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `lab_cases`
--
ALTER TABLE `lab_cases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `leave_balances`
--
ALTER TABLE `leave_balances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `leave_requests`
--
ALTER TABLE `leave_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `monthly_financials`
--
ALTER TABLE `monthly_financials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- AUTO_INCREMENT for table `reminders`
--
ALTER TABLE `reminders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=241;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `case_logs`
--
ALTER TABLE `case_logs`
  ADD CONSTRAINT `case_logs_lab_case_id_fkey` FOREIGN KEY (`lab_case_id`) REFERENCES `lab_cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_employee_id_fkey` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_expense_id_fkey` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_lab_case_id_fkey` FOREIGN KEY (`lab_case_id`) REFERENCES `lab_cases` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_laboratory_id_fkey` FOREIGN KEY (`laboratory_id`) REFERENCES `laboratories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_payment_id_fkey` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `documents_vendor_id_fkey` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_vendor_id_fkey` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `lab_cases`
--
ALTER TABLE `lab_cases`
  ADD CONSTRAINT `lab_cases_dentist_id_fkey` FOREIGN KEY (`dentist_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `lab_cases_laboratory_id_fkey` FOREIGN KEY (`laboratory_id`) REFERENCES `laboratories` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `leave_balances`
--
ALTER TABLE `leave_balances`
  ADD CONSTRAINT `leave_balances_employee_id_fkey` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `leave_requests`
--
ALTER TABLE `leave_requests`
  ADD CONSTRAINT `leave_requests_employee_id_fkey` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_expense_id_fkey` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_lab_case_id_fkey` FOREIGN KEY (`lab_case_id`) REFERENCES `lab_cases` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `permissions`
--
ALTER TABLE `permissions`
  ADD CONSTRAINT `permissions_role_id_fkey` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reminders`
--
ALTER TABLE `reminders`
  ADD CONSTRAINT `reminders_target_user_id_fkey` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `reminders_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_employee_id_fkey` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_fkey` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
