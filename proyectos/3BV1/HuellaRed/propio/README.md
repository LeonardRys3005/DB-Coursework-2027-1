# Original project · HuellaRed

[Database diagrams](#database-diagrams) · [Full-size EER](docs/eer.png) · [Full-size relational model](docs/schema.png)

## Run and verify

**Submitted revision** · [v1.0.0 · 54be13b](https://github.com/GaelZamudio/huella-red/tree/54be13bd8da94d9aac4dc765982279b7523f71e2) · [Configuration example](https://github.com/GaelZamudio/huella-red/blob/54be13bd8da94d9aac4dc765982279b7523f71e2/env.example) · [Compose services](https://github.com/GaelZamudio/huella-red/blob/54be13bd8da94d9aac4dc765982279b7523f71e2/compose.yaml)

Use Git, Docker Desktop with Linux containers, Compose v2 and PowerShell 7.1+. Start with an empty checkout. The sample records are synthetic.

~~~powershell
git clone https://github.com/GaelZamudio/huella-red.git
cd huella-red
git checkout --detach 54be13bd8da94d9aac4dc765982279b7523f71e2
Copy-Item env.example .env
~~~

In the private .env file, fill every blank with a separate random value. Generate at least 32 random bytes for SECRET_KEY. Keep COOKIE_SECURE at 0 for local HTTP and use 1 for HTTPS. Keep the database private.

~~~powershell
docker compose config --quiet
docker compose up --build -d
docker compose ps -a
~~~

Wait for a healthy database, successful configurar and semilla jobs and a running web service. Open http://localhost:8000 and sign in with the administrator configured above. Run the [documented tests](https://github.com/GaelZamudio/huella-red/tree/54be13bd8da94d9aac4dc765982279b7523f71e2#testing) only on a disposable installation. The audit ran the seed regression and all 19 Python tests on a clean instance with alternate loopback ports.

**Public access** · [GitHub Pages](https://gaelzamudio.github.io/practica-2-eer/) presents the project. It is a static introduction. [Open HuellaRed](https://crane-rental-egging.ngrok-free.dev/login) through the temporary ngrok tunnel while the demo host is running. Request a test account from the team privately. The public URL was exercised from the host through ngrok. An independent mobile-network check is still pending.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

### Database diagrams

**Enhanced entity–relationship model** · [Full-size PNG](docs/eer.png)

Read each hierarchy from top to bottom for specialization or from bottom to top for generalization. A circle marked **o** allows overlapping subtypes. A circle marked **d** requires disjoint subtypes. A double line requires membership in a subtype, while a single line makes it optional. In the relationship panels, each (min, max) pair counts the participation of the adjacent entity.

[![EER with person roles, animal species, medical visit subtypes and domain relationships](docs/eer.png)](docs/eer.png)

**Relational model** · [Full-size PNG](docs/schema.png)

Arrows run from foreign key to primary key. Read the number at the far end to count matching rows. Each burgundy branch represents a subtype whose primary key also references its parent. A parent has zero or one row in each individual subtype table. The rule across the whole family depends on the specialization.

| Supertype | Specialization | Relational implementation |
| --- | --- | --- |
| Persona | Partial, overlapping | A person may have zero to three roles. Each role uses id_persona as both primary and foreign key. |
| Animal | Total, disjoint | The application creates exactly one matching species record. Direct SQL can bypass this rule across tables. |
| Atención médica | Partial, disjoint | A general consultation has no detail row. Migration 009 checks the visit type for specialized details sharing the key (id_animal, num_atencion). |

[![PostgreSQL schema with 24 tables, 29 foreign keys and relationship cardinalities](docs/schema.png)](docs/schema.png)

The EER requires at least one animal and one rescuer per rescue. Foreign keys alone allow a rescue to exist before either link is recorded. The relational diagram shows this minimum as zero.

### Original practice materials

Volunteer rescuers, veterinarians, foster families and adoption coordinators need one history per animal. Scattered messages can hide a previous visit or an occupied foster place. HuellaRed connects the initial rescue to treatment, placement, adoption and follow-up.

[Practice 1](https://github.com/GaelZamudio/Practica-1-/tree/e397a426b06b5a30e25f42f0ad199ec1107a6b62) · [Expanded requirements](https://github.com/GaelZamudio/practica-2-eer/blob/81b948eae10f0674619ff5c5bbad13b6b77debbb/docs/proyecto-propio/requisitos-ampliados.md) · [Original editable diagrams](https://github.com/GaelZamudio/practica-2-eer/tree/81b948eae10f0674619ff5c5bbad13b6b77debbb/docs/proyecto-propio) · [Landing source](https://github.com/GaelZamudio/practica-2-eer/blob/81b948eae10f0674619ff5c5bbad13b6b77debbb/index.html) · [EER inventory](https://github.com/GaelZamudio/practica-3-eer-a-relacional/blob/89fffdb92ebc0aff9ee5e3094b494635556814cb/proyecto-propio/inventario-eer.pdf) · [Practice 3 DDL](https://github.com/GaelZamudio/practica-3-eer-a-relacional/blob/89fffdb92ebc0aff9ee5e3094b494635556814cb/proyecto-propio/sql/esquema.sql)

Open the three original PNGs in diagrams.net to edit their embedded models. The [proposed landing update](https://github.com/GaelZamudio/practica-2-eer/blob/b503c412b4789b38d6dac821dfc21081de19d282/index.html) adds diagram, repository and application links. Publication of that branch on the original site is pending.

| Concept | Relational implementation | Enforcement |
| --- | --- | --- |
| Rescue and location | zona → rescate → animal via id_zona and id_rescate. An optional id_madre references animal | Required FKs attach each rescue to one zone and each animal to one rescue. A check prevents self-motherhood. The FKs alone do not require every parent to have a child |
| Person · partial, overlapping | persona.id_persona is the shared PK and FK of rescatista, adoptante and veterinario | Separate subtype tables allow zero or several roles. A unique license identifies a veterinarian |
| Animal · total, disjoint | perro, gato and otro inherit id_animal. especie_t is the required discriminator | [Registration](https://github.com/GaelZamudio/huella-red/blob/54be13bd8da94d9aac4dc765982279b7523f71e2/web/flujos.py#L111-L144) writes one matching detail in the same transaction. Direct SQL can bypass cross-table exclusivity and completeness |
| Visit · partial, disjoint | atencion_medica is weak under animal, keyed by id_animal and num_atencion. vacunacion, cirugia and tratamiento reuse that key | [Migration 009](https://github.com/GaelZamudio/huella-red/blob/54be13bd8da94d9aac4dc765982279b7523f71e2/db/migraciones/009-medical-detail-type.sql) guards subtype and reclassification. A general visit needs no detail. Clinic and veterinarian are optional |
| Participation and placement | rescate_rescatista resolves M:N. hogar_especie holds multiple accepted species. estancia combines animal, home, rescuer and start date | Composite keys prevent repeated associations. A partial unique index prevents two open stays for one animal. Migrations 004–005 check capacity and species |
| Adoption and follow-up | solicitud_adopcion and adopcion link animal and adopter by date. seguimiento adds num_seguimiento to the adoption key | Composite FK ties a follow-up to its exact adoption. A partial unique index limits active adoptions to one per animal |
| Accounts and attributes | persona stores name components separately. cuenta.usuario identifies a login independently of volunteer roles | Migration 012 checks account role and username. Reports derive totals from operational records |

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER · rescue network](docs/img/parcial-1/01-er.png) | Relationships and cardinalities before specialization |
| [EER · roles and species](docs/img/parcial-1/02-eer.png) | Person, animal and visit subtypes |
| [Course relational model](docs/img/parcial-1/03-relacional.png) | Original table layout before the final migrations |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | [Live GitHub Pages site](https://gaelzamudio.github.io/practica-2-eer/) captured on December 13 |

## Partial 2

[Source architecture](https://github.com/GaelZamudio/huella-red/tree/54be13bd8da94d9aac4dc765982279b7523f71e2#architecture) · [Practices 4–5](https://github.com/GaelZamudio/practica-4-y-5-implementacion/tree/3314d08ad297ee54d096a7aaf12579be162b1682) · [Integrity evidence](https://github.com/GaelZamudio/practica-4-y-5-implementacion/tree/3314d08ad297ee54d096a7aaf12579be162b1682/evidencias) · [Schema](https://github.com/GaelZamudio/huella-red/blob/54be13bd8da94d9aac4dc765982279b7523f71e2/db/esquema.sql) · [Migrations](https://github.com/GaelZamudio/huella-red/tree/54be13bd8da94d9aac4dc765982279b7523f71e2/db/migraciones) · [Seed](https://github.com/GaelZamudio/huella-red/blob/54be13bd8da94d9aac4dc765982279b7523f71e2/db/semilla.sql)

### Deployment architecture

~~~mermaid
flowchart LR
  B["Browser"] -->|"HTTPS"| N["crane-rental-egging.ngrok-free.dev"]
  N -->|"ngrok tunnel"| T["Windows host · ngrok 3.39.11"]
  T -->|"127.0.0.1:8000"| W["web · Gunicorn 27.0.1 / Python 3.12 / Flask 3.1.3 / Jinja 3.1.6"]
  W -->|"Psycopg 3.3.10 · postgres:5432"| D["postgres · PostgreSQL 17.11"]
  C["configurar · Python 3.13"] -->|DDL and roles| D
  J["semilla · psql"] -->|test records| D
  D --> V["Private Docker volume"]
~~~

The demo uses Docker Desktop on Windows, a separate named volume, HTTPS cookies and a Compose override with no published database port. Only the web service listens on host loopback. After local setup, use COOKIE_SECURE=1, recreate the services and run <code>ngrok http --url=crane-rental-egging.ngrok-free.dev 8000 --inspect=false</code> on the authorized host. The domain is tied to the team account. Use your own reserved domain for a different deployment.

**Persistence check.** On December 13, 2026, the HTTPS form created [HR3BV1Demo, animal 7](https://crane-rental-egging.ngrok-free.dev/m/animal/7), a cat linked to rescue 3. Reloading the profile and querying PostgreSQL returned the same record. To repeat on a fresh installation, select an existing rescue and register a cat named HR3BV1Demo. Use the numeric ID in the resulting profile URL. Run the following in psql, entering that ID when prompted.

~~~sql
\prompt 'Animal ID from the profile: ' animal_id
SELECT a.id_animal, a.nombre, a.especie, a.id_rescate, a.estado_actual
FROM animal AS a JOIN gato AS g USING (id_animal)
WHERE a.id_animal = :animal_id AND a.nombre = 'HR3BV1Demo';
~~~

**Normalization.** In the flattened example, id_rescate determines id_zona, which determines colonia, municipio and entidad. Splitting rescue and zone removes this transitive dependency. The rescue key is id_rescate. Zone has two candidate keys, id_zona and the complete location triple. Each nontrivial determinant is a superkey, satisfying BCNF and therefore 3NF. See [dependencies, closures and lossless decomposition](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/normalizacion.md).

**RelaX and SQL.** In [query 01](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/algebra.md), selection on estado_actual = 'disponible_adopcion' returned the same five animals in both engines on the shared sample. [SQL](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/consultas/huellared/01-seleccion.sql) · [Recorded results](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/consultas/huellared/resultados.json).

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public sign-in](docs/img/parcial-2/01-app-entrada.png) | [HTTPS entry point](https://crane-rental-egging.ngrok-free.dev/login) before entering credentials |
| [HR3BV1Demo registered](docs/img/parcial-2/02-app-registro.png) | [Profile 7](https://crane-rental-egging.ngrok-free.dev/m/animal/7) after registration through the tunnel |
| [Web container connection](docs/img/parcial-2/03-backend-sgbd.png) | Psycopg query from the web container with the application role |
| [Stored record · ID 7](docs/img/parcial-2/04-select-registro.png) | The same name and rescue for animal 7 |
| [Public URL checks](docs/img/parcial-2/05-urls.png) | HTTP status and page titles for the landing page and ngrok login. The browser captures show the page content only |
| [RelaX · available animals](docs/img/parcial-2/relax.png) | Selection on the shared 348-row sample |

## Partial 3

Open Canela’s profile, record a vaccine, check the next dose, approve the pending application and reopen the animal to confirm the adoption. Compare the filtered report against its CSV. To verify rejection, use the [capacity tests](https://github.com/GaelZamudio/huella-red/blob/54be13bd8da94d9aac4dc765982279b7523f71e2/web/test_estancias.py) for two attempts at the last available place.

[Guided demo](https://github.com/GaelZamudio/huella-red/tree/54be13bd8da94d9aac4dc765982279b7523f71e2#guided-demo) · [Full-size export](docs/schema.png) · [Practices 9–12](https://github.com/GaelZamudio/bd-practicas-9-12/tree/c802fded18dcca127ec5ba1738bd8785d957e9a8/practica9-12) · [Database checks](https://github.com/GaelZamudio/bd-practicas-9-12/tree/c802fded18dcca127ec5ba1738bd8785d957e9a8/practica9-12/pruebas)

The final schema adds the account table to the 23 domain tables. The [database diagrams](#database-diagrams) show the conceptual rules and all 29 foreign keys after the twelve migrations. The practice database uses a different synthetic population. Development mode does not certify the separate University exercise.

**YouTube demo** · Pending recording and access check.

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| [Operations dashboard](docs/img/parcial-3/01-inicio.png) | Six animals in the seeded installation |
| [Canela’s clinical record](docs/img/parcial-3/02-ficha.png) | Animal details and care history |
| [Adoption applications](docs/img/parcial-3/03-solicitudes.png) | Pending decisions for individual animals |
| [Animals by area and status](docs/img/parcial-3/04-reporte.png) | Breakdown of the filtered population |
| [Foster capacity](docs/img/parcial-3/05-hogares.png) | Occupancy and available places |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Zamudio Monroy Gael Armando | Rescue and adoption DDL, sample comparison, Flask application and release | [f0b0e](https://github.com/GaelZamudio/practica-3-eer-a-relacional/commit/f0b0e6709c256c40b57f17622a3eb2424e49fcfe) · [Selection](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/algebra.md) · [Release PR](https://github.com/GaelZamudio/huella-red/pull/6) |
| Rojas Castro Alejandro Tonatiuh | People and foster-home DDL and tests, individual algebra | [d8f32](https://github.com/GaelZamudio/practica-3-eer-a-relacional/commit/d8f32c2e20f070346b25ad8473b787c17cd04c3c) · [Individual work](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/integrantes/alejandro-rojas.md) |
| Espinosa Ramirez José Luis | Health tests and individual queries on care and vaccination | [a782b](https://github.com/GaelZamudio/practica-3-eer-a-relacional/commit/a782baba4f5bac3427bccd549368f5295b284fa8) · [Queries](https://github.com/GaelZamudio/bd-practicas-9-12/blob/c802fded18dcca127ec5ba1738bd8785d957e9a8/practica9-12/integrantes/jose.md) |

The application uses synthetic records, Flask, Jinja, Bootstrap, Psycopg, PostgreSQL and [Chart.js under MIT](https://github.com/GaelZamudio/huella-red/blob/54be13bd8da94d9aac4dc765982279b7523f71e2/web/static/chart-LICENSE.md). The team repositories retain their own terms. Claude assisted with initial practice drafts. Codex assisted with automation, documentation, evidence review, schema extraction and portfolio preparation. See [Practice 6–8 disclosures](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/tree/f5cc1321a4443ab9363b1fa272705ec7d0770e6b) and [Practice 9–12 disclosures](https://github.com/GaelZamudio/bd-practicas-9-12/tree/c802fded18dcca127ec5ba1738bd8785d957e9a8).
