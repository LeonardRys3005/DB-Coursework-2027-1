# Original project · TRAZEX

## Run and verify

- **Environment.** PostgreSQL 16 and Python web application with Docker Compose, documented in the [source repository](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5).
- **Setup and verification.** Follow [the existing project instructions](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/README-p2.md). Earlier execution evidence is preserved in [evidencias](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/evidencias); a new isolated PostgreSQL 16 verification on 14 December 2026 is documented below.
- **Submitted source reference.** [61bbc9dea95e](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5).

## Partial 1

TRAZEX addresses the organization of customs operation files for personnel of a Mexican foreign-trade office. Its design covers clients, employees, documentary policies, operations, requirements, versioned documents, shipment items, shipments, incidents and events. Legal validation and tax calculation are outside its scope.

### Models and schema

- [ER diagram](docs/modelos/er.svg).
- [EER in Chen notation](docs/modelos/eer-chen.svg) and [EER in Crow’s Foot notation](docs/modelos/eer-crows-foot.svg).
- [Relational diagram](docs/modelos/relacional.svg) and [written relational schema](docs/modelos/esquema-escrito.svg).
- [EER-to-relational correspondence](docs/modelos/correspondencia.md), including keys, constraints, identifying relationships and cardinalities.
- [Base DDL](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/01_esquema.sql), [migration](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/02_migracion.sql) and [data dictionary](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/documentacion/diccionario_de_datos.csv).

The specialization of `version_documento` into `factura_comercial` and `pedimento` is disjoint and partial. Both subtype tables use the inherited composite key as a primary and foreign key. Deferred triggers validate the subtype against the documentary category; indirect update coverage is incomplete in the referenced implementation, as documented in the correspondence. The diagrams preserve the current tables and columns. The additional integrity migration below covers the indirect modification paths and checks the mandatory requirements per operation. It was initially applied and tested in an isolated PostgreSQL 16 database; the later Partial 2 isolated deployment also includes it. The original local application instance is not claimed to have been modified.

### Integrity verification

- [Additional SQL migration](docs/sql/05_refuerzo_eer.sql) and [positive and negative tests](docs/sql/pruebas_eer.sql). Both files retain the exact bytes executed on 14 December 2026, including their original pre-test comments.
- [Execution output](docs/pruebas/postgres-pruebas.txt) and [execution record](docs/pruebas/estado.txt): all seven additional sequential DML cases passed, as did the original regression tests before and after the migration. The 17 tables and their columns and keys were preserved.
- Reproduction: on a disposable PostgreSQL 16 instance, execute the base revision's `sql/01_esquema.sql`, `sql/02_migracion.sql`, `sql/03_carga.sql`, `sql/04_permisos.sql` and `sql/pruebas.sql` in order (see the setup instructions above). Then run `05_refuerzo_eer.sql`, `pruebas_eer.sql` and the original `sql/pruebas.sql` with `psql -X -v ON_ERROR_STOP=1 -f <file>` using an authorized test database connection. The test transaction rolls back its rows. Do not run it against production data.
- Scope: sequential INSERT/UPDATE/DELETE, not concurrent transactions, TRUNCATE or all advanced business rules. The supplemental migration is part of the verified design revision in this portfolio. The subsequent Partial 2 isolated demo includes it; the original local application instance is not claimed to have been modified.

### Landing page

