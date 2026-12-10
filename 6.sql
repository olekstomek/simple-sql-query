-- =============================================================================
-- Zadanie 6. Samochód w bazie (marka, model), którego ubezpieczenie jest
-- najdroższe z wszystkich aut.
-- =============================================================================
--
-- Jak to działa:
--   1. Podzapytanie (SELECT MAX(ubezpieczenie) FROM auta) liczy jedną liczbę:
--      najwyższą kwotę ubezpieczenia (tu: 2588).
--   2. Zapytanie zewnętrzne zwraca wszystkie auta, które mają dokładnie tę kwotę.
--
-- Dlaczego nie ORDER BY ubezpieczenie DESC LIMIT 1 (pierwotna wersja)?
--   Ta wersja działa na obecnych danych, ale ma ukryty błąd przy remisie.
--   Jeśli dwa auta mają tak samo drogie ubezpieczenie, LIMIT 1 zwróci tylko
--   jedno z nich i nie wiadomo które (kolejność remisów nie jest określona,
--   może się zmienić np. po dodaniu indeksu albo aktualizacji bazy).
--   Analogia z Kotlina:
--     ORDER BY ... LIMIT 1  ~  auta.maxByOrNull { it.ubezpieczenie }
--                              (zawsze jeden element, nawet przy remisie)
--     WHERE = (SELECT MAX)  ~  val max = auta.maxOf { it.ubezpieczenie }
--                              auta.filter { it.ubezpieczenie == max }
--   Sprawdzone: po dodaniu auta z ubezpieczeniem 2588 stara wersja zwraca
--   tylko Forda Fiestę, nowa zwraca oba auta.
--
-- Oczekiwany wynik: Ford Fiesta

SELECT marka, model
FROM auta
WHERE ubezpieczenie = (SELECT MAX(ubezpieczenie) FROM auta);
