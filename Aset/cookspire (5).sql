-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Dec 10, 2026 at 02:39 AM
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
-- Database: `cookspire`
--

-- --------------------------------------------------------

--
-- Table structure for table `bahan`
--

CREATE TABLE `bahan` (
  `id_bahan` int(11) NOT NULL,
  `nama_bahan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bahan`
--

INSERT INTO `bahan` (`id_bahan`, `nama_bahan`) VALUES
(23, 'Air Panas (untuk coklat)'),
(20, 'Air Panas (untuk dalgona)'),
(30, 'alpukat'),
(3, 'Bawang Merah'),
(2, 'Bawang Putih'),
(4, 'Cabai'),
(21, 'Coklat Bubuk'),
(27, 'Cream'),
(16, 'Danish Pastry'),
(26, 'Durian'),
(18, 'Es Batu'),
(9, 'Garam'),
(8, 'Gula'),
(11, 'Gula Pasir'),
(34, 'hdhd'),
(7, 'Kecap Manis'),
(32, 'Keju'),
(25, 'Kencur'),
(19, 'Kopi Instan Nescafe'),
(12, 'Kuning Telur'),
(28, 'leci'),
(35, 'Mantap'),
(37, 'Minyak goreng'),
(6, 'Nasi'),
(36, 'P'),
(15, 'Pasta Vanilla'),
(31, 'Roti'),
(33, 'SIOMAY'),
(29, 'susu'),
(14, 'Susu Cair'),
(22, 'Susu Kental Manis Putih'),
(17, 'Susu UHT Full Cream'),
(24, 'Tahu'),
(5, 'Telur'),
(1, 'Tempe'),
(13, 'Tepung Maizena'),
(10, 'Whipping Cream Dairy');

-- --------------------------------------------------------

--
-- Table structure for table `favorit`
--

CREATE TABLE `favorit` (
  `id_favorit` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_resep` int(11) NOT NULL,
  `tanggal_favorit` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `favorit`
--

INSERT INTO `favorit` (`id_favorit`, `id_user`, `id_resep`, `tanggal_favorit`) VALUES
(1, 2, 1, '2026-10-15 12:12:17'),
(2, 4, 1, '2026-11-04 23:59:47'),
(3, 15, 4, '2026-12-01 07:34:44'),
(4, 5, 6, '2026-12-01 07:47:29'),
(5, 15, 17, '2026-12-02 22:46:28'),
(6, 15, 7, '2026-12-09 22:16:57');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`) VALUES
(4, 'Camilan'),
(3, 'Dessert'),
(1, 'Makanan Utama'),
(2, 'Minuman'),
(5, 'Sayuran');

-- --------------------------------------------------------

--
-- Table structure for table `komentar`
--

CREATE TABLE `komentar` (
  `id_komentar` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_resep` int(11) NOT NULL,
  `teks_komentar` text NOT NULL,
  `tanggal_komentar` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `komentar`
--

INSERT INTO `komentar` (`id_komentar`, `id_user`, `id_resep`, `teks_komentar`, `tanggal_komentar`) VALUES
(1, 2, 1, 'Enak dan mudah dibuat!', '2026-10-15 12:12:17'),
(2, 1, 1, 'Boleh nih di coba', '2026-11-04 22:35:58'),
(3, 1, 2, 'Bagus', '2026-11-06 10:40:03'),
(4, 1, 2, 'Mantap', '2026-11-06 10:40:55'),
(5, 4, 5, 'Bahannya emang itu doang tah', '2026-11-12 13:50:57'),
(6, 15, 2, 'Caranya cukup sulit', '2026-12-01 07:27:33'),
(7, 15, 1, 'Rekomen untuk dicoba', '2026-12-01 07:29:58'),
(8, 15, 4, 'Enakkk bagus sih', '2026-12-01 07:30:34'),
(9, 15, 6, 'Monggo dicoba', '2026-12-01 07:34:03'),
(10, 5, 6, 'enak', '2026-12-02 17:21:18'),
(12, 5, 6, 'enak bangettt', '2026-12-02 17:21:43'),
(13, 5, 11, 'baguss', '2026-12-02 22:31:54'),
(18, 15, 8, 'Kakaka', '2026-12-02 22:55:44'),
(19, 7, 8, 'Mntp', '2026-12-02 23:18:42'),
(28, 15, 9, 'Enak kayaknya sih', '2026-12-09 22:15:20'),
(31, 5, 11, 'enak bgt', '2026-12-03 07:16:15');

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id_notifikasi` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_resep` int(11) NOT NULL,
  `id_pengirim` int(11) NOT NULL,
  `tipe` enum('komentar','rating') NOT NULL,
  `sudah_dibaca` tinyint(1) NOT NULL DEFAULT 0,
  `tanggal` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifikasi`
--

INSERT INTO `notifikasi` (`id_notifikasi`, `id_user`, `id_resep`, `id_pengirim`, `tipe`, `sudah_dibaca`, `tanggal`) VALUES
(1, 2, 2, 15, 'komentar', 0, '2026-12-01 07:27:33'),
(2, 2, 2, 15, 'rating', 0, '2026-12-01 07:27:33'),
(3, 1, 1, 15, 'komentar', 0, '2026-12-01 07:29:58'),
(4, 1, 1, 15, 'rating', 0, '2026-12-01 07:29:58'),
(5, 4, 4, 15, 'komentar', 0, '2026-12-01 07:30:29'),
(6, 4, 4, 15, 'rating', 0, '2026-12-01 07:30:29'),
(7, 15, 6, 5, 'komentar', 1, '2026-12-01 07:47:23'),
(8, 15, 6, 5, 'rating', 1, '2026-12-01 07:47:23'),
(9, 2, 2, 15, 'komentar', 0, '2026-12-02 17:18:52'),
(10, 2, 2, 15, 'rating', 0, '2026-12-02 17:18:52'),
(11, 15, 6, 5, 'komentar', 1, '2026-12-02 17:21:31'),
(12, 15, 6, 5, 'rating', 1, '2026-12-02 17:21:31'),
(13, 15, 11, 5, 'rating', 1, '2026-12-02 19:53:52'),
(14, 15, 11, 5, 'komentar', 1, '2026-12-02 19:54:18'),
(15, 15, 11, 5, 'rating', 1, '2026-12-02 19:54:18'),
(16, 5, 9, 15, 'rating', 0, '2026-12-02 19:55:27'),
(17, 5, 9, 15, 'rating', 0, '2026-12-02 19:55:31'),
(18, 5, 9, 15, 'komentar', 0, '2026-12-02 19:55:43'),
(19, 5, 9, 15, 'rating', 0, '2026-12-02 19:55:43'),
(20, 5, 9, 15, 'rating', 0, '2026-12-02 19:55:55'),
(21, 5, 9, 15, 'rating', 0, '2026-12-02 20:02:16'),
(22, 5, 9, 15, 'komentar', 0, '2026-12-02 20:02:39'),
(23, 5, 9, 15, 'rating', 0, '2026-12-02 20:02:39'),
(24, 15, 11, 5, 'rating', 1, '2026-12-02 20:03:03'),
(25, 15, 11, 5, 'komentar', 1, '2026-12-02 20:03:08'),
(26, 15, 11, 5, 'rating', 1, '2026-12-02 20:03:08'),
(27, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:15'),
(28, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:22'),
(29, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:25'),
(30, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:26'),
(31, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:29'),
(32, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:39'),
(33, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:44'),
(34, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:54'),
(35, 5, 9, 15, 'rating', 0, '2026-12-02 22:21:59'),
(36, 5, 9, 15, 'rating', 0, '2026-12-02 22:22:01'),
(37, 5, 9, 15, 'rating', 0, '2026-12-02 22:22:09'),
(38, 15, 11, 5, 'rating', 1, '2026-12-02 22:30:46'),
(39, 15, 11, 5, 'komentar', 1, '2026-12-02 22:31:34'),
(40, 15, 11, 5, 'rating', 1, '2026-12-02 22:31:35'),
(41, 15, 11, 5, 'rating', 1, '2026-12-02 22:32:37'),
(42, 15, 11, 5, 'rating', 1, '2026-12-02 22:32:46'),
(43, 5, 8, 15, 'rating', 0, '2026-12-02 22:51:35'),
(44, 5, 8, 15, 'rating', 0, '2026-12-02 22:51:49'),
(45, 5, 8, 15, 'rating', 0, '2026-12-02 22:51:57'),
(46, 5, 8, 15, 'rating', 0, '2026-12-02 22:52:13'),
(47, 5, 8, 15, 'rating', 0, '2026-12-02 22:54:41'),
(48, 5, 8, 15, 'rating', 0, '2026-12-02 22:54:58'),
(49, 5, 8, 15, 'rating', 0, '2026-12-02 22:55:13'),
(50, 5, 8, 15, 'komentar', 0, '2026-12-02 22:55:44'),
(51, 5, 8, 15, 'rating', 0, '2026-12-02 22:55:44'),
(52, 5, 8, 7, 'rating', 0, '2026-12-02 23:16:15'),
(53, 5, 8, 7, 'rating', 0, '2026-12-02 23:16:28'),
(54, 5, 8, 7, 'rating', 0, '2026-12-02 23:16:53'),
(55, 5, 8, 7, 'komentar', 0, '2026-12-02 23:18:42'),
(56, 5, 8, 7, 'rating', 0, '2026-12-02 23:18:42'),
(57, 15, 11, 5, 'komentar', 1, '2026-12-02 23:19:12'),
(58, 15, 11, 5, 'rating', 1, '2026-12-02 23:19:13'),
(59, 5, 9, 15, 'komentar', 0, '2026-12-02 23:20:22'),
(60, 5, 9, 15, 'rating', 0, '2026-12-02 23:20:23'),
(61, 5, 9, 15, 'komentar', 0, '2026-12-02 23:20:41'),
(62, 5, 9, 15, 'rating', 0, '2026-12-02 23:20:42'),
(63, 7, 12, 15, 'komentar', 0, '2026-12-02 23:28:27'),
(64, 7, 12, 15, 'rating', 0, '2026-12-02 23:28:28'),
(65, 7, 12, 15, 'rating', 0, '2026-12-02 23:29:02'),
(66, 7, 12, 15, 'rating', 0, '2026-12-02 23:29:07'),
(67, 7, 12, 15, 'rating', 0, '2026-12-02 23:29:13'),
(68, 7, 12, 15, 'rating', 0, '2026-12-02 23:29:18'),
(69, 7, 12, 15, 'rating', 0, '2026-12-02 23:29:25'),
(70, 7, 12, 5, 'rating', 0, '2026-12-02 23:30:01'),
(71, 7, 12, 5, 'rating', 0, '2026-12-02 23:30:11'),
(72, 7, 12, 15, 'rating', 0, '2026-12-02 23:32:01'),
(73, 7, 12, 15, 'rating', 0, '2026-12-02 23:32:55'),
(74, 7, 12, 5, 'rating', 0, '2026-12-02 23:33:01'),
(75, 7, 12, 5, 'rating', 0, '2026-12-02 23:49:13'),
(76, 7, 12, 15, 'rating', 0, '2026-12-02 23:49:23'),
(77, 7, 12, 15, 'rating', 0, '2026-12-02 23:49:29'),
(78, 7, 12, 15, 'komentar', 0, '2026-12-02 23:49:40'),
(79, 7, 12, 15, 'rating', 0, '2026-12-02 23:49:59'),
(80, 15, 11, 5, 'rating', 1, '2026-12-02 23:59:45'),
(81, 15, 11, 7, 'rating', 1, '2026-12-02 23:59:58'),
(82, 15, 11, 5, 'rating', 1, '2026-12-03 00:00:24'),
(83, 15, 11, 5, 'rating', 1, '2026-12-03 00:00:43'),
(84, 4, 4, 7, 'rating', 0, '2026-12-03 00:20:47'),
(85, 7, 12, 15, 'rating', 0, '2026-12-03 00:30:30'),
(86, 7, 12, 15, 'komentar', 0, '2026-12-03 00:30:31'),
(87, 7, 12, 15, 'rating', 0, '2026-12-03 06:45:35'),
(88, 7, 12, 15, 'komentar', 0, '2026-12-03 06:45:36'),
(89, 7, 12, 15, 'rating', 0, '2026-12-03 06:51:13'),
(90, 7, 12, 15, 'komentar', 0, '2026-12-03 06:51:13'),
(91, 7, 12, 15, 'rating', 0, '2026-12-03 06:51:48'),
(92, 7, 12, 15, 'rating', 0, '2026-12-03 06:52:39'),
(93, 5, 9, 15, 'rating', 0, '2026-12-03 07:05:49'),
(94, 5, 9, 15, 'komentar', 0, '2026-12-03 07:05:49'),
(95, 5, 9, 15, 'rating', 0, '2026-12-03 07:07:03'),
(96, 5, 9, 15, 'rating', 0, '2026-12-03 07:07:17'),
(97, 5, 9, 15, 'komentar', 0, '2026-12-03 07:07:18'),
(98, 15, 11, 5, 'rating', 1, '2026-12-03 07:08:19'),
(99, 15, 11, 5, 'rating', 1, '2026-12-03 07:08:26'),
(100, 15, 11, 5, 'komentar', 1, '2026-12-03 07:08:27'),
(101, 15, 11, 5, 'rating', 1, '2026-12-03 07:16:14'),
(102, 15, 11, 5, 'komentar', 1, '2026-12-03 07:16:15'),
(103, 5, 9, 15, 'rating', 0, '2026-12-03 07:16:44'),
(104, 4, 4, 15, 'rating', 0, '2026-12-09 18:26:50');

-- --------------------------------------------------------

--
-- Table structure for table `rating`
--

CREATE TABLE `rating` (
  `id_rating` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_resep` int(11) NOT NULL,
  `skor_rating` int(11) NOT NULL,
  `tanggal_rating` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rating`
--

INSERT INTO `rating` (`id_rating`, `id_user`, `id_resep`, `skor_rating`, `tanggal_rating`) VALUES
(1, 2, 1, 5, '2026-10-15 12:12:17'),
(2, 1, 2, 5, '2026-11-06 10:40:55'),
(3, 1, 1, 4, '2026-11-04 22:35:58'),
(6, 4, 5, 1, '2026-11-12 13:50:57'),
(7, 15, 2, 5, '2026-12-02 17:18:52'),
(8, 15, 1, 5, '2026-12-01 07:29:58'),
(9, 15, 4, 5, '2026-12-01 07:30:34'),
(11, 5, 6, 3, '2026-12-02 17:21:43'),
(16, 5, 11, 5, '2026-12-03 00:00:43'),
(44, 15, 8, 4, '2026-12-02 22:55:44'),
(52, 7, 8, 5, '2026-12-02 23:18:42'),
(58, 15, 9, 5, '2026-12-02 23:20:42'),
(65, 5, 12, 5, '2026-12-02 23:49:13'),
(75, 7, 11, 4, '2026-12-02 23:59:58'),
(80, 7, 4, 4, '2026-12-03 00:20:47'),
(90, 15, 9, 4, '2026-12-03 07:05:49'),
(91, 15, 9, 1, '2026-12-03 07:06:03'),
(92, 15, 9, 5, '2026-12-03 07:06:15'),
(93, 15, 9, 5, '2026-12-03 07:07:03'),
(94, 15, 9, 4, '2026-12-03 07:07:17'),
(95, 5, 11, 5, '2026-12-03 07:08:19'),
(96, 5, 11, 4, '2026-12-03 07:08:26'),
(97, 5, 11, 4, '2026-12-03 07:16:14'),
(98, 15, 9, 5, '2026-12-03 07:16:44'),
(99, 15, 4, 5, '2026-12-09 18:26:50'),
(100, 15, 9, 5, '2026-12-09 22:15:20');

-- --------------------------------------------------------

--
-- Table structure for table `resep`
--

CREATE TABLE `resep` (
  `id_resep` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `nama_resep` varchar(150) NOT NULL,
  `langkah` text NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `tanggal_dibuat` datetime NOT NULL DEFAULT current_timestamp(),
  `waktu_memasak` int(11) NOT NULL DEFAULT 30,
  `tingkat_kesulitan` varchar(10) NOT NULL DEFAULT 'Mudah',
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `resep`
--

INSERT INTO `resep` (`id_resep`, `id_user`, `id_kategori`, `nama_resep`, `langkah`, `foto`, `tanggal_dibuat`, `waktu_memasak`, `tingkat_kesulitan`, `deleted_at`) VALUES
(1, 1, 1, 'Nasi Goreng Telur', '1. Tumis bawang.\n2. Masukkan nasi dan kecap.\n3. Tambahkan telur, aduk rata.', NULL, '2026-10-15 12:12:16', 30, 'Mudah', NULL),
(2, 2, 1, 'Tempe Orek', '1. Potong tempe.\n2. Goreng setengah matang.\n3. Tumis dengan bumbu dan kecap.', NULL, '2026-10-15 12:12:16', 30, 'Mudah', NULL),
(3, 4, 3, 'Portuguese Egg Tart Simple', 'Ambil Danish pastry cetak bulat / sesuaikan dengan loyang, kemudian sisihkan\nCampur semua bahan jadi satu, kemudian saring\nTuangkan ke dalam cetakan yang sudah ada adonan pastry di dalamnya tadi, kemudian panggang di suhu 200 derajat Celcius sampai matang kurang lebih 35 menit ( sesuaikan oven di rumah masing2)\nJika sudah matang keluarkan dari oven, dan juga lepaskan dari cetakannya biar dingin suhu ruang, lalu sajikan', '🍰', '2026-11-04 20:54:43', 30, 'Mudah', NULL),
(4, 4, 2, 'Es Kopi Susu Cokelat', 'Panaskan air hingga mendidih untuk melarutkan kopi dan cokelat\nMembuat Dalgona kopi => (bila punya mikk frother) Tuangkan 2 SDM air panas ke gelas berisi kopi dan gula tadi lalu kocok menggunakan milk frother sampai kopi mengembang\n(bila tidak punya mikk frother) masukkan kopi dan gula ke dalam botol kecil food grade yang tahan panas, tambahkan air panas, tutup botolnya hingga rapat lalu kocok botol sampai kopi mengembang\nMembuat coklat=> Siapkan gelas saji, masukkan 1 SDM coklat bubuk, 1 sachet susu kental manis putih, dan tuangkan 5 SDM air panas. Lalu aduk hingga tercampur rata. (Di sini, Anda dapat menambahkan gula pasir sesuai selera bila dirasa suka manis)\nMasukkan secukupnya es batu ke dalam gelas saji\nMasukkan 200 ml Susu UHT full cream ke dalam gelas saji\nTuang secukupnya kopi yang telah mengembang tadi di atasnya. Dan siap disajikan', '🥤', '2026-11-05 00:36:19', 30, 'Mudah', NULL),
(5, 8, 1, 'Tahu orek enak', 'Siapkan wajan\nLalu hidupkan', '🍲', '2026-11-06 10:42:41', 30, 'Mudah', NULL),
(6, 15, 1, 'Durian pancake', 'Cincang durian  pake blender\nKasih ke wadah\nKasih cream\nSudah jadi', '/uploads/recipe-1796085192324-418123.jpg', '2026-12-01 07:33:12', 60, 'Mudah', NULL),
(7, 5, 1, 'es yummy', 'tuang', '/uploads/recipe-1796207084190-321659.jpg', '2026-12-02 17:24:44', 15, 'Mudah', NULL),
(8, 5, 3, 'es susu', 'air', '/uploads/recipe-1796207149188-782864.jpg', '2026-12-02 17:25:49', 15, 'Mudah', NULL),
(9, 5, 3, 'es alpukat', 'udek', '/uploads/recipe-1796207282599-265142.jpg', '2026-12-02 17:28:02', 15, 'Mudah', NULL),
(10, 15, 1, 'Es durian', 'Kasih es\nKasih durian\nDiblender', '/uploads/recipe-1796207611040-740711.jpg', '2026-12-02 17:33:31', 30, 'Mudah', '2026-12-02 17:34:02'),
(11, 15, 1, 'Es durian', 'Siapkan wadah \nMasukan durian \nMasukkan es', '/uploads/recipe-1796207704752-964901.jpg', '2026-12-02 17:35:05', 30, 'Mudah', NULL),
(12, 7, 4, 'ROTI BAKAR GA', 'Siapkan Api\nBakar Roti Menggunakan Api Kecil', '🍞', '2026-12-02 17:37:23', 30, 'Mudah', NULL),
(13, 7, 4, 'SIOMAY GODOK', 'GODOK SIOMAY GOBES', '/uploads/recipe-1796207946868-278471.jpg', '2026-12-02 17:39:07', 45, 'Mudah', '2026-12-02 17:41:21'),
(14, 7, 1, 'jdjd', 'dhd\ndhhf\nrjrjjr', '🥘', '2026-12-02 17:45:12', 30, 'Mudah', '2026-12-02 23:24:57'),
(17, 7, 1, 'hdhdh', 'hahdhd', '/uploads/recipe-1796208577185-785695.jpg', '2026-12-02 17:49:37', 30, 'Mudah', '2026-12-02 23:24:54'),
(18, 15, 4, 'Hahu hoheng', 'Siapkan tahu\nSiapkan wajans\nSiapkan wadah\nTahu diiris \nTahu dikasih garam 5 gram\nTahu digoreng dengan api sedang\nSiap makan', '/uploads/recipe-1796830094368-870879.jpg', '2026-12-09 22:25:53', 15, 'Sedang', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `resep_bahan`
--

CREATE TABLE `resep_bahan` (
  `id_resep_bahan` int(11) NOT NULL,
  `id_resep` int(11) NOT NULL,
  `id_bahan` int(11) NOT NULL,
  `jumlah` decimal(15,5) NOT NULL,
  `satuan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `resep_bahan`
--

INSERT INTO `resep_bahan` (`id_resep_bahan`, `id_resep`, `id_bahan`, `jumlah`, `satuan`) VALUES
(1, 1, 6, 1.00000, 'piring'),
(2, 1, 5, 1.00000, 'butir'),
(3, 1, 3, 3.00000, 'siung'),
(4, 1, 7, 2.00000, 'sdm'),
(5, 2, 1, 200.00000, 'gram'),
(6, 2, 2, 2.00000, 'siung'),
(7, 2, 4, 3.00000, 'buah'),
(8, 2, 7, 3.00000, 'sdm'),
(9, 3, 10, 100.00000, 'ml'),
(10, 3, 11, 85.00000, 'gram'),
(11, 3, 12, 3.00000, 'butir '),
(12, 3, 13, 20.00000, 'gram'),
(13, 3, 14, 370.00000, 'ml'),
(14, 3, 15, 1.00000, 'sdt'),
(15, 3, 16, 1.00000, 'lembar'),
(16, 4, 17, 200.00000, 'ml'),
(17, 4, 18, 1.00000, 'secukupnya'),
(18, 4, 19, 1.00000, 'sachet'),
(19, 4, 11, 1.00000, 'sdm'),
(20, 4, 20, 2.00000, 'sdm'),
(21, 4, 21, 1.00000, 'sdm'),
(22, 4, 22, 1.00000, 'sachet'),
(23, 4, 23, 5.00000, 'sdm'),
(24, 5, 24, 5.00000, '1'),
(25, 5, 25, 2.00000, '2'),
(28, 7, 28, 1.00000, 'secukupnya'),
(30, 8, 29, 1.00000, 'secukupnya'),
(31, 9, 30, 1.00000, 'secukupnya'),
(32, 6, 26, 1.00000, 'Buah'),
(33, 6, 27, 150.00000, 'Gram'),
(34, 6, 8, 20.00000, 'Gram'),
(35, 10, 18, 1.00000, 'Liter'),
(36, 10, 26, 1.00000, 'Buah'),
(37, 11, 18, 1.00000, 'Liter'),
(38, 11, 26, 1.00000, 'Buah'),
(39, 12, 31, 1.00000, 'secukupnya'),
(40, 12, 32, 1.00000, 'secukupnya'),
(41, 13, 33, 1.00000, 'secukupnya'),
(42, 14, 34, 53.00000, 'hd'),
(45, 17, 34, 6.00000, '8272'),
(49, 18, 9, 5.00000, 'Gram'),
(50, 18, 24, 1.00000, 'Pcs'),
(51, 18, 37, 100.00000, 'Ml');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `tanggal_daftar` datetime NOT NULL DEFAULT current_timestamp(),
  `foto` varchar(255) DEFAULT NULL,
  `bio` varchar(255) DEFAULT NULL,
  `expo_push_token` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `nama`, `email`, `password`, `tanggal_daftar`, `foto`, `bio`, `expo_push_token`) VALUES
(1, 'Ahmad Khoirur Rohman', 'ahmad@example.com', 'HASH_PLACEHOLDER', '2026-10-15 12:12:16', NULL, NULL, NULL),
(2, 'Ismi Septia Utami', 'ismi@example.com', 'HASH_PLACEHOLDER', '2026-10-15 12:12:16', NULL, NULL, NULL),
(4, 'Irur', 'irur@indo.com', '$2b$10$he9P8Qw8blMPjuga0YafL.1Msqjphr3k1T7w5LygH4k7qJhOW5ppK', '2026-11-04 20:06:08', NULL, NULL, NULL),
(5, 'Ismi', 'Ismi@indo.com', '$2b$10$27.t85p1Q3Yjlhes9gA98OmkIz68bZYd4pTr1cD3MJ7PG8xUFGht2', '2026-11-04 23:31:02', '/uploads/avatar-1796206980435-330410.jpg', 'Suka masak rumahan dan berbagi resep sederhana.', 'ExponentPushToken[jhvllFJ_57TZmsFLD_kgUx]'),
(6, 'Hamdalah ', 'hamdalah@indo.com', '$2b$10$0wQ6obXL7VpP6ZNPgRsyR.3Hi6VFRc0Vr2rWJyiguIXY03WsOKz8m', '2026-11-04 23:31:55', NULL, NULL, NULL),
(7, 'Danis', 'danis@indo.com', '$2b$10$fNesb24pH/51H/idLTmSrO6ANQP8BpYTJeLvorD5QaNK.Raxi5l6G', '2026-11-04 23:32:20', NULL, NULL, 'ExponentPushToken[AiR9nYBkNnRPqHciQmRCdv]'),
(8, 'Hamdalah', 'hamdalah@gmail.com', '$2b$10$EIcflc6SqM2vPNPaZ1MxLenIrV0Etq5r7cFzwKXUiB0V/EwFHbi3G', '2026-11-06 10:33:20', NULL, NULL, NULL),
(9, 'ismi', 'ismi@gmail.com', '$2b$10$42LrLaUM1auASxuyc3LeC.npjFJa9D9GNNlkoKPkIh57O//l3xgcS', '2026-11-12 13:43:13', NULL, NULL, NULL),
(10, 'ismi', 'ismi01@gmail.com', '$2b$10$O8y3uNecAZlogD6NCHqTEOrZt7zzsMK.0Ugrc5ep9BXcTCcs9Ucyq', '2026-11-12 13:45:55', NULL, NULL, NULL),
(11, 'rahmatika', 'rahmatika@gmail.com', '$2b$10$N.jGevQKFyZs7iZU3nTpTuluEG7LyHu5TZNnNDfRCitCVLO6P43By', '2026-11-12 13:51:44', NULL, NULL, NULL),
(12, 'ismi', 'ismi', '$2b$10$MjEQU5hoBlzsslbZmSQGk.CKqnhsd6O4YIXg5TA2PaJz4onIyLEDy', '2026-11-12 14:09:29', NULL, NULL, NULL),
(13, 'ismi', 'ismi02@gmail.com', '$2b$10$XMqDuCWA6oMZF5/7FTrgouIWN81GBWNCrFiQZqBBZmFGTg3WekEW.', '2026-11-12 14:12:07', NULL, NULL, NULL),
(14, 'Rohman', 'tugasirur@gmail.com', '$2b$10$bp7yhQg6yL/nSYIDEGcclOPKPsPzLYYGclX0AgJvJ8Z.SsJqrqP/a', '2026-11-15 21:08:01', NULL, NULL, NULL),
(15, 'Bayu hamdal', 'bayu1@gmail.com', '$2b$10$oWRzhtjV81PL4LcHiT7r5.W4/.Xkwo41AT1TUWrmwukpqXBFSpfsW', '2026-11-30 22:12:44', '/uploads/avatar-1796084910464-521505.jpg', 'Mantan chef', 'ExponentPushToken[dYZ3UtDmbh_VviArGa8EJT]');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_resep_populer`
-- (See below for the actual view)
--
CREATE TABLE `v_resep_populer` (
`id_resep` int(11)
,`nama_resep` varchar(150)
,`foto` varchar(255)
,`id_user` int(11)
,`rata_rating` decimal(12,1)
,`jumlah_rating` bigint(21)
,`jumlah_komentar` bigint(21)
);

-- --------------------------------------------------------

--
-- Structure for view `v_resep_populer`
--
DROP TABLE IF EXISTS `v_resep_populer`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_resep_populer`  AS SELECT `r`.`id_resep` AS `id_resep`, `r`.`nama_resep` AS `nama_resep`, `r`.`foto` AS `foto`, `r`.`id_user` AS `id_user`, coalesce(round(avg(`rt`.`skor_rating`),1),0) AS `rata_rating`, count(distinct `rt`.`id_rating`) AS `jumlah_rating`, count(distinct `k`.`id_komentar`) AS `jumlah_komentar` FROM ((`resep` `r` left join `rating` `rt` on(`rt`.`id_resep` = `r`.`id_resep`)) left join `komentar` `k` on(`k`.`id_resep` = `r`.`id_resep`)) GROUP BY `r`.`id_resep`, `r`.`nama_resep`, `r`.`foto`, `r`.`id_user` ORDER BY coalesce(round(avg(`rt`.`skor_rating`),1),0) DESC, count(distinct `rt`.`id_rating`) DESC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bahan`
--
ALTER TABLE `bahan`
  ADD PRIMARY KEY (`id_bahan`),
  ADD UNIQUE KEY `uq_bahan_nama` (`nama_bahan`),
  ADD KEY `idx_bahan_nama` (`nama_bahan`);

--
-- Indexes for table `favorit`
--
ALTER TABLE `favorit`
  ADD PRIMARY KEY (`id_favorit`),
  ADD UNIQUE KEY `uq_favorit_user_resep` (`id_user`,`id_resep`),
  ADD KEY `fk_favorit_resep` (`id_resep`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `uq_kategori_nama` (`nama_kategori`);

--
-- Indexes for table `komentar`
--
ALTER TABLE `komentar`
  ADD PRIMARY KEY (`id_komentar`),
  ADD KEY `fk_komentar_user` (`id_user`),
  ADD KEY `idx_komentar_resep` (`id_resep`);

--
-- Indexes for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id_notifikasi`),
  ADD KEY `fk_notif_resep` (`id_resep`),
  ADD KEY `fk_notif_pengirim` (`id_pengirim`),
  ADD KEY `idx_notif_user` (`id_user`,`sudah_dibaca`);

--
-- Indexes for table `rating`
--
ALTER TABLE `rating`
  ADD PRIMARY KEY (`id_rating`),
  ADD KEY `fk_rating_resep` (`id_resep`),
  ADD KEY `fk_rating_user` (`id_user`);

--
-- Indexes for table `resep`
--
ALTER TABLE `resep`
  ADD PRIMARY KEY (`id_resep`),
  ADD KEY `idx_resep_nama` (`nama_resep`),
  ADD KEY `idx_resep_user` (`id_user`),
  ADD KEY `idx_resep_kategori` (`id_kategori`),
  ADD KEY `idx_resep_deleted` (`id_user`,`deleted_at`);

--
-- Indexes for table `resep_bahan`
--
ALTER TABLE `resep_bahan`
  ADD PRIMARY KEY (`id_resep_bahan`),
  ADD UNIQUE KEY `uq_resep_bahan` (`id_resep`,`id_bahan`),
  ADD KEY `fk_rb_bahan` (`id_bahan`),
  ADD KEY `idx_resep_bahan_bahan` (`id_bahan`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `uq_user_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bahan`
--
ALTER TABLE `bahan`
  MODIFY `id_bahan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `favorit`
--
ALTER TABLE `favorit`
  MODIFY `id_favorit` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `komentar`
--
ALTER TABLE `komentar`
  MODIFY `id_komentar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id_notifikasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=105;

--
-- AUTO_INCREMENT for table `rating`
--
ALTER TABLE `rating`
  MODIFY `id_rating` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `resep`
--
ALTER TABLE `resep`
  MODIFY `id_resep` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `resep_bahan`
--
ALTER TABLE `resep_bahan`
  MODIFY `id_resep_bahan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favorit`
--
ALTER TABLE `favorit`
  ADD CONSTRAINT `fk_favorit_resep` FOREIGN KEY (`id_resep`) REFERENCES `resep` (`id_resep`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_favorit_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `komentar`
--
ALTER TABLE `komentar`
  ADD CONSTRAINT `fk_komentar_resep` FOREIGN KEY (`id_resep`) REFERENCES `resep` (`id_resep`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_komentar_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `fk_notif_pengirim` FOREIGN KEY (`id_pengirim`) REFERENCES `user` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_notif_resep` FOREIGN KEY (`id_resep`) REFERENCES `resep` (`id_resep`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_notif_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE;

--
-- Constraints for table `rating`
--
ALTER TABLE `rating`
  ADD CONSTRAINT `fk_rating_resep` FOREIGN KEY (`id_resep`) REFERENCES `resep` (`id_resep`),
  ADD CONSTRAINT `fk_rating_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`);

--
-- Constraints for table `resep`
--
ALTER TABLE `resep`
  ADD CONSTRAINT `fk_resep_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_resep_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `resep_bahan`
--
ALTER TABLE `resep_bahan`
  ADD CONSTRAINT `fk_rb_bahan` FOREIGN KEY (`id_bahan`) REFERENCES `bahan` (`id_bahan`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rb_resep` FOREIGN KEY (`id_resep`) REFERENCES `resep` (`id_resep`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
