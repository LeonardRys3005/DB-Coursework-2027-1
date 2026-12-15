# Assigned project · Water consumption in Mexico City

## Run and verify

- **Original repository.** [Data_Warehouse_static](https://github.com/gabrielhuav/Data_Warehouse_static), archived release [v1.5-icokg2026](https://github.com/gabrielhuav/Data_Warehouse_static/releases/tag/v1.5-icokg2026), commit [c4de86d76106](https://github.com/gabrielhuav/Data_Warehouse_static/tree/c4de86d76106ba6ad37b4016109cf37bfc6da1d4).
- **Setup.** The upstream repository documents reproduction in its [README](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/README.md). The warehouse directory contains the schema, ETL and container configuration. The original archived revision has not been newly executed for this portfolio.
- **Public demonstration.** [Original project demo](https://gabrielhuav.github.io/Data_Warehouse_static/). [Personal fork of the later expanded project](https://github.com/adamighti2/Data_Warehouse_IJCOPI) is distinct from the original archived version.

## Partial 1

- **Original reading.** [Original conference manuscript](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/paper/dw_agua_icokg2026_FINAL.pdf); [reading summary and APA reference](docs/articulos/lectura-original.md). The paper addresses territorial analysis of water consumption through the integration of SACMEX open data and a meteorological series in a dimensional warehouse. It reports 70,886 loaded consumption records from the first semester of 2019.
- **Schema.** [Original SQL](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/warehouse/ddl/0_schema.sql) and [local source copy](docs/articulos/esquema-original.sql), verified against the upstream Git blob. The schema contains three dimensions and two fact tables, as discussed in the reading summary.
- **Revision.** The archived upstream commit was downloaded on 14 December 2026 on @adamighti2’s computer; see the [revision record](docs/articulos/revision-descargada.txt) and the downloaded folder below. The original archived warehouse was not newly loaded into PostgreSQL.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors and manuscript; contact email lines omitted for privacy |
| [Repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Repository and frozen commit c4de86d |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Original clone on @adamighti2’s computer; unrelated sidebar cropped |
| [Source schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Exported view of the exact original SQL source; not a local warehouse execution |

## Partial 2

### Updated system and reading

- [Personal fork at the verified revision](https://github.com/adamighti2/Data_Warehouse_IJCOPI/tree/8971c9b5daad3e6edc8174ba326b36bbc73e3a08) (`8971c9b5daad3e6edc8174ba326b36bbc73e3a08`) and [updated v3 manuscript](https://github.com/adamighti2/Data_Warehouse_IJCOPI/blob/8971c9b5daad3e6edc8174ba326b36bbc73e3a08/paper/ijcopi/dw_agua_IJCOPI_v3_grafo.docx). [Reading, APA reference, comparison with the original and two proposals](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/manuscrito.md). No DOI is confirmed for this manuscript.
- [Published static map](https://adamighti2.github.io/Data_Warehouse_IJCOPI/ijcopi/mapa-zm.html), [local setup and recovery incident](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/README.md), [earlier loading evidence](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/evidencias/carga_agua_completada.png), and [earlier map evidence](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/evidencias/mapa_agua.png). The site reads JSON/GeoJSON exports and does not query PostgreSQL live. The earlier complete load is historical evidence; a new complete load is not yet established for this portfolio.
- The paper reports 62 verified input files, 45 tables, approximately 2.79 million rows, 63 municipalities and 91,230 metropolitan graph triples. Billing is not equivalent to physical measured consumption; anomaly scores do not demonstrate real leak detection.

### Relational algebra and SQL

[Three documented queries, expressions, trees, operator explanations and local results](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/consultas.md). [Original query files](https://github.com/adamighti2/Data_Warehouse_IJCOPI/tree/8971c9b5daad3e6edc8174ba326b36bbc73e3a08/warehouse_ampliado/consultas). Historical local counts are preserved below, along with the original CSV files. The count and selected samples agreed with the reference. A subsequent complete CSV row-multiset comparison against the archived December presentation outputs matched all three queries after reversing the documented historical text-encoding error. Execution of the Water expressions in RelaX has not been established.

| Query | Main operator highlighted | Historical rows | SQL and output |
| --- | --- | ---: | --- |
| Drought by municipality and date | Selection | 27,531 | [SQL](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/consultas/09_sequia_zm.sql) · [CSV](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/evidencias/09_sequia_zm.csv) |
| Water quality sites | Projection | 133 | [SQL](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/consultas/10_calidad_zm.sql) · [CSV](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/evidencias/10_calidad_zm.csv) |
| Municipal adjacency | Join | 326 | [SQL](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/consultas/14_vecinos_municipio.sql) · [CSV](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/evidencias/14_vecinos_municipio.csv) |

[Reproduction of the three queries using the six-table snapshot](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/relax/ejecutar-agua.py) is distinct from reloading the entire warehouse. On 14 December 2026 the three SQL queries were rerun using the six-table historical snapshot, returning 27,531, 133 and 326 rows. [Run output](docs/pruebas/parcial-2/agua-reproduccion.txt), [drought CSV](docs/pruebas/parcial-2/09_sequia_zm.csv), [quality CSV](docs/pruebas/parcial-2/10_calidad_zm.csv) and [adjacency CSV](docs/pruebas/parcial-2/14_vecinos_municipio.csv). This is not a new full warehouse load, and the Water expressions have not been executed in RelaX.

On 15 December 2026, an additional [read-only CSV comparison](docs/pruebas/parcial-2/comparacion-historica.txt) checked the entire historical and reproduced result sets: 27,531 drought rows, 133 quality rows and 326 adjacency rows matched as multisets after CP850-to-UTF-8 repair of historical text in memory. Drought already matched without repair; no original CSV was changed. [Comparison script](docs/pruebas/parcial-2/comparar_csv.py). This compares archived SQL results, not relational-algebra execution in RelaX. A separate attempt to extract samples from the running expanded warehouse ended before opening RelaX ([original diagnostic](docs/pruebas/parcial-2/relax-diagnostico.txt)). The attempt returned no comparison records and did not retain its source counts; the exact missing sample and cause remain undetermined. The RelaX requirement is therefore pending, not waived or represented as passed.

| Evidence | Verification |
| --- | --- |
| [Updated manuscript](docs/img/parcial-2/01-articulo-actualizado.png) | v3 title and authors; contact addresses redacted |
| [Downloaded repository](docs/img/parcial-2/02-clon-adamighti2.png) | Esparza Ramón Fernando Adán; sparse checkout of the pinned fork revision; unrelated sidebar cropped; [revision record](docs/pruebas/parcial-2/agua-revision.txt) |
| [Selection](docs/img/parcial-2/consulta-01.png) | SQL reproduction report: 27,531 rows |
| [Projection](docs/img/parcial-2/consulta-02.png) | SQL reproduction report: 133 rows |
| [Join](docs/img/parcial-2/consulta-03.png) | SQL reproduction report: 326 rows |
| [Normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | Rendered extract of dimensional analysis |

The last four images are rendered reports, not screenshots of RelaX. They do not claim execution of Water expressions in RelaX.

### Dimensional normalization and improvements

[Dimensional normal forms and retained dependencies](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/almacen-y-formas-normales.md), [base DDL](https://github.com/adamighti2/Data_Warehouse_IJCOPI/blob/8971c9b5daad3e6edc8174ba326b36bbc73e3a08/warehouse/ddl/0_schema.sql) and [expanded dimensions DDL](https://github.com/adamighti2/Data_Warehouse_IJCOPI/blob/8971c9b5daad3e6edc8174ba326b36bbc73e3a08/warehouse_ampliado/ddl/10_dimensiones.sql). The classifications depend on the stated domain rules; potential dependencies between geographical labels from different sources are not assumed to hold universally.

[Two improvement proposals and acceptance criteria](docs/mejoras/propuestas-p2.md). They remain proposals for Partial 3; issue links and implementation evidence have not yet been created. Independent labels required for real deficit-alert validation have not been obtained.

## Partial 3

[Implementation, before/after results and reproduction](docs/mejoras/resultados-p3.md). The new code is included alongside the portfolio and uses the pinned updated warehouse source. The real historical B5 input was recovered and verified; [raw recovery JSON](docs/pruebas/parcial-3/recuperacion-b5.json). A subsequent [local file and SHA-256 verification screenshot](docs/img/parcial-3/01-recuperacion-b5.png) confirms the same size (45,439,249 bytes) and SHA-256 on 15 December 2026. The deficit-alert evaluation was executed on synthetic data: [terminal capture](docs/img/parcial-3/02-alertas.png) and [actual JSON](docs/pruebas/parcial-3/alertas-resultado.json). This is an auxiliary technical prototype; integration into the updated warehouse and scientific validation using independent real labels are incomplete. Full warehouse reconstruction and Water RelaX comparison have not been established. See the [exact source](../codigo/parcial-3/agua/recuperar_historico.py) and [alert evaluator](../codigo/parcial-3/agua/evaluacion_alertas.py). Video pending.

## Contributions and credits

The original warehouse and manuscript are credited to their authors in the [reading summary](docs/articulos/lectura-original.md); data sources are SACMEX and Open-Meteo. The reused upstream SQL is distributed under the [MIT License](docs/articulos/LICENSE). The student's later work on the expanded warehouse is documented in the [TRAZEX repository](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/aportaciones.md). ChatGPT (OpenAI) was used during project development and documentation.
