-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 03, 2026 at 07:50 AM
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
-- Database: `evolvix`
--

-- --------------------------------------------------------

--
-- Table structure for table `choices`
--

CREATE TABLE `choices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `scenario_id` int(11) DEFAULT NULL,
  `text` varchar(255) NOT NULL,
  `ego_effect` int(11) DEFAULT 0,
  `empati_effect` int(11) DEFAULT 0,
  `logika_effect` int(11) DEFAULT 0,
  `impulsif_effect` int(11) DEFAULT 0,
  `overthinking_effect` int(11) DEFAULT 0,
  `fokus_effect` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `choices`
--

INSERT INTO `choices` (`id`, `scenario_id`, `text`, `ego_effect`, `empati_effect`, `logika_effect`, `impulsif_effect`, `overthinking_effect`, `fokus_effect`) VALUES
-- Scenario 1
(1, 1, 'Membela diri dengan tegas di depan semua orang', 10, -5, 0, 5, 0, -2),
(2, 1, 'Tetap tenang dan mencerna kritik secara pribadi', -2, 5, 8, -3, 5, 3),

-- Scenario 2
(3, 2, 'Marah dan menegur teman langsung', 8, -3, 0, 7, 2, -2),
(4, 2, 'Menghubungi teman untuk memahami alasannya', -2, 10, 5, -1, 3, 2),

-- Scenario 3
(5, 3, 'Menerima tawaran karena tantangan dan gaji besar', 5, 0, 8, 5, 2, 3),
(6, 3, 'Menolak karena takut gagal', -2, 0, 2, -3, 5, 0),

-- Scenario 4
(7, 4, 'Memanggil semua pihak untuk diskusi terbuka', 0, 8, 7, -1, 5, 5),
(8, 4, 'Mengambil keputusan sendiri untuk menyelesaikan konflik', 5, -2, 8, 3, 2, 4),

-- Scenario 5
(9, 5, 'Langsung menegur yang melakukan ketidakadilan', 8, -5, 2, 5, 1, 0),
(10, 5, 'Mendukung korban dan mencari solusi bersama', -2, 10, 5, 0, 3, 3),

-- Scenario 6
(11, 6, 'Mengatur ulang prioritas dan fokus menyelesaikan tugas', 0, 0, 8, 2, 3, 10),
(12, 6, 'Meminta bantuan tim untuk menyelesaikan tepat waktu', -1, 8, 5, 0, 2, 7),

-- Scenario 7
(13, 7, 'Menjaga rahasia teman dengan konsisten', 0, 10, 5, 0, 2, 3),
(14, 7, 'Memberitahu orang lain karena khawatir teman salah langkah', 5, -2, 2, 3, 3, 0),

-- Scenario 8
(15, 8, 'Mencoba skill baru meski sulit', 0, 0, 8, 2, 5, 10),
(16, 8, 'Menolak karena merasa tidak kompeten', -2, 0, 2, -3, 5, 0),

-- Scenario 9
(17, 9, 'Mengakui kesalahan dan meminta maaf', -2, 10, 5, -1, 5, 5),
(18, 9, 'Menutupi kesalahan agar tidak kehilangan muka', 8, -5, 0, 5, 0, -2),

-- Scenario 10
(19, 10, 'Ikut kegiatan spontan dan nikmati momen', 2, 3, 5, 5, 2, 5),
(20, 10, 'Menolak dan tetap dengan rencana awal', -2, 0, 5, -1, 3, 3);

-- --------------------------------------------------------

--
-- Table structure for table `scenarios`
--

CREATE TABLE `scenarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(150) NOT NULL,
  `description` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `scenarios`
--

