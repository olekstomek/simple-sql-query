-- =============================================================================
-- Zadanie 7. Samochód (idauta, marka, model), który został najwcześniej
-- wypożyczony (decyduje datawyp).
-- =============================================================================
--
-- Jak to działa:
--   1. JOIN łączy każde wypożyczenie z autem, którego dotyczy
--      (wypozyczenia.idauta -> auta.idauta). To jak "dociągnięcie" encji Auto
--      do encji Wypozyczenie po kluczu obcym (@ManyToOne w JPA).
--   2. Podzapytanie (SELECT MIN(datawyp) FROM wypozyczenia) znajduje
--      najwcześniejszą datę wypożyczenia (tu: 2012-04-15).
--   3. Zostawiamy tylko wypożyczenia z tą datą i pokazujemy ich auta.
--
-- Usprawnienia względem pierwotnej wersji:
--   a) Jawny JOIN ... ON zamiast przecinka w FROM i warunku łączenia w WHERE.
--      Wynik jest ten sam, ale od razu widać, co jest warunkiem łączenia
--      tabel, a co filtrem. Przy przecinku łatwo zapomnieć warunku i dostać
--      iloczyn kartezjański (każde auto z każdym wypożyczeniem).
--   b) MIN() w podzapytaniu zamiast ORDER BY ... LIMIT 1 - z tego samego
--      powodu co w 6.sql: przy remisie (dwa wypożyczenia tego samego dnia)
--      dostaniemy wszystkie auta, a nie jedno przypadkowe.
--   c) DISTINCT - gdyby jedno auto miało dwa wypożyczenia w tym samym
--      najwcześniejszym dniu, nie pojawi się w wyniku dwa razy.
--
-- Oczekiwany wynik: 1, Fiat, Punto

SELECT DISTINCT a.idauta, a.marka, a.model
FROM auta AS a
JOIN wypozyczenia AS w ON w.idauta = a.idauta
WHERE w.datawyp = (SELECT MIN(datawyp) FROM wypozyczenia);
