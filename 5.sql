-- =============================================================================
-- Zadanie 5. Imiona i nazwiska klientów, którzy mieszkają w Katowicach
-- na ulicy Rolnej (pod dowolnym numerem).
-- =============================================================================
--
-- Jak to działa:
--   Dwa warunki połączone AND - oba muszą być spełnione.
--   LIKE 'Rolna %' to dopasowanie wzorca:
--     %  - dowolny ciąg znaków (także pusty), jak .* w regexie,
--     _  - dokładnie jeden dowolny znak, jak . w regexie.
--   Kolumna adres ma format 'Ulica numer, kod', np. 'Rolna 57, 40-001',
--   więc szukamy adresów zaczynających się od "Rolna ".
--   W Kotlinie: it.adres.startsWith("Rolna ").
--
-- Usprawnienie względem pierwotnej wersji ("Rolna%"):
--   dodana spacja przed %. Bez niej wzorzec dopasowałby także np.
--   'Rolnaowa 3' czy 'Rolnarska 7', czyli inne ulice.
--   Do tego apostrofy zamiast cudzysłowów (patrz komentarz w 3.sql).
--
-- Wydajność: LIKE z % tylko na KOŃCU może użyć indeksu (gdyby był),
-- bo to tak naprawdę wyszukiwanie po prefiksie. LIKE '%Rolna%' już nie może.
--
-- Uwaga projektowa: trzymanie ulicy, numeru i kodu w jednej kolumnie tekstowej
-- utrudnia takie wyszukiwanie. W prawdziwym systemie byłyby to osobne kolumny
-- (ulica, nr_domu, kod_pocztowy).
--
-- Oczekiwany wynik: Joanna Pastewniak, Jan Jakubowski

SELECT imie, nazwisko
FROM klienci
WHERE miasto = 'Katowice'
  AND adres LIKE 'Rolna %';
