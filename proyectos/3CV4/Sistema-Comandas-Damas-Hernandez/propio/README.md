# Original project · Sistema de Comandas Profesional

An order-taking system for an event hall. Waiters take each table's orders from the app, the kitchen and the bar prepare them, and the cashier charges each account, including the packages the host contracted in advance. The database sits behind a C server, and a Qt client runs on desktop, Android and in any browser.

| | Link |
| --- | --- |
| Database repository (schema, migrations, practices) | [Actronix09/BD-Sistema-de-Comandas](https://github.com/Actronix09/BD-Sistema-de-Comandas) |
| Application repository (C server and Qt client) | [Actronix09/Sistema-de-Comandas](https://github.com/Actronix09/Sistema-de-Comandas) |
| Landing page | <https://actronix09.github.io/BD-Sistema-de-Comandas/> |
| Public application | <https://actronix09.github.io/Sistema-de-Comandas/> |

## Run and verify

- **Tested environment.** PostgreSQL 16.4 (`postgres:16.4-alpine`) and a C server built on Debian 13 with civetweb 1.16, cJSON 1.7.18, libpq 17.12 and libsodium 1.0.18, both in Podman containers. The client is Qt 6.8.3 / QML, compiled to WebAssembly with Emscripten 3.1.56 for the browser. The database listens on `localhost:5433` and the server on `localhost:9000`. Prerequisites: Podman with `podman compose`, and both repositories cloned side by side.
- **Setup.** In the application repository, copy [`.env.example`](https://github.com/Actronix09/Sistema-de-Comandas/blob/98ea7b4/.env.example) to `.env`, set `COMANDAS_SQL` to the `sql/` folder of the database repository and change every password. Then:

  ```bash
  podman compose up -d --build                             # database + C server; the schema, migrations and sample data load on first start
  python3 servidor-c/pruebas/probar.py 9000 --bd           # connection, login and orders
  python3 servidor-c/pruebas/probar_operaciones.py 9000    # a full night at the hall
  ```

  In the database repository, `make -C sql pruebas` rebuilds a test database and runs the domain and integrity tests: 39 rejected inserts and 16 valid cases. The [Practices 9–12 container](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/entorno/practica9-12) runs the same checks in GitHub Actions.
- **Submitted revision.** Database [`92f4ca1`](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca14d8380a4c86a4452a5096daa922a9ab85) and application [`98ea7b4`](https://github.com/Actronix09/Sistema-de-Comandas/tree/98ea7b471b092b65741006a5ac61916f399ea08e).
- **Public demo.** The [public application](https://actronix09.github.io/Sistema-de-Comandas/) is the complete client in demo mode, with quick-login buttons for waiter, kitchen, bar, cashier and administrator (password `Demo_123.`). It talks to the real database on our home server, which resets the demo data every night at 3:30. The [landing page](https://actronix09.github.io/BD-Sistema-de-Comandas/) presents the problem, the diagrams and the documents. To verify a record, open an account and send an order as *Mesero 1*, then look it up by its key in the database (see [Partial 2](#partial-2)).

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** Event halls still take orders on paper or with spreadsheets: orders get lost between the table, the kitchen and the bar, nobody knows what each table has consumed, and charging the packages the host paid for in advance ends in disputes. We interviewed the owner of a hall and designed a database where every order (*comanda*) belongs to an account, every account to a table, and every table to an event. Read the [case study](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/practica1/CasoDeEstudio.md) and the [interview](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/practica1/Entrevista.md).
- **Models.** [ER diagram](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/modelo/diagrama-er.png), [EER diagram](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/modelo/diagrama-eer-chen.png) (also in [Crow's Foot](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/modelo/diagrama-eer-crowsfeet.png)) and [complete relational model](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/modelo/diagrama-relacional.png). The ER and EER `.svg` files are editable in draw.io ([`modelo/`](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/modelo)).
  - *Mesa* and *Cuenta* are weak entities identified by *Evento*: their keys are `(numero_evento, numero_mesa)` and `(numero_evento, secuencial)`.
  - The specialization of *Usuario* into *Mesero*, *Bar/Cocina* and *Cajero/Administrador* is **total and disjoint**. `usuario` stores a `rol` discriminator, and each subclass table repeats it as a fixed value and references `usuario` with a two-column foreign key `(id_usuario, rol)`, so a user cannot appear in two subclasses (disjointness). A deferred constraint trigger checks at commit time that every user has a row in the subclass of its role (totality).
  - The mapping of every EER element to tables, keys and constraints is in [`ModeloRelacional.md`](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/practica3/ModeloRelacional.md), with the [transformation rules](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/practica3/ReglasDeTransformacion.md) and the [data dictionary](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/practica3/DiccionarioDeDatos.md). The schema we ran is [`sql/esquema.sql`](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/sql/esquema.sql).
- **Published landing page.** [Landing page on GitHub Pages](https://actronix09.github.io/BD-Sistema-de-Comandas/), built in [`web/`](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/web), added in [`ec33b3b`](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/ec33b3b). It was presented with the [Partial 1 slides](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/exposicion/Exposicion-primer-parcial.pdf).

### Evidence for Partial 1

Web pages were captured in Zen with a clean profile.

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | Entities, relationships and cardinalities of the hall, opened from its public URL |
| [EER diagram](docs/img/parcial-1/02-eer.png) | Weak entities, the ternary relationship *Acuerda* and the disjoint, total specialization of *Usuario*, in the landing page's full-size viewer |
| [Relational model](docs/img/parcial-1/03-relacional.png) | The 20 tables with their keys and the 27 foreign keys in crow's foot notation, in the landing page's viewer at 67 % so it fits |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | The published page with the project name, problem and team |

## Partial 2

- **Public application connected to the DBMS.** The [public application](https://actronix09.github.io/Sistema-de-Comandas/) loads from GitHub Pages and talks to the C server through a WebSocket that enters our home server through Tailscale Funnel. As *Mesero 1* we opened the account «Prueba desde explorador» (`231-1-9`) on table 1 and sent one taco, which created order `37530`. The `SELECT` by that same key returns the stored row.
- **Architecture.** [Deployment diagram](docs/img/parcial-2/arquitectura.png), made with Mermaid ([source](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/modelo/diagrama-arquitectura.mmd)). Browser → GitHub Pages (`actronix09.github.io`, HTTPS) → Tailscale Funnel (`wss://lilyth.tail2ed638.ts.net`, public DNS and TLS, no router ports opened) → `tailscale` container → C server (`comandas-servidor`, port 9000, only accepts the published page's `Origin`) → PostgreSQL 16.4 (`comandas-db`, bound to `127.0.0.1`, never exposed). The host is a PC at home running Fedora CoreOS with Podman.
- **Schema.** [Updated relational diagram](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/modelo/diagrama-relacional.png), [migrations](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/sql/migraciones) and [sample data](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/sql/datos-ejemplo.sql). The normalization of `bar_cocina` (Practices 6–8) is in [`normalizacion.md`](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/practica6-8/normalizacion.md), with its dependencies, candidate keys, 3NF justification and BCNF check; it led to migration `004-estacion.sql`. Registration writes `cuenta`, keyed by `(numero_evento, secuencial)`, and `comanda`, keyed by `id_comanda` with a foreign key to its account.
- **Verification.** The [verification SQL and its output](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/evidencias/entrega-final/parcial2/04-select-registro.txt) match order `37530` and account `(231, 9)` with what the application showed. A query compared in RelaX and SQL is in [`algebra.md`](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/practica6-8/algebra.md).

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | The public page in Zen, already connected to `lilyth.tail2ed638.ts.net` and showing the event in progress |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Order sent from the public page: «Prueba desde explorador» `231-1-9`, one taco, pending at 1:47. [Confirmation step](docs/img/parcial-2/02a-app-confirmar.png) |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | Funnel pointing to port 9000, the running containers, PostgreSQL's session for `app_comandas` from the server, and the server log with `OP_CREAR_CUENTA` and `OP_CREAR_PEDIDO`. No passwords or connection strings are shown |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | `id_comanda = 37530` and account `(231, 9)` stored with the submitted values |
| [Architecture diagram](docs/img/parcial-2/arquitectura.png) | The deployment from the browser to PostgreSQL, with where each component runs and its version |
| [Database constraints](docs/img/parcial-2/05-restricciones.png) | Queried from `pg_constraint` on the demo database on 14 December 2026: every one of the 20 tables has its primary key, plus 27 foreign keys, 4 `UNIQUE`, 46 `CHECK` and 14 triggers. Below, the `CHECK` rules of `comanda` and `pago`, such as a cancelled order always naming the cashier who cancelled it, or a tip never exceeding the payment |

## Partial 3

- **Finished application.** The [final public application](https://actronix09.github.io/Sistema-de-Comandas/) at the [submitted revision](https://github.com/Actronix09/Sistema-de-Comandas/tree/98ea7b471b092b65741006a5ac61916f399ea08e) covers the whole night at the hall: waiters take orders per table and account, kitchen and bar move each order through its states, the cashier charges accounts (calling the `registrar_pago` procedure) and the administrator manages products, packages, events and the audit log. Every rule from Partials 1 and 2 is enforced by the database itself through domains, constraints, triggers and the application role's minimal permissions.
- **Reproduction.** Final [schema](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/sql/esquema.sql) and [migrations 001–008, 099 and 100](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/sql/migraciones). `make -C sql pruebas` reproduces 16 valid registrations ([`pruebas-validas.sql`](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/sql/pruebas-validas.sql)) and 39 rejected operations ([`inserts-rechazados.sql`](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/sql/inserts-rechazados.sql)). [Automated checks](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/.github/workflows/practica9-12.yml) run on every pull request: [#49](https://github.com/Actronix09/BD-Sistema-de-Comandas/pull/49) passes and [#50](https://github.com/Actronix09/BD-Sistema-de-Comandas/pull/50) fails on purpose.
- **Practices.** Our group worked through Practice 12:
  - [Practice 1](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/docs/practica1): research, case study and environment.
  - [Practice 2](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/docs/practica2): article readings and EER model.
  - [Practice 3](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/docs/practica3): relational model and DDL.
  - Practices [4](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/docs/practica4) and [5](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/docs/practica5): domains, data loading, permissions and referential integrity.
  - [Practices 6–8](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/docs/practica6-8): normalization, relational algebra and container.
  - [Practices 9–12](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/docs/practica9-12): relational calculus, views, queries, triggers, procedures, performance and the integration workflow.
- **Final models.** The relational model changed through the migrations, and its [final diagram](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/modelo/diagrama-relacional.svg) is regenerated from the database catalog. It shows the 20 tables of the [implemented schema](https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca1/sql/migraciones), including `estacion` (migration 004), `comanda_historica` (006) and `bitacora` (007). The full write-up is the [project report](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/docs/LaTeX/Proyecto%20BD.pdf).
- **Demo.** [YouTube demo, from 17:30](https://youtu.be/esat5GoIlaw?t=1050): we show the application and its database live. The same video explains the diagrams from [4:30](https://youtu.be/esat5GoIlaw?t=270).
- **Completed extras.** None beyond the practices.

### Evidence for Partial 3

Six distinct screenshots of the final version. The first five were taken on 11 December 2026, the night of our final presentation, and the tables on 14 December 2026.

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | Anyone opens the app in a browser, sees the event in progress read from the database and logs in with a demo account |
| [Kitchen](docs/img/parcial-3/02-cocina.png) | Main operation: the kitchen receives the waiters' orders, grouped as pending, in preparation and ready |
| [Stored data](docs/img/parcial-3/03-consulta.png) | The event's orders queried in PostgreSQL, with account, product, state, waiter and price |
| [Cashier](docs/img/parcial-3/04-caja.png) | Another function: open accounts with their balance, ready to be charged |
| [Validation](docs/img/parcial-3/05-validacion.png) | The triggers that enforce the business rules and the payment and event-closing procedures, with who may run them |
| [Tables of the system](docs/img/parcial-3/06-tablas.png) | The 20 tables of the demo database with their columns, rows counted with `count(*)` and size. The demo data is reset every night at 3:30, so the row counts change from day to day |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Damas Garnica Adrian ([@Actronix09](https://github.com/Actronix09)) | Interview and case study, ER/EER and relational models, schema and migrations, landing page, C server, Qt client, public demo and its home-server deployment; Practices 6–12 of the original project | [Database commits](https://github.com/Actronix09/BD-Sistema-de-Comandas/commits?author=Actronix09) · [Application commits](https://github.com/Actronix09/Sistema-de-Comandas/commits?author=Actronix09) |
| Hernandez Barrios Samuel Rodrigo ([@Samuel-Hdzx07](https://github.com/Samuel-Hdzx07)) | Charging rules for packages, his sections of Practices 4 and 5, individual queries and decomposition in Practices 6–8, individual work and clean-clone check in Practices 9–12 | [Pull requests](https://github.com/Actronix09/BD-Sistema-de-Comandas/pulls?q=is%3Apr+author%3ASamuel-Hdzx07) |

The demo menu comes from a real event hall whose identity we removed. The recipes are estimates and the operations are synthetic. The client uses Qt under the LGPL, and the server uses civetweb (MIT), cJSON (MIT), libpq (PostgreSQL License) and libsodium (ISC).

**Use of generative AI.** We used Claude (Anthropic), through Claude Code, as a writing and programming assistant. It drafted scripts, tests and documents, ran them and checked their output. We reviewed every change before committing it, and the design decisions are ours.
