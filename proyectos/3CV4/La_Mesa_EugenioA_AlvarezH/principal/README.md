# Assigned project · Seismic-Data-Visualization-System (Sismos de México)

## Run and verify

- **Tested environment.** Almacén de datos con tecnologías abiertas desplegado mediante Docker Compose con contenedor web (Apache + PHP) y contenedor de base de datos `db` (PostgreSQL), y visualizaciones en PHP + Leaflet. Especificar versión exacta de DBMS, puertos y prerrequisitos locales al ejecutar el entorno.
- **Setup.** Paste the exact commands to start the assigned system, apply any new migrations, load test data, and verify the improvements. Link a sample configuration file with placeholders.
- **Submitted revision.** Link the [fork at the submitted commit or tag](https://github.com/Borshe10/Seismic-Data-Visualization-System) and identify the upstream revision.
- **Public demo.** Link [GitHub Pages](ASSIGNED_PAGES_URL) and specify how to reproduce features that need the DBMS or backend.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Link the [original repository](https://github.com/gabrielhuav/Seismic-Data-Visualization-System). Link your [fork](https://github.com/Borshe10/Seismic-Data-Visualization-System) if you used one.
- **Original reading.** [original article](https://doi.org/10.24275/AZC2026E1004). Publicado en **Revista AZCATL** (*Seismic-Data-Visualization-System*); Cuando México tiembla: la historia contada por los datos, Gabriel Hurtado Avilés.
  - **Problema:** Dificultad para interpretar de forma directa el catálogo técnico de sismos y vincularlo con el contexto socioeconómico y demográfico de las zonas cercanas para planeación territorial y protección civil.
  - **Datos:** Catálogo del Servicio Sismológico Nacional (SSN) integrado con el Censo de Población y los Censos Económicos del INEGI.
  - **Modelo y resultado:** Almacén de datos en PostgreSQL con esquema en estrella (tabla de hechos de impacto y dimensiones) e interfaz en PHP + Leaflet con mapas y círculos de impacto alrededor del epicentro para facilitar la interpretación territorial.


### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors, and DOI if available, or the publication source |
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Project location and the commit or tag downloaded |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Project files on the computer |
| [Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Where the repository or article shows or describes the data and database |

## Partial 2

- **Updated article.** Link the [updated manuscript](P2_ARTICLE_URL) and cite the version you used in APA 7. Link the corresponding code and data revision. Compare the problem, data, method, and result with the reading from Partial 1.
- **Local clones.** Each team member clones the repository on their own computer and provides a screenshot identified with their GitHub username.
- **Relational algebra and SQL.** Link the [three queries from the backend or documentation](P2_ALGEBRA_SQL_URL). Provide the question, algebraic expression, operator tree, runnable SQL, and results from the database you set up.
- **Relational model or normalization.** Link the [relational model or normalization analysis](P2_MODEL_OR_NORMALIZATION_URL). If you document the warehouse's normalization, identify the normal form of each dimension, the transitive dependencies it retains, and how those dependencies support analysis.
- **Proposed improvements.** Link the [issues for the proposed improvements](P2_PROPOSALS_URL). Las seis propuestas identificadas en el proyecto son:
  - **Álvarez · Dificultad Media — Simulador de Rutas de Rescate y Suministro Operado con Grafos:** Herramienta para brigadas universitarias o de protección civil para calcular rutas eficientes de entrega de víveres o rescate tras un evento telúrico masivo.
  - **Álvarez · Dificultad Baja — Exportación de resultados:** `CONSULTA_GUARDADA` genera `EXPORTACIÓN` en CSV, Excel o PDF.
  - **Álvarez · Dificultad Alta — Análisis Estadístico en Tiempo Real:** Servicio web empaquetado en Docker que consuma automáticamente los reportes diarios del SSN.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | Identity and version of the manuscript used |
| [Repository cloned by GITHUB_USER](docs/img/parcial-2/clon-GITHUB_USER.png) | Repository cloned on this team member's own computer |
| [Relational algebra query and result](docs/img/parcial-2/consulta-01.png) | Executed expression and its result |

Include one clone screenshot per team member and screenshots of the relational algebra queries and their results.

## Partial 3

- **Implementation.** Build on the proposals from Partial 2. For each improvement, link the issue, the pull request or commit that implements it, and the evidence used to verify the change.
- **Verification.** Use comparable data and criteria. Record the steps and results before and after the change. Link the scripts and any configuration adjustments needed to reproduce the results.
- **Final models.** If the design changed, link both the [editable](FINAL_EDITABLE_MODELS_URL) and [exported](FINAL_EXPORTED_MODELS_URL) versions of the final EER and relational models. Explain how they map to the [implemented schema](FINAL_SCHEMA_URL).
- **Demo.** Link the [submitted revision](https://github.com/Borshe10/Seismic-Data-Visualization-System), the [complete project demo on YouTube](ASSIGNED_YOUTUBE_URL), and any [applicable analytical queries](ANALYTICAL_QUERIES_URL) that compare results with the article or dashboard. Include applicable work through Practice 11 or 12, depending on the group. Aim for up to 15 minutes for the demo. If one video covers both projects, link to the timestamp where the assigned project's demo starts.


### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| Exportación de resultados | [Pull request or commit](https://github.com/Borshe10/Seismic-Data-Visualization-System) | [Result of the improvement](docs/img/parcial-3/mejora-01.png) | [Test with before-and-after results](IMPROVEMENT_TEST_URL) |




## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Álvarez Hernández Miguel Ángel | Propuestas de mejora en el proyecto asignado (simulador de rutas con grafos, exportación CSV/Excel/PDF y análisis estadístico en tiempo real con Docker) y documentación del proyecto | [Commits or pull requests](https://github.com/Borshe10/Seismic-Data-Visualization-System) |
| Eugenio Arredondo Ari Sebastián | Propuestas de mejora en el proyecto asignado (validación de datos sísmicos, integración con alerta temprana y nuevas fuentes oficiales de infraestructura) y documentación del proyecto | [Commits or pull requests](https://github.com/Borshe10/Seismic-Data-Visualization-System) |

Credit the original team, data sources, reused code, and their licenses. Disclose any use of generative AI tools in the README.
