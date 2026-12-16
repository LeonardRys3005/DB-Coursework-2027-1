# Custom Project — Auto Insurance Management System (`SegurosAuto-ESCOM`)

- **Group:** `3CV2`
- **Team:** `SegurosAuto-ESCOM`
- **Members:**
  - Ávalos Hernández Joshua Jasiel (`JoshuaAvalos06`)
  - Bravo Mina Liam Valapai (`l14mbr4v0`)
  - Navarro Domínguez Antonio (`A7LAS-1`)
- **Database Domain:** Transactional relational database for managing auto insurance clients, policies, coverages, vehicles (automobiles and motorcycles), traffic accidents, authorized repair shops, claims, and claim disbursements.

---

## Partial 1

*(Section reserved for Partial 1 deliverables: domain selection, EER model, relational conversion, initial DDL, and landing page evidence).*

---

## Partial 2

### 1. Public Web Application & Source Repository

- **Public Web Application URL:** https://a7las-1.github.io/SEGUNDA_ENTREGA_PROYECTO/
- **Project Implementation Repository:** https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO

### 2. Real Deployment Architecture

The system operates across four decoupled layers from the external client browser down to the PostgreSQL 16 database instance:

1. **Frontend (`index.html` — Alpine.js):** Static web interface hosted publicly on **GitHub Pages** (`https://a7las-1.github.io/SEGUNDA_ENTREGA_PROYECTO/`), providing forms for registering clients, policies, vehicles, and claims.
2. **Public Ingress (`Cloudflare Tunnel`):** `cloudflared` exposes the local API port (`http://localhost:8000`) over HTTPS (`trycloudflare.com`) so external users outside the local network can submit transactions.
3. **Backend / REST API (`BACKEND/main.py` — FastAPI):** Python FastAPI service running inside Docker container `api-seguros` (`port 8000:8000`), validating domain constraints and executing SQL transactions.
4. **Database Management System (`PostgreSQL 16` — `seguros_db`):** Relational database running inside Docker container `postgres` (`port 5432:5432`), initialized with `esquema.sql`, domain constraints (`001-dominios.sql`), referential integrity (`002-referencias.sql`), and normalized to BCNF via `004-normalizacion.sql`.

**End-to-End Request Flow:**  
`External Browser → GitHub Pages (Alpine.js Frontend) → Cloudflare Tunnel (HTTPS) → FastAPI Backend (Docker :8000) → PostgreSQL 16 seguros_db (Docker :5432)`

- **Architecture Documentation:** [`docs/arquitectura.md`](docs/arquitectura.md)
- **Architecture Diagram:**

![Deployment Architecture Diagram](docs/img/parcial-2/diagrama-arquitectura.png)

### 3. Normalization & Referential Integrity Summary

- **Design Evidence & Proofs:** [`docs/normalizacion.md`](docs/normalizacion.md)
- **Normalization Migration Script:** [`docs/004-normalizacion.sql`](docs/004-normalizacion.sql)
- **Referential Integrity Matrix:** [`docs/referencias.md`](docs/referencias.md)

From business rules, the functional dependency set $F$, attribute closures ($X^+$), and minimum cover $F_c$ were derived across the initial 15 tables:

- **`CLIENTE` Decomposition (2FN → BCNF):** Eliminated the transitive dependency $\text{ID\_CLIENTE} \to \text{codigo\_postal} \to \text{ciudad}$ by extracting `CODIGO_POSTAL(codigo_postal, ciudad)`.
- **`VEHICULO` Decomposition (2FN → BCNF):** Eliminated the transitive dependency $\text{MATRICULA} \to \text{modelo} \to \text{marca}$ by extracting `CATALOGO_MODELO(modelo, marca)`.
- **Result:** All **17 resulting tables** satisfy **3FN and BCNF** with verified lossless-join ($\text{CODIGO\_POSTAL} \cap \text{CLIENTE} = \{\text{codigo\_postal}\} \to \text{CODIGO\_POSTAL}$ and $\text{CATALOGO\_MODELO} \cap \text{VEHICULO} = \{\text{modelo}\} \to \text{CATALOGO\_MODELO}$) and dependency preservation properties, alongside 14 foreign keys enforcing `ON DELETE RESTRICT / CASCADE` and `ON UPDATE CASCADE`.

### 4. Relational Algebra vs. SQL Verification (`RelaX` & `PostgreSQL 16`)

- **Complete Relational Algebra Suite (13 domain queries):** [`docs/algebra.md`](docs/algebra.md)

