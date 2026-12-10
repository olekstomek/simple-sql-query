-- =============================================================================
-- Zadanie 4. Samochody o numerach w bazie od 2 do 4 włącznie.
-- =============================================================================
--
-- Jak to działa:
--   BETWEEN 2 AND 4 jest domknięty z OBU stron, czyli to dokładnie to samo co
--   idauta >= 2 AND idauta <= 4.
--   Analogia: w Kotlinie 2..4 (a nie 2 until 4).
--
--   Ponieważ idauta to klucz główny, baza wykona tzw. range scan po indeksie,
--   czyli przeczyta tylko potrzebny fragment, a nie całą tabelę.
--
-- Usprawnienie: jawna lista kolumn zamiast SELECT * (spójnie z zadaniami 2 i 3).
--
-- Pułapka na przyszłość: BETWEEN na datach z godziną (DATETIME).
--   datawyp BETWEEN '2012-11-01' AND '2012-11-30' NIE obejmie 30 listopada
--   po północy (np. '2012-11-30 10:00'). Dla zakresów czasu bezpieczniej pisać
--   kol >= '2012-11-01' AND kol < '2012-12-01' (przedział półotwarty).
--
-- Oczekiwany wynik: auta o id 2, 3, 4

SELECT idauta, marka, model, przebieg, rocznik, kolor, ubezpieczenie
FROM auta
WHERE idauta BETWEEN 2 AND 4;
