## Assigned project · Seismic Data Visualization System

### Run and verify

- *Tested environment.* <OS and version>, Docker <version> and Docker Compose <version>, PostgreSQL <version> (container), PHP <version> (web container). Web application at port 80, database at port <5432> (internal to the Docker network). Prerequisites: Git, Docker and Docker Compose.

- *Setup.*

  bash
  git clone https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X.git
  cd Seismic-Data-Visualization-System-A-X
  docker-compose up -d          # builds and starts the PHP and PostgreSQL containers
  docker-compose ps             # both services must be "Up"
  docker exec -it <db_container> psql -U <user> -d <database>
  

  Migrations and test data: <SQL scripts or import step that load the SSN / INEGI data>. Sample configuration file: [docker-compose.yml](https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X/blob/main/Dockerfile) with placeholders (POSTGRES_USER=<user>, POSTGRES_PASSWORD=<password>, POSTGRES_DB=<database>). Local check: open <http://localhost/vista.html>.

- *Submitted revision.* [Source tree at the submitted commit or tag](https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X.git).

- *Public demo.*
  - [Public application](https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X/blob/main/screenshots/1.png), exposed through <hosting / tunnel / domain>. Functions available: <seismic map and charts, filters, SSN/INEGI queries>.
  - GitHub Pages: not applicable, because the application needs PHP and PostgreSQL (server-side).
  - How to verify that the online database saved a test record: 1) from a network outside the local one, submit the test record in <form / page> with the identifiable value <test_value>; 2) run SELECT * FROM <table> WHERE <column> = '<test_value>'; in the database container; 3) confirm the new row appears.

### Partial 1

