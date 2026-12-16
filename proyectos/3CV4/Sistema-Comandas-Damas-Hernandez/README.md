# Database projects · Sistema-Comandas-Damas-Hernandez

Semester 2027-1 · Group 3CV4 · Computer Systems Engineering · IPN · ESCOM

<p align="center">
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
</p>

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Damas Garnica Adrian · 2023630785 | [@Actronix09](https://github.com/Actronix09) | Original project: interview, models, schema and migrations, landing page, C server, Qt client and the public demo on our home server. Assigned project: USGS cross-match and the date finding for earthquakes |
| Hernandez Barrios Samuel Rodrigo · 2026630008 | [@Samuel-Hdzx07](https://github.com/Samuel-Hdzx07) | Original project: package charging rules and his sections of Practices 4–12. Assigned project: Partial 1 fork and setup, water and public works ETL, and Practices 6–12 on the earthquake warehouse |

[Team pull request](https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/1). Each student pastes this URL in their own Classroom submission. All team members use the same pull request URL.

**Team history.** Fernando Adán Esparza Ramón and Jesús Emmanuel Ramos Padrón joined on 14 October 2026 and left on 3 November 2026. Since Practices 4 and 5 the team has been Adrian and Samuel. The details are in the [database repository README](https://github.com/Actronix09/BD-Sistema-de-Comandas/blob/92f4ca1/README.md).

## Partial 1

| Project | Evidence |
| --- | --- |
| [Original project · Sistema de Comandas Profesional](propio/README.md#partial-1) | Project idea, ER diagram, EER diagram, complete relational model with its EER mapping, and the published landing page |
| [Assigned project · Sismos](principal/README.md#partial-1) | EER model of the earthquake warehouse and its mapping to the tables, original article, repository at `8569667`, downloaded project, and the warehouse tables that match the article |

### Gallery · Partial 1

| Original project · 4 captures | Assigned project · 6 captures |
| --- | --- |
| [![ER diagram](propio/docs/img/parcial-1/01-er.png)](propio/docs/img/parcial-1/01-er.png)<br>ER diagram | [![EER model of the earthquake warehouse](principal/docs/img/parcial-1/05-eer-sismos.png)](principal/docs/img/parcial-1/05-eer-sismos.png)<br>EER model of the earthquake warehouse (Chen) |
| [![EER diagram](propio/docs/img/parcial-1/02-eer.png)](propio/docs/img/parcial-1/02-eer.png)<br>EER diagram | [![From the EER model to the tables](principal/docs/img/parcial-1/06-correspondencia-eer-tablas.png)](principal/docs/img/parcial-1/06-correspondencia-eer-tablas.png)<br>From the EER model to the five warehouse tables |
| [![Complete relational model](propio/docs/img/parcial-1/03-relacional.png)](propio/docs/img/parcial-1/03-relacional.png)<br>Complete relational model | [![Title and authors of the original article](principal/docs/img/parcial-1/01-articulo-original.png)](principal/docs/img/parcial-1/01-articulo-original.png)<br>Original article with title, authors and DOI |
| [![Public landing page](propio/docs/img/parcial-1/04-landing-publica.png)](propio/docs/img/parcial-1/04-landing-publica.png)<br>Public landing page | [![Original repository and revision](principal/docs/img/parcial-1/02-repositorio-revision.png)](principal/docs/img/parcial-1/02-repositorio-revision.png)<br>Original repository at the downloaded revision |
| | [![Downloaded project running](principal/docs/img/parcial-1/03-carpeta-descargada.png)](principal/docs/img/parcial-1/03-carpeta-descargada.png)<br>Downloaded project running |
| | [![Warehouse tables and data](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)<br>Warehouse tables and data |

## Partial 2

| Project | Evidence |
| --- | --- |
| [Original project · Sistema de Comandas Profesional](propio/README.md#partial-2) | Public web application, backend connection to the DBMS, the SQL result for the same test record, the deployment architecture diagram and the database constraints |
| [Assigned project · Sismos and fuentes alternas](principal/README.md#partial-2) | System diagram, constraints of the three warehouses, three updated manuscripts, a local clone per team member, three relational algebra queries with results, normalization analysis and the proposed improvements |

### Gallery · Partial 2

| Original project · 6 captures | Assigned project |
| --- | --- |
| [![Entry screen of the public application](propio/docs/img/parcial-2/01-app-entrada.png)](propio/docs/img/parcial-2/01-app-entrada.png)<br>Entry screen of the public application | [![Updated manuscript](principal/docs/img/parcial-2/01-articulo-actualizado-sismos.png)](principal/docs/img/parcial-2/01-articulo-actualizado-sismos.png)<br>Updated manuscript R3 (earthquakes). Also [water v3](principal/docs/img/parcial-2/01-articulo-actualizado-agua.png) and [public works extended](principal/docs/img/parcial-2/01-articulo-actualizado-obras.png) |
| [![Test record submitted through the public application](propio/docs/img/parcial-2/02-app-registro.png)](propio/docs/img/parcial-2/02-app-registro.png)<br>Test record `231-1-9` submitted through the public application | [![Repository cloned by Actronix09](principal/docs/img/parcial-2/clon-Actronix09.png)](principal/docs/img/parcial-2/clon-Actronix09.png)<br>Clone on Actronix09's PC · [Clone on Samuel-Hdzx07's PC](principal/docs/img/parcial-2/clon-Samuel-Hdzx07.png) |
| [![Backend connection to the DBMS](propio/docs/img/parcial-2/03-backend-sgbd.png)](propio/docs/img/parcial-2/03-backend-sgbd.png)<br>Backend connection to the DBMS with credentials out of view | [![Relational algebra query with its result](principal/docs/img/parcial-2/consulta-03.png)](principal/docs/img/parcial-2/consulta-03.png)<br>Query I3 in RelaX with its result. Also [I1](principal/docs/img/parcial-2/consulta-01.png) and [I2](principal/docs/img/parcial-2/consulta-02.png) |
| [![SELECT shows the same test record](propio/docs/img/parcial-2/04-select-registro.png)](propio/docs/img/parcial-2/04-select-registro.png)<br>SELECT for order `37530` and account `(231, 9)` | [![Normalization analysis](principal/docs/img/parcial-2/modelo-o-normalizacion.png)](principal/docs/img/parcial-2/modelo-o-normalizacion.png)<br>Normalization analysis of the earthquake warehouse |
| [![Deployment architecture diagram](propio/docs/img/parcial-2/arquitectura.png)](propio/docs/img/parcial-2/arquitectura.png)<br>Deployment architecture diagram | [![System diagram of fuentes alternas](principal/docs/img/parcial-2/diagrama-sistema.png)](principal/docs/img/parcial-2/diagrama-sistema.png)<br>System diagram: the common pattern and the data flow of each warehouse |
| [![Database constraints](propio/docs/img/parcial-2/05-restricciones.png)](propio/docs/img/parcial-2/05-restricciones.png)<br>Constraints per table and the `CHECK` rules of `comanda` and `pago` | [![Constraints of the earthquake warehouse](principal/docs/img/parcial-2/restricciones-sismos.png)](principal/docs/img/parcial-2/restricciones-sismos.png)<br>Constraints of the earthquake warehouse · [Water and public works](principal/docs/img/parcial-2/restricciones-agua-obras.png) |

## Partial 3

One [YouTube video](https://youtu.be/esat5GoIlaw) covers both projects: the [assigned project demo starts at 13:00](https://youtu.be/esat5GoIlaw?t=780) and the [original project demo at 17:30](https://youtu.be/esat5GoIlaw?t=1050).

### Original project · Sistema de Comandas Profesional

The finished system covers a whole night at an event hall: waiters take orders per table and account, the kitchen and the bar move each order through its states, the cashier charges each account including prepaid packages, and the administrator manages the menu, events and audit log. The database enforces every rule through domains, constraints, triggers, procedures and a minimal application role. We wrote the C server and the Qt client ourselves, and published the client in the browser so anyone can try the real database.

<p>
  <a href="propio/README.md#partial-3"><img alt="Original project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/Actronix09/BD-Sistema-de-Comandas/tree/92f4ca14d8380a4c86a4452a5096daa922a9ab85"><img alt="Database source at the submitted revision" src="https://img.shields.io/badge/Database%20source-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://github.com/Actronix09/Sistema-de-Comandas/tree/98ea7b471b092b65741006a5ac61916f399ea08e"><img alt="Application source at the submitted revision" src="https://img.shields.io/badge/App%20source-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://actronix09.github.io/Sistema-de-Comandas/"><img alt="Open the public application" src="https://img.shields.io/badge/Public%20application-116466?style=for-the-badge"></a>
  <a href="https://youtu.be/esat5GoIlaw?t=1050"><img alt="Watch the original project demo on YouTube" src="https://img.shields.io/badge/Demo%20video-116466?style=for-the-badge&amp;logo=youtube"></a>
</p>

[Team contributions](propio/README.md#contributions-and-credits) · [GitHub Pages](https://actronix09.github.io/BD-Sistema-de-Comandas/)

### Assigned project · Sismos and fuentes alternas

We kept the original model of each of the three warehouses and added a fact from an official source. For earthquakes, a cross-match with USGS ComCat showed that the warehouse shifts the date of 23.7 % of the earthquakes by one day, and correcting it raises confirmation from 64.2 % to 83.5 %. For water, we loaded 555,752 real SACMEX reports. For public works, we replaced sample data with 59 real works from SHCP. All of it is checked by 42 automated tests.

<p>
  <a href="principal/README.md#partial-3"><img alt="Assigned project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/Actronix09/fuentes-alternas/tree/55ba6ae"><img alt="Assigned project at the submitted revision" src="https://img.shields.io/badge/Repository-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://actronix09.github.io/fuentes-alternas/"><img alt="Open the assigned project in GitHub Pages" src="https://img.shields.io/badge/GitHub%20Pages-116466?style=for-the-badge"></a>
  <a href="https://youtu.be/esat5GoIlaw?t=780"><img alt="Watch the assigned project demo on YouTube" src="https://img.shields.io/badge/Demo%20video-116466?style=for-the-badge&amp;logo=youtube"></a>
</p>

[Team contributions](principal/README.md#contributions-and-credits)

### Gallery · Partial 3

| Original project · 6 distinct captures | Assigned project · at least 1 capture per implemented improvement, plus the tables |
| --- | --- |
| [![Final public application](propio/docs/img/parcial-3/01-inicio.png)](propio/docs/img/parcial-3/01-inicio.png)<br>Public entry screen | [![Earthquake dates before and after](principal/docs/img/parcial-3/mejora-01-sismos-fechas.png)](principal/docs/img/parcial-3/mejora-01-sismos-fechas.png)<br>Earthquakes: 64.2 % → 83.5 % confirmed after correcting the date · [Verification](principal/README.md#evidence-for-partial-3) |
| [![Kitchen receiving orders](propio/docs/img/parcial-3/02-cocina.png)](propio/docs/img/parcial-3/02-cocina.png)<br>Kitchen receiving the orders | [![Water after the improvement](principal/docs/img/parcial-3/mejora-02-agua-despues.png)](principal/docs/img/parcial-3/mejora-02-agua-despues.png)<br>Water: 555,752 SACMEX reports integrated · [Before](principal/docs/img/parcial-3/mejora-02-agua-antes.png) |
| [![Orders stored in PostgreSQL](propio/docs/img/parcial-3/03-consulta.png)](propio/docs/img/parcial-3/03-consulta.png)<br>Orders stored in PostgreSQL | [![Public works after the improvement](principal/docs/img/parcial-3/mejora-03-obras-despues.png)](principal/docs/img/parcial-3/mejora-03-obras-despues.png)<br>Public works: 59 real SHCP works · [Before](principal/docs/img/parcial-3/mejora-03-obras-antes.png) |
| [![Cashier with open accounts](propio/docs/img/parcial-3/04-caja.png)](propio/docs/img/parcial-3/04-caja.png)<br>Cashier with open accounts | [![All checks pass](principal/docs/img/parcial-3/verificacion.png)](principal/docs/img/parcial-3/verificacion.png)<br>42 of 42 checks pass |
| [![Rules enforced by the database](propio/docs/img/parcial-3/05-validacion.png)](propio/docs/img/parcial-3/05-validacion.png)<br>Rules enforced by the database | |
| [![Tables of the system](propio/docs/img/parcial-3/06-tablas.png)](propio/docs/img/parcial-3/06-tablas.png)<br>The 20 tables with their columns, rows and size | [![Tables of the earthquake warehouse](principal/docs/img/parcial-3/tablas-sismos.png)](principal/docs/img/parcial-3/tablas-sismos.png)<br>Tables of the earthquake warehouse · [Water](principal/docs/img/parcial-3/tablas-agua.png) · [Public works](principal/docs/img/parcial-3/tablas-obras.png) |
