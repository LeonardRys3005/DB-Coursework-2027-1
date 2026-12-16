# Original project · Car Dealership Sales and Rental System


## Run and verify

- **Tested environment.** PostgreSQL 16 in Docker for local work and PostgreSQL 18.7 on Neon for the online database. Backend in Python 3.12 (`python:3.12-slim` image) with FastAPI 0.165.0, Uvicorn 0.54.0, psycopg 3.3.9 and Pydantic 2.14.4. Static frontend in HTML, CSS and JavaScript served by the same FastAPI application. Requires Docker Engine with Docker Compose v2. The database listens on port 5432 and the application on port 8000.
- **Setup.** Everything is defined in `compose.yaml`. The `db` service mounts `initdb/`, which creates the schema, applies the numbered migrations (`migraciones/` and `practica9-12/migraciones/`, plus `Pagina-Web/backend/migrations/`) and imports the test data from `proyecto-propio/datos/`. The `runner` service rebuilds the database from the same scripts and then runs every query and test. From the repository root:

  ```bash
  docker compose up --abort-on-container-exit --exit-code-from runner
  ```
 
  Keep only the database running and open a console on it:
 
  ```bash
  docker compose up -d db
  docker exec -it pg-proyectoBDD psql -U postgres -d ProyectoBDD
  ```
 
  The sample configuration file is [`.env.example`](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/.env.example), which holds test-only values. To load the same schema and data into an online database, set `DATABASE_URL` and run `docker compose --profile nube run --rm cargar-nube`.
