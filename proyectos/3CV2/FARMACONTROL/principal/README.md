# Assigned project · Water consumption in Mexico City (Data Warehouse IJCOPI)

## Run and verify

- **Tested environment.** Docker container `data_warehouse_cdmx` built from [`warehouse/Dockerfile`](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/blob/6659d7f0b1b11db877a5aada318994e96549da29/warehouse/Dockerfile) (`postgres:16`), database `data_warehouse`; Python `http.server` for the static interface; pgAdmin for queries ([`levantamiento.md`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/proyecto-asignado/levantamiento.md)). Port 5433 in the upstream compose file; the team ran it on 5434 with a local, uncommitted change. Extension build needs Python 3.10 ([fork README](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/blob/6659d7f0b1b11db877a5aada318994e96549da29/README.md)).
- **Setup.** From [`levantamiento.md`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/proyecto-asignado/levantamiento.md), run from `warehouse/`:

```bash
docker compose up -d --build
docker logs data_warehouse_cdmx
python -m http.server 8000   # from the repository root; open http://localhost:8000
```

  For a disposable test database only, removing its volume with `docker compose down -v` forces reinitialization; this deletes stored data. Do not run it on a database you need to preserve. Extended-warehouse commands: [fork README](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/blob/6659d7f0b1b11db877a5aada318994e96549da29/README.md#rebuilding-it). Credentials stay in environment variables, never in the repository.
- **Submitted revision.** [Fork `ValeAR1/Data_Warehouse_IJCOPI` at `6659d7f`](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/tree/6659d7f0b1b11db877a5aada318994e96549da29); upstream [`gabrielhuav/Data_Warehouse_IJCOPI`](https://github.com/gabrielhuav/Data_Warehouse_IJCOPI). The Partial 1 download and the practice queries used [`gabrielhuav/Data_Warehouse_static`](https://github.com/gabrielhuav/Data_Warehouse_static) at commit `b9366f0` ([`levantamiento.md`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/proyecto-asignado/levantamiento.md)).
- **Public demo.** Upstream pages: [map](https://gabrielhuav.github.io/Data_Warehouse_IJCOPI/ijcopi/mapa-zm.html), [queries](https://gabrielhuav.github.io/Data_Warehouse_IJCOPI/ijcopi/consultas.html) and [atypical consumption](https://gabrielhuav.github.io/Data_Warehouse_IJCOPI/ijcopi/atipicos.html). They are static and do not query PostgreSQL live; the queries need the container.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Prior reading notes.** [Team reading summary](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/articulos/EJERCICIO3_RESUMEN.pdf). **TODO:** direct original article link if available.

- **Download.** Original repository [`gabrielhuav/Data_Warehouse_static`](https://github.com/gabrielhuav/Data_Warehouse_static), [commit `b9366f0`](https://github.com/gabrielhuav/Data_Warehouse_static/tree/b9366f0014b5bfc401b927f318daaab6f4bc2163), and the team's [fork `ValeAR1/Data_Warehouse_static`](https://github.com/ValeAR1/Data_Warehouse_static) ([`levantamiento.md`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/proyecto-asignado/levantamiento.md)). Later work uses [`ValeAR1/Data_Warehouse_IJCOPI`](https://github.com/ValeAR1/Data_Warehouse_IJCOPI).
- **Original reading.** Source cited by the v3 manuscript: Velázquez Arrieta, E. U., Pulido Morales, O. F., García López, E., Hernández Martínez, C. A., & Hurtado Avilés, G. (in press). *Territorial information retrieval from heterogeneous open data through the construction of a data warehouse for water management in Mexico City*. In *Proceedings of the 5th International Conference on Ontologies and Knowledge Graphs (ICOKG 2026)*. Springer. (in press). The team's [reading summary](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/articulos/EJERCICIO3_RESUMEN.pdf) (third article) reports: SACMEX consumption CSV files are cleaned with an ETL process and loaded into PostgreSQL; a star schema has two fact tables (consumption, climate) and three dimensions (time, location, development level); an RDF knowledge graph is derived from it. Stated limits: only three bimesters of one year, nearness approximated by a centroid with a 1.5 km radius, and anomalies evaluated only with simulated leaks.
- **Reconstructed model.** EER of the water consumption warehouse and its relation to the schema: [schema analysis](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/Proyecto_Asignado/analisis-del-esquema.pdf) and [EER–relational comparison](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/Proyecto_Asignado/comparacion-eer-relacional.pdf).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [<img src="docs/img/parcial-1/articulo-original.png" alt="Original article" width="360">](docs/img/parcial-1/articulo-original.png)<br>Original article | Title, authors, and DOI if available, or the publication source |
| [<img src="docs/img/parcial-1/repositorio-antiguo.png" alt="Original repository and revision" width="360">](docs/img/parcial-1/repositorio-antiguo.png)<br>Original repository and revision | Project location and the commit or tag downloaded |
| [<img src="docs/img/parcial-1/repositorio-descargado.png" alt="Downloaded folder" width="360">](docs/img/parcial-1/repositorio-descargado.png)<br>Downloaded folder | Project files on the computer |
| [<img src="docs/img/parcial-1/consulta-bdconectada.png" alt="Source, data, or schema" width="360">](docs/img/parcial-1/consulta-bdconectada.png)<br>Source, data, or schema | Where the repository or article shows or describes the data and database |

## Partial 2

**TODO:** verify that the three required RelaX/SQL queries cover selection, projection and a join on the updated warehouse. Query 4 is documented below as an additional selection example; the supplied results have not been independently rerun for this formatting correction.

- **Updated article.** [Updated manuscript v3 with graph](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/blob/6659d7f0b1b11db877a5aada318994e96549da29/paper/ijcopi/dw_agua_IJCOPI_v3_grafo.docx): *Territorial Information Retrieval from Heterogeneous Open Data: Extending a Water Data Warehouse from Mexico City to its Metropolitan Area*, by Hurtado Avilés, Velázquez Arrieta, Pulido Morales, García López, Hernández Martínez and Zagal Flores (ESCOM, IPN), prepared for the IJCOPI special issue; the manuscript shows no DOI, and its received and accepted fields are empty. APA 7 citation: Hurtado Avilés, G., Velázquez Arrieta, E. U., Pulido Morales, O. F., García López, E., Hernández Martínez, C. A., & Zagal Flores, R. E. (2026). *Territorial information retrieval from heterogeneous open data: Extending a water data warehouse from Mexico City to its metropolitan area* [Manuscript in preparation]. International Journal of Combinatorial Optimization Problems and Informatics. Code and data revision: [`6659d7f`](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/tree/6659d7f0b1b11db877a5aada318994e96549da29).
- **What changed since the original article.** The original warehouse holds the billed water consumption of Mexico City (70,886 records). The extension adds the 63 municipalities of the 2020 metropolitan delimitation (2.79 million rows, 45 tables), a knowledge graph of 91,230 triples, a map, a three-list view of atypical consumption, and an account of what a consumption value is, a comparison with the 2020 Census and a sensitivity analysis ([fork README](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/blob/6659d7f0b1b11db877a5aada318994e96549da29/README.md), manuscript introduction). Billed volumes cover January to June 2019.
- **Local clones.** [Valeria's setup log and screenshots](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/proyecto-asignado/levantamiento.md) (`ValeAR1`). Screenshots: [Valeria](docs/img/parcial-2/valeria-clon.png), [teammate](docs/img/parcial-2/angelica-clon.jpeg).
- **Relational algebra and SQL.** Four queries on the water warehouse; queries 2, 3 and 4 together cover projection, join and selection ([queries](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/practica%206_8/consultas/agua), [trees and notes](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/practica%206_8/almacen-y-formas-normales.md)). Results come from the [result files](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/practica%206_8/evidencias) `agua-01-sql.csv` to `agua-03-sql.csv`.

| # | Question | Relational algebra | Main operator | SQL | Result |
| --- | --- | --- | --- | --- | --- |
| 1 | How many consumption measurements exist? | `γ count(id_fact) → registros (fact_consumo_agua)` | γ (aggregation) | `SELECT COUNT(*) AS registros FROM fact_consumo_agua;` | 70,886 |
| 2 | What development levels exist? | `π id_indice_des, indice_des (dim_indice_des)` | π (projection) | `SELECT * FROM dim_indice_des;` | 4 rows: ALTO, BAJO, MEDIO, POPULAR |
| 3 | How do water and climate vary by bimester? | `AB ⋈ CB`, with `AB = γ anio,bimestre; sum(consumo_total)→total_agua (A)` and `CB = γ anio,bimestre; avg, sum (extender(C))`, where `A` and `C` join each fact table with `dim_tiempo` | ⋈ (join) over two γ branches | [`03.sql`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/practica%206_8/consultas/agua/03.sql) | 3 rows (2019, bimesters 1–3); e.g. 2019-1: 37,663,466.692 total water, 15.5 mean temperature |
| 4 | Which ALTO neighborhoods had a billed consumption above 30,000 m³ in bimester 2 of 2019? | `π alcaldia, colonia, consumo_total (σ anio = 2019 ∧ bimestre = 2 ∧ indice_des = 'ALTO' ∧ consumo_total > 30000 (((fact_consumo_agua ⨝ dim_tiempo) ⨝ dim_ubicacion) ⨝ dim_indice_des))` | σ (selection) over three joins | SQL file pending | 15 rows |

  Operator trees: [`almacen-y-formas-normales.md`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/practica%206_8/almacen-y-formas-normales.md). Query 4 was added to cover selection: it uses σ, π and joins, and its RelaX and SQL results match.
- **Relational model or normalization.** [`almacen-y-formas-normales.md`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/practica%206_8/almacen-y-formas-normales.md): `dim_tiempo` is in 2FN (`mes → bimestre` is kept on purpose for filtering and grouping); `dim_ubicacion` is in BCNF under the ETL's territorial identity (the natural pair alcaldía and colonia has no UNIQUE in the DDL); `dim_indice_des` is in BCNF; `dim_ubicacion_adyacencia` is in BCNF for the directed pair, and its distance is materialized and must be regenerated if centroids move. Source for the warehouse: [`Data_Warehouse_static` at `b9366f0`](https://github.com/gabrielhuav/Data_Warehouse_static/tree/b9366f0014b5bfc401b927f318daaab6f4bc2163/warehouse). The schema was also loaded with a [repeatable script](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/practica4/proyecto-asignado/carga-agua.md) (181 time rows, 1,553 locations, 70,886 consumption facts; 216 of 71,102 source rows rejected for empty colonia and alcaldía).
- **Proposed improvements.** Proposals are summarized below. Issues for the implemented improvements: [#2](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/2), [#3](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/3), [#4](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/4).

| # | Limitation | Proposed change | Data model | Basis | Difficulty | Authors |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | The exploratory module ranks atypical consumption (atypicality score vs. other neighborhoods of the same borough) but keeps no record of what happened after each detection. Its evaluation relies on synthetic anomalies because labeled real data does not exist. | **Anomaly review and validation.** The analyst reviews each detected anomaly (neighborhood and period, observed consumption, atypicality level, detection method) and records it as confirmed, discarded or pending, with notes. Validated cases can later be used to evaluate other algorithms. | New fact table `fact_anomalia` (`id_anomalia`, `id_ubicacion`, `id_tiempo`, `puntaje_atipicidad`, `sentido`, `metodo_deteccion`, `estado`, `fecha_deteccion`, `observaciones`) linked to `dim_ubicacion` and `dim_tiempo`. Optional dimension `dim_estado_anomalia` (`id_estado`, `estado`: PENDIENTE, CONFIRMADA, DESCARTADA). | The article's explicit limitation (synthetic perturbations) and its future work of re-evaluating the module with real labeled data. | **High.** Changes to the model and the interface, a review process, and real or sufficiently reliable cases to validate. | David García |
| 2 | The system answers queries by neighborhood and bimonthly period, but does not show the evolution of one neighborhood over time. | **Consumption history per neighborhood.** The user selects a neighborhood and sees its consumption in chronological order to compare periods and spot increases or decreases. | No new entities: the time dimension and the consumption fact table already allow grouping by neighborhood and date. Only a query filtered by neighborhood and ordered chronologically is needed. | Current behavior: queries combine time and location and aggregate by neighborhood and bimester, but there is no individual history view. | **Low.** Mainly a user-interface change. | Valeria Altamirano |
| 3 | Consumption cannot be crossed with actual service availability. | **Water shortage incidence layer.** An optional layer on the interactive map; on selecting a neighborhood, the user sees its consumption plus the frequency of cuts or the level of shortage. | Add to the location dimension: `nivel_desabasto` (Bajo, Medio, Alto, Crítico) and `dias_servicio_semana`. | Crosses consumption with real service availability to diagnose water scarcity in Mexico City. | **High.** Requires finding and consolidating an additional data source. | Angela Roldán |
| 4 | The system organizes time only by bimester, which makes the effect of dry and rainy periods hard to see. | **Classification of consumption by season and climatic period.** | Computed from the reading date. | Team presentation ([`Expo base de datos.pdf`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Expo%20base%20de%20datos.pdf)). | — | Angela Roldán |

Status: proposal 2 was implemented as improvement 1 and proposal 4 as improvement 2. Proposals 1 and 3 were not implemented. Improvement 3 (comparison between boroughs) is documented in [issue #4](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/4).

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [<img src="docs/img/parcial-2/manuscrito-actualizado.png" alt="Updated article" width="360">](docs/img/parcial-2/manuscrito-actualizado.png)<br>Updated article | Identity and version of the manuscript used |
| [<img src="docs/img/parcial-2/angelica-clon.jpeg" alt="Repository cloned by AngelaItzelRoldan" width="360">](docs/img/parcial-2/angelica-clon.jpeg)<br>Repository cloned by AngelaItzelRoldan | Repository cloned on this team member's own computer |
| [<img src="docs/img/parcial-2/valeria-clon.png" alt="Repository cloned by ValeAR1" width="360">](docs/img/parcial-2/valeria-clon.png)<br>Repository cloned by ValeAR1 | Repository cloned on Valeria's computer |
| [<img src="docs/img/parcial-2/clon-DaichiMercer.png" alt="Repository cloned by DaichiMercer" width="360">](docs/img/parcial-2/clon-DaichiMercer.png)<br>Repository cloned by DaichiMercer | Repository cloned on David's computer |
| [<img src="docs/img/parcial-2/consulta-01.png" alt="Relational algebra query and result" width="360">](docs/img/parcial-2/consulta-01.png)<br>Relational algebra query and result | Executed expression and its result |
| [<img src="docs/img/parcial-2/modelo-normalizacion.png" alt="Relational model or normalization" width="360">](docs/img/parcial-2/modelo-normalizacion.png)<br>Relational model or normalization | Project schema or analysis of the normal forms |

Queries: [1](docs/img/parcial-2/consulta-01.png), [2](docs/img/parcial-2/consulta-02.png), [3](docs/img/parcial-2/consulta-03.png).

## Partial 3

- **Implementation.** Three improvements to the query interface of the fork [`ValeAR1/Data_Warehouse_IJCOPI`](https://github.com/ValeAR1/Data_Warehouse_IJCOPI), merged in [pull request #1](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/pull/1) (`mejoras-finales`), merge commit [`6659d7f`](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/commit/6659d7f0b1b11db877a5aada318994e96549da29). Files changed: `panel.html`, `mapa.html`, `ijcopi/mapa-zm.html`, `ijcopi/mapa-zm.js`, `ijcopi/atipicos.html`, `ijcopi/atipicos.js`, `ijcopi/atipicos.css`, `ijcopi/zm.css`, `assets/i18n.js`. Issues: [#2](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/2), [#3](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/3), [#4](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/4). No schema changes were needed.
- **Verification.** Screenshots of the interface before and after each change are below. Reproducible SQL for the checks is in [`docs/verificacion-mejoras.sql`](docs/verificacion-mejoras.sql). The warehouse loads with the steps in *Run and verify*.
- **Final models.** Unchanged: no new entities, tables or columns.
- **Demo.** [Submitted revision](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/tree/6659d7f0b1b11db877a5aada318994e96549da29); Demo video: [Watch on YouTube](https://youtu.be/Csw7lIiGwYI). **TODO:** assigned-project start time and team’s published demo URL (if available).

#### Improvement 1 · Consumption history per neighborhood
The user selects a neighborhood and sees its consumption in chronological order, as a chart and a table.

| Before | After |
| --- | --- |
| ![Before improvement 1](docs/img/parcial-3/imagen-prueba1-antes2.png) | ![After improvement 1](docs/img/parcial-3/imagen-prueba1-despues.png) |

#### Improvement 2 · Filters by season and climatic period
Two filters computed from the reading month: season (spring, summer, autumn, winter) and climatic period (dry, rainy, transition). Test: spring + dry period updates the table with the matching records. Seasons in `mapa.html` use the date: spring from 20 March to 20 June, summer from 21 June to 22 September, autumn from 23 September to 20 December, winter otherwise. Climatic periods use the month: dry from November to April, rainy from June to September, transition in May and October. `ijcopi/mapa-zm.js` applies the same climatic periods but assigns seasons by whole months (winter December to February, spring March to May, summer June to August, autumn September to November).

| Before | After |
| --- | --- |
| ![Before improvement 2](docs/img/parcial-3/imagen-prueba2yprueba3-antes.png) | ![After improvement 2](docs/img/parcial-3/imagen-prueba2-despues.png) |

#### Improvement 3 · Consumption comparison between boroughs
Comparison table that groups the filtered records by borough, adds up their consumption, sorts from highest to lowest and assigns a ranking position. Test: winter, all climatic periods, top 5 are Cuauhtémoc, Miguel Hidalgo, Benito Juárez, Gustavo A. Madero and Álvaro Obregón (the SQL check on the warehouse gives the same order; the data only has the February reading, 28 February 2019, which is winter under both season rules).

| Before | After |
| --- | --- |
| ![Before improvement 3](docs/img/parcial-3/imagen-prueba2yprueba3-antes.png) | ![After improvement 3](docs/img/parcial-3/imagen-prueba3-despues.png) |

### Evidence for Partial 3

| Improvement | Implementation | Result | Verification |
| --- | --- | --- | --- |
| [History · issue #2](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/2) | [PR #1](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/pull/1) | [Screenshot](docs/img/parcial-3/imagen-prueba1-despues.png) | [Before and after](#improvement-1--consumption-history-per-neighborhood) |
| [Season filters · issue #3](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/3) | [PR #1](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/pull/1) | [Screenshot](docs/img/parcial-3/imagen-prueba2-despues.png) | [Before and after](#improvement-2--filters-by-season-and-climatic-period) |
| [Borough comparison · issue #4](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/issues/4) | [PR #1](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/pull/1) | [Screenshot](docs/img/parcial-3/imagen-prueba3-despues.png) | [Before and after](#improvement-3--consumption-comparison-between-boroughs) |

Applicable practice work: [Practices 6–8](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a/practica%206_8) · [Practices 9–11](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11). **TODO:** identify which later deliverables apply to the assigned warehouse, plus Practice 12 and extras if completed.

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Valeria Altamirano | Assigned-project setup log ([`levantamiento.md`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/bde0e88e2b44e0a74b0c86c1dafe807b124f31c3/proyecto-asignado/levantamiento.md)); queries 17–19 | [Commits](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/commits/main) |
| David García | Queries 14–16 | [Commits](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/commits/main) |
| Angela Roldán | Queries 20–22 | [Commits](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/commits/main) |

Credit the original team, data sources, reused code, and their licenses. Disclose any use of generative AI tools in the README.

Generative AI disclosure: Claude (Anthropic) and ChatGPT (OpenAI) were used to draft and organize this documentation; the team must verify the technical content and evidence.

## Not included yet

- The team should verify the actual query 4 RelaX/SQL results and add its screenshots.
- Confirm video timestamps, proposal authors/implementation responsibilities, and applicable Practice 12/extra work.

Sources and credits: the warehouse in `warehouse/` is by Omar Fernando Pulido Morales (imported from [`omarpulidom/data_warehouse_cdmx`](https://github.com/omarpulidom/data_warehouse_cdmx), MIT); the static demonstration descends from [`Uriel1024/Data_Warehouse_static`](https://github.com/Uriel1024/Data_Warehouse_static). Data keep their publishers' licences ([fork README](https://github.com/ValeAR1/Data_Warehouse_IJCOPI/blob/6659d7f0b1b11db877a5aada318994e96549da29/README.md)).
