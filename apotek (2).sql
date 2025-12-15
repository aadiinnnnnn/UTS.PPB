-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2025 at 03:47 PM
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
-- Database: `apotek`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `cart_item_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`cart_item_id`, `user_id`, `product_id`, `quantity`) VALUES
(3, 1, 2, 1),
(4, 1, 1, 1),
(5, 1, 10, 2);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`) VALUES
(1, 'Obat'),
(2, 'Vitamin'),
(3, 'Alat Medis');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `is_popular` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `name`, `description`, `price`, `image_url`, `stock`, `is_popular`) VALUES
(1, 1, 'Paracetamol 500mg', 'Pereda nyeri dan penurun demam.', 9000.00, 'assets/images/Untitled design (1).webp', 50, 1),
(2, 1, 'Tolak Angin Cair', 'Obat herbal untuk masuk angin.', 4000.00, 'assets/images/tolakangin.webp', 100, 1),
(3, 1, 'Obat Batuk Woods', 'Meredakan batuk berdahak.', 22000.00, 'assets/images/8.webp', 40, 1),
(4, 1, 'Panadol Biru', 'Pereda nyeri otot dan sakit kepala.', 12000.00, 'assets/images/5.webp', 60, 1),
(5, 1, 'Counterpain', 'Krim pereda nyeri otot.', 35000.00, 'assets/images/7.webp', 30, 1),
(6, 1, 'Betadine', 'Antiseptik untuk luka luar.', 15000.00, 'assets/images/betadine.webp', 45, 0),
(7, 2, 'Vitamin C IPI', 'Vitamin C harian ekonomis.', 12000.00, 'assets/images/3.webp', 150, 1),
(8, 2, 'Enervon-C', 'Multivitamin untuk daya tahan tubuh.', 45000.00, 'assets/images/enveronc.webp', 80, 0),
(9, 2, 'Imboost Force', 'Suplemen peningkat imun tubuh.', 75000.00, 'assets/images/imboost.webp', 25, 0),
(10, 2, 'Redoxon', 'Vitamin C dosis tinggi + Zinc.', 40000.00, 'assets/images/redoxon.webp', 35, 0),
(11, 2, 'Madu TJ', 'Madu murni untuk kesehatan.', 28000.00, 'assets/images/madu.webp', 50, 0),
(12, 3, 'Masker Medis Sensi', 'Masker 3-ply pelindung debu & virus.', 25000.00, 'assets/images/4.webp', 200, 1),
(13, 3, 'Sarung Tangan Steril', 'Sarung tangan lateks medis.', 50000.00, 'assets/images/steril.webp', 20, 0),
(14, 3, 'Hansaplast', 'Plester penutup luka.', 7500.00, 'assets/images/6.webp', 100, 0),
(17, 2, 'ipi A', '', 9000.00, 'assets/images/4.webp', 0, 0),
(20, 2, 'VITAMIN B COMPLEX IPI', '', 9000.00, '', 0, 1),
(21, 3, 'TONGKAT KAKI', '', 1200000.00, '', 0, 1),
(22, 1, 'WANTONG', '', 3000.00, '', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `profile_image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password_hash`, `address`, `profile_image_url`, `created_at`) VALUES
(1, 'Muhammad Nugrah Adinda', 'adinda79@gmail.com', '$2y$10$MblLN.Yo1RxUYZzYhgpQPu916CbntUVUIuT30r6KL3G7qhfkqmwjC', NULL, NULL, '2025-12-14 18:05:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`cart_item_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `cart_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