[Static landing page source](landing/index.html). Reconstructed for this portfolio, with links to the models and repositories. [Public landing on GitHub Pages](https://adamighti2.github.io/DB-Coursework-2027-1/proyectos/3CV4/TRAZEX/propio/landing/) was opened on 14 December 2026. The introductory page is static and links to the diagrams and the source repository; it does not execute database operations. The earlier execution record predates activation of GitHub Pages; the later browser capture below establishes the successful publication.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER](docs/img/parcial-1/01-er.png) | Current reconstructed conceptual model |
| [EER](docs/img/parcial-1/02-eer.png) | Extended model with weak entities, cardinalities and specialization |
| [Relational](docs/img/parcial-1/03-relacional.png) | Tables, keys and references corresponding to the source schema |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Public URL and introductory page opened in the browser |

## Partial 2

### Application and database

The existing [web application](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/web) serves an HTML form and a Python API. The backend uses psycopg 3.2.9 with PostgreSQL 16 and the restricted `trazex_app` role. `POST /api/clientes` calls `trazex.registrar_cliente` with parameters; the response returns the assigned ID and RFC. The `cliente` table enforces its primary key, unique RFC and domain checks. The [local deployment configuration](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/compose.yaml) binds the existing application and database to loopback. The earlier [registration](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/evidencias/registro_web.png) and [matching SELECT](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/evidencias/registro.txt) establish local execution only, not external access.

The [verified model](docs/modelos/relacional.svg), [base schema](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/01_esquema.sql), [migration](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/02_migracion.sql), [synthetic data](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/03_carga.sql), [permissions](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/04_permisos.sql) and [additional integrity migration](docs/sql/05_refuerzo_eer.sql) are consistent with the 17-table design from Partial 1. The supplemental migration was included in the isolated demonstration startup; the earlier execution log records all seven additional cases and regression checks. No change to the relational structure is required.

[Public application](https://quadrant-truck-unbiased.ngrok-free.dev/) verified on 15 December 2026 via ngrok. [Deployment architecture](docs/arquitectura/parcial-2.svg) and [registration verification](docs/despliegue/registro-publico.md) describe the actual deployment, the restricted fictional registration and the successful SELECT. The gateway accepts only the expected synthetic tuple. Availability depends on the laptop and tunnel.

| Evidence | Verification |
| --- | --- |
| [Public form](docs/img/parcial-2/01-app-publica.jpg) | Mobile browser opened the public address |
| [Public registration](docs/img/parcial-2/02-registro-publico.jpg) | ID 9 and RFC DEM26121454C |
| [Backend connection](docs/img/parcial-2/03-backend-sgbd.png) | Rendered report from the earlier isolated run, backed by [raw output](docs/pruebas/parcial-2/backend-sgbd.txt) |
| [SELECT](docs/img/parcial-2/04-select-registro.png) | Same ID, RFC, name and email in PostgreSQL |

[Startup regression output](docs/pruebas/parcial-2/trazex-pruebas.txt), [14 December run record](docs/pruebas/parcial-2/estado.txt) and [deployment configuration observed then](docs/pruebas/parcial-2/despliegue.txt) are retained as earlier evidence; the successful public session used ngrok, not Cloudflare.

 The static [Partial 1 landing](https://adamighti2.github.io/DB-Coursework-2027-1/proyectos/3CV4/TRAZEX/propio/landing/) now links directly to the live application through the added demonstration section ([source](landing/index.html)). The original landing screenshot remains unchanged as historical evidence. The static page itself does not execute SQL.

### Normalization and integrated practices

- [Functional dependencies and normalization](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/normalizacion.md) and [complete Practice 6–8 analysis](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/normalizacion.md).
- Representative decomposition: an illustrative relation combines operations, documentary requirements, document types and policies. Partial dependencies on operation/type are eliminated in 2NF; the dependency from operation through policy to policy attributes is eliminated in 3NF. The four resulting relations are BCNF relative to the stated dependencies. Joining on their corresponding keys preserves the data without spurious tuples. The illustrative universal relation is not claimed to have been a historical production table.
- [Historical normalization verification](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/evidencias/normalizacion.txt): 24 original and 24 reconstructed rows, empty symmetric difference.
- [Relational algebra](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/algebra.md), [RelaX group](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/relax/grupo.txt), [SQL queries](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/consultas), [RelaX evidence](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/evidencias/relax) and [recorded comparison](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8/evidencias/relax/comparacion.txt): all 16 historical comparisons were reported successful. These are previous execution records, not a new run of the current demo.
- [Containerized reproduction](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/practica6-8), [historical CI run](https://github.com/adamighti2/TRAZEX-Proyecto-P2/actions/runs/47041822370) at commit `77426a93fea1f8dd19f62f8f73b24042b70798c8` and [previous presentation](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/presentacion.html).

## Partial 3

[Public P3 application](https://quadrant-truck-unbiased.ngrok-free.dev/) verified 15 December 2026. The registration, client list and two new reports are served by the updated Python API; the database uses the existing PostgreSQL schema and two new reporting views. The same ngrok endpoint routes to the new protected gateway. The 17-table design is preserved; the migration creates views and changes view permissions only, so no revised EER or relational diagram is introduced. [Updated deployment architecture](docs/arquitectura/parcial-3.svg) · [Reproduction and observed results](docs/despliegue/parcial-3.md) · [Exact P3 source and original verification scripts](../codigo/parcial-3/LEEME.md).

| Evidence | Observation |
| --- | --- |
| [Public entry](docs/img/parcial-3/01-acceso-publico.png) | P3 page from mobile browser |
| [Successful registration](docs/img/parcial-3/02-registro.png) | ID 10, RFC DEM261215P3A |
| [Clients](docs/img/parcial-3/03-clientes.png) | Five saved synthetic records |
| [Expeditions](docs/img/parcial-3/04-expedientes.png) | One operation, three mandatory requirements, zero satisfied |
| [Documentary report](docs/img/parcial-3/05-control-documental.png) | Three required document types |
| [Duplicate validation](docs/img/parcial-3/06-rfc-duplicado.png) | RFC duplicate rejected |

[Matching SELECT CSV](docs/pruebas/parcial-3/select-registro-p3.csv) confirms the saved row. [27 SQL queries](../codigo/parcial-3/trazex/consultas_p3.sql) and [real outputs](docs/pruebas/parcial-3/consultas-p3-postgres.txt) cover selections, aggregates, joins, sets, subqueries, CTEs and window functions. This evidence does not establish the entire integrated Practice 9–12 block. The demo only accepts one predefined fictional tuple; since it is already saved, repeating it demonstrates uniqueness rather than a new successful registration. The video is pending.

## Contributions and credits

Esparza Ramón Fernando Adán — individual project. See [documented contributions](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/aportaciones.md). ChatGPT (OpenAI) was used during project development and documentation. Diagram sources are revised reconstructions, not historical October submissions.
