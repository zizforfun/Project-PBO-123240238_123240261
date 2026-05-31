-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 31, 2026 at 06:29 PM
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
-- Database: `perpustakaan_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `id_anggota` int(11) NOT NULL,
  `no_anggota` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `no_telp` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `tgl_daftar` date DEFAULT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`id_anggota`, `no_anggota`, `nama`, `alamat`, `no_telp`, `email`, `tgl_daftar`, `status`) VALUES
(1, 'A001', 'Ali Rahman', 'Jl. Merdeka No.1', '08123456789', 'ali@email.com', '2024-01-01', 'aktif'),
(2, 'A002', 'Siti Aminah', 'Jl. Sudirman No.2', '08198765432', 'siti@email.com', '2024-01-05', 'aktif'),
(3, 'A003', 'Budi Wijaya', 'Jl. Thamrin No.3', '08555555555', 'budi@email.com', '2024-01-10', 'aktif'),
(4, 'A005', 'nimbeng', 'cibubur', '09726562427', 'nimbeng@gmail.com', '2026-05-19', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `id_buku` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `pengarang` varchar(100) NOT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `tahun` int(11) DEFAULT NULL,
  `stok` int(11) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id_buku`, `judul`, `pengarang`, `penerbit`, `tahun`, `stok`, `created_at`) VALUES
(1, 'Pemrograman Java', 'Andi Sukma', 'Informatika', 2020, 5, '2026-05-14 18:41:34'),
(2, 'Database MySQL', 'Budi Rudy', 'Gramedia', 2021, 3, '2026-05-14 18:41:34'),
(3, 'Pemrograman Python', 'Citra Dewi', 'Andi Offset', 2022, 10, '2026-05-14 18:41:34'),
(5, 'Data Structure', 'Eka Putra', 'Erlangga', 2021, 3, '2026-05-14 18:41:34');

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id_pinjam` int(11) NOT NULL,
  `id_buku` int(11) NOT NULL,
  `id_anggota` int(11) NOT NULL,
  `tgl_pinjam` date NOT NULL,
  `tgl_jatuh_tempo` date NOT NULL,
  `tgl_kembali` date DEFAULT NULL,
  `denda` decimal(10,2) DEFAULT 0.00,
  `status` enum('dipinjam','kembali','terlambat') DEFAULT 'dipinjam'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`id_pinjam`, `id_buku`, `id_anggota`, `tgl_pinjam`, `tgl_jatuh_tempo`, `tgl_kembali`, `denda`, `status`) VALUES
(1, 1, 1, '2026-05-15', '2026-05-22', '2026-05-15', 0.00, 'kembali'),
(2, 1, 1, '2026-05-15', '2026-05-22', '2026-05-19', 0.00, 'kembali'),
(3, 1, 3, '2026-05-15', '2026-05-22', '2026-05-22', 0.00, 'kembali'),
(4, 5, 1, '2026-05-19', '2026-05-26', '2026-05-19', 0.00, 'kembali'),
(5, 2, 1, '2026-05-19', '2026-05-26', '2026-05-22', 0.00, 'kembali'),
(6, 5, 1, '2026-05-19', '2026-05-26', '2026-05-22', 0.00, 'kembali'),
(7, 3, 4, '2026-05-25', '2026-06-01', '2026-05-25', 0.00, 'kembali');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `role` enum('admin','petugas') DEFAULT 'petugas'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `nama_lengkap`, `role`) VALUES
(1, 'admin', 'admin123', 'Administrator', 'admin'),
(2, 'petugas', 'petugas123', 'Petugas Perpus', 'petugas');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_peminjaman_aktif`
-- (See below for the actual view)
--
CREATE TABLE `v_peminjaman_aktif` (
`id_pinjam` int(11)
,`judul_buku` varchar(200)
,`nama_anggota` varchar(100)
,`tgl_pinjam` date
,`tgl_jatuh_tempo` date
,`hari_terlambat` int(7)
);

-- --------------------------------------------------------

--
-- Structure for view `v_peminjaman_aktif`
--
DROP TABLE IF EXISTS `v_peminjaman_aktif`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_peminjaman_aktif`  AS SELECT `p`.`id_pinjam` AS `id_pinjam`, `b`.`judul` AS `judul_buku`, `a`.`nama` AS `nama_anggota`, `p`.`tgl_pinjam` AS `tgl_pinjam`, `p`.`tgl_jatuh_tempo` AS `tgl_jatuh_tempo`, to_days(curdate()) - to_days(`p`.`tgl_jatuh_tempo`) AS `hari_terlambat` FROM ((`peminjaman` `p` join `buku` `b` on(`p`.`id_buku` = `b`.`id_buku`)) join `anggota` `a` on(`p`.`id_anggota` = `a`.`id_anggota`)) WHERE `p`.`status` = 'dipinjam' ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`id_anggota`),
  ADD UNIQUE KEY `no_anggota` (`no_anggota`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id_buku`);

--
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id_pinjam`),
  ADD KEY `id_buku` (`id_buku`),
  ADD KEY `id_anggota` (`id_anggota`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anggota`
--
ALTER TABLE `anggota`
  MODIFY `id_anggota` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id_buku` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id_pinjam` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`id_buku`) REFERENCES `buku` (`id_buku`) ON DELETE CASCADE,
  ADD CONSTRAINT `peminjaman_ibfk_2` FOREIGN KEY (`id_anggota`) REFERENCES `anggota` (`id_anggota`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
