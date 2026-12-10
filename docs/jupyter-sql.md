# Brug SQL direkte i Jupyter

Denne vejledning viser, hvordan du kører SQL direkte i [SQL-notebooken](../notebooks/sql.ipynb) mod MySQL-containeren i devcontaineren.

## 1. Start projektet

Åbn projektet i devcontaineren. MySQL startes automatisk sammen med devcontaineren.

Installér notebook-projektets afhængigheder fra terminalen:

```sh
cd notebooks
uv sync
```

I Jupyter skal notebooken bruge Python-miljøet fra `notebooks/.venv`. Hvis du lige har installeret afhængigheder, skal du vælge dette kernel og genstarte det.

## 2. Første opstart af databasen

På en tom MySQL-datavolume opretter Compose databasen `opgave1` og indlæser SQL-filerne `opret-skema-opgave1.sql` og `opret-albums.sql`. Det giver notebooken en tabel med albums klar til forespørgsler.

Init-filer køres kun, når MySQL-datavolumen oprettes første gang. Eksisterende PostgreSQL-data flyttes ikke automatisk til MySQL; PostgreSQL-volumen bliver liggende urørt.

## 3. Kør forbindelsescellen

Kør opsætningscellen i notebooken før dine SQL-celler. Den bruger `DATABASE_URL` fra Compose, indlæser SQL-magien og sætter en tabelstil, som virker med den installerede PrettyTable-version.

## 4. Skriv SQL i en separat celle

Start SQL-cellen med `%%sql` på allerførste linje:

```sql
%%sql
SELECT *
FROM opgave1.albums;
```

I MySQL er schema og database samme begreb; `opgave1.albums` betyder derfor tabellen `albums` i databasen `opgave1`.

Kør opsætningscellen igen efter en genstart af kernel, før du kører SQL-cellerne.

## Fejlfinding

- **`Cell magic %%sql not found`**: SQL-magien er ikke indlæst. Kør opsætningscellen først. Hvis pakken mangler, kør `uv sync` fra `notebooks/`, vælg `notebooks/.venv` som kernel, og genstart det.
- **`ModuleNotFoundError: pymysql`**: Kør `uv sync` fra `notebooks/`, og genstart kernel.
- **`KeyError: DEFAULT` eller `KeyError: PLAIN_COLUMNS`**: Kør hele opsætningscellen, inklusive importen af `prettytable` og linjen, der sætter `prettytable.PLAIN_COLUMNS`.
- **Forbindelsesfejl**: Kontrollér, at MySQL-containeren kører, og at notebooken er åbnet i devcontaineren. Værtsnavnet `mysql` er containerens netværksnavn og kan ikke nødvendigvis bruges fra værten.
