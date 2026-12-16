# Assigned Project | Seismic Data Visualization System

IPN - ESCOM | Database Course | Group 3CV4 | Semester 2027-1

[Back to the portfolio](../README.md)

## Run and verify

### Project links

- [Original repository](https://github.com/gabrielhuav/Seismic-Data-Visualization-System)
- [Team fork](https://github.com/danniwla/Seismic-Data-Visualization-System)
- [Submitted revision: a9e61c5](https://github.com/danniwla/Seismic-Data-Visualization-System/tree/a9e61c5)
- [Technical documentation](https://github.com/danniwla/Seismic-Data-Visualization-System/blob/a9e61c5/README.md)
- [Improvement Pull Request #1](https://github.com/danniwla/Seismic-Data-Visualization-System/pull/1)
- [Public static demonstration](https://danniwla.github.io/Seismic-Data-Visualization-System/)

### Technologies

| Component | Technology |
| --- | --- |
| Frontend | HTML, CSS and JavaScript |
| Backend | PHP 8.2 |
| Web server | Apache |
| DBMS | PostgreSQL 17 |
| Data model | Data warehouse |
| Local environment | Docker and Docker Compose |
| Static hosting | GitHub Pages |
| Version control | Git and GitHub |

### Local installation

Prerequisites:

- Git.
- Docker Desktop.
- Docker Compose.
- Available host ports 80 and 5433.

Clone the repository:

```bash
git clone https://github.com/danniwla/Seismic-Data-Visualization-System.git
cd Seismic-Data-Visualization-System
git checkout a9e61c5
```

Start the services:

```bash
docker compose up --build -d
docker compose ps
```

The initial database load may take several minutes because of the size of the SQL datasets.

Verify database availability:

```bash
docker compose exec db pg_isready
```

Open the functional application:

http://localhost/vista.html

The GitHub Pages version is a static demonstration. Features that require PHP and PostgreSQL must be tested using the Docker environment.

AEROIPN and the seismic system use the same local PostgreSQL host port. Stop the local AEROIPN containers before starting the seismic system if a port conflict occurs.

## Partial 1

### Original research article

Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. AZCATL, 4(6), 28–33.

DOI: https://doi.org/10.24275/AZC2026E1004

### Project description

The Seismic Data Visualization System analyzes historical seismic activity in Mexico.

The system integrates seismic records, geographic information, demographic data and economic indicators into a PostgreSQL data warehouse.

Its objective is to facilitate the exploration of seismic events and their relationship with population and economic impact indicators.

### Original system

The original application provides:

- Seismic statistics.
- Geographic visualization.
- Economic impact charts.
- Population-related analysis.
- Basic filtering options.

### Data warehouse structure

The database is organized around four dimension tables and one fact table.

| Table | Description |
| --- | --- |
| dim_sismos | Magnitude, depth, location and seismic event information |
| dim_tiempo | Dates, years, months, days and quarters |
| dim_zonas | Geographic and demographic information |
| dim_economia | Economic indicators |
| fact_impacto_sismos_imputed | Integrated seismic impact indicators |

### Data warehouse model

```mermaid
erDiagram
    DIM_SISMOS ||--o{ FACT_IMPACTO_SISMOS_IMPUTED : references
    DIM_TIEMPO ||--o{ FACT_IMPACTO_SISMOS_IMPUTED : references
    DIM_ZONAS ||--o{ FACT_IMPACTO_SISMOS_IMPUTED : references
    DIM_ECONOMIA ||--o{ FACT_IMPACTO_SISMOS_IMPUTED : references
```

The model represents the dimension-to-fact relationships. The fact table references the four dimensions through foreign keys.

### Database schema

[SQL schema and datasets](https://github.com/danniwla/Seismic-Data-Visualization-System/tree/a9e61c5/sql)

The original repository, research article and database scripts are linked above.

The original downloaded revision and additional Partial 1 screenshots remain to be documented.


### First partial evidence

| Evidence | Screenshot |
|---|---|
| Original research article | ![Original article](docs/img/parcial-1/01-articulo-original.png) |
| Original repository, revision 8569667 | ![Original repository](docs/img/parcial-1/02-repositorio-original.png) |
| Cloned repository | ![Local repository](docs/img/parcial-1/03-carpeta-descargada.png) |
| Data warehouse tables | ![Database tables](docs/img/parcial-1/04-esquema-datos.png) |


## Partial 2

### Data warehouse implementation

The database was initialized using PostgreSQL and Docker.

The following record counts were verified:

| Table | Records |
| --- | ---: |
| dim_sismos | 319592 |
| dim_tiempo | 319592 |
| dim_zonas | 32 |
| dim_economia | 32 |
| fact_impacto_sismos_imputed | 196576 |
| Total | 835824 |

The verified dataset covers dates from January 20, 1900, to April 3, 2025.

### Data warehouse and source version history

| Revision | Description |
| --- | --- |
| [ac406da](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/commit/ac406da) | Updated data warehouse |
| [8569667](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/tree/8569667) | Original upstream baseline |
| [15393a0](https://github.com/danniwla/Seismic-Data-Visualization-System/commit/15393a0) | Static dashboard publication |
| [5df6f92](https://github.com/danniwla/Seismic-Data-Visualization-System/commit/5df6f92) | Advanced seismic filters |
| [a9e61c5](https://github.com/danniwla/Seismic-Data-Visualization-System/tree/a9e61c5) | Final submitted implementation |

The upstream repository was checked for additional updates. The latest upstream revision remains 8569667.

The correspondence between the updated manuscript R3 and the data warehouse revision must still be confirmed.


### Updated manuscript (R3)

The link labeled "Sismos - manuscrito R3" in the course instructions redirects to a manuscript associated with the Public Municipal Works project.

Consequently, the updated seismic manuscript could not be accessed through the provided link, and a formal comparison with the original article could not be completed.

The project analysis, implementation and verification were conducted using the available original research article, the updated data warehouse and the latest available upstream source code.


## Relational algebra and SQL

The following queries were executed against the PostgreSQL data warehouse.

Notation:

- F = fact_impacto_sismos_imputed
- S = dim_sismos
- T = dim_tiempo
- E = dim_economia
- σ = Selection
- π = Projection
- ⋈ = Join
- γ = Grouping and aggregation
- τ = Ordering

The expressions use extended relational algebra to represent SQL aggregation and ordering.

### Query 1. Filtered seismic events

Question:

How many seismic events meet the selected date, magnitude, depth and state conditions, and what is their maximum magnitude?

Relational algebra:

γ COUNT(id_sismo), MAX(magnitud)
(
  π F.id_sismo, magnitud
  (
    σ fecha between 2020-01-01 and 2020-12-31
    AND magnitud between 5 and 7
    AND profundidad between 0 and 100
    AND nombre_estado = 'Oaxaca'
    (
      (F ⋈ F.id_sismo = S.id_sismo S)
      ⋈ F.id_tiempo = T.id_tiempo T
    )
  )
)

Main operator: aggregation.

Operator tree:

```mermaid
flowchart TD
    A["Aggregation: COUNT and MAX"]
    B["Projection: event ID and magnitude"]
    C["Selection: date, magnitude, depth and state"]
    D["Join on id_tiempo"]
    E["Join on id_sismo"]
    F["Fact table"]
    S["dim_sismos"]
    T["dim_tiempo"]

    A --> B
    B --> C
    C --> D
    D --> E
    D --> T
    E --> F
    E --> S
```

SQL:

```sql
SELECT
    COUNT(*) AS total_sismos,
    MAX(s.magnitud) AS magnitud_maxima
FROM fact_impacto_sismos_imputed f
JOIN dim_sismos s
    ON f.id_sismo = s.id_sismo
JOIN dim_tiempo t
    ON f.id_tiempo = t.id_tiempo
WHERE t.fecha BETWEEN '2020-01-01' AND '2020-12-31'
  AND s.magnitud BETWEEN 5 AND 7
  AND s.profundidad BETWEEN 0 AND 100
  AND s.nombre_estado = 'Oaxaca';
```

Result:

| Total seismic events | Maximum magnitude |
| ---: | ---: |
| 11 | 6.0 |

![Query 1 result](docs/img/parcial-2/01_sismos_filtrados.png)

### Query 2. Seismic events by state

Question:

Which states contain the highest number of seismic event records in the fact table?

Relational algebra:

τ total_sismos DESC
(
  γ nombre_estado; COUNT(id_sismo) → total_sismos
  (
    π F.id_sismo, nombre_estado
    (
      σ nombre_estado IS NOT NULL
      AND TRIM(nombre_estado) != ''
      (F ⋈ F.id_sismo = S.id_sismo S)
    )
  )
)

Main operator: ordering.

Operator tree:

```mermaid
flowchart TD
    A["Order by total events DESC"]
    B["Group by state and COUNT"]
    C["Projection: event ID and state"]
    D["Selection: valid state names"]
    E["Join on id_sismo"]
    F["Fact table"]
    S["dim_sismos"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    E --> S
```

SQL:

```sql
SELECT
    s.nombre_estado AS estado,
    COUNT(*) AS total_sismos
FROM fact_impacto_sismos_imputed f
JOIN dim_sismos s
    ON f.id_sismo = s.id_sismo
WHERE s.nombre_estado IS NOT NULL
  AND TRIM(s.nombre_estado) <> ''
GROUP BY s.nombre_estado
ORDER BY total_sismos DESC;
```

Main results:

| State | Records |
| --- | ---: |
| Oaxaca | 112905 |
| Guerrero | 50596 |
| Jalisco | 11101 |
| Colima | 9244 |
| Baja California Sur | 4642 |

The query returned 16 states.

![Query 2 result](docs/img/parcial-2/02_sismos_por_estado.png)

### Query 3. Economic impact indicators by state

Question:

Which entities have the highest accumulated economic impact indicator in the data warehouse?

Relational algebra:

τ impacto_economico_total DESC
(
  γ nombre_entidad;
  COUNT(id_sismo) → total_registros,
  SUM(impacto_economico) → impacto_economico_total
  (
    π F.id_sismo, nombre_entidad, impacto_economico
    (F ⋈ F.id_economia = E.id_economia E)
  )
)

Main operator: ordering.

Operator tree:

```mermaid
flowchart TD
    A["Order by economic impact DESC"]
    B["Group by entity: COUNT and SUM"]
    C["Projection: event ID, entity and impact"]
    D["Join on id_economia"]
    F["Fact table"]
    E["dim_economia"]

    A --> B
    B --> C
    C --> D
    D --> F
    D --> E
```

SQL:

```sql
SELECT
    e.nombre_entidad AS entidad,
    COUNT(*) AS total_registros,
    ROUND(
        SUM(f.impacto_economico)::numeric,
        2
    ) AS impacto_economico_total
FROM fact_impacto_sismos_imputed f
JOIN dim_economia e
    ON f.id_economia = e.id_economia
GROUP BY e.nombre_entidad
ORDER BY impacto_economico_total DESC NULLS LAST;
```

Main results:

| Entity | Accumulated indicator |
| --- | ---: |
| Oaxaca | 150503611697.10 |
| Jalisco | 120498284174.78 |
| Guerrero | 42775203646.45 |

The query returned 16 entities.

These values represent aggregated indicators from the dataset. They should not be interpreted as independently verified monetary losses.

Rounding is applied in SQL for presentation.

![Query 3 result](docs/img/parcial-2/03_impacto_economico.png)

### Relational algebra verification

The three queries collectively demonstrate selection, projection, joins, aggregation and ordering.

Their SQL equivalents were executed successfully in PostgreSQL.

The projections retain the seismic event identifier to preserve the distinction between events in the current dataset.

Execution in RelaX remains pending. The expressions and operator trees are analytical representations, not screenshots of executed RelaX queries.

## Normalization analysis

The data warehouse follows a dimensional design intended for analytical queries.

### First Normal Form

The tables store atomic attribute values without repeating groups.

### Second Normal Form

The dimension tables use single-attribute primary keys. Therefore, partial dependencies on composite primary keys are not present in these declared keys.

### Third Normal Form

Some dimension tables retain attributes that can be derived from other attributes.

| Dimension | Dependency analysis |
| --- | --- |
| dim_sismos | The primary key determines seismic attributes. A dependency between state identifiers and state names may exist. |
| dim_tiempo | The date determines year, month, day and quarter. These attributes are retained for analytical purposes. |
| dim_zonas | The geographic entity may determine its name. Population totals may also be derived from demographic components. |
| dim_economia | The geographic entity may determine its name. Economic indicators depend on the represented entity and dataset. |

The date dependency in dim_tiempo introduces a transitive dependency relative to its primary key.

Other potential dependencies require verification against the complete dataset and domain rules.

### Fact table

The fact table contains foreign keys referencing the four dimensions.

No primary key is declared in the original schema.

The following query was executed to evaluate id_sismo as a possible candidate key:

```sql
SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT id_sismo) AS ids_distintos,
    COUNT(*) - COUNT(id_sismo) AS ids_nulos
FROM fact_impacto_sismos_imputed;
```

Result:

| Total records | Distinct IDs | Null IDs |
| ---: | ---: | ---: |
| 196576 | 196576 | 0 |

The results show that id_sismo is unique and non-null in the current dataset.

It could be considered a candidate key if the intended fact table grain guarantees one record per seismic event.

No primary key modification was applied.

### Denormalization rationale

Dimensional models intentionally retain descriptive and derived attributes to simplify analytical queries.

For example, storing year, month and quarter in the time dimension facilitates grouping and filtering without repeatedly calculating those values.

The design prioritizes analytical usability while maintaining relationships between the fact table and dimensions.

Full 3NF or BCNF compliance is not claimed for every table.

## Proposed improvements

| Proposal | Objective | Verification | Status |
| --- | --- | --- | --- |
| Advanced seismic filters | Improve event selection using multiple criteria | Compare filtered results with SQL | Implemented |
| Improved geographic visualization | Facilitate regional analysis | Compare map results for selected regions | Future work |
| Additional dynamic charts | Improve statistical exploration | Compare charts with database aggregations | Future work |
| Export filtered results | Facilitate further analysis | Compare exported records with query results | Future work |


### Relational algebra verification using RelaX

The three relational algebra queries were tested using RelaX and PostgreSQL.

A deterministic sample of 20 seismic events was extracted from the updated data warehouse, together with their corresponding dimension records.

| Relation | Records |
|---|---:|
| dim_sismos | 20 |
| fact_impacto_sismos_imputed | 20 |
| dim_tiempo | 20 |
| dim_economia | 5 |

The sample was obtained by ordering the fact table by `id_sismo` and selecting the first 20 records.

The sample contains historical events from 1900 to 1911. Therefore, the original 2020 date restriction was omitted from the first query for this verification.

The original full-data-warehouse queries and their results are preserved separately.

#### Query 1: Filtered seismic events

Relational algebra expression executed in RelaX:

```text
π id_sismo, magnitud, profundidad, nombre_estado, fecha
(σ magnitud >= 5 and magnitud <= 7 and profundidad >= 0
and profundidad <= 100 and nombre_estado = 'Oaxaca'
((fact_impacto_sismos_imputed ⨝ dim_sismos) ⨝ dim_tiempo))
```

Aggregation:

```text
γ count(id_sismo) → total_sismos,
max(magnitud) → magnitud_maxima
(σ magnitud >= 5 and magnitud <= 7 and profundidad >= 0
and profundidad <= 100 and nombre_estado = 'Oaxaca'
((fact_impacto_sismos_imputed ⨝ dim_sismos) ⨝ dim_tiempo))
```

Both RelaX and PostgreSQL returned the following aggregation result:

| Total seismic events | Maximum magnitude |
|---:|---:|
| 2 | 6.9 |

The operator tree demonstrates natural joins, selection and projection.

| Evidence | Screenshot |
|---|---|
| Relational algebra expression | ![Query 1](docs/img/parcial-2/relax-q1-consulta.png) |
| Operator tree | ![Query 1 tree](docs/img/parcial-2/relax-q1-arbol.png) |
| Filtered records | ![Query 1 result](docs/img/parcial-2/relax-q1-resultado.png) |
| Aggregation result | ![Query 1 aggregation](docs/img/parcial-2/relax-q1-agregacion.png) |

#### Query 2: Seismic events by state

Relational algebra expression executed in RelaX:

```text
γ nombre_estado; count(id_sismo) → total_sismos
(fact_impacto_sismos_imputed ⨝ dim_sismos)
```

Results obtained in both environments:

| State | Total events |
|---|---:|
| Guerrero | 9 |
| Baja California Sur | 6 |
| Jalisco | 2 |
| Oaxaca | 2 |
| Sinaloa | 1 |
| **Total** | **20** |

![Query 2 result](docs/img/parcial-2/relax-q2-resultado.png)

#### Query 3: Economic impact by entity

Relational algebra expression executed in RelaX:

```text
γ nombre_entidad; count(id_sismo) → total_registros,
sum(impacto_economico) → impacto_economico_total
(fact_impacto_sismos_imputed ⨝ dim_economia)
```

Results compared with PostgreSQL:

| Entity | Records | Total economic impact indicator |
|---|---:|---:|
| Jalisco | 2 | 21709446.748 |
| Guerrero | 9 | 7608839.292 |
| Baja California Sur | 6 | 5081782.704 |
| Oaxaca | 2 | 2666022.084 |
| Sinaloa | 1 | 2229810.662 |

![Query 3 result](docs/img/parcial-2/relax-q3-resultado.png)

The economic values represent the indicator stored in the data warehouse and should not be interpreted as confirmed monetary losses.

#### PostgreSQL comparison

The same sample was selected in PostgreSQL using:

```sql
WITH muestra AS (
    SELECT *
    FROM fact_impacto_sismos_imputed
    ORDER BY id_sismo
    LIMIT 20
)
```

The three equivalent SQL queries were executed against this sample.

![PostgreSQL sample verification](docs/img/parcial-2/sql-muestra-resultados.png)

#### Verification conclusion

The three sample-based queries produced consistent results in RelaX and PostgreSQL.

Differences in row ordering do not affect the comparison. Minor floating-point differences in the economic aggregation are attributable to numerical precision.

The verification demonstrates the use of selection, projection, natural joins, grouping and aggregate functions, including COUNT, MAX and SUM.

This comparison validates the adapted queries on the selected sample, rather than the entire data warehouse.

## Partial 3

### Implemented improvement: Advanced seismic filters

The original statistics module provided limited filtering options.

The improvement introduces additional criteria that allow users to perform more specific analyses.

Implemented filters:

- Initial and final date.
- Minimum and maximum magnitude.
- Minimum and maximum depth.
- State.

The backend validates the selected ranges and uses parameterized PostgreSQL queries.

The original statistical visualizations are preserved.

### Implementation

- [Modified PHP module](https://github.com/danniwla/Seismic-Data-Visualization-System/blob/a9e61c5/src/std.php)
- [Implementation commit](https://github.com/danniwla/Seismic-Data-Visualization-System/commit/5df6f92)
- [Merged Pull Request](https://github.com/danniwla/Seismic-Data-Visualization-System/pull/1)

### Before the improvement

Original statistics module:

![Original statistics](docs/img/parcial-3/01_estadisticas_originales.png)

Original map and filters:

![Original map](docs/img/parcial-3/02_mapa_filtros_originales.png)

Original economic charts:

![Original economic charts](docs/img/parcial-3/03_graficas_economicas_originales.png)

Original population distribution:

![Original population distribution](docs/img/parcial-3/04_distribucion_poblacional_original.png)

### After the improvement

Advanced filtering interface:

![Advanced filters](docs/img/parcial-3/01_filtros_avanzados.png)

Filtered results:

![Filtered results](docs/img/parcial-3/02_resultados_filtrados.png)

### Verification procedure

1. Start the Docker services.
2. Open http://localhost/vista.html.
3. Access the seismic statistics module.
4. Select Oaxaca.
5. Set the date range from 2020-01-01 to 2020-12-31.
6. Set the magnitude range from 5 to 7.
7. Set the depth range from 0 to 100.
8. Apply the filters.
9. Compare the results with Query 1.

### Verification results

| Test | Expected result | Observed result |
| --- | --- | --- |
| Combined filters | 11 seismic events | 11 seismic events |
| Maximum magnitude | 6.0 | 6.0 |
| State change | Updated results | Successful |
| Invalid magnitude range | Validation rejection | Successful |
| Reset filters | Restore general view | Successful |
| PHP syntax validation | No syntax errors | Successful |

PHP syntax verification:

```bash
docker compose exec web php -l /var/www/html/std.php
```

The combined filter results match the SQL query executed directly in PostgreSQL.

### Scope and limitations

One of the four proposed improvements was implemented and verified.

The remaining three proposals are documented as future work.

The improvement does not modify the original data warehouse schema.

The static GitHub Pages demonstration does not execute PHP or connect directly to PostgreSQL.

### Final revision

- [Submitted source code](https://github.com/danniwla/Seismic-Data-Visualization-System/tree/a9e61c5)
- [Database scripts](https://github.com/danniwla/Seismic-Data-Visualization-System/tree/a9e61c5/sql)
- [Technical documentation](https://github.com/danniwla/Seismic-Data-Visualization-System/blob/a9e61c5/README.md)

## Video demonstration

[Watch the final video demonstration on YouTube](https://youtu.be/7E50fZiQXHg)

## Contributions

| Team member | Contribution |
| --- | --- |
| Campos Ramirez Daniela | Docker configuration, database verification, SQL queries, advanced filter implementation, testing and documentation |
| Medina Angeles Carlos Antonio | Team collaboration; individual contribution evidence pending |
| Rivera Martinez Carlos | Team collaboration; individual contribution evidence pending |

## Credits and AI disclosure

The original system and research are credited to their respective authors and contributors.

The original repository contains the project source code, datasets and licensing information.

ChatGPT was used as a supporting tool for technical explanations, SQL analysis, debugging, code assistance and documentation.

The implemented improvement was tested against the PostgreSQL data warehouse.

[Back to the portfolio](../README.md)
