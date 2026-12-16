# Original project · PROJECT_NAME

<!-- Replace the placeholder links and paths with your team's work. -->

## Run and verify

- **Tested environment.** Specify the DBMS and version, app stack, ports and prerequisites.
- **Setup.** Paste the exact commands to start the system, apply migrations, load test data, and run the checks. Link a sample configuration file with placeholders.
- **Submitted revision.** Link the [source tree at the submitted commit or tag](ORIGINAL_SOURCE_TREE_URL).
- **Public demo.** Link the [public application](ORIGINAL_APP_URL) and [GitHub Pages](ORIGINAL_PAGES_URL). Identify the functions available in each and explain how to verify that the online database saved a test record.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** Describe the problem, who it affects, and what your team proposes.
- **Models.** Link the [ER diagram](ER_DIAGRAM_URL), [EER diagram](EER_DIAGRAM_URL), and [complete relational model](P1_RELATIONAL_MODEL_URL), including its tables, keys, and constraints. Explain how you preserved each generalization or specialization, including completeness and disjointness. Include the [editable diagrams](EDITABLE_MODELS_URL) and the [schema script you ran](P1_SCHEMA_URL).
- **Published landing page.** Link the [landing page on GitHub Pages](P1_LANDING_URL) and the [source tree at the revision submitted for this partial](P1_SOURCE_TREE_URL).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | Entities, relationships, and cardinalities in the domain |
| [EER diagram](docs/img/parcial-1/02-eer.png) | Extended model elements and constraints |
| [Relational model](docs/img/parcial-1/03-relacional.png) | Tables, keys, and correspondence with the EER model |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Published introductory page |

## Partial 2

- **Public application connected to the DBMS.** Link the [application for this partial](P2_APP_URL). From outside your local network, verify the path from the form through the backend or API to the DBMS. Submit a test record and verify it by its key.
- **Architecture.** Link the [diagram of the actual deployment](P2_ARCHITECTURE_URL). Identify technologies, hosts, and any containers. Show how users reach the application over the Internet, including any public hosting, tunnel, domain or DNS, or port forwarding you used. The DBMS can remain on a private network.
- **Schema.** Link the [updated relational diagram](P2_RELATIONAL_DIAGRAM_URL), [migrations and test data](P2_MIGRATIONS_URL), and [normalization and integrity rationale](P2_DESIGN_EVIDENCE_URL). Identify the tables and keys used during registration.
- **Verification.** Link the [verification SQL](P2_REGISTRATION_QUERY_URL). Match the key or identifiable test value submitted in the application with the result of the SELECT query.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Entry screen with the public URL visible |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Submitted test record and its identifier |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | Working connection with credentials, connection strings, and other secrets out of view |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | Stored key and fields match the submitted record |

Attach the [architecture diagram](P2_ARCHITECTURE_URL) separately from these four screenshots.

## Partial 3

- **Finished application.** Link the [final public application](ORIGINAL_APP_URL) and the [submitted revision](ORIGINAL_SOURCE_TREE_URL). Describe what the final version does and how it demonstrates the requirements of the first two partials.
- **Reproduction.** Link the [final model and scripts](FINAL_SCHEMA_URL), the [applicable queries and tests](PRACTICES_9_12_URL), and any [automated checks](CHECKS_URL). Include applicable work through Practice 11 or 12, depending on the group. Explain how to use test data to reproduce a valid registration and the rejection of an invalid operation.
- **Final models.** If the design changed, link both the [editable](FINAL_EDITABLE_MODELS_URL) and [exported](FINAL_EXPORTED_MODELS_URL) versions of the final EER and relational models. Explain how they map to the [implemented schema](FINAL_SCHEMA_URL).
- **Demo.** Link the [complete project demo on YouTube](ORIGINAL_YOUTUBE_URL). Aim for up to 15 minutes. If one video covers both projects, link to the timestamp where the original project's demo starts.
- **Completed extras.** Where applicable, link the [SQL injection lab report](ORIGINAL_SQL_INJECTION_LAB_URL) with lab evidence free of sensitive data, and the [data cube evidence](ORIGINAL_DATA_CUBE_URL).

### Evidence for Partial 3

Include five distinct screenshots of the working final application. Replace the examples with views or results from your own project.

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | Access to the final system |
| [Registration](docs/img/parcial-3/02-registro.png) | Successful submission |
| [Query](docs/img/parcial-3/03-consulta.png) | Result that answers a question from the domain |
| [Report](docs/img/parcial-3/04-reporte.png) | Summary presented to the user |
| [Validation](docs/img/parcial-3/05-validacion.png) | A rule verified with test data |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| FULL_NAME | CONTRIBUTION_AND_PARTIAL | [Commits or pull requests](CONTRIBUTIONS_URL) |

Credit data sources, reused code, and their licenses. Disclose any use of generative AI tools in the README.

# Los Postres de Malu

[Volver al portafolio](../README.md)

## Parcial 1

Sistema de pedidos para una repostería. Centraliza los datos del cliente, los productos y la fecha de entrega.

- [ER](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/modelo/diagrama-er.png)
- [EER](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/docs/assets/modelo-eer.svg)
- [Modelo relacional, editable y DDL](https://github.com/MADC-FS11/practica1-bd/tree/f9aed75/P3/proyecto-propio)
- [Landing pública del primer parcial](https://madc-fs11.github.io/practica1-bd/)

## Parcial 2

El formulario envía el pedido al backend Node.js, que lo guarda en PostgreSQL. La comprobación disponible se hizo en local: el folio de la web coincide con el consultado en el gestor.

- [Folio en la aplicación](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P6-8/evidencias/malu-web.png)
- [SELECT del mismo folio](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P6-8/evidencias/malu-select.png)
- [Normalización](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P6-8/normalizacion.md) y [álgebra relacional y SQL](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/P6-8/algebra.md)

**Montaje probado:** navegador → contenedor web Node.js 22 → PostgreSQL 16 en Docker. Pendientes: diagrama de despliegue y evidencia de registro desde una URL pública.

## Parcial 3

- [Código de Malu en la revisión entregada](https://github.com/MADC-FS11/practica1-bd/tree/f9aed75/demo-malu)
- [Prácticas 9–11](https://github.com/MADC-FS11/practica1-bd/tree/f9aed75/P9-11)
- [SQL para comprobar un pedido por folio](https://github.com/MADC-FS11/practica1-bd/blob/f9aed75/demo-malu/pruebas/ver-pedido.sql)

Desde la raíz del repositorio de prácticas, con Docker Desktop abierto:

```cmd
docker compose -f demo-malu/compose.yaml up -d --wait
```

Abrir `http://127.0.0.1:18081/`. La prueba disponible corresponde al entorno local ya configurado. Quedan pendientes la verificación desde una instalación limpia, el acceso público de la versión final, sus capturas y el video.