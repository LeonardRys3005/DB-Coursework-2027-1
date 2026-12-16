# Assigned Project · PublicMunicipalWorks_DWH

A dimensional data warehouse for geospatial monitoring, financial analysis, and citizen participation in municipal public works.

This project is based on the original [PublicMunicipalWorks_DWH repository](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH), maintained as a fork for the Database Course (2027-1), 3CV4.

---

## Run and verify

### Tested environment

| Component | Technology |
|---|---|
| Database | PostgreSQL 16 |
| Backend | Python, Flask, REST API |
| Frontend | HTML, CSS, JavaScript |
| Web server | Nginx |
| Containerization | Docker and Docker Compose |
| Database administration | pgAdmin 4 |
| Data warehouse | PostgreSQL dimensional model |
| Public demonstration | GitHub Pages |

The warehouse contains 10 dimensions, 2 fact tables, 12 triggers, and 6 analytical views.

### Setup

**Requirements:**
- Docker Desktop with Linux containers.
- Git.
- A web browser.
- Python 3 for optional evaluation scripts.

Clone the repository:

```bash
git clone https://github.com/Francesbran23/PublicMunicipalWorks_DWH.git

cd PublicMunicipalWorks_DWH
```

Start the complete local environment:

```bash
docker compose -f docker/compose.yml up -d --build
```

Load demonstration accounts and synthetic data:

```bash
docker compose -f docker/compose.yml --profile tools run --rm seed
```

The database schema, warehouse tables, functions, triggers, and migrations are initialized automatically when PostgreSQL creates its volume for the first time.

**Available services:**

| Service | Address |
|---|---|
| Local application | http://localhost:8085 |
| Flask API | http://localhost:5000 |
| PostgreSQL | localhost:55432 |
| pgAdmin 4 | http://localhost:5050 |

Verify the API and database connection:

```bash
curl http://localhost:5000/api/health
```

To stop the environment:

```bash
docker compose -f docker/compose.yml down
```

The local demonstration uses synthetic data and development credentials. Do not use these credentials in production.

### Additional verification scripts

Verify the synthetic dataset:

```bash
python scripts/generate_synthetic_data.py --verificar
```

Verify slowly changing dimensions:

```bash
python scripts/verificar_scd.py
```

Run the anomaly detection evaluation:

```bash
pip install numpy scikit-learn

python scripts/evaluacion/generar_dataset_obras.py

python scripts/evaluacion/eval_deteccion_v2.py
```

### Submitted revision

