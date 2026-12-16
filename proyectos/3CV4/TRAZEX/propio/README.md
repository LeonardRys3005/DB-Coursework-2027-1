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

The specialization of `version_documento` into `factura_comercial` and `pedimento` is disjoint and partial. Both subtype tables use the inherited composite key as a primary and foreign key. Deferred triggers validate the subtype against the documentary category; indirect update coverage is incomplete in the referenced implementation, as documented in the correspondence. The diagrams preserve the current tables and columns. The additional integrity migration below covers the indirect modification paths and checks the mandatory requirements per operation. It has been applied and tested in an isolated PostgreSQL 16 database, not yet in the existing application deployment.

### Integrity verification

- [Additional SQL migration](docs/sql/05_refuerzo_eer.sql) and [positive and negative tests](docs/sql/pruebas_eer.sql). Both files retain the exact bytes executed on 14 December 2026, including their original pre-test comments.
- [Execution output](docs/pruebas/postgres-pruebas.txt) and [execution record](docs/pruebas/estado.txt): all seven additional sequential DML cases passed, as did the original regression tests before and after the migration. The 17 tables and their columns and keys were preserved.
- Reproduction: on a disposable PostgreSQL 16 instance, execute the base revision's `sql/01_esquema.sql`, `sql/02_migracion.sql`, `sql/03_carga.sql`, `sql/04_permisos.sql` and `sql/pruebas.sql` in order (see the setup instructions above). Then run `05_refuerzo_eer.sql`, `pruebas_eer.sql` and the original `sql/pruebas.sql` with `psql -X -v ON_ERROR_STOP=1 -f <file>` using an authorized test database connection. The test transaction rolls back its rows. Do not run it against production data.
- Scope: sequential INSERT/UPDATE/DELETE, not concurrent transactions, TRUNCATE or all advanced business rules. The supplemental migration is part of the verified design revision in this portfolio, not an assertion that it has already been installed in the live application.

### Landing page

[Static landing page source](landing/index.html). Reconstructed for this portfolio, with links to the models and repositories. [Public landing on GitHub Pages](https://adamighti2.github.io/DB-Coursework-2027-1/proyectos/3CV4/TRAZEX/propio/landing/) was opened on 14 December 2026. The introductory page is static and links to the diagrams and the source repository; it does not execute database operations. The earlier execution record predates activation of GitHub Pages; the later browser capture below establishes the successful publication.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER](docs/img/parcial-1/01-er.png) | Current reconstructed conceptual model |
| [EER](docs/img/parcial-1/02-eer.png) | Extended model with weak entities, cardinalities and specialization |
| [Relational](docs/img/parcial-1/03-relacional.png) | Tables, keys and references corresponding to the source schema |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Public URL and introductory page opened in the browser |

## Contributions and credits

Esparza Ramón Fernando Adán — individual project. See [documented contributions](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/aportaciones.md). ChatGPT (OpenAI) was used during project development and documentation. Diagram sources are revised reconstructions, not historical October submissions.
