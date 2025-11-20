-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql100.infinityfree.com
-- Waktu pembuatan: 19 Nov 2025 pada 05.48
-- Versi server: 10.6.22-MariaDB
-- Versi PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_40453752_arabian`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `evaluasi_manual`
--

CREATE TABLE `evaluasi_manual` (
  `id` int(11) NOT NULL,
  `student_id` varchar(10) NOT NULL,
  `chapter_id` int(11) NOT NULL,
  `evaluator_id` varchar(50) NOT NULL,
  `kategori` enum('pemahaman','partisipasi','analisis','konsistensi') NOT NULL,
  `nilai` int(11) NOT NULL,
  `komentar` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `evaluasi_manual`
--

INSERT INTO `evaluasi_manual` (`id`, `student_id`, `chapter_id`, `evaluator_id`, `kategori`, `nilai`, `komentar`, `created_at`, `updated_at`) VALUES
(1, 'ARI6232', 1, 'guru', 'partisipasi', 2, 'sangat pasif', '2025-11-19 10:26:11', '2025-11-19 10:26:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `materials`
--

CREATE TABLE `materials` (
  `id` int(11) NOT NULL,
  `chapter_id` int(11) NOT NULL,
  `section` enum('mufrodat','qiroah','hiwar','qowaid','quiz') NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_type` varchar(100) NOT NULL,
  `file_size` varchar(20) NOT NULL,
  `file_url` varchar(500) DEFAULT NULL,
  `view_count` int(11) DEFAULT 0,
  `download_count` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_by` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `materials`
--

INSERT INTO `materials` (`id`, `chapter_id`, `section`, `title`, `description`, `file_name`, `file_path`, `file_type`, `file_size`, `file_url`, `view_count`, `download_count`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'mufrodat', 'LOREM \\IPSUM', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.', '2025_Surat Pernyataan Beasiswa Mahasiswa Berprestasi NON KIP.pdf', '/home/vol4_3/infinityfree.com/if0_40453752/htdocs/includes/../uploads/mufrodat/2025_Surat_Pernyataan_Beasiswa_Mahasiswa_Berpresta_3f91a8ee687240f5.pdf', 'document', '42.09 KB', NULL, 0, 0, 1, NULL, '2025-11-19 09:35:22', '2025-11-19 09:35:22'),
(2, 1, 'mufrodat', 'LOREM IPSUN', 'public function beginTransaction() {     return $this->connection->beginTransaction(); }  public function commit() {     return $this->connection->commit(); }  public function rollBack() {     return $this->connection->rollBack(); }', 'SK Kepengurusan ORMAWA 2025..pdf', '/home/vol4_3/infinityfree.com/if0_40453752/htdocs/includes/../uploads/mufrodat/SK_Kepengurusan_ORMAWA_2025__9e1765bdab25f9d6.pdf', 'document', '1.37 MB', NULL, 0, 0, 1, NULL, '2025-11-19 09:35:45', '2025-11-19 09:35:45'),
(3, 1, 'qiroah', 'po', 'pokil', 'Audio At Taaruf.mp3', '/home/vol4_3/infinityfree.com/if0_40453752/htdocs/includes/../uploads/qiroah/Audio_At_Taaruf_dd22a55233c1084f.mp3', 'audio', '609.33 KB', NULL, 0, 0, 1, NULL, '2025-11-19 09:40:18', '2025-11-19 09:40:18'),
(4, 1, 'qowaid', 'pok', 'koi', 'bersyukur.jpeg', '/home/vol4_3/infinityfree.com/if0_40453752/htdocs/includes/../uploads/qowaid/bersyukur_188dfde2a74bbb67.jpeg', 'image', '34.78 KB', NULL, 0, 0, 1, NULL, '2025-11-19 09:40:55', '2025-11-19 09:40:55'),
(5, 1, 'hiwar', 'yuteyre', 'ytdkuyfliu', 'videoplayback.mp4', '/home/vol4_3/infinityfree.com/if0_40453752/htdocs/includes/../uploads/hiwar/videoplayback_d869b18a4c36ba33.mp4', 'video', '2.42 MB', NULL, 0, 0, 1, NULL, '2025-11-19 09:43:38', '2025-11-19 09:43:38');

-- --------------------------------------------------------

--
-- Struktur dari tabel `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `id` int(11) NOT NULL,
  `chapter_id` int(11) NOT NULL,
  `question` text NOT NULL,
  `option_a` varchar(255) NOT NULL,
  `option_b` varchar(255) NOT NULL,
  `option_c` varchar(255) NOT NULL,
  `option_d` varchar(255) NOT NULL,
  `correct_answer` enum('a','b','c','d') NOT NULL,
  `explanation` text DEFAULT NULL,
  `difficulty` enum('easy','medium','hard') DEFAULT 'medium',
  `created_by` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `quiz_questions`
