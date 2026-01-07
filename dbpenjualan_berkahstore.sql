-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 04, 2026 at 05:17 PM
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
-- Database: `dbpenjualan_berkahstore`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `categoryDesc` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `categoryDesc`) VALUES
(1, 'ATK'),
(2, 'Sembako'),
(3, 'Perkakas'),
(4, 'Elektronik'),
(5, 'Makanan'),
(6, 'Minuman'),
(7, 'Pakaian'),
(8, 'Kecantkan'),
(9, 'SkinCare'),
(10, 'Suplement'),
(11, 'Suplement');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(11) NOT NULL,
  `itemID` varchar(12) NOT NULL,
  `itemDesc` varchar(100) NOT NULL,
  `itemCate` int(11) NOT NULL,
  `unit` varchar(15) NOT NULL,
  `salesPrice` int(11) NOT NULL,
  `purchasePrice` int(11) DEFAULT NULL,
  `minStock` int(11) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `createdby` varchar(50) DEFAULT NULL,
  `createddate` datetime DEFAULT current_timestamp(),
  `lastupdatedby` varchar(50) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `itemID`, `itemDesc`, `itemCate`, `unit`, `salesPrice`, `purchasePrice`, `minStock`, `role_id`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`) VALUES
(1, 'B0001', 'Buku Tulis', 1, 'Pcs', 5000, NULL, 10, NULL, 'admin', '2026-01-04 00:59:19', NULL, NULL),
(2, 'B0002', 'Penghapus', 1, 'Pcs', 1500, NULL, 20, NULL, 'admin', '2026-01-04 00:59:19', NULL, NULL),
(3, 'B0003', 'Kopi', 2, 'Kg', 20000, NULL, 10, NULL, 'admin', '2026-01-04 00:59:19', NULL, NULL),
(4, 'B0004', 'Kalkulator', 4, 'Pcs', 25000, NULL, 25, NULL, 'admin', '2026-01-04 00:59:19', NULL, NULL),
(5, 'B0005', 'Sabun', 9, 'Pcs', 4000, 0, 20, NULL, 'admin', '2026-01-04 00:59:19', NULL, NULL),
(6, 'B0006', 'Televisi', 4, 'Pcs', 4500000, NULL, 34, NULL, 'admin', '2026-01-04 00:59:19', NULL, NULL),
(7, 'B0007', 'Gula', 2, 'Kg', 25000000, NULL, 150, NULL, 'admin', '2026-01-04 00:59:19', NULL, NULL),
(8, 'B0008', 'Jam Tangan', 4, 'Pcs', 650000, NULL, 80, 1, 'admin', '2026-01-04 02:02:40', 'admin', '2026-01-04 02:05:01'),
(9, 'B0009', 'Bolpoin', 1, 'Pcs', 3000, NULL, 258, 1, 'admin', '2026-01-04 02:04:07', 'admin', '2026-01-04 02:05:29'),
(10, 'B0010', 'Face Wash', 9, 'Pcs', 68000, NULL, 3000, 1, 'admin', '2026-01-04 04:08:26', NULL, NULL),
(13, 'B0011', 'Beras', 2, 'Kg', 16000, NULL, 450, 1, 'admin', '2026-01-04 14:47:14', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` int(11) NOT NULL,
  `nim` varchar(12) NOT NULL,
  `nama` varchar(60) NOT NULL,
  `jurusan` varchar(40) NOT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `createdby` varchar(50) DEFAULT NULL,
  `createddate` datetime DEFAULT current_timestamp(),
  `lastupdatedby` varchar(50) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `nim`, `nama`, `jurusan`, `no_telp`, `email`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`) VALUES
(1, '312310368', 'Hendri Rahman', 'Teknik Informatika', '085219383335', 'hendrirahman040517@gmail.com', 'mahasiswa', '2026-01-03 23:36:38', 'root@localhost', '2026-01-04 00:44:03'),
(2, '312310134', 'Raihan Nur Fadillah', 'Teknik Informatika', '0895406042070', 'raihannf23@gmail.com', 'mahasiswa', '2026-01-03 23:36:38', 'root@localhost', '2026-01-04 00:43:29'),
(3, '312310346', 'Elon Musk', 'Teknik Informatika', '081219383336', 'elonmuskjr@gmail.com', 'mahasiswa', '2026-01-03 23:36:38', 'root@localhost', '2026-01-04 00:42:43'),
(4, '312310347', 'Ahmad Fauzi Mubarok', 'Teknik Informatika', '081234567801', 'ahmadfauzi@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', 'root@localhost', '2026-01-04 14:59:09'),
(5, '312310348', 'Siti Aisyah', 'Teknik Informatika', '081234567802', 'sitiaisyah@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(6, '312310349', 'Budi Santoso', 'Teknik Informatika', '081234567803', 'budisantoso@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(7, '312310350', 'Rina Kartika', 'Teknik Informatika', '081234567804', 'rinakartika@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(8, '312310351', 'Dimas Pratama', 'Teknik Informatika', '081234567805', 'dimaspratama@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(9, '312310352', 'Putri Lestari', 'Teknik Informatika', '081234567806', 'putrilestari@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(10, '312310353', 'Andi Wijaya', 'Teknik Informatika', '081234567807', 'andiwijaya@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(11, '312310354', 'Nabila Rahma', 'Teknik Informatika', '081234567808', 'nabilarahma@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(12, '312310355', 'Rizky Maulana', 'Teknik Informatika', '081234567809', 'rizkymaulana@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(13, '312310356', 'Dewi Anggraini', 'Teknik Informatika', '081234567810', 'dewianggraini@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(14, '312310357', 'Fajar Hidayat', 'Teknik Informatika', '081234567811', 'fajarhidayat@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL),
(15, '312310358', 'Intan Permata', 'Teknik Informatika', '081234567812', 'intanpermata@gmail.com', 'mahasiswa', '2026-01-04 00:47:38', NULL, NULL);

--
-- Triggers `mahasiswa`
--
DELIMITER $$
CREATE TRIGGER `trg_mahasiswa_before_update` BEFORE UPDATE ON `mahasiswa` FOR EACH ROW BEGIN
    SET NEW.lastupdatedby = USER();
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `kode` varchar(5) NOT NULL,
  `produk` varchar(100) NOT NULL,
  `harga` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase`
