-- =============================================================================
-- Zadanie 10. Jakie auta (marka, model) kiedykolwiek wypożyczyła u nas osoba
-- o nazwisku "Pastewniak"?
-- =============================================================================
--
-- Jak to działa:
--   Tu potrzebujemy wszystkich trzech tabel, bo nazwisko jest w klienci,
--   a auto w auta - łączy je dopiero tabela wypozyczenia
--   (tabela pośrednia relacji wiele-do-wielu, jak @ManyToMany z @JoinTable).
--
--   1. Podzapytanie: JOIN wypozyczenia z klienci, filtr po nazwisku
--      -> zbiór idauta wypożyczonych przez osoby o nazwisku Pastewniak.
--   2. Zapytanie zewnętrzne: auta, których idauta jest w tym zbiorze.
--
--   Ścieżka po danych: klienci (nazwisko) -> wypozyczenia (idklienta, idauta)
--   -> auta (marka, model). Trochę jak routing w sieci: z punktu A do C
--   nie ma bezpośredniego łącza, więc idziemy przez "router" B.
--
-- Usprawnienia względem pierwotnej wersji:
--   - jawny JOIN ... ON zamiast złączenia przecinkiem,
--   - IN zamiast JOIN na auta, żeby to samo auto nie pojawiło się kilka razy,
--   - 'Pastewniak' w apostrofach.
--
-- Uwaga: nazwisko nie jest unikalne. Jeśli w bazie będzie dwóch klientów
-- o nazwisku Pastewniak, zapytanie zwróci auta obojga. Gdy chodzi o konkretną
-- osobę, pewniej jest filtrować po idklienta (jak w zadaniu 9).
--
-- Oczekiwany wynik: Ford Fiesta

SELECT a.marka, a.model
FROM auta AS a
WHERE a.idauta IN (
    SELECT w.idauta
    FROM wypozyczenia AS w
    JOIN klienci AS k ON k.idklienta = w.idklienta
    WHERE k.nazwisko = 'Pastewniak'
);
