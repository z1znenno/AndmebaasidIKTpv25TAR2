-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Loomise aeg: Dets 01, 2026 kell 09:00 EL
-- Serveri versioon: 10.4.32-MariaDB
-- PHP versioon: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Andmebaas: `transaktsioon`
--

DELIMITER $$
--
-- Toimingud
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `spUpdateAddress` ()   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT * FROM tblMailingAddress;
        SELECT * FROM tblPhysicalAddress;
        SELECT 'Meil on probleem' AS Message;
    END;

    START TRANSACTION;

        UPDATE tblMailingAddress SET City = 'LONDON1'
        WHERE AddressId = 1 AND EmployeeNumber = 101;
        SET SESSION sql_mode = 'STRICT_TRANS_TABLES, ERROR_FOR_DIVISION_BY_ZERO, NO_ENGINE_SUBSTITUTION';
        UPDATE tblPhysicalAddress SET City = 'LONDONkjfdsoijfdnshbnjhubfgfkmdsblksjn'
        WHERE AddressId = 1 AND EmployeeNumber = 101;

    COMMIT;

    SELECT * FROM tblMailingAddress;
    SELECT * FROM tblPhysicalAddress;
    SELECT 'Kõik hästi' AS Message;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `ulekanne` (IN `kust` INT, IN `kuhu` INT, IN `mitu` INT)   BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT * FROM konto;
        SELECT 'Pole piisavalt raha' AS Message;
    END;

    START TRANSACTION;

        UPDATE konto SET saldo = saldo - mitu WHERE konto_id = kust;
        UPDATE konto SET saldo = saldo + mitu WHERE konto_id = kuhu;
		SELECT 'Kõik hästi' AS Message;
    COMMIT;

    SELECT * FROM konto;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `UusParool` (IN `uusParool` VARCHAR(30), IN `id` INT)   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT * FROM kasutaja;
        SELECT 'Parooli ei muudetud' AS Message;
    END;

    START TRANSACTION;

        UPDATE kasutaja SET parool = uusParool WHERE kasutaja_id = id;
        SELECT CONCAT('Uus parool on ', uusParool) AS Message;

    COMMIT;

    SELECT * FROM kasutaja;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `kasutaja`
--

CREATE TABLE `kasutaja` (
  `kasutaja_id` int(11) NOT NULL,
  `kasutaja_nimi` varchar(25) NOT NULL,
  `parool` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `kasutaja`
--

INSERT INTO `kasutaja` (`kasutaja_id`, `kasutaja_nimi`, `parool`) VALUES
(1, 'Oleg', 'tereMaa');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `konto`
--

CREATE TABLE `konto` (
  `konto_id` int(11) NOT NULL,
  `omanik` varchar(50) NOT NULL,
  `saldo` decimal(10,2) NOT NULL CHECK (`saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `konto`
--

INSERT INTO `konto` (`konto_id`, `omanik`, `saldo`) VALUES
(1, 'Mari', 530.00),
(2, 'Jaan', 200.00),
(3, 'Liis', 20.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblmailingaddress`
--

CREATE TABLE `tblmailingaddress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(3) DEFAULT NULL,
  `StreetAddress` varchar(30) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblmailingaddress`
--

INSERT INTO `tblmailingaddress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON1', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblphysicaladdress`
--

CREATE TABLE `tblphysicaladdress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(3) DEFAULT NULL,
  `StreetAddress` varchar(30) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblphysicaladdress`
--

INSERT INTO `tblphysicaladdress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDONkjfd', 'CR27DW');

--
-- Indeksid tõmmistatud tabelitele
--

--
-- Indeksid tabelile `kasutaja`
--
ALTER TABLE `kasutaja`
  ADD PRIMARY KEY (`kasutaja_id`);

--
-- Indeksid tabelile `konto`
--
ALTER TABLE `konto`
  ADD PRIMARY KEY (`konto_id`);

--
-- Indeksid tabelile `tblmailingaddress`
--
ALTER TABLE `tblmailingaddress`
  ADD PRIMARY KEY (`AddressId`);

--
-- Indeksid tabelile `tblphysicaladdress`
--
ALTER TABLE `tblphysicaladdress`
  ADD PRIMARY KEY (`AddressId`);

--
-- AUTO_INCREMENT tõmmistatud tabelitele
--

--
-- AUTO_INCREMENT tabelile `kasutaja`
--
ALTER TABLE `kasutaja`
  MODIFY `kasutaja_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT tabelile `tblmailingaddress`
--
ALTER TABLE `tblmailingaddress`
  MODIFY `AddressId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT tabelile `tblphysicaladdress`
--
ALTER TABLE `tblphysicaladdress`
  MODIFY `AddressId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
