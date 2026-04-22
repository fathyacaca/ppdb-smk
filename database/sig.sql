-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 22, 2026 at 04:07 PM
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
-- Database: `sig`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('dinas','sekolah') NOT NULL DEFAULT 'sekolah',
  `id_sekolah` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `nama_lengkap`, `username`, `password`, `role`, `id_sekolah`) VALUES
(1, 'Administrator Dinas', 'superadmin', '$2y$10$hyuIdqwA9cTsNxyZhzyTPeDjSnArqfzzBpJOoAOjR0RdKsRlMEr46', 'dinas', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id` int(11) NOT NULL,
  `nama_jurusan` varchar(100) NOT NULL,
  `butuh_buta_warna` enum('YA','TIDAK') DEFAULT 'TIDAK'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id`, `nama_jurusan`, `butuh_buta_warna`) VALUES
(1, 'Teknik Komputer dan Jaringan (TKJ)', 'YA'),
(2, 'Rekayasa Perangkat Lunak (RPL)', 'TIDAK'),
(3, 'Desain Komunikasi Visual (DKV)', 'YA'),
(4, 'Teknik Kendaraan Ringan (Otomotif)', 'YA'),
(5, 'Teknik Instalasi Tenaga Listrik', 'YA'),
(6, 'Teknik Pemesinan', 'YA'),
(7, 'Bisnis Daring dan Pemasaran', 'TIDAK'),
(8, 'Otomatisasi Tata Kelola Perkantoran', 'TIDAK'),
(9, 'Akuntansi dan Keuangan Lembaga', 'TIDAK'),
(10, 'Tata Boga', 'TIDAK'),
(11, 'Perhotelan', 'TIDAK'),
(12, 'Tata Busana', 'YA'),
(13, 'Kimia Analisis', 'YA'),
(14, 'Kimia Industri', 'YA'),
(15, 'Usaha Perjalanan Wisata', 'TIDAK');

-- --------------------------------------------------------

--
-- Table structure for table `nilai_rapor`
--

