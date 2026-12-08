-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 22, 2026 at 08:44 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kebabownia`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `dostawa_skladniki`
--

CREATE TABLE `dostawa_skladniki` (
  `id_dostawy` int(11) NOT NULL,
  `id_skladnika` int(11) NOT NULL,
  `ilosc` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `dostawa_skladniki` (`id_dostawy`, `id_skladnika`, `ilosc`) VALUES
(1, 7, 25),
(3, 6, 50),
(4, 1, 70);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `dostawcy`
--

CREATE TABLE `dostawcy` (
  `id` int(11) NOT NULL,
  `nazwa_dostawcy` varchar(255) NOT NULL,
  `numer_telefonu` varchar(255) NOT NULL,
  `adres_email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `dostawcy` (`id`, `nazwa_dostawcy`, `numer_telefonu`, `adres_email`) VALUES
(1, 'Piri Piri Hurtownia', '501202303', 'kontakt@piripiri.pl'),
(2, 'Świeże Warzywa Sp. z o.o.', '502303404', 'zamowienia@swiezewarzywa.pl'),
(3, 'Gastro-Frytki Polska', '503404505', 'biuro@gastrofrytki.pl'),
(4, 'Tortilla-Pol', '504505606', 'sprzedaz@tortillapol.pl');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `dostawy`
--