**Sample Query — Natural Join Reconstructing Client City after BCNF Decomposition (Query 08):**
- **Business Question:** What is the ID, full name, postal code, and city of residence of each registered client?
- **Relational Algebra (`RelaX`):**
  ```text
  π ID_CLIENTE, nombre, codigo_postal, ciudad (CLIENTE ⋈ CODIGO_POSTAL)
  ```
- **Equivalent SQL (`PostgreSQL 16`):**
  ```sql
  SELECT DISTINCT "ID_CLIENTE", "nombre", "codigo_postal", "ciudad"
  FROM "CLIENTE"
  NATURAL JOIN "CODIGO_POSTAL";
  ```

### 5. Public Registration & Database Verification

A live end-to-end test record was submitted from an external browser through the public web application (`https://a7las-1.github.io/SEGUNDA_ENTREGA_PROYECTO/`):

- **Submitted Test Data:**
  - `ID_CLIENTE`: `2026`
  - `rfc`: `PWCZ950522XWA`
  - `nombre`: `Zoe Pwain Castellanos.`
  - `codigo_postal`: `55000` (`ciudad`: `Estado de México`)
  - `calle`: `Av. Paseo de los Fresnos`, `numero_exterior`: `412`, `colonia`: `Jardines del Valle`
  - `telefono`: `5543233121` | `NUM_POLIZA`: `POL-2026-3303`
- **Primary Key Verification Query (`pgAdmin 4` / `PostgreSQL 16`):**
  ```sql
  SELECT * FROM "CLIENTE" WHERE "ID_CLIENTE" = 2026;
  ```

### 6. Visual Evidence

#### Public Application Entry Screen (`01-app-entrada.png`)
![Public Application Entry Screen](docs/img/parcial-2/01-app-entrada.png)

#### Live Public Registration Submission (`02-app-registro.png`)
![Live Public Registration Submission](docs/img/parcial-2/02-app-registro.png)

#### Backend & DBMS Active Containers (`03-backend-sgbd.png`)
![Backend and DBMS Active Containers](docs/img/parcial-2/03-backend-sgbd.png)

#### Database `SELECT` Verification by Primary Key (`04-select-registro.png`)
![Database SELECT Verification](docs/img/parcial-2/04-select-registro.png)

#### Public Ingress via Cloudflare Tunnel (`05-tunel-cloudflare.png`)
![Cloudflare Tunnel Active Connection](docs/img/parcial-2/05-tunel-cloudflare.png)

---

## Partial 3

### Point 1 — Finished Delivery, Reproduction Guide & Architecture

- **Public Application URL:** https://a7las-1.github.io/SEGUNDA_ENTREGA_PROYECTO/
- **Implementation Repository:** https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO
- **Delivery Documentation:** [`docs/README-proyecto-entregado.md`](docs/README-proyecto-entregado.md)
- **Architecture Documentation:** [`docs/arquitectura.md`](docs/arquitectura.md)

#### Reproduction Guide

1. **Full Docker Compose Deployment (`postgres` + FastAPI `api` + `cloudflared` tunnel):**
   ```bash
   docker compose up -d
   ```
   The `postgres` service (`postgres:16-alpine`, port `5432:5432`) automatically initializes `SQL/esquema.sql`, migrations `001`, `002`, `003`, and `datos_prueba.sql` via `/docker-entrypoint-initdb.d/`. The FastAPI `api` service runs on port `8000:8000` (health check at `GET /api/health`), exposed externally through the `cloudflared` tunnel.

2. **Manual Schema & Migrations Execution:**
   ```bash
   export PGHOST=localhost
   export PGPORT=5432
   export PGDATABASE=seguros_db
   export PGUSER=postgres
   export PGPASSWORD=postgres123

   # Base schema
   psql -h $PGHOST -p $PGPORT -U $PGUSER -d $PGDATABASE -f SQL/esquema.sql

   # Migration 001: Domains, custom types, and CHECK constraints
   psql -h $PGHOST -p $PGPORT -U $PGUSER -d $PGDATABASE -f practica4/migraciones/001-dominios.sql

   # Migration 002: Foreign keys and referential actions (ON DELETE / ON UPDATE)
   psql -h $PGHOST -p $PGPORT -U $PGUSER -d $PGDATABASE -f practica5/sql/002-referencias.sql

   # Migration 003: Roles, users, and privileges
   psql -h $PGHOST -p $PGPORT -U $PGUSER -d $PGDATABASE -f practica4/migraciones/003-permisos.sql
   ```

3. **Automated Idempotent Population:**
   ```bash
   bash practica4/poblar/poblar.sh
   ```

