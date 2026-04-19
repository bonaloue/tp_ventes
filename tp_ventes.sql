-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 20 avr. 2026 à 01:14
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `tp_ventes`
--

-- --------------------------------------------------------

--
-- Structure de la table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_04_18_190530_create_ventes_table', 1);

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('5X0KJ3Q0gGfsYtGCUA2PcTSmB8rkjMGxuN8B1JDT', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN29oREgzUXNaWFdvRWlXQWF5V05Kell1Vk5WVFZuUjl1ZW8zNERLZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1776611503),
('qx1spPxJ68KRmOy5EJOVoETjKDoGVHoceSaM0pMJ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFlraURwWko5a1V5cVVxMlhRaXdjdVo1Y2lQMlltWVlMdkVHSW1CdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1776611514),
('UuEkuwveZAso2hllY2qTXhkBc4V7Qwgfj7A1z0UA', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaDVIdVRucWFHV3NHOEFaYlh4TDZWNFJIU2Y4N0hyNVhMYVV5VGFxViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1776640417);

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Bona', 'bonaloue@gmail.com', '2026-04-18 19:54:34', '$2y$12$yoLBHmKw/Z..DPMGciplE.pJtTi3Tmka7xB/iZG4DHYlHx9AVcWqm', 'zur77Yh7IZTjcG7vIfYePCncJMkeVdyqLtZazasTB2HV5HHtf1eX6WxDlfdX', '2026-04-18 19:54:34', '2026-04-18 19:54:34');

-- --------------------------------------------------------

--
-- Structure de la table `ventes`
--

CREATE TABLE `ventes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quantite` int(11) NOT NULL,
  `prix` int(11) NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `ventes`
--

INSERT INTO `ventes` (`id`, `quantite`, `prix`, `date`, `created_at`, `updated_at`) VALUES
(1, 14, 1500, '2024-09-16', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(2, 10, 1500, '2025-07-11', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(3, 11, 1500, '2025-07-31', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(4, 7, 3000, '2025-10-29', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(5, 7, 2500, '2024-02-05', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(6, 12, 1000, '2025-05-27', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(7, 20, 500, '2025-11-23', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(8, 7, 500, '2025-08-05', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(9, 8, 1500, '2025-06-28', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(10, 14, 1000, '2024-09-01', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(11, 16, 3000, '2024-05-22', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(12, 16, 2500, '2024-02-25', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(13, 12, 3000, '2024-05-15', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(14, 18, 2500, '2025-12-16', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(15, 14, 500, '2025-02-13', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(16, 16, 3000, '2025-07-14', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(17, 16, 2000, '2024-04-30', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(18, 19, 2000, '2025-04-07', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(19, 17, 2000, '2025-01-25', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(20, 19, 3000, '2025-02-21', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(21, 2, 5000, '2025-10-30', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(22, 17, 500, '2025-03-10', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(23, 4, 2000, '2025-02-10', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(24, 19, 2500, '2024-04-09', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(25, 1, 2000, '2025-06-19', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(26, 7, 500, '2024-10-30', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(27, 20, 5000, '2025-07-11', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(28, 1, 1000, '2025-11-07', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(29, 15, 2000, '2025-02-19', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(30, 16, 1500, '2025-04-24', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(31, 9, 3000, '2025-06-23', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(32, 8, 3000, '2024-12-25', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(33, 10, 3000, '2025-11-08', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(34, 1, 5000, '2025-11-13', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(35, 11, 1500, '2024-10-22', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(36, 4, 5000, '2025-04-06', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(37, 5, 2500, '2024-12-28', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(38, 8, 2500, '2024-10-15', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(39, 2, 1500, '2024-12-21', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(40, 13, 1000, '2024-07-13', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(41, 6, 5000, '2025-11-14', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(42, 19, 500, '2025-11-22', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(43, 19, 2000, '2025-08-14', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(44, 20, 500, '2024-02-28', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(45, 13, 1000, '2024-02-20', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(46, 3, 5000, '2024-11-14', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(47, 8, 3000, '2025-08-04', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(48, 11, 2000, '2024-07-22', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(49, 14, 500, '2024-11-10', '2026-04-18 19:54:34', '2026-04-18 19:54:34'),
(50, 16, 1000, '2024-02-05', '2026-04-18 19:54:34', '2026-04-18 19:54:34');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Index pour la table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Index pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Index pour la table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Index pour la table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Index pour la table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Index pour la table `ventes`
--
ALTER TABLE `ventes`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `ventes`
--
ALTER TABLE `ventes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