--

CREATE TABLE `purchase` (
  `idTrans` varchar(20) NOT NULL,
  `purchaseDate` datetime DEFAULT NULL,
  `totalPurchase` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase`
--

INSERT INTO `purchase` (`idTrans`, `purchaseDate`, `totalPurchase`) VALUES
('PUR0001', '2025-12-30 22:33:21', 40000),
('PUR0002', '2025-12-30 22:35:11', 15000),
('PUR0003', '2025-12-30 23:00:14', 100),
('PUR0004', '2025-12-30 23:03:24', 16500),
('PUR0005', '2025-12-30 23:07:07', 10000),
('PUR0006', '2025-12-30 23:42:22', 73500),
('PUR0007', '2025-12-30 23:46:48', 1600),
('PUR0008', '2026-01-01 13:59:47', 1200),
('PUR0009', '2026-01-02 00:27:52', 1000000),
('PUR0010', '2026-01-04 04:42:01', 0),
('PUR0011', '2026-01-04 14:53:43', 0);

-- --------------------------------------------------------

--
-- Table structure for table `purchasedetail`
--

CREATE TABLE `purchasedetail` (
  `id` int(11) NOT NULL,
  `idTrans` varchar(20) DEFAULT NULL,
  `itemID` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `subtotal` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchasedetail`
--

INSERT INTO `purchasedetail` (`id`, `idTrans`, `itemID`, `qty`, `price`, `subtotal`) VALUES
(1, 'PUR0001', 1, 20, 2000, 40000),
(2, 'PUR0002', 2, 50, 300, 15000),
(3, 'PUR0003', 1, 2, 50, 100),
(4, 'PUR0004', 1, 55, 300, 16500),
(5, 'PUR0005', 1, 20, 500, 10000),
(6, 'PUR0006', 1, 24, 3000, 72000),
(7, 'PUR0006', 6, 5, 300, 1500),
(8, 'PUR0007', 1, 4, 400, 1600),
(9, 'PUR0008', 1, 3, 400, 1200),
(10, 'PUR0009', 5, 50, 20000, 1000000),
(11, 'PUR0010', 1, 1, 0, 0),
(12, 'PUR0010', 2, 1, 0, 0),
(13, 'PUR0010', 3, 1, 0, 0),
(14, 'PUR0010', 4, 1, 0, 0),
(15, 'PUR0010', 5, 1, 0, 0),
(16, 'PUR0010', 6, 1, 0, 0),
(17, 'PUR0010', 7, 1, 0, 0),
(18, 'PUR0010', 8, 1, 0, 0),
(19, 'PUR0010', 9, 1, 0, 0),
(20, 'PUR0010', 10, 1, 0, 0),
(21, 'PUR0011', 1, 1, 0, 0),
(22, 'PUR0011', 2, 1, 0, 0),
(23, 'PUR0011', 3, 1, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `role_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale`
--

CREATE TABLE `sale` (
  `idTrans` varchar(12) NOT NULL,
  `saleDate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale`
--

INSERT INTO `sale` (`idTrans`, `saleDate`) VALUES
('TRX0001', '2025-12-10 13:18:27'),
('TRX0002', '2025-12-10 13:22:00'),
('TRX0003', '2025-12-17 19:29:17'),
('TRX0004', '2025-12-23 17:12:01'),
('TRX0005', '2025-12-23 17:36:06'),
('TRX0006', '2025-12-23 17:37:11'),
('TRX0007', '2025-12-24 18:49:11'),
('TRX0008', '2025-12-25 21:39:11'),
('TRX0009', '2025-12-25 22:30:04'),
('TRX0010', '2025-12-25 23:23:55'),
('TRX0011', '2025-12-30 20:31:00'),
('TRX0012', '2025-12-30 22:01:05'),
('TRX0013', '2025-12-30 22:26:06'),
('TRX0014', '2025-12-30 22:59:55'),
('TRX0015', '2025-12-30 23:06:40'),
('TRX0016', '2025-12-30 23:41:31'),
('TRX0017', '2025-12-30 23:47:03'),
('TRX0018', '2026-01-01 13:59:30'),
('TRX0019', '2026-01-04 04:17:11'),
('TRX0020', '2026-01-04 14:52:21'),
('TRX0021', '2026-01-04 14:54:16');

-- --------------------------------------------------------

--
-- Table structure for table `saledetail`
--

CREATE TABLE `saledetail` (
  `id` int(11) NOT NULL,
  `idSale` varchar(12) NOT NULL,
  `itemID` int(11) NOT NULL,
  `qtySale` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `saledetail`
--

INSERT INTO `saledetail` (`id`, `idSale`, `itemID`, `qtySale`, `price`, `subtotal`) VALUES
(1, 'TRX0001', 1, 5, 5000, 25000),
(2, 'TRX0001', 2, 5, 1500, 7500),
(3, 'TRX0002', 2, 100, 1500, 150000),
(4, 'TRX0003', 1, 56, 5000, 280000),
(5, 'TRX0003', 2, 1, 1500, 1500),
(6, 'TRX0004', 1, 2, 5000, 10000),
(7, 'TRX0005', 2, 4, 1500, 6000),
(8, 'TRX0006', 1, 5, 5000, 25000),
(9, 'TRX0006', 2, 10, 1500, 15000),
(10, 'TRX0007', 1, 4, 5000, 20000),
(11, 'TRX0008', 1, 3, 5000, 15000),
(12, 'TRX0008', 2, 5, 1500, 7500),
(13, 'TRX0009', 1, 1, 5000, 5000),
(14, 'TRX0010', 1, 4, 5000, 20000),
(15, 'TRX0011', 1, 3, 5000, 15000),
(16, 'TRX0012', 1, 2, 5000, 10000),
(17, 'TRX0012', 6, 55, 25000, 1375000),
(18, 'TRX0013', 1, 1, 5000, 5000),
(19, 'TRX0013', 5, 5, 20000, 100000),
(20, 'TRX0013', 6, 6, 25000, 150000),
(21, 'TRX0014', 1, 1, 5000, 5000),
(22, 'TRX0015', 1, 10, 5000, 50000),
(23, 'TRX0016', 1, 3, 5000, 15000),
(24, 'TRX0017', 1, 1, 5000, 5000),
(25, 'TRX0018', 1, 2, 5000, 10000),
(26, 'TRX0019', 1, 1, 5000, 5000),
(27, 'TRX0019', 2, 1, 1500, 1500),
(28, 'TRX0019', 3, 1, 20000, 20000),
(29, 'TRX0019', 4, 1, 25000, 25000),
(30, 'TRX0019', 5, 1, 4000, 4000),
(31, 'TRX0019', 6, 1, 4500000, 4500000),
(32, 'TRX0019', 7, 1, 25000000, 25000000),
(33, 'TRX0019', 8, 1, 650000, 650000),
(34, 'TRX0019', 9, 1, 3000, 3000),
(35, 'TRX0019', 10, 1, 68000, 68000),
(36, 'TRX0020', 1, 1, 5000, 5000),
(37, 'TRX0020', 2, 1, 1500, 1500),
(38, 'TRX0020', 3, 1, 20000, 20000),
(39, 'TRX0020', 4, 1, 25000, 25000),
(40, 'TRX0020', 5, 1, 4000, 4000),
(41, 'TRX0020', 6, 1, 4500000, 4500000),
(42, 'TRX0020', 7, 1, 25000000, 25000000),
(43, 'TRX0020', 8, 1, 650000, 650000),
(44, 'TRX0020', 9, 1, 3000, 3000),
(45, 'TRX0020', 10, 1, 68000, 68000),
(46, 'TRX0021', 1, 1, 5000, 5000),
(47, 'TRX0021', 2, 1, 1500, 1500),
(48, 'TRX0021', 3, 1, 20000, 20000),
(49, 'TRX0021', 4, 1, 25000, 25000),
(50, 'TRX0021', 5, 1, 4000, 4000);

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id_supplier` int(11) NOT NULL,
  `supplier_code` varchar(20) NOT NULL,
  `supplier_name` varchar(100) NOT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role_id` int(11) NOT NULL,
  `createdby` varchar(50) DEFAULT NULL,
  `createddate` datetime DEFAULT current_timestamp(),
  `lastupdatedby` varchar(50) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`id_supplier`, `supplier_code`, `supplier_name`, `address`, `phone`, `email`, `role_id`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`) VALUES
(1, 'S001', 'PT. Sumber Makmur Senosa', 'Jakarta', '08123456789', 'sumbermakmur@gmail.com', 0, NULL, '2026-01-04 02:09:18', 'admin', '2026-01-04 15:04:39'),
(2, 'S002', 'CV. Berkah Jaya', 'Bekasi', '082233445566', 'berkahjaya@gmail.com', 0, NULL, '2026-01-04 02:09:18', NULL, NULL),
(3, 'S003', 'CV. Laksana Rindu', 'Tenggerang', '085283420566', 'laksanarindu@gmail.com', 0, NULL, '2026-01-04 02:09:18', NULL, NULL),
(4, 'S004', 'PT. Andika Prakasa', 'Grobogan', '085311255679', 'andikaprakasa01@gmail.com', 0, NULL, '2026-01-04 02:09:18', NULL, NULL),
(5, 'S005', 'CV. Maju Kena Mundur Kena', 'Jakarta', '081219788888', 'majukenamundurkena@gmail.com', 0, NULL, '2026-01-04 02:09:18', 'admin', '2026-01-04 03:48:34'),
(6, 'S006', 'CV. Doa ibu berkah', 'Cikarang', '081227455499', 'doaibuberkah@gmail,com', 0, NULL, '2026-01-04 02:09:18', 'admin', '2026-01-04 03:48:01'),
(7, 'S007', 'CV. Alam Semesta Raya', 'Cikarang', '089657899999', 'alamsemestaraya@gmail.com', 0, NULL, '2026-01-04 02:47:26', 'admin', '2026-01-04 04:13:35'),
(8, 'S008', 'CV. Sinar Agung Abadi', 'Bogor', '081212457896', 'sinaragungabadi@gmail.com', 0, NULL, '2026-01-04 03:11:07', 'admin', '2026-01-04 03:46:57'),
(9, 'S009', 'PT. Artha Makmur Sentosa', 'Palembang', '081345733789', 'arthamakmur@gmail.com', 1, 'admin', '2026-01-04 03:45:11', 'admin', '2026-01-04 03:46:15'),
(10, 'S010', 'PT. Arif Jaya Sentosa', 'Depok', '085712435647', 'arifjayasentosa@gmail.com', 1, 'admin', '2026-01-04 04:18:55', 'admin', '2026-01-04 04:19:31');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL,
  `createdby` varchar(50) DEFAULT NULL,
  `createddate` datetime NOT NULL DEFAULT current_timestamp(),
  `lastupdatedby` varchar(50) DEFAULT NULL,
  `lastupdateddate` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `role_id`, `password`, `role`, `createdby`, `createddate`, `lastupdatedby`, `lastupdateddate`) VALUES
(1, 'admin', 1, '0192023a7bbd73250516f069df18b500', 'admin', 'superadmin', '2026-01-03 19:15:51', 'admin', '2026-01-04 01:59:54'),
(2, 'kasir', 2, 'de28f8f7998f23ab4194b51a6029416f', 'kasir', 'kasir', '2026-01-03 19:21:02', 'kasir', '2026-01-04 02:00:44'),
(3, 'pelanggan', 3, '325077d1d7b6fa325b095fb212f3bc42', 'pelanggan', 'pelanggan', '2026-01-03 19:21:02', 'pelanggan', '2026-01-04 01:59:54');

--
-- Triggers `users`
--
DELIMITER $$
CREATE TRIGGER `users_before_update` BEFORE UPDATE ON `users` FOR EACH ROW BEGIN
    SET NEW.lastupdatedby = NEW.role;
END
$$
DELIMITER ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase`
--
ALTER TABLE `purchase`
  ADD PRIMARY KEY (`idTrans`);

--
-- Indexes for table `purchasedetail`
--
ALTER TABLE `purchasedetail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idTrans` (`idTrans`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `sale`
--
ALTER TABLE `sale`
  ADD PRIMARY KEY (`idTrans`);

--
-- Indexes for table `saledetail`
--
ALTER TABLE `saledetail`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id_supplier`);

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
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchasedetail`
--
ALTER TABLE `purchasedetail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saledetail`
--
ALTER TABLE `saledetail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id_supplier` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `purchasedetail`
--
ALTER TABLE `purchasedetail`
  ADD CONSTRAINT `purchasedetail_ibfk_1` FOREIGN KEY (`idTrans`) REFERENCES `purchase` (`idTrans`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