--

INSERT INTO `quiz_questions` (`id`, `chapter_id`, `question`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`, `explanation`, `difficulty`, `created_by`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Apa arti dari \"السلام عليكم\"?', 'Selamat pagi', 'Selamat tinggal', 'Salam sejahtera', 'Terima kasih', 'c', '\"السلام عليكم\" adalah salam dalam bahasa Arab yang berarti \"Semoga keselamatan atas kamu\" atau \"Salam sejahtera\".', 'easy', 'guru', 1, '2025-11-19 09:14:48', '2025-11-19 09:14:48'),
(2, 1, 'Kata \"أب\" dalam bahasa Indonesia berarti?', 'Ibu', 'Ayah', 'Kakak', 'Adik', 'b', '\"أب\" (abun) berarti ayah dalam bahasa Indonesia.', 'easy', 'guru', 1, '2025-11-19 09:14:48', '2025-11-19 09:14:48'),
(3, 1, 'Bagaimana cara mengatakan \"Nama saya\" dalam bahasa Arab?', 'أنا اسم', 'اسمي هو', 'أنا أدعى', 'اسمي', 'd', '\"اسمي\" (ismi) adalah cara yang tepat untuk mengatakan \"Nama saya\" dalam bahasa Arab.', 'medium', 'guru', 1, '2025-11-19 09:14:48', '2025-11-19 09:14:48'),
(4, 2, 'Apa arti dari \"الأسرة\"?', 'Teman', 'Keluarga', 'Sekolah', 'Rumah', 'b', '\"الأسرة\" (al-usrah) berarti keluarga dalam bahasa Indonesia.', 'easy', 'guru', 1, '2025-11-19 09:14:48', '2025-11-19 09:14:48'),
(5, 2, 'Kata \"أم\" berarti?', 'Ayah', 'Ibu', 'Kakek', 'Nenek', 'b', '\"أم\" (ummun) berarti ibu dalam bahasa Indonesia.', 'easy', 'guru', 1, '2025-11-19 09:14:48', '2025-11-19 09:14:48'),
(6, 1, 'Apa balasan untuk \"السلام عليكم\"?', 'وعليكم السلام', 'شكرا', 'مع السلامة', 'أهلا وسهلا', 'a', 'Balasan yang tepat untuk \"السلام عليكم\" adalah \"وعليكم السلام\" yang berarti \"Dan semoga keselamatan juga atas kamu\".', 'medium', 'guru', 1, '2025-11-19 09:14:48', '2025-11-19 09:14:48');

-- --------------------------------------------------------

--
-- Struktur dari tabel `quiz_results`
--

CREATE TABLE `quiz_results` (
  `id` int(11) NOT NULL,
  `student_id` varchar(10) NOT NULL,
  `chapter_id` int(11) NOT NULL,
  `score` int(11) NOT NULL,
  `total_questions` int(11) NOT NULL,
  `percentage` decimal(5,2) NOT NULL,
  `answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL
) ;

--
-- Dumping data untuk tabel `quiz_results`
--

