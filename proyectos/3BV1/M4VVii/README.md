# Database projects · M4VVii

Semester 2027-1 · 3BV1 · IPN · ESCOM

<!-- Replace https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/107 once the Pull Request is opened. -->

<p align="center">
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
</p>

Format reference · [Android coursework repository](https://github.com/gabrielhuav/MobileApp-Coursework-2027-1) · [Android project README example](https://github.com/gabrielhuav/MobileApp-Coursework-2027-1/blob/main/plantillas/README_PROYECTO.md)

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Adrian Valencia Villanueva | [@M4VVii](https://github.com/M4VVii) | EER & relational modeling (`mlops_trazabilidad`), PostgreSQL 17 DDL/DML migrations, RBAC security, OpenML ETL pipeline, and `DWSismos` fork setup & referential integrity audit |

[Team pull request](https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/107). Each student pastes this URL in their own Classroom submission. All team members use the same pull request URL.

## Partial 1

| Project | Evidence |
| --- | --- |
| [Original project · Trazabilidad MLOps](propio/README.md#partial-1) | Domain problem definition, ER diagram, EER diagram (Chen & Crow's Feet), complete 3NF relational model (`esquema.sql`), and static project landing page |
| [Assigned project · Seismic Data Visualization System (`DWSismos`)](principal/README.md#partial-1) | Original AZCATL 2026 article, fork (`M4VVii/Seismic-Data-Visualization-System`) & upstream revision, local Docker/PostgreSQL setup, and star-schema structure inspection |

### Gallery · Partial 1

| Original project · 4 captures | Assigned project · 4 captures |
| --- | --- |
| [![ER diagram](propio/docs/img/parcial-1/01-er.png)](propio/docs/img/parcial-1/01-er.png)<br>ER diagram (Chen notation) | [![Title and authors of the original article](principal/docs/img/parcial-1/01-articulo-original.png)](principal/docs/img/parcial-1/01-articulo-original.png)<br>Original article with title, authors, and DOI (`10.24275/AZC2026E1004`) |
| [![EER diagram](propio/docs/img/parcial-1/02-eer.png)](propio/docs/img/parcial-1/02-eer.png)<br>EER diagram with generalization/specialization and weak entities | [![Original repository and revision](principal/docs/img/parcial-1/02-repositorio-revision.png)](principal/docs/img/parcial-1/02-repositorio-revision.png)<br>Fork [`M4VVii/Seismic-Data-Visualization-System`](https://github.com/M4VVii/Seismic-Data-Visualization-System) and upstream revision |
| [![Complete relational model](propio/docs/img/parcial-1/03-relacional.png)](propio/docs/img/parcial-1/03-relacional.png)<br>Complete 3NF relational model (`mlops_trazabilidad`) | [![Downloaded local project folder](principal/docs/img/parcial-1/03-carpeta-descargada.png)](principal/docs/img/parcial-1/03-carpeta-descargada.png)<br>Local container and project files running on Linux Mint |
| *Public landing page not delivered (coursework scope covered through Practice 5.1)* | [![Source, data, or schema](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)<br>Dimensional star schema (`DWSismos`) and SSN catalog structure |

## Partial 2

| Project | Evidence |
| --- | --- |
| [Original project · Trazabilidad MLOps](propio/README.md#partial-2) | PostgreSQL 17 database layer, automated Python/OpenML ETL ingestion (`1,240` records), domain `CHECK` constraints, and `SELECT` verification queries. [Deployment & data architecture diagram](propio/README.md#partial-2) |
| [Assigned project · Seismic Data Visualization System (`DWSismos`)](principal/README.md#partial-2) | Literature review & manuscript synthesis, local clone verification (`M4VVii`), three relational algebra queries with SQL & results, star-schema normalization analysis, and proposed AI/integrity improvements |

### Gallery · Partial 2

| Original project · 4 captures | Assigned project |
| --- | --- |
| [![Database container and schema initialization](propio/docs/img/parcial-2/01-app-entrada.png)](propio/docs/img/parcial-2/01-app-entrada.png)<br>PostgreSQL 17 container (`pg_mlops`) and migrated domains | [![Updated manuscript](principal/docs/img/parcial-2/01-articulo-actualizado.png)](principal/docs/img/parcial-2/01-articulo-actualizado.png)<br>Literature synthesis and technical review of `DWSismos` |
| [![Automated ETL ingestion from OpenML](propio/docs/img/parcial-2/02-app-registro.png)](propio/docs/img/parcial-2/02-app-registro.png)<br>Idempotent bulk ingestion of real OpenML dataset records | [![Repository cloned by M4VVii](principal/docs/img/parcial-2/clon-M4VVii.png)](principal/docs/img/parcial-2/clon-M4VVii.png)<br>Local clone of `M4VVii/Seismic-Data-Visualization-System` and isolated database copy |
| [![Backend ETL connection to PostgreSQL 17](propio/docs/img/parcial-2/03-backend-sgbd.png)](propio/docs/img/parcial-2/03-backend-sgbd.png)<br>Python (`psycopg`) connection to PostgreSQL 17 using environment variables (credentials hidden) | [![Relational algebra query with its result](principal/docs/img/parcial-2/consulta-01.png)](principal/docs/img/parcial-2/consulta-01.png)<br>Relational algebra expression and SQL query result on `DWSismos` |
| [![SELECT verification of ingested records](propio/docs/img/parcial-2/04-select-registro.png)](propio/docs/img/parcial-2/04-select-registro.png)<br>`SELECT` query verifying stored keys, metrics, and referential links | [![Relational model or normalization analysis](principal/docs/img/parcial-2/modelo-o-normalizacion.png)](principal/docs/img/parcial-2/modelo-o-normalizacion.png)<br>Dimensional denormalization vs. 3NF comparative analysis |

## Partial 3

Show each complete project in a YouTube demo, preferably within 15 minutes per project. Use two videos or one shared video. For a shared video, link each project's button and thumbnail to the timestamp where its demo starts.

### Original project · Trazabilidad MLOps

`Trazabilidad MLOps` implements the complete relational persistence, domain enforcement, role-based access control (RBAC), ACID transaction management (`SAVEPOINT`), and automated OpenML data ingestion layer in PostgreSQL 17 for tracking machine learning models, versions, training datasets, and deployments. *(Note: Development focused on the relational database core, ETL pipeline, and security policies; the public web frontend/API layer remains at the static overview stage.)*

<p>
  <a href="propio/README.md#partial-3"><img alt="Original project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/M4VVii/bd-practices/tree/practica4-5"><img alt="Original project source at the submitted revision" src="https://img.shields.io/badge/Source%20code-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://github.com/M4VVii/bd-practices"><img alt="Open the static project overview" src="https://img.shields.io/badge/Project%20repository-116466?style=for-the-badge"></a>
</p>

[Team contributions](https://github.com/M4VVii/bd-practices/commits/practica4-5) · [Coursework Repository](https://github.com/M4VVii/bd-practices)

#### Demo video

*Demo video not included (coursework scope covered through Practice 5.1).*

### Assigned project · Seismic Data Visualization System (`DWSismos`)

`Seismic Data Visualization System` is a dimensional data warehouse (`DWSismos`) and visualization platform built over historical seismic records from Mexico's National Seismological Service (SSN). Contributions in [`M4VVii/Seismic-Data-Visualization-System`](https://github.com/M4VVii/Seismic-Data-Visualization-System) and [`M4VVii/bd-practices`](https://github.com/M4VVii/bd-practices) include local containerized deployment, reverse engineering of the star schema, comparative normalization analysis, an ML anomaly-detection schema extension, and an integrity audit adding explicit foreign key constraints on an isolated copy.

<p>
  <a href="principal/README.md#partial-3"><img alt="Assigned project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/M4VVii/Seismic-Data-Visualization-System"><img alt="Assigned project fork at the submitted revision" src="https://img.shields.io/badge/Fork-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://gabrielhuav.github.io/Seismic-Data-Visualization-System/"><img alt="Open the assigned project in GitHub Pages" src="https://img.shields.io/badge/GitHub%20Pages-116466?style=for-the-badge"></a>
</p>

[Team contributions](https://github.com/M4VVii/bd-practices/tree/practica4-5/P4-5/practica5)

#### Demo video

*Demo video not included (coursework scope covered through Practice 5.1).*

### Gallery · Partial 3

| Original project · 5 distinct captures | Assigned project · at least 1 capture per implemented improvement |
| --- | --- |
| [![Database domains and RBAC roles](propio/docs/img/parcial-3/01-inicio.png)](propio/docs/img/parcial-3/01-inicio.png)<br>Custom `DOMAIN` definitions and RBAC role hierarchy (`app_mlops`, `ro_mlops`, `admin_mlops`) | [![Result of referential integrity and ML schema improvements](principal/docs/img/parcial-3/mejora-01.png)](principal/docs/img/parcial-3/mejora-01.png)<br>Warehouse referential integrity audit & explicit `FOREIGN KEY` validation on isolated copy · [Before-and-after verification](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica5/docs-p5/integridad-almacen.md) |
| [![Idempotent OpenML data ingestion](propio/docs/img/parcial-3/02-registro.png)](propio/docs/img/parcial-3/02-registro.png)<br>Successful bulk registration of `1,240` OpenML datasets via `COPY` | |
| [![Lineage and deployment query](propio/docs/img/parcial-3/03-consulta.png)](propio/docs/img/parcial-3/03-consulta.png)<br>Multi-table join tracing models, versions, datasets, and deployments | |
| [![Referential integrity and audit report](propio/docs/img/parcial-3/04-reporte.png)](propio/docs/img/parcial-3/04-reporte.png)<br>Orphan-key and constraint audit report across all tables | |
| [![Domain and ACID transaction validation](propio/docs/img/parcial-3/05-validacion.png)](propio/docs/img/parcial-3/05-validacion.png)<br>Domain `CHECK` rejection and atomic `BEGIN` / `SAVEPOINT` / `ROLLBACK` validation | |
