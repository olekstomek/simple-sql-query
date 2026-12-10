-- =============================================================================
-- Zadanie 9. Jakie auta (marka, model) kiedykolwiek wypożyczyła u nas osoba nr 4?
-- =============================================================================
--
-- Jak to działa:
--   Lustrzane odbicie zadania 8: tym razem szukamy aut, dla których istnieje
--   wypożyczenie klienta nr 4.
--   Analogia (Kotlin):
--     auta.filter { a -> wypozyczenia.any { it.idauta == a.idauta && it.idklienta == 4 } }
--
-- Dlaczego IN zamiast JOIN (pierwotna wersja)?
--   Gdyby klientka nr 4 wypożyczyła tego samego Opla Corsę dwa razy, JOIN
--   zwróciłby "Opel Corsa" dwukrotnie. Sprawdzone: po dodaniu drugiego
--   wypożyczenia auta nr 5 stara wersja zwraca 3 wiersze, nowa 2.
--   DISTINCT marka, model też usunąłby duplikat, ale skleiłby dwa RÓŻNE auta
--   tej samej marki i modelu (np. dwie Corsy o różnych idauta) w jeden wiersz.
--
-- Oczekiwany wynik: Fiat Punto, Opel Corsa

SELECT a.marka, a.model
FROM auta AS a
WHERE a.idauta IN (
    SELECT w.idauta
    FROM wypozyczenia AS w
    WHERE w.idklienta = 4
);