INSERT INTO `quiz_results` (`id`, `student_id`, `chapter_id`, `score`, `total_questions`, `percentage`, `answers`, `time_spent`, `completed_at`, `created_at`) VALUES
(1, 'ARI6232', 1, 4, 4, '100.00', '[{\"user_answer\":\"c\",\"is_correct\":true,\"correct_answer\":\"c\",\"explanation\":\"\\\"\\u0627\\u0644\\u0633\\u0644\\u0627\\u0645 \\u0639\\u0644\\u064a\\u0643\\u0645\\\" adalah salam dalam bahasa Arab yang berarti \\\"Semoga keselamatan atas kamu\\\" atau \\\"Salam sejahtera\\\".\",\"question_data\":{\"id\":1,\"chapter_id\":1,\"question\":\"Apa arti dari \\\"\\u0627\\u0644\\u0633\\u0644\\u0627\\u0645 \\u0639\\u0644\\u064a\\u0643\\u0645\\\"?\",\"option_a\":\"Selamat pagi\",\"option_b\":\"Selamat tinggal\",\"option_c\":\"Salam sejahtera\",\"option_d\":\"Terima kasih\",\"correct_answer\":\"c\",\"explanation\":\"\\\"\\u0627\\u0644\\u0633\\u0644\\u0627\\u0645 \\u0639\\u0644\\u064a\\u0643\\u0645\\\" adalah salam dalam bahasa Arab yang berarti \\\"Semoga keselamatan atas kamu\\\" atau \\\"Salam sejahtera\\\".\",\"difficulty\":\"easy\",\"created_by\":\"guru\",\"is_active\":1,\"created_at\":\"2025-11-19 01:14:48\",\"updated_at\":\"2025-11-19 01:14:48\"}},{\"user_answer\":\"b\",\"is_correct\":true,\"correct_answer\":\"b\",\"explanation\":\"\\\"\\u0623\\u0628\\\" (abun) berarti ayah dalam bahasa Indonesia.\",\"question_data\":{\"id\":2,\"chapter_id\":1,\"question\":\"Kata \\\"\\u0623\\u0628\\\" dalam bahasa Indonesia berarti?\",\"option_a\":\"Ibu\",\"option_b\":\"Ayah\",\"option_c\":\"Kakak\",\"option_d\":\"Adik\",\"correct_answer\":\"b\",\"explanation\":\"\\\"\\u0623\\u0628\\\" (abun) berarti ayah dalam bahasa Indonesia.\",\"difficulty\":\"easy\",\"created_by\":\"guru\",\"is_active\":1,\"created_at\":\"2025-11-19 01:14:48\",\"updated_at\":\"2025-11-19 01:14:48\"}},{\"user_answer\":\"d\",\"is_correct\":true,\"correct_answer\":\"d\",\"explanation\":\"\\\"\\u0627\\u0633\\u0645\\u064a\\\" (ismi) adalah cara yang tepat untuk mengatakan \\\"Nama saya\\\" dalam bahasa Arab.\",\"question_data\":{\"id\":3,\"chapter_id\":1,\"question\":\"Bagaimana cara mengatakan \\\"Nama saya\\\" dalam bahasa Arab?\",\"option_a\":\"\\u0623\\u0646\\u0627 \\u0627\\u0633\\u0645\",\"option_b\":\"\\u0627\\u0633\\u0645\\u064a \\u0647\\u0648\",\"option_c\":\"\\u0623\\u0646\\u0627 \\u0623\\u062f\\u0639\\u0649\",\"option_d\":\"\\u0627\\u0633\\u0645\\u064a\",\"correct_answer\":\"d\",\"explanation\":\"\\\"\\u0627\\u0633\\u0645\\u064a\\\" (ismi) adalah cara yang tepat untuk mengatakan \\\"Nama saya\\\" dalam bahasa Arab.\",\"difficulty\":\"medium\",\"created_by\":\"guru\",\"is_active\":1,\"created_at\":\"2025-11-19 01:14:48\",\"updated_at\":\"2025-11-19 01:14:48\"}},{\"user_answer\":\"a\",\"is_correct\":true,\"correct_answer\":\"a\",\"explanation\":\"Balasan yang tepat untuk \\\"\\u0627\\u0644\\u0633\\u0644\\u0627\\u0645 \\u0639\\u0644\\u064a\\u0643\\u0645\\\" adalah \\\"\\u0648\\u0639\\u0644\\u064a\\u0643\\u0645 \\u0627\\u0644\\u0633\\u0644\\u0627\\u0645\\\" yang berarti \\\"Dan semoga keselamatan juga atas kamu\\\".\",\"question_data\":{\"id\":6,\"chapter_id\":1,\"question\":\"Apa balasan untuk \\\"\\u0627\\u0644\\u0633\\u0644\\u0627\\u0645 \\u0639\\u0644\\u064a\\u0643\\u0645\\\"?\",\"option_a\":\"\\u0648\\u0639\\u0644\\u064a\\u0643\\u0645 \\u0627\\u0644\\u0633\\u0644\\u0627\\u0645\",\"option_b\":\"\\u0634\\u0643\\u0631\\u0627\",\"option_c\":\"\\u0645\\u0639 \\u0627\\u0644\\u0633\\u0644\\u0627\\u0645\\u0629\",\"option_d\":\"\\u0623\\u0647\\u0644\\u0627 \\u0648\\u0633\\u0647\\u0644\\u0627\",\"correct_answer\":\"a\",\"explanation\":\"Balasan yang tepat untuk \\\"\\u0627\\u0644\\u0633\\u0644\\u0627\\u0645 \\u0639\\u0644\\u064a\\u0643\\u0645\\\" adalah \\\"\\u0648\\u0639\\u0644\\u064a\\u0643\\u0645 \\u0627\\u0644\\u0633\\u0644\\u0627\\u0645\\\" yang berarti \\\"Dan semoga keselamatan juga atas kamu\\\".\",\"difficulty\":\"medium\",\"created_by\":\"guru\",\"is_active\":1,\"created_at\":\"2025-11-19 01:14:48\",\"updated_at\":\"2025-11-19 01:14:48\"}}]', 0, '2025-11-19 01:45:07', '2025-11-19 09:45:07');

