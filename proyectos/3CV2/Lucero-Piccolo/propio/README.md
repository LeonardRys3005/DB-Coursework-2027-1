# Original project · SUPERMERCADO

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

- **Project idea.** It addresses a very common problem in retail and supermarkets: lack of inventory control, stock discrepancies, and difficulty tracking products, categories, suppliers, and sales operations. This directly affects store owners, employees, suppliers, and customers—causing stockouts, overstocking, slow checkout or restocking workflows, and unreliable records. Our team proposes a structured database system to centralize and standardize supermarket data, supporting reliable transactional operations and analytical reporting.
- **Models.** Link the [ER diagram](docs/img/parcial-1/ModeloER.png), [EER diagram](docs/img/parcial-1/ModeloEER.jpg), and [complete relational model](docs/img/parcial-1/relacional.jpg), including its tables, keys, and constraints. Explain how you preserved each generalization or specialization, including completeness and disjointness. Include the [editable diagrams](docs/editable) and the [schema script you ran](docs/esquema.sql).
- **Published landing page.** Link the [landing page on GitHub Pages](https://luceropenapiccoloamendola.github.io/LandingPage/) and the [source tree at the revision submitted for this partial](P1_SOURCE_TREE_URL).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/ModeloER.png) | Entities, relationships, and cardinalities in the domain |
| [EER diagram](docs/img/parcial-1/ModeloEER.jpg) | Extended model elements and constraints |
| [Relational model](docs/img/parcial-1/relacional.jpg) | Tables, keys, and correspondence with the EER model |
| [Public landing page](docs/img/parcial-1/04-landing-publica2.jpeg) | Published introductory page |

In our EER diagram, `Persona` is specialized into `Cliente`, `Empleado`, and `Proveedores` with disjointness (`d`). We preserved this hierarchy in the relational model by mapping `Persona` as the base entity (with its common identifier and attributes) and representing each subtype (`Cliente`, `Empleado`, `Proveedores`) with its own table referencing the `Persona` primary key, enforcing disjointness so an instance belongs to a single subtype at a time (or checking completeness according to whether every `Persona` must be classified into at least one subtype).

## Partial 2

- **Public application connected to the DBMS.** Link the [application for this partial](https://luceropenapiccoloamendola.github.io/LandingPage/). From outside your local network, verify the path from the form through the backend or API to the DBMS. Submit a test record and verify it by its key.
The credentials you should use are: email: fpiccolo2207@gmail.com, password: FP2207
- **Architecture.** Link the [diagram of the actual deployment](docs/img/Parcial2/Arquitecture_Diagram.jpeg). Identify technologies, hosts, and any containers. Show how users reach the application over the Internet, including any public hosting, tunnel, domain or DNS, or port forwarding you used. The DBMS can remain on a private network.
- **Schema.** Link the [updated relational diagram](docs/img/parcial-1/relacional.jpg), [migrations and test data](docs/migracion.sql), and [normalization and integrity rationale](docs/normalizacion.md). Identify the tables and keys used during registration.
- **Verification.** Link the [verification SQL](docs/img/Parcial2/SQL_DB.jpeg). Match the key or identifiable test value submitted in the application with the result of the SELECT query.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/Parcial2/01-app-entrada.jpeg) | Entry screen with the public URL visible |
| [Registration flow](docs/img/Parcial2/SQL_Web.jpeg) | Submitted test record and its identifier |
| [Backend connection to the DBMS](docs/img/Parcial2/DB_Connection.jpeg) | Working connection with credentials, connection strings, and other secrets out of view |
| [SELECT for the same record](docs/img/Parcial2/SQL_DB.jpeg) | Stored key and fields match the submitted record |

Attach the [architecture diagram](docs/img/Parcial2/Arquitecture_Diagram.jpeg) separately from these four screenshots.

## Partial 3

- **Finished application.** Link the [final public application](https://luceropenapiccoloamendola.github.io/LandingPage/) and the [submitted revision](ORIGINAL_SOURCE_TREE_URL). The final version of the SuperMarket application is a Data Warehouse management and analytics web portal built with HTML, CSS, JavaScript, and the Supabase JS v2 client connected to a PostgreSQL database under a custom dw schema. Through a reusable CRUD engine (CRUD.js), users can filter, paginate, create, update, and delete records across sales (fact_ventas), inventory (fact_inventario), products (dim_producto), clients (dim_cliente), and employees (dim_empleado), alongside visual analytics (menu.html) and automated date creation in dim_tiempo whenever a new sale date is registered.
- **Reproduction.** Link the [final model and scripts](docs/img/parcial-1/estrella.JPG), the [applicable queries and tests](https://github.com/Fkpiccolo22/Practica9-12), and any [automated checks](CHECKS_URL). Include applicable work through Practice 11 or 12, depending on the group. To reproduce a valid registration, start by recording the initial row counts of the affected tables, then execute an INSERT or call a stored procedure (CALL) using test data that satisfies all constraints and business rules; afterward, verify that the record was committed, row counts increased, derived values updated properly, and AFTER triggers logged the audit trail. Conversely, to reproduce the rejection of an invalid operation, record the baseline row counts and attempt an operation or procedure call with test data that intentionally violates a business rule (such as exceeding capacity or passing invalid multi-table parameters), confirming that the BEFORE trigger or procedure validation aborts the transaction with a clear error message and rolls back all changes so the table counts remain identical to their initial state.
- **Final models.** If the design changed, link both the [editable](FINAL_EDITABLE_MODELS_URL) and [exported](FINAL_EXPORTED_MODELS_URL) versions of the final EER and relational models. Explain how they map to the [implemented schema](FINAL_SCHEMA_URL).
- **Demo.** Link the [complete project demo on YouTube](ORIGINAL_YOUTUBE_URL). Aim for up to 15 minutes. If one video covers both projects, link to the timestamp where the original project's demo starts.
- **Completed extras.** Where applicable, link the [SQL injection lab report](ORIGINAL_SQL_INJECTION_LAB_URL) with lab evidence free of sensitive data, and the [data cube evidence](ORIGINAL_DATA_CUBE_URL).

### Evidence for Partial 3

Include five distinct screenshots of the working final application. Replace the examples with views or results from your own project.

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/entrada.JPG) | Access to the final system |
| [Registration](docs/img/parcial-3/registro.JPG) | Successful submission |
| [Query](docs/img/parcial-3/consulta.JPG) | Result that answers a question from the domain |
| [Report](docs/img/parcial-3/resumen.JPG) | Summary presented to the user |
| [Validation](docs/img/parcial-3/validacion.JPG) | A rule verified with test data |

It is important to mention that this page is not open to the general public; access is strictly restricted to administrators and employees. For this demonstration, I logged in as an administrator using the following account: fpiccolo2207@gmail.com, FP2207

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Fiorella Karina del Carmen Piccolo Amendola | Designed and built the EER model and relational model, created and managed the relational database, and developed the data warehouse (DW) for the original project. | [Commits or pull requests](CONTRIBUTIONS_URL) |

Credit data sources, reused code, and their licenses. Disclose any use of generative AI tools in the README.
