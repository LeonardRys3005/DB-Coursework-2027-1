# Assigned project · Sismos and fuentes alternas

In Partial 1 we were assigned the earthquake warehouse: the *Seismic Data Visualization System for Mexico* and its article. From Partial 2 on we extended it in **fuentes alternas**, a repository we built from the three warehouses of the semester (earthquakes, water consumption in Mexico City and municipal public works). For each one we kept the article's original model and added a new fact loaded from an official source: USGS ComCat, SACMEX and SHCP.

| | Link |
| --- | --- |
| Repository | [Actronix09/fuentes-alternas](https://github.com/Actronix09/fuentes-alternas) |
| GitHub Pages | <https://actronix09.github.io/fuentes-alternas/> |
| Partial 1 fork | [Samuel-Hdzx07/Proyecto-Asig-Sismos](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos) |
| Spanish evidence gallery | [`evidencias/entrega-final/asignado/`](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/evidencias/entrega-final/asignado/README.md) |

## Run and verify

- **Tested environment.** Docker with Compose. Each warehouse runs its own PostgreSQL, ETL and Flask web service: earthquakes on ports 8091 (validation dashboard) and 8094 (the article's original interface), water on 8092, and public works on 8093. Python 3 is needed for the verification script.
- **Setup.**

  ```bash
  git clone https://github.com/Actronix09/fuentes-alternas.git && cd fuentes-alternas
  ./iniciar.sh                    # starts the three warehouses in Docker and runs each ETL (--recargar repeats it)
  python3 -m venv .venv && .venv/bin/pip install -r requirements-local.txt
  .venv/bin/python verificar.py   # 42 checks against the running warehouses
  ```

  Windows users can run `iniciar-docker.ps1`. The earthquake and water warehouses include a `.env.example` with placeholders.
- **Submitted revision.** [`55ba6ae`](https://github.com/Actronix09/fuentes-alternas/tree/55ba6ae) on `main`. The upstream revisions are listed in [`PROCEDENCIA_ORIGINALES.md`](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/PROCEDENCIA_ORIGINALES.md): [Seismic-Data-Visualization-System @ `8569667`](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/tree/8569667cf4f46fab640dba3f82a7b324ca7efaf7), `data_warehouse_cdmx @ 9d69cf8`, `Data_Warehouse_static @ bc23780` and `PublicMunicipalWorks_DWH @ 7ecb6ea`.
- **Public demo.** [GitHub Pages](https://actronix09.github.io/fuentes-alternas/) hosts a static export of the three dashboards. The live queries, the APIs and the SPARQL graph need the local stack started with `./iniciar.sh`.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** [Original repository](https://github.com/gabrielhuav/Seismic-Data-Visualization-System) at commit [`8569667`](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/tree/8569667cf4f46fab640dba3f82a7b324ca7efaf7) (8 May 2026), and our [fork](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos). The [setup log](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/blob/3618348/levantamiento.md) explains how we got it running.
- **Original reading.** Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. *AZCATL. Revista de Divulgación en Ciencias, Ingeniería e Innovación, 4*(6), 28–33. <https://doi.org/10.24275/AZC2026E1004>
  - *Problem.* The National Seismological Service (SSN) catalogue holds more than 300,000 earthquakes since 1900, but it is published as CSV and is hard for the public to explore.
  - *Data.* The SSN catalogue, the 2020 Census and the INEGI Economic Censuses.
  - *Model.* A PostgreSQL star schema with four dimensions (earthquakes, time, zones and economy) and an impact fact, shown on maps by a PHP page.
  - *Result.* A browser view of each earthquake with the population and economy it potentially affected.

  Our notes are in [`InvestigaciónDeArticulos.md`](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/practica2/Investigaci%C3%B3nDeArticulos.md), with the [article summaries](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/blob/3618348/articulos/resumenes.pdf) in the fork.
- **Reconstructed model.** The [schema analysis](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/blob/3618348/analisis-del-esquema.pdf), the [EER–relational comparison](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/blob/3618348/comparacion-eer-relacional.pdf) and the [correspondence with the published schema](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/blob/3618348/correspondencia-con-el-esquema.pdf) are in the fork. The Partial 1 presentation is [here](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/exposicion/Exposicion-primer-parcial.pdf) (slides 10–13).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [EER model of the earthquake warehouse](docs/img/parcial-1/05-eer-sismos.png) | Our EER model in Chen notation ([`eer.png`](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/blob/3618348/eer.png) in the fork): an earthquake (`SISMO`) is located in a state (`ENTIDAD_FEDERATIVA`), the `IMPACTA` relationship holds the affected population and risk, and both censuses are weak entities identified by state and year |
| [From the EER model to the tables](docs/img/parcial-1/06-correspondencia-eer-tablas.png) | The warehouse has no separate relational diagram. This table, from the [correspondence with the published schema](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/blob/3618348/correspondencia-con-el-esquema.pdf), shows which of the five star-schema tables holds each EER element and what is lost on the way, such as the census year or a shared state key |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors, journal and DOI. The authors' e-mail addresses and ORCID iDs are blurred |
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | The repository opened in Zen at commit `8569667`, the one we downloaded |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Samuel's clone started with `docker compose up -d` on 18 October: database and web page running |
| [Source, data or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | The five warehouse tables with their row counts (319,592 earthquakes and 196,576 impact facts) and the strongest earthquakes: the same SSN data the article describes |

## Partial 2

- **Updated article.** We read the three updated manuscripts. They are not yet published, so we cite them as unpublished manuscripts with their repository and commit.
  - **Earthquakes.** Villa Vargas, J. M., & Hurtado Avilés, G. (2026). *A browser-based seismic data observatory for detecting and comparing earthquake sequences across North American catalogues* [Unpublished manuscript, revision R3]. ESCOM-IPN. [Seismic_Data_Geosciences @ `1bfc0e6`](https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/1bfc0e6/paper/manuscript/out/Seismic_CG_manuscript_R3.pdf), which is also the code and data revision it points to.

    The data warehouse in PostgreSQL and PHP becomes an observatory that runs in the browser with sql.js. INEGI is gone. The article now compares families of earthquakes (aftershock sequences) between the SSN and USGS ComCat for Mexico, Alaska and Canada, and a KD-tree index cuts the median runtime from 524 s to 5.9 s.
  - **Water.** Hurtado Avilés, G., Velázquez Arrieta, E. U., Pulido Morales, O. F., García López, E., Hernández Martínez, C. A., & Zagal Flores, R. E. (2026). *Territorial information retrieval from heterogeneous open data: Extending a water data warehouse from Mexico City to its metropolitan area* [Unpublished manuscript, v3]. [Data_Warehouse_IJCOPI @ `535b3e3`](https://github.com/gabrielhuav/Data_Warehouse_IJCOPI/blob/535b3e3/paper/ijcopi/dw_agua_IJCOPI_v3_grafo.docx). Its code is the release [`v1.5-icokg2026`](https://github.com/gabrielhuav/Data_Warehouse_static/releases/tag/v1.5-icokg2026).

    The warehouse grows to the metropolitan area: 63 municipalities, 45 tables and 2.79 million rows. It adds an RDF graph with 91,230 triples, anomaly evaluation and per-capita consumption. The original consumption and climate facts do not change.
  - **Public works.** Hurtado Avilés, G., González Casiano, U., Maldonado Mejía, M. T., & Zagal Flores, R. E. (2026). *From synthetic seeds to federal records: An extended dimensional data warehouse for municipal public works with a measured lakehouse layer* [Unpublished manuscript, extended version]. [PublicMunicipalWorks_IJCOPI @ `3f8789d`](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI/blob/3f8789d/paper/ijcopi/Paper37_IJCOPI_v1_extendida.docx). The conference code remains at `v1.7.3-icokg2026`.

    The warehouse moves from synthetic data to nine official files from SHCP, INEGI and CONEVAL for the 32 states, with a lakehouse layer. It adds three tables without touching the 34 original ones and corrects three figures from the conference version.

  Two manuscripts reached the same official sources we had integrated in fuentes alternas: the water one cites the same 555,752 SACMEX reports, and the public works one uses the same SHCP 2025 file. Neither uses our code or results, and their models, tables and analyses are different.
- **Local clones.** Each member cloned `fuentes-alternas` on his own computer (see the evidence below).
- **Relational algebra and SQL.** Samuel wrote [three queries](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/sismos-usgs/practicas-6-8/consultas-individuales.md) over the earthquake warehouse extended with the USGS cross-match. Each one has its question, algebraic expression, RelaX tree, [runnable SQL](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/sismos-usgs/practicas-6-8/consultas-individuales.sql) and [full results](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/sismos-usgs/practicas-6-8/evidencia/resultados-individuales.txt).
  - **I1.** Depth difference by decade and magnitude range. Grouping (γ) over a selection (σ). 27 rows.
  - **I2.** Magnitude difference by USGS network and magnitude type. Grouping (γ) with projection (π). 11 rows.
  - **I3.** USGS earthquakes of magnitude 6 or more with their cross-match status. Left outer join (⟕) with selection and projection. 464 rows.

  The three [existing system queries](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/sismos-usgs/practicas-6-8/consultas-sistema.md) are documented the same way.
- **Relational model or normalization.** The [normalization analysis](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/sismos-usgs/practicas-6-8/normalizacion.md) covers the warehouse dimensions. They meet 1NF and 2NF, but not all meet 3NF: `dim_tiempo` keeps `fecha → anio, mes, dia, trimestre`, and `dim_sismos` keeps `estado → nombre_estado`. The denormalization is deliberate: the star schema stores calendar labels and hierarchies in the dimension so analysis needs fewer joins.
- **Proposed improvements.** In Partial 2 the team proposed twelve improvements to the earthquake system ([document](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/blob/3618348/propuestas/propuestas-de-mejora.pdf); P01–P03 published as issues [#1](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/issues/1), [#2](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/issues/2) and [#3](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/issues/3), P04 as [#6](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/issues/6)). In fuentes alternas we implemented these three:

| Improvement | Limitation | Proposed change | How it is verified |
| --- | --- | --- | --- |
| **Earthquakes: USGS cross-match** | The article's warehouse is never checked against another catalogue, and it stores the SSN local date next to the UTC time, so 74,927 earthquakes (23.7 %) appear one day early | Cross-match each earthquake with USGS ComCat in a new fact, `fact_cruce_usgs`, in two variants (the warehouse date and the date corrected to UTC), without touching the original tables | The original tables are kept, the cross-match has no duplicates, Tehuantepec M8.2 appears with the corrected date, and confirmation rises with the correction |
| **Water: SACMEX reports** | The article prioritizes inspections with an anomaly score but had no real reports to evaluate it | Load the 555,752 SACMEX citizen reports as a new fact, `fact_reporte_agua`, sharing the time and neighbourhood dimensions, plus an RDF graph queryable with SPARQL | The 70,886 consumption records and 181 climate days are kept, and all 555,752 reports are loaded |
| **Public works: SHCP records** | The original warehouse was only tested with synthetic data | Load Temascaltepec's works from the SHCP 2025 final report, linked to the original dimensions, with their administrative files | Folios and amounts match the official CSV without duplicates, and an empty search returns no sample data |

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| Updated articles: [earthquakes R3](docs/img/parcial-2/01-articulo-actualizado-sismos.png), [water v3](docs/img/parcial-2/01-articulo-actualizado-agua.png) and [public works extended](docs/img/parcial-2/01-articulo-actualizado-obras.png) | Title, authors, repository and commit of each manuscript. E-mail addresses are blurred |
| [Repository cloned by Actronix09](docs/img/parcial-2/clon-Actronix09.png) | Damas Garnica Adrian's computer: a clean `git clone` from GitHub at `55ba6ae` with the three warehouses |
| [Repository cloned by Samuel-Hdzx07](docs/img/parcial-2/clon-Samuel-Hdzx07.png) | Hernandez Barrios Samuel Rodrigo's computer (Windows): the repository opened in VS Code at `55ba6ae` with the three warehouses |
| Relational algebra queries and results: [I1](docs/img/parcial-2/consulta-01.png), [I2](docs/img/parcial-2/consulta-02.png) and [I3](docs/img/parcial-2/consulta-03.png) | Each expression run in RelaX on real sample rows, with its tree and result |
| [Normalization analysis](docs/img/parcial-2/modelo-o-normalizacion.png) | The functional dependencies of each dimension of the earthquake warehouse |
| [System diagram](docs/img/parcial-2/diagrama-sistema.png) | The four Mermaid diagrams already in the fuentes alternas READMEs, unchanged, drawn in the same style as our own architecture diagram ([sources](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/README.md)). All three warehouses follow one pattern: the official source goes through a Python ETL into `staging`, then into a new fact joined to the article's original warehouse, read by the API dashboard and the original interface. Below it, the flow of earthquakes (SSN ↔ USGS ComCat), water (SACMEX reports) and public works (SHCP records) |
| [Constraints of the earthquake warehouse](docs/img/parcial-2/restricciones-sismos.png) | Queried from `pg_constraint` on 14 December 2026 with the three warehouses started from a clean clone of `55ba6ae`. The original tables (`public`) and the cross-match tables (`dw`) with their primary keys, foreign keys, `UNIQUE` and `CHECK`. The original fact `fact_impacto_sismos_imputed` has its four foreign keys but no primary key; the new `fact_cruce_usgs` has one, references the article's `dim_sismos` and `dim_tiempo`, and its `CHECK` rules require a confirmed earthquake to carry its USGS event |
| [Constraints of water and public works](docs/img/parcial-2/restricciones-agua-obras.png) | In water, the new reports fact never repeats a SACMEX folio (`UNIQUE (recurso, folio)`) and shares time and neighbourhood with the original warehouse. In public works, the origin `CHECK` rules require the folio and source URL for works imported from SHCP, and the administrative files reference `warehouse.fact_srft` |

## Partial 3

- **Implementation.** The three improvements are on `main` of fuentes alternas. They run with `./iniciar.sh`, which executes each warehouse's ETL, and they are verified with `verificar.py`.
- **Verification.** We compared each warehouse before and after with the same data and filters. Before-and-after screenshots were taken in Zen on 13 December 2026, with the stack started from a clean clone. The [42 checks of `verificar.py`](docs/img/parcial-3/verificacion.png) all pass ([output](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/evidencias/entrega-final/asignado/parcial3/08-verificacion.txt)).
- **Final models.** The original models were not changed. Each improvement adds a fact that references the original dimensions. The new tables are in [`sismos-usgs/db/01_esquema.sql`](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/sismos-usgs/db/01_esquema.sql), [`agua-reportes-sacmex/app/sql/20_hechos.sql`](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/agua-reportes-sacmex/app/sql/20_hechos.sql) and [`obra-publica-srft/db/04_srft.sql`](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/obra-publica-srft/db/04_srft.sql).
- **Demo.** [Submitted revision](https://github.com/Actronix09/fuentes-alternas/tree/55ba6ae). [YouTube demo, from 13:00 to 17:20](https://youtu.be/esat5GoIlaw?t=780): we start the three warehouses with `./iniciar.sh` and go through their dashboards. The same video introduces the repository at [1:30](https://youtu.be/esat5GoIlaw?t=90). Samuel's analytical queries from Practices 9–12 are in [`sismos-usgs/practicas-9-12/`](https://github.com/Actronix09/fuentes-alternas/tree/55ba6ae/sismos-usgs/practicas-9-12).
- **Completed extras.** None.

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| Earthquakes: USGS cross-match and corrected dates | [`be9f43e`](https://github.com/Actronix09/fuentes-alternas/commit/be9f43e) · `sismos-usgs/app/etl.py`, `db/01_esquema.sql`, `db/03_vistas.sql` | [Dates before and after](docs/img/parcial-3/mejora-01-sismos-fechas.png) · [Cross-match](docs/img/parcial-3/mejora-01-sismos-cruce.png) | With M ≥ 4.5 and all solutions, ComCat confirms 64.2 % of the earthquakes with the warehouse date and 83.5 % with the corrected one. The `verificar.py` check, which queries the diagnostics API with M ≥ 4.5, gives 61.3 % and 81.7 % |
| Water: SACMEX reports | [`69d898d`](https://github.com/Actronix09/fuentes-alternas/commit/69d898d) and [`8e740b1`](https://github.com/Actronix09/fuentes-alternas/commit/8e740b1) · `agua-reportes-sacmex/app/etl.py`, `app/sql/20_hechos.sql`, `app/grafo.py` | [Before](docs/img/parcial-3/mejora-02-agua-antes.png) · [After](docs/img/parcial-3/mejora-02-agua-despues.png) | Before: only consumption and climate. After: the same records plus 555,752 reports, and the article's score evaluated against them (AUC 0.526) |
| Public works: SHCP records | [`69d898d`](https://github.com/Actronix09/fuentes-alternas/commit/69d898d) · `obra-publica-srft/app/etl.py`, `db/04_srft.sql`, `db/05_expedientes.sql` | [Before](docs/img/parcial-3/mejora-03-obras-antes.png) · [After](docs/img/parcial-3/mejora-03-obras-despues.png) · [Files](docs/img/parcial-3/mejora-03-obras-expedientes.png) | Before: sample data. After: 59 real works, MXN 58,834,555 approved and 58,803,711 paid, with their administrative files |

[Automated checks](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/verificar.py): 42 of 42 pass.

**Tables of the system.** Each warehouse with its tables per schema, columns and rows counted with `count(*)`, taken on 14 December 2026 from a clean clone of `55ba6ae` after the full ETL:

| Screenshot | What it verifies |
| --- | --- |
| [Earthquakes](docs/img/parcial-3/tablas-sismos.png) | 16 tables. `public` still holds the article's five tables with 319,592 earthquakes and 196,576 impact facts, next to the new `fact_cruce_usgs` (97,431 rows). `dw` holds the cross-match with the 340,547 earthquakes from both sources, and `staging` and `etl` hold the downloads and the log |
| [Water](docs/img/parcial-3/tablas-agua.png) | 20 tables. The original 70,886 consumption records and 181 climate days, plus the 555,752 SACMEX reports in `dw` and in the original warehouse |
| [Public works](docs/img/parcial-3/tablas-obras.png) | 39 tables (the yearly audit partitions are counted inside their table). The 59 SHCP works in the original tables and in `warehouse.fact_srft`; tables that only the municipality's own operation fills, such as reports or staff, stay empty |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Damas Garnica Adrian ([@Actronix09](https://github.com/Actronix09)) | Earthquake cross-match with USGS and the date finding, repository setup, clean-clone test of the earthquake practices, his schema change in Practice 3 | [Commits](https://github.com/Actronix09/fuentes-alternas/commits?author=Actronix09) |
| Hernandez Barrios Samuel Rodrigo ([@Samuel-Hdzx07](https://github.com/Samuel-Hdzx07)) | Partial 1 fork and setup, water and public works ETL with administrative files and the RDF graph, Practices 6–12 on the earthquake warehouse (queries, RelaX, normalization, integrity) | [Fork](https://github.com/Samuel-Hdzx07/Proyecto-Asig-Sismos/commits/main) |

The original systems and articles belong to their authors, who are cited above. Data: SSN (UNAM) earthquake catalogue, USGS ComCat, SACMEX citizen reports from the Mexico City open data portal, SHCP budget transparency data and INEGI censuses. Upstream revisions are in [`PROCEDENCIA_ORIGINALES.md`](https://github.com/Actronix09/fuentes-alternas/blob/55ba6ae/PROCEDENCIA_ORIGINALES.md).

**Use of generative AI.** We used Claude (Anthropic), through Claude Code, as a writing and programming assistant. It drafted scripts, tests and documents, ran them and checked their output. We reviewed every change before committing it, and the design decisions are ours.
