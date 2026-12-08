# Kebabownia – aplikacja webowa do zamawiania jedzenia

Zespołowy projekt aplikacji internetowej zrealizowany w ramach kwalifikacji **INF.03**. System umożliwia rejestrację i logowanie użytkowników, przeglądanie menu pobieranego dynamicznie z bazy danych oraz zarządzanie koszykiem i składanie zamówień.

## Główne funkcjonalności
- **Uwierzytelnianie użytkowników** (`index.php`, `register.php`, `logout.php`) – rejestracja z walidacją unikalności adresu e-mail, hashowanie haseł oraz obsługa sesji.
- **Sesyjny koszyk zakupowy** (`homepage.php`) – dodawanie produktów, automatyczne zliczanie ilości, usuwanie pojedynczych sztuk lub całych pozycji, czyszczenie koszyka oraz finalizacja zamówienia.
- **Relacyjna baza danych MySQL** (`kebabownia.sql`) – 11 powiązanych tabel z kluczami obcymi (PK/FK) obejmujących obsługę klientów, zamówień, menu, przepisów, stanów magazynowych, lokali, pracowników oraz dostaw.
- **Dokumentacja techniczna** (`dokumentacja projektu INF.03.docx`) – schemat ERD, opis tabel oraz przepływ działania skryptów.

## Technologie
- **Backend:** PHP (MySQLi, sesje)
- **Baza danych:** MySQL / MariaDB
- **Frontend:** HTML5, CSS3, JavaScript

## Uruchomienie lokalne
1. Skopiuj pliki projektu do katalogu serwera lokalnego (np. `htdocs` w XAMPP).
2. Utwórz bazę danych `kebabownia` i zaimportuj plik `kebabownia.sql` w phpMyAdmin.
3. Sprawdź parametry połączenia w pliku `connect.php` i otwórz `index.php` w przeglądarce.
