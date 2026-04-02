-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 01, 2026 at 12:50 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `employee_saas`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` varchar(191) NOT NULL,
  `activityType` enum('ACTIVE','IDLE','MANUAL','SYSTEM','BREAK') NOT NULL DEFAULT 'ACTIVE',
  `productivity` enum('PRODUCTIVE','NEUTRAL','UNPRODUCTIVE') NOT NULL DEFAULT 'NEUTRAL',
  `duration` int(11) NOT NULL DEFAULT 0,
  `timestamp` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `appWebsite` varchar(191) DEFAULT 'Unknown',
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `taskId` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `activityType`, `productivity`, `duration`, `timestamp`, `appWebsite`, `employeeId`, `organizationId`, `createdAt`, `updatedAt`, `taskId`) VALUES
('048a03c0-7772-4d37-81e7-998d7c3ac2d1', 'BREAK', 'NEUTRAL', 900, '2026-04-01 05:30:00.000', 'Development', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:47:34.176', '2026-04-01 06:47:34.176', NULL),
('082e79c5-01cb-4106-86e1-10c59781f45b', 'IDLE', 'NEUTRAL', 30, '2026-03-31 07:24:32.218', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:24:32.221', '2026-03-31 07:24:32.221', NULL),
('08947be5-aab1-4182-af58-6a88fa8a61a9', 'BREAK', 'NEUTRAL', 19, '2026-03-30 11:15:16.932', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:15:16.934', '2026-03-30 11:15:36.183', NULL),
('08c7c725-4674-49d9-b0ee-439e3717713f', 'IDLE', 'NEUTRAL', 30, '2026-04-01 06:13:48.704', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:13:48.720', '2026-04-01 06:13:48.720', NULL),
('0a73a16e-9213-405a-a223-4e35ab28f931', 'BREAK', 'NEUTRAL', 244, '2026-03-30 11:23:42.183', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:23:42.185', '2026-03-30 11:27:46.257', NULL),
('101e4a7e-c23c-42dc-a5ff-90150dfdc0a3', 'BREAK', 'NEUTRAL', 0, '2026-03-31 05:59:39.553', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:59:39.547', '2026-03-31 05:59:40.058', NULL),
('110035cd-90f1-475f-81cb-e5a0491bc10d', 'BREAK', 'NEUTRAL', 3, '2026-03-30 12:24:57.858', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 12:24:57.859', '2026-03-30 12:25:01.815', NULL),
('12916758-2fa8-47fc-a4b6-11acccb0e2cd', 'BREAK', 'NEUTRAL', 0, '2026-03-30 11:51:15.136', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:51:15.140', '2026-03-30 11:51:15.140', NULL),
('12d239ae-cb80-4630-a281-a1b061d14def', 'BREAK', 'NEUTRAL', 237, '2026-03-31 05:51:16.920', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:51:16.921', '2026-03-31 05:55:14.596', NULL),
('13cbdb1e-81a1-42f1-9f5b-9461be908f75', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:58:13.958', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:58:13.958', '2026-03-31 06:58:13.958', NULL),
('14c6150f-bc68-4942-aa65-f5f5aa16b972', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:28:33.859', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:28:33.860', '2026-03-31 06:28:33.860', NULL),
('16223dc1-0a2f-4687-afb6-460ad5cba832', 'BREAK', 'NEUTRAL', 184, '2026-04-01 06:50:45.194', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:50:45.197', '2026-04-01 06:53:49.368', NULL),
('169f2fca-6694-43cc-ac8e-ad16cde6ce14', 'BREAK', 'NEUTRAL', 0, '2026-03-31 13:26:07.741', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:26:07.743', '2026-03-31 13:26:07.743', NULL),
('17cb235b-ff2f-4faf-931e-69d224214b8b', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:51:22.477', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:22.479', '2026-03-31 06:51:22.479', NULL),
('1b14d756-fd47-42a6-9fd7-52c9ebef07ee', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:28:03.273', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:28:03.278', '2026-03-31 06:28:03.278', NULL),
('1ccf6980-bff9-4b2a-857e-4ebb5327a668', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:51:26.516', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:26.544', '2026-03-31 06:51:26.544', NULL),
('1e2c5c34-ecb9-43f8-a17f-39bd2e1f390e', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:58:16.749', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:58:16.749', '2026-03-31 06:58:16.749', NULL),
('1ea563e6-a47e-4257-8dd4-b27f15f06cbe', 'BREAK', 'NEUTRAL', 0, '2026-04-01 08:48:39.722', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:48:39.724', '2026-04-01 08:48:39.724', NULL),
('1f6b7fdc-0a3b-4b44-9d95-dec0ff4960aa', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:24:13.935', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:24:13.932', '2026-03-31 06:24:13.932', NULL),
('213de114-652d-44f9-83e9-16e4466289a7', 'BREAK', 'NEUTRAL', 53, '2026-03-30 11:14:10.813', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:14:10.814', '2026-03-30 11:15:04.247', NULL),
('221c6295-e520-4c01-a4ca-2977605d69e3', 'BREAK', 'NEUTRAL', 0, '2026-04-01 09:02:54.866', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 09:02:54.868', '2026-04-01 09:02:54.868', NULL),
('27b7dfd2-22f8-4b0c-b3a0-ef212b4c6953', 'IDLE', 'NEUTRAL', 30, '2026-04-01 06:18:37.046', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:18:37.058', '2026-04-01 06:18:37.058', NULL),
('27cd0186-9207-4f81-8a82-0a50cf67d21a', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:24:14.003', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:24:13.997', '2026-03-31 06:24:13.997', NULL),
('293e42f9-1323-4501-9930-3a4da5a722f7', 'BREAK', 'NEUTRAL', 4, '2026-03-30 11:23:08.820', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:23:08.834', '2026-03-30 11:23:13.658', NULL),
('2b39560a-3df1-468b-ad1f-6f63b35a7606', 'ACTIVE', 'NEUTRAL', 37, '2026-03-31 12:59:21.505', 'Web Dashboard', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:59:21.507', '2026-03-31 12:59:21.507', NULL),
('2cbd60a2-6120-4386-b90d-de11b13c86cf', 'BREAK', 'NEUTRAL', 102, '2026-04-01 07:32:52.728', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:32:52.732', '2026-04-01 07:34:35.599', NULL),
('307aa70d-a44a-4bcc-adfa-378afee412c3', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:51:23.701', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:23.700', '2026-03-31 06:51:23.700', NULL),
('31aca100-481a-4939-a05f-689893955343', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:01:26.008', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:01:26.010', '2026-03-31 13:01:26.010', NULL),
('33c039a7-5d95-4a2d-b73c-c2e71253f92e', 'IDLE', 'NEUTRAL', 30, '2026-03-31 07:30:45.860', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:30:45.888', '2026-03-31 07:30:45.888', NULL),
('369fb5fa-ce6e-4eff-a708-ee0b3f451242', 'BREAK', 'NEUTRAL', 370, '2026-03-31 06:18:02.408', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:18:02.414', '2026-03-31 06:24:12.566', NULL),
('3831a5be-c31c-4d71-a6bd-a4ce50b69e57', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:53:00.199', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:53:00.205', '2026-03-31 06:53:00.205', NULL),
('3dc5f3f8-3414-49bd-aeae-ccf7dfbf8acb', 'BREAK', 'NEUTRAL', 0, '2026-04-01 07:46:26.590', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:46:26.591', '2026-04-01 07:46:26.591', NULL),
('3e8b0d5f-77ee-4618-9e79-f1afbac808c3', 'BREAK', 'NEUTRAL', 10, '2026-04-01 06:54:26.919', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:54:26.921', '2026-04-01 06:54:37.580', NULL),
('402f9f82-de2e-408a-867c-f3d784f136d3', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:42.677', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:42.679', '2026-03-31 06:52:42.679', NULL),
('40f3f175-f1f4-40de-ba11-b5510ec1951b', 'BREAK', 'NEUTRAL', 332, '2026-03-31 06:11:34.309', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:11:34.306', '2026-03-31 06:17:07.269', NULL),
('40fe7b89-05ad-45e6-9a3a-9a2c690b1772', 'BREAK', 'NEUTRAL', 573, '2026-03-31 12:04:26.851', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:04:26.852', '2026-03-31 12:14:00.082', NULL),
('4342dd20-f055-4e8a-b5df-695beb54b71c', 'BREAK', 'NEUTRAL', 19, '2026-03-31 07:24:32.287', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:24:32.289', '2026-03-31 07:24:52.038', NULL),
('443711b1-507f-4584-b81e-01925ac5b9fa', 'IDLE', 'NEUTRAL', 30, '2026-04-01 06:53:53.073', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:53:53.079', '2026-04-01 06:53:53.079', NULL),
('4570a5ea-5fbf-4853-b147-7622545371d9', 'IDLE', 'NEUTRAL', 30, '2026-04-01 06:50:45.103', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:50:45.110', '2026-04-01 06:50:45.110', NULL),
('46e932b8-c494-4e59-8484-326c20b63959', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:51:27.048', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:27.046', '2026-03-31 06:51:27.046', NULL),
('4a348f31-c6fc-46b7-acee-1e253e8e04c3', 'IDLE', 'NEUTRAL', 30, '2026-03-31 07:31:27.072', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:31:27.074', '2026-03-31 07:31:27.074', NULL),
('4a4124e1-3db9-4cfb-9a38-fa96a621da01', 'BREAK', 'NEUTRAL', 0, '2026-03-31 07:31:27.127', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:31:27.129', '2026-03-31 07:31:27.129', NULL),
('4c1febfc-ad22-4ae7-b608-f99b75710c99', 'ACTIVE', 'NEUTRAL', 16, '2026-04-01 05:46:45.587', 'Web Dashboard', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 05:46:45.594', '2026-04-01 05:46:45.594', NULL),
('4c3ae0ee-1b74-4098-a0b5-960c2f89e146', 'BREAK', 'NEUTRAL', 4, '2026-03-30 11:27:56.039', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:27:56.040', '2026-03-30 11:28:00.943', NULL),
('50101dc8-2b6f-4b5c-b89e-cb0ff0510500', 'BREAK', 'NEUTRAL', 15, '2026-03-31 07:30:46.009', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:30:46.010', '2026-03-31 07:31:01.700', NULL),
('50b1e90e-d2a5-4638-bb60-a68c44f897b2', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:24:24.727', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:24:24.729', '2026-03-31 06:24:24.729', NULL),
('50dbbcb6-c0fb-4062-bd82-0b8eac2c729a', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:51:27.002', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:27.002', '2026-03-31 06:51:27.002', NULL),
('52f4d83d-897f-4580-b70f-267a062f4533', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:28:03.328', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:28:03.329', '2026-03-31 06:28:04.216', NULL),
('5628f041-85d2-481c-9917-0f1e47059a58', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:51:26.565', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:26.564', '2026-03-31 06:51:26.564', NULL),
('562fc25d-1662-4155-ad22-e501277d74d3', 'BREAK', 'NEUTRAL', 1, '2026-03-30 11:46:52.377', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:46:52.380', '2026-03-30 11:46:53.856', NULL),
('58d0e55e-fe39-4eb2-8e2d-b3486230943b', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:51:25.448', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:25.449', '2026-03-31 06:51:25.449', NULL),
('5a13d175-7f24-4a1b-8026-b9def3bc0d04', 'IDLE', 'NEUTRAL', 30, '2026-03-31 07:24:06.667', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:24:06.670', '2026-03-31 07:24:06.670', NULL),
('5a524c67-b210-4c5f-aed3-4e6ba65d7ee8', 'IDLE', 'NEUTRAL', 30, '2026-03-30 13:21:32.295', 'BREAK', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 13:21:32.302', '2026-03-30 13:21:32.302', NULL),
('5c5c6cb5-4c66-4e7d-8476-3f230a2e8fe7', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:44.848', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.847', '2026-03-31 06:52:44.847', NULL),
('5e7c314e-567a-4285-92ff-fd9c6baa811e', 'IDLE', 'NEUTRAL', 30, '2026-03-31 05:55:15.915', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:55:15.911', '2026-03-31 05:55:15.911', NULL),
('5ef3d4d4-3c89-4863-beb1-1e052369dbd6', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:00:26.004', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:00:26.006', '2026-03-31 13:00:26.006', NULL),
('5fc816f4-0eb6-4177-8e25-2693b88e038d', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:00:10.282', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:00:10.286', '2026-03-31 06:00:10.286', NULL),
('5fc940be-307e-430a-8b8b-06535f7ea33b', 'BREAK', 'NEUTRAL', 49, '2026-03-30 11:29:53.602', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:29:53.605', '2026-03-30 11:30:43.097', NULL),
('60f6fc18-b5be-45bc-8b40-1ff5fa7536a1', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:51:25.487', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:25.486', '2026-03-31 06:51:25.486', NULL),
('63103c30-6883-4687-bde6-b34fe719091b', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:42.716', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:42.714', '2026-03-31 06:52:42.714', NULL),
('65e476a3-d80c-4e55-94d2-ec410bff88d8', 'ACTIVE', 'NEUTRAL', 20, '2026-04-01 07:37:20.591', 'Web Dashboard', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:37:20.595', '2026-04-01 07:37:20.595', NULL),
('68c00b66-9e7b-45b0-9f25-1c71b4db8ed1', 'ACTIVE', 'PRODUCTIVE', 1200, '2026-04-01 05:30:00.000', 'Development', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:47:34.194', '2026-04-01 06:47:34.194', NULL),
('693ffab3-5382-43ec-b2f9-0d0a4c199547', 'BREAK', 'NEUTRAL', 1, '2026-03-30 11:27:50.675', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:27:50.676', '2026-03-30 11:27:51.726', NULL),
('6a048455-096a-4079-997c-d247d5be8b6f', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:24:24.772', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:24:24.772', '2026-03-31 06:24:24.772', NULL),
('6aba06b1-f80a-4112-83be-79338e4313fd', 'BREAK', 'NEUTRAL', 0, '2026-03-30 12:07:49.215', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 12:07:49.217', '2026-03-30 12:07:50.011', NULL),
('6cb6a74c-0d3b-4780-9509-4689f78e2880', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:03:05.016', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:03:05.018', '2026-03-31 13:03:05.018', NULL),
('6f0efe6c-a633-4343-b5e0-c88259de73ac', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:45.060', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:45.059', '2026-03-31 06:52:45.059', NULL),
('70ac791c-4760-47b1-8591-4c8280598810', 'BREAK', 'NEUTRAL', 0, '2026-03-30 11:54:57.382', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:54:57.384', '2026-03-30 11:54:57.384', NULL),
('7345b9da-887b-403c-8d99-fb6c26103ce1', 'BREAK', 'NEUTRAL', 0, '2026-03-30 12:24:56.203', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 12:24:56.205', '2026-03-30 12:24:57.086', NULL),
('737e39a6-9371-4018-b7ce-a1d0ff198dca', 'IDLE', 'NEUTRAL', 30, '2026-04-01 08:29:55.939', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:29:55.943', '2026-04-01 08:29:55.943', NULL),
('73bf05da-182a-4b57-aced-bd70b2ae1888', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:45.020', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:45.020', '2026-03-31 06:52:45.020', NULL),
('759b682e-6ce0-4a8b-b137-ccb9da379866', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:44.334', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.332', '2026-03-31 06:52:44.332', NULL),
('779f9dc0-46dc-4abc-b014-5a5d2522b42c', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:18:10.014', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:18:10.021', '2026-03-31 13:18:10.021', NULL),
('7827f67e-ad79-4d7a-b1a5-ddcf4a6e7e2e', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:43.906', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:43.906', '2026-03-31 06:52:43.906', NULL),
('78a3a33e-3568-448a-bd60-d297901908fa', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:44.520', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.518', '2026-03-31 06:52:44.518', NULL),
('7a8b193a-c844-431e-97b4-978fed11c926', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:22:05.014', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:22:05.016', '2026-03-31 13:22:05.016', NULL),
('7c6bd2e4-c31a-4f46-8a4c-a15a8ccd9a82', 'BREAK', 'NEUTRAL', 14, '2026-04-01 06:53:53.173', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:53:53.177', '2026-04-01 06:54:08.002', NULL),
('7cb84637-ba5e-4a34-8a10-dfa4792dbfd9', 'BREAK', 'NEUTRAL', 12, '2026-03-31 07:24:06.702', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:24:06.703', '2026-03-31 07:24:18.929', NULL),
('803d0a09-63f2-4e29-a6f3-0c3bae181466', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:17:10.173', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:17:10.178', '2026-03-31 06:17:10.178', NULL),
('806100be-f876-4ed5-841d-1dc066c9046b', 'BREAK', 'NEUTRAL', 0, '2026-04-01 07:02:15.829', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:02:15.831', '2026-04-01 07:02:15.831', NULL),
('80a3a336-0ace-4d1f-8f5f-be7607eafc72', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:44.483', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.483', '2026-03-31 06:52:44.483', NULL),
('82bcc587-dfae-4e0c-a868-76c3017f606b', 'BREAK', 'NEUTRAL', 0, '2026-03-30 13:21:32.378', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 13:21:32.380', '2026-03-30 13:21:32.380', NULL),
('82cc0755-3ed5-4702-bf84-12dc0280484c', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:58:06.408', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:58:06.408', '2026-03-31 06:58:06.408', NULL),
('83f81699-a182-4cb5-8995-27064ef5bbbb', 'BREAK', 'NEUTRAL', 3, '2026-03-30 11:15:07.475', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:15:07.477', '2026-03-30 11:15:10.864', NULL),
('87f46278-212d-4997-b4ed-2aa0fc793007', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:43.960', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:43.959', '2026-03-31 06:52:43.959', NULL),
('888b09ab-628e-465d-ac9d-ebc5006bcbaf', 'IDLE', 'NEUTRAL', 30, '2026-04-01 07:46:26.526', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:46:26.530', '2026-04-01 07:46:26.530', NULL),
('8a207060-01fd-4524-a54b-9c61db55b0cb', 'BREAK', 'NEUTRAL', 134, '2026-03-30 11:34:47.713', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:34:47.714', '2026-03-30 11:37:02.488', NULL),
('8c89717a-dcfd-40f8-8739-83e6dc46f3e2', 'IDLE', 'NEUTRAL', 30, '2026-04-01 06:54:26.773', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:54:26.853', '2026-04-01 06:54:26.853', NULL),
('8ca22001-2d72-48cd-bbed-ef982da5fd32', 'BREAK', 'NEUTRAL', 0, '2026-03-30 11:28:13.729', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:28:13.730', '2026-03-30 11:28:14.280', NULL),
('8e5892c5-696f-403c-ade1-af874025c6b3', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:58:06.342', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:58:06.345', '2026-03-31 06:58:06.345', NULL),
('922a26cb-7e7f-423c-b9e1-ebc5aec39e5b', 'IDLE', 'NEUTRAL', 30, '2026-03-31 05:59:04.610', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:59:04.616', '2026-03-31 05:59:04.616', NULL),
('925931bb-23a0-4ce9-9fc8-8737fcba3217', 'IDLE', 'NEUTRAL', 30, '2026-04-01 07:32:52.365', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:32:52.371', '2026-04-01 07:32:52.371', NULL),
('933b3e44-7f58-4890-8550-d1b4e1442b3c', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:41.668', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:41.668', '2026-03-31 06:52:41.668', NULL),
('94585684-ebe9-4fc6-b701-3323ae0dd0ad', 'IDLE', 'NEUTRAL', 30, '2026-03-31 07:14:18.284', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:14:18.287', '2026-03-31 07:14:18.287', NULL),
('9680c36f-2d15-4999-b910-ee75ddb15d13', 'BREAK', 'NEUTRAL', 304, '2026-03-31 06:53:00.251', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:53:00.253', '2026-03-31 06:58:04.646', NULL),
('977be6cd-e063-4aa2-bbfb-c27e23c0f8e4', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:44.667', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.666', '2026-03-31 06:52:44.666', NULL),
('98c7c8c8-2c77-4aa6-8e45-182cc7e92aea', 'IDLE', 'NEUTRAL', 30, '2026-03-31 05:51:16.839', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:51:16.841', '2026-03-31 05:51:16.841', NULL),
('98f2b327-d35a-4477-97f5-58b5cfab1999', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:44.889', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.886', '2026-03-31 06:52:44.886', NULL),
('9a2d0259-70ae-4def-8cee-b9b0c1775948', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:20:07.044', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:20:07.048', '2026-03-31 13:20:07.048', NULL),
('9dfbad1b-9efb-45e3-885f-ffcfb73d6399', 'IDLE', 'UNPRODUCTIVE', 600, '2026-04-01 04:30:00.000', 'Development', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:47:34.148', '2026-04-01 06:47:34.148', NULL),
('a4a8fec2-0c68-49a4-a6a3-1bf74bb9a9df', 'BREAK', 'NEUTRAL', 48, '2026-03-31 05:49:42.756', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:49:42.759', '2026-03-31 05:50:31.017', NULL),
('a510613e-d589-4b00-b571-0d28fda1bc5b', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:44.150', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.148', '2026-03-31 06:52:44.148', NULL),
('a60f28c5-20f2-4f77-a4a3-98602c664277', 'IDLE', 'NEUTRAL', 30, '2026-03-31 13:26:07.691', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:26:07.695', '2026-03-31 13:26:07.695', NULL),
('a736fa65-a4c4-4271-b879-0e0cc012a95c', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:45.198', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:45.198', '2026-03-31 06:52:45.198', NULL),
('a9600139-d6b7-40ef-b4be-120ecf678445', 'BREAK', 'NEUTRAL', 0, '2026-04-01 06:18:37.136', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:18:37.144', '2026-04-01 06:18:37.144', NULL),
('a98414ab-4669-4099-b655-071cf588acb6', 'IDLE', 'NEUTRAL', 30, '2026-03-31 05:49:42.677', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:49:42.685', '2026-03-31 05:49:42.685', NULL),
('aadc847f-47a8-4689-a173-5a26ac13206c', 'BREAK', 'NEUTRAL', 0, '2026-03-30 11:15:47.924', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:15:47.925', '2026-03-30 11:15:47.925', NULL),
('abd05199-7c37-4031-b5d4-1cb65950d34c', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:51:22.546', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:22.545', '2026-03-31 06:51:22.545', NULL),
('acf2ee04-b957-4001-8e1d-2f9d41f49a81', 'ACTIVE', 'PRODUCTIVE', 2400, '2026-04-01 06:30:00.000', 'Development', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:47:34.212', '2026-04-01 06:47:34.212', NULL),
('aff7864c-16d7-4670-8240-de4c06f54c5a', 'IDLE', 'NEUTRAL', 30, '2026-04-01 07:02:15.737', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:02:15.741', '2026-04-01 07:02:15.741', NULL),
('b06ce010-06b3-425a-9487-a8123bd1dc24', 'BREAK', 'NEUTRAL', 4, '2026-03-30 11:23:01.998', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:23:02.000', '2026-03-30 11:23:06.790', NULL),
('b0923f68-b053-4672-ae17-a9b60e74bdc5', 'BREAK', 'NEUTRAL', 660, '2026-03-31 06:00:10.359', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:00:10.361', '2026-03-31 06:11:11.178', NULL),
('b4cf4d33-a22d-41b6-8ae4-eb45ebef65aa', 'BREAK', 'NEUTRAL', 61, '2026-03-30 11:31:14.221', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:31:14.223', '2026-03-30 11:32:16.036', NULL),
('b6554b5b-9a8f-4d49-9f8d-0ac08356054a', 'BREAK', 'NEUTRAL', 146, '2026-03-31 07:14:18.352', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:14:18.352', '2026-03-31 07:16:44.423', NULL),
('bb45179b-6c2a-4e8a-b259-9461706f2425', 'IDLE', 'NEUTRAL', 30, '2026-04-01 09:02:54.774', 'BREAK', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 09:02:54.780', '2026-04-01 09:02:54.780', NULL),
('c1885f13-2b0e-4613-b4c3-cbfc69e9ef70', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:44.111', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.111', '2026-03-31 06:52:44.111', NULL),
('c1d20d96-8e89-49b8-aae7-8bde9526a0d2', 'IDLE', 'NEUTRAL', 30, '2026-03-31 05:59:39.475', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:59:39.472', '2026-03-31 05:59:39.472', NULL),
('c29f829b-ec66-4448-a5b4-500732564412', 'IDLE', 'NEUTRAL', 30, '2026-04-01 08:48:39.618', 'BREAK', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:48:39.622', '2026-04-01 08:48:39.622', NULL),
('c2bff61d-1cb5-45c0-a235-fccbad31a612', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:58:13.919', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:58:13.922', '2026-03-31 06:58:13.922', NULL),
('c6f88f5d-48ab-4e4f-b74a-6c07cef976c9', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:25:21.003', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:25:21.004', '2026-03-31 13:25:21.004', NULL),
('cc0fe98a-d553-4448-98c6-20d3666da1e8', 'BREAK', 'NEUTRAL', 23, '2026-04-01 08:30:27.697', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:30:27.699', '2026-04-01 08:30:51.488', NULL),
('cda252be-4611-497d-a946-43a4edb4e0bd', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:11:34.244', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:11:34.245', '2026-03-31 06:11:34.245', NULL),
('cef2f844-db4a-4cb5-94d0-e4d0c2330c24', 'ACTIVE', 'PRODUCTIVE', 1800, '2026-04-01 03:30:00.000', 'Development', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:47:34.089', '2026-04-01 06:47:34.089', NULL),
('cf3a7a2b-9ce8-4651-96b6-90e3168f3a99', 'BREAK', 'NEUTRAL', 120, '2026-03-30 11:37:03.491', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:37:03.492', '2026-03-30 11:39:03.938', NULL),
('cf5da15b-e953-49f2-bfe8-50ec6c57b01b', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:17:09.996', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:17:09.998', '2026-03-31 13:17:09.998', NULL),
('d409e964-48de-42bf-9f6e-eeb927ae143f', 'BREAK', 'NEUTRAL', 30, '2026-04-01 08:29:56.018', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:29:56.020', '2026-04-01 08:30:26.447', NULL),
('d68dbca4-d9e5-461b-931e-139c9fc19964', 'ACTIVE', 'NEUTRAL', 60, '2026-03-31 13:23:21.000', 'Web Dashboard (Heartbeat)', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:23:21.001', '2026-03-31 13:23:21.001', NULL),
('d6d52597-74b2-4efc-b7e0-bad0d3b8341c', 'IDLE', 'NEUTRAL', 30, '2026-03-31 12:04:26.752', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:04:26.760', '2026-03-31 12:04:26.760', NULL),
('da5f37d1-be9f-4333-9549-b8a2e8a24550', 'BREAK', 'NEUTRAL', 85, '2026-03-31 06:28:33.927', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:28:33.927', '2026-03-31 06:29:59.689', NULL),
('e3930827-c1f5-4620-8a93-be15c4838141', 'IDLE', 'NEUTRAL', 30, '2026-04-01 08:30:27.606', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:30:27.610', '2026-04-01 08:30:27.610', NULL),
('e4957440-529c-449d-b7dc-f00b06884c18', 'BREAK', 'NEUTRAL', 26, '2026-03-31 06:17:10.251', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:17:10.250', '2026-03-31 06:17:36.464', NULL),
('e53ec874-34b0-476c-9c77-c397a6f18072', 'IDLE', 'NEUTRAL', 30, '2026-03-31 07:22:18.998', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:22:19.002', '2026-03-31 07:22:19.002', NULL),
('e64e9289-5ff3-4dca-aa77-110ab2dbc28e', 'BREAK', 'NEUTRAL', 1, '2026-03-31 05:55:15.982', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:55:15.976', '2026-03-31 05:55:17.581', NULL),
('e6f01200-875d-4416-9b0f-9cd7b79e3091', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:41.717', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:41.715', '2026-03-31 06:52:41.715', NULL),
('e9753030-bd2d-4e90-9c9d-32584524d61f', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:18:02.350', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:18:02.359', '2026-03-31 06:18:02.359', NULL),
('e9e63a02-6c65-4a6e-89d5-b70ca3a1475c', 'BREAK', 'NEUTRAL', 0, '2026-03-30 11:13:10.406', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:13:10.407', '2026-03-30 11:13:10.407', NULL),
('eec7bfbb-59de-4c01-afcc-6ea2f26577d2', 'BREAK', 'NEUTRAL', 12, '2026-03-31 07:22:19.041', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:22:19.042', '2026-03-31 07:22:31.467', NULL),
('f0e5d0fb-76ed-489d-94d2-b23e22f926f3', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:24:20.423', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:24:20.426', '2026-03-31 06:24:20.426', NULL),
('f18eb603-35ec-47eb-bb97-d281e841bb85', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:51:23.661', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:51:23.663', '2026-03-31 06:51:23.663', NULL),
('f39c7202-57ae-460e-a995-094ed14f0805', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:24:20.471', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:24:20.472', '2026-03-31 06:24:20.472', NULL),
('f5420a7e-f23a-4f87-b64d-7433e8d33812', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:44.740', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.738', '2026-03-31 06:52:44.738', NULL),
('f64e9b97-39bf-47be-b916-62400e7bea73', 'BREAK', 'NEUTRAL', 0, '2026-03-31 06:52:45.238', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:45.236', '2026-03-31 06:52:45.236', NULL),
('f706ccc5-5e4d-43d0-9809-8bd93400ebf2', 'BREAK', 'NEUTRAL', 15, '2026-04-01 06:13:48.774', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:13:48.785', '2026-04-01 06:14:04.287', NULL),
('f93ab9bc-644d-461e-a12d-99e18b0ce5e2', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:52:44.297', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:52:44.297', '2026-03-31 06:52:44.297', NULL),
('f9c3008d-e729-4dcc-abb5-1d5cf408312c', 'BREAK', 'NEUTRAL', 1, '2026-03-30 11:14:07.694', 'Break', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:14:07.695', '2026-03-30 11:14:09.559', NULL),
('fa548b30-f446-45c9-bcd8-94e7360933de', 'IDLE', 'NEUTRAL', 30, '2026-03-31 06:58:16.706', 'BREAK', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:58:16.709', '2026-03-31 06:58:16.709', NULL),
('febaf86c-b3c2-46d4-93ee-f691a8455b01', 'BREAK', 'NEUTRAL', 33, '2026-03-31 05:59:04.684', 'Break', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:59:04.685', '2026-03-31 05:59:37.949', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `advanced_tracking_settings`
--

CREATE TABLE `advanced_tracking_settings` (
  `id` varchar(191) NOT NULL,
  `shiftThreshold` int(11) NOT NULL DEFAULT 4,
  `strictTime` tinyint(1) NOT NULL DEFAULT 0,
  `inactivityPopups` tinyint(1) NOT NULL DEFAULT 1,
  `identificationMode` varchar(191) NOT NULL DEFAULT 'hwid',
  `showEngagement` tinyint(1) NOT NULL DEFAULT 0,
  `useActiveDirectory` tinyint(1) NOT NULL DEFAULT 1,
  `adEmail` tinyint(1) NOT NULL DEFAULT 1,
  `adTeam` tinyint(1) NOT NULL DEFAULT 1,
  `adTrackingSettings` tinyint(1) NOT NULL DEFAULT 0,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `agents`
--

CREATE TABLE `agents` (
  `id` varchar(191) NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `deviceId` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'inactive',
  `systemInfo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`systemInfo`)),
  `lastSeen` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agents`
--

INSERT INTO `agents` (`id`, `employeeId`, `deviceId`, `status`, `systemInfo`, `lastSeen`, `createdAt`, `updatedAt`) VALUES
('fe8486d4-377a-497a-ad65-fdd9826eb89b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'SIMULATOR-e8kkpgrnk', 'active', '{\"os\":\"Windows 11\",\"browser\":\"Simulation\"}', '2026-03-28 13:27:02.812', '2026-03-28 13:09:55.163', '2026-03-28 13:27:02.813');

-- --------------------------------------------------------

--
-- Table structure for table `alert_rules`
--

CREATE TABLE `alert_rules` (
  `id` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `trigger` varchar(191) NOT NULL,
  `scope` varchar(191) NOT NULL DEFAULT 'All Employees',
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `alert_settings`
--

CREATE TABLE `alert_settings` (
  `id` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `earliestClockIn` int(11) NOT NULL DEFAULT 15,
  `latestClockOut` int(11) NOT NULL DEFAULT 30,
  `tolerance` int(11) NOT NULL DEFAULT 10,
  `absentInApp` tinyint(1) NOT NULL DEFAULT 1,
  `absentEmail` tinyint(1) NOT NULL DEFAULT 0,
  `headcountEnabled` tinyint(1) NOT NULL DEFAULT 1,
  `headcountLateThreshold` int(11) NOT NULL DEFAULT 15,
  `headcountSendAfter` varchar(191) NOT NULL DEFAULT 'scheduled_time',
  `headcountInApp` tinyint(1) NOT NULL DEFAULT 1,
  `headcountEmail` tinyint(1) NOT NULL DEFAULT 0,
  `productivityLabeling` varchar(191) NOT NULL DEFAULT 'daily',
  `manualTimeEntries` varchar(191) NOT NULL DEFAULT 'daily',
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `app_usage_logs`
--

CREATE TABLE `app_usage_logs` (
  `id` varchar(191) NOT NULL,
  `appName` varchar(191) NOT NULL,
  `domain` varchar(191) NOT NULL DEFAULT '',
  `category` varchar(191) NOT NULL DEFAULT 'Uncategorized',
  `productivity` enum('PRODUCTIVE','NEUTRAL','UNPRODUCTIVE') NOT NULL DEFAULT 'NEUTRAL',
  `duration` int(11) NOT NULL DEFAULT 0,
  `timestamp` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` varchar(191) NOT NULL,
  `date` date NOT NULL,
  `clockIn` datetime(3) NOT NULL,
  `clockOut` datetime(3) DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'PRESENT',
  `late` tinyint(1) NOT NULL DEFAULT 0,
  `duration` int(11) NOT NULL DEFAULT 0,
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `date`, `clockIn`, `clockOut`, `status`, `late`, `duration`, `employeeId`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('00ef877d-2dd1-40ce-8c8e-49d621ad9d6c', '2026-03-31', '2026-03-31 11:35:28.519', '2026-03-31 12:52:57.901', 'PRESENT', 0, 4649, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:35:28.548', '2026-03-31 12:52:57.904'),
('0df822e4-b972-4f5d-aec4-25a03dfd71ce', '2026-03-31', '2026-03-31 07:24:02.677', '2026-03-31 07:31:29.485', 'PRESENT', 0, 446, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:24:02.686', '2026-03-31 07:31:29.488'),
('253436d4-73dd-4f2b-89bb-d95c14b51f90', '2026-03-30', '2026-03-30 12:21:04.607', '2026-03-30 13:22:05.306', 'PRESENT', 0, 3660, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 12:21:04.618', '2026-03-30 13:22:05.311'),
('2b996b79-4c8b-45a9-bc8b-121732e1493e', '2026-03-29', '2026-03-30 10:42:43.990', '2026-03-30 10:45:28.657', 'PRESENT', 0, 164, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 10:42:44.028', '2026-03-30 10:45:28.673'),
('2dba28e5-d1aa-4a72-b122-caec89d70c4a', '2026-03-29', '2026-03-30 11:51:32.674', '2026-03-30 11:57:00.590', 'PRESENT', 0, 327, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:51:32.686', '2026-03-30 11:57:00.606'),
('2fb57b1d-a6fa-41f4-9696-528a28ca394d', '2026-04-01', '2026-04-01 10:48:06.812', '2026-04-01 10:48:10.133', 'PRESENT', 0, 3, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 10:48:06.835', '2026-04-01 10:48:10.137'),
('322e0711-ed06-4109-8889-ab4a29569980', '2026-03-29', '2026-03-30 11:09:16.604', '2026-03-30 11:11:18.248', 'PRESENT', 0, 121, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:09:16.619', '2026-03-30 11:11:18.255'),
('3d43ed15-04ea-4eb7-bec7-d086f529ef33', '2026-03-31', '2026-03-31 12:59:14.027', '2026-03-31 13:24:20.366', 'PRESENT', 0, 1506, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:59:14.035', '2026-03-31 13:24:20.370'),
('4c4f0d49-f1ba-423f-8fe2-79d14967c665', '2026-03-31', '2026-03-31 13:26:23.827', '2026-03-31 13:26:35.077', 'PRESENT', 0, 11, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:26:23.837', '2026-03-31 13:26:35.080'),
('5f67cfdb-c76b-43ee-bd9c-05c6aa97bbff', '2026-04-01', '2026-04-01 08:29:39.002', '2026-04-01 08:47:58.322', 'PRESENT', 0, 1099, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:29:39.006', '2026-04-01 08:47:58.327'),
('62ded223-1119-4a3a-bfb0-a376e5ccf347', '2026-04-01', '2026-04-01 07:46:39.395', '2026-04-01 07:48:57.581', 'PRESENT', 0, 138, 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 07:46:39.420', '2026-04-01 07:48:57.586'),
('75e49552-2253-47fd-8b6d-ac58d7c9f595', '2026-04-01', '2026-04-01 08:29:33.851', '2026-04-01 08:29:36.733', 'PRESENT', 0, 2, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:29:33.857', '2026-04-01 08:29:36.735'),
('77332ac6-0302-458b-b81a-386afa23f7d5', '2026-03-30', '2026-03-30 13:54:26.314', '2026-03-31 05:39:10.561', 'PRESENT', 0, 56684, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 13:54:26.393', '2026-03-31 05:39:10.567'),
('784c670a-9d8e-447c-9303-7903050b4fe4', '2026-03-29', '2026-03-30 11:46:49.404', '2026-03-30 11:51:15.465', 'PRESENT', 0, 266, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:46:49.419', '2026-03-30 11:51:15.475'),
('7a467b83-4c4e-4d37-ba8b-703d9546f76b', '2026-03-29', '2026-03-30 11:13:32.383', '2026-03-30 11:15:48.988', 'PRESENT', 0, 136, 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:13:32.387', '2026-03-30 11:15:48.995'),
('7e3e1a1f-76ea-4f0b-9e70-f408b7a70b4c', '2026-03-31', '2026-03-31 05:49:12.495', '2026-03-31 07:23:38.279', 'PRESENT', 0, 5665, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:49:12.504', '2026-03-31 07:23:38.282'),
('84a21558-169c-416e-8803-9045916b31ee', '2026-04-01', '2026-04-01 05:40:59.302', '2026-04-01 05:41:25.495', 'PRESENT', 0, 26, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 05:40:59.314', '2026-04-01 05:41:25.548'),
('8823dcb9-8bc3-4727-b059-2ba55d1a6885', '2026-04-01', '2026-04-01 07:29:48.533', '2026-04-01 07:37:11.286', 'PRESENT', 0, 442, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:29:48.550', '2026-04-01 07:37:11.294'),
('90ee4492-6f55-47f6-b8d1-379f1fcd995b', '2026-03-29', '2026-03-30 11:56:56.130', '2026-03-30 12:00:59.851', 'PRESENT', 0, 243, 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:56:56.502', '2026-03-30 12:00:59.855'),
('9732e82f-5d13-4f62-ae62-1385a7eb3d06', '2026-03-29', '2026-03-30 10:45:38.317', '2026-03-30 10:51:55.242', 'PRESENT', 0, 376, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 10:45:38.337', '2026-03-30 10:51:55.246'),
('99a8aaff-91b5-4c94-b90c-434648fd696c', '2026-04-01', '2026-04-01 06:23:09.099', '2026-04-01 06:23:21.686', 'PRESENT', 0, 12, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:23:09.109', '2026-04-01 06:23:21.695'),
('9d259f4d-6b78-44fa-9dfd-80a9a839af81', '2026-03-30', '2026-03-30 13:22:11.429', '2026-03-30 13:33:03.537', 'PRESENT', 0, 652, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 13:22:11.439', '2026-03-30 13:33:03.543'),
('abea36dc-da47-42fa-819a-76b11d9703dc', '2026-04-01', '2026-04-01 06:49:25.601', '2026-04-01 07:02:17.641', 'PRESENT', 0, 772, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:49:25.614', '2026-04-01 07:02:17.645'),
('b7377555-628b-4376-be38-a1d11c477e0d', '2026-04-01', '2026-04-01 08:48:53.511', '2026-04-01 08:50:47.321', 'PRESENT', 0, 113, 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:48:53.515', '2026-04-01 08:50:47.328'),
('c1d0e693-c53f-4b5a-9d5d-96fce2c87ab3', '2026-04-01', '2026-04-01 06:08:20.747', '2026-04-01 06:11:25.480', 'PRESENT', 0, 184, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:08:20.765', '2026-04-01 06:11:25.494'),
('c90969a5-cbe0-4901-b0fe-584c20627523', '2026-04-01', '2026-04-01 09:01:35.439', '2026-04-01 09:02:55.585', 'PRESENT', 0, 80, 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 09:01:35.444', '2026-04-01 09:02:55.589'),
('e4a8996e-7b25-47ed-8bdd-5d1e26a6b04b', '2026-04-01', '2026-04-01 08:32:11.006', '2026-04-01 08:47:41.277', 'PRESENT', 0, 930, 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:32:11.019', '2026-04-01 08:47:41.282'),
('e9309e76-187c-49ce-8a1e-14b242866895', '2026-04-01', '2026-04-01 09:16:15.963', '2026-04-01 09:17:36.353', 'PRESENT', 0, 80, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:16:15.968', '2026-04-01 09:17:36.361'),
('ead2f8e7-d966-4520-aa88-3ebbad550715', '2026-03-29', '2026-03-30 11:22:38.665', '2026-03-30 11:47:21.185', 'PRESENT', 0, 1482, 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:22:38.675', '2026-03-30 11:47:21.196'),
('f3a9bbc6-f4cb-4616-b013-aa0215a14566', '2026-04-01', '2026-04-01 07:04:04.382', '2026-04-01 07:27:03.217', 'PRESENT', 0, 1378, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:04:04.393', '2026-04-01 07:27:03.222');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `userId` varchar(191) NOT NULL,
  `action` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL,
  `ipAddress` varchar(191) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `organizationId`, `userId`, `action`, `status`, `ipAddress`, `metadata`, `createdAt`) VALUES
('0215ea3f-f636-4d7c-b2ab-d428f2970beb', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 09:49:15.768'),
('045f413f-7acc-48f6-96aa-f540ec739679', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-31 12:27:23.111'),
('04cb4a8e-8db4-4921-9e4b-104d6d51bb05', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-31 12:53:02.487'),
('0703d2a6-ac54-40d1-9c67-d3b29c29a2b0', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 13:16:51.945'),
('082ebc56-20f6-4f0f-9906-6debb43da4f5', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-03-30 10:03:27.489'),
('0a215519-a3e2-4893-bed8-a8caab3c9756', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 08:54:43.799'),
('0c2b940f-ae70-409f-8ae0-cc825d0b3d1b', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 06:51:06.010'),
('0da18fb9-796f-4e9e-8e25-3e1f698297bf', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 06:20:16.479'),
('0e54c863-6ba0-4496-9bb0-2d53bf3e750c', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 12:20:55.716'),
('12b5b104-90dd-428c-aec0-f314534791ae', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 09:58:22.447'),
('132b1dd7-7ccf-41df-9c48-350098cf52d0', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-31 05:49:06.043'),
('155c5658-5c90-414d-aea6-82f4137ac219', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 08:55:01.378'),
('16a24bd1-8417-41fc-8157-7e831bc85284', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 09:25:50.985'),
('2acf9ecf-80b1-46a7-81e9-c8230694cf42', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-03-30 11:13:28.261'),
('2d2722ed-20c3-4409-9094-05caf98c3f7b', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 06:31:20.884'),
('2d49290e-5dcc-4e68-8b0b-44e14d025d42', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 13:25:50.163'),
('2d67d1a0-5d8f-4b4b-a3ba-16b588c0a56b', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 10:02:01.584'),
('2e74bc53-8649-4f88-a6f6-80b5711b0ada', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 10:33:51.426'),
('2fd35c82-2756-4c0b-a425-de900726003b', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-04-01 08:48:27.541'),
('327489c5-91fe-4391-9851-708b0969ebfc', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 07:22:43.044'),
('33eeddb2-cf9f-4955-aa5a-2ac3832dcbe6', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 13:02:15.237'),
('34524053-ea5e-457b-89ab-d7eddfb434e6', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 11:13:20.430'),
('3931e910-e467-4206-ba82-cc1075e61328', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 07:32:08.934'),
('39dc7d9a-58ec-463c-84d2-d3e35bba80ef', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 07:05:42.383'),
('3e0b08f3-7274-4fe7-9ded-1ebe31129ff2', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 06:20:02.419'),
('3fe72390-c71e-47e1-b8bd-4d49388f28c6', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 11:51:28.118'),
('4088fc00-d88b-43d0-ba37-f69a920e0ee4', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 06:40:07.770'),
('45704e0f-c01f-4224-a19c-f8f39c1d45e3', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 13:22:24.851'),
('4600be91-f692-4cfa-bbb3-8a0e65fc927f', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 11:03:37.461'),
('49761b3e-da86-4bae-b6ef-7df5e9ed22fd', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 09:59:00.589'),
('4d722017-3bb5-4607-8cfa-b2f628cb28de', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 11:55:50.850'),
('4df0f3cc-0867-44fb-852a-c7038ca8620b', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-04-01 08:49:23.027'),
('4ec7a897-65a8-40a1-a829-b667330b57e6', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 05:45:24.540'),
('50dbb0b9-a20a-4266-a9a6-82e8c5c96510', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-03-31 12:27:54.422'),
('53963f1f-1b9c-4bbf-87dc-10d1ca63ded0', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 10:13:01.100'),
('54385ac8-d7ba-4016-b1a6-3b4675fceb94', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 07:12:39.752'),
('560bee03-59fc-471c-9c72-6d8ba09e74a6', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 12:45:31.819'),
('58dde0a6-ed04-4be5-a50d-772fc9682100', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-03-30 10:34:01.191'),
('5c085fca-254c-432e-97c6-86387463fa59', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 09:03:04.412'),
('5cd6cb49-07ef-4017-953c-102df84f5ca8', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 08:51:24.332'),
('5f8f5d59-2e18-44de-9b95-50c2a2810a91', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 12:46:20.265'),
('61c5af37-bc0b-48d2-a198-0a5bf53ec73d', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-04-01 08:31:59.762'),
('67b59985-76c8-44e3-8946-a1bdb9c84342', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 09:36:22.605'),
('6a084303-e6b6-485b-b3cd-fcd8c66ad9ca', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 13:54:17.628'),
('741397f3-757a-497f-8bb7-3999982dc9be', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-04-01 09:01:12.620'),
('76a466c4-c1b6-466b-9b8e-f796c13c54be', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 10:14:42.287'),
('796c9aad-b58c-4d63-bce3-286c0844eb80', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 11:09:09.575'),
('8052067d-5154-4bd3-a272-3d696153dfc8', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 07:29:42.001'),
('8110186a-729a-4ce0-8e5b-f44e9f605692', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 06:29:06.077'),
('85f0cd47-43b5-497f-98d2-81ddb2640a25', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 10:25:43.585'),
('8624a8d0-c0c1-42aa-ab1b-0e73a9402ce4', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-31 07:21:11.818'),
('8795ccea-8d8e-44af-b599-8927ae767ed5', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 10:45:33.754'),
('884e40ac-c4f4-4f2d-9e01-06a039d13351', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 08:29:25.528'),
('89f28035-a415-4e55-a7e7-10e6290c9013', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-31 13:26:19.954'),
('8d3ffd42-2528-4d3f-aaca-bee2dec3d373', 'default-org-id', '54b80e78-51cc-4314-852d-4946a4064e89', 'User Login', 'Denied', NULL, '{\"reason\":\"Account de-activated\"}', '2026-03-31 11:30:20.616'),
('9132e310-d043-4243-8a91-a40e4ca665db', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 08:46:17.915'),
('958bc847-ee77-433a-bca5-49e6a544a6d2', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 13:24:11.388'),
('9890584d-dd19-4714-983e-4b8baefd741e', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 11:45:18.156'),
('994481bf-46ec-4e68-9704-eeaf7c4a095d', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 09:47:33.705'),
('9b894100-88a2-46bb-aa16-5f123db726c3', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 11:46:41.769'),
('9d9adb6a-fe03-45b1-bea8-92c29de3a2cf', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-31 05:39:02.463'),
('9dafe648-afbd-4ff5-b21d-bc09f26c1560', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 07:57:47.849'),
('9fb8f348-fe38-444c-91a4-bf6c74dd6c9f', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-31 11:35:21.169'),
('9fbb1b78-a9cd-4d09-a4e3-b5c7d8e0c21d', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 13:22:02.726'),
('a1cbbaba-f186-4d08-8f2a-9b583235d9f1', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 07:24:38.309'),
('a2bc4c3a-e490-450a-a19f-18be0d62acfb', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 10:42:37.874'),
('a86e099d-3f96-4e97-8444-3f039f9822da', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 07:28:35.422'),
('a9e3cd8d-b35f-4ecb-acff-7732c2fdccc9', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 10:06:30.538'),
('add1d2ce-9128-4905-9f98-4eb00ae2f1f1', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-03-30 11:56:51.171'),
('b014bbe8-7704-4f54-8528-ebcd3b2ccba8', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 06:41:01.971'),
('c14c430b-56dd-437f-9541-d598dd951df5', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 10:47:56.292'),
('c242a4c9-6a5f-42e0-82f9-9c0db5fa198a', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 13:25:25.853'),
('c653163a-7e7d-4832-8720-458bf276118b', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-28 13:13:15.784'),
('c6d8cb03-083e-4cf5-9d93-c9dca2a1a85a', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 08:45:24.437'),
('cc0336b2-4c5a-484b-871b-5db1373cfd8a', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 11:55:14.786'),
('cd4ab73c-ef92-4e38-8313-eea3dbced446', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-03-30 09:37:49.844'),
('cf718b4b-dd02-4f1e-8de4-80ea45cfa2ea', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 08:48:05.874'),
('d72f7b44-b8ca-44d0-8dd4-0d3a838cd3a6', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-31 12:28:09.277'),
('e020cabd-5a53-45e0-bc0b-bd80f2b4ba97', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 06:52:50.796'),
('e044bc97-66c9-4a35-9cf9-837f1b0d9873', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 07:29:43.656'),
('e42afeb0-39d9-4264-bf7c-2f4320b0017e', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 08:59:12.420'),
('f725357f-a378-4a49-a08f-b52f29e33aea', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-03-30 13:21:59.731'),
('fc215a2a-a4cf-419a-bda8-d0af267db35b', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 09:17:48.729'),
('fc2d66b3-04b6-4304-be48-9b3ec6ce21d7', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 06:08:09.268'),
('fe4a300e-f979-408b-8250-d2b3fd004065', 'default-org-id', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'User Login', 'Success', NULL, '{}', '2026-04-01 07:46:32.112'),
('ff022762-0af1-4c6b-bf28-b443f4da35d0', 'default-org-id', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'User Login', 'Success', NULL, '{}', '2026-04-01 06:39:29.703');

-- --------------------------------------------------------

--
-- Table structure for table `compliance_settings`
--

CREATE TABLE `compliance_settings` (
  `id` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `gdprEnabled` tinyint(1) NOT NULL DEFAULT 1,
  `activityMonitoring` tinyint(1) NOT NULL DEFAULT 1,
  `locationTracking` tinyint(1) NOT NULL DEFAULT 1,
  `showUrlsInActivityLogs` tinyint(1) NOT NULL DEFAULT 0,
  `blurLevel` int(11) NOT NULL DEFAULT 2,
  `saveOriginalScreenshots` tinyint(1) NOT NULL DEFAULT 0,
  `collectPHI` tinyint(1) DEFAULT NULL,
  `twoFactorEnabled` tinyint(1) NOT NULL DEFAULT 0,
  `encryptionEnabled` tinyint(1) NOT NULL DEFAULT 0,
  `consentPercentage` double NOT NULL DEFAULT 0,
  `retentionPeriod` int(11) NOT NULL DEFAULT 30,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `compliance_settings`
--

INSERT INTO `compliance_settings` (`id`, `organizationId`, `gdprEnabled`, `activityMonitoring`, `locationTracking`, `showUrlsInActivityLogs`, `blurLevel`, `saveOriginalScreenshots`, `collectPHI`, `twoFactorEnabled`, `encryptionEnabled`, `consentPercentage`, `retentionPeriod`, `createdAt`, `updatedAt`) VALUES
('eb190b26-d6b5-4de3-ae7a-c784fbbbf5a4', 'default-org-id', 1, 1, 1, 0, 2, 0, NULL, 0, 0, 0, 30, '2026-03-28 10:37:44.378', '2026-03-28 10:37:44.378');

-- --------------------------------------------------------

--
-- Table structure for table `email_reports`
--

CREATE TABLE `email_reports` (
  `id` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `frequency` varchar(191) NOT NULL,
  `recipients` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`recipients`)),
  `sendToSelf` tinyint(1) NOT NULL DEFAULT 1,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`content`)),
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` varchar(191) NOT NULL,
  `fullName` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `role` enum('ADMIN','MANAGER','EMPLOYEE') NOT NULL DEFAULT 'EMPLOYEE',
  `location` varchar(191) DEFAULT 'Remote',
  `computerType` enum('COMPANY','PERSONAL') NOT NULL DEFAULT 'COMPANY',
  `status` enum('INVITED','ACTIVE','OFFLINE','IDLE','BREAK','DEACTIVATED','MERGED') NOT NULL DEFAULT 'ACTIVE',
  `hourlyRate` double NOT NULL DEFAULT 0,
  `avatar` text DEFAULT NULL,
  `teamId` varchar(191) DEFAULT NULL,
  `organizationId` varchar(191) NOT NULL,
  `trackingSettingId` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `fullName`, `email`, `role`, `location`, `computerType`, `status`, `hourlyRate`, `avatar`, `teamId`, `organizationId`, `trackingSettingId`, `createdAt`, `updatedAt`) VALUES
('54b80e78-51cc-4314-852d-4946a4064e89', 'john leo', 'johnleo@gmail.com', 'EMPLOYEE', 'Office', 'PERSONAL', 'DEACTIVATED', 50, NULL, 'd0341ec7-6ba5-4e86-afe4-99fbb0afcfd5', 'default-org-id', NULL, '2026-03-28 10:45:11.657', '2026-03-31 11:29:44.555'),
('ae20582b-f292-4749-a696-eed5de01d1b6', 'abc', 'abc@gmail.com', 'EMPLOYEE', 'Remote', 'PERSONAL', 'OFFLINE', 0, NULL, 'd0341ec7-6ba5-4e86-afe4-99fbb0afcfd5', 'default-org-id', NULL, '2026-03-28 11:08:03.500', '2026-04-01 09:03:00.069'),
('eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'Alex Employee', 'employee@example.com', 'EMPLOYEE', 'Remote', 'COMPANY', 'OFFLINE', 100, NULL, 'default-team-id', 'default-org-id', NULL, '2026-03-28 10:02:48.813', '2026-04-01 10:48:13.087');

-- --------------------------------------------------------

--
-- Table structure for table `goals`
--

CREATE TABLE `goals` (
  `id` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `sub` varchar(191) NOT NULL,
  `targetDate` varchar(191) NOT NULL,
  `progress` int(11) NOT NULL DEFAULT 0,
  `status` varchar(191) NOT NULL DEFAULT 'ACTIVE',
  `color` varchar(191) DEFAULT 'text-indigo-600 bg-indigo-50',
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `goals`
--

INSERT INTO `goals` (`id`, `title`, `sub`, `targetDate`, `progress`, `status`, `color`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('132d1976-79c3-4c30-acff-d4f381a18f48', 'revenue', 'finacial growth', 'end of 4', 0, 'ACTIVE', 'text-indigo-600 bg-indigo-50', 'default-org-id', '2026-03-28 10:26:03.843', '2026-03-28 10:26:03.843');

-- --------------------------------------------------------

--
-- Table structure for table `goal_activities`
--

CREATE TABLE `goal_activities` (
  `id` varchar(191) NOT NULL,
  `goalId` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `activityDate` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `goal_stakeholders`
--

CREATE TABLE `goal_stakeholders` (
  `id` varchar(191) NOT NULL,
  `goalId` varchar(191) NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `goal_stakeholders`
--

INSERT INTO `goal_stakeholders` (`id`, `goalId`, `employeeId`, `createdAt`) VALUES
('a1029f29-4c67-4778-8a83-f094522a2892', '132d1976-79c3-4c30-acff-d4f381a18f48', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', '2026-03-28 10:26:03.843');

-- --------------------------------------------------------

--
-- Table structure for table `integrations`
--

CREATE TABLE `integrations` (
  `id` varchar(191) NOT NULL,
  `integrationId` varchar(191) NOT NULL,
  `connected` tinyint(1) NOT NULL DEFAULT 0,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`config`)),
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invitation_tokens`
--

CREATE TABLE `invitation_tokens` (
  `id` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `role` varchar(191) NOT NULL,
  `expiresAt` datetime(3) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invitation_tokens`
--

INSERT INTO `invitation_tokens` (`id`, `email`, `token`, `organizationId`, `role`, `expiresAt`, `createdAt`) VALUES
('6f169f71-f5d3-4adc-a8dd-eb08e4fa2dce', 'johnleo@gmail.com', '0b25b7b536fe819125db22e40155159653480d2927b8fc8a68d47c92bf45d3ae', 'default-org-id', 'EMPLOYEE', '2026-03-29 10:45:11.707', '2026-03-28 10:45:11.713'),
('8dd4881c-a14d-4804-a84b-4e59718bbcf0', 'abc@gmail.com', '4b967c611e4a195764b8b34462ab2ce2619262538788e51c7aeeb02bbf92f091', 'default-org-id', 'EMPLOYEE', '2026-03-29 11:08:03.509', '2026-03-28 11:08:03.512'),
('9a37b274-a6d3-4922-9072-68f8e1756df9', 'john@gmail.com', '41463127da24dfa669fa16722751d5064ea9bc0ec09dbe0c7b9a9c706ece0062', 'default-org-id', 'EMPLOYEE', '2026-03-29 10:44:57.126', '2026-03-28 10:44:57.142');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` varchar(191) NOT NULL,
  `invoiceNumber` varchar(191) NOT NULL,
  `clientName` varchar(191) NOT NULL,
  `clientEmail` varchar(191) DEFAULT NULL,
  `amount` double NOT NULL,
  `currency` varchar(191) NOT NULL DEFAULT 'USD',
  `issueDate` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `dueDate` datetime(3) NOT NULL,
  `status` enum('DRAFT','SENT','PENDING','PAID','OVERDUE','CANCELLED') NOT NULL DEFAULT 'DRAFT',
  `notes` text DEFAULT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `invoiceNumber`, `clientName`, `clientEmail`, `amount`, `currency`, `issueDate`, `dueDate`, `status`, `notes`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('58bdae95-7bb2-4a2f-a43d-cd26dca3b628', 'INV-001', 'client', 'client@gmail.com', 100, 'USD', '2026-03-28 10:30:57.389', '2026-04-27 00:00:00.000', 'DRAFT', 'employee monitoring project fees charge', 'default-org-id', '2026-03-28 10:30:57.389', '2026-03-28 10:30:57.389');

-- --------------------------------------------------------

--
-- Table structure for table `live_activities`
--

CREATE TABLE `live_activities` (
  `id` varchar(191) NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `activeApp` varchar(191) NOT NULL,
  `activeWindow` varchar(191) NOT NULL,
  `keystrokes` int(11) NOT NULL,
  `mouseClicks` int(11) NOT NULL,
  `idleTime` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `live_activities`
--

INSERT INTO `live_activities` (`id`, `employeeId`, `organizationId`, `activeApp`, `activeWindow`, `keystrokes`, `mouseClicks`, `idleTime`, `createdAt`) VALUES
('07518bfc-3d07-47f3-8a8f-c351c7731703', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 07:31:27.064'),
('09c6894b-fcb9-47ff-aec2-b621cd65245d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:44.290'),
('0c5e3512-a1fc-4ade-be04-48052841ea5c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:43.896'),
('0cbafb5f-4ab3-461d-8b56-9365b0dd7638', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 07:24:06.660'),
('0e2790c5-1f38-4e97-a43d-5238bf0d721f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 12:04:26.748'),
('12be4f00-3e0e-4c57-8e1b-d8539320d299', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 07:02:15.726'),
('1c781334-e432-46bf-b2fa-275fd8503e9d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:42.664'),
('1cb51721-780e-4d0f-82a6-3e10976de9db', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:18:02.351'),
('1e4481af-435f-410a-9e96-e5245463f604', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:28:03.266'),
('1efa68e0-863d-4b49-a806-09f1cb60700e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:13:48.816'),
('1fcf9341-010b-4339-8a9b-b37cf60df95b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:54:28.050'),
('216a8088-bd12-437b-97a7-c99192b64311', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:58:13.910'),
('23b74151-0f9f-4bf9-a9e8-1847d2544048', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 13:26:07.682'),
('27ba6604-db01-4e6e-b660-a62d4e15e382', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 07:32:52.356'),
('29c94df2-c497-4832-b95d-ca17a16ca71d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:17:10.168'),
('29facf63-d696-4806-b177-4965fd5f1c4c', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:31:14.151'),
('2d3a74f2-49c3-4d84-89a9-c417ac6fe03d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:58:06.337'),
('2e4e826b-c38f-46d9-a03f-c0f998debbe0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:46:28.328'),
('2ec66339-a831-4e6c-af24-a048498d5b14', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 05:51:16.832'),
('30088a5f-c3eb-4dc5-bb85-7e9ce525040f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:11:34.233'),
('35e2f750-c113-4e10-8142-2be528d43f6f', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:39:06.089'),
('42432c23-5b1e-4e5c-865c-33b4cf887ddf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:58:16.694'),
('4294a10a-02c4-40ab-a83a-c6d973758632', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:24:20.417'),
('445130b8-5a8f-47d4-a6e2-9512f30ec35c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 07:14:18.274'),
('44a4e0c8-6de6-47a1-8eff-2e01c9d54d94', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 06:50:45.096'),
('44e70992-86bc-4b41-9647-78172d768441', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 07:24:32.212'),
('4b6ee4b2-abbe-493b-bdcc-da0de803df17', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 13:21:32.288'),
('4ee5b28e-33ff-4efa-b656-d466aaab4fc4', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:23:08.203'),
('544ac08f-5ad1-4989-b863-d3dec47223d3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:44.104'),
('5751795f-46e2-4a05-9b60-a10928b4d559', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:44.472'),
('57debf7c-2b3b-490d-ba57-98ac2bc2a410', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:45.193'),
('6118a8bf-190b-434a-91b1-68f7f0ef20f6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:51:26.510'),
('65ee7865-a3f3-406d-a0a8-6228caf2db78', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:24:24.720'),
('6619c98a-92af-49ed-8ba1-9bf0635e64a4', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:27:50.562'),
('66358e19-783e-46fd-888d-0b317f9b8c34', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:24:13.922'),
('68bc675b-7895-4909-ad51-de9d58a0a94b', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:15:07.379'),
('6b043deb-2016-4751-8b84-a36a4d924e9d', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:27:55.971'),
('6b4938da-29f5-46a8-ae7d-16bf1c1aaa72', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 08:48:39.611'),
('738db2ba-9b26-43f3-98c3-8fa7cc3dc635', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:33:40.424'),
('757ed03c-c630-495d-9082-961208b04d4d', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 09:02:54.766'),
('75e7fac8-9c85-41f4-8eb1-100af897ab2b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 07:22:18.990'),
('7be3c495-a5f1-4ce6-8d78-2c797a9e1782', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:04:46.470'),
('8058797e-6749-4a77-b4e2-57cffefb53f6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:51:26.992'),
('80fb3980-f2f8-450c-8dee-45671f56fce2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:51:23.655'),
('8a511c46-8fad-4818-a931-51b55a5cefd4', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:37:03.395'),
('8b1d544c-ffb2-4c24-b7ce-1cb3941f14ee', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 07:46:26.501'),
('94d5be8b-1f2f-4d1c-801f-baab60332216', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 06:54:26.514'),
('968690d4-7545-4d86-8252-d0543d0160d7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 08:29:55.927'),
('99f21a95-168a-48a8-9cab-e02997519011', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:51:22.464'),
('9a640038-a686-4c18-9772-b09f731c842b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:53:00.191'),
('9ce2489a-456c-4665-9392-125356ebee99', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 12:07:49.127'),
('9f5f40b7-070b-4138-ac01-5aeea2c1bd50', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:54:57.303'),
('a1cfff9a-4b57-4028-8ac4-ecfc06e7e2bf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 05:59:04.606'),
('a3a8fc1c-20cd-418b-9b23-706d99b72be2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 06:13:48.708'),
('a4db0b1c-9fcb-438d-a967-58d337efd7fd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:41.658'),
('a534a65d-449e-4749-a505-2e5a2a40b705', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:15:16.859'),
('a5353cfd-78da-493a-9065-4477e4f4b343', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:23:42.064'),
('a9e73af0-9c9e-47a6-b0d5-5e72c5fe8223', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:14:49.783'),
('ac05a038-648e-4f2a-a8a3-4c5cf03e4cad', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:39:12.109'),
('b2726288-ae97-404c-9317-07a60b1b9ee6', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:03:50.563'),
('b2d5d5b7-e70c-4e43-aa09-326a190df4da', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 05:49:42.674'),
('b30a3747-a5db-4a25-9f1a-fa3ecb434cd4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:51:25.441'),
('bc29f83b-098f-4c8e-93fc-77d01adb3a7a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 05:55:15.897'),
('bca0a224-26d7-4d4d-89ad-1b356ab4e19c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 06:53:53.069'),
('c0623512-cfb2-4903-932b-0722b732867c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 06:18:37.048'),
('c1425c94-8b74-4680-8431-0edb3a6f1dcc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 07:30:45.837'),
('c25772f0-94ed-4ce6-8bd2-d42cb2f8d033', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:51:15.017'),
('c45a924b-771d-4592-95c5-0ee27a42d999', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-04-01 08:30:27.599'),
('c5641f8f-44a8-4208-a310-55cf53b75164', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:14:07.623'),
('d134818e-4b47-4dc3-b2b6-7b3fa7f97c0e', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:15:47.858'),
('d3214c95-4b5f-4f38-bb63-b7a9f44f18d1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:28:33.847'),
('d74a5cc1-b142-4525-93d1-f37b3ca70dc2', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:14:10.748'),
('d878c918-69f7-45bc-942d-b0f4e5f67df7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:13:10.334'),
('da4d2781-056d-4826-a0c5-2793fe550a6f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 05:59:39.455'),
('dfff4232-3cc5-4b1a-be5d-22f28ef50878', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:46:52.270'),
('e25173eb-72bb-4d80-b67b-7cf043d6f58c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:44.841'),
('e678df3a-0f84-492e-b77a-9206868bdac1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:45.015'),
('e7738731-c0da-4cbb-8e97-13a8539b0c80', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 12:24:56.116'),
('e78702ee-21ef-4f93-aa7b-c31c7bc4b449', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 12:24:57.792'),
('ea8ed061-7512-4d13-a0ed-f76deb1e1009', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:29:53.513'),
('ebf0311d-03cd-4e91-9457-20eb57a86a5b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:52:44.657'),
('f1f32c6c-b7d2-4c14-affa-a41a83f5e737', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:34:47.622'),
('f3d82e94-28c3-4812-8a41-e77f0c949fa4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 'BREAK', 'Break Time', 0, 0, 9999, '2026-03-31 06:00:10.270'),
('fa24a890-40b5-4419-97d5-527cfd0b7ecf', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 10:12:16.320'),
('fa715c54-15f8-4c61-bb43-5d9ec7662251', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:23:01.103'),
('fe7df128-e880-46d2-af48-eb85299f7f47', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 'ON_BREAK', 'Break Time', 0, 0, 9999, '2026-03-30 11:28:13.660');

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `id` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL DEFAULT 'Office',
  `address` varchar(191) DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `threshold` int(11) NOT NULL DEFAULT 4,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `location_logs`
--

CREATE TABLE `location_logs` (
  `id` varchar(191) NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `accuracy` double DEFAULT NULL,
  `source` varchar(191) NOT NULL DEFAULT 'GPS',
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `location_logs`
--

INSERT INTO `location_logs` (`id`, `employeeId`, `organizationId`, `latitude`, `longitude`, `accuracy`, `source`, `createdAt`) VALUES
('0020da75-abdf-49ea-bdf1-b0264fed39ce', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:51:28.577'),
('007de661-b674-4308-8523-f72ff939ce28', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:30:43.137'),
('00936f4f-c60b-45e5-927e-e2d8c05706fd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:20:02.041'),
('009d5081-cc8c-4675-b211-08576084ac87', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:29:42.926'),
('00e5a444-1fad-4b91-9191-cb038c2a9f13', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:34:21.408'),
('00ec49ce-45c1-43e2-88df-9954fd832efd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:07:22.799'),
('00f0c0b4-4a9e-404d-b4eb-3064b295b97c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:51:54.595'),
('00f40e52-2a98-4590-9ef6-a82dd60cb691', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:08:14.520'),
('01235534-5f59-4002-baf8-b53aa69a82db', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:32:43.109'),
('017ad584-5b24-493a-a9db-0bfe14f77b07', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:09:10.649'),
('017f24ef-b2b7-46d2-b518-581a488bf9d8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:10:22.141'),
('01863e18-bfb9-4063-b4c8-c2f0a29e09b7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:14:11.681'),
('01acbc13-c616-42e9-b96e-32e5ee23797d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:11:05.025'),
('01e88787-6914-4bbf-b33c-649816aac283', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:59:13.531'),
('0231d14d-a430-4a69-be90-f2a394bf18b9', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:50:24.020'),
('02524990-b3ce-48cc-ad45-1c31af2ace6b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:27:15.804'),
('02af53b3-e7ba-4346-9777-040ca657242d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:52:34.149'),
('033f6731-51b9-43e8-8c4a-f0dad996410f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:19:44.044'),
('0340d51d-9c43-4d02-9fbf-e018de7836bd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:50:50.856'),
('037cd2eb-4ba2-46d5-b908-eec027664fa6', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:11:48.117'),
('03888785-78fc-41f9-8eea-90939a8a126f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:21:18.522'),
('03a82012-002b-44ac-abd8-6a124c0b7f16', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:13:01.547'),
('03ae3b99-f1dd-4d9b-bf9b-6a21a0de831c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:07:25.893'),
('03ebb346-312c-428f-98e0-8b4c646e7a8f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:33:57.995'),
('0434ee8a-7834-41ff-a253-90fcd9035175', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:49:16.289'),
('045cead0-36e2-4fee-86d0-3596fd046e0e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:49:56.688'),
('0466b41b-7de4-44f1-a93c-286db23cb591', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:16:06.667'),
('0485eae9-a1d1-4959-9890-0aa65db97aee', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:29:46.998'),
('04a17b76-2190-4176-aadf-6ba5707d890d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:41:26.014'),
('050b3e2b-3c36-447a-ace4-65aaf165930d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:42:36.207'),
('05140617-b5c4-4f02-8ccb-490c7d371e9c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:52:59.967'),
('052c2740-5c84-40ae-bcb5-4144947bf141', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:25:35.161'),
('05dafa6d-5138-46a5-b1e6-8642a16423a5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:34:02.287'),
('069e12f8-18a7-425e-8df9-f5f6eaaca262', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:36:03.465'),
('06ce325b-597c-48b2-a589-77d0505b9ac7', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:05:59.723'),
('073aced7-429e-4e20-95b9-c0175df23c12', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:01:22.824'),
('074fa880-5a1e-4104-9868-3aab9b9dada0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:28:36.157'),
('07ac343e-45a3-41de-8465-9ce4d79cadec', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:45:54.798'),
('07c4f0df-d37c-4285-a552-b9f34fb4173b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:26:00.184'),
('07c65aec-e9ac-4693-af57-ff1c37135753', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:32:19.962'),
('080dce11-52f7-4156-8efb-0e85b96332b1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:20:19.165'),
('084e1d6c-c35b-465b-9708-9929fcd38e34', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:49:06.669'),
('087b9641-ce4c-48cf-bbc1-6a2ab9164812', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:53:19.904'),
('0895d20c-c99e-4ed2-8ed7-edd5b3098ea2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:20:02.042'),
('08acf38b-0b5a-486d-bcf1-b2b36a2ffa63', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:48:56.657'),
('08b23f29-9493-4270-93b0-d03a4364f742', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:48:42.112'),
('091891d3-01b5-49d6-9cdc-14eb83729d44', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:01:52.191'),
('0967749f-4841-457d-a835-c05fc25bb129', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:03:02.192'),
('0977467a-7b95-4218-9379-2ccb3cb40f72', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:00:02.141'),
('098bd810-8c8f-46f2-94c5-d45c08474438', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:26:20.166'),
('09c00f99-d784-46e3-9261-62dd76036640', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:27:58.594'),
('0a72de52-429a-4335-9410-b5667fc0dbb9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:04:02.079'),
('0a9b9474-f830-4e2d-9c65-22ef4826d6af', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:35:13.234'),
('0aaab18a-b9d8-4ddb-b115-0f1fdd96b462', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:47:54.516'),
('0af1de9e-7043-4243-8407-add0a11bdc60', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:46:22.169'),
('0b1678bd-f784-4d7a-878e-572448e79e24', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:36:43.308'),
('0c190494-cff9-42f7-95db-b61203f7b06f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:32:05.072'),
('0c5045a1-f96a-4259-a510-5a8720b16200', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:37:02.292'),
('0c50f6b7-880b-4b67-bf27-d597f072a70f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:56:17.891'),
('0c8e1d76-b181-43a1-8dbd-59a7f0927eb4', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:15:28.455'),
('0cb44c7f-f3c7-43b5-be60-1e192ef83a1a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:21:45.036'),
('0cc179fa-39b2-4dd2-ba7c-007e872f4139', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:13:11.363'),
('0cfaedf4-2369-4756-8ce7-714466b350fd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:40:39.552'),
('0d296809-3a0f-4243-9d18-1551c45ed794', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:23:00.158'),
('0d663049-54b9-45b7-bd1c-a21c0f50cf1d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 06:02:29.664'),
('0d76e5a4-0fd3-4356-93c9-dc42ec434b68', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:48:50.862'),
('0d788c9f-c699-456c-99da-0be843abe96d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:26:20.623'),
('0d8d36db-d5ca-4f7c-be9c-f7c5bd1c6fbb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:41:43.330'),
('0da79a8d-90d9-477a-8ace-67302b13cf1e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 10:02:54.427'),
('0dce97f6-6f66-4a9a-aec2-42362f46a777', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:01:13.761'),
('0e0e1a21-96b4-494f-abc6-0b5f6b481169', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:09:22.450'),
('0e7cf9d4-4d47-4736-9e83-679868d1dac2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:38:03.785'),
('0ef07d51-d91b-427b-869f-635a02a7584f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:36:26.015'),
('0f220e7e-78b2-46e1-b440-1fccef09fd4e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:39:56.080'),
('108d6d7c-a79f-4d96-83f8-7ac39d7b1132', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:26:02.728'),
('10c0c325-a0b0-457a-91b3-7ce8d05afe85', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:46:33.230'),
('10db75c7-1110-47b3-90fd-9423e7b9ca5c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:29:10.185'),
('10df8690-9797-4f7a-9509-cd9bd648a397', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:03:05.238'),
('10fe833d-6360-47f7-896c-2fc243b9ab5d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:11:10.865'),
('114392d6-0ff4-4524-89df-fa05b11a55ec', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:15:13.272'),
('114f8071-2ff7-42b9-93a2-f7ec12f5c956', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:33:22.091'),
('1173d6c5-ab63-4ac9-888a-1c47ec8a8bfa', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:25:19.483'),
('121082d4-15da-43d0-bb7f-cad1c8dc1f3d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:06:15.150'),
('1260ad1c-54e8-4166-a883-e1fa9bcc4a07', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:02:22.474'),
('129c8bab-7f58-4239-8d50-22de95c2dd9f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:49:20.980'),
('12e7232b-d8d5-477e-b6aa-6d2875266a6c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:22:02.039'),
('132d7be1-2488-45a1-a1c9-c9250f8509db', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:59:01.103'),
('1349f1d3-d6a7-432c-9a53-5e09f299953c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:06:22.813'),
('13f56fec-af01-44cf-aed6-67472586d4ea', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:21:41.633'),
('141a441f-6058-4b6e-bc72-fbd0387cb85b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:38:36.169'),
('154efee9-f8cc-4e49-97ac-50d0e7fea63b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:29:44.028'),
('1580ba65-98b6-444d-8376-1181898f63bb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:28:14.832'),
('158537c8-d690-4844-a170-fdf528e6d8b3', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:09:22.448'),
('15fb75c5-defc-4e76-8812-034153dcd734', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:37:50.266'),
('16159437-79b7-4015-a2c2-e0864eda74b6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:04:05.508'),
('167b8cdd-e6ee-485c-9322-abf34a9a1cbd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:38:50.920'),
('16c4bc2a-3def-4a9b-bfbf-45c91ce218b1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:37:37.767'),
('1786f35f-2da7-4673-b1b9-29b5935d9192', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:32:03.233'),
('17b802e3-84d7-40b3-a6e1-cf7a6c196d20', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:30:56.174'),
('17ec0b95-0fe1-4ef5-8b6e-805c355d7fcd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:37:03.337'),
('18310884-4282-4a31-8e87-f6e9a8d84b3e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:02:56.088'),
('18441e15-d78d-4d90-b06f-3ee96b7b43f7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:37:12.938'),
('18c7c5af-511b-4cd6-8991-d1c82b0e23fa', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:15:05.046'),
('1a289bce-ed76-44d3-a844-f8e3785e891b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:38:22.189'),
('1a8a0325-b1e4-4b10-8eeb-d9d86ac7d0f6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:24:07.799'),
('1a9aea2b-cb50-4158-a31a-1dffda8ed65c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:57:22.838'),
('1b157197-170d-49c7-91bb-8d205f66766b', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:56:09.094'),
('1b2a94c4-f23f-43a7-b5f1-0008211c5c09', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:38:45.495'),
('1b9d4387-099b-4464-a699-8f36a7375a02', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 10:05:54.086'),
('1bc45952-844b-4ad1-ae8c-9a0027ef0acd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:33:42.526'),
('1c25d9ac-97e5-452a-b243-0174e6a0809f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:20:03.305'),
('1cb01704-e5cd-4f0c-a8cc-e5ac4de2130b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:55:15.337'),
('1d7838ed-8839-41e3-8a17-a31a91c9d6a9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:25:27.604'),
('1d9dd479-d96c-4ed2-ab31-47500628895d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:33:26.008'),
('1d9f8d78-643c-4903-80d2-302fa17f76e7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:26:52.382'),
('1db119ba-0884-43d4-ba4c-febca9c3bf6a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:08:22.126'),
('1de308c0-c54e-4faa-980b-42a53f785d06', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:33:09.307'),
('1e1d027c-abe5-4f5c-a391-abbc6c04a46b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:01:02.487'),
('1e8855bf-0133-4a0d-a209-b63442b72a8d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:28:02.020'),
('1eadd669-04bd-4f57-81b1-e29593f6156d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:28:25.499'),
('1edc0f72-a733-45a0-9196-7c87747bc18f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:51:01.433'),
('1f22a775-97c3-40c0-bdc4-36119b54b5ce', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:25:41.676'),
('1f993b1c-3bec-4c28-a02c-cafb880650d9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:03:18.046'),
('1fab74d4-e52f-49dc-ba5b-f45d36f7a37a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:43:02.704'),
('1fe10bfb-277a-4264-8edb-363a3138a8f4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:47:00.850'),
('20026dc7-2f81-44d0-8492-47fd8914b81c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:28:05.486'),
('204098d5-cc4e-4139-9711-5eb67ebf990b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:14:11.682'),
('2048c61a-2972-4968-8ec8-fe6d6060c7f4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:21:08.332'),
('205881ad-b391-40cf-8273-4d514ef6371d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:54:22.248'),
('20bb591d-e573-4c74-aa2b-ba442120820e', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:58:32.976'),
('20c3f3c5-3c57-4df9-ad05-882658c80bcb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:32:48.662'),
('20d95d3b-c7ca-4a05-8f80-497ff7804a1d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:57:19.795'),
('20f99a0e-b916-4d9d-b60f-1052e4c92564', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:58:52.189'),
('2131b45f-8f4b-45b4-a669-86aff7f89cfb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:16:42.515'),
('2146c518-18e2-4b9b-8e55-dca5cc9269cf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:07:15.195'),
('215540d5-deae-495a-882a-a378d31bf57e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:16:13.109'),
('21613cf9-c2cb-4ce3-8ba3-13fcd9aed873', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:25:44.139'),
('218186b8-0811-4ed1-a034-371d127cd53e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:16:06.670'),
('218795c0-f3cd-4017-a0e4-3f8944c7d255', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:49:42.130'),
('21c967f3-89fa-40ae-a704-a5cdf861d9e7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:34:50.154'),
('224a0aab-41ce-4d33-a8a8-072e61bd7eff', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:06:02.031'),
('226bbdde-5b9e-4dd9-bc4b-5b64be1779aa', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:11:35.526'),
('22774f8f-3ddf-4562-817d-cd4a9a9b8aaf', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:39:25.371'),
('22f32a0e-3d25-4c62-8dd6-c007c112e294', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:29:56.971'),
('233ef2fd-4a81-474e-beee-712a75c757e2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:47:12.304'),
('2341186e-08c3-4284-a8e3-b45b9cde2bea', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:35:01.011'),
('23496eab-ce02-461c-beb9-3c002f301010', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:50:06.454'),
('234c8cba-09e8-4ef2-b392-f42611a7f472', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:12:10.190'),
('23709ae5-56fe-460f-8a53-b4b5630c95ec', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:37:36.193'),
('2372decb-38db-4850-9932-785fc1809c37', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:48:35.418'),
('239b485d-c8d2-4c3d-bdef-4db0f94b6641', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:51:59.980'),
('239f8bf5-fdbf-4bc8-9c59-01ef2e584bda', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:59:02.161'),
('243991ad-f47a-4942-ba46-cb47cec8e6b3', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:05:28.184'),
('245e3147-2d8c-4905-a6b7-43721c33d533', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:22:03.332'),
('25297ea4-ee33-427e-9f17-412b5269e5ee', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:29:14.268'),
('257e0577-6697-4d1a-81a1-82b8f8f91b3f', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:01:27.490'),
('26725b8d-64d9-4a54-80ab-7172b206d85f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:32:26.055'),
('2687c110-dcae-49ce-8855-9bda822a6ff0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:58:27.387'),
('26b207a9-7238-4a47-8014-54870bac7954', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:45:22.972'),
('26f0ae67-ad3f-4a99-b4a0-068151c48fd1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:43:50.929'),
('271448d6-e212-42ec-9033-7a69d9e91b60', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:44:56.095'),
('273767c8-8c99-44ad-8a79-8fc652538eda', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:02:56.365'),
('279299a3-dbfd-416b-bce3-90d09c720d26', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:22:19.289'),
('279f2999-054d-4ca6-9a75-cf76847e7078', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:56:04.077'),
('279fb024-fe59-441c-9d3d-61f93e14c4f7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:55:45.237'),
('281b5277-c92d-44d6-a721-a769cac4e30c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:35:26.022'),
('286747fe-2c14-4d22-aca9-5af3e6eda3cf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:38:12.917'),
('28b0f0d9-9b11-4bb6-a51d-e6e4db4348db', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:50:34.084'),
('28eb3822-8cfe-4c8b-89b0-8414ca07323a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:27:43.113'),
('28ed4aa6-9a11-4625-84a1-2b5217defa74', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:39:57.158'),
('29a9b86b-436e-4dff-bbce-2c0b69030063', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:42:01.055'),
('2a090a83-4db6-4594-9ed8-1e92e6b8e4f7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:27:00.185'),
('2a52a5b8-02b9-42d6-95f2-fb8f1801e4e7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:09:13.126'),
('2a7f6989-f21a-4a7e-911f-3fa3773c0f1f', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:49:55.195'),
('2a89cda3-c12a-4fb3-b095-31e2c440913b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:06:25.851'),
('2aba72fa-960c-46be-b63b-1052465eccc5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:47:22.138'),
('2af871c1-945c-4fe3-8afb-f415be940cac', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:47:01.643'),
('2b76a5de-e2e7-4f32-9d3a-7ea1df828fbf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:25:51.626'),
('2b963fa0-7c04-46a8-a90b-a117efb42cfb', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:03:52.655'),
('2c01e677-bfc7-4653-a812-9f1ca826972a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:26:44.491'),
('2c55b55c-3a95-48c5-a1c6-e57a9089d805', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:20:44.048'),
('2c8ab978-1abf-4bec-9a6b-a0a948c5ac89', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:37:14.742'),
('2caaecbc-5b52-4af2-8ad5-fc752794ef99', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:15:55.876'),
('2d0f1156-59d9-4ae4-bf03-9f9d9f8aa7cc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:48:01.363'),
('2d87d4f6-8a71-483d-8895-a43ebbeab35a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:22:00.296'),
('2d91b5f1-72df-4c04-8c77-a6a2abf2b495', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:45:37.322'),
('2dc0926a-9b14-44a6-8a1d-7fdc662531bd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:21:41.632'),
('2e35bda9-e383-4d42-86ca-82579b4ea464', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:10:14.963'),
('2fb40f34-7284-415c-ab4e-32b062d3fd33', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:16:11.789'),
('2fbc3a2d-6a1d-42cd-92c8-f61fe1f039f7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:28:41.206'),
('2ff682c7-cf5d-4b77-9268-aaf0796637cb', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:55:33.362'),
('3006be7a-7dde-485d-9509-1087b644ebfa', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:43:22.816'),
('3017b8a2-2c75-40d8-9691-596dcf8f5a7e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:58:17.897'),
('30561fc5-0826-4b1f-8f54-93218dd24ee0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:27:04.082'),
('308d983b-bafa-4f89-9d2f-d710bd070034', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:12:14.855'),
('30eaf474-7e43-466e-b93b-29a49e37b0ab', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:34:01.020'),
('3155fba4-300f-4c89-8f98-cf42cb995471', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:41:02.300'),
('31bccb21-2893-4dcc-9100-1379a79c052d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:11:22.788'),
('320ece29-7d66-49c5-8acb-4cbd71af523d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:09:22.210'),
('321253c1-16eb-43c0-8150-d01119f755ce', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:10:44.474'),
('3300b290-2d29-455a-a160-53cf57a321b8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:38:56.095'),
('330c5a46-42e9-4de8-8de6-641cec3b0cba', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:58:27.380'),
('3375ba2a-d9d4-49dc-9ed7-342507699e04', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:15:44.214'),
('348ee1b6-b63d-4ce8-b368-d42ef582bba8', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:37:50.267'),
('34bdf17b-56f2-437a-a062-8a47d4e5a862', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:40:02.320'),
('350dd987-4246-4c98-bb0b-b6e3a3ff007f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:47:21.375'),
('350fa9af-2fe1-45c8-93c2-cae66a79d1b9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:46:21.183'),
('354757df-deaa-4677-a067-e07081b835b9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:11:03.715'),
('36ad159c-4f64-4a60-add7-3326cfe0ed49', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:31:44.028'),
('371bd072-1f06-4fda-bc52-304b94f031b7', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:46:23.119'),
('37a87cfd-f315-4490-a339-76edd86df00c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:02:16.532'),
('37b26545-6cda-4ae1-b9ca-ecd98f64aab7', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:20:21.325'),
('37ddba74-b2a2-4a3d-8f3b-9e24fb766e32', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:42:43.335'),
('37e5b428-c83c-4235-8a95-df185e263198', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:49:23.666'),
('3804a571-2cde-449e-992e-dd4bb3137059', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:14:13.094'),
('3807021c-20dd-4c0d-afba-efddc81b3437', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:29:02.032'),
('380bb69d-91cd-43bc-b9cf-534381918695', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:59:56.077'),
('3816fd6e-8985-463c-a8f1-3536363ef35b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:01:22.277'),
('3885081a-df72-4974-8a0d-3ab11668cf77', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:16:06.669'),
('38d96106-9688-464b-9747-245765bba3e2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:23:39.084'),
('391b176f-2e7d-4ed5-8b31-5074947e7dab', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:07:03.427'),
('397ee701-5645-417e-9a4f-370ed4f73c09', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:39:30.400'),
('39a6a6f7-e7f6-4536-8e7e-6ce7534af999', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:53:57.781'),
('3a490f8f-9975-410a-879c-7ac239aa7344', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:59:10.756'),
('3a66f4fa-6742-449a-9f96-1440e6ae22cf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:35:04.351'),
('3b159911-a8e6-42ad-9e27-a32683625b91', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:04:15.976'),
('3b2ade42-9106-43e1-992d-4bfbd45629cd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:45:34.310'),
('3b3dafa0-2b23-4adc-a300-54e82c781967', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:28:58.038'),
('3b4d03ac-6ee9-4759-81af-3931fa6b62f2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:19:35.377'),
('3bf004ee-1c98-4cf9-b2af-37162b0ce231', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 14:10:36.403'),
('3c08e38b-5a7f-4b09-a943-7f53d9fbf2df', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:21:41.633'),
('3c1c098d-8f47-4b22-997b-92c4ca2d6951', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:24:41.384'),
('3c9c68d1-e8a7-40fb-ab6e-24fed62649f2', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:34:01.713'),
('3db22a67-717c-4367-868d-074d95c98c10', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:29:46.988'),
('3dced42a-1100-49ee-bbe3-e2a62d15e86e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:28:20.447'),
('3dd9d2a9-a762-42c7-8932-d50dc62d2625', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:32:21.326'),
('3e0be99b-05ce-4cc4-9944-e24e846c8404', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:09:10.652'),
('3e214976-6d06-4c1f-a586-66a1bed783cb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:30:18.391'),
('3e6bb2d5-b708-4874-a76f-816098846631', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:27:44.033'),
('3eaa8157-2fc6-4bf2-9d62-4885b34e2444', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:02:02.440'),
('3f080fc9-c27d-4ba6-86d7-49e2ca0f6006', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:28:21.978'),
('3f718938-7438-4da9-ae48-2759f2b526bf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:05:25.843'),
('3f74ecf8-ee92-4e37-bb9e-d7d9490ca5cd', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:49:32.997'),
('3fc948c4-f547-4abb-ab7c-cf5f20e8c82b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:04:22.285'),
('403346d3-faf9-45e1-a782-59c844cd8932', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:03:22.803'),
('407ece6e-61af-467c-be10-0c8ccc9f26aa', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:42:22.148'),
('40afd8a1-1709-4cca-99a7-7679629e11fa', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:27:21.948'),
('40f6ffb8-6e57-452a-a903-228f0726e8f8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:47:34.357'),
('4182c174-64a8-4b20-9f06-7660eadb2c0d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:14:11.145'),
('41b27f17-6d96-4811-863a-7bc36db14d71', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:24:56.121'),
('41b84556-9b42-42fa-b374-b40f594fa11f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:18:01.850'),
('41d136d6-cb7d-47ee-94ff-9cbcb095dd00', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:44:50.886'),
('4203da1d-eaba-4309-913f-ec850f31f7dc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:29:57.967'),
('421c6c79-ff22-4d82-a933-e032dc768e4a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:48:00.539'),
('4244fd93-5835-4cb3-a850-210a635572b9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:17:02.064'),
('4246a801-2d11-477d-918e-974a6b6df154', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:30:27.781'),
('431c03c2-a29b-44e1-bac9-99fa146f3820', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:43:56.103'),
('43857b85-1f38-4709-b5e3-6905520734b2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:45:02.741'),
('438a4575-39d0-4c58-b82a-7a955cd77c74', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:17:02.043'),
('43e77e48-ebb7-4c5e-a790-b907c2da4227', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:50:19.528'),
('440e1bf2-b3d2-4cf8-9d45-ea246ba6fbfc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:43:12.934'),
('441264c3-4257-4f8e-8c9c-95a27c16ddd4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:44:26.113'),
('441bed60-e59a-41ec-9bac-a7853499516f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:43:44.286'),
('441cb29a-b891-4ea4-92b0-451f36f9110a', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:35:22.131'),
('4420c895-467d-492f-99e6-493d3dfa3c73', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:53:03.174'),
('44b55772-2ccc-49a4-bec1-d8af4193a85b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:23:56.791'),
('453c2d25-304f-4846-a622-f3d0d58cdb2b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:11:16.454'),
('453f6677-0e16-4756-92d3-9fae83e1b5f5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:32:02.256'),
('454165c9-2846-4208-a686-ce11e90a8b57', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:47:50.889'),
('458d793f-1475-4253-897b-769f9b09bebc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:12:05.074'),
('45e959a9-1c95-4540-8bea-4b9152a3713e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:22:26.816'),
('45f95e3f-e5f0-476d-98c2-dffb1c2d63a9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:24:43.433'),
('465e8835-dbce-43cd-a6ce-ed17778c2d60', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:21:12.790'),
('468bf05a-113d-4752-87aa-51d2b1148eed', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:10:13.111'),
('46c4f3fd-d38a-44be-a4a5-6fc2a1fcc5b3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:59:13.532'),
('46cf0325-cad3-4ef6-83dc-571c2c651141', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:50:54.874'),
('4717a71d-70df-44e0-8869-3513d4cc3474', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:19:19.352'),
('471bd96e-4817-4e92-b498-dd18152b19ca', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:10:14.862'),
('4747bdf8-c27e-4263-a6d2-99975af66d9b', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:13:28.734'),
('47eed6e0-909a-4cba-ae1b-90ee36aee1c8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:46:42.501'),
('48f72f0f-f3e7-4f7c-b20a-dd4b5219bf0e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:15:45.304'),
('49308015-9e39-415a-b714-d4a7d579775e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:40:09.050'),
('49b4120d-1364-4e2d-bd1e-59ec6c30c12f', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:07:51.735'),
('49d4046c-3370-4588-b5e9-885c79e6e949', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:56:02.369'),
('49dfc73d-8321-4933-a64b-9c9dbe28f5fe', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:46:55.098'),
('49e56a2b-4d80-49de-b003-5418ed0fc077', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:29:08.118'),
('4a2d2173-b662-4a1c-aeeb-e036a1070283', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:53:03.174'),
('4a82fb95-e6de-41a0-b16f-ee8de9a3b6b9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:38:45.495'),
('4b147606-7722-4174-9362-4008d8a31136', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:54:29.176'),
('4b270b33-0ac2-4a65-8f60-9e785e20270a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:17:44.087'),
('4b33e858-31ff-4a4d-aea3-0e67450f513e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 14:02:18.437'),
('4b48e957-61d6-4437-937f-940adb0ba392', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:04:25.860'),
('4b7b4687-491e-4d96-b334-00950f3208f4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:46:26.397'),
('4b7cd2ea-2a06-4f97-8b0a-39f919af94f5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:34:26.010'),
('4c8bf9fe-3804-496a-addc-1938211dd754', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:55:18.197'),
('4cb80fbd-066e-4880-bc61-e33d002bc1c4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:09:22.791'),
('4cc19691-c179-4954-a4b1-66be10a0d7fe', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:24:44.336'),
('4cf398a3-7107-442d-b2d9-ac00e615768d', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:46:01.811'),
('4d281f1b-f44b-463c-b151-ba57c23f6fa0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:08:22.785'),
('4d992dd2-3adc-4a9a-aa48-81e9712ae8ae', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:14:02.090'),
('4d9d9161-37cc-4bd5-8518-a7881554b1ba', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:59:22.880'),
('4ddb6f0d-4de9-443c-bc7f-4fa4b353e7ac', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:59:25.073'),
('4e00c664-3c2c-4b13-b7e5-acf0811f54d5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:30:20.453'),
('4e70aa45-0aea-4a3f-9769-df57fc88a4e0', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:49:23.723'),
('4e9bf3c0-2dcd-405e-9c85-6178c370c0d9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:33:04.997'),
('4eb632f4-f9c8-4924-a905-44496ce4e644', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:38:40.454'),
('4ed60154-d7c8-4818-96f3-718895b9d36c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:45:25.259'),
('4f35e4e1-616a-41bd-ae67-6a786e77ba22', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:53:21.678'),
('4f4c7c20-9146-490f-90c6-63c88ade295d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:26:41.632'),
('4f6a5ca6-dc73-4f1e-a292-86f66d3ca9b5', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:40:50.819'),
('4f9652fc-4241-4a43-a6c7-7dce99770573', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:34:50.158');
INSERT INTO `location_logs` (`id`, `employeeId`, `organizationId`, `latitude`, `longitude`, `accuracy`, `source`, `createdAt`) VALUES
('4fd8871b-e8ba-40e6-8274-f3120166d943', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:11:43.416'),
('506d56b6-2d41-409d-a037-01cc268892ad', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:29:26.194'),
('50720d98-8afd-40bd-b9ef-ff184325d221', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:39:31.339'),
('50aaee23-d389-4595-b0f1-9bab41018924', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:55:21.266'),
('50e65de1-3a48-430a-b736-04d7b7003988', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:55:54.628'),
('50f5a17d-2ffc-42aa-b1c6-d753c655be2e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:24:44.201'),
('50fdbdf8-75c7-44d8-985d-7c405840a0c2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:31:42.493'),
('51138ef5-ba76-4c98-b7bf-6c3642f73e17', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:39:12.932'),
('51179b13-2608-436e-8da2-9859430caf0a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:13:05.090'),
('5129e234-687f-4179-b5d8-2cd3ffae5851', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:34:01.712'),
('51398a28-3d7c-43d5-9cf7-ddaa699cf365', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:20:32.957'),
('514994d2-0bc4-4623-b957-40e686b85da7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:02:22.819'),
('515ca0f7-4dfe-4916-8dd9-354b49cf4b4b', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:38:02.284'),
('51c8f34c-e5bb-4c30-b1d3-65a79e4e955b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 14:10:36.442'),
('51de1392-5c8b-4918-8873-edc5cf796dbd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:52:59.948'),
('52647505-08b9-421c-8b4a-6111005f1179', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:41:35.542'),
('52886715-ef54-4805-8e10-ee1a6d4e5298', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:55:05.375'),
('52d37df8-6888-4dce-a5ca-8f329be15a4b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:15:44.560'),
('533962ba-9cf0-43ac-a1e9-9c11cf1ef1cb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:33:00.249'),
('53583352-9252-431c-94dc-52818cf770c6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:15:04.159'),
('536e39a9-1015-4b16-b8da-1dea6b49149d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:23:36.142'),
('539a3d63-6dda-4d63-ad81-e76bf962c58b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:55:55.807'),
('53cc8813-33b7-483d-8f3a-b9af755351b9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:23:39.083'),
('53ff10ae-d312-4e67-880a-32669acfd5cd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:36:23.200'),
('54bf00dc-0023-43de-823e-6b67b35898eb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:53:19.862'),
('54fe79d8-b6c3-4ba8-8ee4-6ee454c5786e', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:43:35.759'),
('551814f8-eecb-4b79-b502-abfcbf991674', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:29:14.269'),
('5519f6ae-9367-4d1f-8f57-001ad91afc14', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:41:12.934'),
('55232f28-2b4a-4bc9-b9b8-19eaf0d86fd5', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:30:22.091'),
('5544da75-3c5b-4081-840e-bfa340d00249', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:32:44.170'),
('55ad758b-a69e-4417-a982-d2e3fd5ea2a9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:15:55.875'),
('55b4d47d-796a-4c3d-bc2e-870e4c74ac5e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:30:41.408'),
('55c9b993-d1a3-4f0e-b665-48ff0e118110', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:40:13.060'),
('560e1a06-c1ad-4e1c-9124-af464b42dbf9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:34:43.309'),
('5636b15c-652c-442d-b216-04d886daa179', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:05:38.005'),
('565a035f-8d22-4e00-bb55-bb17de3ab9f4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:03:56.108'),
('56d78e28-f06f-47da-b78b-4bbf409eda7a', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:36:01.018'),
('5723a2f8-0f03-422b-861d-09e7c2b7956b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:19:02.135'),
('57686813-d2fd-4245-b750-80fe3203e1b0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:57:33.726'),
('57b64859-5824-40b1-aa33-48e82d988d9f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:38:02.304'),
('586f5b1e-30a1-4f7e-ae2c-1ebd0630d6dd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:23:44.026'),
('589d6b67-9ca4-4f3c-b2d0-873fd9239ec7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:50:42.119'),
('58d4ee8f-dd56-472c-ae43-112aed63021a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:58:03.053'),
('58d53d09-3464-4bc6-a6dd-0efb92619fad', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:40:09.050'),
('58d873f4-c9e5-48f5-b24c-bafe87555c16', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:27:58.593'),
('5902bd52-405e-4167-8787-403dbad22b7f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:30:44.016'),
('5931ab57-5722-4b45-85c8-4aae9a3a16b7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:58:19.808'),
('5933c9ff-797f-423a-89e5-4a8dbf7e4e11', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:31:22.368'),
('59ef5445-5669-47d3-8625-7181da0929bb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:28:21.432'),
('5a09fcf2-854f-40c0-be25-a4695f198bd9', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:39:01.040'),
('5a74d689-02e6-4990-b5e8-2ff954354441', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:47:26.264'),
('5a7a444a-8590-47d6-8a6e-cbc6c3d72aa3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:52:22.792'),
('5accd038-c0ba-4a19-9f6d-fc34aef0a321', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:10:05.104'),
('5b62125a-1f01-409f-b5cf-f62a1f07545a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 10:47:57.101'),
('5bbbe7f5-8ea9-4e99-acba-af0eab87e049', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:55:55.805'),
('5c1f10e9-9bf8-4ef3-baf2-0b3b1c187d64', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:29:26.193'),
('5c26b8ac-5bad-4b82-a34e-f233af55dbe7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:45:34.308'),
('5c38ccfa-7a58-48e6-8192-e1bfcf17d4c2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:09:57.535'),
('5c7b5ffc-1714-44d3-9183-54db0c241cb4', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:16:29.145'),
('5cc33f14-2acd-476b-a57e-5b7acbe2c6cc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:21:19.133'),
('5ce45fc1-cc78-41ed-857d-6ec17d5bffc1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:11:35.526'),
('5cf22272-a2cb-45f9-a8f6-9fc907c12f9a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:38:26.020'),
('5d59b02c-3790-4d67-a2d1-9ed9d4cc47e7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:41:36.162'),
('5dc38791-b493-4be5-9896-b3efe7fee065', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:37:50.945'),
('5dc4620c-6485-4176-8ba8-c153a8053091', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:23:41.632'),
('5dcbc7bf-bcb0-494c-ba1d-1580b36b8057', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:44:22.500'),
('5dd9e54e-0ad0-4c46-802a-03e2be54f2d8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:58:03.052'),
('5e4c8d86-2df8-4f4f-ad74-33a6ef9a5224', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:27:54.156'),
('5e509bbe-3865-4878-bea6-bfcb58da1f00', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:38:40.402'),
('5ef04247-e2c0-47a4-99f5-f64324695fce', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:13:14.846'),
('5f2943a3-dd3b-4ee9-b7cb-6d8de206bcfc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:22:44.306'),
('5f2ade75-e91d-4725-9aa9-95a179f87d3f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:28:03.336'),
('5fbdafad-7f77-41db-bbac-d7814b7a0bc3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:39:03.160'),
('5fcaf8da-1647-49c5-b72c-67a0b2fec0be', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:35:13.237'),
('5fdcc4b0-b61b-473e-99e6-a4dee24cad20', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:32:07.666'),
('5fdf97f3-73e4-4b22-9019-3099dc5da27b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:56:21.269'),
('603e4824-b45c-4feb-bad0-6b06af066e57', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:31:02.043'),
('607a87e6-16f5-4732-963a-bf94fd5c3c55', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:50:21.362'),
('60ed7ba1-475f-4fdd-aa50-2287391c8f62', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:15:02.528'),
('6132ffd0-332f-4c43-9fca-69434d28e172', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:37:23.101'),
('614c0fd4-1cd0-481e-8649-d391ff777bd8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:23:19.071'),
('61b8ae9e-411d-4551-adff-14797190cb9a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:45:57.625'),
('61ea458a-60a0-4108-a739-f8b03f0fec76', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:26:34.477'),
('6275ed3d-5f67-40ed-81f6-93e21db84bbe', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:57:32.968'),
('62a5d567-5339-441b-829e-23e5a6ce8ba0', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:52:55.160'),
('631da016-ec14-47a8-a064-a61eb244bf5d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:14:43.513'),
('63d81460-bf5d-4321-8e82-6cd301a4e3a7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:20:43.127'),
('64e19572-3f8d-4dcd-8d02-eef2cf6a1473', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:32:09.548'),
('65726633-f413-4d20-81ed-21b4b59484a9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:44:39.089'),
('65d20c43-5b44-4457-982c-2828bbccc434', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:37:22.259'),
('6654f68b-8005-4ff0-8d2d-2129399c6a91', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:16:01.616'),
('665ee6cf-7638-4013-ad3e-901ed767a76a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:42:50.013'),
('66c2863e-ae85-4c50-beb7-5d336c75df3a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:42:42.650'),
('66e65f3d-2c7e-4baa-a5b9-d502bb4cdde5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:45:12.930'),
('66f2b54b-48c0-4cf0-885b-944a83815db1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:29:32.591'),
('67cc522d-4fcc-45a5-a5fa-a6f99e7a2255', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:02:25.926'),
('67db6843-b3da-42c9-a699-be5c9f658465', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:43:26.029'),
('67ddaf79-7425-4e4a-b950-430a737c821f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:28:00.299'),
('685d92c0-cd8c-4d61-b9c7-9d32d1f50a4b', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:57:09.114'),
('687410b4-6fa9-4f2c-99f0-00c3e5873b71', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:52:53.955'),
('68eec3d2-0a51-4541-bc85-22502000e3e2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:56:56.327'),
('69952f5f-8009-4652-802d-01064b2c6d98', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:00:22.778'),
('6a0f950a-e486-4fda-9519-f0c2bf98edd9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:14:01.671'),
('6a57c4e7-3277-4565-98ee-aa176c322271', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 14:00:17.867'),
('6a768bbd-93f9-429a-8e96-a0e21121ee85', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:32:03.342'),
('6ada7afb-acbe-4515-8ebe-443fdd8053d5', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:10:22.611'),
('6b0bd4cb-149a-48ac-94f3-3175f81807c9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:08:25.860'),
('6b844fc4-27b8-4bbe-bb08-c5707ddfc200', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:01:25.888'),
('6c0f40ab-3d18-4d63-8449-94e9daf9a88d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:49:20.948'),
('6c8685c4-ced6-4c1c-a1a0-f7f15bb7ca46', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:41:50.921'),
('6cc94c7c-7729-4a61-974e-79f4298f3128', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:46:01.526'),
('6cde4954-07b0-4084-949b-16d5736c4a7c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:16:35.180'),
('6ce54883-1dd4-4e45-a03a-a265884bbcea', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:14:42.839'),
('6cf645d0-2a49-4ea9-bd41-adc7755f4d3c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:37:22.680'),
('6d053588-11b8-40cb-b2d8-42ebcbe93de5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:04:22.806'),
('6d188808-aa32-49c6-a657-bbb2e78739cc', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:39:02.375'),
('6d63dc3a-932a-4da4-85d2-bbd0a33f125c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:22:19.045'),
('6dc0d529-e3d4-47e1-94b5-a6d959582e04', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:51:22.480'),
('6e0f7a7e-feb1-43af-811f-94b173482e0f', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:45:23.762'),
('6eba3658-fc4d-45f4-81a9-fe079b0acf4d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:05:22.214'),
('6ebe326d-90bd-4e7c-9c26-954780f71ce9', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:48:01.675'),
('6ecfe6b7-b7f2-4c58-9b8e-72513b7a5bc3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:54:24.716'),
('6fbc5c14-4a8c-465f-843a-e0173032ab6b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:19:02.030'),
('70648a85-4e7d-4e76-9351-0ec35879476b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:27:02.641'),
('70c8c5f0-3b8a-487d-b5f8-ce46575c7053', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:24:35.010'),
('7181526f-09fd-4a86-8164-4966b245e100', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:10:22.779'),
('71f35224-6f69-4d7b-91f7-983037976931', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:52:33.063'),
('7217d6b5-3ae7-465f-83ed-1b70531df9b7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 10:01:54.037'),
('72457f0e-d9ad-4284-9de0-ecf7e4e78388', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:46:50.866'),
('727773b5-32bb-48ed-8c26-39d77f4c210a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:28:36.163'),
('7316a7aa-a0db-47af-92af-85448abeb67b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:03:24.932'),
('7339ae5a-8a18-43e5-8fe3-6617cae72dee', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:27:20.198'),
('7381edbd-3ee0-4c2b-86f2-34c72c1586cb', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:01:07.247'),
('74c72879-5b73-4f10-ae05-32011b0cd360', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:59:02.068'),
('74e7995a-19cc-4a27-a21d-05f37ac0bbbe', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:18:45.880'),
('74fad5f6-45e0-478f-ae1c-0b6531281c78', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:21:18.521'),
('75580715-2707-4c11-87dc-1f019287b7b3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:16:56.099'),
('75944c96-0f58-4cf1-8eff-6cbe18ce8b16', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:59:12.933'),
('7599bd4d-18fd-4509-8e40-0194b608c3ed', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:45:33.438'),
('75de369f-ac48-4893-bd36-76949959c9a2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:44:02.254'),
('75ff716a-d2b5-4623-96cb-fc8ce80c5369', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:20:17.055'),
('761b5633-ef0f-4346-8c7a-ff562dc9bbcc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:31:47.852'),
('763f2dc1-c077-449f-b610-bb3d82a04437', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:29:05.052'),
('767477c4-2612-436d-992d-0957789e2375', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:33:52.112'),
('76e55422-a618-4487-93ff-4709f2e112db', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:01:58.336'),
('770f775b-e1ea-497d-9a0b-c6657f906bb3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:55:06.377'),
('771dd12d-b1d2-4c6a-8140-c20187f4180f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:15:11.772'),
('77705170-8042-40a5-a4e3-8dea4db80d27', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:26:56.196'),
('77d02201-30e2-44ca-9c0b-d1df7c22bd34', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:51:34.145'),
('77da7e7e-a833-4485-a1bc-2d89a6a80301', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:27:54.936'),
('7800245d-afc2-4bd7-97af-70a32aea6edd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:23:44.115'),
('7806c085-6241-43cd-a1ad-6196c84b6c3c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:37:56.111'),
('781e0b5a-1eaf-4bd6-9d0f-7a84676514b3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:55:55.870'),
('781ebf2f-a1dd-4c70-91a9-fe55c001b117', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:07:22.163'),
('783d42f9-7d03-40a2-adc0-c2c25a0e94ce', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:34:56.193'),
('7848b9d8-7796-4fcc-ba52-0adf813aa21c', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:48:55.170'),
('78bbb4fb-4ef0-4459-adfb-d0c584168110', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:30:41.412'),
('78c48989-9a2b-4a61-9d44-deb0b77d535b', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:22:22.153'),
('78c7f59e-d06e-497f-a130-59641bbf0afc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:05:22.800'),
('78fe1175-b7ac-432d-b89e-6bbed1a44418', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:23:02.024'),
('79160c35-110a-4a2a-b617-5a4031b64711', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:37:02.109'),
('79aac727-e43b-4a9c-8b6e-a3b2af1716d0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:21:12.790'),
('79d02e3e-f435-40de-bac3-6dd297c6c156', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:56:33.011'),
('7a8c7c10-62ab-413e-bb62-f0e4acefd169', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:21:08.331'),
('7a8ed456-4449-409d-a5c0-db87474a54ab', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:51:19.840'),
('7ab64953-496f-4656-883d-a00aa93ca95e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:31:05.072'),
('7ae420ed-5c29-402e-94b3-772d9b435a1f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:18:20.452'),
('7b1b9221-9453-44d3-bf79-62c33bff2c58', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:02:02.030'),
('7b49ee3c-6b83-443e-8e99-9035f727e768', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:47:56.485'),
('7ba1c730-b9f2-4b2e-975a-422e341737a1', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:18:48.953'),
('7bbbf520-c21e-4263-bd22-2c5d8b2cd819', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:36:03.258'),
('7bd4c392-6ab7-48fc-b73a-2a262192097a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:14:42.844'),
('7bd9bf42-bdde-429e-9f43-00a556646d04', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:45:26.085'),
('7be585f4-137a-42a2-be30-9f1c2d2a1d27', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:49:12.178'),
('7bf1aea7-0b76-42fc-b574-f97a69787e2e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 10:03:54.052'),
('7c0980fe-c1d9-44be-86a2-ae5522617c4e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:49:25.206'),
('7c763834-04e1-41ea-afad-bb7bf1a5e907', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:22:26.813'),
('7cc0ff44-ed85-4432-a7c2-8b0003162bab', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:45:50.898'),
('7d4f9dd7-b8e2-4e89-a526-c24a75b68efb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:09:11.183'),
('7d8c3a55-fc8d-4672-bc7c-8a2ad237b66b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:28:44.373'),
('7d9e8de1-b3ce-41f7-ad4e-99eb0076812a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:03:38.426'),
('7dde6537-b3e5-4c3a-b226-ce2e8670558e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:53:29.099'),
('7dfce94e-73c6-4454-935c-f83b93df53c9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:00:02.064'),
('7e13abf1-6323-4f02-a6d3-3b63da076c02', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:26:40.979'),
('7f115c06-4536-4a2a-b301-94af3bf1bb95', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:22:03.340'),
('7f246158-9a18-4faa-9546-1d648d5c5425', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:24:00.256'),
('7f2f61ef-bb20-4dc1-9b73-16c3b845e96f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:54:34.053'),
('7f71fb27-8fb0-4ef0-be30-0f437cf7d3f8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:26:44.261'),
('801462f1-a6df-4ac6-9fed-fd97f43131d7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:52:29.098'),
('805aceff-9537-4339-a153-8ebfc71265ac', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:59:01.107'),
('80648488-db97-4705-9983-3912b1fc83db', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:24:22.430'),
('80cad956-00b9-467e-a3d7-45537c07d4e0', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:03:28.181'),
('811ef7f0-5733-40b9-b8a5-c5c8031184b4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:40:25.546'),
('81501309-1ed8-46d0-94b8-272062d4299d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:45:44.046'),
('81789dcc-5767-4c0c-9ff2-a756d95c3ddb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:13:16.772'),
('8190bca2-ae92-4e54-8a14-8cd3067b77e8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:29:42.924'),
('81a53e19-6b16-4364-94d6-10e0b2c1fbf0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:49:21.507'),
('81c317b0-0373-4bbb-a663-a7e903596463', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:51:38.145'),
('81c99a94-d26e-434e-9d6d-51779cb7b317', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:21:56.277'),
('81e82598-198c-4fc3-a25d-58f1439b78ea', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:40:41.110'),
('827a277c-6df3-419c-8c9d-1acf21f68223', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:01:58.327'),
('8291c509-9f53-494e-b24d-8091b46ab152', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:51:06.329'),
('8297cb23-5fc1-4d64-8af2-5bd37464f3d7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 06:01:29.698'),
('82994a46-93f9-47c3-8447-ef7a49653974', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:41:35.546'),
('82baa599-933e-476e-aa2f-cbbe6d43bf0c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:16:53.036'),
('8323844f-38cc-4b62-aa27-a2b2f6779970', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:33:03.084'),
('83364088-f9a6-45e2-819e-bbffd0baab9a', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:17:29.070'),
('834c8a82-fa7d-45a3-a568-bcb72345bf3b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:38:43.290'),
('834da943-cbbf-4288-a026-ec7dc17acf0a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:27:23.560'),
('83a332a6-82a6-4c09-a134-397beea7a76c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:36:23.203'),
('8436a1e9-1f49-4dae-87df-2e05c6dea8b5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:24:19.132'),
('8474a648-6f5b-446f-875b-60fa7378e343', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:38:22.086'),
('84f22e65-1eb5-4de3-a234-313ea890f1d9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:43:39.094'),
('84f5751b-2f0b-444d-867e-84e95a4564cc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:37:26.019'),
('8506e7d2-3156-4464-bcc6-0837faf91f5f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:42:02.384'),
('8539530b-958c-40a9-9bce-e4260605b6ea', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:10:47.951'),
('85a4a94e-e7a4-48d6-8c89-6925573da0a2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:51:50.993'),
('86464444-9178-416e-b03e-bc3281489f52', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:09:14.808'),
('865fdf39-1ec9-4fd9-a20d-001451e80d44', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:20:35.174'),
('868198ca-7015-4c5d-b0e8-bc255cfe12e0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:27:41.633'),
('86e1c31b-a51f-45f5-b407-78d79aa413be', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:49:01.095'),
('871cff7d-4ff7-42dd-bfec-0a250dfcbbd2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:54:20.069'),
('871de106-92f1-4dd2-a73e-a82dc328bedb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:51:25.243'),
('873e33d8-de25-4623-8487-768404764a9d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 10:04:54.055'),
('87cd0b43-2b93-49d8-8259-d4fc21ad01d7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:29:03.437'),
('88416b25-ecb6-43e7-9729-9da3c3935918', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:59:12.932'),
('8874ed7e-403b-4698-bd13-d47c39fef9ed', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:17:35.170'),
('8882b4d7-1e02-4e6d-ac14-0362dc38d99e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:36:50.961'),
('891d5014-3e1e-47f3-83e7-62b641acb309', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:08:14.517'),
('8938aca3-d75e-4f9a-9e69-b0f6e9430f82', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:01:27.495'),
('89df10b8-2067-4c84-8519-2e6843fc6af9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:00:20.353'),
('8a3d7588-4156-481b-9c9e-7c6c81f49e5f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:36:02.550'),
('8a6cf4c1-2f50-480d-8b98-c0ebd511f86a', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:44:35.750'),
('8a6e1c76-f912-4925-b5d6-8e165a9f3d7e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:35:22.149'),
('8aa84b2e-b5e1-4859-88ce-f8bf447b6026', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:55:58.826'),
('8ac32dff-57e2-4dda-b5e6-29fa8da4a02f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:56:15.264'),
('8af021d8-2f4a-4638-b4c9-4c1c2a0431e6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:25:34.493'),
('8b172ea1-9045-4241-8a0d-2814fc9672f8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:11:10.865'),
('8b5d8699-221b-49e1-985b-80cda64849af', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:55:58.810'),
('8c92aee7-d9f0-4633-93f8-f7651399701b', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:12:28.517'),
('8dd03891-03f0-48fd-ad56-a487186a7922', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:58:22.952'),
('8e64a0e7-c74f-45ac-bc9d-527cb61b06d6', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:19:21.246'),
('8e98eef7-2e6c-46f0-9467-a2ef006068ec', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:12:45.482'),
('8f053491-e05c-4986-81d8-7d602daf319c', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:41:01.023'),
('8f0a6c75-c64d-47d1-81d2-aeb9bf90d7c6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 06:03:07.300'),
('8f4351ec-0bb2-49f2-806e-f12c1f88a8c7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:58:02.062'),
('8f75380c-2d4b-4799-8e8a-adcb229ebbe7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:15:42.434'),
('90ecaa52-fc9b-4af9-85d7-efe38e2b802f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:10:02.031'),
('90eed499-2d86-44b4-9738-f78d212e38af', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:39:03.160'),
('919fc928-fc41-4518-b02f-fc4a05b60079', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:06:52.169'),
('922445cc-6c1d-45a4-b483-7050f9030a89', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:17:01.902'),
('93230446-bc55-432e-afc6-5a8f56392e71', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:34:32.245'),
('93b01bed-4711-4923-8147-d073154d109e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:49:34.142'),
('93b42930-04d5-4682-b973-7b39ffaaa8a6', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:50:32.971'),
('93b6e740-dd17-4120-bd6e-b1038b8a1193', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:47:01.316'),
('93ffde77-7885-4eff-81a7-a5b6704c9121', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:30:25.795'),
('9509ce8d-b75f-42e0-b9b1-0ca46644f771', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:55:15.335'),
('955091b8-88e3-47bd-814b-d7f58fd9944b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:17:02.049'),
('96075fce-089d-4458-b788-75d6192af5c6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:08:09.984'),
('960d13b1-ce92-4cd9-84d0-80357b618be3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:25:40.995'),
('961f87ee-885e-4d71-a067-e0763fd382ac', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 10:06:31.378'),
('96a7325f-f2ea-43d7-ab26-b87ca8e08bf7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:53:06.370'),
('96c8b39d-26c1-4bfe-9ade-1a17bc5b6fe6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:11:44.561'),
('96e02042-324d-40f9-8c05-c326227ee816', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:17:43.130'),
('971241de-0432-4bd0-b402-d410f060ade7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:21:45.034'),
('976f9648-436b-4cd6-ad71-f1d81ba30446', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:09:57.464'),
('987a4e0a-9c91-4e78-8630-59ff11b61ff3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:22:44.050'),
('98a26608-43df-4e72-bdf6-8f193a805429', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:24:41.825'),
('98a90484-d9b6-4572-88cd-9d39bfa6bff8', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:00:13.140'),
('98bd00cc-f5d7-45eb-9284-cf48f10f00bd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:13:20.932'),
('98dc1de1-d4fb-4f4f-bdf8-dd185ca2a784', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:27:23.559'),
('9987d982-9f5f-4c75-a1f7-424d1f7e5cc8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:25:19.482'),
('99dafe5a-e4d5-4b24-b4d6-1c2fb2afbfb1', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:07:28.116'),
('9a1c87db-ace2-4c57-b0f0-539f395633d3', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:01:13.757'),
('9a1d99d4-123f-4cd3-b4d0-f1a9c916f246', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:09:02.069'),
('9a3d0750-24b1-4c93-8e81-d0b5afd818bc', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:54:09.463'),
('9a520ec1-6240-42c0-b086-76a65759eae0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:12:18.443'),
('9b00060c-6834-4339-8856-a8fcbe6d6006', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:08:28.137'),
('9b89e40f-71d7-4193-8549-519d1a7b0881', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:43:01.073'),
('9be52a50-3e21-4f6b-b781-615f3accfc0d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:58:22.472'),
('9c3013aa-45b5-40ea-8711-018032b7a2fd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:22:17.621'),
('9c40d3e1-a7f6-46b4-af7b-480575968377', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:31:47.854'),
('9c69d8dc-d019-4bfe-9cbb-3d0046c9edd1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:33:52.115'),
('9c754c75-c5bb-4d67-9f9e-745f87be03c2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:26:43.110'),
('9ce03b39-cb6a-45e0-9170-f60197941bfe', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:31:00.131'),
('9cfdca17-e8e4-41aa-87f7-3a544d567b1f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:49:50.892'),
('9d380f0e-749a-4541-8f20-d776efaeedd8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:23:39.528'),
('9d9d6908-dbc8-43bb-bd52-65221d2f9532', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:57:33.727'),
('9db69cc0-46b0-446f-9cec-e20bbe0d275b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:06:05.028'),
('9ddc49f3-0a44-448f-9323-388cd95493d7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:50:56.614'),
('9de3d78e-4384-4713-b63d-d97311e7a023', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:13:01.555'),
('9df20d26-a446-4412-8029-31eb04774de3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:13:20.931'),
('9e14a082-fd61-431a-a3c2-49c74e4c341e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:04:05.422'),
('9e1622ac-fa9d-4fe9-8cef-7dd6db37435e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:59:20.247'),
('9e30d047-709d-4863-a2f6-74ac79a630f1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 06:03:07.295'),
('9e7f4b48-a0c9-44b8-9f69-f1c27e3f7cbc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:59:25.074'),
('9f04a131-04c6-41bc-905f-84124a39cd0d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:40:56.081'),
('9f1c4202-6b5c-4798-8131-f422e659e879', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:39:02.385'),
('9f7a58f7-ac96-407c-a494-a31202f239fd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:13:52.595'),
('9f7a8aa7-2ead-423d-a436-6604ed0400be', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:54:01.740'),
('9fce4041-0def-45d2-828b-9d65a156fc3b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:13:14.861'),
('9fe2cbb6-8234-445c-8652-e451c50601e5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:29:32.587'),
('9fef894e-a299-47e0-993e-5a8ad98936c7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:57:56.288'),
('9ffa765d-35dd-497f-b8e8-49796a43506c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:48:06.461'),
('a05c7a00-535f-43a2-8ff9-d3a549e59f77', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:42:26.008'),
('a067df8a-6ef9-4361-91a2-5347751003d6', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:56:52.520'),
('a0a016c4-a9a9-4067-8817-4fc38b76ce74', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:50:22.314'),
('a0d20d5a-5c2c-40f1-b2d2-230dcfb110d6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:47:42.171'),
('a0eeac42-dd83-4081-bb20-fe6f9b64e997', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:35:05.106'),
('a13af200-a5ed-4377-85fd-7ebf608839d3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:35:56.060'),
('a166621f-3086-4f35-9a13-f559f09c3b04', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:23:56.135');
INSERT INTO `location_logs` (`id`, `employeeId`, `organizationId`, `latitude`, `longitude`, `accuracy`, `source`, `createdAt`) VALUES
('a1b93197-761b-4c53-91e5-80a311b00cd0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:39:22.180'),
('a1bc7a14-40e3-4309-877b-0fbc69243ae7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:27:54.153'),
('a1c53005-d7f6-4cad-a355-2a58ec01957c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:51:54.599'),
('a1cdfdc3-a08c-48be-abc4-b39fcde6b5ec', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:12:44.156'),
('a21d3ec1-74d6-41f6-817f-ee29898b2fbc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:34:44.478'),
('a2697763-e988-4299-929b-14e78db2cd69', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:31:43.981'),
('a31fbd13-7948-4950-afcb-55b6911b9588', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:51:33.025'),
('a32f70bd-f817-4b3a-8ae1-30b33957efcd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:27:04.081'),
('a395dd48-b77e-48ba-b579-25916f5f4a11', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:50:01.293'),
('a3bc246f-0f11-41e5-8293-fa1a6d91aa3a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:25:02.169'),
('a3be0a76-5667-4214-8a6f-b9eddb328aaa', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:48:28.197'),
('a42cc465-2c12-46a7-bee9-f3d911bc0be1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:31:56.231'),
('a4857db7-4ac0-4a52-a66c-1caafc714350', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:25:51.630'),
('a54898f0-e3fd-477b-80fe-93fac7453d7f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:45:33.527'),
('a5677c42-9f6e-4fea-8471-f9a6f3df72a1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:40:14.400'),
('a5b60d9b-d285-4195-9b19-e4c3cdeaf6b7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:46:11.797'),
('a5d0c145-807a-4881-9086-9485b26ce2f6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:57:54.290'),
('a6188ab3-5a12-44a1-af36-afb45ba39311', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:28:05.489'),
('a6410369-3a7f-437d-873a-bd2e7a211152', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:21:43.214'),
('a6654c80-1f81-4365-8c3f-8c4f7c0333c6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:43:02.725'),
('a69e5dee-375a-490d-93b9-2aa98b4c726f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:29:08.110'),
('a6fdc232-15ba-472c-b5b8-bf3006ec1291', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:22:43.261'),
('a6fff5fa-f21b-428d-9358-3e2695e03fa1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:51:24.959'),
('a724ddd5-6d15-4adf-98ed-bae1b819a65b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:20:32.958'),
('a72e6026-7dbb-47e1-8dcb-5e20fa29ce0f', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:55:09.091'),
('a78b86b2-c6f0-4dc8-8dc5-df0b4d636c66', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:52:51.530'),
('a7e5926c-4bcf-41c4-9db6-dbb268792cd6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:53:22.267'),
('a7e8ac81-5165-4b61-8e06-e4ea383a9e2a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:55:19.772'),
('a831d97b-1488-48fd-8017-8dae73afa253', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:35:22.151'),
('a8aa0554-5648-43b8-a49c-0c4d42006404', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:14:44.994'),
('a8d053b5-6a4a-47ab-bd77-f9eb0cd698bf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:31:09.903'),
('a8d1cbc0-51e7-41dd-ac7b-c83fd6c352c6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:52:50.924'),
('a95ff3fa-e602-4cba-8de8-f7afa2e85101', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:25:22.128'),
('a9615efb-7a53-4d28-aef3-64f2b8c53fd2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:25:27.439'),
('a9c1eefe-b001-4175-85bc-cc708acca01e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:57:22.157'),
('aa8b9a05-422b-471a-b475-61a72d585741', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:09:14.807'),
('ab5d09ca-c2cc-4039-a54a-c7c092178d18', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:43:29.003'),
('abccdec0-36f9-4ae4-90db-ceedf856ec79', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:38:38.173'),
('ac122c3b-0bbc-4063-9432-b04f416c1bc9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:21:02.015'),
('ac4d8f5b-d8b4-4b28-b583-1784556c7422', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:22:56.183'),
('ac4f02dd-42a6-4ec6-bb78-290cc9f1eb3a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:25:00.180'),
('ac82e91b-0b0e-4690-baab-9355790302d4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:33:03.308'),
('ace2fed6-df83-4e1a-a21d-f9bc4736027e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:32:44.234'),
('ace4f514-0d51-43f9-b654-4af96b5034b0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 14:01:17.886'),
('acf60adb-0280-4816-8c86-0785b42159c0', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:01:07.245'),
('ad26d0d2-b460-45c1-bf6a-3a6f6e1abd2f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:46:25.310'),
('ad3e255c-6ff9-410f-bee2-da56bb8692ce', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:12:11.202'),
('ad4195b3-0c93-40bb-8385-b46d75ff1ef4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:02:02.466'),
('ad8d78a1-2e0d-4c7f-b9fd-e52b1871ef8b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:48:06.459'),
('ade4f944-8c71-4d4a-b4a6-34a0355266aa', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:16:44.156'),
('ade5f291-534b-40ac-bb6b-04a4f038ca25', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:42:03.351'),
('adf0956e-2233-4fad-bde4-30003e6e1e64', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:35:51.021'),
('ae09a80b-059d-42ea-8d6f-b26f17e55f5c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:54:54.682'),
('ae5a0407-9fab-4a61-9a9b-c11525fa5318', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:20:56.356'),
('ae69a677-8abc-4a45-8ff1-7a1178ec2085', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:05:11.530'),
('ae810f83-c104-4581-9163-a5ab7e36c8d2', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:45:01.338'),
('ae89f696-7cb3-44d8-aba1-d4c13276c082', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:20:17.052'),
('aeaa3596-0c39-4145-907c-d7bd0baf6b87', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:23:22.496'),
('af2c8f61-8af2-4f1e-b501-abbd69d01b85', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:19:01.857'),
('af9acede-d354-40ba-a0d8-f8bb8f1b9ddb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:46:42.504'),
('afc70a65-b2d1-4bdc-b9f2-f3e322ce5c89', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:33:44.041'),
('b05c0839-df58-481a-a592-de2dc7bd431c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:09:16.982'),
('b0685715-676e-42b1-b058-c265f4ad0e8d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:14:01.674'),
('b07aa65e-b4f8-4fc5-aed4-195ff88658fa', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:47:37.251'),
('b121b98f-9a54-4b3c-91ee-b5782739774c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:49:23.207'),
('b12a0ff0-580c-4ce2-a99b-c4738829e79a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:52:20.697'),
('b167385d-1e7f-4d09-b21b-fc1bb964a333', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:58:52.186'),
('b177dcf5-6f3b-467b-8a84-dbbedcba6ad9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:20:56.498'),
('b1cf724e-e4d1-4806-86d1-4f3901852b42', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:28:43.128'),
('b24fc6b6-e7be-4c01-9303-ed975a5b4c51', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:11:04.023'),
('b31fa654-06da-4619-9f48-14cc0b925680', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:17:51.178'),
('b366fda8-a876-480a-b45c-73e33e54e760', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:39:50.919'),
('b3737ef7-1a20-45ab-a2f5-8ba7715afef0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:37:37.766'),
('b3930d0d-f2bb-4d78-b94c-a24aad7895f9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:47:25.176'),
('b3bad5f0-1e98-4346-996e-3e8ac447f731', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:03:02.167'),
('b3c6e550-1018-4609-abb3-0e742b9f2fe6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:18:01.485'),
('b4025bc7-aa32-4804-9511-51552ad9a5bd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:13:13.140'),
('b4421b9c-f347-489d-9d16-2859394ce83c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:03:02.083'),
('b4545e6f-514d-4aa1-a5b9-7858df4bbe0d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:22:35.134'),
('b4f98e02-4d28-4277-aa04-fd1f2e4dd74e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:34:32.246'),
('b51829c3-4ac0-4baa-81b0-ba5428122752', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:58:56.087'),
('b53ca533-887d-4347-b968-09d63201aaaf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:18:02.562'),
('b561a551-166f-4af7-9c50-b5d1b4681936', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:34:48.973'),
('b5bf7473-294e-4a36-a84a-e9dd6c222bf2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:32:09.551'),
('b64fea11-7814-4a14-83e9-74d16d2ec84a', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:41:29.719'),
('b66e61bf-b254-44a7-b56c-ad578245b20e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 10:00:54.040'),
('b6f310e4-e78b-46ec-bb66-cb6a7ea28ed7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:29:44.181'),
('b702379b-df73-49de-9a99-f1aaa77944a4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:21:35.165'),
('b703fef1-4589-45a2-96b4-2d67c9cf9b02', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:24:35.006'),
('b72ca561-cd84-4cf5-ba72-8083cde52086', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:11:13.282'),
('b74d33e6-258d-4a9a-8022-d8b956705be6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:35:02.695'),
('b7814676-ddd0-4f0b-9ae8-91b8e22c5d87', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:08:02.427'),
('b7ce5279-4b9b-4aa8-8804-c6dba850f5a3', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:31:22.187'),
('b7fe8383-5741-48b3-9346-81c5e3d12dcd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:35:56.097'),
('b813f613-58e3-46a3-bcb4-f0003defc159', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:46:21.166'),
('b81b4a43-3f9d-4bcb-8e72-7630bc10c65a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:46:01.525'),
('b8813bf9-80fc-4d49-ab1a-d7111316a4ae', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:29:43.158'),
('b993e6ed-45a4-4860-80da-304aa479bcdb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:52:51.533'),
('b9d10e68-fbf5-476d-b03e-79009a8d0f2a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:31:19.963'),
('ba0afadb-af9c-4448-9f4b-2e8f05abeed5', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:20:21.325'),
('ba3be4eb-8927-46af-a47c-4f2cbd6e4f80', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:37:01.019'),
('ba6e31a4-c46d-4f01-8fbf-de543f37c18e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:12:02.016'),
('ba794b2d-58a5-4652-be32-80d4f151403d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:44:22.754'),
('bab0925d-d2c2-4f40-9b54-29bb5423db51', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:22:41.564'),
('bb06c1af-e7bb-4448-ac9e-1d058c19e871', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:13:16.693'),
('bb413ff5-1658-4ec6-9cec-78be1ae82a26', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:26:48.547'),
('bb554479-6b9a-4c06-9af7-b6eed8073a9b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:39:43.311'),
('bb6320af-8c4e-4baa-b87b-16e434c2fabe', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:10:47.952'),
('bc09737a-824c-493e-946c-2920f346bc1b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:49:06.667'),
('bc288e87-7ad6-41b2-9890-66358e43977b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:34:05.203'),
('bc37eed5-fe5c-4cd8-ab0c-28a080d9c773', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:19:21.244'),
('bc49a46e-bec4-4fd7-adf6-77d62e84f2d9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:03:05.240'),
('bc892b61-00ab-45a1-aeb6-d509bc9c47b7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:36:12.906'),
('bc9d3d34-5c0d-423a-aef2-7497d99da5a7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:58:22.875'),
('bd5abd00-f8ed-4dbf-88aa-a4b4665f5b4c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:46:34.144'),
('bd61d1bd-7b5c-4ded-ad24-bf0a30ec54a8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:28:09.810'),
('bdac6b94-aeae-4356-b654-24ce5be5f52b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:41:22.686'),
('bdc5ff31-ff24-4c52-b29e-96867db659e1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:45:02.041'),
('bedf51b0-43a5-4ffa-ba4d-7405afe7d5d6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:29:00.210'),
('bf1bde50-3728-43a6-b188-86cf96755800', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:17:18.961'),
('bf22bf0e-e17a-4821-9f5f-10cce8677829', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:03:22.168'),
('bf9b8e6d-6bc5-4413-813d-f151cd507a5a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:52:22.888'),
('c0283217-7992-4ae6-a65a-08e987914af0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:12:13.108'),
('c0d8c514-8b2f-494c-84e7-ef5bf4ceb971', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:24:02.073'),
('c124dd1a-6140-43f8-a201-b5de020522e3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:53:34.091'),
('c13e07fc-ae5c-402a-a751-3cdd30f07446', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:25:43.117'),
('c1e530da-882a-433b-a066-3b612e337dd2', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:59:33.243'),
('c1e8f19e-2f95-4376-9605-deaeb613e081', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:27:44.257'),
('c25a7d5b-afab-4131-bbd0-e473d65c236e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:41:02.665'),
('c2b748c2-3928-4126-9cd3-64eed234240f', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:20:21.327'),
('c2d4f98f-be1b-43c9-8a01-d38c2fbc9900', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:27:48.998'),
('c317ff79-53eb-44fa-8371-a150d6a3651c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:30:43.978'),
('c341c7f6-f5e5-4ab7-b486-5fb655093678', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:48:12.190'),
('c3665793-893d-4001-a6ca-3876d84531e1', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:45:23.776'),
('c3be0d99-1344-4f22-94b1-3b4cda4eac27', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:40:01.053'),
('c3c75ffb-631c-441a-91b4-ae966af9bcca', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:04:28.036'),
('c3f74faf-6333-42e9-8b93-e55a72a8cfb9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:52:56.415'),
('c41e797f-c2a6-4c77-9b9a-4b3d7c3c8dd8', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:21:21.408'),
('c4893e06-55b6-4ebb-9d95-4337577d50f0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:04:38.380'),
('c4c38545-167e-45c3-9b42-4c29b4968ddb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:29:28.873'),
('c4ea73a3-bbf0-4a8e-9058-d1843005d585', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:38:01.007'),
('c50f3161-2bea-41f8-97ed-a954a6cb1bc8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:31:47.853'),
('c53fb5f8-21de-4d85-8295-8ba3d8d0fc06', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:36:05.236'),
('c5ce5313-8282-4097-92d3-0a6d2073f451', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:41:03.411'),
('c5f7a1fa-3fd5-416e-af95-229d690e9fea', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:57:56.183'),
('c61b21fa-2ac5-41e8-bfd6-fe33931a73e9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:53:55.850'),
('c660252d-12a1-46f9-b49d-7f85eff3ba35', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:55:22.867'),
('c68e1741-19c4-4f8d-8280-99ad57066931', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:59:53.245'),
('c7437782-7c84-40e1-b184-62b2cea911dc', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:13:28.732'),
('c77f0154-6da6-468a-a94e-f78dd9b00a14', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:29:22.421'),
('c7cd75bf-0bda-4d01-b313-038be82fbd3b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:18:45.887'),
('c86c778d-e902-46f7-baec-234ffc31eeba', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:41:02.670'),
('c8a7d81a-6b79-49e2-a5a4-b434bd3392c3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:15:11.125'),
('c8caf047-a755-4ee7-b1c1-9f948ce36eba', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:08:15.135'),
('c956af6f-943d-4aea-845d-12e40800a130', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:05:05.080'),
('c9e9b2b0-cf0c-45c4-a97b-8dbd04a58aea', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:20:56.499'),
('c9ec3a29-499d-49f5-919d-4d90de9e83a2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:58:03.054'),
('c9f6b79f-a31e-4a76-a7af-f32f2a7fe56c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:23:39.527'),
('ca7f28ef-a970-4b31-bd23-cc597a6917a8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:34:44.162'),
('ca9857b9-ecf5-4858-be18-f3c8935b1f80', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 12:48:21.346'),
('cb173797-198e-4864-a867-2c4fe2284f1e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:35:44.951'),
('cb9184a4-5d91-45d8-916e-a20dbd8526b6', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:03:28.181'),
('cb92e61c-525b-445d-a135-66cd076ab00e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:52:20.681'),
('cbc5d024-2fcd-4c1d-b202-1b83967f7310', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:27:15.828'),
('cc152182-273e-43d9-866a-fd31cd0c09af', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:27:56.179'),
('cc30b47a-9540-47ec-aa39-b8773049036f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:52:06.409'),
('cd58fe5c-3148-4858-994e-4952c5b78e38', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:54:21.253'),
('cd95a5b6-76be-4139-8185-f295fa791d86', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:56:22.444'),
('ce850cb7-7ef6-4df4-ace7-6fa8c9e631ff', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:55:05.364'),
('ceaa822e-fc5f-43e0-a1c8-78b07b4a60f9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:44:44.431'),
('ceb72038-e86d-41dd-8ac5-a4355f28a988', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:17:51.145'),
('cf444ea4-fa17-452a-9b31-c36c6da633bb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:42:12.919'),
('cfecd879-2fb2-4efe-b7dd-65a2f68a7c5c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:38:33.794'),
('d0587ccf-3bac-4f46-8479-5d4285b9afb9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:21:44.130'),
('d082c8e0-9bf6-425c-b8ae-8bb47f174180', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:58:08.759'),
('d0a9485d-2869-410f-9329-fb68d0dc801b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:43:36.156'),
('d0f8431b-96f5-4999-a455-e19c39a3e859', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 05:54:06.389'),
('d1f80e07-aa8c-4c5c-be0d-19beaf66383c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:09:05.098'),
('d1fb6238-5b51-4023-b2aa-59b24c074b59', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:11:03.720'),
('d21da9dd-50cd-48a7-bfc6-752b0e77edd8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:09:10.746'),
('d2222b5f-6a11-473a-a8fd-902075dec1e6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:44:02.723'),
('d2390e10-1e2d-4d79-b4f7-3e4d6f59ae1b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:46:57.433'),
('d2906129-a3fc-46cb-95bb-3778e2421c1c', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:21:22.115'),
('d2a293b3-fcb7-4fd5-bafe-ae44f0e0f305', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:48:25.187'),
('d2e4ee6b-0cfd-4007-9b21-c51bd7182078', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:21:21.407'),
('d2e70c4a-09d8-4cc3-b69c-1f7b5fb50c54', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:40:50.820'),
('d3263afb-2fa7-4997-8ffe-9c23fcbeaed6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:04:14.356'),
('d34ba6cc-59b8-4ebe-83f5-b660937a3e23', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:28:25.503'),
('d3559636-6d02-402a-a5ac-0a2896e23b67', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:30:20.454'),
('d3c98544-7858-48d6-bd51-b8424d153597', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:14:44.557'),
('d3cc5bfd-8474-4258-95ce-bc195a6bbbd7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:42:02.376'),
('d3e387a3-3fff-4399-9a19-e30d2aeec884', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:22:17.618'),
('d4269382-afb7-4bd3-ba52-bea773b3a362', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:56:53.442'),
('d42e2256-c00d-4ecc-a08a-5dd0ef27f61d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:34:19.944'),
('d451e743-b097-44f2-b243-4b751e93efa3', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:06:28.135'),
('d4890b38-3a73-4571-b179-2c2c1aee97be', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:14:14.848'),
('d49d368c-3d4c-4aff-abc4-e6c69a8af17c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:18:35.193'),
('d4bc1842-3ef5-4db8-a658-65ac242701da', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:56:52.511'),
('d4e0babd-291b-4eda-b599-a02447990887', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:10:10.085'),
('d4f44b88-968a-49e7-919c-9cd7931cf959', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:23:35.192'),
('d5044aad-5cc7-492a-970a-c6854fb3cdbd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:33:05.180'),
('d5054b9d-79ac-4eca-a7b4-d0a09e0cebc2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:18:43.174'),
('d57ef824-1237-4a00-ba31-a6f5eb9765ec', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:14:29.182'),
('d5941fdb-4ee3-4fb8-9381-f7b26261f98f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:25:56.191'),
('d5da9965-1260-4c05-a754-d9a60b338cdf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:46:02.041'),
('d61d2dfc-0596-45b2-bd2a-bf99058d91ba', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:39:39.542'),
('d639a777-670b-48d1-8d23-3657616529ed', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:17:18.961'),
('d68ce010-e2e1-4e20-b6a2-172ad1513724', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:36:22.258'),
('d6dfb23b-8a89-46d7-8414-c3884c7abb6a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:04:14.349'),
('d74af9fa-16f8-4b43-b32b-ea137c5a32a6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:13:09.838'),
('d7812462-c414-4f2f-9f84-56b07f1de644', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:00:52.066'),
('d7f142f3-9b14-42ab-bfa8-fd2e8641f49d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:14:43.514'),
('d81cf50a-ad5f-4920-9ee4-42d4036174f7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:58:01.527'),
('d8443b54-7ead-4c36-bed3-e11c7a5b6b67', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:11:12.430'),
('d8ff8ff8-9743-4154-b2fd-bae6aa7defba', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:36:56.103'),
('d91f35eb-2e82-45e8-8ac6-66f2e98fc12c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:28:44.724'),
('d9cabc6a-bcc8-4088-9576-acac96871fb3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:51:28.586'),
('da670cc8-32c6-42c5-9906-df5ff5669a84', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:59:17.887'),
('da6daded-0045-480b-aa6c-d47c65648ad0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:45:36.186'),
('da82634d-0e7e-48df-b30d-24c853a42332', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:00:22.822'),
('dad7aaa2-fa75-4761-b628-eabc743f1a52', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:33:19.947'),
('db128c78-4b8c-4c9c-aaa7-daca5033e029', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:47:33.009'),
('db27b538-ca54-43f3-bc38-52dc52f87344', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:40:26.004'),
('db4e79f1-a048-4d87-b3ef-8a18758f2376', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:53:32.999'),
('db87ba8c-f7b2-4a33-ac69-ceb7731db343', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:50:25.429'),
('dbecc6d0-94ba-435f-968c-0bfcb631cdc3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:16:44.851'),
('dc2ab4f6-7140-494a-9e38-56e554952e99', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:13:02.181'),
('dc5f589b-978d-4575-a765-63d819c1a735', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:09:44.436'),
('dc65f155-ef70-4ec5-9e42-a8c28170ca55', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:05:15.211'),
('dc82c9c4-a289-4f25-8772-8c1a5f1ff436', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:14:05.040'),
('dc907015-22d8-4b9d-a09c-280764358a7e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:05:16.208'),
('dc9166df-f4a9-418e-a80f-4e636830f874', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:30:02.015'),
('dc9df7b0-13c8-408f-8930-44330a6c7630', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:12:22.774'),
('dccbe057-14ae-4a8a-94fa-c0d814af9cec', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:11:14.856'),
('dd35e164-1163-4d2e-ae85-e9cd80563787', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:58:01.527'),
('dd67f0b0-1309-44f1-b767-57942d213375', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:54:54.674'),
('ddedfcce-91fb-4f57-8843-70bbfb85371b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:49:16.290'),
('de37717b-440b-4a21-af88-5a257cd82219', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:30:18.393'),
('de44c7ea-3fa9-4ee9-a1c7-21d97734e501', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:54:33.023'),
('dec516aa-818f-4f7c-968b-a78dbad65fb6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:32:56.186'),
('ded2ecfb-44d7-4911-846a-4297eb93982b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:24:41.388'),
('df387d83-d719-4a2c-9d06-927d8f3f22e1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:31:26.175'),
('dfdc1d04-06f0-4528-bb46-57fdc14f8626', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:15:04.207'),
('dfea39b3-4e7f-4592-bf3d-334b98a6dc23', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:30:05.050'),
('e03a1ec8-c5c6-4611-b6ea-410869f97944', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:46:11.800'),
('e0868996-0007-4b56-803b-39b98c81cdb7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:58:22.953'),
('e0947a9c-2e8f-4518-bb94-69d14ce12656', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:48:34.988'),
('e0a8cff3-f0f9-474e-9834-234d452afea6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:57:01.693'),
('e0f0b029-fd29-4f7e-b705-37ed43db799a', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:27:54.924'),
('e164cde4-5de0-45e5-869e-c5202893ebdc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:54:44.484'),
('e17dd7e9-912c-404c-af96-c26ea2a5976f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 10:47:57.101'),
('e1ed6877-93bf-4de4-8823-631502aca722', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:08:04.932'),
('e23359a9-c2b2-4360-99df-22e9a6f90c8e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:47:15.505'),
('e243c148-5e97-4ae4-8d32-1a0d2619308e', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:46:33.222'),
('e263efae-c06d-4e1e-b2d8-74187e6c9dcd', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:59:33.241'),
('e2877238-7fc7-4aeb-89e6-e1c4e859ef45', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:29:44.183'),
('e301765c-87b8-4be3-b9db-f0a7afdedd9f', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:36:22.286'),
('e3792f71-14e2-493c-95da-a8d331a6d0c3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:01:02.073'),
('e3c762cc-3198-4133-8dd2-31923824afe9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:30:03.333'),
('e3e23d98-ff28-4d96-88af-bbe32bae2fbb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:07:16.067'),
('e3f26aa6-63e1-4d6c-949c-b073570d2974', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:35:35.187'),
('e406c873-8797-4049-9164-4323aca17b88', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:26:20.620'),
('e4dcde33-a2f6-4996-a330-851a1364a7a5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:39:30.401'),
('e567a4f3-ece9-4b59-91d9-1001b7583c91', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:10:12.022'),
('e56ad7a2-6b8e-4b6e-93c2-6235a56a1738', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:42:35.983'),
('e587080e-a846-437d-b845-25af451412fe', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:35:01.549'),
('e6a2ec6f-b24a-416c-a7a0-3286496deba7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:37:43.304'),
('e6b7c624-2a8f-49c2-8781-2fc3890eb4cd', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:17:08.900'),
('e71e681d-d185-4f3c-8ac9-8535111cb55a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:39:26.119'),
('e721ef8c-cc3e-4db5-9016-986351436dd6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:28:20.433'),
('e758c957-4a76-4df1-b27e-c009ccf84dd5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:13:45.428'),
('e76d3164-b398-4b34-afc3-aecd1187e28d', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:45:54.796'),
('e80af407-7f9d-4d45-a768-940c64194be5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:25:43.674'),
('e827dd1d-f5ae-41a2-86fd-ebf5212d07f8', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:32:07.667'),
('e8963347-3cc3-42b5-a139-6dff80cd02c4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:57:21.298'),
('e8e02742-a412-452e-9d16-ca1322c3aa14', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 09:54:09.464'),
('e91b16a3-7bf9-43d2-b926-a9917abf96c5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:29:56.161'),
('e94cda77-e140-4698-b94b-b6f15a38b8d7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:59:29.205'),
('e9a6e25e-27ac-49ea-afb8-2a812a9ffc27', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:17:08.897'),
('e9d8b5dd-4426-49b5-bcc4-62dd7a101a7a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:53:19.861'),
('ea2498ae-fbdf-4207-a59c-939fd79a51df', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:06:16.045'),
('ea509303-e6ab-4ead-9cfc-11e97f678759', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:31:22.398'),
('ea8fc486-d38f-452f-b0bd-b7cb1249405b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:07:05.264'),
('eac8a552-d86c-42dc-8a15-80fbda90da37', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:00:56.076'),
('eb363e13-7eb4-45e1-b15d-0173788ef42a', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:48:28.191'),
('ebad4f03-6112-47e5-abf6-30230fb5f4cc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:59:54.536'),
('ebb702da-a45c-43f2-b5a1-c38c9148de26', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:06:22.183'),
('ebce7668-17b1-4d29-967b-34a37cd73293', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:33:48.671'),
('ec5d70a6-00f0-493b-9d7f-ec3a3aceec2c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:42:42.668'),
('ec67760a-ec86-4885-9e10-ef442ee3d205', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:59:54.575'),
('ecc39415-d65a-4ab1-9994-0019809351b6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:22:13.585'),
('ed334df4-5e72-4d98-a544-ee5872d1c9e7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:29:47.033'),
('ed386e12-4a08-4d61-a490-d6a196b08534', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:33:56.174'),
('ed74a243-1d20-4503-9b65-b8a804097496', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:29:28.770'),
('edb07c9b-0cc6-461c-a5e0-81dc2465075e', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:38:50.071'),
('edcb6b89-536d-4a04-ba9e-3728e5131bd4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:31:52.470'),
('ee015520-5e1d-45a8-9769-afad411c6597', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:56:22.394'),
('ee13e99e-7727-4000-8048-b43366c7fd11', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:46:00.273'),
('ee1e5950-fc0c-4d9e-972f-3f654b28b032', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:02:52.160'),
('ee72e36d-6b10-4362-b3fc-ef0f1ccaee59', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:20:03.299'),
('ee9046c2-0d57-4785-a003-cd9cacd08949', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:56:19.815'),
('ee97a625-ca4f-4144-a80c-df96c08fbd2d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 05:45:25.298'),
('eea86aa2-5964-4e87-af1a-304dd11606bc', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:26:48.546'),
('eed0e1ff-972a-4d42-9c20-c7f8024c0bd5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:56:22.132'),
('eef61f5f-4271-4b01-a42c-3cf7792748a2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:22:13.591'),
('ef26630b-015b-45bf-9640-eb23b7abf9e0', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:26:22.270'),
('ef9660c2-64aa-4677-9a4e-c28e88351c73', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:24:56.096'),
('efddd215-fae8-4c24-8de0-f7656cd09fa4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:00:25.813'),
('f017cd4b-4eb4-4bfc-87af-47d50f8293ca', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:54:44.483'),
('f0298ec8-e6de-4e2c-acce-2fe7a0046c1c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:42:56.125'),
('f096e11c-8970-4a41-80b7-cf5716b82da5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:57:02.089');
INSERT INTO `location_logs` (`id`, `employeeId`, `organizationId`, `latitude`, `longitude`, `accuracy`, `source`, `createdAt`) VALUES
('f0c9d07d-d471-4d14-867d-8d84e8d710a7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:44:12.933'),
('f12186ac-76aa-4a3c-95cf-e065a585fac4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:22:00.301'),
('f145fcdd-5383-47f9-bf83-8b3c070d9dff', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:47:15.502'),
('f1811ac1-6d4f-4dbf-b00b-91e029b9c7e7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:02:01.958'),
('f19cdd3c-296f-4ab1-976f-3f5aa432bc43', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:48:32.956'),
('f226b439-2c42-4366-984d-3b2fac5cc812', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:31:47.851'),
('f273528a-ee47-4378-98d9-f709be8fe1e5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:51:24.958'),
('f2cc2e83-785d-4ba6-853b-8249a82216d3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:45:19.162'),
('f2e7336b-523b-4e45-8cd6-63d05d2ff641', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:11:10.756'),
('f3018d29-433c-4b4f-9791-6d51d7ccd126', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:24:07.795'),
('f31c5806-91dc-4c7a-b740-640e45033c67', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:52:19.805'),
('f3389260-8038-4c3d-b35f-fd88c6062396', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:36:36.207'),
('f4350004-8ac9-46d5-80a6-fdf616d076f9', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:39:03.400'),
('f46a555b-eb5c-4e2e-92a5-7b01f9b334d4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:11:43.417'),
('f488b8f2-5cbe-4406-9204-c8a184b4ccf7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:09:44.438'),
('f49fa50d-d926-438b-a808-28ee643cc2d0', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 09:27:51.287'),
('f4b4b547-6762-40d2-b48c-872662e77748', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:28:56.189'),
('f4ba92b2-3341-46f1-98a3-48316b2e626f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:19:43.126'),
('f4bc9683-97e7-4373-907d-da3ba9b50ef2', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:46:00.272'),
('f4d4b35f-a316-4ea9-8294-f155fc2a5c0f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 07:13:22.775'),
('f5520c72-371d-4055-ba55-bb8345915cdf', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:45:19.148'),
('f5929e81-ba7c-43af-85e0-2863d569be1d', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:12:28.526'),
('f5b75269-90b3-40ba-a2cf-a7970daa4ea6', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 10:06:31.374'),
('f5caa2b8-4988-4e56-bdaa-daa60aa90fa7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:56:48.056'),
('f5eec743-c460-40df-be68-dd365eab209f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:05:56.085'),
('f5f984d1-ec86-40df-a615-c061046878de', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 11:48:23.322'),
('f63fba91-508e-4a7d-9bc0-88626da0e3d7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:31:57.458'),
('f64cb6fa-3926-4013-bd80-0b4b7b39609c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:08:09.982'),
('f6536b38-852d-431b-9d03-98f9196111d4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 13:24:35.201'),
('f6f5ee39-5868-4f46-ac38-fa6e55770301', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:01:56.089'),
('f744dd88-0242-43a4-a20b-7bf58c6bf939', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:28:09.809'),
('f7c3a410-b535-4b2b-a87a-497cf61b8fa7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:46:12.673'),
('f82233e8-d298-4a32-b5e0-eaccdc86a5f3', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:05:02.048'),
('f86ead58-2b70-4707-9c43-c4e58a247f9e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:20:56.352'),
('f89fd093-3840-403c-a1af-0ce4310eb30e', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 12:41:56.121'),
('f8da05a4-ab26-460a-a3be-5644deb448f0', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 11:42:29.403'),
('f9a69b43-779b-49ad-a433-b2d4be0daeb5', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:56:22.402'),
('f9bafc83-4029-49e0-a3a2-04b2654512d7', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6983, 75.8656, 6123, 'Browser', '2026-03-30 07:28:21.436'),
('f9bddc14-086c-4019-9609-7b6890073604', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:44:01.173'),
('f9df8e75-9e8d-4cad-bf18-bcff54af99b8', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 06:28:41.208'),
('fa13e07b-2361-41b7-91f6-3eb5810090d1', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:56:04.077'),
('fa149750-13ec-47ee-8893-f3069f610e31', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:04:56.093'),
('fa645556-77c1-474d-b1ef-10d1a341f65d', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:47:34.361'),
('fa8e0ba8-9735-428b-b5cd-f8c6030d171b', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 08:33:01.053'),
('faa69184-e59e-46b0-971d-2cd4bae22d8c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 10:23:46.055'),
('fbcea4d8-daac-4716-8ae6-fd513d79aece', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 11:03:38.427'),
('fc2f505f-46ed-4f2c-99b0-48285406e7a4', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 07:33:47.436'),
('fc4148a4-5e26-466c-9a11-ff29b042a67b', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:29:57.103'),
('fc589c9e-1d2f-45cb-aa6e-cb93f3182f04', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:54:55.852'),
('fce44166-3a1b-45e0-bde1-3516f934ab46', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6947, 75.8581, 6440, 'Browser', '2026-03-28 13:49:01.325'),
('fd163767-a3bc-4d80-9c1e-ef0f60507a72', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:40:50.933'),
('fd7e0769-cb3d-4442-9908-0bc66cceeb1f', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 12:44:36.212'),
('ff8d4d9b-b4ce-4523-979b-d89d3dda331a', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.7022, 75.8611, 3984, 'Browser', '2026-04-01 09:40:43.358'),
('ffd71f6f-5723-4d6e-a2c7-544588d28a21', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6965, 75.8634, 4373, 'Browser', '2026-03-31 06:56:22.444'),
('ffec0aa0-92ef-4306-97db-dc003a0cb40c', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', 22.6988, 75.8611, 2000, 'Browser', '2026-03-30 13:57:17.942');

-- --------------------------------------------------------

--
-- Table structure for table `manual_time_entries`
--

CREATE TABLE `manual_time_entries` (
  `id` varchar(191) NOT NULL,
  `startTime` datetime(3) NOT NULL,
  `endTime` datetime(3) NOT NULL,
  `timezone` varchar(191) DEFAULT NULL,
  `type` varchar(191) NOT NULL,
  `duration` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

CREATE TABLE `organizations` (
  `id` varchar(191) NOT NULL,
  `legalName` varchar(191) NOT NULL,
  `workspaceId` varchar(191) NOT NULL,
  `industry` varchar(191) DEFAULT NULL,
  `organizationSize` varchar(191) DEFAULT NULL,
  `timeZone` varchar(191) NOT NULL DEFAULT 'UTC',
  `workStartTime` varchar(191) NOT NULL DEFAULT '09:00',
  `workEndTime` varchar(191) NOT NULL DEFAULT '18:00',
  `workDays` varchar(191) NOT NULL DEFAULT 'Monday,Tuesday,Wednesday,Thursday,Friday',
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organizations`
--

INSERT INTO `organizations` (`id`, `legalName`, `workspaceId`, `industry`, `organizationSize`, `timeZone`, `workStartTime`, `workEndTime`, `workDays`, `createdAt`, `updatedAt`) VALUES
('default-org-id', 'Insightful ', 'd4d86a8a-dde5-47be-b15a-11f77636fadc', 'Technology', '11-50 employees', 'UTC+5:30 (IST)', '09:00', '18:00', 'Monday,Tuesday,Wednesday,Thursday,Friday', '2026-03-28 10:02:48.417', '2026-03-28 10:09:31.293');

-- --------------------------------------------------------

--
-- Table structure for table `payroll_records`
--

CREATE TABLE `payroll_records` (
  `id` varchar(191) NOT NULL,
  `totalHours` double NOT NULL DEFAULT 0,
  `amount` double NOT NULL DEFAULT 0,
  `status` enum('PAID','UNPAID') NOT NULL DEFAULT 'UNPAID',
  `employeeId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productivity_rules`
--

CREATE TABLE `productivity_rules` (
  `id` varchar(191) NOT NULL,
  `appName` varchar(191) DEFAULT NULL,
  `domain` varchar(191) NOT NULL,
  `productivity` enum('PRODUCTIVE','NEUTRAL','UNPRODUCTIVE') NOT NULL DEFAULT 'NEUTRAL',
  `category` varchar(191) DEFAULT 'Uncategorized',
  `tagId` varchar(191) DEFAULT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productivity_tags`
--

CREATE TABLE `productivity_tags` (
  `id` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `color` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `billableRate` double NOT NULL DEFAULT 0,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `budget` double NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `name`, `billableRate`, `organizationId`, `createdAt`, `updatedAt`, `budget`, `description`) VALUES
('ae3f7d75-f483-4b48-afc7-5fc5acfbd0eb', 'insight ful', 100, 'default-org-id', '2026-03-31 11:41:09.795', '2026-03-31 11:41:09.795', 5000, 'tracking');

-- --------------------------------------------------------

--
-- Table structure for table `project_assignments`
--

CREATE TABLE `project_assignments` (
  `id` varchar(191) NOT NULL,
  `projectId` varchar(191) NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_assignments`
--

INSERT INTO `project_assignments` (`id`, `projectId`, `employeeId`, `createdAt`) VALUES
('f8b7ef64-1efa-4bd2-a5cc-4286c4f848c2', 'ae3f7d75-f483-4b48-afc7-5fc5acfbd0eb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', '2026-04-01 06:36:47.187');

-- --------------------------------------------------------

--
-- Table structure for table `project_time_logs`
--

CREATE TABLE `project_time_logs` (
  `id` varchar(191) NOT NULL,
  `projectId` varchar(191) NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `duration` int(11) NOT NULL,
  `type` varchar(191) NOT NULL,
  `loggedAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `report_settings`
--

CREATE TABLE `report_settings` (
  `id` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `workloadOptimalFrom` int(11) NOT NULL DEFAULT 60,
  `workloadOptimalTo` int(11) NOT NULL DEFAULT 85,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `screenshots`
--

CREATE TABLE `screenshots` (
  `id` varchar(191) NOT NULL,
  `imageUrl` longtext NOT NULL,
  `productivity` enum('PRODUCTIVE','NEUTRAL','UNPRODUCTIVE') NOT NULL DEFAULT 'NEUTRAL',
  `blurred` tinyint(1) NOT NULL DEFAULT 0,
  `deletedByEmployee` tinyint(1) NOT NULL DEFAULT 0,
  `capturedAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `screenshots`
--

INSERT INTO `screenshots` (`id`, `imageUrl`, `productivity`, `blurred`, `deletedByEmployee`, `capturedAt`, `employeeId`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('018dfe82-1f6c-4cb0-81c5-8731b8ff4f28', '/uploads/screenshots/1775036841391-456863993.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:47:21.546', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:47:21.548', '2026-04-01 09:47:21.548'),
('02ae602e-3e13-48e2-99be-a928e6709964', '/uploads/screenshots/1775034792129-349102083.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:13:12.550', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:13:12.552', '2026-04-01 09:13:12.552'),
('038affe6-f151-4e60-8975-3410644a368a', '/uploads/screenshots/1775025075872-118234503.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:31:16.774', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:31:16.780', '2026-04-01 06:31:16.780'),
('03c9b138-7f0a-405e-a4ed-90d14c7d96e8', '/uploads/screenshots/1775030410844-142918513.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:00:11.194', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:00:11.197', '2026-04-01 08:00:11.197'),
('04886ce3-f28e-4715-a34f-601f1d1cba52', '/uploads/screenshots/1775029516911-861347500.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:45:17.080', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:45:17.083', '2026-04-01 07:45:17.083'),
('04db2461-668b-4139-a7b2-c9e57b98dc8b', '/uploads/screenshots/1775035728052-205046313.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:28:48.217', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:28:48.218', '2026-04-01 09:28:48.218'),
('04ef4749-0474-4577-93bc-04780726a16e', '/uploads/screenshots/1775027707618-573127789.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:15:07.871', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:15:07.875', '2026-04-01 07:15:07.875'),
('0657fd0f-c250-4b0a-a337-6c8ed5d50fed', '/uploads/screenshots/1774877224065-171568997.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 13:27:04.398', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 13:27:04.401', '2026-03-30 13:27:04.401'),
('084f421a-5c94-4a4a-a15d-6ca7dbf374e0', '/uploads/screenshots/1774866844604-293510361.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 10:34:04.797', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 10:34:04.799', '2026-03-30 10:34:04.799'),
('09841695-0db5-4315-989d-2737917e059e', '/uploads/screenshots/1775034488062-725395136.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:08:08.593', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:08:08.596', '2026-04-01 09:08:08.596'),
('0a14fcb2-d696-46a6-a5fa-d70444d9bb10', '/uploads/screenshots/1775028558194-891540773.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:29:18.379', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:29:18.381', '2026-04-01 07:29:18.381'),
('0b7c4363-2207-4559-bfb8-065385bb2a85', '/uploads/screenshots/1774957226721-490940522.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:40:27.643', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:40:27.644', '2026-03-31 11:40:27.644'),
('0e630819-0f69-4ddc-b3ef-f3f9839da441', '/uploads/screenshots/1775033229172-717607843.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:47:09.650', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:47:09.656', '2026-04-01 08:47:09.656'),
('0e80b0dc-d7c2-4b96-9f5b-d3089f866c61', '/uploads/screenshots/1775032928983-869189679.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:42:09.169', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:42:09.171', '2026-04-01 08:42:09.171'),
('0f5eebd6-b028-4038-8e4a-05c2584e9e6d', '/uploads/screenshots/1774962222154-646381206.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 13:03:42.363', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:03:42.365', '2026-03-31 13:03:42.365'),
('134a3250-4a09-448b-9417-8f83596c851f', '/uploads/screenshots/1775036028057-507608405.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:33:48.262', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:33:48.265', '2026-04-01 09:33:48.265'),
('141ad1bb-f040-436d-82d9-c62368121a08', '/uploads/screenshots/1775033229315-765026456.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:47:09.855', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:47:09.858', '2026-04-01 08:47:09.858'),
('14bf030a-5cb5-4f15-b2b2-2a7c00d82190', '/uploads/screenshots/1774963563938-453453048.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 13:26:04.233', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:26:04.235', '2026-03-31 13:26:04.235'),
('162e7580-26e6-4277-ab4b-fca116ad671a', '/uploads/screenshots/1774866835699-890129489.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 10:33:55.885', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 10:33:55.887', '2026-03-30 10:33:55.887'),
('1662e1e2-3eca-414d-baf5-e656f025e4f6', '/uploads/screenshots/1775037544046-666450353.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:59:04.224', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:59:04.227', '2026-04-01 09:59:04.227'),
('1679735e-88aa-4f57-9096-002f1a415ba2', '/uploads/screenshots/1774939979931-71042005.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:53:00.150', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:53:00.151', '2026-03-31 06:53:00.151'),
('16fcbf21-84fc-4a40-a4c4-35c0a270656c', '/uploads/screenshots/1774871718148-541347597.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 11:55:18.322', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:55:18.325', '2026-03-30 11:55:18.325'),
('18f50494-7a35-41e9-bdaa-d2367c95f376', '/uploads/screenshots/1775024088499-19706174.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:14:48.790', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:14:48.801', '2026-04-01 06:14:48.801'),
('1b0b4485-bb39-4e0a-98a3-528d059fdc2e', '/uploads/screenshots/1775035428220-771662252.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:23:48.557', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:23:48.561', '2026-04-01 09:23:48.561'),
('1b95e81e-e7c7-4988-8d64-f82c4940a090', '/uploads/screenshots/1774941708096-911994033.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 07:21:48.293', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:21:48.295', '2026-03-31 07:21:48.295'),
('1bf5f946-c9cf-4650-b0ba-c6c9b65ca5b9', '/uploads/screenshots/1775026164266-829800190.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:49:24.518', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:49:24.520', '2026-04-01 06:49:24.520'),
('1c591e01-3647-44ea-bde9-ee5400167dea', '/uploads/screenshots/1775024573379-144340054.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:22:53.809', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:22:53.856', '2026-04-01 06:22:53.856'),
('1eff9466-d265-467c-a5d9-e4ac18148111', '/uploads/screenshots/1774960077274-150814245.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:27:57.468', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-31 12:27:57.470', '2026-03-31 12:27:57.470'),
('1f3b5e06-c8c9-47e9-ba16-55c81fd2beeb', '/uploads/screenshots/1774936451307-973197417.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 05:54:11.727', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:54:11.725', '2026-03-31 05:54:11.725'),
('1f65e13e-cd4b-40e6-b772-b6a6d04a2bc6', '/uploads/screenshots/1774936451409-159623477.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 05:54:11.765', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:54:11.763', '2026-03-31 05:54:11.763'),
('1f8704a4-c150-4f7f-ba1d-ea53890883f3', '/uploads/screenshots/1775034187773-750206129.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:03:07.978', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:03:07.983', '2026-04-01 09:03:07.983'),
('20b3fe1c-b7f2-42a0-908a-e2c1fc58c456', '/uploads/screenshots/1775024927279-507965512.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:28:47.769', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:28:47.776', '2026-04-01 06:28:47.776'),
('25640a58-fafc-4375-8a5e-c6cf2ccc01f2', '/uploads/screenshots/1774961522409-307189677.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:52:03.155', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:52:03.157', '2026-03-31 12:52:03.157'),
('25b774cc-8c43-46bf-81fa-1e6f99acbf16', '/uploads/screenshots/1774941257039-75102396.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 07:14:17.209', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:14:17.215', '2026-03-31 07:14:17.215'),
('28a68fa3-f330-4d32-b314-74cfe379236e', '/uploads/screenshots/1774957526419-828129433.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:45:27.449', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:45:27.459', '2026-03-31 11:45:27.459'),
('2ca8efab-65c7-4db4-996c-072a7f3306b9', '/uploads/screenshots/1775032770996-999128147.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:39:31.208', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:39:31.211', '2026-04-01 08:39:31.211'),
('2ced4c3c-64d4-4409-8ae4-b9e0c9491d41', '/uploads/screenshots/1775032771045-371869693.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:39:31.260', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:39:31.262', '2026-04-01 08:39:31.262'),
('2f3f10ae-6699-45c4-9486-d89bc82c7563', '/uploads/screenshots/1775024951059-464985320.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:29:11.488', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:29:11.493', '2026-04-01 06:29:11.493'),
('30036039-e50e-4a66-a76d-45fe0ae6e219', '/uploads/screenshots/1775030198960-458814974.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:56:39.167', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 07:56:39.170', '2026-04-01 07:56:39.170'),
('30f3fdec-a976-4c0b-bf45-bf8f630234bf', '/uploads/screenshots/1774961714733-54920310.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:55:15.874', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:55:15.876', '2026-03-31 12:55:15.876'),
('33c2d885-8a93-4ca8-8310-ae4bfcd3308d', '/uploads/screenshots/1774937468084-352193405.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:11:08.497', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:11:08.509', '2026-03-31 06:11:08.509'),
('343a43be-6a02-40b6-9fd1-027ed88a03db', '/uploads/screenshots/1775021922506-147378970.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 05:38:42.877', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 05:38:42.881', '2026-04-01 05:38:42.881'),
('3580d297-77d8-44a4-9962-00002c1d1c0d', '/uploads/screenshots/1775035728002-214341959.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:28:48.174', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:28:48.175', '2026-04-01 09:28:48.175'),
('35f8e293-14e0-4ad7-8c97-d5cc102839f2', '/uploads/screenshots/1774960092578-1672433.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:28:12.772', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:28:12.774', '2026-03-31 12:28:12.774'),
('3abebc5d-62e6-4c3d-93e8-2bf2edac2d62', '/uploads/screenshots/1774871491735-801087216.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 11:51:31.907', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:51:31.908', '2026-03-30 11:51:31.908'),
('3c34313e-6974-4ed3-bde2-48d4fd02e608', '/uploads/screenshots/1774871205618-560398820.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 11:46:45.883', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 11:46:45.886', '2026-03-30 11:46:45.886'),
('3c89f4b3-0cda-4a38-9a48-56d22b9bc6a0', '/uploads/screenshots/1775022627901-462496460.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 05:50:28.135', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 05:50:28.139', '2026-04-01 05:50:28.139'),
('3eced319-e566-493f-bd48-4761eb6d5983', '/uploads/screenshots/1775021913601-830713357.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 05:38:33.818', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 05:38:33.822', '2026-04-01 05:38:33.822'),
('3efe08eb-9059-438a-ae96-15fc611e4dec', '/uploads/screenshots/1775030198915-470359162.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:56:39.114', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 07:56:39.116', '2026-04-01 07:56:39.116'),
('414bd45d-4057-40ed-9202-a8d9b5b50359', '/uploads/screenshots/1775033487971-288283755.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:51:28.269', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:51:28.273', '2026-04-01 08:51:28.273'),
('42678709-5c37-44ca-b084-ee5e15f07e08', '/uploads/screenshots/1774936149882-91049795.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 05:49:10.077', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:49:10.082', '2026-03-31 05:49:10.082'),
('427f021e-8b2b-4c4f-8fe8-92c2f7be8521', '/uploads/screenshots/1775034907011-512736432.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:15:07.285', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:15:07.287', '2026-04-01 09:15:07.287'),
('4377ed77-60e5-48c5-a492-7ca8530a4338', '/uploads/screenshots/1775036707027-342507379.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:45:07.196', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:45:07.197', '2026-04-01 09:45:07.197'),
('43fed211-5642-44c0-aae4-2d1868fc56be', '/uploads/screenshots/1775035127480-52692504.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:18:47.951', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:18:47.953', '2026-04-01 09:18:47.953'),
('44256e49-a424-4de1-b9bd-e6d02d279df0', '/uploads/screenshots/1774870294049-211334048.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 11:31:34.267', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:31:34.269', '2026-03-30 11:31:34.269'),
('44fb6090-d96b-48d5-933d-109c64614e3a', '/uploads/screenshots/1775029216898-241039813.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:40:17.093', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:40:17.096', '2026-04-01 07:40:17.096'),
('454859f9-7438-44bc-85d8-1bf945e7d703', '/uploads/screenshots/1774942008055-106080288.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 07:26:48.240', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:26:48.242', '2026-03-31 07:26:48.242'),
('4670ff4b-fe97-4f76-a57d-2f7ebaa0a24f', '/uploads/screenshots/1774963564070-216996948.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 13:26:04.401', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:26:04.402', '2026-03-31 13:26:04.402'),
('472d1dd6-e2dd-41ad-924d-2023fef22a0f', '/uploads/screenshots/1774942244096-236959698.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 07:30:44.344', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:30:44.345', '2026-03-31 07:30:44.345'),
('472dc93d-015a-400f-9110-a93e73a24ca9', '/uploads/screenshots/1775036960020-159497528.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:49:20.201', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:49:20.202', '2026-04-01 09:49:20.202'),
('4747ab92-a5c1-4f01-ba14-f8dc41d35fb8', '/uploads/screenshots/1775023090361-326363928.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 05:58:10.774', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 05:58:10.789', '2026-04-01 05:58:10.789'),
('47d7df0c-deed-4f22-8c29-90f093ffb551', '/uploads/screenshots/1775034307093-905978773.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:05:07.314', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:05:07.316', '2026-04-01 09:05:07.316'),
('48268ea4-833d-4bca-a281-e6301bab4064', '/uploads/screenshots/1774958427288-965887316.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:00:28.346', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:00:28.348', '2026-03-31 12:00:28.348'),
('49efe48e-fcf4-4891-ab45-02edad31d2bd', '/uploads/screenshots/1775033706154-260712261.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:55:06.478', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:55:06.479', '2026-04-01 08:55:06.479'),
('4d4d09be-3d6a-4706-b2ed-f899cab29ff0', '/uploads/screenshots/1774867144485-808944631.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 10:39:04.921', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 10:39:04.922', '2026-03-30 10:39:04.922'),
('4dedaf46-74ba-4396-89fd-af9b3faf583e', '/uploads/screenshots/1775028887962-828891204.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:34:48.165', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:34:48.168', '2026-04-01 07:34:48.168'),
('4dfc93a4-49d9-4a53-8031-398476178b3f', '/uploads/screenshots/1774866287031-713351747.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 10:24:47.220', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 10:24:47.226', '2026-03-30 10:24:47.226'),
('4e41866d-739e-4452-9827-71765f183e9e', '/uploads/screenshots/1775023787447-881740340.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:09:47.693', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:09:47.697', '2026-04-01 06:09:47.697'),
('4f40ed40-9654-4a06-a0c3-972236f390f8', '/uploads/screenshots/1774866589591-950022312.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 10:29:49.902', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 10:29:49.905', '2026-03-30 10:29:49.905'),
('53012343-dea3-4060-8ff4-93fca29ea20e', '/uploads/screenshots/1775032471020-421122709.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:34:31.177', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:34:31.179', '2026-04-01 08:34:31.179'),
('558e7b40-5763-401d-a36f-a36f299c4a7a', '/uploads/screenshots/1775033071131-499374570.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:44:31.379', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:44:31.382', '2026-04-01 08:44:31.382'),
('58fa5d2b-cbf3-48b7-957c-c1b1116eba00', '/uploads/screenshots/1774879164433-337680878.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 13:59:24.615', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 13:59:24.616', '2026-03-30 13:59:24.616'),
('59f89b5a-8a64-4a04-8cc5-fa5bd1e6d6ca', '/uploads/screenshots/1775036327285-172881175.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:38:47.585', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:38:47.588', '2026-04-01 09:38:47.588'),
('5b672109-7e86-46f8-9374-0d79ed1ec8a7', '/uploads/screenshots/1775036627501-289207635.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:43:47.917', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:43:47.920', '2026-04-01 09:43:47.920'),
('5b8f959a-6eaa-4fa8-b0a7-4b3437fb5fc7', '/uploads/screenshots/1774961585586-213449723.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:53:05.805', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:53:05.806', '2026-03-31 12:53:05.806'),
('5bb7e367-0140-4237-ae74-4f0611c23dc5', '/uploads/screenshots/1775026464345-286158744.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:54:24.560', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:54:24.566', '2026-04-01 06:54:24.566'),
('5c84a1b8-5ccd-4797-ab8e-fedcf5c6650a', '/uploads/screenshots/1774941681623-28567289.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 07:21:21.855', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:21:21.857', '2026-03-31 07:21:21.857'),
('5cc45177-ed2d-4591-8c67-a57c9c269b6a', '/uploads/screenshots/1775032629027-707727526.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:37:09.190', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:37:09.192', '2026-04-01 08:37:09.192'),
('5eecf8f3-5708-49fd-afa5-8eca1b64de93', '/uploads/screenshots/1775035507052-155778163.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:25:07.244', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:25:07.245', '2026-04-01 09:25:07.245'),
('5fff2698-e0a8-4f76-ba97-e15849e01a5b', '/uploads/screenshots/1774960056678-279102674.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:27:36.861', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:27:36.863', '2026-03-31 12:27:36.863'),
('603a1bff-7869-4e23-aa6a-e5cbb1635a5f', '/uploads/screenshots/1775032628983-80755858.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:37:09.145', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:37:09.147', '2026-04-01 08:37:09.147'),
('6155432e-abb5-4f60-83af-2a5aa3afdbc7', '/uploads/screenshots/1775028887902-358727705.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:34:48.129', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:34:48.131', '2026-04-01 07:34:48.131'),
('61aec04b-e2e9-4215-9f41-f2fbb8adb7b8', '/uploads/screenshots/1775027207805-192762537.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:06:47.977', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:06:47.981', '2026-04-01 07:06:47.981'),
('647dcad3-aeca-4f01-bee1-203b8f2e8e7a', '/uploads/screenshots/1775033890450-199717602.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:58:11.808', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:58:11.810', '2026-04-01 08:58:11.810'),
('6609e1b7-edd7-4fff-a319-5e0bb503c0ff', '/uploads/screenshots/1775029597824-503424723.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:46:38.178', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 07:46:38.180', '2026-04-01 07:46:38.180'),
('663a1f88-58f0-452c-96df-a354b5300f79', '/uploads/screenshots/1775036627598-629688261.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:43:47.960', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:43:47.962', '2026-04-01 09:43:47.962'),
('6898ca53-938a-4401-9839-e64b37ebd39d', '/uploads/screenshots/1775040480342-114355489.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 10:48:00.721', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 10:48:00.732', '2026-04-01 10:48:00.732'),
('68d5a857-9283-4f19-8a15-b0fa4c65dea8', '/uploads/screenshots/1775025085717-602363308.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:31:26.001', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:31:26.004', '2026-04-01 06:31:26.004'),
('6a1fa656-3273-4fda-a6cb-f6a94825f805', '/uploads/screenshots/1775040084338-774043109.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 10:41:29.354', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 10:41:29.362', '2026-04-01 10:41:29.362'),
('6bc9597d-38d1-43f8-8545-26740283fc0f', '/uploads/screenshots/1774958727096-43150560.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:05:27.269', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:05:27.271', '2026-03-31 12:05:27.271'),
('6cf7c924-3bb6-4936-a378-2967cd6e84fe', '/uploads/screenshots/1774959027066-763392866.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:10:27.230', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:10:27.231', '2026-03-31 12:10:27.231'),
('6d987a92-26ff-47e4-8fa3-a1f21774c953', '/uploads/screenshots/1775036107131-310042405.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:35:07.496', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:35:07.499', '2026-04-01 09:35:07.499'),
('6e504fd6-4b49-4710-8b96-f3263ffd4c8c', '/uploads/screenshots/1775039870281-458663207.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 10:37:54.277', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 10:37:54.297', '2026-04-01 10:37:54.297'),
('6ebbdffe-1cc4-4da1-8e12-56e8ce99884e', '/uploads/screenshots/1775034006997-15010348.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:00:07.162', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:00:07.164', '2026-04-01 09:00:07.164'),
('700dd927-eb51-4dbe-8067-d2d8fe0466dc', '/uploads/screenshots/1775034965839-840856027.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:16:06.287', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:16:06.288', '2026-04-01 09:16:06.288'),
('773b5660-74a5-4da5-bf18-bad6382829fd', '/uploads/screenshots/1775037598361-538762106.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:59:58.581', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:59:58.587', '2026-04-01 09:59:58.587'),
('79c33c7b-2551-4aba-80e6-e3097ccc6bf1', '/uploads/screenshots/1774958426622-713114500.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:00:28.194', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:00:28.196', '2026-03-31 12:00:28.196'),
('79f47194-4cd7-43ca-9f56-d08ab07c8d98', '/uploads/screenshots/1775034307084-932531163.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:05:07.294', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:05:07.296', '2026-04-01 09:05:07.296'),
('7bfeabee-0a16-43b5-87ff-06b96fa2a508', '/uploads/screenshots/1774963582877-439928675.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 13:26:23.064', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:26:23.068', '2026-03-31 13:26:23.068'),
('7cd42905-b8f7-4aac-b968-368b72e77ab2', '/uploads/screenshots/1775024874639-416056713.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:27:54.880', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:27:54.883', '2026-04-01 06:27:54.883'),
('7dbb7a50-b9b6-4453-b5a8-d5bd3c61befd', '/uploads/screenshots/1774960049127-955478681.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:27:29.549', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:27:29.551', '2026-03-31 12:27:29.551'),
('7dfca3a3-3789-4d20-99d7-7c19ec8e040e', '/uploads/screenshots/1775039937939-516500732.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 10:39:00.950', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 10:39:00.966', '2026-04-01 10:39:00.966'),
('81104957-fe21-45c7-b043-e78dffbb5e18', '/uploads/screenshots/1775033368358-572448396.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:49:28.532', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:49:28.535', '2026-04-01 08:49:28.535'),
('8355f3f3-3a0a-4230-8ca7-8573c1ede889', '/uploads/screenshots/1774966240980-462828306.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 14:10:41.378', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 14:10:41.381', '2026-03-31 14:10:41.381'),
('84841d01-f2b2-407d-8e2e-9dc0c260a4ad', '/uploads/screenshots/1774958126069-124342494.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:55:26.513', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:55:26.515', '2026-03-31 11:55:26.515'),
('86394ee6-af20-4a39-b60b-b01a23fe064b', '/uploads/screenshots/1775024088564-23791783.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:14:48.846', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:14:48.857', '2026-04-01 06:14:48.857'),
('877052aa-32c6-4e84-bffc-c25a41bfc32d', '/uploads/screenshots/1775028437856-238296944.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:27:18.086', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:27:18.089', '2026-04-01 07:27:18.089'),
('896634b1-d33a-45dd-b7f7-6684d9c849f6', '/uploads/screenshots/1775034488202-332745557.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:08:08.851', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:08:08.853', '2026-04-01 09:08:08.853'),
('8978053c-1740-4f48-8283-fd601141ee0a', '/uploads/screenshots/1775022627607-946949064.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 05:50:27.998', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 05:50:28.002', '2026-04-01 05:50:28.002'),
('8ae88924-0097-4e84-bc8b-c2c94793b05a', '/uploads/screenshots/1774879164731-221923470.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 13:59:24.896', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 13:59:24.898', '2026-03-30 13:59:24.898'),
('8d8fe321-e79a-4454-8f9d-84670d53c06d', '/uploads/screenshots/1775034076607-577272908.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:01:16.790', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 09:01:16.793', '2026-04-01 09:01:16.793'),
('8e7b8161-63c0-4347-8d92-fde2d3d40845', '/uploads/screenshots/1774937824247-104897038.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:17:04.413', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:17:04.414', '2026-03-31 06:17:04.414'),
('8edba768-1021-46f0-953d-7a1f160f52fa', '/uploads/screenshots/1774957527175-879907165.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:45:28.134', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:45:28.139', '2026-03-31 11:45:28.139'),
('91aea395-20fd-4651-9426-255b57c7b1b2', '/uploads/screenshots/1775029898973-969264311.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:51:39.212', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 07:51:39.215', '2026-04-01 07:51:39.215'),
('92c72652-d185-440e-a7d5-1c7e22047d73', '/uploads/screenshots/1774962222106-836930769.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 13:03:42.298', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:03:42.300', '2026-03-31 13:03:42.300'),
('957bfc03-59f2-4f89-9f8f-e9b96845f236', '/uploads/screenshots/1775036407137-69675459.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:40:07.484', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:40:07.486', '2026-04-01 09:40:07.486'),
('97719f36-df97-44f1-bebb-bbb2ef8f8374', '/uploads/screenshots/1775036107255-45490237.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:35:07.607', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:35:07.609', '2026-04-01 09:35:07.609'),
('9a504766-efb1-4c04-b03d-9bc7ee910838', '/uploads/screenshots/1775034119249-444057099.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:01:59.720', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 09:01:59.725', '2026-04-01 09:01:59.725'),
('9b0c882c-8c70-4425-8b05-2119eadd1eea', '/uploads/screenshots/1775026907097-144753989.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:01:47.299', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:01:47.307', '2026-04-01 07:01:47.307'),
('a21cfee3-84ec-47b4-b463-b9df9cf9b3e4', '/uploads/screenshots/1775034607004-391443197.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:10:07.170', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:10:07.172', '2026-04-01 09:10:07.172'),
('a3ab09f8-1917-4dfb-b6c4-1fd42868ab20', '/uploads/screenshots/1775028915569-411946523.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:35:15.732', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:35:15.735', '2026-04-01 07:35:15.735'),
('a3c4ca26-20b2-4f31-87dc-dc294fbd989e', '/uploads/screenshots/1774963265220-287689889.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 13:21:05.421', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:21:05.422', '2026-03-31 13:21:05.422'),
('a3d325d1-add8-40d6-bc2b-87c2bf37de28', '/uploads/screenshots/1774940283575-827763621.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:58:03.744', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:58:03.745', '2026-03-31 06:58:03.745'),
('a441b0dc-de23-468d-8a5b-e023ae76badc', '/uploads/screenshots/1775036857213-382955701.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:47:37.387', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:47:37.389', '2026-04-01 09:47:37.389'),
('a5b5d370-4995-4561-9f75-2f40c435398d', '/uploads/screenshots/1775028282044-20443248.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:24:42.260', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:24:42.269', '2026-04-01 07:24:42.269'),
('a5fad3d2-1c56-4f5c-bb41-98c07816e0fd', '/uploads/screenshots/1774956926678-197364889.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:35:27.105', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:35:27.107', '2026-03-31 11:35:27.107'),
('a6ae72e3-2353-4fa4-9142-c38e3af7ab5d', '/uploads/screenshots/1775034907102-801122973.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:15:07.526', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:15:07.527', '2026-04-01 09:15:07.527'),
('a6cde0dd-4f69-4175-9bcd-7eb746a790ea', '/uploads/screenshots/1775036327702-130693439.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:38:47.985', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:38:47.987', '2026-04-01 09:38:47.987'),
('aae1e8d7-28ef-4238-92a3-db4f1157b0aa', '/uploads/screenshots/1774938250681-206621596.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:24:10.853', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:24:10.848', '2026-03-31 06:24:10.848'),
('abe02d6a-4d35-4d8b-946b-c0346252c7e4', '/uploads/screenshots/1775035074538-932120035.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:17:54.959', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:17:54.962', '2026-04-01 09:17:54.962'),
('afde1969-3cc6-4f82-9e7e-e0b0795e4382', '/uploads/screenshots/1774865685363-12343596.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 10:14:45.584', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 10:14:45.585', '2026-03-30 10:14:45.585'),
('b074631f-e7d8-4017-ba53-9f4d5caa1eef', '/uploads/screenshots/1775029898908-129513783.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:51:39.134', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 07:51:39.137', '2026-04-01 07:51:39.137'),
('b3552bde-0f1e-4a5f-9a79-38526e7c908c', '/uploads/screenshots/1774958728067-288274061.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:05:28.219', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:05:28.221', '2026-03-31 12:05:28.221'),
('b3dbdc6b-ff0e-48e5-8a89-7b03217e7089', '/uploads/screenshots/1775025572835-604857778.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:39:33.059', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:39:33.065', '2026-04-01 06:39:33.065'),
('b3f6c048-2ddc-40b0-9300-86b87c9ecbfe', '/uploads/screenshots/1774877529770-276945152.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 13:32:09.943', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 13:32:09.944', '2026-03-30 13:32:09.944'),
('b72f0ada-38f3-4e0c-8676-1c6634ab47a1', '/uploads/screenshots/1774938285342-771150634.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:24:45.497', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:24:45.498', '2026-03-31 06:24:45.498'),
('b8d4d8e4-3ef5-4cd4-b3d3-f8af1c4c7d69', '/uploads/screenshots/1775032929038-816122451.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:42:09.232', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:42:09.234', '2026-04-01 08:42:09.234'),
('b94483ad-7328-4d8c-a53b-68cb0ccedd6d', '/uploads/screenshots/1774957827082-532921754.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:50:27.274', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:50:27.276', '2026-03-31 11:50:27.276'),
('b9cb1b4f-1007-4eec-9621-b0d9b0807406', '/uploads/screenshots/1774957226113-523473689.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:40:26.791', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:40:26.808', '2026-03-31 11:40:26.808'),
('b9ea9bd5-940a-495d-bf48-8ca233e9fb1c', '/uploads/screenshots/1774958126955-568852469.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:55:28.051', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:55:28.052', '2026-03-31 11:55:28.052'),
('ba6786c7-16a7-451d-8297-348b7abea59f', '/uploads/screenshots/1774961602587-795594776.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:53:22.813', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:53:22.821', '2026-03-31 12:53:22.821'),
('bae5d620-5660-4815-931c-41ff3200fba1', '/uploads/screenshots/1774878864799-575399961.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 13:54:25.076', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 13:54:25.078', '2026-03-30 13:54:25.078'),
('bbee8344-7534-49da-a6f9-febb2a94dbca', '/uploads/screenshots/1775035506991-740373143.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:25:07.189', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:25:07.190', '2026-04-01 09:25:07.190'),
('be4cbc19-482c-428e-b1b4-ecf429e6db80', '/uploads/screenshots/1775033310934-698372766.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:48:31.096', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:48:31.099', '2026-04-01 08:48:31.099'),
('bfd16a91-101d-4c52-bb25-dedfcbcdab6a', '/uploads/screenshots/1775024874687-404372832.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:27:54.932', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:27:54.935', '2026-04-01 06:27:54.935'),
('c079bbb8-4651-4234-9041-9530a7c93dd4', '/uploads/screenshots/1775025611401-297455033.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:40:11.834', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:40:11.837', '2026-04-01 06:40:11.837'),
('c2a2a16c-a434-40cf-a66b-a3597056f49a', '/uploads/screenshots/1774939236858-175267871.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:40:37.006', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:40:37.008', '2026-03-31 06:40:37.008'),
('c46eba41-14ca-4d5b-b40e-54ad54f4a506', '/uploads/screenshots/1775025666520-657059252.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:41:06.705', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:41:06.707', '2026-04-01 06:41:06.707'),
('c6c613fe-5639-4e40-953e-14bcca0c5b69', '/uploads/screenshots/1775022327654-918023598.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 05:45:27.856', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 05:45:27.858', '2026-04-01 05:45:27.858'),
('c8fadeb0-931a-4795-824b-25c0d3814385', '/uploads/screenshots/1775023693362-627400686.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:08:13.727', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:08:13.735', '2026-04-01 06:08:13.735'),
('ceac6658-5f59-46d3-b062-e06e555d1923', '/uploads/screenshots/1774869692927-295470142.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 11:21:33.257', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:21:33.259', '2026-03-30 11:21:33.259'),
('d023277b-1032-4275-9a07-353b3f5a6f85', '/uploads/screenshots/1774870294102-619051104.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 11:31:34.328', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-30 11:31:34.329', '2026-03-30 11:31:34.329'),
('d2a265da-1964-41cb-9b04-236018713fbc', '/uploads/screenshots/1775037899021-972785336.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 10:04:59.144', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 10:04:59.146', '2026-04-01 10:04:59.146'),
('d346b324-3bf1-4551-9311-8eb9c3032122', '/uploads/screenshots/1775036028005-985240501.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:33:48.210', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:33:48.212', '2026-04-01 09:33:48.212'),
('dadc4d4d-4196-4e64-a8f6-cf4acdf2bb52', '/uploads/screenshots/1775037900011-220321451.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 10:05:00.167', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 10:05:00.171', '2026-04-01 10:05:00.171'),
('db71575d-6f14-4d3f-a689-7682922bc9e7', '/uploads/screenshots/1775024405970-497205028.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:20:06.268', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:20:06.275', '2026-04-01 06:20:06.275'),
('dcbdec16-0486-4f80-9a46-e3ae71cf1ecf', '/uploads/screenshots/1775035806997-568659732.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:30:07.132', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:30:07.133', '2026-04-01 09:30:07.133'),
('dd3f0f2d-9c4a-4f58-8503-e6267499d037', '/uploads/screenshots/1774935546239-303561070.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 05:39:06.455', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:39:06.459', '2026-03-31 05:39:06.459'),
('ddc1cb80-6496-45ce-9727-0c840e5221aa', '/uploads/screenshots/1774866286065-789887416.webp', 'PRODUCTIVE', 0, 0, '2026-03-30 10:24:46.248', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-30 10:24:46.251', '2026-03-30 10:24:46.251'),
('de7103ca-2984-4382-9616-cc4015fc2ca6', '/uploads/screenshots/1775028586839-826913417.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:29:47.039', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:29:47.042', '2026-04-01 07:29:47.042'),
('df4ce8ed-30ee-478f-8f22-9e96a68af299', '/uploads/screenshots/1774936710877-638327429.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 05:58:31.038', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 05:58:31.033', '2026-03-31 05:58:31.033'),
('e13efeed-0780-4243-b18f-50412858ea2e', '/uploads/screenshots/1775032169620-928505719.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:29:29.797', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:29:29.799', '2026-04-01 08:29:29.799'),
('e1f53799-db3e-4b2d-8df1-7582c5fe4f3c', '/uploads/screenshots/1775037505896-249098851.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:58:26.068', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:58:26.071', '2026-04-01 09:58:26.071'),
('e29d0986-be56-49d7-97c2-9db36067cbb0', '/uploads/screenshots/1775035206997-922734586.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:20:07.169', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:20:07.171', '2026-04-01 09:20:07.171'),
('e5db862e-b71d-4b39-af3d-b4dacf3e079b', '/uploads/screenshots/1775033071122-172871010.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:44:31.381', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:44:31.383', '2026-04-01 08:44:31.383'),
('e5f18db6-4724-4647-94b3-65718c15382f', '/uploads/screenshots/1774961921054-991737273.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:58:41.669', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:58:41.676', '2026-03-31 12:58:41.676'),
('e60559eb-dee4-4c27-8959-8fa3ce4c36b8', '/uploads/screenshots/1774959028064-799107703.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:10:28.225', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:10:28.226', '2026-03-31 12:10:28.226'),
('e6073d44-3897-4710-b624-4c11e4f93efd', '/uploads/screenshots/1775029516983-984317554.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:45:17.125', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:45:17.127', '2026-04-01 07:45:17.127'),
('e89b07ca-2698-4ba2-8dce-bedf967991ed', '/uploads/screenshots/1775033291968-67210841.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:48:12.149', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:48:12.151', '2026-04-01 08:48:12.151'),
('e9e87574-9594-4835-9d15-e69d38cd286c', '/uploads/screenshots/1774938481297-859209015.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:28:01.477', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:28:01.478', '2026-03-31 06:28:01.478'),
('eec2d70c-8b16-47e2-b3d4-3403a011530c', '/uploads/screenshots/1775032327769-485816206.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:32:07.996', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:32:07.999', '2026-04-01 08:32:07.999'),
('efaada30-2ad4-49a4-bc7a-8814b6bafe8b', '/uploads/screenshots/1775024424828-782742011.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:20:25.096', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:20:25.104', '2026-04-01 06:20:25.104'),
('f10112c1-50f0-4996-a4d5-de883643063d', '/uploads/screenshots/1774941690060-620829953.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 07:21:30.226', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 07:21:30.227', '2026-03-31 07:21:30.227'),
('f2796267-962f-4e1a-9ca3-854b2ea8203d', '/uploads/screenshots/1774939237849-258823075.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:40:38.003', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:40:38.004', '2026-03-31 06:40:38.004'),
('f3a25473-2952-463d-9739-a5695f920590', '/uploads/screenshots/1775033687721-867664190.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:54:47.898', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:54:47.901', '2026-04-01 08:54:47.901'),
('f3aa3acf-33e8-430e-8adb-896f950bdf46', '/uploads/screenshots/1774957828080-742640390.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 11:50:28.251', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:50:28.252', '2026-03-31 11:50:28.252'),
('f4574754-2d79-4a34-ad55-9e70b5a25a6a', '/uploads/screenshots/1774962964401-541790439.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 13:16:05.024', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:16:05.026', '2026-03-31 13:16:05.026'),
('f45ca3f0-6001-49ac-9430-613d83b923b7', '/uploads/screenshots/1775025528047-486575122.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:38:48.289', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:38:48.291', '2026-04-01 06:38:48.291'),
('f5300cf6-6eaf-4b64-a145-f05a67178b11', '/uploads/screenshots/1775035428236-418201358.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:23:48.592', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:23:48.595', '2026-04-01 09:23:48.595'),
('f58c8a3a-99f3-41eb-987f-ce216d1a4ee8', '/uploads/screenshots/1774959236428-82266105.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 12:13:57.864', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 12:13:57.866', '2026-03-31 12:13:57.866'),
('f803026d-7345-4d96-9706-dc834405f0aa', '/uploads/screenshots/1775026377037-109269520.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 06:52:57.254', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:52:57.258', '2026-04-01 06:52:57.258'),
('fa15539e-6d00-417c-91b3-88c3849e9b07', '/uploads/screenshots/1774963265260-732892797.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 13:21:05.497', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 13:21:05.499', '2026-03-31 13:21:05.499'),
('fa7e64fa-464f-47db-b47b-dee5ca9d2585', '/uploads/screenshots/1775032470939-264644244.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 08:34:31.100', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 08:34:31.103', '2026-04-01 08:34:31.103'),
('fd9606f4-f63e-41fe-a1d2-914467d5d1c3', '/uploads/screenshots/1774938936705-249906248.webp', 'PRODUCTIVE', 0, 0, '2026-03-31 06:35:37.155', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 06:35:37.159', '2026-03-31 06:35:37.159'),
('fdcfd491-3c66-49dd-bec6-4b8a425e5d1c', '/uploads/screenshots/1775036706987-820528534.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 09:45:07.161', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 09:45:07.163', '2026-04-01 09:45:07.163'),
('fe5a7310-fdaf-4768-8d17-bdcc7d7179cf', '/uploads/screenshots/1775027208789-517083831.webp', 'PRODUCTIVE', 0, 0, '2026-04-01 07:06:49.007', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 07:06:49.010', '2026-04-01 07:06:49.010');

-- --------------------------------------------------------

--
-- Table structure for table `screenshot_settings`
--

CREATE TABLE `screenshot_settings` (
  `id` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `randomShifts` tinyint(1) NOT NULL DEFAULT 0,
  `excludeAdmin` tinyint(1) NOT NULL DEFAULT 1,
  `globalBlur` tinyint(1) NOT NULL DEFAULT 0,
  `frequency` int(11) NOT NULL DEFAULT 5,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `screenshot_settings`
--

INSERT INTO `screenshot_settings` (`id`, `organizationId`, `randomShifts`, `excludeAdmin`, `globalBlur`, `frequency`, `createdAt`, `updatedAt`) VALUES
('1eada643-3c39-456a-b438-7727f07616a5', 'default-org-id', 0, 1, 0, 5, '2026-03-28 10:05:42.262', '2026-03-28 10:05:42.262');

-- --------------------------------------------------------

--
-- Table structure for table `shifts`
--

CREATE TABLE `shifts` (
  `id` varchar(191) NOT NULL,
  `startTime` varchar(191) NOT NULL,
  `endTime` varchar(191) NOT NULL,
  `date` date NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `status` enum('BACKLOG','IN_OPERATIONS','QUALITY_ASSURANCE','FINALIZED') NOT NULL DEFAULT 'BACKLOG',
  `priority` enum('LOW','MEDIUM','HIGH','CRITICAL') NOT NULL DEFAULT 'MEDIUM',
  `dueDate` datetime(3) DEFAULT NULL,
  `projectId` varchar(191) NOT NULL,
  `employeeId` varchar(191) DEFAULT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `name`, `status`, `priority`, `dueDate`, `projectId`, `employeeId`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('3564761e-8438-4a80-8fb3-fcdc6344eb9f', 'carnival', 'BACKLOG', 'MEDIUM', '2026-10-12 00:00:00.000', 'ae3f7d75-f483-4b48-afc7-5fc5acfbd0eb', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-04-01 08:47:10.422', '2026-04-01 08:47:10.422'),
('7a545da6-a94c-4d29-a21d-670f340c4299', 'insight ful', 'IN_OPERATIONS', 'MEDIUM', '2026-04-10 00:00:00.000', 'ae3f7d75-f483-4b48-afc7-5fc5acfbd0eb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-03-31 11:43:16.938', '2026-04-01 07:37:36.127'),
('7f26982a-a873-4cbe-8d16-941bbde5ad1e', 'in operation ', 'IN_OPERATIONS', 'MEDIUM', '2026-03-18 00:00:00.000', 'ae3f7d75-f483-4b48-afc7-5fc5acfbd0eb', 'ae20582b-f292-4749-a696-eed5de01d1b6', 'default-org-id', '2026-03-31 11:44:24.279', '2026-04-01 08:46:13.794'),
('bdaa3e60-40b7-4efe-8729-b61b460d330c', 'procxa', 'FINALIZED', 'MEDIUM', '2026-04-16 00:00:00.000', 'ae3f7d75-f483-4b48-afc7-5fc5acfbd0eb', 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', 'default-org-id', '2026-04-01 06:11:07.052', '2026-04-01 09:58:35.090'),
('c6323d6d-393b-49cf-a74e-e172ebf3120d', 'ful', 'QUALITY_ASSURANCE', 'MEDIUM', '2026-04-02 00:00:00.000', 'ae3f7d75-f483-4b48-afc7-5fc5acfbd0eb', '54b80e78-51cc-4314-852d-4946a4064e89', 'default-org-id', '2026-03-31 12:18:55.688', '2026-03-31 12:19:14.887');

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `id` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` varchar(191) DEFAULT NULL,
  `color` varchar(191) DEFAULT 'bg-blue-500',
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teams`
--

INSERT INTO `teams` (`id`, `name`, `description`, `color`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('d0341ec7-6ba5-4e86-afe4-99fbb0afcfd5', 'it team', 'team handle coding tasks', 'bg-blue-500', 'default-org-id', '2026-03-28 10:10:36.353', '2026-03-28 10:38:00.057'),
('default-team-id', 'Development Team', 'handle development ', 'bg-blue-500', 'default-org-id', '2026-03-28 10:02:48.445', '2026-03-28 10:10:59.305');

-- --------------------------------------------------------

--
-- Table structure for table `time_offs`
--

CREATE TABLE `time_offs` (
  `id` varchar(191) NOT NULL,
  `startDate` date NOT NULL,
  `endDate` date NOT NULL,
  `type` varchar(191) NOT NULL,
  `timeOffType` varchar(191) DEFAULT NULL,
  `timezone` varchar(191) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `singleDay` tinyint(1) NOT NULL DEFAULT 0,
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tracking_data`
--

CREATE TABLE `tracking_data` (
  `id` varchar(191) NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `screenshotUrl` longtext DEFAULT NULL,
  `videoUrl` longtext DEFAULT NULL,
  `activityStatus` varchar(191) DEFAULT NULL,
  `location` varchar(191) DEFAULT NULL,
  `source` varchar(191) NOT NULL DEFAULT 'AGENT',
  `timestamp` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tracking_settings`
--

CREATE TABLE `tracking_settings` (
  `id` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `computerType` varchar(191) NOT NULL,
  `isDefault` tinyint(1) NOT NULL DEFAULT 0,
  `visibility` varchar(191) NOT NULL DEFAULT 'visible',
  `screenshotsPerHour` int(11) NOT NULL DEFAULT 0,
  `allowAccessScreenshots` tinyint(1) NOT NULL DEFAULT 0,
  `allowRemoveScreenshots` tinyint(1) NOT NULL DEFAULT 0,
  `breakTime` int(11) NOT NULL DEFAULT 0,
  `allowOverBreak` tinyint(1) NOT NULL DEFAULT 0,
  `allowNewBreaks` tinyint(1) NOT NULL DEFAULT 0,
  `idleTime` int(11) NOT NULL DEFAULT 2,
  `trackingScenario` varchar(191) NOT NULL DEFAULT 'unlimited',
  `workingDays` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`workingDays`)),
  `trackTasks` tinyint(1) NOT NULL DEFAULT 0,
  `allowAddTasks` tinyint(1) NOT NULL DEFAULT 0,
  `permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`permissions`)),
  `organizationId` varchar(191) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(191) NOT NULL,
  `role` enum('ADMIN','MANAGER','EMPLOYEE') NOT NULL DEFAULT 'EMPLOYEE',
  `name` varchar(191) DEFAULT NULL,
  `avatar` text DEFAULT NULL,
  `employeeId` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `role`, `name`, `avatar`, `employeeId`, `createdAt`, `updatedAt`) VALUES
('80a79ecc-4186-4a6c-8148-26aae4861fb8', 'johnleo@gmail.com', '$2b$10$SlzsBgFZsbEwKTH1Utig3uvqZ07rbuVRTOuHoPU2MfV8sXBKVqrna', 'EMPLOYEE', 'john leo', NULL, '54b80e78-51cc-4314-852d-4946a4064e89', '2026-03-28 11:10:00.710', '2026-03-28 11:24:03.449'),
('964a08e6-3746-4c39-8741-fc9fb89d0bfc', 'admin@example.com', '$2b$10$4HDF9plNepGLY45JubJ9HemVj//YmT5ufFbhzy0lX9OsA2dkVf9e2', 'ADMIN', 'Jane Admin', NULL, NULL, '2026-03-28 10:02:48.749', '2026-03-28 10:59:35.024'),
('c3b0a76f-ebad-4af0-9bf2-38d74798384b', 'abc@gmail.com', '$2b$10$a/V/90qaLR5yu/b6s8vZA..PWLBTR3yXTNsGT.mFGnJHW.7awBa.2', 'EMPLOYEE', 'abc', NULL, 'ae20582b-f292-4749-a696-eed5de01d1b6', '2026-03-28 11:25:19.574', '2026-03-28 11:25:19.574'),
('cabe93e3-0c94-4d3a-82b2-2524327292ea', 'manager@example.com', '$2b$10$4HDF9plNepGLY45JubJ9HemVj//YmT5ufFbhzy0lX9OsA2dkVf9e2', 'MANAGER', 'Mike Manager', NULL, NULL, '2026-03-28 10:02:48.770', '2026-03-28 10:59:36.040'),
('e8295fa9-0b79-4e3a-aa2a-ad5d3f754ca5', 'employee@example.com', '$2b$10$KW2nTh9xIpa7htsWQKOPRuKs.j7OMqAFpZBijHmNMABcyWwnaSIhO', 'EMPLOYEE', NULL, NULL, 'eaae7d7f-bf8d-4676-9bf7-a3882c7bfae6', '2026-03-28 10:02:48.822', '2026-03-28 10:12:06.136');

-- --------------------------------------------------------

--
-- Table structure for table `video_recordings`
--

CREATE TABLE `video_recordings` (
  `id` varchar(191) NOT NULL,
  `employeeId` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `fileUrl` longtext NOT NULL,
  `sizeMb` double DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `work_zones`
--

CREATE TABLE `work_zones` (
  `id` varchar(191) NOT NULL,
  `organizationId` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL DEFAULT 'Office',
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `radius` double NOT NULL DEFAULT 100,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_employeeId_fkey` (`employeeId`),
  ADD KEY `activity_logs_organizationId_fkey` (`organizationId`),
  ADD KEY `activity_logs_taskId_fkey` (`taskId`);

--
-- Indexes for table `advanced_tracking_settings`
--
ALTER TABLE `advanced_tracking_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `advanced_tracking_settings_organizationId_key` (`organizationId`);

--
-- Indexes for table `agents`
--
ALTER TABLE `agents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `agents_employeeId_key` (`employeeId`),
  ADD UNIQUE KEY `agents_deviceId_key` (`deviceId`);

--
-- Indexes for table `alert_rules`
--
ALTER TABLE `alert_rules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alert_rules_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `alert_settings`
--
ALTER TABLE `alert_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `alert_settings_organizationId_key` (`organizationId`);

--
-- Indexes for table `app_usage_logs`
--
ALTER TABLE `app_usage_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `app_usage_logs_employeeId_fkey` (`employeeId`),
  ADD KEY `app_usage_logs_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendance_employeeId_fkey` (`employeeId`),
  ADD KEY `attendance_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_organizationId_fkey` (`organizationId`),
  ADD KEY `audit_logs_userId_fkey` (`userId`);

--
-- Indexes for table `compliance_settings`
--
ALTER TABLE `compliance_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `compliance_settings_organizationId_key` (`organizationId`);

--
-- Indexes for table `email_reports`
--
ALTER TABLE `email_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_reports_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_email_key` (`email`),
  ADD KEY `employees_teamId_fkey` (`teamId`),
  ADD KEY `employees_organizationId_fkey` (`organizationId`),
  ADD KEY `employees_trackingSettingId_fkey` (`trackingSettingId`);

--
-- Indexes for table `goals`
--
ALTER TABLE `goals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `goals_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `goal_activities`
--
ALTER TABLE `goal_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `goal_activities_goalId_fkey` (`goalId`);

--
-- Indexes for table `goal_stakeholders`
--
ALTER TABLE `goal_stakeholders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `goal_stakeholders_goalId_employeeId_key` (`goalId`,`employeeId`),
  ADD KEY `goal_stakeholders_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `integrations`
--
ALTER TABLE `integrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `integrations_organizationId_integrationId_key` (`organizationId`,`integrationId`);

--
-- Indexes for table `invitation_tokens`
--
ALTER TABLE `invitation_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invitation_tokens_token_key` (`token`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoices_invoiceNumber_key` (`invoiceNumber`),
  ADD KEY `invoices_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `live_activities`
--
ALTER TABLE `live_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `live_activities_employeeId_fkey` (`employeeId`),
  ADD KEY `live_activities_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `locations_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `location_logs`
--
ALTER TABLE `location_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `location_logs_employeeId_fkey` (`employeeId`),
  ADD KEY `location_logs_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `manual_time_entries`
--
ALTER TABLE `manual_time_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `manual_time_entries_employeeId_fkey` (`employeeId`),
  ADD KEY `manual_time_entries_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `organizations`
--
ALTER TABLE `organizations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `organizations_workspaceId_key` (`workspaceId`);

--
-- Indexes for table `payroll_records`
--
ALTER TABLE `payroll_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payroll_records_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `productivity_rules`
--
ALTER TABLE `productivity_rules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `productivity_rules_organizationId_domain_key` (`organizationId`,`domain`),
  ADD KEY `productivity_rules_tagId_fkey` (`tagId`);

--
-- Indexes for table `productivity_tags`
--
ALTER TABLE `productivity_tags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `productivity_tags_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projects_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `project_assignments`
--
ALTER TABLE `project_assignments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `project_assignments_projectId_employeeId_key` (`projectId`,`employeeId`),
  ADD KEY `project_assignments_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `project_time_logs`
--
ALTER TABLE `project_time_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ptl_project_id_fkey` (`projectId`),
  ADD KEY `ptl_employee_id_fkey` (`employeeId`);

--
-- Indexes for table `report_settings`
--
ALTER TABLE `report_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `report_settings_organizationId_key` (`organizationId`);

--
-- Indexes for table `screenshots`
--
ALTER TABLE `screenshots`
  ADD PRIMARY KEY (`id`),
  ADD KEY `screenshots_employeeId_fkey` (`employeeId`),
  ADD KEY `screenshots_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `screenshot_settings`
--
ALTER TABLE `screenshot_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `screenshot_settings_organizationId_key` (`organizationId`);

--
-- Indexes for table `shifts`
--
ALTER TABLE `shifts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shifts_employeeId_fkey` (`employeeId`),
  ADD KEY `shifts_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tasks_projectId_fkey` (`projectId`),
  ADD KEY `tasks_employeeId_fkey` (`employeeId`),
  ADD KEY `tasks_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`),
  ADD KEY `teams_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `time_offs`
--
ALTER TABLE `time_offs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `time_offs_employeeId_fkey` (`employeeId`),
  ADD KEY `time_offs_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `tracking_data`
--
ALTER TABLE `tracking_data`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tracking_data_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `tracking_settings`
--
ALTER TABLE `tracking_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tracking_settings_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_key` (`email`),
  ADD UNIQUE KEY `users_employeeId_key` (`employeeId`);

--
-- Indexes for table `video_recordings`
--
ALTER TABLE `video_recordings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `video_recordings_employeeId_fkey` (`employeeId`),
  ADD KEY `video_recordings_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `work_zones`
--
ALTER TABLE `work_zones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `work_zones_organizationId_fkey` (`organizationId`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `activity_logs_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `activity_logs_taskId_fkey` FOREIGN KEY (`taskId`) REFERENCES `tasks` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `advanced_tracking_settings`
--
ALTER TABLE `advanced_tracking_settings`
  ADD CONSTRAINT `advanced_tracking_settings_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `agents`
--
ALTER TABLE `agents`
  ADD CONSTRAINT `agents_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `alert_rules`
--
ALTER TABLE `alert_rules`
  ADD CONSTRAINT `alert_rules_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `alert_settings`
--
ALTER TABLE `alert_settings`
  ADD CONSTRAINT `alert_settings_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `app_usage_logs`
--
ALTER TABLE `app_usage_logs`
  ADD CONSTRAINT `app_usage_logs_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `app_usage_logs_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `attendance_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `audit_logs_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `compliance_settings`
--
ALTER TABLE `compliance_settings`
  ADD CONSTRAINT `compliance_settings_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `email_reports`
--
ALTER TABLE `email_reports`
  ADD CONSTRAINT `email_reports_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `teams` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employees_trackingSettingId_fkey` FOREIGN KEY (`trackingSettingId`) REFERENCES `tracking_settings` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `goals`
--
ALTER TABLE `goals`
  ADD CONSTRAINT `goals_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `goal_activities`
--
ALTER TABLE `goal_activities`
  ADD CONSTRAINT `goal_activities_goalId_fkey` FOREIGN KEY (`goalId`) REFERENCES `goals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `goal_stakeholders`
--
ALTER TABLE `goal_stakeholders`
  ADD CONSTRAINT `goal_stakeholders_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `goal_stakeholders_goalId_fkey` FOREIGN KEY (`goalId`) REFERENCES `goals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `integrations`
--
ALTER TABLE `integrations`
  ADD CONSTRAINT `integrations_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `live_activities`
--
ALTER TABLE `live_activities`
  ADD CONSTRAINT `live_activities_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `live_activities_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `locations`
--
ALTER TABLE `locations`
  ADD CONSTRAINT `locations_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `location_logs`
--
ALTER TABLE `location_logs`
  ADD CONSTRAINT `location_logs_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `location_logs_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `manual_time_entries`
--
ALTER TABLE `manual_time_entries`
  ADD CONSTRAINT `manual_time_entries_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `manual_time_entries_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `payroll_records`
--
ALTER TABLE `payroll_records`
  ADD CONSTRAINT `payroll_records_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `productivity_rules`
--
ALTER TABLE `productivity_rules`
  ADD CONSTRAINT `productivity_rules_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `productivity_rules_tagId_fkey` FOREIGN KEY (`tagId`) REFERENCES `productivity_tags` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `productivity_tags`
--
ALTER TABLE `productivity_tags`
  ADD CONSTRAINT `productivity_tags_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `project_assignments`
--
ALTER TABLE `project_assignments`
  ADD CONSTRAINT `project_assignments_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `project_assignments_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `project_time_logs`
--
ALTER TABLE `project_time_logs`
  ADD CONSTRAINT `ptl_employee_id_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `ptl_project_id_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `report_settings`
--
ALTER TABLE `report_settings`
  ADD CONSTRAINT `report_settings_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `screenshots`
--
ALTER TABLE `screenshots`
  ADD CONSTRAINT `screenshots_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `screenshots_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `screenshot_settings`
--
ALTER TABLE `screenshot_settings`
  ADD CONSTRAINT `screenshot_settings_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `shifts`
--
ALTER TABLE `shifts`
  ADD CONSTRAINT `shifts_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shifts_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `tasks_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `projects` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `teams`
--
ALTER TABLE `teams`
  ADD CONSTRAINT `teams_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `time_offs`
--
ALTER TABLE `time_offs`
  ADD CONSTRAINT `time_offs_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `time_offs_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `tracking_data`
--
ALTER TABLE `tracking_data`
  ADD CONSTRAINT `tracking_data_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `tracking_settings`
--
ALTER TABLE `tracking_settings`
  ADD CONSTRAINT `tracking_settings_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `video_recordings`
--
ALTER TABLE `video_recordings`
  ADD CONSTRAINT `video_recordings_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `video_recordings_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `work_zones`
--
ALTER TABLE `work_zones`
  ADD CONSTRAINT `work_zones_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organizations` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
