# Original project · La Mesa — Restaurante

<!-- Replace only the remaining placeholders with your team's actual repository links and evidence. -->

## Run and verify

- **Tested environment.** PostgreSQL through Supabase, Supabase JavaScript client (v2), HTML5, CSS3 and JavaScript. The frontend is hosted on Netlify. A Supabase project and its public URL and publishable/anon key are required.
- **Setup.**
  1. Create or open the Supabase project.
  2. Open the SQL Editor and execute `sql/01_esquema.sql`.
  3. If updating an existing database to the 20 × 10 m restaurant layout, execute `sql/03_actualizar_local_20x10.sql`. This migration updates the tables without resetting the rest of the data.
  4. Configure the Supabase project URL and public key in `js/config.js`. Do not publish private credentials.
  5. Publish the complete application folder on Netlify.
  6. Open the public application and test the reservation, orders and administration sections with the corresponding credentials.
- **Prerequisites.** A Supabase project with PostgreSQL, a web browser and a Netlify account. The application uses the Supabase JavaScript client to communicate with the database.
- **Sample configuration.** `js/config.example.js` (create this file with placeholders, without real credentials).
- **Submitted revision.** [Source tree at the submitted commit or tag](https://github.com/EugenioArr/EA_Ari_Sebastian_proyecto_BD/tree/entrega/proyectos/3CV4/La_Mesa_EugenioA_AlvarezH/propio/LaMesa_Supabase).
- **Public demo.** [Public application on Netlify](https://chimerical-unicorn-dbf174.netlify.app/). The application provides access to the restaurant's reservation, orders and administration modules. GitHub Pages is not used for this deployment.
- **Database verification.** Register a test reservation through the public application. Then open the Supabase SQL Editor and execute:

```sql
SELECT
    reservacion.*,
    cliente.nombre AS nombre_cliente
FROM reservacion
JOIN cliente
    ON reservacion.id_cliente = cliente.id_cliente;
```

The submitted reservation should appear in the query results with the corresponding customer's name.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** La Mesa is a restaurant management system designed to centralize information that would otherwise be handled through separate records or manually. This can lead to duplicated information, lost records and difficulties when searching for reservations, orders, customers or employees. The proposed application brings these operations together in a single system connected to a relational database.
- **Models.** The project uses an extended entity-relationship model and a relational model with 12 tables:
  - `cliente`
  - `telefono_cliente`
  - `empleados`
  - `chef`
  - `mesero`
  - `administrador`
  - `platillo`
  - `chef_platillo`
  - `mesa`
  - `reservacion`
  - `pedido`
  - `detalles_pedido`

  The models include primary keys, foreign keys and relationships to maintain referential integrity.
  
  The employee specialization is represented through the `empleados` table and the subtype tables `chef`, `mesero` and `administrador`. Each subtype uses `id_empleado` as both its primary key and a foreign key to `empleados`. The database structure represents these subtype relationships, but does not enforce total participation or disjointness between the subtypes.

  - [ER diagram](https://github.com/Borshe10/Proyecto-la-mesa/tree/main/Practica-1.--Modelado-Entidad-Relacion)
  - [EER diagram](https://github.com/Borshe10/Proyecto-la-mesa/tree/main/Pr-ctica-2--Modelo-Entidad-Relaci-n-Extendido)
  - [Complete relational model](https://github.com/Borshe10/Proyecto-la-mesa/tree/main/Practica-3.--Transformacion)
  - [Editable diagrams in DBML format](https://github.com/Borshe10/Proyecto-la-mesa/tree/main)
  - [Schema script](https://github.com/Borshe10/Proyecto-la-mesa/tree/main)

- **Published landing page.** [Landing page on GitHub Pages](https://chimerical-unicorn-dbf174.netlify.app/). If the project was not published through GitHub Pages, indicate that the landing page is available through the Netlify deployment instead.
- **Submitted revision.** [Source tree at the revision submitted for this partial](https://github.com/Borshe10/Proyecto-la-mesa/tree/main).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | Entities, relationships and cardinalities in the restaurant domain |
| [EER diagram](docs/img/parcial-1/02-eer.png) | Employee specialization and extended model elements |
| [Relational model](docs/img/parcial-1/03-relacional.png) | Tables, primary keys, foreign keys and correspondence with the EER model |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Introductory page of the restaurant application |

## Partial 2

- **Public application connected to the DBMS.** [Open La Mesa on Netlify](https://chimerical-unicorn-dbf174.netlify.app/). The application communicates with Supabase through the Supabase JavaScript client. To verify the connection, register a test reservation and check that the record appears in the `reservacion` table in PostgreSQL.
- **Architecture.** The application uses a browser-based frontend hosted on Netlify and a PostgreSQL database hosted by Supabase. The frontend communicates with the database through the Supabase API.

  The deployment follows this path:

  `User → Web browser → Netlify → HTML/CSS/JavaScript → Supabase API → PostgreSQL`

  - [Architecture diagram](docs/img/parcial-2/05-arquitectura.png)

  Netlify hosts the application files. Supabase hosts the database and provides the API used by the frontend. The application does not require a locally hosted database or port forwarding.

- **Schema.** The database contains tables for customers, customer telephone numbers, employees, chefs, waiters, administrators, dishes, chef-dish assignments, tables, reservations, orders and order details.
  - [Updated relational diagram](https://github.com/EugenioArr/EA_Ari_Sebastian_proyecto_BD/blob/entrega/proyectos/3CV4/La_Mesa_EugenioA_AlvarezH/propio/docs/img/parcial-1/02-eer.png)
  - [Schema and migration scripts](https://github.com/EugenioArr/EA_Ari_Sebastian_proyecto_BD/tree/entrega/proyectos/3CV4/La_Mesa_EugenioA_AlvarezH/propio/LaMesa_Supabase)
  - [Normalization and referential integrity evidence](https://github.com/EugenioArr/EA_Ari_Sebastian_proyecto_BD/tree/entrega/proyectos/3CV4/La_Mesa_EugenioA_AlvarezH/propio/LaMesa_Supabase)

- **Verification.** The following query retrieves reservations and their corresponding customer names:

```sql
SELECT
    reservacion.*,
    cliente.nombre AS nombre_cliente
FROM reservacion
JOIN cliente
    ON reservacion.id_cliente = cliente.id_cliente;
```

  - [Verification SQL](P2_REGISTRATION_QUERY_URL)

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Application running through its public Netlify URL |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Reservation submitted through the application |
| [Database connection](docs/img/parcial-2/03-backend-sgbd.png) | Connection between the frontend and Supabase, with credentials hidden |
| [SELECT query](docs/img/parcial-2/04-select-registro.png) | Reservation saved in PostgreSQL and associated with its customer |

Attach the [architecture diagram](docs/img/parcial-2/05-arquitectura.png) separately from these four screenshots.

## Partial 3

- **Finished application.** [Final public application](https://chimerical-unicorn-dbf174.netlify.app/) and [submitted source tree](ORIGINAL_SOURCE_TREE_URL). The system centralizes restaurant operations, including reservations, orders, table management, dishes, customers and employees.
- **Reproduction.** The database can be recreated using the SQL schema script. The application can then be configured with the Supabase project URL and public key and deployed through Netlify.
  - [Final schema and scripts](https://github.com/EugenioArr/EA_Ari_Sebastian_proyecto_BD/tree/entrega/proyectos/3CV4/La_Mesa_EugenioA_AlvarezH/propio/LaMesa_Supabase)
  - [Applicable queries and tests](https://github.com/Borshe10/Proyecto-la-mesa/tree/main/P9-12)

  To reproduce a valid reservation, register a customer and submit a reservation with an available table and valid date and time. To verify the result, execute the reservation SELECT query from Partial 2. For an invalid operation, test a reservation that violates one of the application's validation rules and document the result.

- **Final models.** If the model changed during development, include both its editable and exported versions:
  - [Final editable EER and relational models](https://github.com/EugenioArr/EA_Ari_Sebastian_proyecto_BD/tree/entrega/proyectos/3CV4/La_Mesa_EugenioA_AlvarezH/propio/modelos)
  - [Final exported EER and relational models](https://github.com/EugenioArr/EA_Ari_Sebastian_proyecto_BD/tree/entrega/proyectos/3CV4/La_Mesa_EugenioA_AlvarezH/propio/modelos)
  - [Implemented database schema](https://github.com/EugenioArr/EA_Ari_Sebastian_proyecto_BD/tree/entrega/proyectos/3CV4/La_Mesa_EugenioA_AlvarezH/propio/modelos)

- **Demo.** [Complete project demo on YouTube](https://www.youtube.com/watch?v=4_AqvtXyFQg). Aim for a video of up to 15 minutes. If one video covers both projects, link to the timestamp where La Mesa's demonstration begins.
- 
### Evidence for Partial 3

Include five distinct screenshots of the working final application.

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | Access to the final application |
| [Registration](docs/img/parcial-3/02-registro.png) | Successful reservation or customer registration |
| [Query](docs/img/parcial-3/03-consulta.png) | Information retrieved from the database |
| [Report](docs/img/parcial-3/04-reporte.png) | Information or summary presented by the application |
| [Validation](docs/img/parcial-3/05-validacion.png) | Validation rule tested with sample data |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Eugenio Arredondo Ari Sebastian | Database design, relational modeling and application development. | [Commits or pull requests](https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/68) |
| Alvarez Hernandez Miguel Angel | Application development, database implementation and project documentation. | [Commits or pull requests](https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/68) |

**Credits and licenses.** The project uses PostgreSQL through Supabase, the Supabase JavaScript client and Netlify for public hosting. Include the licenses and sources of any external resources or reused code incorporated into the project.

**Use of generative AI.** Generative AI tools were used as support during development, debugging, documentation and preparation of database diagrams. The team reviewed and adapted the resulting work for the project.
