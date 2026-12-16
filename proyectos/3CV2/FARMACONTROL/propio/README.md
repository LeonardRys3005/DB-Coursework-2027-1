# Original project · FARMACONTROL


<p>
  <a href="#partial-1"><img alt="Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>


A pharmacy management system for the person in charge of a pharmacy. It manages products, categories, manufacturers, batches with expiration dates, purchases and sales.

## Run and verify

- **Tested environment (as documented).** HTML, CSS and JavaScript interface, Python FastAPI backend, PostgreSQL 16 database. Web service on Render, database on Supabase.
- **Setup.** Follow [`DESPLIEGUE.md`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/DESPLIEGUE.md). Credentials stay in environment variables.
- **Source.** [Repository at the submitted revision](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a).
- **Public application.** https://practica2-base-de-datos.onrender.com/

### Local setup

```powershell
git clone https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos.git
cd Practica2-Base-de-Datos
git checkout e2733ee36919c73205647807e5ecef973f0d787a
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
Copy-Item .env.example .env
```

Configure your own database in `.env` using the [sample configuration](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/.env.example). Follow the [deployment guide](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/DESPLIEGUE.md) and the [database reconstruction script](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/reconstruir.sql); use an empty test database. **TODO:** team confirms the exact tested migration and seed commands. Start the app with `uvicorn backend.main:app --reload --port 8000` and open `http://localhost:8000`.

## Partial 1

- **Project idea.** Manage a pharmacy's catalog, stock by batch and expiration date, purchases and sales for the person in charge of the pharmacy.
- **Prior deliverables.** [Presentation](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/presentacion/presentacion.pptx), [EER model](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Proyecto_propio/modelo_EER.pdf), [relational model](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Modelo_Relacional/Modelo_Relacional.png), [mapping rules](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Modelo_Relacional/Reglas_1_9.pdf) and [EER inventory](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Modelo_Relacional/Inventario_Modelo_EER_Farmacia.pdf). **TODO:** editable model files and original partial revision.

- **Models.** [ER](docs/img/parcial-1/Modelo-ER.png), [EER](docs/img/parcial-1/Modelo-EER.png), [relational model](docs/img/parcial-1/Modelo-relacional.png), [schema script](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/esquema.sql). PRODUCTO is specialized into MEDICAMENTO and OTRO_PRODUCTO (total and disjoint in the EER), one table each; disjointness is checked by triggers in [`002-referencias.sql`](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/practica4/migraciones/002-referencias.sql).
- **Published landing page.** [Screenshot](docs/img/parcial-1/landing-page.png). **TODO:** public landing page URL.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [<img src="docs/img/parcial-1/Modelo-ER.png" alt="ER diagram" width="360">](docs/img/parcial-1/Modelo-ER.png)<br>ER diagram | Entities and relationships |
| [<img src="docs/img/parcial-1/Modelo-EER.png" alt="EER diagram" width="360">](docs/img/parcial-1/Modelo-EER.png)<br>EER diagram | Extended model |
| [<img src="docs/img/parcial-1/Modelo-relacional.png" alt="Relational model" width="360">](docs/img/parcial-1/Modelo-relacional.png)<br>Relational model | Relational schema |
| [<img src="docs/img/parcial-1/landing-page.png" alt="Landing page" width="360">](docs/img/parcial-1/landing-page.png)<br>Landing page | Published introductory page |

**TODO:** confirm how total specialization is enforced in the deployed database, not only how disjointness is checked.

## Partial 2

