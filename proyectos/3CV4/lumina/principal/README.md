# Assigned project · Seismic data (Sismos)

Partial 1 used the dimensional warehouse
[`gabrielhuav/DWSismos`](https://github.com/gabrielhuav/DWSismos) (PHP, Docker, PostgreSQL). From
Partial 2 onward we used the updated repository
[`gabrielhuav/Seismic_Data_Geosciences`](https://github.com/gabrielhuav/Seismic_Data_Geosciences),
a browser observatory with 287,936 records from four catalogues. Partial 3 implements our two
proposed improvements on that repository.

## Run and verify

- **Tested environment.** Node.js 22 for the tests and the evidence script. Python 3.11 for the local
  web server and the SQL rebuild. Any recent Chromium or Firefox for the browser page. No DBMS server
  is needed: the observatory runs SQLite in the browser (`sql.js`).
- **Setup.**
  ```bash
  git clone https://github.com/FORK_OWNER/Seismic_Data_Geosciences.git
  cd Seismic_Data_Geosciences
  git checkout p3-mejoras                         # submitted tag
  node tests/test_magnitude_standardization.cjs    # improvement 1
  node tests/test_sequence_hypocentral.cjs         # improvement 2
  node tests/test_sequence_nearest_parent.cjs      # upstream test, still passes
  node scripts/mejoras_evidence.cjs 4.5            # before/after evidence -> outputs/mejoras/
  python -m http.server 8787 --bind 127.0.0.1 --directory system/dist
  # open http://127.0.0.1:8787/sequences/mejoras.html
  ```
- **Submitted revision.** [Fork at tag `p3-mejoras`](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/tree/p3-mejoras),
  based on upstream commit [`61bdf73`](https://github.com/gabrielhuav/Seismic_Data_Geosciences/commit/61bdf73).
- **Public demo.** Upstream [live observatory](https://gabrielhuav.github.io/Seismic_Data_Geosciences/).
  The improvements page runs locally with the commands above.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Original repository [`gabrielhuav/DWSismos`](https://github.com/gabrielhuav/DWSismos) (now redirects to `gabrielhuav/Seismic-Data-Visualization-System`), revision [`8569667`](https://github.com/gabrielhuav/DWSismos/tree/8569667).
  Our fork, [`Monse-Teran/Seismic-Data-Visualization-System`](https://github.com/Monse-Teran/Seismic-Data-Visualization-System),
  records its working commit [`8569667`](https://github.com/Monse-Teran/Seismic-Data-Visualization-System/commit/8569667)
  and a [local setup report](https://github.com/Monse-Teran/Seismic-Data-Visualization-System/blob/main/levantamiento.md).
  [Landing page](https://monse-teran.github.io/Seismic-Data-Visualization-System/).
- **Original reading.** Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando
  México tiembla: la historia contada por los datos. *AZCATL Revista de Divulgación en Ciencias, Ingeniería
  e Innovación, 4*(6), 28–33. https://doi.org/10.24275/AZC2026E1004
  The system processes historical earthquake records from the SSN and joins them with INEGI
  demographic and economic data in a star schema. The goal is to relate earthquake magnitude to the
  population and economy of the affected states, to support research, prevention and public decisions.
- **Schema.** One fact table, `fact_impacto_sismos_imputed`, and four dimensions: `dim_sismos`,
  `dim_zonas`, `dim_tiempo` and `dim_economia`. They are loaded by
  [`sql/00…05`](https://github.com/Monse-Teran/Seismic-Data-Visualization-System/tree/main/sql) into
  the PostgreSQL database `datawarehouse`.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| ![Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors and DOI or source |
| ![Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Repository and downloaded commit |
| ![Downloaded folder](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) | Project files on our computer |
| ![Data and schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Repository SQL scripts loaded into PostgreSQL: `\dt`, `\d dim_sismos` and row counts (319,592 earthquakes, 196,576 facts) |
| ![Published landing page](docs/img/parcial-1/landing-almacen-sismos.png) | Our GitHub Pages presentation of the warehouse |

## Partial 2

- **Updated article.** Villa Vargas, J. M., & Hurtado Avilés, G. (2026). *A browser-based seismic data
  observatory for detecting and comparing earthquake sequences across North American catalogues*
  [Manuscript R3, unpublished]. Code and data:
  [`Seismic_Data_Geosciences@61bdf73`](https://github.com/gabrielhuav/Seismic_Data_Geosciences/tree/61bdf73);
  archive https://doi.org/10.5281/zenodo.24361244.
- **What changed since Partial 1.**
  - *Problem:* the first reading related earthquakes to the population and economy of each state. The
    updated article asks a different question: when two agencies report the same earthquake slightly
    differently, do clustering algorithms assign it to a different parent event or family?
  - *Data:* 287,936 observed records from four catalogues (USGS North America 2020–2025, USGS Mexico
    region, NRCan Canada and SSN 1900–2026) plus 60 synthetic catalogues with known families. INEGI
    data is no longer used.
  - *Method:* the PostgreSQL star schema with a PHP backend is replaced by a static web app. It runs
    SQLite in the browser and uses a nearest-parent KD-tree on the sphere with mathematical pruning.
  - *Result:* families and roles (main, associated, isolated) can be compared across catalogues, with
    exhaustive-search checks of the KD-tree.
- **Local clones.** Each team member cloned the updated repository (screenshots below).
- **Relational algebra and SQL.** Tables `records(record_key, catalogue_id, event_id, time, year, mag,
  mag_type, latitude, longitude, depth_km, …)` and `catalogs(catalogue_id, label, provider, snapshot, …)`,
  with `records.catalogue_id → catalogs.catalogue_id`. We checked each expression in RelaX with a sample
  and ran the equivalent SQL on the **full** 287,936-row warehouse with
  [`sql/build_and_query.py`](sql/build_and_query.py). The results are in [`sql/results/`](sql/results/).

| # | Question | Relational algebra | Main operator | Rows |
| --- | --- | --- | --- | ---: |
| 1 | SSN events with magnitude ≥ 7.0 | π record_key, time, year, mag, latitude, longitude (σ catalogue_id = 'ssn-mx-historical' ∧ mag ≥ 7.0 (records)) | π over σ | [88](sql/results/consulta-01.csv) |
| 2 | Events before 1950 with magnitude > 6.5, any catalogue | π catalogue_id, record_key, year, mag, latitude, longitude (σ year < 1950 ∧ mag > 6.5 (records)) | π over σ | [159](sql/results/consulta-02.csv) |
| 3 | Events with magnitude ≥ 7.5 and their source catalogue | π r.record_key, r.year, r.mag, c.catalogue_id, c.label, c.provider (ρ r (σ mag ≥ 7.5 (records)) ⋈ r.catalogue_id = c.catalogue_id ρ c (catalogs)) | π over ⋈ | [61](sql/results/consulta-03.csv) |

  Operator trees: `π ← σ ← records` for queries 1 and 2, and `π ← ⋈ ← (ρ r ← σ ← records, ρ c ← catalogs)`
  for query 3. In query 3 the selection is pushed below the join, so only the 61 rows with M ≥ 7.5 are
  joined instead of all 287,936. The exact SQL is in [`build_and_query.py`](sql/build_and_query.py).

- **Normalization.**
  - *Updated warehouse:* catalogue attributes (label, provider, snapshot, hashes) depend only on
    `catalogue_id`, so they live in `catalogs`, which is in BCNF.
  - In `records`, every attribute depends on `record_key`, and `catalogue_id` is a foreign key. The one
    exception is `year`, which is derived from `time` (time → year). It is kept on purpose to filter by
    period; without it, `records` is in BCNF.
  - *Partial 1 dimensional design:*

  | Table | Dependencies | Normal form | Why it is kept |
  | --- | --- | --- | --- |
  | `dim_sismos` | id_sismo → estado → nombre_estado | 2NF (transitive) | Denormalized on purpose so star queries filter by state name without another join |
  | `dim_tiempo` | id_tiempo → fecha → anio, mes, dia; mes → trimestre | 2NF (transitive) | Calendar hierarchy for roll-up and drill-down (year → quarter → month) |
  | `dim_zonas` | id_zonas → entidad, nom_ent, pobtot…; entidad → id_zonas | BCNF if `entidad` is unique | Both keys are candidate keys |
  | `dim_economia` | id_economia → all attributes | 3NF / BCNF | — |
  | `fact_impacto_sismos_imputed` | (id_sismo, id_zonas, id_economia, id_tiempo) → measures | No primary key declared | We recommend the composite key as the grain of the fact |

- **Proposed improvements.**
  1. *Standardize magnitudes to Mw.* Limitation: `"magnitude_homogenization": false`, so the metric mixes
     mb, ML, Md and Mww. Change: convert to Mw with regional relations for Mexico. Test: family counts
     and role changes before and after, on the same inputs and thresholds.
  2. *Use depth (3D) in the KD-tree.* Limitation: distance is on the surface only, so events directly
     above each other look identical. Change: Cartesian (x, y, z) with depth. Test: the 3D KD-tree must
     equal the exhaustive search; compare families before and after.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| ![Updated manuscript](docs/img/parcial-2/01-articulo-actualizado.png) | Title and version (R3) of the manuscript |
| ![Clone · Monse-Teran](docs/img/parcial-2/Evidencia-Monse.png) | Repository cloned on López Terán Monserrat's computer |
| ![Clone · GITHUB_USER_JENNIFER](docs/img/parcial-2/Evidencia-Jennifer.png) | Repository cloned on Mata López Jennifer's computer |
| ![Clone · GITHUB_USER_JESUS](docs/img/parcial-2/Evidencia-Jesus.png) | Repository cloned on Ramos Padrón Jesús Emmanuel's computer |
| ![Query 1 in RelaX](docs/img/parcial-2/consulta-01.png) | Expression, operator tree and result |
| ![Query 2 in RelaX](docs/img/parcial-2/consulta-02.png) | Expression, operator tree and result on 10 real records (6 match); the full run returns [159 rows](sql/results/consulta-02.csv) |
| ![Query 3 in RelaX](docs/img/parcial-2/consulta-03.png) | Selection pushed below the join, and result |
| ![Normalization analysis](docs/img/parcial-2/modelo-o-normalizacion.png) | Normal forms of the dimensions |

## Partial 3

- **Implementation.** Both improvements are in the fork at tag `p3-mejoras`. The full report is
  [`docs/MEJORAS.md`](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/blob/p3-mejoras/docs/MEJORAS.md).
- **Verification.** The evidence script uses the same frozen inputs and the same frozen thresholds for
  every scenario, so each change is measured in isolation. Results are in
  [`outputs/mejoras/`](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/tree/p3-mejoras/outputs/mejoras).
  The page `system/dist/sequences/mejoras.html` recalculates everything live in the browser.
- **Final models.** The `records`/`catalogs` schema is unchanged. Improvement 1 adds derived row fields
  (`reported_magnitude`, `magnitude_mw_status`, `magnitude_mw_equation`). Improvement 2 reads `depth_km`.
- **Demo.** [YouTube demo](ASSIGNED_YOUTUBE_URL).

### Improvement 1 · Magnitudes standardized to Mw*

`mb`, `Ms`, `Md` and `ML` are converted with the regional relations for Mexico of Sawires et al. (2019,
Table 2). Native Mw types are kept as reported. Values outside a relation's range are not
extrapolated, and types with no relation stay unconverted and flagged.

| Source (M ≥ 4.5) | Converted / native Mw / no type | Families before → after | Roles changed |
| --- | ---: | ---: | ---: |
| SSN Mexico | 0 / 0 / 1,780 | 135 → 135 | 0 |
| USGS Mexico region | 878 / 378 / 0 | 103 → 104 | 24 |
| USGS Alaska | 263 / 292 / 0 | 35 → 36 | 14 |

SSN does not change because its catalogue has no magnitude-type column. That is a finding: the type
must be recorded before SSN can be homogenized.

### Improvement 2 · Focal depth in the KD-tree (3D)

Each event becomes a point `(R − depth)·(cos φ cos λ, cos φ sin λ, sin φ)` in km, and `r` is the
straight-line distance between hypocentres. The default 2D geometry is unchanged.

| Source (M ≥ 4.5) | Families 2D → 3D | Associated 2D → 3D | Roles changed | KD-tree 3D = exhaustive |
| --- | ---: | ---: | ---: | :---: |
| SSN Mexico | 135 → 129 | 581 → 548 | 45 | ✓ |
| USGS Mexico region | 103 → 101 | 405 → 388 | 23 | ✓ |
| USGS Alaska | 35 → 32 | 234 → 228 | 12 | ✓ |

The thresholds were fitted with 2D distances and were not refitted, so these are sensitivity results,
not a new calibration.

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| 1 · Mw standardization | [`magnitude-standardization.js`](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/blob/p3-mejoras/system/dist/sequences/magnitude-standardization.js) · [commit](COMMIT_MEJORA_1_URL) | ![Improvement 1 running](docs/img/parcial-3/mejora-01.png) | [Test](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/blob/p3-mejoras/tests/test_magnitude_standardization.cjs) · [before/after](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/blob/p3-mejoras/outputs/mejoras/evidence_4_5.json) |
| 2 · 3D KD-tree | [`nearest-parent.js`](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/blob/p3-mejoras/system/dist/sequences/nearest-parent.js) · [commit](COMMIT_MEJORA_2_URL) | ![Improvement 2 running](docs/img/parcial-3/mejora-02.png) | [Test](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/blob/p3-mejoras/tests/test_sequence_hypocentral.cjs) · [before/after](https://github.com/FORK_OWNER/Seismic_Data_Geosciences/blob/p3-mejoras/outputs/mejoras/evidence_4_5.json) |

![Full before/after page](docs/img/parcial-3/mejoras-antes-despues.png)

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| López Terán Monserrat | CONTRIBUTION_AND_PARTIAL | [Commits](https://github.com/Monse-Teran/Seismic-Data-Visualization-System/commits) |
| Mata López Jennifer | CONTRIBUTION_AND_PARTIAL | [Commits](CONTRIBUTIONS_URL) |
| Ramos Padrón Jesús Emmanuel | CONTRIBUTION_AND_PARTIAL | [Commits](CONTRIBUTIONS_URL) |

Credits: original system and article by José Manuel Villa Vargas and Gabriel Hurtado Avilés (software
under the MIT licence). Catalogues from USGS ComCat, NRCan/GSC and SSN/UNAM. Mw relations from
Sawires, R., Santoyo, M. A., Peláez, J. A., & Corona Fernández, R. D. (2019), *Scientific Data, 6*, 241,
https://doi.org/10.1038/s41597-019-0234-z.
**Use of generative AI:** we used Claude (Anthropic) to help implement and test the improvements and
to draft this documentation. The team reviewed and ran all code and results.