- **Submitted revision.** [Source tree at commit `5edfd34`](https://github.com/romerosj26/Proyecto-BDD/tree/5edfd34).
- **Public demo.** The [public application](https://concesionaria-ipn.onrender.com) is the full system: login, clients, vehicles, sales and rentals backed by the Neon database. The [landing page on GitHub Pages](https://romerosj26.github.io/Proyecto-BDD/) introduces the project and links the diagrams and the repository. The application requires signing in. Accounts are created with `python proyecto-propio/datos/generar_usuarios.py`, which stores only an Argon2 hash, so no password is kept in the repository; a test administrator account is available to the instructor on request. To verify that the online database saved a test record, sign in, open the clients module, register a client with the email `prueba.parcial2@example.com`, then connect to the Neon database with a SQL client and run the third query in [`docs/verificacion-registro.sql`](docs/verificacion-registro.sql).

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** A car dealership that sells new and used vehicles and also rents them by the day keeps its clients, employees, inventory, sales and rentals in separate files. That makes it easy to sell a car that is already rented, to double-book a vehicle, or to lose the price that was agreed in a sale. The system gives the dealership staff a single database and a web application that registers clients and vehicles, records sales with one line per vehicle, schedules rentals without overlapping periods, stores the delivery and return inspections, and restricts what each role can do. It serves the dealership's administrators and sales and rental employees. The scope covers inventory, clients, sales, rentals and inspections, user accounts and a configuration record. Payments, accounting and online sales are out of scope.
- **Models.** [ER diagram](docs/img/parcial-1/01-er.png), [EER diagram](docs/img/parcial-1/02-eer.png) and [complete relational model](docs/img/parcial-1/03-relacional.png), with its tables, keys and constraints. The EER is also available in [Crow's Foot notation](docs/modelos/eer-crows-foot.pdf). The [editable diagrams](docs/modelos) and the [schema script that was run](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/proyecto-propio/sql/esquema.sql) are linked here.
  - **Generalization of `Vehiculo`.** The supertype is the table `Vehiculo` with the attributes shared by every vehicle. The subtypes `VehiculoVenta` and `VehiculoRenta` are separate tables whose primary key `idVehiculo` is also a foreign key to `Vehiculo` with `ON DELETE CASCADE`, so a subtype row cannot exist without its vehicle. The hierarchy is **overlapping**: no constraint prevents the same `idVehiculo` from appearing in both subtype tables, which lets a vehicle be offered for sale and for rent. It is **total**: every vehicle is meant to have sale data, rental data or both. The application creates the vehicle together with its subtype data, but the DBMS does not enforce totality, because the schema allows a `Vehiculo` row without a subtype row. The rules that depend on the subtype are enforced in the database: `DetalleVenta` references `VehiculoVenta`, so only vehicles offered for sale can be sold; `Renta` references `VehiculoRenta`, so only vehicles offered for rent can be rented; the triggers `trg_detalleventa_validar` and `trg_renta_validar` require the vehicle to be `Disponible`; and the exclusion constraint `ex_renta_sin_traslape` rejects overlapping rentals of the same vehicle.
- **Published landing page.** [Landing page on GitHub Pages](https://romerosj26.github.io/Proyecto-BDD/) and the [source tree at the revision submitted for this partial](https://github.com/romerosj26/Proyecto-BDD/tree/4df9a4c).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | The entities of the dealership (client, employee, user, vehicle, sale, rental, inspection, configuration, audit log and the two archives), their relationships and the (min,max) cardinalities, with the sale and rental data of a vehicle shown as its attributes |
| [EER diagram](docs/img/parcial-1/02-eer.png) | The same domain with the extended elements: the weak entity `DetalleVenta` and its identifying relationship, composite, multivalued and derived attributes, total participation, and the overlapping and total specialization of `Vehiculo` into `VehiculoVenta` and `VehiculoRenta` |
| [Relational model](docs/img/parcial-1/03-relacional.png) | The 15 tables with their primary and foreign keys, `UNIQUE`, `CHECK`, `DEFAULT` and exclusion constraints, `ON DELETE` rules, and how each EER element, including the supertype and subtype tables, is represented |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | The landing page published on GitHub Pages at its public URL, with the project name, the problem it addresses and the access to the diagrams and the repository |

## Partial 2

- **Public application connected to the DBMS.** [Application for this partial](https://concesionaria-ipn.onrender.com). The request goes from the browser to the web service on Render, which runs the FastAPI backend, and from there to PostgreSQL on Neon. To verify it from outside the local network, open the public URL from a different network, sign in with a test administrator account, open the clients module and register a client with the email `prueba.parcial2@example.com`. Then connect to the Neon database and look the record up by that unique email with the SELECT in [`docs/verificacion-registro.sql`](docs/verificacion-registro.sql). The first query of that file also proves the connection to the database.
- **Architecture.** [Diagram of the actual deployment](docs/img/parcial-2/arquitectura.png). The browser reaches the application over HTTPS through Render's public hosting. The backend runs in a Docker container built from `python:3.12-slim`, and the database stays on Neon, reachable only with the connection string stored as a secret environment variable.
- **Schema.** [Updated relational diagram](docs/modelos/modelo-relacional.pdf), [migrations and test data](https://github.com/romerosj26/Proyecto-BDD/tree/5edfd34/migraciones) and [normalization and integrity rationale](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/normalizacion.md). Registration uses the tables `Cliente` and `TelefonoCliente`, with keys `idCliente` and `(idCliente, telefono)`; the unique key `correo` identifies the test record.
- **Verification.** [Verification SQL](docs/verificacion-registro.sql). The email submitted in the application is matched with the result of the SELECT.

- **Practices 6 to 8.** Normalization decision: the rental history arrives as one flat table, `rentaPlana`, and is decomposed into `vehiculo`, `cliente`, `empleado` and `renta`. The [normalization analysis](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/normalizacion.md) lists the functional dependencies and their minimal cover, the candidate keys from the attribute closures, the step-by-step justification of 3NF, the BCNF check of the four resulting relations, and the lossless-join and dependency-preservation proofs. Query compared in RelaX and SQL: [query 01 of the algebra document](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/algebra.md) gives the relational algebra, its [tree in RelaX](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/evidencias/relax/01-arbol.png), the [result in RelaX](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/evidencias/relax/01-resultado.png) and the [SQL](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/consultas/01-vehiculos-recientes-disponibles.sql); PostgreSQL returns six rows and the equivalence check reports 0 differing rows.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | The application served over HTTPS at `concesionaria-ipn.onrender.com`, opened from outside the local network, showing the sign-in screen with the URL in the address bar |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | The test client `prueba.parcial2@example.com`, registered through the form after signing in, listed with the identifier the database assigned |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | The `/db-check` endpoint of the public backend answering from a terminal: the FastAPI service reaches PostgreSQL on Neon and reports the database, the role and the server version, with no password or connection string visible |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | The SELECT by the unique email, run directly against the Neon database from a terminal, returns the same client that was submitted, with its key and fields, so the record was stored |
 
The [architecture diagram](docs/img/parcial-2/arquitectura.png) is attached separately from these four screenshots.

## Partial 3

- **Finished application.** [Final public application](https://concesionaria-ipn.onrender.com) at the [submitted revision](https://github.com/romerosj26/Proyecto-BDD/tree/5edfd34). The final version adds searchable selectors for clients, vehicles and employees, search and pagination across all records, sale registration with one line per vehicle, rentals without overlapping periods, role-based access and a configuration screen. It builds on the schema, constraints and triggers delivered in the first two partials.
- **Reproduction.** [Final model and scripts](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/proyecto-propio/sql/esquema.sql), [queries and tests of Practices 9 to 12](https://github.com/romerosj26/Proyecto-BDD/tree/5edfd34/practica9-12) and the automated checks (`docker compose up --abort-on-container-exit --exit-code-from runner`). The checks rebuild the database from the versioned scripts, load the test data and run all the queries and tests. To reproduce a valid registration, sign in with a test account and create a sale of a `Disponible` vehicle in the application; the vehicle becomes `Vendido` and the sale total is recalculated by the trigger. To reproduce a rejected operation, try to sell the same vehicle again or to rent a vehicle during a period that overlaps an active rental; the database rejects both.
- **Final models.** The [editable](docs/modelos) and [exported](docs/modelos) versions of the final EER and relational models. They describe the 15 tables of the [implemented schema](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/proyecto-propio/sql/esquema.sql), including `Usuario`, `Configuracion`, `Auditoria` and the two archive tables.
- **Demo.** [Complete project demo on YouTube](https://youtu.be/ZFG6hP2Cnfc).


- **Practices 9 to 12.** The integrated block our group worked on, up to Practice 12: [tuple and domain relational calculus](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/practica9-12/calculo.md) and [portability to a second DBMS, SQLite](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/practica9-12/portabilidad.md) (Practices 9 and 10); [team queries](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/practica9-12/consultas.md) and [effect of an index on performance](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/practica9-12/rendimiento.md) (Practices 10 and 11); [triggers](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/practica9-12/disparadores.md), [stored procedures](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/practica9-12/procedimientos.md) and [updated permissions](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/practica9-12/permisos.md) (Practice 12). The container runs the tests of this block with `docker compose up --abort-on-container-exit --exit-code-from runner`. Individual file: [Romero Sayun](https://github.com/romerosj26/Proyecto-BDD/blob/5edfd34/practica9-12/integrantes/2025630298/RomeroSayun.md).

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | The final system reachable from the Internet at its public URL, showing the sign-in screen |
| [Registration](docs/img/parcial-3/02-registro.png) | A successful registration in the final application, with the confirmation and the values stored for it, including the total calculated by the database trigger |
| [Query](docs/img/parcial-3/03-consulta.png) | Live search with the searchable selector over the whole set of records, narrowing clients or vehicles as the user types |
| [Report](docs/img/parcial-3/04-reporte.png) | The dashboard indicators that summarize the data stored in the database |
| [Validation](docs/img/parcial-3/05-validacion.png) | A business rule enforced with test data: the system rejects an operation that breaks it, such as selling a vehicle that is already sold or renting one in an overlapping period |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Romero Sayún Jonathan | Partials 1 to 3: database design and models, migrations, backend and web application, deployment on Render and Neon, Practices 4 to 12 | [Commits](https://github.com/romerosj26/Proyecto-BDD/commits/main?author=romerosj26) |
| Morales Gonzales Emmanuel | Partial 1: EER and relational modeling work from Practices 2 and 3 | [Commits](https://github.com/romerosj26/Proyecto-BDD/commits/main?author=EMMAUELMG15) |
 
The vehicle catalog comes from a public dataset of new car prices in Mexico. Clients come from a client file the team gathered; employees, users, phones, sale offers, historical rentals and sales are fictitious test data generated with a fixed random seed.
 
Generative AI was used in this project. Claude (Anthropic) helped draft the migrations, parts of the web application code and the documentation.
