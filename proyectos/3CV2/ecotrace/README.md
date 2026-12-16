# Database projects · EcoTrace-E-Waste

Semester 2027-1 · Group 3CV2 · Computer Systems Engineering · IPN · ESCOM

<p align="center">
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
</p>

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Sánchez Rodríguez Santiago | [@tiagosanchezrod-ux](https://github.com/tiagosanchezrod-ux) | Original project (EcoTrace E-Waste): initial landing page, ER/EER/relational models, local PostgreSQL + Docker setup, Node.js/Express REST API on Render, GitHub Pages deployment, Neon schema and queries, architecture diagram, and demo video |
| Casasola Avalos Diana Valeria | [@val0444](https://github.com/val0444) | Original project (EcoTrace E-Waste): recycling plant interview, ER/EER/relational modeling, normalization (1FN–FNBC) and RelaX analysis, and presentation documentation |

**Team pull request:** https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/3 (each student pastes it in their own Classroom submission).

## Partial 1

| Project | Evidence |
| --- | --- |
| [Original project · EcoTrace E-Waste](propio/README.md#partial-1) | Operational interview, initial simulated landing page, ER diagram, EER diagram (`DONANTE` specialization `d` and weak entities), relational model, and DDL |
| [Assigned project · Agua CDMX](principal/README.md#partial-1) | Original article, repository revision, downloaded project, and warehouse tables |

### Gallery · Partial 1

| Original project · 4 captures | Assigned project · 4 captures |
| --- | --- |
| [![ER diagram](propio/docs/img/parcial-1/01-er.png)](propio/docs/img/parcial-1/01-er.png)<br>ER diagram | [![Original article: title, authors and publication source (ICOKG 2026, Springer, in press)](principal/img/par1/artc_orig.png)](principal/img/par1/artc_orig.png)<br>Original article: title, authors and publication source (ICOKG 2026, Springer, in press) |
| [![EER diagram](propio/docs/img/parcial-1/02-eer.png)](propio/docs/img/parcial-1/02-eer.png)<br>EER diagram | [![Original repository and its review: versions v0 (base) and v3 (updated)](principal/img/par1/rep_original.png)](principal/img/par1/rep_original.png)<br>Original repository and its review: versions v0 (base) and v3 (updated) |
| [![Complete relational model](propio/docs/img/parcial-1/03-relacional.png)](propio/docs/img/parcial-1/03-relacional.png)<br>Complete relational model | [![Downloaded project: folder cloned on the computer (pwd and ls)](principal/img/par1/proy_desc.jpeg)](principal/img/par1/proy_desc.jpeg)<br>Downloaded project: folder cloned on the computer |
| [![Public landing page](propio/docs/img/parcial-1/04-landing-publica.png)](propio/docs/img/parcial-1/04-landing-publica.png)<br>Initial simulated landing page | [![Data in PostgreSQL: warehouse tables and COUNT(*) of fact_consumo_agua = 70,886](principal/img/par1/DatosPostSQL.png)](principal/img/par1/DatosPostSQL.png)<br>Data in PostgreSQL: warehouse tables and COUNT(*) of fact_consumo_agua = 70,886, same as the article|


## Partial 2

| Project | Evidence |
| --- | --- |
| [Original project · EcoTrace E-Waste](propio/README.md#partial-2) | Local PostgreSQL + Docker connection, backend API, normalization (1FN to FNBC), relational algebra in RelaX vs. SQL, and [Deployment architecture diagram](propio/docs/img/parcial-2/arquitectura.png) |
| [Assigned project · Agua CDMX](principal/README.md#partial-2) | Updated manuscript, local clones, RelaX and SQL queries, normalization analysis, and proposed improvements |

### Gallery · Partial 2

| Original project · 4 captures | Assigned project |
| --- | --- |
| [![Entry screen of the application](propio/docs/img/parcial-2/01-app-entrada.png)](propio/docs/img/parcial-2/01-app-entrada.png)<br>Application entry screen | [![Updated manuscript v3: first page with title and authors](principal/img/par2/art_act.png)](principal/img/par2/art_act.png)<br>Updated manuscript v3: first page with title and authors |
| [![Backend and PostgreSQL + Docker](propio/docs/img/parcial-2/02-backend-docker.png)](propio/docs/img/parcial-2/02-backend-docker.png)<br>Backend connection and PostgreSQL + Docker |  [![Cloned repository](principal/img/par2/rep_clonado.png)](principal/img/par2/rep_clonado.png)<br>Cloned repository |
| [![Normalization 1FN to FNBC](propio/docs/img/parcial-2/03-normalizacion.png)](propio/docs/img/parcial-2/03-normalizacion.png)<br>Normalization analysis (1FN to FNBC) | [![Normalization checks run in pgAdmin 4 with their results](principal/img/par2/norm.png)](principal/img/par2/norm.png)<br>Normalization checks run in pgAdmin 4 with their results |
| [![Relational algebra vs SQL in RelaX](propio/docs/img/parcial-2/04-relax-sql.png)](propio/docs/img/parcial-2/04-relax-sql.png)<br>Relational algebra in RelaX vs. SQL | |

## Partial 3

Demo video on YouTube: [EcoTrace E-Waste · Full Demo](https://youtu.be/mmbM-NZbid8)

### Original project · EcoTrace E-Waste

EcoTrace E-Waste tracks electronic waste from reception at the scale through component disassembly, hazardous and recoverable material classification, and dispatch to authorized treatment plants. The finished system is deployed on the Internet with a frontend on GitHub Pages, a Node.js/Express REST API on Render (`ecotrace-backend`), and a PostgreSQL database on Neon (`neondb`) with `donantes`, `recepciones`, and `responsables_almacen`.

<p>
  <a href="propio/README.md#partial-3"><img alt="Original project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/tiagosanchezrod-ux/2da-Entrega-de-Proyectos"><img alt="Repository source" src="https://img.shields.io/badge/Repository%20source-116466?style=for-the-badge&logo=github"></a>
  <a href="https://ecotrace-backend-rec9.onrender.com"><img alt="Backend API on Render" src="https://img.shields.io/badge/Render%20API-116466?style=for-the-badge"></a>
  <a href="https://tiagosanchezrod-ux.github.io/2da-Entrega-de-Proyectos/"><img alt="Open the public application" src="https://img.shields.io/badge/Public%20application-116466?style=for-the-badge"></a>
</p>

[Team contributions](propio/README.md#contributions-and-credits) · [GitHub Pages](https://tiagosanchezrod-ux.github.io/2da-Entrega-de-Proyectos/)

### Assigned project · Agua CDMX
**Contribution:** assigned project (Water consumption CDMX data warehouse): reading of the original article, relational algebra, normalization, implemented improvements, and additional activities (data cube, client-server architecture, SQL injection). Evidence: [assigned project](./principal/README.md). 

<p>
  <a href="principal/README.md#partial-3"><img alt="Assigned project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
</p>

[Team contributions](principal/README.md#contributions-and-credits)

### Gallery · Partial 3

| Original project · 5 distinct captures | Assigned project · implemented improvements |
| --- | --- |
| [![Public application on GitHub Pages](propio/docs/img/parcial-3/01-inicio-publico.png)](propio/docs/img/parcial-3/01-inicio-publico.png)<br>Public entry screen on GitHub Pages | [![Improvement 1 · Data cube: cube grand total equals the fact table total](principal/img/par3/1mejora.png)](principal/img/par3/1mejora.png)<br>Improvement · cube grand total equals the fact table total |
| [![Live registration in the UI](propio/docs/img/parcial-3/02-registro-ui.png)](propio/docs/img/parcial-3/02-registro-ui.png)<br>Live reception registration in the UI | [![Improvement 1 · Roll-up by borough (Cuauhtémoc first)](principal/img/par3/2mejora_rollup_Alcaldia.png)](principal/img/par3/2mejora_rollup_Alcaldia.png)<br>Improvement · Roll-up by borough (Cuauhtémoc first) |
| [![Updated receptions table](propio/docs/img/parcial-3/03-tabla-actualizada.png)](propio/docs/img/parcial-3/03-tabla-actualizada.png)<br>Updated receptions table with generated folio |  [![Improvement 2 · Neighborhood classification (29 with no volume)](principal/img/par3/3mejclasificacion_colonias.png)](principal/img/par3/3mejclasificacion_colonias.png)<br>Improvement  · Neighborhood classification (29 with no volume) |
| [![Render backend service live](propio/docs/img/parcial-3/04-render-live.png)](propio/docs/img/parcial-3/04-render-live.png)<br>Render backend service in Live state | [![Improvement 2 · Distribution of the 29 neighborhoods by borough](principal/img/par3/4reparto_col_Alc.png)](principal/img/par3/4reparto_col_Alc.png)<br>Improvement · Distribution of the 29 neighborhoods by borough |
| [![SELECT in Neon confirming persisted data](propio/docs/img/parcial-3/05-neon-select.png)](propio/docs/img/parcial-3/05-neon-select.png)<br>SELECT in Neon confirming persisted record | |

## Data Cube · Water Consumption Data Warehouse

As an extra for the assigned project, we built an OLAP data cube on top of the existing star schema of the CDMX water consumption Data Warehouse. The cube it´s a description (a Mondrian XML schema) of the measures, dimensions and hierarchies, and every query is translated to SQL over the same warehouse (ROLAP).

**What we built**

- **Fact table:** `fact_consumo_agua` (70,886 records).
- **Dimensions:** Ubicacion (Alcaldia → Colonia), Tiempo (Anio → Bimestre) and Indice Desarrollo.
- **Measures:** Consumo Total, Consumo Total Domestico, Consumo Total No Domestico, Consumo Total Mixto, Consumo Promedio, Num Registros, and a calculated measure, Porcentaje No Domestico.
- **Stack:** Mondrian Server 8 + Saiku web interface, running on Java 11 (Eclipse Temurin), with the cube defined in `consumo_agua.xml`.
- **Queries:** drag-and-drop analysis in Saiku and MDX queries (total records, consumption by borough, top 5 boroughs, boroughs by bimester, and a slice for bimester 2 of 2019).

**Validation:** the cube returns 70,886 records, the same as the warehouse, and its consumption by borough matches the SQL results from Partial 3 (for example, Cuauhtémoc leads with 18,401,765.79 m³).

| Cube definition (`consumo_agua.xml`) | Saiku panel: measures and dimensions |
| --- | --- |
| [![Cube definition in consumo_agua.xml](principal/img/cubo/cubo_xml.png)](principal/img/cubo/cubo_xml.png)<br>Cube definition in `consumo_agua.xml` | [![Saiku panel with the Consumo Agua cube: measures and dimensions](principal/img/cubo/cubo_saiku_panel.png)](principal/img/cubo/cubo_saiku_panel.png)<br>Saiku panel with the Consumo Agua cube: measures and dimensions |
| **MDX: top 5 boroughs by consumption** | **MDX: boroughs by bimester** |
| [![MDX query: top 5 boroughs by total consumption](principal/img/cubo/cubo_mdx_top5.png)](principal/img/cubo/cubo_mdx_top5.png)<br>MDX query: top 5 boroughs by total consumption | [![MDX query: total consumption by borough and bimester](principal/img/cubo/cubo_mdx_bimestre.png)](principal/img/cubo/cubo_mdx_bimestre.png)<br>MDX query: total consumption by borough and bimester |

**Detailed Documentation (PDF):** [Data cube construction · Data Warehouse CDMX water consumption](principal/principal/extras/Cubo_Datos_Warehouse.pdf)
