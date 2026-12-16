# Assigned Project — Seismic Data Warehouse (`DWSismos`)

- **Group:** `3CV2`
- **Team:** `SegurosAuto-ESCOM`
- **Members:**
  - Ávalos Hernández Joshua Jasiel (`JoshuaAvalos06`)
  - Bravo Mina Liam Valapai (`l14mbr4v0`)
  - Navarro Domínguez Antonio (`A7LAS-1`)
- **Base Repository:** https://github.com/gabrielhuav/DWSismos
- **Database Domain:** Dimensional Data Warehouse (Star Schema) fed with public seismic records from Mexico's National Seismological Service (SSN), designed for analytical OLAP queries by date, epicentral location, and magnitude classification.

---

## Partial 1

### 1. Original Article & Assigned Repository

- **Original Article:** *Cuando México tiembla: la historia contada por los datos* — J. M. Villa Vargas, G. Hurtado Avilés, and J. A. Climent Hernández (UAM Azcapotzalco, [Azcatl](https://azcatl.azc.uam.mx/index.php/azcatl/article/view/75/110)).
- **Reviewed Repository:** [`gabrielhuav/Seismic_Data_Geosciences`](https://github.com/gabrielhuav/Seismic_Data_Geosciences) (branch `principal`, commit `61bdf734d72bef9e43b2efb8d6c7c472b3b6576f`).

### 2. Partial 1 Captures (Assigned Project)

1. **Original article identification:**

![Original article with title, authors, and source](docs/img/parcial-1/01-articulo-original.png)

2. **Original repository and reviewed revision:**

![Original repository and reviewed revision](docs/img/parcial-1/02-repositorio-revision.png)

3. **Downloaded local project folder:**

![Downloaded local project folder](docs/img/parcial-1/03-carpeta-descargada.png)

4. **Source, data, or schema analysis:**

![Source, data, or schema analysis](docs/img/parcial-1/04-fuente-datos-esquema.png)

---

## Partial 2

### 1. Local Static Environment & Loaded Dataset

To verify analytical queries and schema behavior locally, the `DWSismos` repository was deployed using Docker containers and PostgreSQL (`datawarehouse` instance mapped to local port `5433:5432`) with the SSN historical dataset preloaded and served through the local web visualization interface (`http://localhost/vista.html`).

![DWSismos Local Deployment](docs/img/parcial-2/dwsismos-local.png)

### 2. Star Schema vs. Normal Forms Analysis

- **Detailed Analysis Document:** [`docs/almacen-y-formas-normales.md`](docs/almacen-y-formas-normales.md)

The assigned warehouse follows a **Star Schema** (*esquema estrella*) combining a normalized central fact table with intentionally denormalized dimension tables (`2FN`) to optimize read-heavy analytical aggregations:

| Warehouse Component | Granularity / Role | Normal Form | Preserved Transitive Dependency | Analytical Benefit in OLAP |
| :--- | :--- | :---: | :--- | :--- |
| **Fact Table (`HECHOS_SISMOS`)** | Individual seismic event with numeric metrics (`magnitud`, `profundidad_km`, `latitud`, `longitud`) and dimension keys. | **3FN / BCNF** | None (non-key attributes are event-specific measures). | Keeps the central table compact and numeric for fast scans and aggregations (`COUNT`, `AVG`, `MAX`, `MIN`). |
| **Time Dimension (`DIM_TIEMPO`)** | Calendar date with precomputed hierarchies (`id_tiempo`, `fecha`, `dia`, `mes`, `nombre_mes`, `trimestre`, `anio`). | **2FN** | $\text{id\_tiempo} \to \text{fecha} \to \text{mes} \to \text{trimestre} \to \text{anio}$ and $\text{mes} \to \text{nombre\_mes}$. | Eliminates runtime date-extraction functions and extra joins when grouping earthquakes by year, quarter, or month. |
| **Location Dimension (`DIM_UBICACION`)** | Epicentral geographic reference (`id_ubicacion`, `referencia_localidad`, `municipio`, `estado`, `region_sismica`). | **2FN** | $\text{id\_ubicacion} \to \text{municipio} \to \text{estado} \to \text{region\_sismica}$. | Enables filtering and grouping millions of seismic events by state or tectonic region with a single `JOIN` instead of a 3-to-4-table snowflake chain. |
| **Magnitude Dimension (`DIM_MAGNITUD`)** | Seismic intensity classification (`id_magnitud`, `tipo_magnitud`, `rango_intensidad`, `categoria_percepcion`). | **2FN** | $\text{id\_magnitud} \to \text{rango\_intensidad} \to \text{categoria\_percepcion}$. | Speeds up severity reports (light, moderate, strong, major) without evaluating `CASE` expressions on every query. |

**Key Design Trade-off (OLAP vs. OLTP):**  
Denormalization is advantageous in `DWSismos` because workloads are read-mostly analytical scans updated only during controlled ETL windows. Conversely, applying denormalization to our transactional **Auto Insurance System** (`SegurosAuto-ESCOM`) would introduce **update anomalies** across concurrent transactions, **loss of catalog entities** (`CODIGO_POSTAL`, `CATALOGO_MODELO`) upon deletion of child records, and **row-level write lock contention**.

### 3. Proposed Schema Improvements

To strengthen data integrity and analytical coverage without sacrificing star-schema query speed, the team documented three structural improvements on `DWSismos`:

1. **Explicit Foreign Key & Domain Constraints:** Enforce `FOREIGN KEY` constraints from `HECHOS_SISMOS` (`id_tiempo`, `id_ubicacion`, `id_magnitud`) to their respective dimensions alongside `CHECK` constraints on valid magnitude ranges and geographic coordinates to prevent orphan facts during ETL loads.
2. **Mainshock–Aftershock Linkage (`id_sismo_principal`):** Add a nullable self-referencing attribute on `HECHOS_SISMOS` to associate seismic aftershocks (*réplicas*) with their primary earthquake event.
3. **Infrastructure & Shelter Impact Tracking:** Extend analytical coverage to correlate high-magnitude events with affected critical infrastructure and active civil-protection shelters (*albergues*) by state and municipality.

### 4. Relational Algebra (`RelaX`) & Equivalent SQL Queries

Three representative analytical queries over `HECHOS_SISMOS`, `DIM_TIEMPO`, and `DIM_UBICACION` were modeled in `RelaX` and verified in SQL:

#### Query 1 — Strong Earthquakes ($\ge 6.0$) in Oaxaca (Selection, Projection & Natural Joins)
- **Business Question:** Which strong earthquakes (magnitude $\ge 6.0$) occurred in the state of Oaxaca, showing date, magnitude, depth (km), and locality reference?
- **Relational Algebra (`RelaX`):**
  ```text
  π fecha, magnitud, profundidad_km, referencia_localidad (
    (σ magnitud >= 6.0 (HECHOS_SISMOS) ⋈ σ estado = 'Oaxaca' (DIM_UBICACION)) ⋈ DIM_TIEMPO
  )
  ```
- **Equivalent SQL:**
  ```sql
  SELECT t.fecha, h.magnitud, h.profundidad_km, u.referencia_localidad
  FROM hechos_sismos h
  JOIN dim_ubicacion u ON h.id_ubicacion = u.id_ubicacion
  JOIN dim_tiempo t ON h.id_tiempo = t.id_tiempo
  WHERE h.magnitud >= 6.0
    AND u.estado = 'Oaxaca';
  ```

![RelaX Query 1 - Strong Earthquakes in Oaxaca](docs/img/parcial-2/dwsismos-arbol-1.png)

#### Query 2 — Earthquake Count and Maximum Magnitude by State in 2024 (Aggregation & Grouping $\gamma$)
- **Business Question:** How many earthquakes occurred and what was the maximum recorded magnitude per state during the year 2024?
- **Relational Algebra (`RelaX`):**
  ```text
  γ estado; count(id_sismo)->total_sismos, max(magnitud)->magnitud_max (
    (HECHOS_SISMOS ⋈ σ anio = 2024 (DIM_TIEMPO)) ⋈ DIM_UBICACION
  )
  ```
- **Equivalent SQL:**
  ```sql
  SELECT u.estado,
         COUNT(h.id_sismo) AS total_sismos,
         MAX(h.magnitud) AS magnitud_max
  FROM hechos_sismos h
  JOIN dim_tiempo t ON h.id_tiempo = t.id_tiempo
  JOIN dim_ubicacion u ON h.id_ubicacion = u.id_ubicacion
  WHERE t.anio = 2024
  GROUP BY u.estado;
  ```

![RelaX Query 2 - Count and Max Magnitude by State in 2024](docs/img/parcial-2/dwsismos-arbol-2.png)

#### Query 3 — States Without Major Earthquakes ($\ge 7.0$) (Set Difference $-$)
- **Business Question:** Which states registered in the location dimension have not recorded any major earthquake of magnitude $\ge 7.0$?
- **Relational Algebra (`RelaX`):**
  ```text
  π estado (DIM_UBICACION) - π estado (σ magnitud >= 7.0 (HECHOS_SISMOS) ⋈ DIM_UBICACION)
  ```
- **Equivalent SQL:**
  ```sql
  SELECT DISTINCT estado FROM dim_ubicacion
  EXCEPT
  SELECT DISTINCT u.estado
  FROM hechos_sismos h
  JOIN dim_ubicacion u ON h.id_ubicacion = u.id_ubicacion
  WHERE h.magnitud >= 7.0;
  ```

![RelaX Query 3 - States Without Major Earthquakes](docs/img/parcial-2/dwsismos-arbol-3.png)