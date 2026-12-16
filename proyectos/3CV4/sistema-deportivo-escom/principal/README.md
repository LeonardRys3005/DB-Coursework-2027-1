# Assigned project · Cuando México tiembla (Seismic Data Visualization System)

## Run and verify

- **Tested environment.** Docker Compose (PostgreSQL + PHP/Apache) as defined in the fork; the improvement tests were run on PostgreSQL 16 with PHP 8.3. Needs `php` and `psql` for the test script.
- **Setup.**
  ```bash
  git clone https://github.com/alexcor7/seismic-data-visualization-system && cd seismic-data-visualization-system && git checkout v3-final
  docker compose down -v && docker compose up -d --build     # sql/ scripts only run on an empty volume
  # http://localhost/vista.html → buttons "Sismos en 3D" and "Capas territoriales"
  POSTGRES_HOST=localhost POSTGRES_PORT=5433 PGHOST=localhost PGPORT=5433 PGUSER=postgres PGDATABASE=datawarehouse bash pruebas/mejoras.sh
  ```
  Without recreating the volume: `docker compose exec -T db psql -U postgres -d datawarehouse < sql/06-capas-territoriales.sql` (and 07, 08). Details: [`MEJORAS.md`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/MEJORAS.md).
- **Submitted revision.** [Fork at tag `v3-final`](https://github.com/alexcor7/seismic-data-visualization-system/tree/v3-final). Upstream: [gabrielhuav/Seismic-Data-Visualization-System](https://github.com/gabrielhuav/Seismic-Data-Visualization-System), revision [`8569667`](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/commit/8569667cf4f46fab640dba3f82a7b324ca7efaf7).
- **Public demo.** [GitHub Pages](TODO_ASSIGNED_PAGES_URL) (static content only). The 3D view, territorial layers and alerts need PHP and PostgreSQL, so they are reproduced locally with the commands above (shown in the video).

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** [Original repository](https://github.com/gabrielhuav/Seismic-Data-Visualization-System) at [revision 8569667](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/commit/8569667cf4f46fab640dba3f82a7b324ca7efaf7); [our fork](https://github.com/alexcor7/seismic-data-visualization-system).
- **Original reading.** Villa Vargas, L. A., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. *AZCATL, 4*(6), 28–33. https://doi.org/10.24275/AZC2026E1004 . TODO: confirm authors' full names/initials against the published PDF. A data warehouse of Mexican earthquakes (319,592 events, 32 states) feeds a dashboard that relates seismicity with population and economy.
- **Reconstructed model.** [EER and correspondence with the published schema](https://github.com/alexcor7/bd-practica2/blob/v3-final/proyecto-asignado/correspondencia-con-el-esquema.docx.pdf) · [survey of the project](https://github.com/alexcor7/bd-practica2/blob/v3-final/proyecto-asignado/levantamiento.md).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Sismos project|
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Where the data came form|
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Clone provements|
| [Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Consults on the db |

## Partial 2

- **Updated article.** [Updated manuscript](docs/img/parcial-2/01-articulo-actualizado.png) (cite the version used, APA 7). Same problem/data; compared in Partial 2.
- **Local clones.** One screenshot per member: `clon-alexcor7.png` and `clon-luisvillamo13.png` .
- **Relational algebra and SQL.** [Queries, algebra, operator trees and results](https://github.com/alexcor7/bd-practica2/tree/v3-final/practica6-8/consultas) · [algebra](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica6-8/algebra.md).
- **Relational model or normalization.** [Warehouse normal forms](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica6-8/almacen-y-formas-normales.md).
- **Proposed improvements.** [Proposals (PDF)](https://github.com/alexcor7/bd-practica2/blob/v3-final/propuestas/propuestas-de-mejora.docx.pdf): 3D view, territorial layers, seismic alerts. TODO_P2_PROPOSALS_URL (issues, if opened).

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | Title, authors, repository and commit of each manuscript. E-mail addresses are blurred|
| [Clone by alexcor7](docs/img/parcial-2/clon-alexcor7.png) | Alexis computer clone of repository |
| [Relational algebra query and result](docs/img/parcial-2/consulta-01.png) | Each expression run in RelaX on real sample rows, with its tree and result |
| [Relational model or normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | EER diagram of the assigned project (SISMO, TIEMPO, ENTIDAD_FEDERATIVA, IMPACTO_SISMICO, PERFIL_ECONOMICO) |

## Partial 3

- **Implementation.** Three improvements, one per proposal, all in the fork branch `mejoras-tercer-parcial` (commit `8e0993c`, then tag `v3-final`): see [`MEJORAS.md`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/MEJORAS.md).
- **Verification.** [`pruebas/mejoras.sh`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/pruebas/mejoras.sh) with its real output [`pruebas-mejoras.txt`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/evidencias/mejoras/pruebas-mejoras.txt); before/after of the filter index: 19–21 ms (parallel sequential scan) → ≈ 1 ms (bitmap index scan), [`antes-despues-indice-3d.txt`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/evidencias/mejoras/antes-despues-indice-3d.txt).
- **Final models.** The design changed (`capa_territorial`, `capa_entidad`, `alerta_sismica`). Editable: TODO_FINAL_EDITABLE_MODELS_URL · Exported: TODO_FINAL_EXPORTED_MODELS_URL. Implemented schema: [`sql/06`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/sql/06-capas-territoriales.sql), [`07`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/sql/07-alertas-sismicas.sql), [`08`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/sql/08-indice-filtros-3d.sql).

- **Completed extras.** TODO (only if done).

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| 3D visualization (proposal 1) | [`vista3d.html`, `api_sismos3d.php`, index 08](https://github.com/alexcor7/seismic-data-visualization-system/tree/v3-final/src) | [Before/after of the filter query](docs/img/parcial-3/mejora-01.png) | [Test with before-and-after results](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/evidencias/mejoras/antes-despues-indice-3d.txt) |
| Territorial layers (proposal 2) | [`06-capas-territoriales.sql`, `capas.php`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/sql/06-capas-territoriales.sql) | [Layers page](docs/img/parcial-3/mejora-02.png) | [Layer queries](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/evidencias/mejoras/capas-consulta.txt) |
| Seismic alerts (proposal 3) | [`07-alertas-sismicas.sql`](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/sql/07-alertas-sismicas.sql) | [Test output](docs/img/parcial-3/mejora-03.png) | [Rollback-protected integrity tests](https://github.com/alexcor7/seismic-data-visualization-system/blob/v3-final/pruebas/mejoras.sh) |

Honest limits: the 3D page could not be opened in a browser in the author's test environment (it loads Plotly from a CDN); its API is tested, so **capture the rendered 3D page yourselves** and add it as `mejora-01b.png`. No real alert data was loaded (no official source in the repository): the improvement delivers the model and its integrity, not data. `mejora-01.png` and `mejora-03.png` are renders of real terminal output, not browser captures.

[Automated checks](TODO_CHECKS_URL), if you add a workflow to the fork.

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Hazel Alexis Cortés Rios | Repository history shows: Practices 3–5, schema and migrations, final application with login, Neon/Render deployment, assigned-project improvements | [Commits](https://github.com/alexcor7/seismic-data-visualization-system/commits?author=alexcor7) |
| Luis Villanueva Morales | Repository history shows: review of pull requests, individual work in Practices 6–8, clean-clone verification | [Commits](https://github.com/alexcor7/seismic-data-visualization-system/commits?author=luisvillamo13) |

Credits: original team and article (Villa Vargas, Hurtado Avilés, Climent Hernández), upstream repository `gabrielhuav/Seismic-Data-Visualization-System` and its license. Generative AI disclosure: Claude (Anthropic) was used as an assistant to draft scripts, queries, tests and documentation. Every team member reviewed the generated material and can explain it; the commits show who integrated each change.