INSERT INTO `scenarios` (`id`, `title`, `description`) VALUES
(1, 'Dikritik di Depan Umum', 'Kamu sedang presentasi di kantor dan atasanmu mengkritik ide yang kamu ajukan di depan tim. Bagaimana reaksimu?'),
(2, 'Teman Tidak Tepat Janji', 'Seorang teman dekatmu berjanji untuk membantumu dalam proyek penting, tapi ia tiba-tiba tidak hadir. Apa yang kamu lakukan?'),
(3, 'Kesempatan Karir Baru', 'Kamu mendapat tawaran pekerjaan baru dengan gaji tinggi, tapi posisi dan tanggung jawabnya sangat menantang. Apakah kamu menerima?'),
(4, 'Konflik Tim', 'Tim kerjamu mengalami perselisihan yang mulai mengganggu produktivitas. Apa langkahmu untuk menangani situasi ini?'),
(5, 'Melihat Ketidakadilan', 'Kamu melihat rekan kerja diperlakukan tidak adil oleh manajer. Bagaimana kamu menanggapi hal ini?'),
(6, 'Deadline Mendadak', 'Atasan memberimu tugas dengan deadline yang sangat dekat, melebihi kapasitas normal. Bagaimana kamu menghadapinya?'),
(7, 'Rahasia Teman', 'Seorang teman menceritakan rahasia besar kepadamu dan memintamu untuk tidak memberitahu siapapun. Apa yang kamu lakukan?'),
(8, 'Belajar Hal Baru', 'Kamu diminta mempelajari skill baru di luar zona nyamanmu untuk proyek penting. Apakah kamu mau mencobanya?'),
(9, 'Kesalahan Besar', 'Kamu melakukan kesalahan yang berdampak besar pada tim. Bagaimana kamu menanganinya?'),
(10, 'Ajakan Spontan', 'Teman mengajakmu ikut kegiatan spontan di akhir pekan padahal kamu punya rencana lain. Apa yang kamu lakukan?');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `is_assessed` TINYINT(1) DEFAULT 0,
  `xp` INT DEFAULT 0,
  `level` INT DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `is_assessed`) VALUES
(1, 'Admin', 'admin@gmail.com', '123', 'admin', 1),
(2, 'nel', 'nel@gmail.com', '123', 'user', 0);

-- --------------------------------------------------------

--
-- Table structure for table `trait_transactions`
--

