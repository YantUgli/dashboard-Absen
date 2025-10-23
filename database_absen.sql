

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('7rn5qvxbu1cigpwtuyukkzrouv2pka1u', '.eJxVzLsOwjAMheF3yUyjNHXihJGdZ6js2KUF1Eq9TIh3h0odYD7_d16mpW3t223RuR3EnE2KStQ4XxVXQwUUtSKXpIrScY2MCAXN6ZcxlYeOu5U7jbfJlmlc54HtnthjXex1En1ejvbvoKel_2oNkR1nwVRLAMyx0awuBS4FSwDxIklBCDsQjIkL5-y9FwgQugjRvD8WKkFi:1tm5tJ:M4poddCrN5bDnJC_xtEWgMDDoqut3ln-W_j-NYi5Nxg', '2025-03-09 06:55:05.789704');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `permission_type` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `sekolah_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `student_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accept_status` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `document` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `date`, `permission_type`, `reason`, `created_at`, `updated_at`, `sekolah_id`, `student_id`, `accept_status`, `document`) VALUES
('46b4ad09-1d7a-4709-9ac0-5124273f27a6', '2025-02-19', 'SAKIT', 'Demam dan flu', '2025-02-23 12:40:59.520234', '2025-02-23 12:40:59.520272', '5c8ee129-a06f-4b2b-bd28-ad79d808a337', '09e4bb37-1d79-4a6b-9cf3-25e8fa81355e', 'APPROVED', ''),
('496dd41c-60d6-4bbb-8de9-2c1fa624d5f0', '2025-02-17', 'IZIN', 'Acara keluarga', '2025-02-23 12:40:59.558256', '2025-02-23 12:40:59.558284', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'APPROVED', ''),
('7185731b-d54d-47f0-8ebe-9474e4ce0c06', '2025-01-30', 'SAKIT', 'Terapi medis', '2025-02-23 12:40:59.543620', '2025-02-23 12:40:59.543643', '5c8ee129-a06f-4b2b-bd28-ad79d808a337', '09e4bb37-1d79-4a6b-9cf3-25e8fa81355e', 'APPROVED', ''),
('8651b651-5523-41fe-99be-bd50881a3e24', '2025-02-08', 'IZIN', 'Kompetisi akademik', '2025-02-23 12:40:59.536388', '2025-02-23 12:40:59.536427', '5c8ee129-a06f-4b2b-bd28-ad79d808a337', '09e4bb37-1d79-4a6b-9cf3-25e8fa81355e', 'APPROVED', ''),
('877580bc-04e2-44cc-bb95-d881038d3c29', '2025-02-04', 'IZIN', 'Acara keluarga', '2025-02-23 12:40:59.624200', '2025-02-23 12:40:59.624222', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'REJECTED', ''),
('90bcb988-6bcd-4ea9-9a27-bd6df089abc3', '2025-02-09', 'SAKIT', 'Terapi medis', '2025-02-23 12:40:59.528620', '2025-02-23 12:40:59.528671', '5c8ee129-a06f-4b2b-bd28-ad79d808a337', '09e4bb37-1d79-4a6b-9cf3-25e8fa81355e', 'REJECTED', ''),
('946f9b2f-b8d9-4ba8-aa87-97d8b69c98e8', '2025-02-22', 'IZIN', 'Kompetisi akademik', '2025-02-23 12:40:59.548153', '2025-02-23 12:40:59.548175', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'APPROVED', ''),
('9dff214e-6f3d-40f7-86fd-2b4453a0e9d4', '2025-02-20', 'SAKIT', 'Terapi medis', '2025-02-23 12:40:59.513476', '2025-02-23 12:40:59.513505', '5c8ee129-a06f-4b2b-bd28-ad79d808a337', '09e4bb37-1d79-4a6b-9cf3-25e8fa81355e', 'APPROVED', ''),
('b02fce7c-494d-495f-9ee6-43163530d5d2', '2025-02-20', 'SAKIT', 'Sakit perut', '2025-02-23 12:40:59.553710', '2025-02-23 12:40:59.553737', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'PENDING', ''),
('ba391450-42db-4aac-93f7-33d52e8e6c7c', '2025-02-08', 'SAKIT', 'Demam dan flu', '2025-02-23 12:40:59.600252', '2025-02-23 12:40:59.600282', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'PENDING', ''),
('bc26b1eb-a6ee-49fe-8fb5-c58ca9ba6ede', '2025-01-29', 'SAKIT', 'Check up dokter', '2025-02-23 12:40:59.630098', '2025-02-23 12:40:59.630125', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'PENDING', ''),
('c4a3378b-16ec-4393-b375-4b865916cb78', '2025-02-15', 'SAKIT', 'Terapi medis', '2025-02-23 12:40:59.563113', '2025-02-23 12:40:59.563140', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'REJECTED', ''),
('e147d43e-f6b6-4dc5-90d4-ff3f4a029b59', '2025-02-13', 'IZIN', 'Acara keluarga', '2025-02-23 12:40:59.569370', '2025-02-23 12:40:59.569394', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'APPROVED', ''),
('f77a2c4b-842b-4a72-81ce-a4095c620d2d', '2025-01-26', 'SAKIT', 'Check up dokter', '2025-02-23 12:40:59.638952', '2025-02-23 12:40:59.638975', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'APPROVED', ''),
('fd9d74cf-7fe0-4a93-bee5-347468641297', '2025-01-27', 'SAKIT', 'Rawat inap', '2025-02-23 12:40:59.634645', '2025-02-23 12:40:59.634668', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'PENDING', ''),
('ffdd86c0-7acf-4a01-9231-85cf5280d34d', '2025-02-09', 'IZIN', 'Kegiatan OSIS', '2025-02-23 12:40:59.574695', '2025-02-23 12:40:59.574718', 'f0570eba-467d-4d0a-a041-cb420b4c0416', '5c4e855c-a9b4-41c7-a337-4929c5304f27', 'PENDING', '');

-- --------------------------------------------------------

--
-- Table structure for table `sekolah`
--

CREATE TABLE `sekolah` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `npsn` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_sekolah` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `kota` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provinsi` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_pos` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telepon` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `website` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kepala_sekolah` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(11) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `guru_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sekolah`
--

