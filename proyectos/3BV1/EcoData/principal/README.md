# Assigned project · Municipal Public Works Data Warehouse

[Back to the team portfolio](../README.md)

## Partial 1

**Original article.** González Casiano, U., Maldonado Mejía, M. T., & Hurtado Avilés, G. (2026). *A Dimensional Data Warehouse for Geospatial Monitoring of Municipal Public Works, with an Evolution Path Toward a Lakehouse Architecture.* Version sent to the ICOKG 2026 committee. Source: <https://github.com/gabrielhuav/PublicMunicipalWorks_DWH>

**Revision reviewed:** commit [`59a0f9d`](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH/tree/59a0f9d) of the original repository (2026-09-02), forked as <https://github.com/lisie02/PublicMunicipalWorks_DWH>.

**Problem and data.** The municipality of Temascaltepec needs to monitor public works (budget, physical and financial progress, delays) by community and month, and keep photographic and PDF evidence linked to each work. The repository builds an operational schema and a star-schema warehouse (`warehouse.fact_obra_mensual` with time, region and work dimensions, among others) and fills it with **synthetic** data (seed 42): 1,247 works, 55 communities and 29,928 work-month rows.

| Original article | Repository and revision | Downloaded folder | Schema in the repository |
| --- | --- | --- | --- |
| ![](docs/img/parcial-1/01-articulo-original.png)<br>Original article (ICOKG version, `Paper_37_1.pdf`) with title and authors | ![](docs/img/parcial-1/02-repositorio-revision.png)<br>Original repository at revision `59a0f9d` | ![](docs/img/parcial-1/03-carpeta-descargada.png)<br>Downloaded folder `Desktop\PublicMunicipalWorks_DWH` opened locally | ![](docs/img/parcial-1/04-fuente-datos-esquema.png)<br>Extended model of the schema |

## Partial 2

### Updated manuscript