CREATE TABLE `trait_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `trait_name` varchar(50) DEFAULT NULL,
  `amount` FLOAT DEFAULT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `traits`
--

CREATE TABLE `traits` (
  `user_id` int(11) NOT NULL,
  `ego` FLOAT DEFAULT 50,
  `empati` FLOAT DEFAULT 50,
  `logika` FLOAT DEFAULT 50,
  `impulsif` FLOAT DEFAULT 50,
  `overthinking` FLOAT DEFAULT 50,
  `fokus` FLOAT DEFAULT 50,
  PRIMARY KEY (`user_id`),
  CONSTRAINT `traits_ibfk_1`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `traits`
--

INSERT INTO `traits` (`user_id`, `ego`, `empati`, `logika`, `impulsif`, `overthinking`, `fokus`) VALUES
(2, 50, 50, 50, 50, 50, 50);

-- --------------------------------------------------------

--
-- Table structure for table `user_choices`
--

CREATE TABLE `user_choices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `scenario_id` int(11) NOT NULL,
  `choice_id` int(11) NOT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY unique_user_scenario (user_id, scenario_id, choice_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Triggers `user_choices`
--

DELIMITER $$

CREATE TRIGGER after_user_choice_insert
AFTER INSERT ON user_choices
FOR EACH ROW
BEGIN

    DECLARE delta_ego FLOAT DEFAULT 0;
    DECLARE delta_empati FLOAT DEFAULT 0;
    DECLARE delta_logika FLOAT DEFAULT 0;
    DECLARE delta_impulsif FLOAT DEFAULT 0;
    DECLARE delta_overthinking FLOAT DEFAULT 0;
    DECLARE delta_fokus FLOAT DEFAULT 0;
    DECLARE total_xp FLOAT DEFAULT 0;

    SELECT
        c.ego_effect *
        CASE
            WHEN t.ego < 50 THEN 0.5
            WHEN t.ego < 80 THEN 0.3
            WHEN t.ego < 90 THEN 0.2
            WHEN t.ego < 97 THEN 0.05
            ELSE 0.01
        END,

        c.empati_effect *
        CASE
            WHEN t.empati < 50 THEN 0.5
            WHEN t.empati < 80 THEN 0.3
            WHEN t.empati < 90 THEN 0.2
            WHEN t.empati < 97 THEN 0.05
            ELSE 0.01
        END,

        c.logika_effect *
        CASE
            WHEN t.logika < 50 THEN 0.5
            WHEN t.logika < 80 THEN 0.3
            WHEN t.logika < 90 THEN 0.2
            WHEN t.logika < 97 THEN 0.05
            ELSE 0.01
        END,

        c.impulsif_effect *
        CASE
            WHEN t.impulsif < 50 THEN 0.5
            WHEN t.impulsif < 80 THEN 0.3
            WHEN t.impulsif < 90 THEN 0.2
            WHEN t.impulsif < 97 THEN 0.05
            ELSE 0.01
        END,

        c.overthinking_effect *
        CASE
            WHEN t.overthinking < 50 THEN 0.5
            WHEN t.overthinking < 80 THEN 0.3
            WHEN t.overthinking < 90 THEN 0.2
            WHEN t.overthinking < 97 THEN 0.05
            ELSE 0.01
        END,

        c.fokus_effect *
        CASE
            WHEN t.fokus < 50 THEN 0.5
            WHEN t.fokus < 80 THEN 0.3
            WHEN t.fokus < 90 THEN 0.2
            WHEN t.fokus < 97 THEN 0.05
            ELSE 0.01
        END

    INTO
        delta_ego,
        delta_empati,
        delta_logika,
        delta_impulsif,
        delta_overthinking,
        delta_fokus

    FROM traits t
    JOIN choices c ON c.id = NEW.choice_id
    WHERE t.user_id = NEW.user_id;

    UPDATE traits
    SET
        ego = LEAST(100, GREATEST(0, ego + delta_ego)),
        empati = LEAST(100, GREATEST(0, empati + delta_empati)),
        logika = LEAST(100, GREATEST(0, logika + delta_logika)),
        impulsif = LEAST(100, GREATEST(0, impulsif + delta_impulsif)),
        overthinking = LEAST(100, GREATEST(0, overthinking + delta_overthinking)),
        fokus = LEAST(100, GREATEST(0, fokus + delta_fokus))
    WHERE user_id = NEW.user_id;

    INSERT INTO trait_transactions (user_id, trait_name, amount)
    SELECT NEW.user_id, 'ego', delta_ego WHERE delta_ego != 0;

    INSERT INTO trait_transactions (user_id, trait_name, amount)
    SELECT NEW.user_id, 'empati', delta_empati WHERE delta_empati != 0;

    INSERT INTO trait_transactions (user_id, trait_name, amount)
    SELECT NEW.user_id, 'logika', delta_logika WHERE delta_logika != 0;

    INSERT INTO trait_transactions (user_id, trait_name, amount)
    SELECT NEW.user_id, 'impulsif', delta_impulsif WHERE delta_impulsif != 0;

    INSERT INTO trait_transactions (user_id, trait_name, amount)
    SELECT NEW.user_id, 'overthinking', delta_overthinking WHERE delta_overthinking != 0;

    INSERT INTO trait_transactions (user_id, trait_name, amount)
    SELECT NEW.user_id, 'fokus', delta_fokus WHERE delta_fokus != 0;

    SET total_xp =
        ABS(delta_ego) +
        ABS(delta_empati) +
        ABS(delta_logika) +
        ABS(delta_impulsif) +
        ABS(delta_overthinking) +
        ABS(delta_fokus);

    UPDATE users SET xp = xp + FLOOR(total_xp) WHERE id = NEW.user_id;
    UPDATE users SET level = FLOOR(xp / 100) + 1 WHERE id = NEW.user_id;

END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Structure for view `personality_type`
--


CREATE OR REPLACE VIEW personality_type AS
SELECT 
    u.name AS name,
    GREATEST(t.ego, t.empati, t.logika, t.impulsif, t.overthinking, t.fokus) AS highest_score,
    CASE
        WHEN t.ego >= t.empati 
         AND t.ego >= t.logika 
         AND t.ego >= t.impulsif 
         AND t.ego >= t.overthinking 
         AND t.ego >= t.fokus 
            THEN 'The Dominant Ego'

        WHEN t.empati >= t.ego 
         AND t.empati >= t.logika 
         AND t.empati >= t.impulsif 
         AND t.empati >= t.overthinking 
         AND t.empati >= t.fokus 
            THEN 'The Empathetic Soul'

        WHEN t.logika >= t.ego 
         AND t.logika >= t.empati 
         AND t.logika >= t.impulsif 
         AND t.logika >= t.overthinking 
         AND t.logika >= t.fokus 
            THEN 'The Strategic Thinker'

        WHEN t.impulsif >= t.ego 
         AND t.impulsif >= t.empati 
         AND t.impulsif >= t.logika 
         AND t.impulsif >= t.overthinking 
         AND t.impulsif >= t.fokus 
            THEN 'The Risk Taker'

        WHEN t.overthinking >= t.ego 
         AND t.overthinking >= t.empati 
         AND t.overthinking >= t.logika 
         AND t.overthinking >= t.impulsif 
         AND t.overthinking >= t.fokus 
            THEN 'The Silent Analyzer'

        ELSE 'The Focused Mind'
    END AS personality

FROM users u
JOIN traits t ON u.id = t.user_id;


-- --
-- -- Indexes for dumped tables
-- --

-- --
-- Indexes for table `choices`
--
ALTER TABLE `choices`
  ADD KEY `scenario_id` (`scenario_id`);

-- --
-- -- Indexes for table `scenarios`
-- --
-- ALTER TABLE `scenarios`
--   ADD PRIMARY KEY (`id`);

-- --
-- -- Indexes for table `traits`
-- --
-- ALTER TABLE `traits`
--   ADD PRIMARY KEY (`user_id`);

-- --
-- Indexes for table `trait_transactions`
--
ALTER TABLE `trait_transactions`
  ADD KEY `user_id` (`user_id`);

-- --
-- -- AUTO_INCREMENT for dumped tables
-- --

-- --
-- -- AUTO_INCREMENT for table `choices`
-- --
-- ALTER TABLE `choices`
--   MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT;

-- --
-- -- AUTO_INCREMENT for table `scenarios`
-- --
-- ALTER TABLE `scenarios`
--   MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT;

-- --
-- -- AUTO_INCREMENT for table `trait_transactions`
-- --
-- ALTER TABLE `trait_transactions`
--   MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

-- --
-- -- AUTO_INCREMENT for table `users`
-- --
-- ALTER TABLE `users`
--   MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT;

-- --
-- -- AUTO_INCREMENT for table `user_choices`
-- --
-- ALTER TABLE `user_choices`
--   MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `choices`
--
ALTER TABLE `choices`
  ADD CONSTRAINT `choices_ibfk_1` FOREIGN KEY (`scenario_id`) REFERENCES `scenarios` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `traits`
--
-- ALTER TABLE `traits`
--   ADD CONSTRAINT `traits_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `trait_transactions`
--
ALTER TABLE `trait_transactions`
  ADD CONSTRAINT `trait_transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_choices`
--
ALTER TABLE `user_choices`
  ADD CONSTRAINT `user_choices_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_choices_ibfk_2` FOREIGN KEY (`scenario_id`) REFERENCES `scenarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_choices_ibfk_3` FOREIGN KEY (`choice_id`) REFERENCES `choices` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
