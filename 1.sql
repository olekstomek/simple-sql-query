-- =============================================================================
-- Zadanie 1. Imię i nazwisko (tylko te dwie dane) klienta numer 4.
-- =============================================================================
--
-- Jak to działa:
--   1. FROM klienci          - bierzemy tabelę klientów,
--   2. WHERE idklienta = 4   - zostawiamy tylko wiersz o kluczu głównym 4,
--   3. SELECT imie, nazwisko - z tego wiersza zwracamy tylko dwie kolumny
--                              (tzw. projekcja).
--
-- Analogia (Kotlin):
--   klienci.filter { it.idklienta == 4 }.map { it.imie to it.nazwisko }
--
-- idklienta to PRIMARY KEY, więc baza nie skanuje całej tabeli, tylko trafia
-- w indeks - to odpowiednik repository.findById(4) w Spring Data.
-- Wynik ma 0 albo 1 wiersz, nigdy więcej.
--
-- Oczekiwany wynik: Anna Mariańska

SELECT imie, nazwisko
FROM klienci
WHERE idklienta = 4;