INSERT INTO `sekolah` (`id`, `npsn`, `nama_sekolah`, `alamat`, `kota`, `provinsi`, `kode_pos`, `telepon`, `email`, `website`, `kepala_sekolah`, `status`, `created_at`, `updated_at`, `guru_id`) VALUES
('5c8ee129-a06f-4b2b-bd28-ad79d808a337', '10000001', 'SMA Negeri 13', 'Jl. Contoh No. 1', 'Jakarta', 'DKI Jakarta', '12345', '021-1234567', 'sman1@example.com', '', 'Dr. John Doe', 'AKTIF', '2025-02-19 14:43:36.852000', '2025-02-19 18:47:20.985855', '86eaa302-c014-4a6e-a08d-6dfb17b774c7'),
('f0570eba-467d-4d0a-a041-cb420b4c0416', '1234567', 'SMKN 13 Bandung', 'dfgfhgdssdaf', 'dgfshjkgfd', 'sdfgdhjgfdf', '222', '21343', 'ababilmustaqim@proton.me', 'http://127.0.0.1:8000/dashboard/admin/schools/', 'dfsgdhjhf', 'AKTIF', '2025-02-19 18:52:55.550908', '2025-02-23 05:53:19.781367', '0e1feb93-3c83-4b3b-ba61-ad5ac5aa75bb');

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nisn` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_lengkap` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_kelamin` varchar(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor_whatsapp` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tinggi_badan` int NOT NULL,
  `berat_badan` int NOT NULL,
  `golongan_darah` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_siswa` varchar(11) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_aktif` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `sekolah_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id`, `username`, `nisn`, `email`, `password`, `nama_lengkap`, `jenis_kelamin`, `nomor_whatsapp`, `tinggi_badan`, `berat_badan`, `golongan_darah`, `status_siswa`, `status_aktif`, `created_at`, `updated_at`, `sekolah_id`) VALUES
('09e4bb37-1d79-4a6b-9cf3-25e8fa81355e', 'johndoe', '1234567890', 'student1@example.com', 'pbkdf2_sha256$870000$wBBYZpkc3s7lZZzEzH3MkN$lPD/akEqrCTxLi5BAEsMjZMJZJrDsw/TODGXScfmhIs=', 'John Doe', 'P', '081234567890', 170, 65, 'A', 'DIKELUARKAN', 1, '2025-02-19 14:23:24.737146', '2025-02-19 20:45:19.694302', '5c8ee129-a06f-4b2b-bd28-ad79d808a337'),
('5c4e855c-a9b4-41c7-a337-4929c5304f27', 'janedoe', '0987654321', 'student2@example.com', 'pbkdf2_sha256$870000$MqmOtANZW4zmWfuPt7mmIj$K0yMpssFis3Buz4MJTA8eMQ+5TopHQL9wTlydqx3Q3c=', 'Jane Doe', 'P', '081234567891', 165, 55, 'B', 'AKTIF', 1, '2025-02-19 14:23:24.745587', '2025-02-19 19:04:24.887964', 'f0570eba-467d-4d0a-a041-cb420b4c0416');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_lengkap` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_aktif` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_superuser` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `nama_lengkap`, `status_aktif`, `created_at`, `updated_at`, `last_login`, `is_staff`, `is_superuser`) VALUES
('0e1feb93-3c83-4b3b-ba61-ad5ac5aa75bb', 'saddvdfgfdds', 'ababilmustaqim@proton.me', 'pbkdf2_sha256$870000$e7saOWx4l1Xg8D75wiPOLJ$pK0qv8LK8/9tmkBCH1YHCFN81M4TbxEPo2mp3iWgs6o=', 'GURU', 'asdgfghjkjfhdgsfad', 1, '2025-02-23 05:53:19.761421', '2025-02-23 05:53:19.761489', NULL, 0, 0),
('393b3db3-60bf-4da1-b3ff-e8dfbbe2e009', 'admin', 'admin@example.com', 'pbkdf2_sha256$870000$6nUvsIoHjAQ2q9TzkKoXzd$Qr/OM1NXx8F03sr0wO8bn7HjjhYmXNp9FAED1dvGt5Y=', 'ADMIN', 'Administrator', 1, '2025-02-19 13:38:59.279597', '2025-02-19 13:38:59.279645', '2025-02-19 14:45:28.785503', 0, 0),
('86eaa302-c014-4a6e-a08d-6dfb17b774c7', 'guru1', 'guru1@example.com', 'pbkdf2_sha256$870000$ldVXr17dsMhyHBn72DpBE8$atwRmas3+HxRrBa/laU3MOQkFwJD+tTkRoLEl5+Oscw=', 'GURU', 'Guru Satu', 1, '2025-02-19 13:38:59.289408', '2025-02-19 13:38:59.289452', '2025-02-23 06:55:05.780297', 0, 0);