-- --------------------------------------------------------

--
-- Struktur dari tabel `students`
--

CREATE TABLE `students` (
  `id` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `class` varchar(20) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `total_quizzes` int(11) DEFAULT 0,
  `average_score` decimal(5,2) DEFAULT 0.00,
  `last_activity` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `students`
--

INSERT INTO `students` (`id`, `name`, `email`, `class`, `status`, `total_quizzes`, `average_score`, `last_activity`, `created_at`, `updated_at`) VALUES
('ARI4433', 'arif', NULL, NULL, 'active', 0, '0.00', NULL, '2025-11-19 09:36:01', '2025-11-19 09:36:01'),
('ARI5921', 'arif', NULL, NULL, 'active', 0, '0.00', NULL, '2025-11-19 10:26:39', '2025-11-19 10:26:39'),
('ARI6232', 'arif', NULL, NULL, 'active', 0, '0.00', NULL, '2025-11-19 09:43:56', '2025-11-19 09:43:56'),
('GUR1879', 'guru', NULL, NULL, 'active', 0, '0.00', NULL, '2025-11-19 10:40:22', '2025-11-19 10:40:22'),
('GUR4070', 'guru', NULL, NULL, 'active', 0, '0.00', NULL, '2025-11-19 10:43:15', '2025-11-19 10:43:15'),
('GUR8905', 'guru', NULL, NULL, 'active', 0, '0.00', NULL, '2025-11-19 08:49:31', '2025-11-19 08:49:31'),
('STD1001', 'Ahmad Fauzi', NULL, 'X', 'active', 0, '0.00', NULL, '2025-11-19 08:49:02', '2025-11-19 08:49:02'),
('STD1002', 'Siti Rahma', NULL, 'X', 'active', 0, '0.00', NULL, '2025-11-19 08:49:02', '2025-11-19 08:49:02'),
('STD1003', 'Muhammad Ali', NULL, 'X', 'active', 0, '0.00', NULL, '2025-11-19 08:49:02', '2025-11-19 08:49:02'),
('STD1004', 'Fatimah Zahra', NULL, 'X', 'active', 0, '0.00', NULL, '2025-11-19 08:49:02', '2025-11-19 08:49:02');

-- --------------------------------------------------------

--
-- Struktur dari tabel `teachers`
--

CREATE TABLE `teachers` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `teachers`
--

INSERT INTO `teachers` (`id`, `username`, `password`, `name`, `email`, `status`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'guru', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Guru Bahasa Arab', 'guru@madrasah.sch.id', 'active', NULL, '2025-11-19 08:49:02', '2025-11-19 08:49:02');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `evaluasi_manual`
--
ALTER TABLE `evaluasi_manual`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_evaluasi_student` (`student_id`),
  ADD KEY `idx_evaluasi_chapter` (`chapter_id`),
  ADD KEY `idx_evaluasi_created` (`created_at`);

--
-- Indeks untuk tabel `materials`
--
ALTER TABLE `materials`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `evaluasi_manual`
--
ALTER TABLE `evaluasi_manual`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `materials`
--
ALTER TABLE `materials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `quiz_questions`
--
ALTER TABLE `quiz_questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `quiz_results`
--
ALTER TABLE `quiz_results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
