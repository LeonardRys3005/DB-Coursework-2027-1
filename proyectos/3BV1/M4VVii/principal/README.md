# Assigned project · Seismic Data Visualization System (`DWSismos`)

<!-- Portfolio documentation for the assigned project (Practices 2, 3, and 5). -->

## Run and verify

- **Tested environment.** PostgreSQL 17 inside Docker (`seismic-data-visualization-system-db-1`), Python / Node web stack from [`M4VVii/Seismic-Data-Visualization-System`](https://github.com/M4VVii/Seismic-Data-Visualization-System), exposed on local PostgreSQL port `5432` (mapped to `5434` on host to avoid collision with `pg_mlops`).
- **Setup.**
  ```bash
  # 1. Clone team fork and start containers
  git clone https://github.com/M4VVii/Seismic-Data-Visualization-System.git
  cd Seismic-Data-Visualization-System
  docker compose up -d

  # 2. Verify loaded seismic records in DWSismos
  docker exec -it seismic-data-visualization-system-db-1 psql -U postgres -d DWSismos -c "\dt"

  # 3. Run referential integrity audit & isolated FK migration test (from M4VVii/bd-practices)
  psql -h localhost -p 5434 -U postgres -d DWSismos_copia -f integridad-almacen.sql
  ```
- **Submitted revision.** Team fork [`M4VVii/Seismic-Data-Visualization-System`](https://github.com/M4VVii/Seismic-Data-Visualization-System) (forked from [`gabrielhuav/Seismic-Data-Visualization-System`](https://github.com/gabrielhuav/Seismic-Data-Visualization-System)) · Audit & improvement scripts in [`M4VVii/bd-practices` (`practica4-5`)](https://github.com/M4VVii/bd-practices/tree/practica4-5/P4-5/practica5).
- **Public demo.** [Upstream GitHub Pages](https://gabrielhuav.github.io/Seismic-Data-Visualization-System/). Database-backed queries and schema modifications require running the local Docker PostgreSQL container.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Cloned from team fork [`M4VVii/Seismic-Data-Visualization-System`](https://github.com/M4VVii/Seismic-Data-Visualization-System) (upstream [`gabrielhuav/Seismic-Data-Visualization-System`](https://github.com/gabrielhuav/Seismic-Data-Visualization-System)) and deployed locally via Docker Compose (`levantamiento.md` in [`practica2`](https://github.com/M4VVii/bd-practices/tree/practica2/proyecto-asignado)).
- **Original reading.**
  - **APA 7 Citation:** Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. *AZCATL Revista de Divulgación de la Ciencia, la Ingeniería e Innovación*, 4(6), 28–33. https://doi.org/10.24275/AZC2026E1004
  - **Summary:** Addresses the challenge of transforming raw, multi-decade seismic catalogs from Mexico's National Seismological Service (SSN) into an accessible analytical system. The authors model over 319,000 seismic events in a dimensional star schema (`DWSismos`) enabling spatiotemporal filtering by date, state/region, magnitude, and focal depth.
- **Reconstructed model.** [Reverse-engineered EER model & schema correspondence (`practica2` & `practica3`)](https://github.com/M4VVii/bd-practices/tree/practica3/P3/proyecto-asignado).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors, and DOI (`10.24275/AZC2026E1004`) in *AZCATL* (2026) |
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Team fork [`M4VVii/Seismic-Data-Visualization-System`](https://github.com/M4VVii/Seismic-Data-Visualization-System) and upstream commit revision |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Local Docker container (`seismic-data-visualization-system-db-1`) and repository files |
| [Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Star-schema DDL tables and SSN seismic catalog loaded in PostgreSQL |

## Partial 2

- **Updated article.** Comparative synthesis of all three course papers (Villa Vargas et al., 2026; Velázquez Arrieta et al., in press; González Casiano et al., in press) documented in [`resumenes.pdf` (`practica2`)](https://github.com/M4VVii/bd-practices/tree/practica2/articulos), contrasting dimensional warehouse design across seismic, hydrological, and municipal public works domains.
- **Local clones.** Cloned from [`M4VVii/Seismic-Data-Visualization-System`](https://github.com/M4VVii/Seismic-Data-Visualization-System) and verified on `M4VVii`'s workstation (`clon-M4VVii.png`), including an isolated database copy (`DWSismos_copia`) for non-destructive DDL testing.
- **Relational algebra and SQL.** Analytical queries formulated over the star schema (`hechos_sismos` joined with temporal, geographic, and magnitude dimensions):
  1. **Query 1 — High-magnitude earthquakes ($M \ge 6.0$) with location and year:**
     - *Relational Algebra:* $\pi_{\text{anio}, \text{estado}, \text{magnitud}, \text{profundidad}} \left( \sigma_{\text{magnitud} \ge 6.0} (\text{HechosSismos} \bowtie \text{DimTiempo} \bowtie \text{DimUbicacion}) \right)$
     - *Operator Tree:* $\pi_{\text{anio, estado, magnitud, profundidad}} \rightarrow \sigma_{\text{magnitud} \ge 6.0} \rightarrow \bowtie_{\text{id\_ubicacion}} (\bowtie_{\text{id\_tiempo}}(\text{HechosSismos}, \text{DimTiempo}), \text{DimUbicacion})$
     - *Runnable SQL:*
       ```sql
       SELECT t.anio, u.estado, h.magnitud, h.profundidad
       FROM hechos_sismos h
       JOIN dim_tiempo t ON h.id_tiempo = t.id_tiempo
       JOIN dim_ubicacion u ON h.id_ubicacion = u.id_ubicacion
       WHERE h.magnitud >= 6.0
       ORDER BY h.magnitud DESC
       LIMIT 10;
       ```
  2. **Query 2 — Total seismic event count and average magnitude per state:**
     - *Relational Algebra:* ${}_{\text{estado}}\mathcal{G}_{\text{COUNT}(\text{id\_sismo}),\, \text{AVG}(\text{magnitud})} (\text{HechosSismos} \bowtie \text{DimUbicacion})$
     - *Operator Tree:* ${}_{\text{estado}}\mathcal{G}_{\text{COUNT, AVG}} \rightarrow \bowtie_{\text{id\_ubicacion}}(\text{HechosSismos}, \text{DimUbicacion})$
     - *Runnable SQL:*
       ```sql
       SELECT u.estado, COUNT(*) AS total_sismos, ROUND(AVG(h.magnitud)::numeric, 2) AS magnitud_promedio
       FROM hechos_sismos h
       JOIN dim_ubicacion u ON h.id_ubicacion = u.id_ubicacion
       GROUP BY u.estado
       ORDER BY total_sismos DESC
       LIMIT 10;
       ```
  3. **Query 3 — Deep-focus earthquakes ($\text{profundidad} > 100\text{ km}$) in Oaxaca or Guerrero:**
     - *Relational Algebra:* $\pi_{\text{fecha}, \text{estado}, \text{magnitud}, \text{profundidad}} \left( \sigma_{\text{profundidad} > 100 \land (\text{estado} = \text{'Oaxaca'} \lor \text{estado} = \text{'Guerrero'})} (\text{HechosSismos} \bowtie \text{DimTiempo} \bowtie \text{DimUbicacion}) \right)$
     - *Operator Tree:* $\pi_{\text{fecha, estado, magnitud, profundidad}} \rightarrow \sigma_{\text{profundidad} > 100 \land \text{estado} \in \{\text{'Oaxaca'}, \text{'Guerrero'}\}} \rightarrow \bowtie_{\text{id\_ubicacion}} (\bowtie_{\text{id\_tiempo}}(\text{HechosSismos}, \text{DimTiempo}), \text{DimUbicacion})$
     - *Runnable SQL:*
       ```sql
       SELECT t.fecha, u.estado, h.magnitud, h.profundidad
       FROM hechos_sismos h
       JOIN dim_tiempo t ON h.id_tiempo = t.id_tiempo
       JOIN dim_ubicacion u ON h.id_ubicacion = u.id_ubicacion
       WHERE h.profundidad > 100
         AND u.estado IN ('Oaxaca', 'Guerrero')
       ORDER BY h.profundidad DESC
       LIMIT 10;
       ```
- **Relational model or normalization.** Documented in [`comparacion-eer-relacional.pdf` (`practica3`)](https://github.com/M4VVii/bd-practices/tree/practica3/P3/proyecto-asignado) and [`comparativa_dwsismos_vs_mlops.md` (`practica4-5`)](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica5/docs-p5/comparativa_dwsismos_vs_mlops.md). Dimension tables are intentionally denormalized to **2NF** (retaining transitive dependencies such as `municipio` $\rightarrow$ `estado` $\rightarrow$ `region` and `dia` $\rightarrow$ `mes` $\rightarrow$ `trimestre` $\rightarrow$ `anio`) to eliminate multi-level joins during OLAP slice-and-dice aggregations.
- **Proposed improvements.**
  1. **ML Seismic Anomaly & Aftershock Sequence Scoring (`cambio-M4VVii.sql`):** Adds an `anomalia_sismica` / model-inference table linked to seismic facts to store anomaly scores, model version, and timestamp.
  2. **Explicit Referential Integrity Enforcement (`integridad-almacen.sql`):** Audits the fact table (`336,564` rows) for orphan dimension keys and materializes explicit `FOREIGN KEY` constraints (`ON DELETE RESTRICT`) to prevent accidental dimension deletion.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | Comparative literature synthesis across the course's warehouse papers |
| [Repository cloned by M4VVii](docs/img/parcial-2/clon-M4VVii.png) | Local clone of `M4VVii/Seismic-Data-Visualization-System` and `DWSismos_copia` running on `M4VVii`'s machine |
| [Relational algebra query and result](docs/img/parcial-2/consulta-01.png) | Executed analytical SQL query and aggregated seismic results |
| [Relational model or normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | Star-schema denormalization analysis (2NF dimensions vs. 3NF OLTP) |

## Partial 3

- **Implementation.**
  - **Improvement 1 (Warehouse Referential Integrity Audit & FK Enforcement):** Implemented in [`integridad-almacen.sql`](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica5/sql-p5/integridad-almacen.sql) and documented in [`integridad-almacen.md`](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica5/docs-p5/integridad-almacen.md).
  - **Improvement 2 (ML Anomaly Prediction Extension):** Schema DDL implemented in [`cambio-M4VVii.sql`](https://github.com/M4VVii/bd-practices/tree/practica3/P3/proyecto-asignado/cambios/cambio-M4VVii.sql).
- **Verification.**
  - **Before:** `DWSismos` omitted declarative `FOREIGN KEY` constraints between the fact table (`336,564` records) and dimension tables to prioritize bulk ETL speed, allowing potential orphan inserts or parent dimension deletions.
  - **After:** Orphan-check queries confirmed `0` unmatched keys across all dimensions; applying `ALTER TABLE ... ADD CONSTRAINT fk_... FOREIGN KEY (...) REFERENCES ... ON DELETE RESTRICT` on `DWSismos_copia` succeeded cleanly and blocked invalid dimension deletions (`ERROR: update or delete on table ... violates foreign key constraint`).
- **Final models.** Star schema extended with explicit `FOREIGN KEY` constraints and ML anomaly scoring table (`cambio-M4VVii.sql`).
- **Demo.** [Submitted fork `M4VVii/Seismic-Data-Visualization-System`](https://github.com/M4VVii/Seismic-Data-Visualization-System) *(YouTube demo video not included; coursework scope covered through Practice 5.1).*

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| Warehouse referential integrity & ML anomaly schema | [`integridad-almacen.sql`](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica5/sql-p5/integridad-almacen.sql) & [`cambio-M4VVii.sql`](https://github.com/M4VVii/bd-practices/tree/practica3/P3/proyecto-asignado/cambios/cambio-M4VVii.sql) | [Result of the improvement](docs/img/parcial-3/mejora-01.png) | [Before-and-after verification](https://github.com/M4VVii/bd-practices/blob/practica4-5/P4-5/practica5/docs-p5/integridad-almacen.md) |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Adrian Valencia Villanueva | Partials 1–3: Local Docker deployment (`M4VVii/Seismic-Data-Visualization-System`), star-schema reverse engineering, relational algebra & normalization analysis, ML schema proposal, and `DWSismos` referential integrity audit | [`M4VVii/bd-practices` commits](https://github.com/M4VVii/bd-practices/commits/practica4-5) |

- **Original project & data credits:** Upstream system created by [Gabriel Hurtado Avilés (`gabrielhuav`)](https://github.com/gabrielhuav/Seismic-Data-Visualization-System) using public seismic catalog data from the **Servicio Sismológico Nacional (SSN - UNAM)**, as documented in Villa Vargas et al. (2026).
- **Generative AI disclosure:** Generative AI tools (Claude and Gemini) were used to help structure Markdown tables, formalize relational algebra notation, and review SQL audit scripts; all queries and schema changes were executed and validated locally on PostgreSQL 17.
