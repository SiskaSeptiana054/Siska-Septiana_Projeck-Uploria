-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 01, 2026 at 06:23 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `uploria`
--

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `sandi` varchar(255) NOT NULL,
  `peran` enum('admin','user') NOT NULL DEFAULT 'user',
  `dibuat` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id`, `nama`, `email`, `sandi`, `peran`, `dibuat`) VALUES
(1, 'Admin UPLORIA', 'admin@uploria.local', '0192023a7bbd73250516f069df18b500', 'admin', '2025-12-12 11:32:07'),
(2, 'Siska Septiana', 'siskaseptiana65@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', 'user', '2025-12-12 15:33:30'),
(3, 'Admin UPLORIA', 'admin@uploria.test', '0192023a7bbd73250516f069df18b500', 'admin', '2025-12-14 11:03:46'),
(4, 'Administrator', 'admin@uploria.id', '0192023a7bbd73250516f069df18b500', 'admin', '2025-12-14 11:21:06'),
(5, 'Siska Septiana', 'siskaseptiana795@gmail.com', 'a4c9a0f9d702717116b7f2474f2a1ac1', 'user', '2026-01-01 04:22:53');

-- --------------------------------------------------------

--
-- Table structure for table `prestasi`
--

CREATE TABLE `prestasi` (
  `id` int(11) NOT NULL,
  `id_pengguna` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `berkas` varchar(255) DEFAULT NULL,
  `status` enum('tunggu','terima','tolak') NOT NULL DEFAULT 'tunggu',
  `catatan_admin` text DEFAULT NULL,
  `dibuat` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prestasi`
--

INSERT INTO `prestasi` (`id`, `id_pengguna`, `judul`, `deskripsi`, `berkas`, `status`, `catatan_admin`, `dibuat`) VALUES
(3, 2, 'Juara 1 Melukis', 'bh2u1', '1765762337_Siska_Septiana_Task_Assessment_and_Feedback_in_English.pdf', 'terima', NULL, '2025-12-15 01:32:17'),
(4, 5, 'Juara 1 Melukis', 'ABCDEFGH', '1767241617_KTM.pdf', '', NULL, '2026-01-01 04:26:57');

-- --------------------------------------------------------

--
-- Table structure for table `tugas`
--

CREATE TABLE `tugas` (
  `id` int(11) NOT NULL,
  `id_pengguna` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `berkas` varchar(255) NOT NULL,
  `status` enum('tunggu','terima','tolak') NOT NULL DEFAULT 'tunggu',
  `catatan_admin` text DEFAULT NULL,
  `dibuat` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tugas`
--

INSERT INTO `tugas` (`id`, `id_pengguna`, `judul`, `berkas`, `status`, `catatan_admin`, `dibuat`) VALUES
(3, 2, 'tugas 1', '1765761491_Siska_Septiana_054_Microteaching_P3.pdf', 'terima', NULL, '2025-12-15 01:18:11'),
(4, 1, 'Juara 1 Danton Paskibraka Nasional', '1765761952_PengembanganInstrumen_PenelitianKuantitatif_Kualitatif_Kel4.pdf', 'terima', NULL, '2025-12-15 01:25:52'),
(5, 5, 'SIstem Informasi E-Gallery Prestasi Siska', '1767241458_Laporan_Akhir_Notelearn_Kel_D__1_.pdf', 'terima', NULL, '2026-01-01 04:24:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `prestasi`
--
ALTER TABLE `prestasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_prestasi_pengguna` (`id_pengguna`);

--
-- Indexes for table `tugas`
--
ALTER TABLE `tugas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tugas_pengguna` (`id_pengguna`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `prestasi`
--
ALTER TABLE `prestasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tugas`
--
ALTER TABLE `tugas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `prestasi`
--
ALTER TABLE `prestasi`
  ADD CONSTRAINT `fk_prestasi_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tugas`
--
ALTER TABLE `tugas`
  ADD CONSTRAINT `fk_tugas_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
