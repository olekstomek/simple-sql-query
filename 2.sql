-- =============================================================================
-- Zadanie 2. Wszystkie dane samochodów z rocznika 2010.
-- =============================================================================
--
-- Jak to działa:
--   FROM auta + WHERE rocznik = 2010 - filtrujemy auta po roczniku.
--   rocznik jest typu INT, więc porównujemy z liczbą (bez cudzysłowów).
--
-- Dlaczego jawna lista kolumn zamiast SELECT *?
--   "Wszystkie dane" można by zapisać jako SELECT *, ale jawna lista kolumn
--   to dobra praktyka w kodzie produkcyjnym: gdy ktoś doda do tabeli nową
--   kolumnę (np. duży BLOB ze zdjęciem), zapytanie nadal zwróci to samo,
--   a mapowanie wyniku (np. RowMapper w JdbcTemplate) się nie rozjedzie.
--   To jak DTO zamiast przekazywania całej encji JPA.
--
-- Uwaga: brak indeksu na kolumnie rocznik, więc baza przejrzy całą tabelę
-- (full table scan). Przy 5 wierszach nie ma to znaczenia, przy milionach
-- warto byłoby dodać indeks.
--
-- Oczekiwany wynik: Ford Focus (2), Opel Corsa (5)

SELECT idauta, marka, model, przebieg, rocznik, kolor, ubezpieczenie
FROM auta
WHERE rocznik = 2010;