- **Team fork:** [Francesbran23/PublicMunicipalWorks_DWH](https://github.com/Francesbran23/PublicMunicipalWorks_DWH)
- **Submitted branch:** [TestDefinitivo](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/tree/TestDefinitivo)
- **Original repository:** [gabrielhuav/PublicMunicipalWorks_DWH](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH)
- **Original project history:** [Upstream commit history](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH/commits/main/)

The project is maintained as a fork of the original repository. The exact upstream commit used as the initial download should be identified from the team's Git history.

### Public demonstration

The original public demonstration is available through GitHub Pages:

[PublicMunicipalWorks_DWH – Live Demo](https://francesbran23.github.io/PublicMunicipalWorks_DWH/)

[Smart Map – Geospatial Viewer](https://francesbran23.github.io/PublicMunicipalWorks_DWH/mapa)

[Implementations](https://francesbran23.github.io/PublicMunicipalWorks_DWH/reportes.html)


The published demonstration is static. It uses synthetic data stored in the visitor's browser and does not connect to the Flask API or PostgreSQL database.

For backend functionality, analytical queries, database operations, and the implemented improvements, use the local Docker environment described above.

---

## Partial 1

### Original project and research

**Original repository:**

[PublicMunicipalWorks_DWH – GitHub](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH)

**Team repository:**

[PublicMunicipalWorks_DWH – Team Fork](https://github.com/Francesbran23/PublicMunicipalWorks_DWH)

**Original research article:**

*A Dimensional Data Warehouse for Geospatial Monitoring of Municipal Public Works, with an Evolution Path Toward a Lakehouse Architecture.*

Authors:
- Uriel González Casiano.
- Marco Tulio Maldonado Mejía.
- Gabriel Hurtado Avilés (corresponding author).

Institution: Escuela Superior de Cómputo, Instituto Politécnico Nacional.

Publication: ICOKG 2026.

The final manuscript is available in the repository:

[Paper – PDF](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/paper/Paper_37_1.pdf)

**APA 7 reference:**

González Casiano, U., Maldonado Mejía, M. T., & Hurtado Avilés, G. (2026). *A dimensional data warehouse for geospatial monitoring of municipal public works, with an evolution path toward a lakehouse architecture*. ICOKG 2026.

### Project problem

The project addresses the need to monitor municipal public works through a centralized analytical system.

Traditional operational databases store information about projects, budgets, contractors, personnel, progress reports, and citizen participation. However, analyzing these records together can be difficult.

The proposed solution uses a dimensional data warehouse to integrate operational information and support geographical, financial, and administrative analysis.

### Data and warehouse design

The project uses a synthetic dataset representing municipal public works in Temascaltepec, State of Mexico.

The reference dataset includes:

- 1,247 public works.
- 55 communities.
- 165 regions.
- 29,928 monthly work records.
- 2,341 citizens.
- 2,156 citizen proposals.
- 8,723 votes.
- A synthetic total budget of MXN $127.4 million.

The dimensional model contains:

- 10 dimensions.
- 2 fact tables.
- Slowly Changing Dimensions (SCD) Types 0, 1, and 2.
- 6 analytical views.
- 12 database triggers.

The two fact tables are:

1. `fact_obra_mensual`: stores monthly information about public works.
2. `fact_eventos_auditoria`: records audit events and operational activities.

The warehouse supports historical analysis, budget monitoring, anomaly detection, and geographical reporting.

### Reconstructed model

The database separates the operational schema (`public`) from the analytical warehouse schema (`warehouse`).

The original SQL implementation can be found in:

- [Operational database and warehouse files](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/tree/TestDefinitivo/db)
- [Warehouse architecture](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/tree/TestDefinitivo/db/arquitectura)

### Evidence for Partial 1

The screenshots are stored in the course portfolio's assigned-project image directory.

| Evidence | Description |
|---|---|
| Original article | Identifies the research manuscript, authors, and publication. |
| Original repository and revision | Shows the source repository and its version history. |
| Downloaded project | Shows the downloaded project files. |
| Data and warehouse schema | Shows the database structure and dimensional model. |

[Open Partial 1 screenshots](https://github.com/Francesbran23/DB-Coursework-2027-1/tree/entrega/proyectos/3CV4/BureauProject/docs/img)

---

## Partial 2

### Updated research and implementation

The project continues to use the original ICOKG 2026 research manuscript.

The team examined the warehouse architecture, its operational database, and the proposed improvements to the monitoring and analytical processes.

The main technical components are PostgreSQL, Flask, Docker Compose, and the web interface.

### Local repository clones

Each team member must provide evidence of cloning the repository on their own computer.

Team members:

- Carapia.
- Taylin.
- Yerai.

[Repository and branch](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/tree/TestDefinitivo)

### Relational algebra and SQL

Three analytical queries were selected to demonstrate the warehouse's capabilities.

| Query | Purpose | Main operation |
|---|---|---|
| Public works with delays | Identify delayed projects and their characteristics. | Selection and projection |
| Citizen participation by region and year | Analyze proposals and participation across geographical areas. | Join and aggregation |
| Budget execution by funding source | Compare assigned budgets, expenditures, and remaining balances. | Join and aggregation |

Each query is documented with its corresponding question, relational algebra expression, operator tree, SQL statement, and database results.

[Second partial documentation](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/entrega_segundoparcial.md)

### Relational model and normalization

The warehouse follows a dimensional design.

The dimensions use different Slowly Changing Dimension strategies:

| SCD Type | Number of dimensions | Purpose |
|---|---:|---|
| Type 0 | 2 | Preserve attributes without historical changes. |
| Type 1 | 3 | Overwrite previous values. |
| Type 2 | 5 | Preserve historical versions of records. |

The model separates operational information from analytical facts, allowing historical comparisons without losing relevant changes in dimensions.

### Proposed improvements

The team documented and developed improvements in the following areas:

1. Physical and financial monitoring dashboards.
2. Geographical visualization of public works.
3. PDF and spreadsheet-compatible report exports.
4. Citizen feedback and observation tracking.
5. Role-based access and activity monitoring.
6. Budget versus actual expenditure analysis.
7. Regional and date-based filters.
8. Detection of delayed works and financial anomalies.

Some improvements are partially implemented or still require additional validation. Their current status is documented in the individual implementation reports.

### Evidence for Partial 2

| Evidence | Description |
|---|---|
| Updated research article | Shows the manuscript used for the project. |
| Local repository clones | Shows the repository cloned by each team member. |
| Relational algebra queries | Shows the analytical expressions and results. |
| Relational model and normalization | Shows the warehouse structure and dimensional analysis. |

[Open assigned-project screenshots](https://github.com/Francesbran23/DB-Coursework-2027-1/tree/entrega/proyectos/3CV4/BureauProject/docs/img)

---

## Partial 3

### Implemented improvements

The third partial focuses on implementing and verifying the improvements proposed during Partial 2.

The team worked on the operational interface, financial monitoring, citizen participation, analytical queries, and reporting functionality.

#### 1. Carapia – Dashboards and reporting

Implementation report:

[CARAPIA_MEJORAS_IMPLEMENTADAS.md](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/CARAPIA_MEJORAS_IMPLEMENTADAS.md)

Main contributions:

- Developed an operational dashboard for physical and financial progress.
- Added indicators for active, completed, and delayed public works.
- Integrated assigned budgets, accumulated costs, and remaining balances.
- Added budget summaries by geographical region.
- Implemented CSV exports for analytical reports.
- Added browser-based printing to save reports as PDF.
- Worked on the geographical visualization of public works.

The dashboard is available through `reportes.html` in the local environment.

**Current limitations:** PDF and Excel files are not generated directly by the server. The PDF option uses the browser's printing functionality, while the spreadsheet-compatible export uses CSV.

#### 2. Taylin – Citizen participation and system monitoring

Implementation report:

[TAYLIN_MEJORAS_IMPLEMENTADAS.md](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/TAYLIN_MEJORAS_IMPLEMENTADAS.md)

Main contributions:

- Added citizen observations associated with individual public works.
- Implemented observation categories and status tracking.
- Added responses from authorized personnel.
- Integrated observation history for authenticated citizens.
- Worked on role-based authorization and access control.
- Reviewed audit events and historical traceability.
- Contributed to database indexing and performance monitoring.

The new observation functionality includes:

- `POST /api/observaciones`
- `GET /api/observaciones/mis`
- `GET /api/observaciones`
- `PATCH /api/observaciones/<id>/seguimiento`

**Current limitations:** Complete logging of successful and failed logins, sensitive queries, and every user activity remains pending.

#### 3. Yerai – Financial analysis and anomaly detection

Implementation report:

[YERAI_MEJORAS_IMPLEMENTADAS.md](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/YERAI_MEJORAS_IMPLEMENTADAS.md)

Main contributions:

- Implemented budget-versus-expenditure monitoring.
- Integrated financial information into the warehouse and operational dashboard.
- Added filters for geographical region and public work status.
- Implemented filtering by project stage, funding source, and date range.
- Worked on analytical endpoints for delayed works.
- Integrated the presentation of financial and operational anomalies.
- Used warehouse views to identify potential deviations.

The analytical endpoints include:

- `/api/public/obras`
- `/api/analitica/obras-retraso`
- `/api/analitica/anomalias`

The warehouse includes three anomaly detection rules:

- C1: Significant cost deviation.
- C2: Delays exceeding 120 days.
- C3: Low physical progress combined with high budget execution.

**Current limitations:** The dashboard displays detected anomalies, but automatic notifications are not implemented. The regional filters also do not yet update the map markers.

### Verification

The project can be verified using the local Docker environment.

Relevant checks include:

```bash
curl http://localhost:5000/api/health
```

```bash
python scripts/generate_synthetic_data.py --verificar
```

```bash
python scripts/verificar_scd.py
```

The repository also includes scripts for performance measurements and anomaly detection evaluation.

### Final models

The implemented dimensional model is documented in:

- [Warehouse SQL schema](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/db/arquitectura/ESQUEMA%20DEL%20DATA%20WAREHOUSE.sql)
- [Database functions and triggers](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/db/arquitectura/FUNCIONES%20Y%20TRIGGERS.sql)

The final model should correspond to the implemented PostgreSQL schema.

### Demo

- [Team repository – TestDefinitivo](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/tree/TestDefinitivo)
- [Public application demonstration](https://francesbran23.github.io/PublicMunicipalWorks_DWH/)
- [Smart Map](https://francesbran23.github.io/PublicMunicipalWorks_DWH/mapa/)

The complete team video demonstration should be added here when published:

**YouTube demonstration:** Pending link.

The video should explain the system architecture, database, warehouse, implemented improvements, and verification process.

### Additional activities

Additional activities, such as the SQL injection laboratory and data cube implementation, should be linked here if completed and supported by evidence.

### Evidence for Partial 3

| Improvement | Implementation evidence | Verification |
|---|---|---|
| Financial and physical dashboard | [Carapia's report](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/CARAPIA_MEJORAS_IMPLEMENTADAS.md) | Dashboard and analytical results |
| Citizen observations and tracking | [Taylin's report](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/TAYLIN_MEJORAS_IMPLEMENTADAS.md) | Observation registration and status |
| Budget analysis and filters | [Yerai's report](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/YERAI_MEJORAS_IMPLEMENTADAS.md) | Filtered results and anomaly detection |

[Open Partial 3 screenshots](https://github.com/Francesbran23/DB-Coursework-2027-1/tree/entrega/proyectos/3CV4/BureauProject/docs/img)

---

## Contributions and credits

| Team member | Contributions | Evidence |
|---|---|---|
| Carapia | Operational dashboard, financial and physical progress indicators, report exports, and geographical visualization improvements. | [Implementation report](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/CARAPIA_MEJORAS_IMPLEMENTADAS.md) |
| Taylin | Citizen observations, feedback tracking, role-based access improvements, and performance monitoring. | [Implementation report](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/TAYLIN_MEJORAS_IMPLEMENTADAS.md) |
| Yerai | Budget-versus-expenditure monitoring, regional and date filters, and anomaly detection integration. | [Implementation report](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/YERAI_MEJORAS_IMPLEMENTADAS.md) |

### Credits

The original project and research were developed by:

- Uriel González Casiano.
- Marco Tulio Maldonado Mejía.
- Gabriel Hurtado Avilés.

Institution: Escuela Superior de Cómputo, Instituto Politécnico Nacional.

The project is based on the original [PublicMunicipalWorks_DWH repository](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH).

Additional credit is given to the original software authors, the OpenStreetMap project, and the other data and software sources documented in the repository.

The project is distributed under the [MIT License](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/TestDefinitivo/LICENSE.md).

### Generative AI disclosure

Generative AI tools were used as assistance during documentation preparation and organization. The implementation, database configuration, testing, and verification should be attributed to the team members responsible for each contribution.

---

**Course:** Database Course 2027-1  
**Group:** 3CV4  
**Project:** PublicMunicipalWorks_DWH  
**Repository:** [Francesbran23/PublicMunicipalWorks_DWH](https://github.com/Francesbran23/PublicMunicipalWorks_DWH)
