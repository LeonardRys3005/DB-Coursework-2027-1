# Assigned project · Municipal Public Works Data Warehouse

## Run and verify

- **Tested environment.** PostgreSQL 16 (`postgres:16` Docker container, port `5432`/`5433`), SQL analytical scripts, and the dimensional star-schema warehouse (`PublicMunicipalWorks_DWH` / `PublicMunicipalWorks_IJCOPI`).
- **Setup.**
```bash
  git clone https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI.git
  cd Fork-PublicMunicipalWorks_IJCOPI

  docker compose -f docker/compose.yml up -d db
  docker compose -f docker/compose.yml --profile tools run --rm seed
  docker compose -f docker/compose.yml up -d db api

  docker compose -f lakehouse/compose.yml up -d
  python -m venv lakehouse/.venv
  lakehouse\.venv\Scripts\python -m pip install -r lakehouse/requirements.txt

lakehouse/.venv/Scripts/python lakehouse/etl/ejecutar.py
```
- **Submitted revision.** Link the [fork at the submitted commit or tag](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI/) · Upstream repository: [`gabrielhuav/PublicMunicipalWorks_IJCOPI`](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI) (Partial 1 baseline from [`gabrielhuav/PublicMunicipalWorks_DWH`](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH) at commit `59a0f9d96f6def17b3f9cb109bc37314a48c2cb6`).
- **Public demo.** Link [GitHub Pages](https://gabrielhuav.github.io/PublicMunicipalWorks_IJCOPI/). Analytical queries, referential integrity checks, and schema improvements requiring live DBMS execution are reproduced locally via Docker/PostgreSQL 16 using [`scripts-carga-asignado.sql`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica4/proyecto-asignado/scripts-carga-asignado.sql), [`consultas-almacen.sql`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica9-12/consultas/consultas-almacen.sql), and the migration scripts in `Fork-PublicMunicipalWorks_IJCOPI`.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Link the [original repository](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH) and the [commit downloaded (`59a0f9d`)](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH/tree/59a0f9d96f6def17b3f9cb109bc37314a48c2cb6). Link your [fork (`Fork-PublicMunicipalWorks_DWH`)](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_DWH) and [local setup log (`levantamiento.md`)](https://github.com/Kazuto834/BD-Practica-2/blob/main/proyecto-asignado/levantamiento.md).
- **Original reading.** Link the [original article summary (`resumenes.pdf`)](https://github.com/Kazuto834/BD-Practica-2/blob/main/articulos/resumenes.pdf).
  - **APA 7 Citation:** González Casiano, U., Maldonado Mejía, M. T., & Hurtado Avilés, G. (in press). A dimensional data warehouse for geospatial monitoring of municipal public works, with an evolution path toward a lakehouse architecture. In *Advances in Computer Science Applications and Research*. Springer.
  - **Domain & Data Summary:** Addresses the fragmentation of budgetary, physical-progress, and geospatial records in municipal public works management. Integrates administrative contracts, contractors, geographic coordinates, and periodic inspections into a star-schema dimensional warehouse to enable spatial and financial oversight.
- **Reconstructed model.** Link the [reconstructed EER domain model (`eer.png`)](https://github.com/Kazuto834/BD-Practica-2/blob/main/proyecto-asignado/eer.png) and its [correspondence with the published schema (`correspondencia-con-esquema.pdf`)](https://github.com/Kazuto834/BD-Practica-2/blob/main/proyecto-asignado/correspondencia-con-esquema.pdf).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| ![Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors, and Springer publication source |
| ![Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Upstream repository location |
| ![Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Project files cloned on the team's local machine |
| ![Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Star-schema DDL and data definitions matching the article |

## Partial 2

- **Updated article.** Link the [updated manuscript (`Paper37_IJCOPI_v1_extendida.docx`)](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI/blob/main/paper/ijcopi/Paper37_IJCOPI_v1_extendida.docx) and the [associated code fork (`Fork-PublicMunicipalWorks_IJCOPI`)](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI).
  - **APA 7 Citation:** González Casiano, U., Maldonado Mejía, M. T., & Hurtado Avilés, G. (2026). *A dimensional data warehouse for geospatial monitoring of municipal public works, with an evolution path toward a lakehouse architecture* [Extended manuscript, `Paper37_IJCOPI_v1_extendida`]. International Journal of Combinatorial Optimization Problems and Informatics (IJCOPI).
  - **Comparison with Partial 1:** Expands the experimental evaluation, geospatial aggregation queries, and architectural transition toward a lakehouse governance layer compared to the initial Springer book chapter.
- **Local clones.** Each team member cloned the repository on their own computer and provided a screenshot identified with their GitHub username below.
- **Relational algebra and SQL.** Link the [three queries from the documentation (`algebra.md`)](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica6-8/algebra.md) and [analytical window queries (`consultas-almacen.sql`)](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica9-12/consultas/consultas-almacen.sql). Each query includes the domain question, relational algebra expression (covering selection, projection, and joins), operator tree, main operator, runnable PostgreSQL SQL, and verified output.
- **Relational model or normalization.** Link the [dimensional normalization analysis (`almacen-y-formas-normales.md`)](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica6-8/almacen-y-formas-normales.md) and [referential integrity audit (`integridad-almacen.md`)](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica5/integridad-almacen.md). Dimension tables intentionally remain in 2FN—preserving transitive dependencies (such as geographic hierarchy attributes)—to eliminate multi-way joins and accelerate OLAP roll-up aggregations.
- **Proposed improvements.** Link the [complete proposals document (`propuestas-de-mejora.pdf`)](https://github.com/Kazuto834/BD-Practica-2/blob/main/propuestas/propuestas-de-mejora.pdf) and the tracked GitHub Issues:
  - **Garcia Castillo Mario:** Financial movement audit log ([Issue #1](https://github.com/Kazuto834/BD-Practica-2/issues/1)), Interactive citizen map ([Issue #2](https://github.com/Kazuto834/BD-Practica-2/issues/2)), Project quality control ([Issue #3](https://github.com/Kazuto834/BD-Practica-2/issues/3)).
  - **González Martínez Danaet Montserrath:** Cost-variation alert system & payment freeze ([Issue #7](https://github.com/Kazuto834/BD-Practica-2/issues/8)), Contractor technical rating & feedback module ([Issue #8](https://github.com/Kazuto834/BD-Practica-2/issues/9)), On-site geofencing validation for supervision evidence ([Issue #9](https://github.com/Kazuto834/BD-Practica-2/issues/10)).
  - **Islas Ramirez Diego:** Role-based access control & session expiration ([Issue #4](https://github.com/Kazuto834/BD-Practica-2/issues/4)), Orphaned object-storage evidence reconciliation ([Issue #5](https://github.com/Kazuto834/BD-Practica-2/issues/5)), [Issue #6](https://github.com/Kazuto834/BD-Practica-2/issues/6).

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| ![Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | Identity and version of the extended IJCOPI manuscript used |
| ![Repository cloned by Kazuto834](docs/img/parcial-2/clon-Kazuto834.png) | Repository cloned on Mario Garcia Castillo's computer |
| ![Repository cloned by [DANAET_GITHUB_USER]](docs/img/parcial-2/clon-[DANAET_GITHUB_USER].png) | Repository cloned on Danaet Montserrath González Martínez's computer |
| ![Repository cloned by DiegoIslasRamirez](docs/img/parcial-2/clon-DiegoIslasRamirez.png) | Repository cloned on Diego Islas Ramirez's computer |
| ![Relational algebra query 1](docs/img/parcial-2/consulta-01.png) | Executed algebraic expression 1, and SQL result |
| ![Relational algebra query 2](docs/img/parcial-2/consulta-02.png) | Executed algebraic expression 2, and SQL result |
| ![Relational algebra query 3](docs/img/parcial-2/consulta-03.png) | Executed algebraic expression 3, and SQL result |
| ![Relational model or normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | Warehouse star schema and normal form analysis of dimension tables |

## Partial 3

- **Implementation.** Built directly upon the Partial 2 proposals on [`Fork-PublicMunicipalWorks_IJCOPI`](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI). Each improvement is linked to its originating issue, implementing commit, and verification test in the table below.
- **Verification.** Comparable synthetic warehouse datasets ([`carga-asignado.md`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica4/proyecto-asignado/carga-asignado.md)) were executed before and after applying the DDL/trigger migrations to verify that audit logs, cost-overrun alerts, and role-based permissions operate accurately without breaking existing analytical roll-ups.
- **Final models.** Link the [exported](docs/img/parcial-3/modelo-final-asignado.png) version of the extended star schema. The new audit, alert, and RBAC tables map directly to the migration scripts in `Fork-PublicMunicipalWorks_IJCOPI`.
- **Demo.** Link the [submitted revision](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI/), the [complete project demo on YouTube](https://www.youtube.com/watch?v=Yqqzslec6c0), and the [analytical queries (`consultas-almacen.sql`)](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica9-12/consultas/consultas-almacen.sql) comparing results with the IJCOPI manuscript. Includes work through Practice 12.
- **Completed extras.** Covered within the dimensional warehouse analytical window functions (`ROLLUP`/window aggregations in `consultas-almacen.sql`) and RBAC least-privilege hardening.

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot |
| --- | --- | --- |
| [Issue #1 · Financial movement audit log](https://github.com/Kazuto834/BD-Practica-2/issues/1) | [Commit adaede9](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI/commit/adaede9c24ca9e70f38c9ac4a7786acba14fa1e3) | ![Result of improvement 1](docs/img/parcial-3/mejora-01.png) |
| [Issue #7 · Cost-variation alerts & payment freeze](https://github.com/Kazuto834/BD-Practica-2/issues/8) | [Commit ccf88d9](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI/commit/ccf88d9eb258667f08b6b1bb0d0b75147b1175ad) | ![Result of improvement 2](docs/img/parcial-3/mejora-02.png) |
| [Issue #4 · Role-based access control](https://github.com/Kazuto834/BD-Practica-2/issues/4) | [Commit 8edbee0](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI/commit/8edbee0959c53f9a8c2cc3881f637a084068ada7) | ![Result of improvement 3](docs/img/parcial-3/mejora-03.png) |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Garcia Castillo Mario (`2025630545`) | Partials 1–3: Docker warehouse setup, EER reconstruction, relational algebra queries, financial audit log implementation (#1) | [Commits](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI/commits?author=Kazuto834) |
| González Martínez Danaet Montserrath (`2025630554`) | Partials 1–3: Article synthesis, dimensional normalization analysis, cost-variation alert & payment freeze implementation (#7) | [Commits](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI/commits?author=Ouh-danikalo) |
| Islas Ramirez Diego (`2025630905`) | Partials 1–3: EER-to-schema mapping, warehouse referential integrity audit, RBAC security implementation (#4) | [Commits](https://github.com/Kazuto834/Fork-PublicMunicipalWorks_IJCOPI/commits?author=DiegoIslasRamirez) |

- **Credits & licenses.** Original Municipal Public Works Data Warehouse (`PublicMunicipalWorks_DWH` and `PublicMunicipalWorks_IJCOPI`) created by U. González Casiano, M. T. Maldonado Mejía, and G. Hurtado Avilés (`gabrielhuav`). Reused and extended under the upstream repository license terms.
- **Generative AI disclosure.** Generative AI coding assistants were used to help draft SQL migration templates and Markdown documentation. All queries, schema modifications, and before-and-after verification tests were reviewed and executed locally on PostgreSQL 16 by the team members.