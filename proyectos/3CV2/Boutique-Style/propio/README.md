# Original project · Boutique Style

<!-- Replace the placeholder links and paths with your team's work. -->

## Run and verify

- **Tested environment.** Specify the DBMS and version, app stack, ports and prerequisites.
- **Setup.** Paste the exact commands to start the system, apply migrations, load test data, and run the checks. Link a sample configuration file with placeholders.
- **Submitted revision.** Link the [source tree at the submitted commit or tag](ORIGINAL_SOURCE_TREE_URL).
- **Demo.** Link the [submitted revision](ASSIGNED_SOURCE_TREE_URL), the [complete project demo on YouTube](https://youtu.be/dvEIrd6KniU), and any [applicable analytical queries](ANALYTICAL_QUERIES_URL) that compare results with the article or dashboard. Include applicable work through Practice 11 or 12, depending on the group. Aim for up to 15 minutes for the demo. If one video covers both projects, link to the timestamp where the assigned project's demo starts.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** Develop an inventory management system for a clothing boutique that allows the management of products, categories, customers, suppliers, and sales through a relational database. The project aims to optimize inventory control, simplify business operations, improve data organization, reduce errors, and support better decision-making.
- **Models.** Link the [ER diagram](https://github.com/ValeAlonso-star/DB-Coursework-2027-1/blob/entrega-3CV2-Boutique-Style/proyectos/3CV2/Boutique-Style/propio/docs/img/parcial-1/diagrama-er.png), [EER diagram](EER_DIAGRAM_URL), and [complete relational model](P1_RELATIONAL_MODEL_URL), including its tables, keys, and constraints. Explain how you preserved each generalization or specialization, including completeness and disjointness. Include the [editable diagrams](EDITABLE_MODELS_URL) and the [schema script you ran](P1_SCHEMA_URL).
- **Published landing page.** Link the [landing page on GitHub Pages](https://valealonso-star.github.io/practica1-bd/) and the [source tree at the revision submitted for this partial](https://github.com/ValeAlonso-star/practica1-bd/tree/practica31). Identifies **Boutique Style** and the problem of inventory and stock control for garments and accessories, while providing access to the repository (`https://github.com/ValeAlonso-star/practica1-bd`) and the ER, EER, and relational model diagrams in branches `practica2` and `practica3`.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/diagrama-er.png) | Entities, relationships, and cardinalities in the domain |
| [EER diagram](docs/img/parcial-1/diagrama-eer.png) | Extended model elements and constraints |
| [Relational model](docs/img/parcial-1/modelo-relacional.png) | Tables, keys, and correspondence with the EER model |
| [Public landing page](docs/img/parcial-1/landing-page.png) | Published introductory page |


## Partial 2

- **Public application connected to the DBMS.** Link the [application for this partial](https://concave-citable-catwalk.ngrok-free.dev/). Desde una red externa al entorno local (celular) se envió un registro de prueba desde el formulario **Registrar Nuevo Cliente** (`idcliente = 11`, `Valeria Peña`), que viajó por el backend hacia la base de datos `practica1` en PostgreSQL y se verificó mediante consulta `SELECT` en `public.cliente_3fn` por su clave `idcliente = 11`.
- **Architecture.** Link the [diagram of the actual deployment](P2_ARCHITECTURE_URL). Identify technologies, hosts, and any containers. Show how users reach the application over the Internet, including any public hosting, tunnel, domain or DNS, or port forwarding you used. The DBMS can remain on a private network.
- **Schema.** Link the [updated relational diagram](P2_RELATIONAL_DIAGRAM_URL), [migrations and test data](P2_MIGRATIONS_URL), and [normalization and integrity rationale](P2_DESIGN_EVIDENCE_URL). Identify the tables and keys used during registration.
- **Verification.** Consulta ejecutada en `practica1` sobre la tabla `public.cliente_3fn` para comprobar el registro `idcliente = 11` (`Valeria Peña`): `SELECT idcliente, nombre_cliente, apellidos_cliente, correo_cliente, telefono_cliente FROM public.cliente_3fn WHERE idcliente = 11;`.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Entry screen with the public URL visible |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Submitted test record and its identifier |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | Working connection with credentials, connection strings, and other secrets out of view |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | Stored key and fields match the submitted record |

Attach the [architecture diagram](P2_ARCHITECTURE_URL) separately from these four screenshots.

## Partial 3

- **Finished application.** Versión final de **Boutique Style** accesible mediante túnel público ([https://concave-citable-catwalk.ngrok-free.dev](https://concave-citable-catwalk.ngrok-free.dev)) y conectada a la base de datos relacional en PostgreSQL (`practica1`). Mantiene el catálogo/operación de la tienda y el registro y consulta de clientes de los parciales anteriores, verificando persistencia en tablas como `public.cliente_3fn`.
- **Reproduction.** Clonar el repositorio y cambiar a la rama `entrega-3CV2-Boutique-Style`. Configurar las variables de entorno necesarias para la aplicación y PostgreSQL (sin incluir contraseñas ni tokens en el repositorio), levantar los servicios o contenedores correspondientes, aplicar el esquema/migraciones y datos de prueba, y exponer la aplicación si se requiere acceso externo. Para reproducir una operación válida, envía un registro completo desde el formulario correspondiente y comprueba que se guarda en la base de datos; para verificar el rechazo de una operación inválida, intenta enviar datos incompletos o duplicados/inválidos según las restricciones del sistema y confirma que la aplicación o el SGBD lo rechazan.
- **Final models.** Se conserva la correspondencia con el modelo relacional y el esquema implementado en PostgreSQL; el cierre final del diagrama de arquitectura corresponde a Yasuri junto con la actualización de enlaces del modelo final cuando aplique.
- **Demo.** Pendiente de enlazar el video de demostración en YouTube (`ORIGINAL_YOUTUBE_URL`) una vez publicado.
- **Completed extras.** Enlazar aquí las evidencias adicionales cuando correspondan (`ORIGINAL_SQL_INJECTION_LAB_URL` / `ORIGINAL_DATA_CUBE_URL`), cuidando que no contengan datos sensibles.

### Evidence for Partial 3

Include five distinct screenshots of the working final application. Replace the examples with views or results from your own project.


| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | Acceso público a la vista inicial de Boutique Style |
| [Registration](docs/img/parcial-3/02-registro.png) | Formulario de registro con datos de prueba en la operación principal |
| [Query](docs/img/parcial-3/03-consulta.png) | Confirmación del registro guardado (ID 12) en el sistema |
| [Report](docs/img/parcial-3/04-reporte.png) | Vista de colecciones y categorías de la tienda |
| [Validation](docs/img/parcial-3/05-validacion.png) | Validación de campo obligatorio vacío al intentar guardar |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| ALONSO PEÑA VALERIA ELIDE (`ValeAlonso-star`) | Parcial 1 (landing page y estructura del repositorio), Parcial 2 (despliegue y pruebas de persistencia en `public.cliente_3fn`), Parcial 3 (flujo CRUD, pruebas funcionales e integración de evidencias) | [Commits](https://github.com/ValeAlonso-star/DB-Coursework-2027-1/commits/entrega-3CV2-Boutique-Style?author=ValeAlonso-star) |
| PEREZ MATEOS EVELYN YAMILET (`EvelynPerez08`) | Parcial 1 (diagramas ER, EER y modelo relacional), Parcial 2 y Parcial 3 (arquitectura, migraciones y pruebas de backend/BD) | [Commits](https://github.com/ValeAlonso-star/DB-Coursework-2027-1/commits/entrega-3CV2-Boutique-Style?author=EvelynPerez08) |
| GONZALES MARTINEZ IRVIN  | Parcial 1, Parcial 2 y Parcial 3 (apoyo en desarrollo, pruebas y validación del sistema Boutique Style) | [Commits](https://github.com/ValeAlonso-star/DB-Coursework-2027-1/commits/entrega-3CV2-Boutique-Style) |

