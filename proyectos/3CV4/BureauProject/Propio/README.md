# Personal Project · Bureau-Manager (Condominium Admin Manager)

A condominium management system for generating fees, receipts, and payment reports.
Developed by **INOVA Software** for the Database Systems course (ESCOM-IPN, 2020 Curriculum).

<!-- Text inside [TO COMPLETE] indicates information not included in the portfolio PDF. -->

## Running and verification

- **Tested environment.** PostgreSQL hosted on **Neon**, an **Express/Node.js** backend deployed on **Render**, and a **React 18** frontend deployed on **Vercel**. The project also uses **Neon Object Storage** for private PDF files, **Neon Realtime**, **Resend** for transactional email, and JWT-based authentication.
- **Requirements.** Node.js 18 or 24, an accessible Neon PostgreSQL database, and the environment variables described below. A Resend account and verified sender domain are needed to test email delivery.
- **Installation.** Clone the repository and install the frontend and backend dependencies:

  ```bash
  git clone https://github.com/Francesbran23/proyecto_condominios.git
  cd proyecto_condominios
  npm ci
  npm --prefix back ci
  ```

  Configure the environment variables in `.env.local` at the project root and/or `back/.env`. At minimum, the backend needs `DATABASE_URL`, `AUTH_JWT_SECRET`, `FRONTEND_URL`, `RESEND_API_KEY`, and `RESEND_FROM`. Do not commit real credentials or secrets. An example template is available at `back/.env.example`.

  Apply the database schema and start the application:

  ```bash
  npm --prefix back run db:migrate
  npm start
  ```

  The development launcher starts React at `http://localhost:3000` and Express at `http://localhost:4001`. To run them separately, use `npm --prefix back start` and `npm run client`.

  The migration command reads `DATABASE_URL` from the environment, the root `.env.local`, or `back/.env`, and applies `database/neon-schema.sql`. A local PostgreSQL installation is not required when using the hosted Neon database.

