-- =============================================================================
-- Zadanie 3. Wszystkie dane na temat samochodów marki Ford posiadanych przez nas
-- (innymi słowy: "jakie mamy auta marki Ford w firmie i co o nich wiemy?").
-- =============================================================================
--
-- Jak to działa:
--   Filtr po kolumnie tekstowej marka.
--
-- Usprawnienie względem pierwotnej wersji:
--   tekst w apostrofach 'Ford', a nie w cudzysłowach "Ford".
--   W standardzie SQL apostrofy oznaczają łańcuch znaków, a cudzysłowy
--   oznaczają nazwę kolumny/tabeli. MySQL domyślnie przymyka na to oko, ale
--   z trybem ANSI_QUOTES (albo w PostgreSQL, Oracle, H2 w testach) zapytanie
--   z "Ford" szukałoby kolumny o nazwie Ford i zakończyłoby się błędem.
--
-- Wielkość liter:
--   kolumna marka ma collation utf8_polish_ci ("ci" = case insensitive),
--   więc warunek dopasuje też 'ford' czy 'FORD'. W Kotlinie byłoby to
--   it.marka.equals("Ford", ignoreCase = true).
--
-- Oczekiwany wynik: Ford Focus (2), Ford Fiesta (3)

SELECT idauta, marka, model, przebieg, rocznik, kolor, ubezpieczenie
FROM auta
WHERE marka = 'Ford';