CREATE TABLE `nilai_rapor` (
  `id` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `semester` int(1) NOT NULL,
  `nilai_pengetahuan` double NOT NULL,
  `file_rapor` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nilai_rapor`
--

INSERT INTO `nilai_rapor` (`id`, `id_siswa`, `semester`, `nilai_pengetahuan`, `file_rapor`) VALUES
(1, 2, 1, 82, '0061234_SMT_1.pdf'),
(2, 2, 2, 85, '0061234_SMT_2.pdf'),
(3, 2, 3, 88, '0061234_SMT_3.pdf'),
(4, 2, 4, 89, '0061234_SMT_4.pdf'),
(5, 2, 5, 92, '0061234_SMT_5.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `id` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `jalur_pendaftaran` enum('REGULER','AFIRMASI','PRESTASI') NOT NULL DEFAULT 'REGULER',
  `tgl_daftar` timestamp NOT NULL DEFAULT current_timestamp(),
  `pilihan_1_id_jurusan` int(11) NOT NULL,
  `pilihan_2_id_jurusan` int(11) DEFAULT NULL,
  `file_buta_warna` varchar(255) DEFAULT NULL,
  `jarak_meter_pilihan_1` double DEFAULT 0,
  `jarak_meter_pilihan_2` double DEFAULT 0,
  `rata_rata_rapor_total` double DEFAULT 0,
  `nilai_tes_minat_bakat` double DEFAULT 0,
  `skor_akhir_pilihan_1` double DEFAULT 0,
  `skor_akhir_pilihan_2` double DEFAULT 0,
  `status_verifikasi` enum('Menunggu','Proses','Diterima','Ditolak','Cabut Berkas') DEFAULT 'Menunggu',
  `diterima_di_pilihan` int(1) DEFAULT 0,
  `catatan_verifikator` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pendaftaran`
--

INSERT INTO `pendaftaran` (`id`, `id_siswa`, `jalur_pendaftaran`, `tgl_daftar`, `pilihan_1_id_jurusan`, `pilihan_2_id_jurusan`, `file_buta_warna`, `jarak_meter_pilihan_1`, `jarak_meter_pilihan_2`, `rata_rata_rapor_total`, `nilai_tes_minat_bakat`, `skor_akhir_pilihan_1`, `skor_akhir_pilihan_2`, `status_verifikasi`, `diterima_di_pilihan`, `catatan_verifikator`) VALUES
(1, 2, 'REGULER', '2026-01-06 13:33:15', 1, 2, NULL, 4108.4, 4108.4, 87.2, 0, 0, 0, 'Menunggu', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sekolah`
--

CREATE TABLE `sekolah` (
  `id` int(11) NOT NULL,
  `npsn` varchar(20) DEFAULT NULL,
  `nama_sekolah` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `lat` double NOT NULL,
  `lng` double NOT NULL,
  `foto` varchar(255) DEFAULT 'default_sekolah.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sekolah`
--

INSERT INTO `sekolah` (`id`, `npsn`, `nama_sekolah`, `alamat`, `lat`, `lng`, `foto`) VALUES
(1, '10304851', 'SMKN 1 Padang', 'Jl. M. Yunus, Kp. Tulang, Kuranji', -0.922636, 100.390368, 'smkn1.jpg'),
(2, '10304852', 'SMKN 2 Padang', 'Jl. Baru Andalas, Simpang Haru', -0.945202, 100.378664, 'smkn2.jpg'),
(3, '10304853', 'SMKN 3 Padang', 'Jl. Jendral Sudirman No. 11', -0.94519, 100.362337, 'smkn3.jpg'),
(4, '10304854', 'SMKN 4 Padang', 'Jl. Cengkeh, Lubuk Begalung', -0.9518, 100.4153, 'smkn4.jpg'),
(5, '10304855', 'SMKN 5 Padang', 'Jl. Beringin No. 4, Lolong', -0.92139, 100.351692, 'smkn5.jpg'),
(6, '10304856', 'SMKN 6 Padang', 'Jl. Suliki No. 1, Jati', -0.93682, 100.364683, 'smkn6.jpg'),
(7, '10304857', 'SMKN 7 Padang', 'Jl. Cengkeh, Lubuk Begalung', -0.949816, 100.415254, 'smkn7.jpg'),
(8, '10304858', 'SMKN 8 Padang', 'Cengkeh, Nan XX', -0.951216, 100.415814, 'smkn8.jpg'),
(9, '10304859', 'SMKN 9 Padang', 'Jl. Bundo Kandung No. 18', -0.954387, 100.359674, 'smkn9.jpg'),
(10, '10304860', 'SMKN 10 Padang', 'Jl. Flamboyan, Lubuk Buaya', -0.821344, 100.321098, 'smkn10.jpg'),
(11, '10304861', 'SMK SMTI Padang', 'Jl. Ir. H. Juanda No. 2', -0.929871, 100.352328, 'smti.jpg'),
(12, '10304862', 'SMK SMAK Padang', 'Jl. Alai Pauh V No. 13', -0.933397, 100.4411, 'smak.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `sekolah_jurusan`
--

CREATE TABLE `sekolah_jurusan` (
  `id` int(11) NOT NULL,
  `id_sekolah` int(11) NOT NULL,
  `id_jurusan` int(11) NOT NULL,
  `kuota` int(11) DEFAULT 32
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sekolah_jurusan`
--

INSERT INTO `sekolah_jurusan` (`id`, `id_sekolah`, `id_jurusan`, `kuota`) VALUES
(1, 1, 1, 64),
(2, 1, 2, 64),
(3, 1, 5, 64),
(4, 1, 6, 64),
(5, 2, 7, 64),
(6, 2, 8, 64),
(7, 2, 9, 64),
(8, 2, 1, 32),
(9, 3, 10, 64),
(10, 3, 11, 64),
(11, 3, 12, 64),
(12, 4, 3, 64),
(13, 4, 1, 32),
(14, 5, 5, 64),
(15, 5, 6, 64),
(16, 6, 10, 32),
(17, 6, 12, 32),
(18, 6, 2, 32),
(19, 9, 10, 64),
(20, 9, 11, 64),
(21, 11, 14, 128),
(22, 11, 6, 64),
(23, 12, 13, 128);

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id` int(11) NOT NULL,
  `nisn` varchar(20) NOT NULL,
  `nik` varchar(20) DEFAULT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `alamat_rumah` text DEFAULT NULL,
  `lat` double DEFAULT NULL,
  `lng` double DEFAULT NULL,
  `asal_sekolah` varchar(100) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT 'default.png',
  `file_kk` varchar(255) DEFAULT NULL,
  `file_akta` varchar(255) DEFAULT NULL,
  `file_kip` varchar(255) DEFAULT NULL,
  `file_buta_warna` varchar(255) DEFAULT NULL,
  `status_data` enum('BELUM','LENGKAP') DEFAULT 'BELUM',
  `tgl_daftar_akun` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id`, `nisn`, `nik`, `nama_lengkap`, `email`, `password`, `tempat_lahir`, `tgl_lahir`, `jenis_kelamin`, `alamat_rumah`, `lat`, `lng`, `asal_sekolah`, `no_hp`, `foto_profil`, `file_kk`, `file_akta`, `file_kip`, `file_buta_warna`, `status_data`, `tgl_daftar_akun`) VALUES
(1, '111', NULL, 'Fathya', NULL, '$2y$10$ChA9bClKeHQPJVMklVUoIO/BmegMUs5lI.J/OWPbozXYqvOvTgse2', NULL, NULL, NULL, NULL, NULL, NULL, 'SMP Negeri 1 Padang', NULL, 'default.png', NULL, NULL, NULL, NULL, 'BELUM', '2026-01-06 13:15:55'),
(2, '0061234', '12345678', 'Fathya', NULL, '$2y$10$/hTvRsOFYJ3Awa3jaVOXOO/PRHaxr/j1ULHCAlNv4H.nV7hcGcWKy', 'Padang Panjang', '2009-06-16', 'P', 'Padang', -0.9283821, 100.4268709, 'SMP Negeri 1 Padang', '0812345678', 'default.png', '2_KK.pdf', '2_AKTA.pdf', '2_KIP.pdf', '2_KESEHATAN.pdf', 'BELUM', '2026-01-06 13:23:27');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_sekolah` (`id_sekolah`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_rapor`
--
ALTER TABLE `nilai_rapor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `sekolah`
--
ALTER TABLE `sekolah`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sekolah_jurusan`
--
ALTER TABLE `sekolah_jurusan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_sekolah` (`id_sekolah`),
  ADD KEY `id_jurusan` (`id_jurusan`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nisn` (`nisn`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `nilai_rapor`
--
ALTER TABLE `nilai_rapor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sekolah`
--
ALTER TABLE `sekolah`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `sekolah_jurusan`
--
ALTER TABLE `sekolah_jurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `nilai_rapor`
--
ALTER TABLE `nilai_rapor`
  ADD CONSTRAINT `nilai_rapor_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `pendaftaran_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sekolah_jurusan`
--
ALTER TABLE `sekolah_jurusan`
  ADD CONSTRAINT `sekolah_jurusan_ibfk_1` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sekolah_jurusan_ibfk_2` FOREIGN KEY (`id_jurusan`) REFERENCES `jurusan` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