González Casiano, U., Maldonado Mejía, M. T., & Hurtado Avilés, G. (2026). A Dimensional Data Warehouse for Geospatial Monitoring of Municipal Public Works, with an Evolution Path Toward a Lakehouse Architecture. *International Journal of Combinatorial Optimization Problems and Informatics, 18*(1), 17–25. File [`paper/ijcopi/Paper37_IJCOPI_v0_fiel.pdf`](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH/blob/7ecb6ea/paper/ijcopi/Paper37_IJCOPI_v0_fiel.pdf) at commit [`7ecb6ea`](https://github.com/gabrielhuav/PublicMunicipalWorks_DWH/tree/7ecb6ea) (2026-10-17).

**What changed from the original reading (`59a0f9d` → `7ecb6ea`):** the article moved from the ICOKG 2026 conference version to the IJCOPI journal version, and the ICOKG presentations were added. In the code, the changes are in the public map (fallback basemap when a tile provider fails, work photos that always load, thumbnails, English/Spanish interface). **The warehouse DDL (`db/`) and the data generator did not change**, so the queries below are valid for both versions (`git diff --stat 59a0f9d 7ecb6ea -- db scripts/generate_synthetic_data.py` is empty).

### Relational algebra (checked in RelaX)

RelaX group with the two dimensions used: [`docs/relax-obras-dwh.txt`](docs/relax-obras-dwh.txt) (generated from the rebuilt warehouse). SQL: [`docs/sql/consultas-algebra.sql`](docs/sql/consultas-algebra.sql).

| # | Question | Relational algebra | Main operator | Result |
| --- | --- | --- | --- | --- |
| Q1 | Which works in the *Ejecución* stage are inactive? | `π obra_id, nombre_obra (σ etapa_nombre = 'Ejecución' ∧ estado_nombre = 'Inactiva' (dim_obra))` | σ selection | 30 rows |
| Q2 | Which communities appear in the region dimension? | `π comunidad (dim_region)` | π projection | 55 rows (from 330 region rows; π removes duplicates) |
| Q3 | Which works are in the community *El Cerrito*, and in which neighborhood? | `π obra_id, nombre_obra, barrio (σ comunidad = 'El Cerrito' (dim_obra ⋈ dim_obra.region_key = dim_region.region_key dim_region))` | ⋈ join | 26 rows (matches the 26 works of El Cerrito in query A1 of the warehouse report) |

| Q1 · selection | Q2 · projection | Q3 · join |
| --- | --- | --- |
| ![](docs/img/parcial-2/consulta-01.png) | ![](docs/img/parcial-2/consulta-02.png) | ![](docs/img/parcial-2/consulta-03.png) |

### Normalization of the dimensions

| Table | Key | Dependencies kept | Normal form | Reason |
| --- | --- | --- | --- | --- |
| `dim_obra` | `obra_key` (surrogate, SCD Type 2) | `obra_key → obra_id, nombre_obra, etapa, etapa_nombre, estado, estado_nombre, region_key, …`; also `etapa → etapa_nombre` and `estado → estado_nombre` | **2NF, not 3NF** (transitive dependencies through `etapa` and `estado`) | Deliberate denormalization of the star schema: the readable label travels with the work so reports do not need extra joins, and the label set is small and stable |
| `dim_region` | `region_key` (surrogate, SCD Type 2) | `region_key → region_id, comunidad, barrio, colonia`; among current rows (`es_actual`), `region_id` is also a candidate key | **3NF** for the current version | `comunidad` repeats for each neighborhood (330 rows, 55 communities): the community level is kept in the same dimension to roll up without another table |
| `fact_obra_mensual` | (`obra_key`, `tiempo_key`) | measures depend on the whole key (one row per work and month) | **3NF** | Grain: one row per work per month |

Relational model of the assigned project: ![Relational model](docs/img/parcial-2/modelo-o-normalizacion.png)

Analysis from earlier practices: [`proyecto-asignado/analisis-del-esquema.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/proyecto-asignado/analisis-del-esquema.md) · [`proyecto-asignado/comparacion-eer-relacional.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/proyecto-asignado/comparacion-eer-relacional.md)

### Local clone and updated manuscript

| Updated manuscript | Clone on lisie02's PC |
| --- | --- |
| ![](docs/img/parcial-2/01-articulo-actualizado.png)<br>IJCOPI version of the article | ![](docs/img/parcial-2/clon-lisie02.png)<br>Clone opened on the computer of Lis Rosaura Suárez Mendoza (@lisie02) |

### Proposed improvements

Each issue states the limitation, the proposed change and the test:

- [#3 Intelligent prediction of delays in public works](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/issues/3)
- [#5 Visual verification of progress through photographs](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/issues/5)
- [#6 Integrity control and recovery of digital evidence](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/issues/6)

Status in Partial 3: #6 is implemented and tested in the fork (see below). #3 and #5 remain documented proposals.

## Partial 3

**Finding used as the basis for an improvement.** Rebuilding the warehouse with the original generator reproduces every structural figure of the article (1,247 works, 55 communities, $127,400,000, 29,928 rows, 2,156 proposals, 8,723 votes), but the anomaly counts differ (C1 500 vs 519, C2 2,697 vs 2,481, C3 29 vs 24). The generator does not pin its Faker version and samples from lists read without `ORDER BY`, so the synthetic population depends on the environment.

**Change implemented in this delivery:** the Faker version is pinned (`almacen/requirements.txt`) and the build runs in a fixed container, so two rebuilds give identical results (500 / 2,697 / 29). Where it is: [`practica9-12/almacen/`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/almacen); how to run it:

```bash
docker compose --profile almacen up --abort-on-container-exit --exit-code-from almacen-runner almacen-db almacen-runner
```

Output: [`evidencias/3.4-almacen.txt`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/evidencias/3.4-almacen.txt).

### Improvement implemented: #6 evidence integrity with hash

**Limitation.** Photos and PDFs live in object storage (Cloudflare R2) while their references live in `public.imagenes_informe`; the two writes are not one transaction. The original schema stores no hash, status or verification history, so a missing, altered, half-uploaded or orphan file cannot be detected from the database.

**Change.** [`db/mejoras/integridad-evidencias/`](https://github.com/lisie02/publicmunicipalworks_dwh/tree/TestDefinitivo/db/mejoras/integridad-evidencias) in the fork adds:

- `hash_sha256`, `estado_verificacion` and `fecha_verificacion` to `imagenes_informe`;
- `inventario_almacenamiento` (bucket listing: path, hash, size) and `verificacion_evidencia` (history with verifier from `personal`, both hashes and suggested action);
- `warehouse.verificar_evidencias()`, which classifies every file as verified, missing, altered, incomplete or orphan;
- `warehouse.v_alertas_evidencia`, which names the work, report and file of each problem.

**Before and after.** The test seeds 5 report photos and a bucket listing with 4 known problems.

| | Before (original schema) | After (with the improvement) |
| --- | --- | --- |
| Control columns in `imagenes_informe` | none | hash, status, date |
| Verification objects | 0 | 3 |
| Problems detected | 0 of 4 | 4 of 4, with work, report and file |
| Verification history | none | 6 rows with verifier and action |

The script ends with an automatic check that fails if the counts differ. Output: [`evidencia_prueba.txt`](https://github.com/lisie02/publicmunicipalworks_dwh/tree/TestDefinitivo/db/mejoras/integridad-evidencias/evidencia_prueba.txt).

| ![](docs/img/parcial-3/mejora-01.png)<br>Test run: alerts and final check after applying improvement #6 |
| --- |

