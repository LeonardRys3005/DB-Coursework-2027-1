# Assigned project · PROJECT_NAME

<!-- Replace the placeholder links and paths with your team's work. -->

## Run and verify

- **Tested environment.** Specify the DBMS and version, app stack, ports and prerequisites.
- **Setup.** Paste the exact commands to start the assigned system, apply any new migrations, load test data, and verify the improvements. Link a sample configuration file with placeholders.
- **Submitted revision.** Link the [fork at the submitted commit or tag](ASSIGNED_SOURCE_TREE_URL) and identify the upstream revision.
- **Public demo.** Link [GitHub Pages](ASSIGNED_PAGES_URL) and specify how to reproduce features that need the DBMS or backend.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Link the [original repository](UPSTREAM_URL) and the [commit or tag you downloaded](UPSTREAM_REVISION_URL). Link your [fork](FORK_URL) if you used one.
- **Original reading.** Link the [original article](P1_ARTICLE_URL). Identify its title, authors, and DOI or publication source, cite it in APA 7, and explain the problem, data, model, and result your team identified.
- **Reconstructed model.** Link the [EER domain model and its correspondence with the published schema](P1_EER_MAPPING_URL) if you documented them in the practices.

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
- **Proposed improvements.** Link the [issues for the proposed improvements](P2_PROPOSALS_URL). For each, describe the limitation, proposed change, and how you would verify it.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | Identity and version of the manuscript used |
| [Repository cloned by GITHUB_USER](docs/img/parcial-2/clon-GITHUB_USER.png) | Repository cloned on this team member's own computer |
| [Relational algebra query and result](docs/img/parcial-2/consulta-01.png) | Executed expression and its result |
| [Relational model or normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | Project schema or analysis of the normal forms |

Include one clone screenshot per team member and screenshots of the relational algebra queries and their results.

## Partial 3

- **Implementation.** Build on the proposals from Partial 2. For each improvement, link the issue, the pull request or commit that implements it, and the evidence used to verify the change.
- **Verification.** Use comparable data and criteria. Record the steps and results before and after the change. Link the scripts and any configuration adjustments needed to reproduce the results.
- **Final models.** If the design changed, link both the [editable](FINAL_EDITABLE_MODELS_URL) and [exported](FINAL_EXPORTED_MODELS_URL) versions of the final EER and relational models. Explain how they map to the [implemented schema](FINAL_SCHEMA_URL).
- **Demo.** Link the [submitted revision](ASSIGNED_SOURCE_TREE_URL), the [complete project demo on YouTube](ASSIGNED_YOUTUBE_URL), and any [applicable analytical queries](ANALYTICAL_QUERIES_URL) that compare results with the article or dashboard. Include applicable work through Practice 11 or 12, depending on the group. Aim for up to 15 minutes for the demo. If one video covers both projects, link to the timestamp where the assigned project's demo starts.
- **Completed extras.** Where applicable, link the [SQL injection lab report](ASSIGNED_SQL_INJECTION_LAB_URL) with lab evidence free of sensitive data, and the [data cube evidence](ASSIGNED_DATA_CUBE_URL).

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| [Issue from Partial 2](IMPROVEMENT_ISSUE_URL) | [Pull request or commit](IMPROVEMENT_CHANGE_URL) | [Result of the improvement](docs/img/parcial-3/mejora-01.png) | [Test with before-and-after results](IMPROVEMENT_TEST_URL) |

Include at least one screenshot per implemented improvement. Describe what it shows and link reproducible evidence for the before-and-after comparison.

[Automated checks](CHECKS_URL), when available.

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| FULL_NAME | CONTRIBUTION_AND_PARTIAL | [Commits or pull requests](CONTRIBUTIONS_URL) |

Credit the original team, data sources, reused code, and their licenses. Disclose any use of generative AI tools in the README.

# Obras Públicas Municipales

[Volver al portafolio](../README.md)

## Parcial 1

El proyecto organiza datos de obra pública para consultar avances y dar seguimiento a su ejecución.

- [Artículo original](https://azcatl.azc.uam.mx/index.php/azcatl/article/view/75)
- [Repositorio, revisiones y levantamiento](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P2/proyecto-asignado/levantamiento.md)
- [Capturas del montaje original](https://github.com/MADC-FS11/practica1-bd/tree/f9aed75/P2/proyecto-asignado/evidencias)
- [Presentación previa](https://github.com/MADC-FS11/practica1-bd/tree/f9aed75/P2/exposicion)

## Parcial 2

Se pasó de la versión inicial al repositorio IJCOPI del manuscrito extendido. El almacén actualizado se levantó localmente con Docker y se consultó con datos de prueba.

- [Manuscrito actualizado](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI/blob/5e38d47747/paper/ijcopi/Paper37_IJCOPI_v1_extendida.docx)
- [Fork y revisión usada](https://github.com/MADC-FS11/PublicMunicipalWorks_IJCOPI/tree/5e38d47747)
- [Montaje local de Marco Dichi](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P3/evidencias/06-obras-ijcopi-montaje.png)
- [Preguntas, álgebra, árboles y SQL](https://github.com/MADC-FS11/practica1-bd/tree/f9aed75/P6-8/obras)
- Resultados en PostgreSQL: [obras con retraso](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P6-8/evidencias/obras-01.png), [informes auditados](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P6-8/evidencias/obras-02.png) y [participación con votos](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P6-8/evidencias/obras-03.png).
- [Formas normales del almacén](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P6-8/almacen-y-formas-normales.md) y [propuestas registradas](https://github.com/MADC-FS11/practica1-bd/issues?q=is%3Aissue)

## Parcial 3

El montaje local y las consultas están comprobados. Quedan pendientes de documentar las mejoras implementadas con su commit, la prueba comparable del antes y después, el sitio publicado del fork y el video.
