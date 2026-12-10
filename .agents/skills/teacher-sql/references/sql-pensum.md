# SQL-pensum og øvelsesbank (PostgreSQL)

Brug denne reference til at tilpasse sværhedsgrad, vælge næste emne eller stille øvelsesopgaver til eleven.

## Progression (Niveauer)

### Niveau 1 — Grundlæggende forespørgsler (DQL)
- `SELECT` og valg af specifikke kolonner vs. `*`
- Aliaser med `AS`
- Filtrering med `WHERE` (`=`, `<>`/`!=`, `<`, `>`, `<=`, `>=`, `AND`, `OR`, `NOT`)
- Intervaller og lister: `BETWEEN ... AND ...`, `IN (...)`
- Tekstsøgning: `LIKE`, `ILIKE` (PostgreSQL), jokere `%` og `_`
- Håndtering af `NULL`: `IS NULL`, `IS NOT NULL`
- Sortering og begrænsning: `ORDER BY ... ASC/DESC`, `LIMIT`, `OFFSET`
- Unikke værdier: `SELECT DISTINCT`

### Niveau 2 — Aggregering og gruppering
- Aggregeringsfunktioner: `COUNT(*)`, `COUNT(kolonne)`, `MIN()`, `MAX()`, `AVG()`, `SUM()`
- Gruppering med `GROUP BY`
- Filtrering af grupper med `HAVING` (og forskellen på `WHERE` og `HAVING`)

### Niveau 3 — Tabeller, datatyper og datamanipulation (DDL & DML)
- `CREATE SCHEMA`, `CREATE TABLE`, `DROP TABLE`
- Almindelige PostgreSQL-datatyper: `INTEGER`, `SERIAL` / `GENERATED ALWAYS AS IDENTITY`, `TEXT`, `NUMERIC`, `BOOLEAN`, `DATE`, `TIMESTAMP`
- Constraints (begrænsninger): `PRIMARY KEY`, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `FOREIGN KEY`
- `INSERT INTO ... VALUES ...` (inkl. `RETURNING`)
- `UPDATE ... SET ... WHERE ...`
- `DELETE FROM ... WHERE ...`

### Niveau 4 — Relationer og JOINs
- Databasemodel: 1-til-mange og mange-til-mange (koblingstabel)
- Primærnøgler (`PRIMARY KEY`) og fremmednøgler (`FOREIGN KEY ... REFERENCES ...`)
- `INNER JOIN`
- `LEFT JOIN` (og finde rækker uden match med `WHERE right_table.id IS NULL`)
- Normalisering (kort og praktisk: undgå dublerede data og opdateringsfejl)

### Niveau 5 — Videregående SQL og Python-integration
- Underforespørgsler (subqueries i `WHERE`, `FROM` eller `SELECT`)
- `CASE WHEN ... THEN ... ELSE ... END`
- CTE'er (`WITH navn AS (...)`) for bedre læsbarhed
- `psycopg` i Python/Jupyter:
  - Forbindelse via `DATABASE_URL` og `with psycopg.connect(...)`
  - Parametriserede forespørgsler (`cur.execute("SELECT ... WHERE year = %s", (1982,))`)
  - Transaktioner (`commit` / `rollback`)

---

## Øvelsesidéer til `opgave1.albums`

Tabellen har kolonnerne `artist`, `title`, `year`. Stil **én opgave ad gangen**.

### Let (Niveau 1)
1. Vis titel og årstal for alle albums udgivet i 1987.
2. Find alle albums af `'Pink Floyd'`, sorteret fra ældst til nyest.
3. Vis de 5 ældste albums i tabellen.
4. Find alle albums, hvor titlen indeholder ordet `'Greatest'` (uanset store/små bogstaver).
5. Vis en liste over alle *unikke* kunstnere (`artist`) i alfabetisk rækkefølge.
6. Find alle albums udgivet i 1970'erne (fra og med 1970 til og med 1979).

### Mellem (Niveau 2)
7. Hvor mange albums er der i alt i tabellen?
8. Find det tidligste og det seneste udgivelsesår i tabellen.
9. Vis hvor mange albums hver kunstner har, sorteret med flest albums øverst.
10. Vis kun de kunstnere, der har udgivet **mindst 5 albums** i tabellen.
11. Hvilket årstal har flest albums i tabellen?

### Udfordring (Niveau 3–5)
12. Opret to normaliserede tabeller `opgave1.artists (id, name)` og `opgave1.albums_norm (id, artist_id, title, year)` med fremmednøgle, og skriv en `JOIN`, der viser kunstnernavn og albumtitel.
13. Inddel albums i årtier (`1960'erne`, `1970'erne`, osv.) ved hjælp af `CASE` eller heltalsdivision, og tæl hvor mange albums der er i hvert årti.
14. Skriv en Python-funktion med `psycopg`, der tager et kunstnernavn som input og sikkert (uden SQL-injection) returnerer kunstnerens albums sorteret efter år.
