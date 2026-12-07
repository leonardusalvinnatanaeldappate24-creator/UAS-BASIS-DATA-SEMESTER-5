-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 07 Des 2026 pada 13.57
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_autodosing_fertigasi`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `operator`
--

CREATE TABLE `operator` (
  `id_operator` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `operator`
--

INSERT INTO `operator` (`id_operator`, `nama`) VALUES
(1, 'Operator 1'),
(2, 'Operator 2');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengawasan`
--

CREATE TABLE `pengawasan` (
  `id_pengukuran` int(11) NOT NULL,
  `id_operator` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengukuran`
--

CREATE TABLE `pengukuran` (
  `id_pengukuran` int(11) NOT NULL,
  `id_sensor` varchar(10) NOT NULL,
  `nilai` decimal(10,2) NOT NULL,
  `waktu` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pompa`
--

CREATE TABLE `pompa` (
  `id_pompa` int(11) NOT NULL,
  `nama_pompa` varchar(100) DEFAULT NULL,
  `status_pompa` varchar(10) DEFAULT NULL,
  `waktu` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pompa`
--

INSERT INTO `pompa` (`id_pompa`, `nama_pompa`, `status_pompa`, `waktu`) VALUES
(1, 'Pompa Nutrisi A', 'OFF', '2026-12-07 19:31:55'),
(2, 'Pompa Nutrisi B', 'OFF', '2026-12-07 19:31:55');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sensor`
--

CREATE TABLE `sensor` (
  `id_sensor` varchar(10) NOT NULL,
  `id_pompa` int(11) DEFAULT NULL,
  `nama_sensor` varchar(100) DEFAULT NULL,
  `tipe_sensor` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `sensor`
--

INSERT INTO `sensor` (`id_sensor`, `id_pompa`, `nama_sensor`, `tipe_sensor`) VALUES
('FLW01', 1, 'Sensor Flow Nutrisi', 'Flow'),
('TDS01', 2, 'Sensor TDS Larutan', 'TDS'),
('TMP01', 1, 'Sensor Suhu Larutan', 'Suhu');

-- --------------------------------------------------------

--
-- Struktur dari tabel `setpoint`
--

CREATE TABLE `setpoint` (
  `id_setpoint` int(11) NOT NULL,
  `id_sensor` varchar(10) DEFAULT NULL,
  `id_operator` int(11) DEFAULT NULL,
  `nilai` decimal(10,2) DEFAULT NULL,
  `waktu_perubahan` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `setpoint`
--

INSERT INTO `setpoint` (`id_setpoint`, `id_sensor`, `id_operator`, `nilai`, `waktu_perubahan`) VALUES
(1, 'FLW01', 1, 2.50, '2026-12-07 19:31:55'),
(2, 'TDS01', 1, 950.00, '2026-12-07 19:31:55'),
(3, 'TMP01', 2, 26.00, '2026-12-07 19:31:55');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `operator`
--
ALTER TABLE `operator`
  ADD PRIMARY KEY (`id_operator`);

--
-- Indeks untuk tabel `pengawasan`
--
ALTER TABLE `pengawasan`
  ADD PRIMARY KEY (`id_pengukuran`,`id_operator`),
  ADD KEY `id_operator` (`id_operator`);

--
-- Indeks untuk tabel `pengukuran`
--
ALTER TABLE `pengukuran`
  ADD PRIMARY KEY (`id_pengukuran`),
  ADD KEY `id_sensor` (`id_sensor`);

--
-- Indeks untuk tabel `pompa`
--
ALTER TABLE `pompa`
  ADD PRIMARY KEY (`id_pompa`);

--
-- Indeks untuk tabel `sensor`
--
ALTER TABLE `sensor`
  ADD PRIMARY KEY (`id_sensor`),
  ADD KEY `id_pompa` (`id_pompa`);

--
-- Indeks untuk tabel `setpoint`
--
ALTER TABLE `setpoint`
  ADD PRIMARY KEY (`id_setpoint`),
  ADD UNIQUE KEY `id_sensor` (`id_sensor`),
  ADD KEY `id_operator` (`id_operator`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `operator`
--
ALTER TABLE `operator`
  MODIFY `id_operator` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `pengukuran`
--
ALTER TABLE `pengukuran`
  MODIFY `id_pengukuran` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pompa`
--
ALTER TABLE `pompa`
  MODIFY `id_pompa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `setpoint`
--
ALTER TABLE `setpoint`
  MODIFY `id_setpoint` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `pengawasan`
--
ALTER TABLE `pengawasan`
  ADD CONSTRAINT `pengawasan_ibfk_1` FOREIGN KEY (`id_pengukuran`) REFERENCES `pengukuran` (`id_pengukuran`),
  ADD CONSTRAINT `pengawasan_ibfk_2` FOREIGN KEY (`id_operator`) REFERENCES `operator` (`id_operator`);

--
-- Ketidakleluasaan untuk tabel `pengukuran`
--
ALTER TABLE `pengukuran`
  ADD CONSTRAINT `pengukuran_ibfk_1` FOREIGN KEY (`id_sensor`) REFERENCES `sensor` (`id_sensor`);

--
-- Ketidakleluasaan untuk tabel `sensor`
--
ALTER TABLE `sensor`
  ADD CONSTRAINT `sensor_ibfk_1` FOREIGN KEY (`id_pompa`) REFERENCES `pompa` (`id_pompa`);

--
-- Ketidakleluasaan untuk tabel `setpoint`
--
ALTER TABLE `setpoint`
  ADD CONSTRAINT `setpoint_ibfk_1` FOREIGN KEY (`id_sensor`) REFERENCES `sensor` (`id_sensor`),
  ADD CONSTRAINT `setpoint_ibfk_2` FOREIGN KEY (`id_operator`) REFERENCES `operator` (`id_operator`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