- *Download.* [Original repository](https://github.com/gabrielhuav/Seismic-Data-Visualization-System), [commit or tag downloaded](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/commits/main) and [our fork](https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X).

- *Original reading.* [Original article](https://azcatl.azc.uam.mx/index.php/azcatl/article/view/75).
  - Title: Cuando México tiembla: la historia contada por los datos.
  - Authors: José Manuel Villa Vargas, Gabriel Hurtado Avilés and José Antonio Climent Hernández.
  - Source: AZCATL Revista de Divulgación en Ciencias, Ingeniería e Innovación, 4(6), 28–33, March 2026. DOI: [10.24275/AZC2026E1004](https://doi.org/10.24275/AZC2026E1004).
  - APA 7: Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. AZCATL Revista de Divulgación en Ciencias, Ingeniería e Innovación, 4(6), 28–33. https://doi.org/10.24275/AZC2026E1004
  - Problem: seismic information from the Servicio Sismológico Nacional (SSN) is valuable but too technical to be easily understood.
  - Data: SSN seismic records, plus INEGI demographic and economic data.
  - Model: <describe the data model / schema the article presents (PostgreSQL tables)>.
  - Result: an open-technology system, freely available, that turns seismic data into visual representations and relates them with INEGI data for broader analysis.

- *Reconstructed model.* [EER domain model](<link>) and [its correspondence with the published schema](<link>).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](../propio/docs/img/parcial-1/01-articulo-original.png) | Title, authors, and DOI if available, or the publication source |
| [Original repository and revision](../propio/docs/img/parcial-1/revision_propio.jpeg) | Project location and the commit or tag downloaded |
| [Downloaded folder](../propio/docs/img/parcial-1/folder_propio.png) | Project files on the computer |
| [Source, data, or schema](../propio/docs/img/parcial-1/data_sismic.png) | Where the repository or article shows or describes the data and database |

### Partial 2

- *Updated article.* [Updated manuscript](https://azcatl.azc.uam.mx/index.php/azcatl/article/view/75): <APA 7 citation of the version used>. Comparison with the Partial 1 reading:

  | | Partial 1 reading | Updated version |
  |---|---|---|
  | Problem | <...> | <...> |
  | Data | <...> | <...> |
  | Method | <...> | <...> |
  | Result | <...> | <...> |

- *Local clones.* Each team member cloned the repository on their own computer:
  - Alvarez Cariño Jonathan Xavier, @Xavxd <username>: [screenshot](../propio/docs/img/parcial-2/clone_x.png).
  - Ramírez Rodríguez Andrés, GitHub @AndresGzX <username>: [screenshot](../propio/docs/img/parcial-2/clone_repo_a.jpeg).

- *Relational algebra and SQL.* [Three queries from the backend or documentation](<link>). Replace the illustrative questions below with the real ones.

  | # | Question | Relational algebra | Operator tree | SQL | Result |
  |---|---|---|---|---|---|
  | 1 | Earthquakes with magnitude ≥ 6 | π<sub>fecha, magnitud, lugar</sub>(σ<sub>magnitud ≥ 6</sub>(<sismo>)) | π ← σ ← <sismo> | SELECT ... WHERE magnitud >= 6; | <rows / screenshot> |
  | 2 | Earthquakes per state | γ<sub>estado; COUNT(\*)</sub>(<sismo>) | γ ← <sismo> | SELECT estado, COUNT(*) ... GROUP BY estado; | <...> |
  | 3 | Earthquakes with each state's INEGI population | <sismo> ⋈ <inegi> | ⋈ ← (<sismo>, <inegi>) | SELECT ... JOIN ... ON ...; | <...> |

- *Relational model or normalization.* [Relational model or normalization analysis](<link>). For each dimension of the warehouse (<dim_1>, <dim_2>, <dim_3>): normal form <1NF/2NF/3NF>, transitive dependencies it retains (<e.g. clave_estado → nombre_estado>), and how they support analysis (<e.g. grouping by state without joins>).

### Partial 3
### Partial 3

- *Implementation.* Built on the proposals from Partial 2. For each improvement:

  | Improvement | Issue | Pull request / commit | Evidence |
  |---|---|---|---|
  | <improvement 1> | [#1](<link>) | [PR / commit](<link>) | [Evidence](<link>) |
  | <improvement 2> | [#2](<link>) | [PR / commit](<link>) | [Evidence](<link>) |

- *Verification.* Each change was checked with comparable data and criteria: same dataset (<SSN / INEGI subset, date range>), same queries and same environment (Docker Compose, PostgreSQL <version>). Steps and results before and after the change:

  | Improvement | Criterion | Before | After |
  |---|---|---|---|
  | <improvement 1> | <e.g. query time, rows returned, error handled> | <value> | <value> |
  | <improvement 2> | <...> | <value> | <value> |

  Scripts and configuration adjustments needed to reproduce the results: [<scripts>](<link>), <configuration changes, e.g. docker-compose.yml, seed data>.

- *Final models.* Editable: [EER](<link>) and [relational model](<link>). Exported: [EER](<link>) and [relational model](<link>). Mapping to the implemented schema: <entity → table>. <Describe what changed in the design after the improvements, or state "the design did not change">.

- *Demo.* [Submitted revision](https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X/tree/<commit_or_tag>), [complete project demo on YouTube](<youtube_link>) (about <mm> min; if one video covers both projects, the assigned project's demo starts at [<mm:ss>](<youtube_link>&t=<seconds>s)) and [analytical queries](<link>) that compare results with the article or dashboard: <what is compared and the outcome>. Work through Practice <11 or 12>: [<link>](<link>).

- *Completed extras.* <SQL injection lab report (link, evidence free of sensitive data) or "not applicable"> and <data cube evidence (link) or "not applicable">.

*Evidence for Partial 3*

| Proposed improvement | Implementation | Screenshot | Verification |
|---|---|---|---|
| [Issue from Partial 2](<link>) | [Pull request or commit](<link>) | [Result of the improvement](<link>) | [Test with before-and-after results](<link>) |

Each screenshot shows <what it shows>; the before-and-after comparison is reproducible with <scripts / steps>.

[Automated checks](<link>): <describe, or "none configured">.

## Contributions and credits

| Team member | Contribution | Evidence |
|---|---|---|
| Alvarez Cariño Jonathan Xavier | Cloned the repository and documented the project in detail (Partials 1 and 2); tested each section of the project (Partials 2 and 3); implemented additional data in the project (Partial 3). | [Commits or pull requests](https://github.com/Xavxd/Seismic-Data-Visualization-System-A-X) |
| Ramírez Rodríguez Andrés | Cloned the repository and documented the project in detail (Partials 1 and 2); tested each section of the project (Partials 2 and 3); implemented additional data in the project (Partial 3). | [Commits or pull requests](https://github.com/AndresGzX/Seismic-Data-Visualization-System) |

*Credits*
- Original team and project: [gabrielhuav/Seismic-Data-Visualization-System](https://github.com/gabrielhuav/Seismic-Data-Visualization-System) (MIT License). Article: Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. AZCATL Revista de Divulgación en Ciencias, Ingeniería e Innovación, 4(6), 28–33. https://doi.org/10.24275/AZC2026E1004
- Data sources: Servicio Sismológico Nacional (SSN) and Instituto Nacional de Estadística y Geografía (INEGI), used under their respective terms of use: <link to terms/licenses>.
- Reused code and licenses: <libraries, e.g. map or chart libraries, with license>.
