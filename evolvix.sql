-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/

--

-- Host: 127.0.0.1
-- Generation Time: May 20, 2026 at 10:54 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

DROP DATABASE IF EXISTS evolvix;
CREATE DATABASE evolvix;
USE evolvix;

--
-- Database: `evolvix`
--

-- --------------------------------------------------------

--
-- Table structure for table `personality_results`
--

CREATE TABLE `personality_results` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `mbti_code` varchar(10) DEFAULT NULL,
  `personality` varchar(150) DEFAULT NULL,
  `archetype` varchar(150) DEFAULT NULL,
  `personality_paragraph` longtext DEFAULT NULL,
  `social_type` varchar(50) DEFAULT NULL,
  `career` longtext DEFAULT NULL,
  `relationship` longtext DEFAULT NULL,
  `weakness` longtext DEFAULT NULL,
  `hobby` longtext DEFAULT NULL,
  `self_improvement` longtext DEFAULT NULL,
  `recommendations` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `personality_results`
--

INSERT INTO `personality_results` (`id`, `user_id`, `mbti_code`, `personality`, `archetype`, `personality_paragraph`, `social_type`, `career`, `relationship`, `weakness`, `hobby`, `self_improvement`, `recommendations`, `created_at`, `dominant_intelligence`) VALUES

(1, 2, 'INFJ-T', 'The Advocate', 'The Visionary Sage', 'Anda adalah seorang individu reflektif dengan kedalaman emosional dan intuisi yang sangat tajam. Memiliki kemampuan alami untuk melihat pola tersembunyi dalam perilaku manusia dan situasi kompleks. Fokus utama Anda adalah mencari makna otentik di setiap aspek kehidupan, serta cenderung didorong oleh nilai-nilai idealisme yang kuat untuk menciptakan perubahan positif yang berdampak jangka panjang bagi lingkungan sekitar.', 'Introvert (Highly Sensitive & Analytical)', 'Strategic Planner, UI/UX Systems Designer, Behavioral Researcher, Clinical Psychologist, Full-Stack Software Architect', 'Cenderung memilih hubungan interpersonal yang mendalam, selektif, dan penuh komitmen loyalitas tinggi dibandingkan relasi sosial yang superfisial.', 'Rentan terhadap overthinking kronis, perfeksionisme ekstrem yang menghambat eksekusi, serta kecenderungan memikul beban emosional orang lain secara berlebihan.', 'Creative Writing, Analisis Logika/Filsafat, Membaca Buku Teoretis, Eksperimen Coding Proyek Sampingan', 'Latihlah teknik artikulasi keputusan taktis secara cepat tanpa terjebak dalam pusaran analisis yang tiada akhir (analysis paralysis), serta tetapkan batasan emosional yang tegas antara empati pribadi dengan masalah eksternal.', 'Prioritaskan pengelolaan energi mental secara berkala. Fokuskan visi strategis Anda pada proyek-proyek berbasis software engineering atau riset perilaku yang memiliki nilai kebermanfaatan nyata, serta luangkan waktu untuk refleksi sunyi (silent retreat) guna menjaga stabilitas core vector psikologis Anda.', '2026-05-20 20:53:51', 'Emotional Intelligence');

-- --------------------------------------------------------
--
-- Stand-in structure for view `personality_type`
-- (See below for the actual view)
--

CREATE TABLE `personality_type` (
`user_id` int(11)
,`name` varchar(150)
,`mbti_code` varchar(4)
,`personality` varchar(12)
);

-- --------------------------------------------------------

--
-- Table structure for table `scenarios`
--