- **Public application.** [Open FARMACONTROL](https://practica2-base-de-datos.onrender.com/). The browser accesses the FastAPI frontend/backend on Render through HTTPS; PostgreSQL 16 runs on Supabase. The deployment guide documents an encrypted database connection.

- **Architecture.** [Deployment diagram](docs/img/parcial-2/arquitectura-despliegue.svg).
- **Registration.** Screenshots: [application](docs/img/parcial-2/app-publica-inio.png), [form](docs/img/parcial-2/Registro-formulario.png), [backend log](docs/img/parcial-2/conexion-backend-bd.png), [SELECT on the sales table](docs/img/parcial-2/prueba-registro.png).
- **Design evidence.** [Normalization](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/practica%206_8/normalizacion.md), [relational algebra and SQL](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/practica%206_8/algebra.md), [migrations](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a/practica4/migraciones).

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [<img src="docs/img/parcial-2/app-publica-inio.png" alt="Public application" width="360">](docs/img/parcial-2/app-publica-inio.png)<br>Public application | Public entry screen |
| [<img src="docs/img/parcial-2/Registro-formulario.png" alt="Registration form" width="360">](docs/img/parcial-2/Registro-formulario.png)<br>Registration form | Test submission |
| [<img src="docs/img/parcial-2/conexion-backend-bd.png" alt="Backend connection" width="360">](docs/img/parcial-2/conexion-backend-bd.png)<br>Backend connection | Connection with credentials hidden |
| [<img src="docs/img/parcial-2/prueba-registro.png" alt="SELECT" width="360">](docs/img/parcial-2/prueba-registro.png)<br>SELECT | Stored test record |

Architecture diagram: [separate evidence](docs/img/parcial-2/arquitectura-despliegue.svg). **TODO:** record the exact test key and matching SELECT; confirm outside-network verification and link the specific RelaX/SQL comparison. [Comparison evidence](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/practica%206_8/evidencias/cotejo.md).

## Partial 3

- **Finished application.** [Public application](https://practica2-base-de-datos.onrender.com/) · [Submitted source](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a).
- **Reproduction and practices.** [Practices 9–11](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11) · [Queries](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/consultas.md) · [Triggers](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/disparadores.md) · [Procedures](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/procedimientos.md) · [Performance](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/rendimiento.md) · [SQL tests](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/pruebas_sql) · [Individual work](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/Individual) · [Warehouse activity](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/almacen.md). **TODO:** confirm and link Practice 12 if applicable and completed, plus any extra lab or cube evidence.
- **Final models.** [Schema](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/blob/e2733ee36919c73205647807e5ecef973f0d787a/esquema.sql) · [Migrations](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/tree/e2733ee36919c73205647807e5ecef973f0d787a/Practicas%209-11/Migraciones). **TODO:** confirm whether final EER or relational models changed, and attach final editable files if changed.

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| [<img src="docs/img/parcial-3/app-mejoras-productos.png" alt="Products" width="360">](docs/img/parcial-3/app-mejoras-productos.png)<br>Products | Product catalog |
| [<img src="docs/img/parcial-3/app-mejoras-lotes.png" alt="Batches" width="360">](docs/img/parcial-3/app-mejoras-lotes.png)<br>Batches | Batch and expiration management |
| [<img src="docs/img/parcial-3/panel-inicio.png" alt="Entry screen" width="360">](docs/img/parcial-3/panel-inicio.png)<br>Entry screen | Final app opens from the Internet |
| [<img src="docs/img/parcial-3/compras-formulario.png" alt="Purchase form" width="360">](docs/img/parcial-3/compras-formulario.png)<br>Purchase form | Purchase registration form |
| [<img src="docs/img/parcial-3/panel-ventas.png" alt="Sales panel" width="360">](docs/img/parcial-3/panel-ventas.png)<br>Sales panel | Registered sales |
| [<img src="docs/img/parcial-3/validacion-errores-api.png" alt="API validation" width="360">](docs/img/parcial-3/validacion-errores-api.png)<br>API validation | Validation errors returned by the API |


Screenshots: [products](docs/img/parcial-3/app-mejoras-productos.png), [batches](docs/img/parcial-3/app-mejoras-lotes.png), [API validation](docs/img/parcial-3/validacion-errores-api.png), [indexes and view](docs/img/parcial-3/esquema-mejoras-sql.png), [query plan](docs/img/parcial-3/consulta-optimizada-explain.png). The indexes and view were run directly in the database; their script is not in the repository yet.

Demo video: [Watch on YouTube](https://youtu.be/Csw7lIiGwYI). **TODO:** original project start time.

## Contributions and credits

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Valeria Altamirano | [@ValeAR1](https://github.com/ValeAR1) | Assigned-project setup and queries 17–19 |
| David García | [@DaichiMercer](https://github.com/DaichiMercer) | Queries 14–16 |
| Angela Roldán | [@AngelaItzelRoldan](https://github.com/AngelaItzelRoldan) | Queries 20–22 |

**TODO:** add each member’s original-project contributions and commit/PR evidence. [Repository history](https://github.com/AngelaItzelRoldan/Practica2-Base-de-Datos/commits/main).

Catalog data from COFEPRIS and prices from PROFECO; sales data are generated. Generative AI (Claude, Gemini and ChatGPT) was used to draft and organize documentation.
