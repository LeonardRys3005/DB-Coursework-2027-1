# Assignment 5 · Mexico City transit data warehouse

Team **Sistema-Comandas-Damas-Hernandez** (3CV4). The warehouse holds the daily ridership of the Mexico City **Metro** and **Metrobús** from January 2021 to October 2026. We chose transit data because it differs from every project of the semester: earthquakes, water consumption, municipal public works, and our own order system.

<p>
  <a href="https://github.com/Actronix09/DWH-Movilidad-CDMX/tree/e632386"><img alt="Repository at the submitted revision" src="https://img.shields.io/badge/Repository%20%C2%B7%20e632386-116466?style=for-the-badge&amp;logo=github"></a>
</p>

The repository README, in Spanish, documents the model, every ETL step, and how to run it. The SQL at that revision is [`db/`](https://github.com/Actronix09/DWH-Movilidad-CDMX/tree/e632386/db) for the schema, [`etl/`](https://github.com/Actronix09/DWH-Movilidad-CDMX/tree/e632386/etl) for the five ETL steps, and [`sql/`](https://github.com/Actronix09/DWH-Movilidad-CDMX/tree/e632386/sql) for the analysis queries.

| | |
| :-- | :-- |
| **Source** | Mexico City Open Data Portal: [Metro daily ridership](https://datos.cdmx.gob.mx/dataset/afluencia-diaria-del-metro-cdmx) (by station) and [Metrobús daily ridership](https://datos.cdmx.gob.mx/dataset/afluencia-diaria-de-metrobus-cdmx) (by line), October 2026 cut |
| **Stack** | PostgreSQL 16.4 in a container (Docker or Podman compose); the ETL is plain SQL run by a shell script |
| **Facts** | 1,246,050 rows of day × station × fare type (Metro) and 106,500 rows of day × line × fare type (both systems) |
| **Riders loaded** | 6,417,223,013 on the Metro and 2,708,471,977 on Metrobús, equal to the CSV totals |
| **Dimensions** | Date (2,130 days), system (2), line (19), station (195), and fare type (3) |

![Average daily riders per month](docs/img/afluencia-mensual.png)

## Model

![Fact constellation](docs/img/modelo-estrella.png)

The Metro reports each station and Metrobús reports only each line, so the warehouse is a **fact constellation**. Two fact tables share the date, line, and fare type dimensions:

- `fact_afluencia_estacion` has one row per day, Metro station, and fare type. This is the source grain.
- `fact_afluencia_linea` has one row per day, line, and fare type. Metrobús rows come straight from its file. Metro rows are the sum of the line's stations, which puts both systems on the same grain.

The station dimension depends on the line, so a transfer station such as Pantitlán has one row per line, as in the source, and summing by line counts no one twice. A materialized `GROUP BY CUBE` view precomputes system × year × month × fare type.

## Data quality

The ETL fixes these source problems and logs each one in `stg.bitacora_calidad`:

| System | Problem | Rows | Fix |
| :-- | :-- | --: | :-- |
| Metro | Text encoded twice as UTF-8 («LÃ­nea 1») | 738,651 | Decoded again |
| Metro | Line written as «Linea 1» without the accent | 730,665 | Unified to «Línea 1» |
| Metrobús | Line written as «Linea 1» or «linea 1» | 6,832 | Unified to «Línea 1» |
| Metro | Station names missing accents or with different capitals | 12,795 | Kept the accented, capitalized name |
| Metrobús | Ridership with decimals (`11876.08436`) | 57 | Rounded and flagged `es_estimado = true` |

Without cleaning, the Metro would have 450 line and station pairs instead of 195.

## How to verify

```bash
git clone https://github.com/Actronix09/DWH-Movilidad-CDMX && cd DWH-Movilidad-CDMX
git checkout e632386
./scripts/descargar.sh        # downloads both CSV files
docker compose up -d          # PostgreSQL on localhost:5450, creates the schema
./scripts/etl.sh              # extract, clean, load and verify (about a minute)
./scripts/consultas.sh        # analysis queries
```

The last ETL step compares the warehouse with the raw CSV files: row counts, total riders per system, days without gaps, and stations without name variants. If any check fails, the ETL exits with an error.

## Evidence

Taken on 14 December 2026 on the local database, loaded from the October 2026 files.

| Screenshot | What it verifies |
| :-- | :-- |
| [![ETL run](docs/img/01-etl.png)](docs/img/01-etl.png) | **ETL run.** The five steps in order: raw rows, the data quality log, the dimensions, the facts, and the 8 checks against the CSV files, all ✔ |
| [![Warehouse tables](docs/img/02-tablas.png)](docs/img/02-tablas.png) | **Warehouse tables.** The `stg` and `dwh` schemas with their columns, rows counted with `count(*)`, and size on disk |
| [![Queries 1 to 3](docs/img/03-consultas-volumen.png)](docs/img/03-consultas-volumen.png) | **Queries 1–3.** Riders by system and year with `ROLLUP`, the 10 busiest Metro stations in 2025, and weekday against weekend averages |
| [![Queries 4 to 7](docs/img/04-consultas-tendencias.png)](docs/img/04-consultas-tendencias.png) | **Queries 4–7.** Fare type shares, recovery against 2021 with `lag` and `first_value`, the busiest lines, and the 2025 slices of the cube |

## Findings

- From January 2021 to October 2026 both systems carried 9,126 million riders: 70 % on the Metro and 30 % on Metrobús.
- From January to October, the Metro's daily average grew from 2.08 million in 2021 to 3.45 million in 2026 (+66 %). Metrobús peaked in 2024 at 1.45 million and dipped slightly in 2025 and 2026.
- The busiest Metro stations in 2025 were Cuatro Caminos, Constitución de 1917, and Indios Verdes, each at the end of its line, with more than 96 thousand riders per weekday.
- Single-trip tickets fell from 30 % of Metro entries in 2021 to almost 0 % from 2024 on; nearly everyone now enters with a card.
- Metrobús Line 1 carries almost 30 % of its system, while the Metro's busiest line, Line 2, carries 17 %.

## Team

- Damas Garnica Adrian · [@Actronix09](https://github.com/Actronix09)
- Hernandez Barrios Samuel Rodrigo · [@Samuel-Hdzx07](https://github.com/Samuel-Hdzx07)