CREATE TABLE `scenarios` (
  `id` int(11) NOT NULL,
  `question_code` varchar(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `category` varchar(10) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `context` text DEFAULT NULL,
  `min_label` varchar(100) DEFAULT NULL,
  `max_label` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `scenarios`
--

INSERT INTO `scenarios` (`id`, `question_code`, `title`, `category`, `type`, `context`, `min_label`, `max_label`, `created_at`) VALUES
(1, 'iq1', 'Pattern Logic', 'IQ', 'case-study', '2, 4, 8, 16, ?', NULL, NULL, '2026-05-20 20:53:51'),
(2, 'iq2', 'System Failure Analysis', 'IQ', 'situational', 'Aplikasi crash tepat sebelum tenggat waktu. Apa tindakan pertama Anda?', NULL, NULL, '2026-05-20 20:53:51'),
(3, 'iq3', 'Focus Scale', 'IQ', 'slider', 'Seberapa sering gangguan mempengaruhi alur kerja Anda?', 'Tidak pernah', 'Selalu', '2026-05-20 20:53:51'),
(4, 'iq4', 'Association Thinking', 'IQ', 'association', 'Kode adalah untuk Aplikasi, sebagaimana Cetak Biru adalah untuk?', NULL, NULL, '2026-05-20 20:53:51'),
(5, 'iq5', 'Ranking Priorities', 'IQ', 'ranking', 'Urutkan langkah-langkah penyelesaian bug', NULL, NULL, '2026-05-20 20:53:51'),
(6, 'iq6', 'Critical Dilemma', 'IQ', 'dilemma', 'Kode yang bersih atau pengiriman cepat?', NULL, NULL, '2026-05-20 20:53:51'),
(7, 'iq7', 'Sequence Solver', 'IQ', 'case-study', '5, 10, 20, 40, ?', NULL, NULL, '2026-05-20 20:53:51'),
(8, 'iq8', 'Deadline Optimization', 'IQ', 'situational', 'Waktu terbatas untuk menyelesaikan proyek.', NULL, NULL, '2026-05-20 20:53:51'),
(9, 'iq9', 'Memory Recall', 'IQ', 'slider', 'Seberapa sering Anda lupa detail tugas?', 'Tidak pernah', 'Selalu', '2026-05-20 20:53:51'),
(10, 'iq10', 'Analogy Test', 'IQ', 'association', 'Keyboard adalah untuk Input, sebagaimana Monitor adalah untuk?', NULL, NULL, '2026-05-20 20:53:51'),
(11, 'iq11', 'Decision Ranking', 'IQ', 'ranking', 'Urutkan prioritas startup', NULL, NULL, '2026-05-20 20:53:51'),
(12, 'iq12', 'Logic Tradeoff', 'IQ', 'dilemma', 'Produk sempurna nanti atau produk yang layak sekarang?', NULL, NULL, '2026-05-20 20:53:51'),
(13, 'iq13', 'Math Progression', 'IQ', 'case-study', '3, 6, 12, 24, ?', NULL, NULL, '2026-05-20 20:53:51'),
(14, 'iq14', 'Problem Isolation', 'IQ', 'situational', 'API gagal secara tak terduga.', NULL, NULL, '2026-05-20 20:53:51'),
(15, 'iq15', 'Concentration Scale', 'IQ', 'slider', 'Berapa lama Anda bisa fokus secara mendalam?', 'Menit', 'Jam', '2026-05-20 20:53:51'),
(16, 'iq16', 'Concept Link', 'IQ', 'association', 'Algoritma adalah untuk Logika, sebagaimana Melukis adalah untuk?', NULL, NULL, '2026-05-20 20:53:51'),
(17, 'iq17', 'Priority Mapping', 'IQ', 'ranking', 'Urutkan proses rilis perangkat lunak', NULL, NULL, '2026-05-20 20:53:51'),
(18, 'iq18', 'Execution Choice', 'IQ', 'dilemma', 'Berpikir lebih lama atau bertindak lebih cepat?', NULL, NULL, '2026-05-20 20:53:51'),
(19, 'iq19', 'Pattern Puzzle', 'IQ', 'case-study', '1, 1, 2, 3, 5, ?', NULL, NULL, '2026-05-20 20:53:51'),
(20, 'iq20', 'Strategic Planning', 'IQ', 'situational', 'Proyek besar dengan persyaratan yang tidak jelas.', NULL, NULL, '2026-05-20 20:53:51'),
(21, 'eq1', 'Conflict Response', 'EQ', 'situational', 'Teman mengkritik proyek Anda dengan keras.', NULL, NULL, '2026-05-20 20:53:51'),
(22, 'eq2', 'Empathy Scale', 'EQ', 'slider', 'Seberapa dalam emosi orang lain mempengaruhi Anda?', 'Rendah', 'Tinggi', '2026-05-20 20:53:51'),
(23, 'eq3', 'Emotion Association', 'EQ', 'association', 'Kesedihan paling terasa seperti?', NULL, NULL, '2026-05-20 20:53:51'),
(24, 'eq4', 'Pressure Handling', 'EQ', 'situational', 'Tim menyalahkan Anda secara tidak adil.', NULL, NULL, '2026-05-20 20:53:51'),
(25, 'eq5', 'Social Sensitivity', 'EQ', 'slider', 'Seberapa cepat Anda menyadari ketidaknyamanan orang lain?', 'Lambat', 'Seketika', '2026-05-20 20:53:51'),
(26, 'eq6', 'Empathy Link', 'EQ', 'association', 'Kebaikan hati terasa seperti?', NULL, NULL, '2026-05-20 20:53:51'),
(27, 'eq7', 'Listening Priority', 'EQ', 'ranking', 'Urutkan tindakan mendengarkan yang efektif', NULL, NULL, '2026-05-20 20:53:51'),
(28, 'eq8', 'Truth Dilemma', 'EQ', 'dilemma', 'Kebenaran yang jujur atau kebohongan yang menenangkan?', NULL, NULL, '2026-05-20 20:53:51'),
(29, 'eq9', 'Criticism Reaction', 'EQ', 'situational', 'Guru mengatakan hasil kerja Anda mengecewakan.', NULL, NULL, '2026-05-20 20:53:51'),
(30, 'eq10', 'Patience Scale', 'EQ', 'slider', 'Seberapa sabar Anda dengan orang yang lambat belajar?', 'Rendah', 'Tinggi', '2026-05-20 20:53:51'),
(31, 'eq11', 'Stress Meaning', 'EQ', 'association', 'Stres terasa seperti?', NULL, NULL, '2026-05-20 20:53:51'),
(32, 'eq12', 'Apology Ranking', 'EQ', 'ranking', 'Urutkan prioritas permintaan maaf', NULL, NULL, '2026-05-20 20:53:51'),
(33, 'eq13', 'Friendship Choice', 'EQ', 'dilemma', 'Mendukung teman atau mengonfrontasi kesalahannya?', NULL, NULL, '2026-05-20 20:53:51'),
(34, 'eq14', 'Emotional Trigger', 'EQ', 'situational', 'Seseorang mengabaikan usaha Anda.', NULL, NULL, '2026-05-20 20:53:51'),
(35, 'eq15', 'Compassion Scale', 'EQ', 'slider', 'Seberapa sering Anda membantu orang yang sedang berjuang?', 'Jarang', 'Sering', '2026-05-20 20:53:51'),
(36, 'eq16', 'Connection Symbol', 'EQ', 'association', 'Persahabatan terasa seperti?', NULL, NULL, '2026-05-20 20:53:51'),
(37, 'eq17', 'Emotion Ranking', 'EQ', 'ranking', 'Urutkan langkah kematangan emosional', NULL, NULL, '2026-05-20 20:53:51'),
(38, 'eq18', 'Forgiveness Dilemma', 'EQ', 'dilemma', 'Memaafkan dengan cepat atau menuntut pertanggungjawaban?', NULL, NULL, '2026-05-20 20:53:51'),
(39, 'eq19', 'Unexpected Insult', 'EQ', 'situational', 'Seseorang asing menghina Anda di depan umum.', NULL, NULL, '2026-05-20 20:53:51'),
(40, 'eq20', 'Self Awareness', 'EQ', 'slider', 'Seberapa sadar Anda terhadap emosi diri sendiri?', 'Tidak sadar', 'Sangat sadar', '2026-05-20 20:53:51'),
(41, 'aq1', 'Unexpected Change', 'AQ', 'situational', 'Aturan proyek berubah dalam semalam.', NULL, NULL, '2026-05-20 20:53:51'),
(42, 'aq2', 'Stress Scale', 'AQ', 'slider', 'Seberapa baik Anda menangani ketidakpastian?', 'Buruk', 'Sangat Baik', '2026-05-20 20:53:51'),
(43, 'aq3', 'Crisis Association', 'AQ', 'association', 'Kegagalan terasa seperti?', NULL, NULL, '2026-05-20 20:53:51'),
(44, 'aq4', 'Deadline Pressure', 'AQ', 'situational', 'Anda hanya memiliki sisa 2 jam untuk menyelesaikan pekerjaan.', NULL, NULL, '2026-05-20 20:53:51'),
(45, 'aq5', 'Adaptation Ranking', 'AQ', 'ranking', 'Urutkan langkah adaptasi Anda', NULL, NULL, '2026-05-20 20:53:51'),
(46, 'aq6', 'Change Dilemma', 'AQ', 'dilemma', 'Metode lama berhasil, metode baru berisiko.', NULL, NULL, '2026-05-20 20:53:51'),
(47, 'aq7', 'Recovery Speed', 'AQ', 'slider', 'Seberapa cepat Anda pulih setelah mengalami kemunduran?', 'Lambat', 'Cepat', '2026-05-20 20:53:51'),
(48, 'aq8', 'Obstacle Response', 'AQ', 'situational', 'Rencana Anda tiba-tiba gagal.', NULL, NULL, '2026-05-20 20:53:51'),
(49, 'aq9', 'Pressure Meaning', 'AQ', 'association', 'Tekanan adalah?', NULL, NULL, '2026-05-20 20:53:51'),
(50, 'aq10', 'Learning Failure', 'AQ', 'case-study', 'Gagal ujian. Langkah selanjutnya?', NULL, NULL, '2026-05-20 20:53:51'),
(51, 'aq11', 'Resilience Scale', 'AQ', 'slider', 'Seberapa sering kegagalan memotivasi Anda?', 'Tidak pernah', 'Selalu', '2026-05-20 20:53:51'),
(52, 'aq12', 'Unexpected Feedback', 'AQ', 'situational', 'Umpan balik negatif datang secara tiba-tiba.', NULL, NULL, '2026-05-20 20:53:51'),
(53, 'aq13', 'Challenge Ranking', 'AQ', 'ranking', 'Urutkan respons tantangan tersulit', NULL, NULL, '2026-05-20 20:53:51'),
(54, 'aq14', 'Risk Decision', 'AQ', 'dilemma', 'Hadiah besar, hasil tidak pasti.', NULL, NULL, '2026-05-20 20:53:51'),
(55, 'aq15', 'Flexibility Check', 'AQ', 'slider', 'Seberapa mudah Anda beralih rencana?', 'Sulit', 'Mudah', '2026-05-20 20:53:51'),
(56, 'aq16', 'Failure Symbol', 'AQ', 'association', 'Kegagalan menyerupai?', NULL, NULL, '2026-05-20 20:53:51'),
(57, 'aq17', 'Critical Pivot', 'AQ', 'case-study', 'Tren pasar berubah tiba-tiba.', NULL, NULL, '2026-05-20 20:53:51'),
(58, 'aq18', 'Mental Recovery', 'AQ', 'situational', 'Burnout setelah kegagalan.', NULL, NULL, '2026-05-20 20:53:51'),
(59, 'aq19', 'Adjustment Speed', 'AQ', 'slider', 'Seberapa cepat Anda beradaptasi secara sosial?', 'Lambat', 'Cepat', '2026-05-20 20:53:51'),
(60, 'aq20', 'Breaking Point', 'AQ', 'dilemma', 'Terlalu banyak tekanan. Apa sekarang?', NULL, NULL, '2026-05-20 20:53:51'),
(61, 'sq1', 'Purpose Reflection', 'SQ', 'situational', 'Anda gagal meskipun sudah berusaha keras.', NULL, NULL, '2026-05-20 20:53:51'),
(62, 'sq2', 'Inner Peace Scale', 'SQ', 'slider', 'Seberapa damai Anda saat sendirian?', 'Gelisah', 'Damai', '2026-05-20 20:53:51'),
(63, 'sq3', 'Life Meaning', 'SQ', 'association', 'Hidup paling terasa seperti?', NULL, NULL, '2026-05-20 20:53:51'),
(64, 'sq4', 'Silent Reflection', 'SQ', 'situational', 'Anda memiliki waktu luang sendirian.', NULL, NULL, '2026-05-20 20:53:51'),
(65, 'sq5', 'Purpose Ranking', 'SQ', 'ranking', 'Urutkan apa yang paling penting dalam hidup', NULL, NULL, '2026-05-20 20:53:51'),
(66, 'sq6', 'Ethical Dilemma', 'SQ', 'dilemma', 'Kesuksesan menuntut pengorbanan nilai-nilai diri.', NULL, NULL, '2026-05-20 20:53:51'),
(67, 'sq7', 'Gratitude Scale', 'SQ', 'slider', 'Seberapa sering Anda merasa bersyukur?', 'Jarang', 'Selalu', '2026-05-20 20:53:51'),
(68, 'sq8', 'Loss Response', 'SQ', 'situational', 'Anda kehilangan sesuatu yang berharga.', NULL, NULL, '2026-05-20 20:53:51'),
(69, 'sq9', 'Spiritual Symbol', 'SQ', 'association', 'Kedamaian terasa seperti?', NULL, NULL, '2026-05-20 20:53:51'),
(70, 'sq10', 'Hardship Lesson', 'SQ', 'case-study', 'Fase yang sulit muncul.', NULL, NULL, '2026-05-20 20:53:51'),
(71, 'sq11', 'Forgiveness Scale', 'SQ', 'slider', 'Seberapa mudah Anda memaafkan?', 'Sulit', 'Mudah', '2026-05-20 20:53:51'),
(72, 'sq12', 'Unexpected Kindness', 'SQ', 'situational', 'Orang asing membantu Anda dengan sangat baik.', NULL, NULL, '2026-05-20 20:53:51'),
(73, 'sq13', 'Value Ranking', 'SQ', 'ranking', 'Urutkan nilai-nilai tertinggi Anda', NULL, NULL, '2026-05-20 20:53:51'),
(74, 'sq14', 'Truth Dilemma', 'SQ', 'dilemma', 'Kebenaran menyakiti seseorang yang Anda sayangi.', NULL, NULL, '2026-05-20 20:53:51'),
(75, 'sq15', 'Mindfulness Scale', 'SQ', 'slider', 'Seberapa hadir (mindful) Anda setiap hari?', 'Terdistraksi', 'Hadir Sepenuhnya', '2026-05-20 20:53:51'),
(76, 'sq16', 'Purpose Symbol', 'SQ', 'association', 'Tujuan (Purpose) itu seperti?', NULL, NULL, '2026-05-20 20:53:51'),
(77, 'sq17', 'Moral Conflict', 'SQ', 'case-study', 'Melakukan hal yang benar membuat Anda kehilangan kesuksesan.', NULL, NULL, '2026-05-20 20:53:51'),
(78, 'sq18', 'Solitude Growth', 'SQ', 'situational', 'Anda menghabiskan satu hari sendirian.', NULL, NULL, '2026-05-20 20:53:51'),
(79, 'sq19', 'Acceptance Scale', 'SQ', 'slider', 'Seberapa baik Anda menerima ketidakpastian?', 'Buruk', 'Sepenuhnya', '2026-05-20 20:53:51'),
(80, 'sq20', 'Ultimate Meaning', 'SQ', 'dilemma', 'Apakah Anda akan mengorbankan kenyamanan demi tujuan hidup?', NULL, NULL, '2026-05-20 20:53:51');

-- --------------------------------------------------------

--
-- Table structure for table `scenario_options`
--

CREATE TABLE `scenario_options` (
  `id` int(11) NOT NULL,
  `scenario_id` int(11) DEFAULT NULL,
  `option_text` text DEFAULT NULL,
  `threshold` varchar(50) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `scenario_options`
--

INSERT INTO `scenario_options` (`id`, `scenario_id`, `option_text`, `threshold`, `sort_order`) VALUES
(1, 1, '32', NULL, 1),
(2, 1, '24', NULL, 2),
(3, 2, 'Periksa log secara sistematis', NULL, 1),
(4, 2, 'Melakukan perbaikan cepat acak', NULL, 2),
(5, 3, NULL, 'low', 1),
(6, 3, NULL, 'high', 2),
(7, 4, 'Bangunan', NULL, 1),
(8, 4, 'Pelukis', NULL, 2),
(9, 5, 'Memahami masalah', NULL, 1),
(10, 5, 'Menganalisis log', NULL, 2),
(11, 5, 'Menguji perbaikan', NULL, 3),
(12, 5, 'Menyebarkan (Deploy)', NULL, 4),
(13, 6, 'Kode yang bersih', NULL, 1),
(14, 6, 'Pengiriman cepat', NULL, 2),
(15, 7, '80', NULL, 1),
(16, 7, '60', NULL, 2),
(17, 8, 'Prioritaskan modul kritis', NULL, 1),
(18, 8, 'Mengerjakan bagian secara acak', NULL, 2),
(19, 9, NULL, 'low', 1),
(20, 9, NULL, 'high', 2),
(21, 10, 'Output', NULL, 1),
(22, 10, 'Sinyal', NULL, 2),
(23, 11, 'Riset pasar', NULL, 1),
(24, 11, 'Prototipe', NULL, 2),
(25, 11, 'Pengujian', NULL, 3),
(26, 11, 'Peluncuran', NULL, 4),
(27, 12, 'Sempurna nanti', NULL, 1),
(28, 12, 'Layak sekarang', NULL, 2),
(29, 13, '48', NULL, 1),
(30, 13, '36', NULL, 2),
(31, 14, 'Lacak endpoint secara sistematis', NULL, 1),
(32, 14, 'Restart semuanya', NULL, 2),
(33, 15, NULL, 'high', 1),
(34, 15, NULL, 'low', 2),
(35, 16, 'Kreativitas', NULL, 1),
(36, 16, 'Kecepatan', NULL, 2),
(37, 17, 'Perencanaan', NULL, 1),
(38, 17, 'Pengkodean', NULL, 2),
(39, 17, 'Pengujian', NULL, 3),
(40, 17, 'Penyebaran (Deploying)', NULL, 4),
(41, 18, 'Berpikir lebih lama', NULL, 1),
(42, 18, 'Bertindak lebih cepat', NULL, 2),
(43, 19, '8', NULL, 1),
(44, 19, '7', NULL, 2),
(45, 20, 'Klarifikasi tujuan terlebih dahulu', NULL, 1),
(46, 20, 'Mulai coding segera', NULL, 2),
(47, 21, 'Mendengarkan dengan tenang', NULL, 1),
(48, 21, 'Membela diri secara agresif', NULL, 2),
(49, 22, NULL, 'high', 1),
(50, 22, NULL, 'low', 2),
(51, 23, 'Refleksi', NULL, 1),
(52, 23, 'Kelemahan', NULL, 2),
(53, 24, 'Tetap tenang dan menjelaskan', NULL, 1),
(54, 24, 'Menyalahkan balik seketika', NULL, 2),
(55, 25, NULL, 'high', 1),
(56, 25, NULL, 'low', 2),
(57, 26, 'Koneksi', NULL, 1),
(58, 26, 'Kelemahan', NULL, 2),
(59, 27, 'Memahami', NULL, 1),
(60, 27, 'Merespons', NULL, 2),
(61, 27, 'Merefleksikan', NULL, 3),
(62, 27, 'Memberi saran', NULL, 4),
(63, 28, 'Kebenaran yang jujur', NULL, 1),
(64, 28, 'Kebohongan yang menenangkan', NULL, 2),
(65, 29, 'Merefleksikan dan memperbaiki', NULL, 1),
(66, 29, 'Merasa kalah', NULL, 2),
(67, 30, NULL, 'high', 1),
(68, 30, NULL, 'low', 2),
(69, 31, 'Tantangan pertumbuhan', NULL, 1),
(70, 31, 'Tanda kegagalan', NULL, 2),
(71, 32, 'Mengakui kesalahan', NULL, 1),
(72, 32, 'Berempati', NULL, 2),
(73, 32, 'Memperbaiki', NULL, 3),
(74, 32, 'Melanjutkan hidup', NULL, 4),
(75, 33, 'Mendukung dengan lembut', NULL, 1),
(76, 33, 'Mengonfrontasi secara langsung', NULL, 2),
(77, 34, 'Memahami alasan mereka', NULL, 1),
(78, 34, 'Mengambil hati (tersinggung)', NULL, 2),
(79, 35, NULL, 'high', 1),
(80, 35, NULL, 'low', 2),
(81, 36, 'Kepercayaan', NULL, 1),
(82, 36, 'Kenyamanan sesaat', NULL, 2),
(83, 37, 'Mengenali', NULL, 1),
(84, 37, 'Menerima', NULL, 2),
(85, 37, 'Memahami', NULL, 3),
(86, 37, 'Mengelola', NULL, 4),
(87, 38, 'Memaafkan', NULL, 1),
(88, 38, 'Menuntut pertanggungjawaban', NULL, 2),
(89, 39, 'Mengabaikan dengan tenang', NULL, 1),
(90, 39, 'Melawan balik', NULL, 2),
(91, 40, NULL, 'high', 1),
(92, 40, NULL, 'low', 2),
(93, 41, 'Beradaptasi dengan cepat', NULL, 1),
(94, 41, 'Mengeluh terlebih dahulu', NULL, 2),
(95, 42, NULL, 'high', 1),
(96, 42, NULL, 'low', 2),
(97, 43, 'Sebuah pelajaran', NULL, 1),
(98, 43, 'Sebuah akhir', NULL, 2),
(99, 44, 'Fokus lebih keras', NULL, 1),
(100, 44, 'Panik', NULL, 2),
(101, 45, 'Memahami', NULL, 1),
(102, 45, 'Menyesuaikan', NULL, 2),
(103, 45, 'Mengeksekusi', NULL, 3),
(104, 45, 'Meninjau', NULL, 4),
(105, 46, 'Coba metode baru', NULL, 1),
(106, 46, 'Tetap aman', NULL, 2),
(107, 47, NULL, 'high', 1),
(108, 47, NULL, 'low', 2),
(109, 48, 'Cari alternatif', NULL, 1),
(110, 48, 'Menyerah', NULL, 2),
(111, 49, 'Pertumbuhan', NULL, 1),
(112, 49, 'Bahaya', NULL, 2),
(113, 50, 'Analisis kesalahan', NULL, 1),
(114, 50, 'Menyalahkan pengajar', NULL, 2),
(115, 51, NULL, 'high', 1),
(116, 51, NULL, 'low', 2),
(117, 52, 'Memperbaiki diri', NULL, 1),
(118, 52, 'Mengabaikan', NULL, 2),
(119, 53, 'Tetap tenang', NULL, 1),
(120, 53, 'Analisis', NULL, 2),
(121, 53, 'Bertindak', NULL, 3),
(122, 53, 'Refleksi', NULL, 4),
(123, 54, 'Ambil risiko', NULL, 1),
(124, 54, 'Hindari risiko', NULL, 2),
(125, 55, NULL, 'high', 1),
(126, 55, NULL, 'low', 2),
(127, 56, 'Jembatan', NULL, 1),
(128, 56, 'Tembok', NULL, 2),
(129, 57, 'Pivot strategi', NULL, 1),
(130, 57, 'Menunggu secara pasif', NULL, 2),
(131, 58, 'Istirahat lalu mulai lagi', NULL, 1),
(132, 58, 'Berhenti sepenuhnya', NULL, 2),
(133, 59, NULL, 'high', 1),
(134, 59, NULL, 'low', 2),
(135, 60, 'Terjang dengan cerdas', NULL, 1),
(136, 60, 'Berhenti segera', NULL, 2),
(137, 61, 'Merefleksikan dan mencari makna', NULL, 1),
(138, 61, 'Merasa hidup tidak adil', NULL, 2),
(139, 62, NULL, 'high', 1),
(140, 62, NULL, 'low', 2),
(141, 63, 'Sebuah perjalanan', NULL, 1),
(142, 63, 'Sebuah beban', NULL, 2),
(143, 64, 'Merefleksikan secara mendalam', NULL, 1),
(144, 64, 'Mengalihkan perhatian sendiri', NULL, 2),
(145, 65, 'Tujuan (Purpose)', NULL, 1),
(146, 65, 'Kedamaian', NULL, 2),
(147, 65, 'Pertumbuhan', NULL, 3),
(148, 65, 'Koneksi', NULL, 4),
(149, 66, 'Pertahankan nilai-nilai', NULL, 1),
(150, 66, 'Ambil kesuksesan', NULL, 2),
(151, 67, NULL, 'high', 1),
(152, 67, NULL, 'low', 2),
(153, 68, 'Menerima dan belajar', NULL, 1),
(154, 68, 'Tetap menyimpan kepahitan', NULL, 2),
(155, 69, 'Air tenang', NULL, 1),
(156, 69, 'Keheningan yang kosong', NULL, 2),
(157, 70, 'Mencari makna', NULL, 1),
(158, 70, 'Mengeluh tanpa henti', NULL, 2),
(159, 71, NULL, 'high', 1),
(160, 71, NULL, 'low', 2),
(161, 72, 'Merasa terinspirasi', NULL, 1),
(162, 72, 'Mengabaikannya', NULL, 2),
(163, 73, 'Integritas', NULL, 1),
(164, 73, 'Kedamaian', NULL, 2),
(165, 73, 'Pertumbuhan', NULL, 3),
(166, 73, 'Welas asih (Compassion)', NULL, 4),
(167, 74, 'Katakan dengan lembut', NULL, 1),
(168, 74, 'Sembunyikan kebenaran', NULL, 2),
(169, 75, NULL, 'high', 1),
(170, 75, NULL, 'low', 2),
(171, 76, 'Sebuah kompas', NULL, 1),
(172, 76, 'Sebuah rantai', NULL, 2),
(173, 77, 'Pilih yang benar', NULL, 1),
(174, 77, 'Pilih kesuksesan', NULL, 2),
(175, 78, 'Bert BERTUMBUH melalui refleksi', NULL, 1),
(176, 78, 'Merasa kosong', NULL, 2),
(177, 79, NULL, 'high', 1),
(178, 79, NULL, 'low', 2),
(179, 80, 'Ya', NULL, 1),
(180, 80, 'Tidak', NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(50) DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'admin', 'admin@gmail.com', '123', 'admin', '2026-05-20 20:53:51'),
(2, 'nel', 'nel@gmail.com', '123', 'user', '2026-05-20 20:53:51'),
(3, 'alya', 'alya@gmail.com', '123', 'user', '2026-05-20 20:53:51'),
(4, 'bima', 'bima@gmail.com', '123', 'user', '2026-05-20 20:53:51'),
(5, 'sinta', 'sinta@gmail.com', '123', 'user', '2026-05-20 20:53:51');

-- --------------------------------------------------------

--
-- Table structure for table `user_answers`
--

CREATE TABLE `user_answers` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `scenario_id` int(11) DEFAULT NULL,
  `selected_option` text DEFAULT NULL,
  `score` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_answers`
--

INSERT INTO `user_answers` (`id`, `user_id`, `scenario_id`, `selected_option`, `score`, `created_at`) VALUES
(1, 2, 1, '32', 20, '2026-05-20 20:53:51'),
(2, 2, 2, 'Periksa log secara sistematis', 15, '2026-05-20 20:53:51'),
(3, 2, 21, 'Mendengarkan dengan tenang', 25, '2026-05-20 20:53:51'),
(4, 2, 22, 'high', 10, '2026-05-20 20:53:51'),
(5, 2, 41, 'Beradaptasi dengan cepat', 20, '2026-05-20 20:53:51'),
(6, 2, 42, 'high', 15, '2026-05-20 20:53:51'),
(7, 2, 61, 'Merefleksikan dan mencari makna', 30, '2026-05-20 20:53:51'),
(8, 2, 62, 'high', 20, '2026-05-20 20:53:51');

-- --------------------------------------------------------

--
-- Structure for view `personality_type`
--

DROP TABLE IF EXISTS `personality_type`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `personality_type`  AS WITH user_score_matrix AS (SELECT `ua`.`user_id` AS `user_id`, sum(case when `s`.`category` = 'EQ' then `ua`.`score` else 0 end) AS `total_eq`, sum(case when `s`.`category` = 'IQ' then `ua`.`score` else 0 end) AS `total_iq`, sum(case when `s`.`category` = 'AQ' then `ua`.`score` else 0 end) AS `total_aq`, sum(case when `s`.`category` = 'SQ' then `ua`.`score` else 0 end) AS `total_sq` FROM (`user_answers` `ua` join `scenarios` `s` on(`ua`.`scenario_id` = `s`.`id`)) GROUP BY `ua`.`user_id`)  SELECT `u`.`id` AS `user_id`, `u`.`name` AS `name`, concat(if(coalesce(`m`.`total_eq`,0) > coalesce(`m`.`total_iq`,0),'E','I'),if(coalesce(`m`.`total_iq`,0) > coalesce(`m`.`total_aq`,0),'L','O'),if(coalesce(`m`.`total_sq`,0) > coalesce(`m`.`total_aq`,0),'F','I'),if(coalesce(`m`.`total_eq`,0) + coalesce(`m`.`total_iq`,0) > coalesce(`m`.`total_aq`,0) + coalesce(`m`.`total_sq`,0),'T','D')) AS `mbti_code`, CASE WHEN concat(if(coalesce(`m`.`total_eq`,0) > coalesce(`m`.`total_iq`,0),'E','I'),if(coalesce(`m`.`total_iq`,0) > coalesce(`m`.`total_aq`,0),'L','O'),if(coalesce(`m`.`total_sq`,0) > coalesce(`m`.`total_aq`,0),'F','I'),if(coalesce(`m`.`total_eq`,0) + coalesce(`m`.`total_iq`,0) > coalesce(`m`.`total_aq`,0) + coalesce(`m`.`total_sq`,0),'T','D')) = 'ELFT' THEN 'The Vanguard' ELSE 'The Mediator' END AS `personality` FROM (`users` `u` left join `user_score_matrix` `m` on(`u`.`id` = `m`.`user_id`)))  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `personality_results`
--

ALTER TABLE `personality_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);
 
--
-- Indexes for table `scenarios`
--

ALTER TABLE `scenarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `question_code` (`question_code`);

--
-- Indexes for table `scenario_options`
--

ALTER TABLE `scenario_options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `scenario_id` (`scenario_id`);

--
-- Indexes for table `users`
--

ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_answers`
--

ALTER TABLE `user_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `scenario_id` (`scenario_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `personality_results`
--

ALTER TABLE `personality_results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `scenarios`
--

ALTER TABLE `scenarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `scenario_options`
--

ALTER TABLE `scenario_options`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=181;

--
-- AUTO_INCREMENT for table `users`
--

ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user_answers`
--

ALTER TABLE `user_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `personality_results`
--

ALTER TABLE `personality_results`
  ADD CONSTRAINT `personality_results_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scenario_options`
--

ALTER TABLE `scenario_options`
  ADD CONSTRAINT `scenario_options_ibfk_1` FOREIGN KEY (`scenario_id`) REFERENCES `scenarios` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_answers`
--

ALTER TABLE `user_answers`
  ADD CONSTRAINT `user_answers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_answers_ibfk_2` FOREIGN KEY (`scenario_id`) REFERENCES `scenarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;