# Original project · EcoData

Environmental impact of everyday products · PostgreSQL 18 · Node.js (Express) · Render

[Back to the team portfolio](../README.md) · Source at the submitted revision: [503ca2c](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/tree/503ca2ce86f16077bd51dd8e61615b5c1848ac1a)

## Partial 1

**Problem.** Information about the environmental impact of everyday products (water, energy, CO₂, waste, recyclability) is scattered and rarely cites its source. **Users:** consumers and students who compare products, and capturists who register verified measurements. **Scope:** catalog of products, materials, categories and countries; impact measurements always linked to a verifiable source; web registration with administrator approval.

- EER diagram (final, generated from the executed schema): [PNG](docs/img/parcial-1/02-eer.png) · editable [`docs/eer.dot`](docs/eer.dot) / [`docs/eer.svg`](docs/eer.svg)
- Final relational model, generated from the executed DDL (migrations 001–024): [PNG](docs/relacional-final.png) · editable [`docs/relacional-final.dot`](docs/relacional-final.dot) / [`docs/relacional-final.svg`](docs/relacional-final.svg)
- ER diagram (Practice 1): [`modelo/diagrama-er.png`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/modelo/diagrama-er.png)
- EER inventory (generalization *producto* → *reutilizable* / *desechable*): [`proyecto-propio/inventario-eer.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/proyecto-propio/inventario-eer.md)
- Relational model and EER-to-relational mapping: [`proyecto-propio/modelo-relacional.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/proyecto-propio/modelo-relacional.md), [`proyecto-propio/transformacion.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/proyecto-propio/transformacion.md)
- DDL actually executed: [`practica9-12/migraciones/001-esquema-ecodata.sql`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/migraciones/001-esquema-ecodata.sql) (plus migrations 002–024)
- **Generalization:** the supertype `producto` keeps the common attributes; each subtype is a table whose primary key is also a foreign key to `producto` (`ON DELETE CASCADE`). The hierarchy is **partial** (a product may have no subtype) and **disjoint**: the triggers `trg_disyuncion_reutilizable` and `trg_disyuncion_desechable` (migration 001) reject a product registered in both subtypes.
- Landing page: <https://lisie02.github.io/Practica-1-Modelo-entidad-relaci-n-/index.html>

| ER | EER | Relational model | Public landing page |
| --- | --- | --- | --- |
| ![ER](docs/img/parcial-1/01-er.png)<br>ER diagram | ![EER](docs/img/parcial-1/02-eer.png)<br>EER: partial, disjoint specialization of *producto* | ![Relational](docs/img/parcial-1/03-relacional.png)<br>Relational model | ![Landing](docs/img/parcial-1/04-landing-publica.png)<br>Landing page at its public URL |

## Partial 2

- Public application: <https://ecodata-web.onrender.com> (registration, sign-in, access requests, product queries).
- Backend: [`server.js`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/server.js) (Express) reads its connection from environment variables; no credentials are stored in the repository ([security review](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/seguridad.md)).
- Practices 6–8: normalization decision with dependencies, candidate keys, 3NF and BCNF check in [`normalizacion.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/normalizacion.md); a query compared in RelaX and SQL in [`practica9-12/calculo.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/calculo.md) (C4, universal quantifier → double `NOT EXISTS`).

### Architecture

![Deployment architecture](docs/arquitectura.png)

Editable: [`docs/arquitectura.dot`](docs/arquitectura.dot) · [`docs/arquitectura.svg`](docs/arquitectura.svg)

Internet traffic enters through Render's HTTPS proxy at `ecodata-web.onrender.com` (TLS certificate and `*.onrender.com` DNS managed by Render), which forwards to the Express service (`trust proxy` enabled). The service connects to PostgreSQL with `node-postgres` over SSL; the connection string is a Render environment variable and never appears in the repository. The landing page is a static site on GitHub Pages. Docker Compose and GitHub Actions run the same migrations and tests with `postgres:18`.

| Entry screen | Registration | Backend ↔ DBMS | Verification |
| --- | --- | --- | --- |
| ![](docs/img/parcial-2/01-app-entrada.png) | ![](docs/img/parcial-2/02-app-registro.png) | ![](docs/img/parcial-2/03-backend-sgbd.png) | ![](docs/img/parcial-2/04-select-registro.png) |

## Partial 3

**Final models.** The EER and the relational model above are the final versions; the relational diagram is generated from the catalog of the database built by the executed DDL, so it matches it table by table (practice-only normalization tables of Practice 5 are omitted).

**How to reproduce the delivered version** (only Docker is needed):

```bash
git clone https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-.git && cd Practica-1-Modelo-entidad-relaci-n- && git checkout 503ca2c
docker compose up --abort-on-container-exit --exit-code-from runner
```

It rebuilds the database from 24 numbered migrations, runs 27 SQL queries, verifies known results and runs the trigger and procedure tests. The same steps run in GitHub Actions on every pull request.

Practices 9–12 (applicable practices):

| Part | Evidence |
| --- | --- |
| Relational calculus (P9) | [`calculo.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/calculo.md) |
| Creating and editing the database, views, portability to MariaDB (P10) | [`base-y-edicion.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/base-y-edicion.md), [`portabilidad.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/portabilidad.md) |
| SQL queries, indexes, warehouse queries (P11) | [`consultas.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/consultas.md), [`cuestionario-21-40.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/cuestionario-21-40.md), [`rendimiento.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/rendimiento.md), [`almacen.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/almacen.md) |
| Triggers, procedures and permissions (P12) | [`disparadores.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/disparadores.md), [`procedimientos.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/procedimientos.md) |

| Sign in | Query | Filter | Comparison | CI |
| --- | --- | --- | --- | --- |
| ![](docs/img/parcial-3/02-inicio-sesion.png) | ![](docs/img/parcial-3/03-consulta.png) | ![](docs/img/parcial-3/04-filtros.png) | ![](docs/img/parcial-3/05-comparacion.png) | ![](docs/img/parcial-3/06-ci.png) |