CREATE TABLE `dostawy` (
  `id` int(11) NOT NULL,
  `id_dostawcy` int(11) NOT NULL,
  `id_lokalu` int(11) NOT NULL,
  `data_dostawy` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `dostawy` (`id`, `id_dostawcy`, `id_lokalu`, `data_dostawy`) VALUES
(1, 2, 3, '2026-03-05'),
(2, 2, 3, '2026-02-02'),
(3, 1, 2, '2025-11-06'),
(4, 4, 1, '2025-02-12');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `klienci`
--

CREATE TABLE `klienci` (
  `id` int(11) NOT NULL,
  `nazwa_uzytkownika` varchar(255) NOT NULL,
  `adres_email` varchar(255) NOT NULL,
  `numer_telefonu` varchar(255) DEFAULT NULL,
  `haslo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `klienci` (`id`, `nazwa_uzytkownika`, `adres_email`, `numer_telefonu`, `haslo`) VALUES
(1, 'jan_kowalski', 'jan.kowalski@example.com', '510100200', '098f6bcd4621d373cade4e832627b4f6'),
(2, 'anna_nowak', 'anna.nowak@example.com', '510200300', '098f6bcd4621d373cade4e832627b4f6'),
(3, 'piotr_wisniewski', 'piotr.wisniewski@example.com', '510300400', '098f6bcd4621d373cade4e832627b4f6'),
(4, 'test', 'test@test.pl', '500600700', '098f6bcd4621d373cade4e832627b4f6');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `lokale`
--

CREATE TABLE `lokale` (
  `id` int(11) NOT NULL,
  `miasto` varchar(255) NOT NULL,
  `ulica` varchar(255) NOT NULL,
  `numer` varchar(255) NOT NULL,
  `numer_telefonu` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `lokale` (`id`, `miasto`, `ulica`, `numer`, `numer_telefonu`) VALUES
(1, 'Wodzisław Śląski', 'ul. Rynek', '4', '324551020'),
(2, 'Jastrzębie-Zdrój', 'ul. Zielona', '76', '324712030'),
(3, 'Rybnik', 'ul. Tęczowa', '6', '324223040');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(255) NOT NULL,
  `cena` float NOT NULL,
  `kategoria` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `menu` (`id`, `nazwa`, `cena`, `kategoria`) VALUES
(1, 'Kebab samo mięso', 30, 'Kebab'),
(2, 'Kebab amerykański', 28, 'Kebab'),
(3, 'Sałatka z baraniną', 25, 'Sałatka');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `pracownicy`
--

CREATE TABLE `pracownicy` (
  `id` int(11) NOT NULL,
  `id_lokalu` int(11) NOT NULL,
  `imie` varchar(255) NOT NULL,
  `nazwisko` varchar(255) NOT NULL,
  `stanowisko` varchar(255) NOT NULL,
  `numer_telefonu` varchar(255) NOT NULL,
  `adres_email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `pracownicy` (`id`, `id_lokalu`, `imie`, `nazwisko`, `stanowisko`, `numer_telefonu`, `adres_email`) VALUES
(2, 2, 'Szymon', 'Nowacki', 'kasjer', '512345678', 's.nowacki@kebabownia.pl'),
(3, 3, 'Paweł', 'Kaczmarek', 'szef kuchni', '513456789', 'p.kaczmarek@kebabownia.pl'),
(4, 1, 'Jakub', 'Zieliński', 'menedżer', '514567890', 'j.zielinski@kebabownia.pl');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `przepis`
--

CREATE TABLE `przepis` (
  `id_produktu` int(11) NOT NULL,
  `id_skladnika` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `przepis` (`id_produktu`, `id_skladnika`) VALUES
(1, 2),
(2, 1),
(3, 7);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `skladniki`
--

CREATE TABLE `skladniki` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `skladniki` (`id`, `nazwa`) VALUES
(5, 'Cebula'),
(4, 'Frytki'),
(7, 'Kapusta'),
(6, 'Mięso baranie'),
(2, 'Mięso drobiowe'),
(3, 'Sos czosnkowy'),
(1, 'Tortilla');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `stan_magazynu`
--

CREATE TABLE `stan_magazynu` (
  `id_skladnika` int(11) NOT NULL,
  `id_lokalu` int(11) NOT NULL,
  `ilosc` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `stan_magazynu` (`id_skladnika`, `id_lokalu`, `ilosc`) VALUES
(5, 3, 5),
(6, 2, 67),
(7, 1, 45);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `zamowienia`
--

CREATE TABLE `zamowienia` (
  `id` int(11) NOT NULL,
  `id_klienta` int(11) NOT NULL,
  `id_produktu` int(11) NOT NULL,
  `id_lokalu` int(11) NOT NULL,
  `data_zamowienia` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `zamowienia` (`id`, `id_klienta`, `id_produktu`, `id_lokalu`, `data_zamowienia`) VALUES
(1, 1, 2, 2, '2026-03-09 11:19:55'),
(2, 3, 3, 3, '2026-03-04 19:13:55'),
(3, 2, 1, 1, '2026-03-12 17:18:38');

--
-- Indeksy dla zrzutów tabel
--

ALTER TABLE `dostawa_skladniki`
  ADD PRIMARY KEY (`id_dostawy`,`id_skladnika`),
  ADD UNIQUE KEY `id_dostawy` (`id_dostawy`),
  ADD KEY `dostawa_skladniki_fk1` (`id_skladnika`);

ALTER TABLE `dostawcy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD UNIQUE KEY `nazwa_dostawcy` (`nazwa_dostawcy`),
  ADD UNIQUE KEY `numer_telefonu` (`numer_telefonu`),
  ADD UNIQUE KEY `adres_email` (`adres_email`);

ALTER TABLE `dostawy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD KEY `dostawy_fk1` (`id_dostawcy`),
  ADD KEY `dostawy_fk2` (`id_lokalu`);

ALTER TABLE `klienci`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD UNIQUE KEY `nazwa_uzytkownika` (`nazwa_uzytkownika`),
  ADD UNIQUE KEY `adres_email` (`adres_email`),
  ADD UNIQUE KEY `numer_telefonu` (`numer_telefonu`);

ALTER TABLE `lokale`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD UNIQUE KEY `nazwa` (`nazwa`);

ALTER TABLE `pracownicy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD KEY `pracownicy_fk1` (`id_lokalu`);

ALTER TABLE `przepis`
  ADD PRIMARY KEY (`id_produktu`,`id_skladnika`),
  ADD UNIQUE KEY `id_produktu` (`id_produktu`),
  ADD UNIQUE KEY `id_skladnika` (`id_skladnika`);

ALTER TABLE `skladniki`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD UNIQUE KEY `nazwa` (`nazwa`);

ALTER TABLE `stan_magazynu`
  ADD PRIMARY KEY (`id_skladnika`,`id_lokalu`),
  ADD UNIQUE KEY `id_skladnika` (`id_skladnika`),
  ADD KEY `stan_magazynu_fk1` (`id_lokalu`);

ALTER TABLE `zamowienia`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD KEY `zamowienia_fk1` (`id_klienta`),
  ADD KEY `zamowienia_fk2` (`id_produktu`),
  ADD KEY `zamowienia_fk3` (`id_lokalu`);

--
-- AUTO_INCREMENT for dumped tables
--

ALTER TABLE `dostawa_skladniki`
  MODIFY `id_dostawy` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

ALTER TABLE `dostawcy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

ALTER TABLE `dostawy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

ALTER TABLE `klienci`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

ALTER TABLE `lokale`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

ALTER TABLE `pracownicy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

ALTER TABLE `skladniki`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

ALTER TABLE `stan_magazynu`
  MODIFY `id_skladnika` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

ALTER TABLE `zamowienia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

ALTER TABLE `dostawa_skladniki`
  ADD CONSTRAINT `dostawa_skladniki_fk0` FOREIGN KEY (`id_dostawy`) REFERENCES `dostawy` (`id`),
  ADD CONSTRAINT `dostawa_skladniki_fk1` FOREIGN KEY (`id_skladnika`) REFERENCES `skladniki` (`id`);

ALTER TABLE `dostawy`
  ADD CONSTRAINT `dostawy_fk1` FOREIGN KEY (`id_dostawcy`) REFERENCES `dostawcy` (`id`),
  ADD CONSTRAINT `dostawy_fk2` FOREIGN KEY (`id_lokalu`) REFERENCES `lokale` (`id`);

ALTER TABLE `pracownicy`
  ADD CONSTRAINT `pracownicy_fk1` FOREIGN KEY (`id_lokalu`) REFERENCES `lokale` (`id`);

ALTER TABLE `przepis`
  ADD CONSTRAINT `Przepis_fk0` FOREIGN KEY (`id_produktu`) REFERENCES `menu` (`id`),
  ADD CONSTRAINT `Przepis_fk1` FOREIGN KEY (`id_skladnika`) REFERENCES `skladniki` (`id`);

ALTER TABLE `stan_magazynu`
  ADD CONSTRAINT `stan_magazynu_fk0` FOREIGN KEY (`id_skladnika`) REFERENCES `skladniki` (`id`),
  ADD CONSTRAINT `stan_magazynu_fk1` FOREIGN KEY (`id_lokalu`) REFERENCES `lokale` (`id`);

ALTER TABLE `zamowienia`
  ADD CONSTRAINT `zamowienia_fk1` FOREIGN KEY (`id_klienta`) REFERENCES `klienci` (`id`),
  ADD CONSTRAINT `zamowienia_fk2` FOREIGN KEY (`id_produktu`) REFERENCES `menu` (`id`),
  ADD CONSTRAINT `zamowienia_fk3` FOREIGN KEY (`id_lokalu`) REFERENCES `lokale` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;