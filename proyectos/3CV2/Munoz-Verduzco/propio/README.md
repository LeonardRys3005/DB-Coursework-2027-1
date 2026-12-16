# Original project · Veterinary Clinic
 
<!-- Replace the placeholder links and paths with your team's work. -->
 
## Run and verify
 
- **Tested environment.** PostgreSQL 17 (Docker image `postgres:17`), PHP 8.3 + Apache (`php:8.3-apache`) with the `pgsql`/`pdo_pgsql` extensions, Docker Compose project `clinica-vet`. Web on port 8080, database published only on `127.0.0.1:5435` for pgAdmin. Prerequisites: Docker and ngrok.
- **Setup.** From the `propio/app` folder of this repository: copy `.env.example` to `.env` and change the passwords (never committed), then
  ```bash
  docker compose up -d --build      # builds the web image; the db runs the scripts in db/initdb on first start
  ngrok http 8080                   # publishes the web container (static free domain)
  ```
  The web container connects to the database as the least-privilege role `usr_app`. Sample configuration: `.env.example`.
- **Submitted revision.** Link the [source tree at the submitted commit or tag](https://github.com/jcmj3256-collab/DB-Coursework-2027-1/tree/main/proyectos/3CV2/Munoz-Verduzco/propio/app).
- **Public demo.** [Public application](https://grimace-platypus-stegosaur.ngrok-free.dev) (only while the team computer is running) and [GitHub Pages](https://jcmj3256-collab.github.io/Practica_2/) (static landing, no database). The application offers Agenda, Pets, Owners, Veterinarians and Treatments, each with create/edit/delete. To verify persistence, register an owner with a recognizable code (for example 9001) and run `SELECT codigo_dueno, nombre, apellidos, telefono FROM dueno WHERE codigo_dueno = 9001;` against the database.
 
<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>
 
## Partial 1
 
- **Project idea.** Describe the problem, who it affects, and what your team proposes.
- **Models.** Link the [ER diagram](docs/img/parcial-1/ModeloER.png), [EER diagram](docs/img/parcial-1/Modelo_EER.png), and [complete relational model](docs/img/parcial-1/Modelo_Relacional.png), including its tables, keys, and constraints. Explain how you preserved each generalization or specialization, including completeness and disjointness. Include the [editable diagrams](https://github.com/jcmj3256-collab/Practica_2/tree/main/modelos_ejercicio4) and the [schema script you ran](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica_4/Practica4_Archivos/Esquema.sql).
- **Published landing page.** Link the [landing page on GitHub Pages](https://jcmj3256-collab.github.io/Practica_2/) and the [source tree at the revision submitted for this partial](https://github.com/jcmj3256-collab/Practica_2/tree/main/docs).
 
### Evidence for Partial 1
 
| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/ModeloER.png) | Entities, relationships, and cardinalities in the domain |
| [EER diagram](docs/img/parcial-1/Modelo_EER.png) | Extended model elements and constraints |
| [Relational model](docs/img/parcial-1/Modelo_Relacional.png) | Tables, keys, and correspondence with the EER model |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Published introductory page |
 
## Partial 2
 
- **Public application connected to the DBMS.** Link the [application for this partial](https://grimace-platypus-stegosaur.ngrok-free.dev). From outside your local network, verify the path from the form through the backend or API to the DBMS. Submit a test record and verify it by its key.
- **Architecture.** Link the [diagram of the actual deployment](docs/arquitectura.png). Identify technologies, hosts, and any containers. Show how users reach the application over the Internet, including any public hosting, tunnel, domain or DNS, or port forwarding you used. The DBMS can remain on a private network.
- **Schema.** Link the [updated relational diagram](docs/img/parcial-1/Modelo_Relacional.png), [migrations and test data](https://github.com/jcmj3256-collab/Practica_2/tree/main/Practica_4/Practica4_Archivos/migraciones), and [normalization and integrity rationale](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica6-8/normalizacion.md). Identify the tables and keys used during registration.
- **Verification.** The owner registered from the public application (code `9001`) is checked in pgAdmin with `SELECT codigo_dueno, nombre, apellidos, telefono FROM dueno WHERE codigo_dueno = 9001;`, and the row matches the submitted record.
 
### Evidence for Partial 2
 
| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/imgParcial2/01-app-entrada.jpeg) | Entry screen with the public URL visible |
| [Registration flow](docs/imgParcial2/02-app-registro.jpeg) | Submitted test record and its identifier |
| [Backend connection to the DBMS](docs/imgParcial2/03-backend-sgbd.png) | Working connection with credentials, connection strings, and other secrets out of view |
| [SELECT for the same record](docs/imgParcial2/04-select-registro.png) | Stored key and fields match the submitted record |
 
Attach the [architecture diagram](docs/arquitectura.png) separately from these four screenshots.
 
## Partial 3
 
- **Finished application.** Link the [final public application](https://grimace-platypus-stegosaur.ngrok-free.dev) and the [submitted revision](https://github.com/jcmj3256-collab/DB-Coursework-2027-1/tree/main/proyectos/3CV2/Munoz-Verduzco/propio/app). Describe what the final version does and how it demonstrates the requirements of the first two partials.
- **Reproduction.** Link the [final model and scripts](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica_4/Practica4_Archivos/Esquema.sql), the [applicable queries and tests](https://github.com/jcmj3256-collab/Practica_2/tree/main/practica9-10). Include applicable work through Practice 11 or 12, depending on the group. Explain how to use test data to reproduce a valid registration and the rejection of an invalid operation.
- **Final models.** If the design changed, link both the [editable](https://github.com/jcmj3256-collab/Practica_2/tree/main/modelos_ejercicio4) and [exported](docs/img/parcial-1/Modelo_EER.png) versions of the final EER and relational models. Explain how they map to the [implemented schema](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica_4/Practica4_Archivos/Esquema.sql).
- **Demo.** [Complete demo video](https://github.com/jcmj3256-collab/Practica_2/releases/tag/video-final), attached as a GitHub release ([YouTube copy](https://youtu.be/0ROnm81CHyc), under appeal); the original project's demo starts at 0:00.
- **Completed extras.** [SQL injection lab report](docs/extras/sql-injection-report.md): seven injections against a deliberately vulnerable owner search, run only on the local database, compared with the parameterized version used by the final application.
 
### Evidence for Partial 3
 
| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/imgParcial3/01-inicio.png) | Access to the final system |
| [Registration](docs/imgParcial3/02-registro.png) | Successful submission |
| [Query](docs/imgParcial3/03-consulta.png) | Result that answers a question from the domain |
| [Report](docs/imgParcial3/04-reporte.png) | Summary presented to the user |
| [Validation](docs/imgParcial3/05-validacion.png) | A rule verified with test data |
 
## Contributions and credits
 
| Team member | Contribution | Evidence |
| --- | --- | --- |
| José Carlos Muñoz Jaimes (@jcmj3256-collab) | web application deployment (Docker + ngrok), normalization and relational algebra (Practices 6-10), diagrams | [Commits](https://github.com/jcmj3256-collab/Practica_2/commits?author=jcmj3256-collab) |
| Fernando García Verduzco (@FERVERDZ18) | queries, triggers and stored procedures (Practices 11-12), application pages | [Commits](https://github.com/jcmj3256-collab/Practica_2/commits?author=FERVERDZ18) |
 
Data: test data generated by the team. Fonts: Google Fonts (Bricolage Grotesque, Public Sans). Generative AI: we used Claude (Anthropic) to help explain concepts, draft SQL and Markdown, and check results; every reported result was produced by running the statements on our own database.
 
