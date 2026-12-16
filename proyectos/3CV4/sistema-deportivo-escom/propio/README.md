# Original project · School Sports Management System (ESCOM Deportes)

## Run and verify

- **Tested environment.** PostgreSQL 16 (also targeted: 17 on Neon), PHP 8.3 CLI / PHP 8.2 Apache image with `pdo_pgsql`, Python 3 for the test runner. The end-to-end suite was run on PostgreSQL 16 + PHP built-in server. Docker, Render and Neon runs are done by the team (see "Public demo").
- **Setup (local, no Docker).** From the repository root, with a PostgreSQL superuser available:
  ```bash
  export PGHOST=localhost PGPORT=5432 PGUSER=postgres PGPASSWORD=<your_password>
  bash app/db/construir-base.sh        # builds the whole database from scratch (test passwords only)
  bash app/pruebas/probar-app.sh       # builds it again, starts PHP and runs ~65 HTTP end-to-end checks
  ```
  Test credentials only: roles use `prueba_no_real`, accounts `admin` / `Admin-prueba-2026` and `rosa.vargas@ipn.mx`, `carlos.mendoza@ipn.mx` … (staff log in with their email) / `Personal-prueba-2026`. Sample configuration: [`.env.example`](https://github.com/alexcor7/bd-practica2/blob/v3-final/.env.example). Local with Docker: `cd app && docker compose up --build` → http://localhost:8080 (not run by the author of this README).
- **Submitted revision.** [Source tree at tag `v3-final`](https://github.com/alexcor7/bd-practica2/tree/v3-final).
- **Public demo.** [Public application](https://sistemadeportivo-escom.onrender.com/) (Render + Neon, login required) and [GitHub Pages landing page](https://alexcor7.github.io/BD-Practica2/). The landing page is static; every function that needs the DBMS (registration, login, requests, signatures, reports, administration) is in the Render application. To verify that the online database saved a record: register a student, then in Neon → SQL Editor run `SELECT e.boleta, e.nombre, u.nombre_usuario, u.hash_clave FROM estudiante e JOIN usuario u USING (boleta) WHERE e.boleta = '<boleta>';` (the hash starts with `$2a$`, the password itself is never stored). Deployment steps: [`app/desplegar.md`](https://github.com/alexcor7/bd-practica2/blob/v3-final/app/desplegar.md).

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** ESCOM students who represent the school in sports teams miss classes for trainings and matches and need an official *justificante*. Today the process is paper-based and unverifiable. The system registers students, their team (selección), emergency contacts, medical documents and scholarship eligibility, and lets a student request a justificante that the coach and the sports manager sign.
- **Models.** [ER / EER inventory (PDF)](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica3/proyecto-propio/inventario-eer.docx.pdf), [relational model](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica3/proyecto-propio/Diagrama_relacional.png), [transformation rules (PDF)](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica3/proyecto-propio/Transformaci%C3%B3n.docx.pdf) and [data dictionary (PDF)](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica3/proyecto-propio/Diccionario-de-datos.docx.pdf). The PERSONAL → ENTRENADOR / GESTOR specialization is total and disjoint (discriminator column `tipo` + deferred trigger for totality); see the transformation document. Editable diagrams: TODO_EDITABLE_MODELS_URL. [Schema script](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica3/proyecto-propio/sql/esquema.sql).
- **Published landing page.** [Landing page](https://alexcor7.github.io/BD-Practica2/) · [source at the Partial 1 revision](https://github.com/alexcor7/BD-Practica2/tree/b8dbf55).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | ER diagram without specifiers |
| [EER diagram](docs/img/parcial-1/02-eer.png) | EER in Chen notation, with the PERSONAL_DEPORTIVO specialization into GESTOR_DEPORTIVO / ENTRENADOR |
| [Relational model](docs/img/parcial-1/03-relacional.png) | Tables, keys and correspondence with the EER model |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | The future app web view |

## Partial 2

- **Public application connected to the DBMS.** [Application of this partial](https://sistemadeportivo-escom.onrender.com/): form → PHP API on Render → PostgreSQL on Neon. A test record is submitted and verified by its key (boleta).
- **Architecture.** [Deployment diagram](docs/img/parcial-2/arquitectura-despliegue.png): browser → HTTPS (Render, Docker with Apache+PHP) → SSL (Neon). The DBMS is not exposed to the browser.
- **Schema.** [Normalization and integrity rationale](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica6-8/normalizacion.md), [migrations and test data](https://github.com/alexcor7/bd-practica2/tree/v3-final/practica6-8/migraciones), [integrity tests (Practice 5)](https://github.com/alexcor7/bd-practica2/blob/v3-final/practica5/integridad-almacen.md).
- **Verification.** [Registration check](https://github.com/alexcor7/bd-practica2/blob/v3-final/app/pruebas/probar_app.py) (search for "registro") and the SELECT shown in the Neon SQL Editor.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Capture of the Partial 2 public URL |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Registration in the public page |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | The backend conector(credentials out of view) |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | Database record verification |

[Architecture diagram](docs/img/parcial-2/arquitectura-despliegue.png) is attached separately.

## Partial 3

- **Finished application.** [Final public application](https://sistemadeportivo-escom.onrender.com/) and [submitted revision](https://github.com/alexcor7/bd-practica2/tree/v3-final). It is no longer only the registration form of Partial 2: it has **login and roles** (student, coach, sports manager, administrator), sessions, and the complete justificante workflow:
  - Student: registers with boleta + password (atomic transaction: student + emergency phone + account), sees only their own data, requests and cancels justificantes, and views/prints the issued one.
  - Coach: registers from the sign-up page (the account stays *pending* until the administrator approves it), sees requests of *their* selección, signs (authorize/reject with reason) and schedules activities. Staff log in with their email.
  - Sports manager: validates after the coach; the authorization issues the justificante (J-00001…); dashboard and per-team report.
  - Administrator (everything from the page, no SQL needed): approves or rejects coach sign-ups, creates staff accounts, resets passwords, activates/deactivates/unlocks accounts, creates sports and teams and assigns coaches, schedules activities, reads the access log and runs the scholarship-eligibility evaluation.
  - Security in the database: bcrypt (pgcrypto), lockout after 5 failures (15 min), access log, `SECURITY DEFINER` functions, least-privilege roles (the app role cannot read `usuario` nor insert requests directly), HttpOnly/SameSite sessions, CSRF token, per-endpoint role checks.
- **Reproduction.** [Final schema and scripts](https://github.com/alexcor7/bd-practica2/tree/v3-final/app/migraciones) (014 authentication, 015 signature flow, 016 account management, 017 medical documents), [DB build script](https://github.com/alexcor7/bd-practica2/blob/v3-final/app/db/construir-base.sh), [HTTP end-to-end tests](https://github.com/alexcor7/bd-practica2/blob/v3-final/app/pruebas/probar_app.py) (valid registration and the rejection of invalid operations: duplicate, weak password, foreign selección, wrong signing order, locked account, etc.) and the [automated checks](https://github.com/alexcor7/bd-practica2/blob/v3-final/.github/workflows/app.yml). Practices applicable to this partial: [Practice 4](https://github.com/alexcor7/bd-practica2/tree/v3-final/practica4), [5](https://github.com/alexcor7/bd-practica2/tree/v3-final/practica5), [6–8](https://github.com/alexcor7/bd-practica2/tree/v3-final/practica6-8), [9–12](https://github.com/alexcor7/bd-practica2/tree/v3-final/practica9-12) (views, archive, triggers, procedures, permissions, performance; status: TODO_CONFIRM_STATUS).
- **Final models.** The design changed with tables `usuario` and `acceso_bitacora`. Editable: TODO_FINAL_EDITABLE_MODELS_URL · Exported: TODO_FINAL_EXPORTED_MODELS_URL. Mapping: [`014-autenticacion.sql`](https://github.com/alexcor7/bd-practica2/blob/v3-final/app/migraciones/014-autenticacion.sql) (`usuario` references `estudiante` or `personal_deportivo` through mutually exclusive FKs enforced by a CHECK).
- **Demo.** [YouTube demo](https://youtu.be/YBeDxRJVcYs) 

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| [Entry screen](docs/img/parcial-3/01-inicio.png) | Access to the final system (login) |
| [Registration](docs/img/parcial-3/02-registro.png) | Student self-registration form |
| [Query](docs/img/parcial-3/03-consulta.png) | Coach query: pending requests of their team |
| [Report](docs/img/parcial-3/04-reporte.png) | Manager report: issued justificantes and per-team summary |
| [Validation](docs/img/parcial-3/05-validacion.png) | Wrong password rejected with a generic message |

Extra: [coach sign-up](docs/img/parcial-3/extra-03-registro-entrenador.png), [pending accounts](docs/img/parcial-3/extra-06-admin-cuentas-pendientes.png), [teams](docs/img/parcial-3/extra-07-admin-selecciones.png), [activities](docs/img/parcial-3/extra-10-entrenador-actividades.png), [student view](docs/img/parcial-3/extra-estudiante.png), [printable justificante](docs/img/parcial-3/extra-justificante.png), [administration](docs/img/parcial-3/extra-admin.png).



## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Hazel Alexis Cortés Rios | Interview, models, schema, migrations, landing page, practices1-12, web development, corrections. | [Commits](https://github.com/alexcor7/bd-practica2/commits?author=alexcor7) |
| Luis Villanueva Morales | verification of funcionality | [Commits](https://github.com/alexcor7/bd-practica2/commits?author=luisvillamo13) |

Credits: course templates and statements by Gabriel Hurtado Avilés (ESCOM-IPN); PostgreSQL, PHP, pgcrypto (open source). Generative AI disclosure: Claude (Anthropic) was used as an assistant to draft scripts, queries, tests and documentation. Every team member reviewed the generated material and can explain it; the commits show who integrated each change.
