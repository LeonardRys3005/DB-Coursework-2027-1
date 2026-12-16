# Assigned project · CDMX Water-Consumption Data Warehouse

Static dashboard and PostgreSQL data warehouse for water consumption in Mexico City, from the repository [`gabrielhuav/Data_Warehouse_static`](https://github.com/gabrielhuav/Data_Warehouse_static). Our team worked on it through the fork [`romerosj26/Data_Warehouse_static`](https://github.com/romerosj26/Data_Warehouse_static).

## Run and verify

- **Tested environment.** PostgreSQL 16 in Docker Desktop (Windows, PowerShell), run with Docker Compose from the `warehouse/` folder. Container `data_warehouse_cdmx`, host port `5433` mapped to `5432`, database `data_warehouse`. Prerequisites: Docker Desktop and Git. The dashboard is static and needs no backend.
- **Setup.** From the root of the fork. The scripts in `warehouse/ddl/` and `warehouse/etl/`, including both improvements (`4_mejora_alertas_atipicas.sql` and `5_mejora_tipo_consumo.sql`), run automatically, in alphabetical order, when the database volume is created. Sample configuration: [`warehouse/compose.yml`](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/warehouse/compose.yml), which uses the test-only user `postgres` with password `postgres`.
 
  ```powershell
  cd warehouse
  docker compose down -v
  docker compose up -d --build
  ```
 
  Verification scripts (before and after each improvement, queries from the article and dependency checks):
 
  ```powershell
  Get-Content verificacion\mejora1_despues.sql -Raw | docker exec -i data_warehouse_cdmx sh -c "psql -U postgres -d data_warehouse 2>&1"
  Get-Content verificacion\mejora2_despues.sql -Raw | docker exec -i data_warehouse_cdmx sh -c "psql -U postgres -d data_warehouse 2>&1"
  Get-Content verificacion\consultas_articulo.sql -Raw | docker exec -i data_warehouse_cdmx sh -c "psql -U postgres -d data_warehouse 2>&1"
  Get-Content verificacion\dependencias_dimensiones.sql -Raw | docker exec -i data_warehouse_cdmx sh -c "psql -U postgres -d data_warehouse 2>&1"
  ```
 
  The `*_antes.sql` scripts must be run on a database built from the original revision, before the improvement scripts; their saved results are in [`warehouse/verificacion/resultados/`](https://github.com/romerosj26/Data_Warehouse_static/tree/a562b6098da5d362913fa135b54b528eab96066c/warehouse/verificacion/resultados).
- **Submitted revision.** [Fork at the submitted commit](https://github.com/romerosj26/Data_Warehouse_static/tree/a562b6098da5d362913fa135b54b528eab96066c) (`a562b60`). It builds on upstream commit [`bc23780`](https://github.com/gabrielhuav/Data_Warehouse_static/commit/bc23780), which is six commits after the upstream tag `v1.5-icokg2026`.
- **Public demo.** [GitHub Pages](https://romerosj26.github.io/Data_Warehouse_static/) serves the static dashboard, which now includes two panels for the improvements: the atypical-consumption alerts with their review and the consumption by usage type. A static page cannot query the database, so the panels read two JSON files exported from the warehouse with `warehouse/verificacion/exportar_mejoras.sql`. Live queries against the database need the PostgreSQL container: reproduce them with the commands above.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** The [original repository](https://github.com/gabrielhuav/Data_Warehouse_static) and the [upstream commit we started from](https://github.com/gabrielhuav/Data_Warehouse_static/commit/bc23780). Our [fork](https://github.com/romerosj26/Data_Warehouse_static) was created from it before any change.
- **Original reading.** [Original article](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/paper/dw_agua_icokg2026_FINAL.pdf), a manuscript hosted in the repository. It has no DOI of its own, so we cite it as a manuscript, identifying the repository revision:
 
  > Velázquez Arrieta, E. U., Pulido Morales, O. F., García López, E., Hernández Martínez, C. A., & Hurtado Avilés, G. (2026). *Territorial information retrieval from heterogeneous open data through the construction of a data warehouse for water management in Mexico City* [Manuscript]. Escuela Superior de Cómputo, Instituto Politécnico Nacional. https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/paper/dw_agua_icokg2026_FINAL.pdf
 
  - **Problem.** Water-consumption records of Mexico City come from heterogeneous open sources and are hard to query by territory, so spotting unusual consumption by colonia is slow and manual.
  - **Data.** Bimonthly consumption records per colonia from SACMEX (71,102 records, 70,886 after the cleaning criteria), the development index, daily weather observations and colonia coordinates.
  - **Model.** A star-schema data warehouse in PostgreSQL: a consumption fact table and a weather fact table, with time, location and development-index dimensions, plus an adjacency table between nearby colonias. A static dashboard consumes the results.
  - **Result.** The article reports 1,553 locations, 181 days and 4 development-index levels for 70,886 consumption facts, a ranking of boroughs by consumption, and an atypical-consumption score per colonia, `A_g = |x_g − μ| / (σ + ε)`, computed against the other colonias of the same borough.
- **Reconstructed model.** [EER domain model and its correspondence with the implemented schema](docs/modelos-finales.md).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | First page of the manuscript: full title, the five authors, their affiliation (ESCOM-IPN) and the abstract. The article has no DOI, so its publication source is the file `paper/dw_agua_icokg2026_FINAL.pdf` in the repository. |
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Upstream repository `gabrielhuav/Data_Warehouse_static` at commit `bc23780`, the revision our fork starts from, six commits after the tag `v1.5-icokg2026`. |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | The downloaded project folder on the computer, with the repository files (dashboard, `warehouse/` and `paper/`) before any change. |
| [Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | The warehouse schema in the repository (`warehouse/ddl/0_schema.sql`), which defines the fact and dimension tables that hold the data described in the article. |

## Partial 2

- **Updated article.** [Updated manuscript](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/paper/dw_agua_icokg2026_CAMBIOS.pdf), a version of the same manuscript in which the changed passages are marked in dark blue; cited as in Partial 1 with this file name. The corresponding code and data are the [submitted revision](https://github.com/romerosj26/Data_Warehouse_static/tree/a562b6098da5d362913fa135b54b528eab96066c). Compared with the first reading, the changes concern the data scope and cleaning criteria with a table of discarded records (216 of 71,102), the method description, the evaluation of anomalies, the performance evaluation and the discussion. The problem and the data sources remain the same. We checked the reported figures against our database, and they match (see the [analytical queries](#partial-3)).
- **Local clones.** One screenshot per team member, named with their GitHub username (see the evidence table).
- **Relational algebra and SQL.** [Three queries](docs/consultas-algebra.md), each with its question, algebraic expression, operator tree, runnable SQL, results from our database and a comparison with the article.
- **Relational model or normalization.** [Normalization analysis of the warehouse](docs/normalizacion-almacen.md): normal form of each dimension and the dependencies each one retains. We verified the dependencies against the data and found that colonia names repeat across boroughs (54 names), so `colonia` does not determine the borough.
- **Proposed improvements.** Six issues in our team repository, three per member: [Jonathan #1](https://github.com/romerosj26/Proyecto-BDD/issues/9), [Jonathan #2](https://github.com/romerosj26/Proyecto-BDD/issues/10), [Jonathan #3](https://github.com/romerosj26/Proyecto-BDD/issues/11), [Emmanuel #1](https://github.com/romerosj26/Proyecto-BDD/issues/2), [Emmanuel #2](https://github.com/romerosj26/Proyecto-BDD/issues/3) and [Emmanuel #3](https://github.com/romerosj26/Proyecto-BDD/issues/4). Each issue describes the limitation, the proposed change and how to verify it.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | First page of the updated manuscript `dw_agua_icokg2026_CAMBIOS.pdf`, which identifies the version we compared against the first reading; the changed passages are marked in dark blue. |
| [Repository cloned by romerosj26](docs/img/parcial-2/clon-romerosj26.png) | The repository cloned on the computer of the team member with GitHub username `romerosj26`, with the folder and the git remote identified by that username. |
| [Repository cloned by EMMAUELMG15](docs/img/parcial-2/clon-EMMAUELMG15.png) | The repository cloned on the computer of the team member with GitHub username `EMMAUELMG15`, with the folder and the git remote identified by that username. |
| [Relational algebra queries and results](docs/img/parcial-2/consulta-01.png) | The three relational-algebra queries run in the PostgreSQL container on the loaded warehouse: borough ranking, consumption per bimester and average consumption by development index, with their results. |
| [Operator tree of query 1](docs/img/parcial-2/arbol-q1.png) | Operator tree of the borough ranking by total consumption: join of the fact table with the location dimension, grouping, aggregation and ordering. |
| [Operator tree of query 2](docs/img/parcial-2/arbol-q2.png) | Operator tree of the total consumption per bimester: join with the time dimension, grouping by bimester and aggregation. |
| [Operator tree of query 3](docs/img/parcial-2/arbol-q3.png) | Operator tree of the average consumption by development index: join with the index dimension, grouping and aggregation. |
| [Normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | Output of the dependency checks D1 to D5 on the loaded warehouse: 54 colonia names repeated across boroughs, so `colonia` does not determine the borough, and no violations in the other checks. |

## Partial 3

- **Implementation.** We implemented two of the six proposals: Jonathan's #1, *Registration and review of atypical zones*, and Emmanuel's #2, *Consumption stratified by usage type*. The other four need external data (census population, official boundaries, leak reports, water-supply schedules) and remain proposals. Deviations from the issues: the source file only distinguishes domestic, non-domestic and mixed consumption, so no finer categories exist; consumption by type is stored in a derived table instead of adding a foreign key to the fact table; and alerts are computed per colonia and bimester, while the article's script aggregates all bimesters.
- **Verification.** Each improvement has a script that runs before and after the change on the same data, with saved results, in [`warehouse/verificacion/`](https://github.com/romerosj26/Data_Warehouse_static/tree/a562b6098da5d362913fa135b54b528eab96066c/warehouse/verificacion). Before the change, the new tables do not exist and only per-borough totals are available. After it, 34 alerts per bimester are generated with the threshold 3, reviews can be recorded and an invalid result is rejected; and 212,658 rows (three per consumption fact) break consumption down by type, with totals matching the original up to rounding. Both improvements are also shown in the public dashboard (commit `a562b60`), where the alerts and the breakdown by type can be filtered by bimester.
- **Final models.** The EER and the relational model, both as vector SVG, which opens in any vector editor, and exported as PDF and PNG: [EER SVG](docs/modelos/eer-final.svg), [relational SVG](docs/modelos/modelo-relacional-final.svg), [EER PDF](docs/modelos/eer-final.pdf), [relational PDF](docs/modelos/modelo-relacional-final.pdf), [EER PNG](docs/modelos/eer-final.png) and [relational PNG](docs/modelos/modelo-relacional-final.png). [How they map to the implemented schema](docs/modelos-finales.md), which lives in the [warehouse folder of the submitted revision](https://github.com/romerosj26/Data_Warehouse_static/tree/a562b6098da5d362913fa135b54b528eab96066c/warehouse).
- **Demo.** [Submitted revision](https://github.com/romerosj26/Data_Warehouse_static/tree/a562b6098da5d362913fa135b54b528eab96066c), [complete project demo on YouTube](https://youtu.be/eBteSox7LZI) and [analytical queries](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/warehouse/verificacion/consultas_articulo.sql) that reproduce the article's figures, with [their results](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/warehouse/verificacion/resultados/consultas_articulo.txt): the borough ranking, bimester totals, the average by development index and the counts of the article.

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| [Registration and review of atypical zones](https://github.com/romerosj26/Proyecto-BDD/issues/9) | [Commit `4acac73`](https://github.com/romerosj26/Data_Warehouse_static/commit/4acac73) and [dashboard panel `a562b60`](https://github.com/romerosj26/Data_Warehouse_static/commit/a562b6098da5d362913fa135b54b528eab96066c) | [In the database](docs/img/parcial-3/mejora-01.png) and [in the dashboard](docs/img/parcial-3/mejora-alertas.png) | [Before](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/warehouse/verificacion/resultados/mejora1_antes.txt) and [after](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/warehouse/verificacion/resultados/mejora1_despues.txt) |
| [Consumption stratified by usage type](https://github.com/romerosj26/Proyecto-BDD/issues/3) | [Commit `5e16573`](https://github.com/romerosj26/Data_Warehouse_static/commit/5e16573) and [dashboard panel `a562b60`](https://github.com/romerosj26/Data_Warehouse_static/commit/a562b6098da5d362913fa135b54b528eab96066c) | [In the database](docs/img/parcial-3/mejora-02.png) and [in the dashboard](docs/img/parcial-3/mejora-tipo.png) | [Before](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/warehouse/verificacion/resultados/mejora2_antes.txt) and [after](https://github.com/romerosj26/Data_Warehouse_static/blob/a562b6098da5d362913fa135b54b528eab96066c/warehouse/verificacion/resultados/mejora2_despues.txt) |
 
For each improvement, the first screenshot shows the result in the database and the second shows it in the public dashboard. Improvement 1 shows the alerts generated and the review flow; improvement 2 shows the consumption of each borough split by type, with the share of each.

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Romero Sayún Jonathan | Fork and revision setup; reading and comparison of the article versions; Final models; Jonathan's three proposals; implementation and verification of both improvements; analytical queries; GitHub Pages; Partials 1, 2 and 3 | [Commits](https://github.com/romerosj26/Data_Warehouse_static/commits/main/?author=romerosj26) |
| Morales González Emmanuel | Three proposals for Partial 2, one of them implemented in Partial 3; Fork and revision setup; relational algebra, normalization; screenshot of the repository | [Issues](https://github.com/romerosj26/Proyecto-BDD/issues?q=author%3AEMMAUELMG15) [Normalization](https://github.com/romerosj26/Proyecto-BDD/blob/main/almacen-y-formas-normales.md) [Algebra](https://github.com/romerosj26/Proyecto-BDD/blob/main/algebra.md) |
 
**Credits.** The article and the dashboard are by the original team: Eduardo Uriel Velázquez Arrieta, Omar Fernando Pulido Morales, Emilio García López, Clara Aide Hernández Martínez and Gabriel Hurtado Avilés (ESCOM-IPN), in the repository [`Uriel1024/Data_Warehouse_static`](https://github.com/Uriel1024/Data_Warehouse_static), forked as [`gabrielhuav/Data_Warehouse_static`](https://github.com/gabrielhuav/Data_Warehouse_static), under the MIT license. The `warehouse/` folder was imported unmodified from [`omarpulidom/data_warehouse_cdmx`](https://github.com/omarpulidom/data_warehouse_cdmx/commit/d102fb4) by Omar Fernando Pulido Morales; our changes are the two improvement scripts and the verification scripts. Data: water consumption from SACMEX, weather from Open-Meteo (CC BY 4.0) and map data from OpenStreetMap contributors (ODbL).
 
**Generative AI.** We used Claude (Anthropic) to help review the SQL scripts of the improvements, the verification scripts, the relational algebra and the diagrams. We ran every script on the warehouse and checked the results against the data and the article.