4. **Integrity Audit Queries:**
   ```bash
   psql -h $PGHOST -p $PGPORT -U $PGUSER -d $PGDATABASE -f practica5/sql/consultas_integridad.sql
   ```

#### Repository Architecture Diagram

![Architecture Diagram](docs/img/parcial-3/diagrama-arquitectura-repositorio.png)

### Point 2 — Partial 3 Captures

#### Docker Compose Active Containers (`01-docker-containers.png`)
![Docker Desktop showing the proyecto Compose stack running postgres-practica4-5 (postgres:16, port 5432:5432) and api-seguros-escom (port 8000:8000)](docs/img/parcial-3/01-docker-containers.png)
*Docker Desktop showing the `proyecto` Compose stack running `postgres-practica4-5` (`postgres:16`, port `5432:5432`) and `api-seguros-escom` (port `8000:8000`).*

#### pgAdmin 4 Live Record Verification (`02-pgadmin-select-cliente.png`)
![pgAdmin 4 Query Tool executing SELECT * FROM "CLIENTE" WHERE "ID_CLIENTE" = 2026; returning Zoe Pwain Castellanos.](docs/img/parcial-3/02-pgadmin-select-cliente.png)
*pgAdmin 4 Query Tool executing `SELECT * FROM "CLIENTE" WHERE "ID_CLIENTE" = 2026;` returning the live test record (`Zoe Pwain Castellanos.`, RFC `PWCZ950522XWA`, CP `55000`, `Estado de México`).*

#### Public Ingress via Cloudflare Tunnel (`03-cloudflared-tunnel.png`)
![Terminal running cloudflared tunnel --url http://localhost:8000 establishing https://comparing-cheats-optimization-programme.trycloudflare.com with PASS connectivity pre-checks](docs/img/parcial-3/03-cloudflared-tunnel.png)
*Terminal running `cloudflared tunnel --url http://localhost:8000` establishing the public HTTPS tunnel (`https://comparing-cheats-optimization-programme.trycloudflare.com`) with `PASS` connectivity pre-checks.*

### Point 4 — Final Models

- **ER / EER Models:** The ER and EER models were **not modified** (*"No se corrigieron los modelos ER-EER"*).
- **Final Relational Model:** The relational model corresponds directly to the executed DDL and BCNF normalization across **17 tables**, defined and enforced by `SQL/esquema.sql`, `001-dominios.sql`, `002-referencias.sql`, `003-permisos.sql`, and [`docs/004-normalizacion.sql`](docs/004-normalizacion.sql).

### Point 5 — Applicable Practices (Practices 9–12)

The team completed the integrated **Practices 9–12** block (including Practice 12) in the project repository at [`practica9-12/`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/tree/cb11ea9/practica9-12) (overview in [`README12.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/README12.md)):

- **Relational Calculus (Part 1):** [`calculo.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/calculo.md) and RelaX verification captures in [`evidencias/`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/tree/cb11ea9/practica9-12/evidencias) (`relax-consulta1.jpg`–`relax-consulta5.jpg`).
- **Portability, Views & Indexes (Part 2):** [`portabilidad.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/portabilidad.md) and [`sql/006-vistas-indices.sql`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/sql/006-vistas-indices.sql).
- **SQL Queries, Performance & Data Warehouse (Part 3):** [`consultas.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/consultas.md), [`cuestionario-21-40.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/cuestionario-21-40.md) ([`cuestionario-21-40.sql`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/cuestionario-21-40.sql)), [`rendimiento.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/rendimiento.md), and [`almacen.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/almacen.md).
- **Triggers, Stored Procedures & Permissions — Practice 12 (Part 4):** [`disparadores.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/disparadores.md) ([`007-disparadores.sql`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/sql/007-disparadores.sql)), [`procedimientos.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/procedimientos.md) ([`008-procedimientos-permisos.sql`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/sql/008-procedimientos-permisos.sql)), [`009-pruebas-parte4.sql`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/sql/009-pruebas-parte4.sql), and [`010-universidad-trigger.sql`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/sql/010-universidad-trigger.sql).
- **Containerization & CI/CD (Part 5):** [`compose.yaml`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/compose.yaml), [`scripts/run_all.sh`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/scripts/run_all.sh), and [`.github/workflows/ci-practica9-12.yml`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/.github/workflows/ci-practica9-12.yml).
- **Team Contributions:** [`joshua.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/integrantes/joshua.md), [`antonio.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/integrantes/antonio.md), and [`liam.md`](https://github.com/A7LAS-1/SEGUNDA_ENTREGA_PROYECTO/blob/cb11ea9/practica9-12/integrantes/liam.md).
