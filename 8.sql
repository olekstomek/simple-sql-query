-- =============================================================================
-- Zadanie 8. Imiona i nazwiska osób, które wypożyczyły kiedykolwiek samochód nr 1.
-- =============================================================================
--
-- Jak to działa:
--   1. Podzapytanie zbiera identyfikatory klientów, którzy mają choć jedno
--      wypożyczenie auta nr 1: (SELECT idklienta FROM wypozyczenia WHERE idauta = 1)
--   2. Zapytanie zewnętrzne zwraca klientów, których id jest w tym zbiorze.
--   To tzw. semi-join: "pokaż klienta, jeśli ISTNIEJE pasujące wypożyczenie".
--   Analogia (Kotlin):
--     klienci.filter { k -> wypozyczenia.any { it.idklienta == k.idklienta && it.idauta == 1 } }
--
-- Dlaczego nie zwykły JOIN (pierwotna wersja)?
--   JOIN zwraca jeden wiersz na każdą PARĘ klient-wypożyczenie. Jeśli ktoś
--   wypożyczył auto nr 1 trzy razy, pojawiłby się w wyniku trzy razy.
--   IN (...) zwraca każdego klienta najwyżej raz, bez potrzeby DISTINCT.
--
-- Wersja z JOIN, równoważna na obecnych danych (dla porównania):
--   SELECT DISTINCT k.imie, k.nazwisko
--   FROM klienci AS k
--   JOIN wypozyczenia AS w ON w.idklienta = k.idklienta
--   WHERE w.idauta = 1;
--   Uwaga: DISTINCT po (imie, nazwisko) "skleiłby" dwóch różnych klientów
--   o tym samym imieniu i nazwisku. Wersja z IN nie ma tego problemu.
--
-- Oczekiwany wynik: Jan Jakubowski, Anna Mariańska

SELECT k.imie, k.nazwisko
FROM klienci AS k
WHERE k.idklienta IN (
    SELECT w.idklienta
    FROM wypozyczenia AS w
    WHERE w.idauta = 1
);