- **Submitted revision.** [Source code at the submitted commit or tag](https://github.com/Francesbran23/proyecto_condominios) [TO COMPLETE: exact commit or tag link].
- **Public demo.**
  - [Public application (Vercel)](https://proyecto-condominios-g2jf.vercel.app/): sign-in, condominium, building, and apartment registration, tenant management, receipt creation, receipt lookup and filtering, payment status updates, PDF receipt downloads, and password recovery.
  - [Landing page (GitHub Pages)](https://francesbran23.github.io/practica3_1/): project overview, problem statement, team, diagrams, and repositories.
  - **How to verify that the online database saved a test record:** On the *New Condominium Registration* screen, submit, for example, the name `Mendivil`. Then run the following query in the Neon SQL console:

    ```sql
    SELECT id_condominio, nombre_condominio, direccion_condominio
    FROM condominio
    WHERE nombre_condominio = 'Mendivil';
    ```

    The result should be one row containing the same values entered in the application.

<p>
  <a href="#midterm-1"><img alt="Go to Midterm 1" src="https://img.shields.io/badge/Midterm%201-6F1D46?style=for-the-badge"></a>
  <a href="#midterm-2"><img alt="Go to Midterm 2" src="https://img.shields.io/badge/Midterm%202-6F1D46?style=for-the-badge"></a>
  <a href="#midterm-3"><img alt="Go to Midterm 3" src="https://img.shields.io/badge/Midterm%203-6F1D46?style=for-the-badge"></a>
  <a href="../readme.md"><img alt="Back to portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>


## Project Images

The following images are stored in the repository under [`docs/img`](docs/img):

### Database diagram
![Database diagram](../docs/img/propio_databse.png)

### ER diagram
![ER diagram](../docs/img/propio_diagrama_err.png)

### Relational diagram
![Relational diagram](../docs/img/propio_diagrama_relacional.png)

### Landing page
![Project landing page](../docs/img/propio_landing_page.png)

### Database SELECT evidence
![Database SELECT query](../docs/img/propio_select_database.png)

---

## Midterm 1

- **Project concept.**
  - **Client:** Edith Quiñones, manager of 12 condominiums with more than 300 apartments and approximately 1,300 residents under her administration.
  - **Problem:** She manually prepares numerous monthly receipts for each apartment to track and report payments. The process is lengthy and repetitive, taking approximately **28 hours per month**.
  - **Beneficiaries:** The property manager and, indirectly, the tenants, who receive clear and timely payment receipts.
  - **Proposal (scope):** Register condominiums, buildings, apartments, and tenants; generate receipts with an itemized breakdown of fees (regular, special, penalties, reserve fund, and previous outstanding balances); search and filter receipts by tenant, date, and category; mark payments as paid; download PDF receipts; and allow the administrator to recover their password.
- **Models.** [EER diagram (Peter Chen notation)](https://Francesbran23/DB-Coursework-2027-1/entrega/proyectos/3CV4/BureauProject/docs/img/propio_diagrama_err.png), and [complete relational model](https://Francesbran23/DB-Coursework-2027-1/entrega/proyectos/3CV4/BureauProject/docs/img/propio_diagrama_relacional.png) . In addition, the [schema script](https://github.com/Francesbran23/proyecto_condominios/tree/main/database).

  The EER model includes a specialization, weak entities, aggregation, and derived attributes. The model was implemented in PostgreSQL (Neon), with an equivalent version in MySQL 8.0:

  | EER element | Relational representation |
  | --- | --- |
  | Condominium → Building → Apartment hierarchy | `condominio`, `edificio`, and `departamento` tables, with chained foreign keys and composite `UNIQUE` constraints: `(id_condominio, nombre_edificio)` and `(id_edificio, numero_departamento)`. |
  | Tenant | `inquilino` table with a foreign key referencing `departamento`, a `UNIQUE` identity constraint, and email validation using `CHECK`. |
  | Administrator | `administrador` table with a unique email, format validation, and a minimum password length. The `password_reset_tokens` table stores the hash of the password recovery token. |
  | Receipt | `recibo` table with references to the condominium, apartment, tenant, and administrator. `CHECK` constraints ensure consistency between `estado_pago` and `fecha_pago`. |
  | Payment Fee specialization | Each subtype has its own table (regular fee, special fee, penalty, reserve fund, and previous outstanding balances), with `monto >= 0` enforced by `CHECK`. The `total_pagado` table combines the five subtypes and the total amount. |

  **Generalization/specialization.** The EER model defines the *Payment Fee* specialization as **total and disjoint**: every fee belongs to exactly one of the five subtypes. [TO COMPLETE: indicate whether the supertype was implemented as a table or absorbed into `recibo` and `total_pagado`, and where each rule is enforced (constraints, foreign keys, or application logic).]

- **Published landing page.** [Landing page on GitHub Pages](https://francesbran23.github.io/practica3_1/) .

### Midterm 1 Evidence

| Screenshot | What it verifies |
| --- | --- |
| ![EER diagram](../docs/img/propio_diagrama_err.png) | Extended model elements and constraints |
| ![Relational model](../docs/img/propio_diagrama_relacional.png) | Tables, keys, and correspondence with the EER model |
| ![Public landing page](../docs/img/propio_landing_page.png) | Published introductory page |

## Midterm 2

- **Public application connected to the DBMS.** [Midterm application](https://proyecto-condominios-g2jf.vercel.app/). It was accessed from a mobile phone using **mobile data** (outside the local network). The test condominium **“Mendivil”** was submitted through *New Condominium Registration*. The application confirmed the operation with “Registration successful,” and the record was verified in Neon using its natural key (`id_condominio = 9`, `direccion_condominio = Mar estrecho num 22`).
- **Architecture.** The deployed architecture is: browser → **React 18 frontend on Vercel** → **Express API on Render** → **PostgreSQL on Neon**. The backend handles authentication and CRUD operations, generates PDF receipts with PDF-Lib, stores private files in Neon Object Storage, uses Neon Realtime for live receipt queries, and sends transactional messages through Resend. The repository README contains the deployment and sequence diagrams.
- **Schema.** [Updated relational diagram](https://Francesbran23/DB-Coursework-2027-1/entrega/proyectos/3CV4/BureauProject/docs/img/propio_diagrama_relacional.png), [migrations and test data](https://github.com/Francesbran23/proyecto_condominios/tree/main/database/migrations), and [normalization and integrity justification](https://github.com/Francesbran23/proyecto_condominios/blob/main/practicanomal.md) (dependencies, candidate keys, 3NF justification, BCNF verification, and a comparative query in RelaX and SQL). The table used for registration is `condominio`, with key `id_condominio`.
- **Verification.** [Verification SQL](../docs/img/propio_select_database.png): the query `SELECT ... WHERE nombre_condominio = 'Mendivil'` returns the row `9 | Mendivil | Mar estrecho num 22`, matching the information entered in the application.

### Midterm 2 Evidence

| Screenshot | What it verifies |
| --- | --- |
| ![Public application entry screen](../docs/img/propio_web_inicio.png) | Login screen with the public URL visible |
| ![Registration flow](../docs/img/propio_web_registro.png) | Test registration submitted and “Registration successful” message displayed |
| ![Backend-to-DBMS connection](../docs/img/propio_databse.png) | Tables visible in the Neon console, with no credentials or connection strings exposed |
| ![SELECT query for the same record](../docs/img/propio_select_database.png) | The key and stored fields match the submitted information |

The [architecture diagram](https://github.com/Francesbran23/proyecto_condominios) is attached separately from these four screenshots.

## Midterm 3

- **Completed application.** [Final public application](https://proyecto-condominios-g2jf.vercel.app/) and [submitted revision](https://github.com/Francesbran23/proyecto_condominios). The main operations were tested over the Internet against the database: sign-in, receipt lookup and filtering, PDF receipt downloads, and private storage of a copy in **Neon Storage**. Password recovery is also included. This covers the data registration requirements from Midterm 2 and the model from Midterm 1 (hierarchy, tenants, receipts, and fee breakdown).
- **Reproduction.** The main PostgreSQL schema is in [`database/neon-schema.sql`](https://github.com/Francesbran23/proyecto_condominios/blob/main/database/neon-schema.sql), and the migration command is `npm --prefix back run db:migrate`. The project also includes [queries and exercises for Practices 9, 10, and 11](https://github.com/Francesbran23/proyecto_condominios/blob/main/practica_9_10_11.md) and the [normalization and integrity report](https://github.com/Francesbran23/proyecto_condominios/blob/main/practicanomal.md). To reproduce the application locally, follow the installation steps above, configure valid environment variables, apply the schema, and run `npm start`. 
- **Demo.** [Full YouTube demo](ORIGINAL_YOUTUBE_URL) [TO COMPLETE: link; maximum 15 minutes]. If a single video covers both projects, link to the timestamp where this project begins.


### Midterm 3 Evidence

| Screenshot | What it verifies |
| --- | --- |
| ![Public entry screen](../docs/img/propio_web_inicio.png) | Access to the final system (Bureau-Manager login screen) |
| ![Registration](../docs/img/propio_web_registro_condom.png) | Successful submission of a record |
| ![Lookup](../docs/img/propio_web_funcionmes.png) | Receipt list with filters by tenant, date, and category |
| ![Report](../docs/img/recibo.png) | “Payment Receipt” showing the fee breakdown and total amount due |


## Contributions and Credits

Bureau-Manager was developed collaboratively by the members of **INOVA Software**. Each team member contributed to a different part of the project, including the initial system and database structure, the integration of online services, academic practice work, documentation, and functional testing.

### Individual Contributions

| Team member | Contributions | Related project work |
| --- | --- | --- |
| **Carapia** | Developed the foundation of the system and worked on the database structure. This included organizing the data model and establishing the tables and relationships required to manage condominiums, buildings, apartments, tenants, administrators, and payment receipts. | Initial system foundation; database model and schema; relational structure and database implementation. |
| **Yerai** | Completed the work corresponding to the last three course practices (Practices 9, 10, and 11). Also worked on connecting and integrating the project's online services, including Vercel, Resend, and Neon, supporting the deployment of the application, database connectivity, and transactional email functionality. | Practices 9–11; deployment and service integration; connection between the application, Neon, and Resend. |
| **Taylin** | Performed tests on the system's reports, checking their operation and the information presented. Also prepared part of the documentation for the normalization practices, contributing to the explanation of the database organization and normalization work. | Report testing; normalization-practice documentation. |

### Collaborative Development

In addition to their individual responsibilities, the team worked toward integrating the components required for the complete condominium management system. The project includes:

- Registration and management of condominiums, buildings, apartments, and tenants.
- Database design and implementation, including tables, relationships, keys, and integrity constraints.
- Backend operations for authentication and data management (CRUD).
- Receipt creation, lookup, and filtering.
- Payment-status updates and PDF receipt generation and downloads.
- Private storage for PDF documents using Neon Object Storage.
- Transactional email functionality through Resend.
- Application deployment with a React frontend on Vercel, an Express/Node.js backend on Render, and PostgreSQL hosted on Neon.
- Academic documentation, database diagrams, normalization work, and evidence for the course practices.

### Project Evidence

The following repository resources provide supporting evidence of the project's implementation and academic work:

- [Main project repository](https://github.com/Francesbran23/proyecto_condominios)
- [Main PostgreSQL schema](https://github.com/Francesbran23/proyecto_condominios/blob/main/database/neon-schema.sql)
- [Database migrations](https://github.com/Francesbran23/proyecto_condominios/tree/main/database/migrations)
- [Practices 9, 10, and 11](https://github.com/Francesbran23/proyecto_condominios/blob/main/practica_9_10_11.md)
- [Normalization and integrity report](https://github.com/Francesbran23/proyecto_condominios/blob/main/practicanomal.md)

****
The other activities were carried out between the three members; however, after some small problems with 2 emails from 2 members, they were uploaded by the member Carapia.
