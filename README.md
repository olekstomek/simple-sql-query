# simple-sql-query

Proste ćwiczenie z SQL (MySQL / MariaDB) z [kursu MySQL Mirosława Zelenta](http://miroslawzelent.pl/kurs-mysql/):
mała baza **wypożyczalni samochodów** i 10 zadań polegających na napisaniu zapytań `SELECT`,
które wyciągają z niej konkretne informacje.

Każde rozwiązanie jest w osobnym pliku `N.sql` i zawiera komentarz, który wyjaśnia,
jak zapytanie działa, dlaczego jest napisane w taki sposób i jaki wynik powinno zwrócić.

## Zawartość repozytorium

| Plik | Co to jest |
|---|---|
| `polecenia.pdf` | Treść ćwiczenia: 10 poleceń „napisz zapytanie, które wyjmie z bazy…”. |
| `samochody.sql` | Zrzut bazy `samochody` z phpMyAdmin: struktura 3 tabel i dane testowe. |
| `1.sql` … `10.sql` | Rozwiązania zadań 1–10, każde z komentarzem. |
| `index.php` | Prosta strona PHP, która wykonuje zapytanie z `zapytanie.txt` i rysuje wynik w tabeli HTML. |
| `dbconnect.php` | Dane połączenia z bazą dla `index.php` (localhost, `root`, bez hasła). |
| `zapytanie.txt` | Zapytanie, które wykona `index.php` (domyślnie `SELECT * from klienci`). |

## Model danych

Baza ma trzy tabele. `wypozyczenia` jest tabelą pośrednią, która łączy klientów z autami
(relacja wiele-do-wielu: jeden klient może wypożyczyć wiele aut, jedno auto może być
wypożyczane przez wielu klientów). W świecie JPA to odpowiednik encji `Wypozyczenie`
z dwoma polami `@ManyToOne`.

```mermaid
erDiagram
    klienci ||--o{ wypozyczenia : "wypożycza"
    auta    ||--o{ wypozyczenia : "jest wypożyczane"
    klienci {
        int idklienta PK
        text imie
        text nazwisko
        text dowod
        text adres "np. 'Rolna 57, 40-001'"
        text miasto
        text plec "'m' lub 'k'"
    }
    auta {
        int idauta PK
        text marka
        text model
        int przebieg
        int rocznik
        text kolor
        int ubezpieczenie
    }
    wypozyczenia {
        int idwyp PK
        int idklienta FK
        int idauta FK
        date datawyp
        date datazwrotu
        int naleznosc
    }
```

Dane są celowo małe (5 aut, 4 klientów, 4 wypożyczenia), żeby wynik każdego zapytania
dało się sprawdzić „na oko”.

## Zadania i rozwiązania

| # | Polecenie (skrót) | Technika SQL | Oczekiwany wynik |
|---|---|---|---|
| 1 | Imię i nazwisko klienta nr 4 | `WHERE` po kluczu głównym, projekcja kolumn | Anna Mariańska |
| 2 | Auta z rocznika 2010 | `WHERE` po liczbie | Ford Focus, Opel Corsa |
| 3 | Wszystkie auta marki Ford | `WHERE` po tekście | Ford Focus, Ford Fiesta |
| 4 | Auta o id od 2 do 4 włącznie | `BETWEEN` | auta 2, 3, 4 |
| 5 | Klienci z Katowic z ulicy Rolnej | `AND`, `LIKE 'Rolna %'` | Joanna Pastewniak, Jan Jakubowski |
| 6 | Auto z najdroższym ubezpieczeniem | podzapytanie z `MAX()` | Ford Fiesta |
| 7 | Auto wypożyczone najwcześniej | `JOIN` + podzapytanie z `MIN()` | 1, Fiat Punto |
| 8 | Kto wypożyczył auto nr 1 | `IN (podzapytanie)` (semi-join) | Jan Jakubowski, Anna Mariańska |
| 9 | Jakie auta wypożyczyła osoba nr 4 | `IN (podzapytanie)` | Fiat Punto, Opel Corsa |
| 10 | Jakie auta wypożyczyła Pastewniak | `IN` + `JOIN` przez 3 tabele | Ford Fiesta |

Wszystkie zapytania zostały uruchomione na MariaDB 10.11 z danymi z `samochody.sql`
i zwracają powyższe wyniki.

## Co zostało usprawnione względem pierwszej wersji

Pierwotne zapytania dawały poprawne wyniki na danych testowych, ale kilka z nich
miało ukryte problemy, które wyszłyby przy innych danych albo w innej bazie.

1. **Remisy przy „największy / najwcześniejszy” (6, 7).**
   `ORDER BY … LIMIT 1` zawsze zwraca jeden wiersz, nawet gdy dwa auta mają
   identyczne, najdroższe ubezpieczenie. Wtedy wynik jest przypadkowy.
   Teraz używamy `WHERE kolumna = (SELECT MAX(kolumna) …)`, które zwraca wszystkie
   remisujące wiersze. To różnica między `maxByOrNull {}` a `filter { it == max }` w Kotlinie.

2. **Duplikaty przy złączeniach (8, 9, 10).**
   `JOIN` zwraca jeden wiersz na każdą parę, więc klient, który wypożyczył to samo auto
   dwa razy, pojawiłby się w wyniku dwa razy. Teraz używamy `IN (podzapytanie)`,
   czyli pytamy „czy istnieje pasujące wypożyczenie?”, a nie „podaj wszystkie pary”.
   Sprawdzone na danych z dodatkowym wypożyczeniem: stara wersja zadania 9 zwracała
   „Opel Corsa” dwa razy, nowa raz.

3. **Jawny `JOIN … ON` zamiast przecinka w `FROM` (7, 10).**
   Warunek łączenia tabel jest oddzielony od filtrów, więc trudniej go zgubić
   i przypadkiem dostać iloczyn kartezjański (każdy wiersz z każdym).

4. **Apostrofy zamiast cudzysłowów dla tekstu (3, 5, 10).**
   W standardzie SQL `'Ford'` to tekst, a `"Ford"` to nazwa kolumny. Sprawdzone:
   pierwotne `3.sql` w trybie `ANSI_QUOTES` kończy się błędem
   `Unknown column 'Ford' in 'WHERE'`. To samo stałoby się w PostgreSQL czy w H2
   używanym w testach Springa.

5. **Dokładniejszy wzorzec `LIKE` (5).**
   `'Rolna%'` pasowałoby też do innej ulicy, np. „Rolnaowa”. `'Rolna %'` (ze spacją)
   pasuje tylko do ulicy Rolnej z dowolnym numerem.

6. **Komentarze `--` zamiast `#` i jawne listy kolumn (wszystkie pliki).**
   `--` to standardowy komentarz SQL (`#` działa tylko w MySQL/MariaDB).
   Zadanie 4 zwraca teraz jawną listę kolumn zamiast `SELECT *`, tak jak zadania 2 i 3.

## Jak uruchomić

### Wariant 1: sama baza (najprościej)

Potrzebny jest MySQL albo MariaDB. Przykład z Dockerem:

```bash
docker run -d --name samochody -p 3306:3306 \
  -e MARIADB_ALLOW_EMPTY_ROOT_PASSWORD=1 -e MARIADB_DATABASE=samochody \
  mariadb:11

# po kilku sekundach, gdy baza wstanie:
docker exec -i samochody mariadb samochody < samochody.sql

# uruchomienie wybranego zadania:
docker exec -i samochody mariadb --default-character-set=utf8mb4 samochody < 7.sql
```

`--default-character-set=utf8mb4` jest potrzebne, żeby polskie znaki
(np. „Mariańska”) wyświetliły się poprawnie w konsoli.

### Wariant 2: przez `index.php` (jak w oryginalnym kursie, np. XAMPP)

1. Zaimportuj `samochody.sql` przez phpMyAdmin.
2. Skopiuj pliki do katalogu serwera WWW (np. `htdocs`).
3. Wklej zapytanie do `zapytanie.txt` i otwórz `index.php` w przeglądarce.

`index.php` pozwalał sprawdzać rozwiązania bez konsoli. Wyświetla na sztywno
18 kolumn ze wszystkich tabel i wypełnia tylko te, które zwróciło zapytanie.

## Uwagi do `index.php` i struktury bazy

To kod szkoleniowy sprzed lat i tak go warto traktować. Nie był zmieniany
w tej wersji, ale kilka rzeczy jest dobrym materiałem do nauki:

- **Wykonywanie dowolnego SQL z pliku** to w praktyce furtka do SQL injection:
  kto może zmienić `zapytanie.txt`, ten może też wykonać `DROP TABLE`.
  W aplikacji użylibyśmy zapytań parametryzowanych (`PreparedStatement`, `JdbcTemplate`).
- **Logowanie jako `root` bez hasła** jest akceptowalne tylko lokalnie.
- **Brak obsługi błędów**: wynik `mysqli_query` nie jest sprawdzany, a `display_errors`
  jest wyłączone, więc przy błędnym zapytaniu nie widać komunikatu bazy. Na PHP 7
  `mysqli_query` zwraca `false` i strona po cichu pokazuje pusty wynik. Na PHP 8
  kończy się to błędem krytycznym (od 8.1 mysqli domyślnie rzuca `mysqli_sql_exception`,
  a w 8.0 `mysqli_num_rows(false)` rzuca `TypeError`), więc strona urywa się bez wyjaśnienia.
- **Brak kluczy obcych** w `samochody.sql`: kolumny `wypozyczenia.idklienta` i `idauta`
  nie mają `FOREIGN KEY`, więc baza pozwoli dodać wypożyczenie nieistniejącego auta.
- **Typy kolumn**: kwoty (`ubezpieczenie`, `naleznosc`) są w `INT`. W systemach płatności
  użylibyśmy `DECIMAL(10,2)` (odpowiednik `BigDecimal`), a krótkie teksty byłyby `VARCHAR`
  zamiast `TEXT`.

## Licencja

[MIT](LICENSE)
