# Original project · Trazabilidad MLOps (`mlops_trazabilidad`)

<!-- Portfolio documentation for the original solo project (Practices 1 to 5). -->

## Run and verify

- **Tested environment.** PostgreSQL 17 (official Docker image `postgres:17`), Python 3.12 (`psycopg` v3), Docker & Docker Compose on Linux Mint (port `5433:5432`).
- **Setup.** Run the following commands from the `P4-5/` folder in [`M4VVii/bd-practices` (branch `practica4-5`)](https://github.com/M4VVii/bd-practices/tree/practica4-5):
  ```bash
  # 1. Start PostgreSQL 17 container
  docker compose -f entorno/compose.yaml up -d

  # 2. Apply base relational schema, domain migrations, RBAC roles, and referential constraints
  psql -h localhost -p 5433 -U postgres -d pg_mlops -f sql-p4/01_esquema_base.sql
  psql -h localhost -p 5433 -U postgres -d pg_mlops -f sql-p4/001-dominios.sql
  psql -h localhost -p 5433 -U postgres -d pg_mlops -f sql-p4/03_roles_rbac.sql
  psql -h localhost -p 5433 -U postgres -d pg_mlops -f sql-p5/002-referencias.sql

  # 3. Execute idempotent ETL pipeline (ingests 1,240 real records from OpenML REST API via COPY)
  python3 entorno/cargar_datos.py
  ```
  Sample environment configuration (no real secrets stored in repository): [`entorno/.env.example`](https://github.com/M4VVii/bd-practices/tree/practica4-5/P4-5/entorno).
- **Submitted revision.** [`M4VVii/bd-practices` @ `practica4-5` (`c95057f`)](https://github.com/M4VVii/bd-practices/tree/c95057f).
- **Public demo.** [Static project repository & documentation](https://github.com/M4VVii/bd-practices). *(Scope note: Full relational database core, automated ETL, RBAC security, and ACID transaction scripts are implemented and verified locally in PostgreSQL 17; a public web backend API was not deployed due to semester time constraints.)*

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** Academic and engineering ML teams frequently lose traceability between training datasets, hyperparameter iterations, evaluation metrics, and deployed model versions. `Trazabilidad MLOps` solves this by providing an auditable, normalized (3NF) relational repository that links researchers (`USUARIO`, specialized into `ESTUDIANTE` and `DOCENTE`), `MODELO_ML`, weak/dependent `VERSION_MODELO` snapshots, `DATASET` metadata, and `DESPLIEGUE` environments.
- **Models.**
  - [ER Diagram (`practica1`)](https://github.com/M4VVii/bd-practices/tree/practica1/modelo)
  - [EER Diagram — Chen & Crow's Feet (`practica2`)](https://github.com/M4VVii/bd-practices/tree/practica2/proyecto-propio)
  - [Complete Relational Model (`diagrama-relacional-p4.webp`)](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/evidencias/diagrama-relacional-p4.webp) and [Base DDL Script (`esquema.sql`)](https://github.com/M4VVii/bd-practices/tree/practica3/P3/proyecto-propio/sql/esquema.sql)
  - **Generalization/Specialization strategy:** `USUARIO` $\rightarrow$ `{ESTUDIANTE, DOCENTE}` is modeled as a **total, disjoint** specialization and mapped using **Strategy A (Table per Supertype and Subtype)** so shared authentication/profile attributes live in `usuario` without nulls while role-specific attributes (`boleta`/`programa` vs. `numero_empleado`/`academia`) remain strictly typed in child tables.
- **Published landing page.** [Main repository documentation (`M4VVii/bd-practices`)](https://github.com/M4VVii/bd-practices) · [Partial 1 source revision](https://github.com/M4VVii/bd-practices/tree/practica1).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | Core entities, attributes, and cardinalities in Peter Chen notation |
| [EER diagram](docs/img/parcial-1/02-eer.png) | Extended model with total/disjoint `USUARIO` specialization and weak entities |
| [Relational model](docs/img/parcial-1/03-relacional.png) | 3NF tables, primary/foreign keys, and referential correspondence |
| Public landing page *(not delivered)* | Static web deployment omitted (coursework scope covered through Practice 5.1) |

## Partial 2

- **Database & ETL execution.** Rather than a public web form, data ingestion was implemented via an automated, idempotent Python ETL pipeline (`cargar_datos.py`) connecting to PostgreSQL 17 (`pg_mlops`) under the least-privilege role `app_mlops`, inserting `1,240` real dataset records retrieved from the OpenML REST API (`COPY` bulk load) and verifying persisted rows via `SELECT`.
- **Architecture.**
  ```text
  [OpenML REST API (JSON)]
           │  HTTPS GET (Metadata extraction & cleaning)
           ▼
  [Python 3.12 ETL Pipeline (cargar_datos.py / psycopg v3)]
           │  TCP localhost:5433 (Role: app_mlops, credentials via .env)
           ▼
  [Docker Container: postgres:17 (pg_mlops)]
     ├── Domain & CHECK constraints (001-dominios.sql)
     ├── Referential Integrity FK policies (002-referencias.sql)
     └── Persistent Docker Volume (pgdata_mlops)
  ```
- **Schema.**
  - [Domain & Column Constraints (`dominios.md` & `001-dominios.sql`)](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica4/docs-p4/dominios.md)
  - [OpenML Data Source & Mapping (`fuente.md`)](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica4/docs-p4/fuente.md)
  - [Referential Integrity & FK Actions (`referencias.md` & `002-referencias.sql`)](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica5/docs-p5/referencias.md)
- **Verification.** [DML & Transaction Verification Script (`03_transacciones_dml.sql`)](https://github.com/M4VVii/bd-practices/tree/practica4-5/P4-5/practica5/sql-p5) confirms exact row counts, upsert conflict handling (`ON CONFLICT`), and `SELECT` traceability across `dataset`, `modelo_ml`, and `version_modelo`.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Database initialization](docs/img/parcial-2/01-app-entrada.png) | PostgreSQL 17 instance (`pg_mlops`) with custom `DOMAIN` types active |
| [Automated OpenML ingestion](docs/img/parcial-2/02-app-registro.png) | Bulk insertion of `1,240` OpenML records and idempotent second-run check |
| [ETL connection to PostgreSQL 17](docs/img/parcial-2/03-backend-sgbd.png) | Authenticated connection using `.env` variables with secrets hidden |
| [SELECT verification](docs/img/parcial-2/04-select-registro.png) | `SELECT` output confirming stored keys, metrics, and foreign key integrity |

## Partial 3

- **Implemented system scope.** The final deliverable consolidates Practices 1 through 5: a hardened PostgreSQL 17 relational database (`mlops_trazabilidad`) enforcing custom `DOMAIN` types, 10+ `CHECK`/`UNIQUE` business rules, least-privilege RBAC roles (`admin_mlops`, `app_mlops`, `ro_mlops`), `ON DELETE RESTRICT`/`CASCADE` referential policies, and atomic multi-table transactions with `SAVEPOINT` rollback testing. *(Public web application deployment was not completed; all backend persistence, validation, and reporting features are demonstrated directly via SQL and Python scripts.)*
- **Reproduction.**
  - [Domain & RBAC Scripts (`sql-p4/`)](https://github.com/M4VVii/bd-practices/tree/practica4-5/P4-5/practica4/sql-p4)
  - [Referential Integrity, ACID Transactions & Individual `CASCADE` vs `RESTRICT` Study (`sql-p5/` & `docs-p5/`)](https://github.com/M4VVii/bd-practices/tree/practica4-5/P4-5/practica5)
  - Run `sql-p4/04_pruebas_dominio.sql` and `sql-p5/02_pruebas_referenciales.sql` to reproduce valid insertions alongside rejected constraint violations (`ERROR: value for domain ... violates check constraint`, `ERROR: update or delete on table ... violates foreign key constraint`).
- **Final models.** [Updated Relational Diagram (`diagrama-relacional-p4.webp`)](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/evidencias/diagrama-relacional-p4.webp) aligns 1:1 with `01_esquema_base.sql` + `001-dominios.sql` + `002-referencias.sql`.
- **Demo.** *Demo video not included (coursework scope covered through Practice 5.1).*

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| [RBAC & Domain setup](docs/img/parcial-3/01-inicio.png) | Role creation (`app_mlops`, `ro_mlops`, `admin_mlops`) and privilege enforcement |
| [Bulk OpenML registration](docs/img/parcial-3/02-registro.png) | Reproducible `COPY` ingestion of `1,240` dataset records without duplicates |
| [Traceability query](docs/img/parcial-3/03-consulta.png) | Relational join recovering model versions, training datasets, and metrics |
| [Integrity audit report](docs/img/parcial-3/04-reporte.png) | Zero orphan foreign keys, zero duplicate unique keys, and zero invalid nulls |
| [Domain & ACID validation](docs/img/parcial-3/05-validacion.png) | Rejection of invalid metrics/dates and `SAVEPOINT` rollback verification |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Adrian Valencia Villanueva | Partials 1–3: EER/Relational modeling, PostgreSQL 17 DDL/DML migrations, OpenML ETL script, RBAC policies, and ACID transaction tests | [`M4VVii/bd-practices` commits](https://github.com/M4VVii/bd-practices/commits/practica4-5) |

- **Data sources & licenses:** Dataset metadata ingested from [OpenML](https://www.openml.org/) (CC-BY 4.0 / open scientific datasets).
- **Generative AI disclosure:** Generative AI tools (Claude and Gemini) were used to assist in structuring Markdown documentation templates, reviewing SQL migration syntax, and drafting test cases; all schemas, SQL executions, and captures were verified directly by the author in PostgreSQL 17.
