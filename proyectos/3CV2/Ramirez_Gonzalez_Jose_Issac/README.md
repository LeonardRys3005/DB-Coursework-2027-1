# Database projects · Sistema de Prevención de Apagones (CFE)

Semester 2027-1 · 3CV2 · IPN · ESCOM

<p align="center">
  <a href="#partial-1"><img src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge" alt="See Partial 1" loading="lazy"></a>
  <a href="#partial-2"><img src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge" alt="See Partial 2" loading="lazy"></a>
  <a href="#partial-3"><img src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge" alt="See Partial 3" loading="lazy"></a>
</p>

A design for an internal operations system that monitors transformer load readings against thresholds, raises preventive alerts and manages citizen reports and auditable work orders before power outages occur. The student documented the ER/EER model with weak entities and a disjoint, total report specialization, a 3NF/BCNF relational schema, and an equivalent RelaX and SQL query.

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Ramírez González José Issac | [@zacksito6](https://github.com/zacksito6) | Not described by the team |

Team pull requests: [#14](https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/14) · [#37](https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/37). Each student pastes the team pull request URL in their own Classroom submission.

## Partial 1

| Project | Required evidence | Submitted |
| --- | --- | --- |
| [Original project · Sistema de Prevención de Apagones (CFE)](propio/README.md) | Project idea, ER diagram, EER diagram, complete relational model and the published landing page | 4 captures |
| [Assigned project · Almacén de Datos Sísmicos (Seismic_Data_Geosciences)](principal/README.md) | Original article, repository and revision, downloaded folder, and its data or schema | 1 of 4 captures |

### Gallery · Partial 1

<table>
<tr><th>Original project · 4 captures</th><th>Assigned project · 1 captures</th></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-1/01-eer-infraestructura.png" width="260" alt="EER model: infrastructure and reports" loading="lazy"><br><sub>EER model: infrastructure and reports</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-1/01-observatorio-catalogos.png" width="260" alt="Seismic Catalogue Observatory running locally" loading="lazy"><br><sub>Seismic Catalogue Observatory running locally</sub></td></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-1/02-eer-atencion-sla.png" width="260" alt="EER model: field response and SLA audit" loading="lazy"><br><sub>EER model: field response and SLA audit</sub></td><td></td></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-1/03-relacional-reportes.png" width="260" alt="Relational model: reports and service points" loading="lazy"><br><sub>Relational model: reports and service points</sub></td><td></td></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-1/04-relacional-infraestructura.png" width="260" alt="Relational model: infrastructure, work orders and views" loading="lazy"><br><sub>Relational model: infrastructure, work orders and views</sub></td><td></td></tr>
</table>

## Partial 2

| Project | Required evidence | Submitted |
| --- | --- | --- |
| [Original project · Sistema de Prevención de Apagones (CFE)](propio/README.md) | Public web application, backend connection to the DBMS, and SQL result for the same test record, plus the deployment architecture diagram | 3 of 4 captures |
| [Assigned project · Almacén de Datos Sísmicos (Seismic_Data_Geosciences)](principal/README.md) | Updated manuscript, one local clone per team member, relational algebra queries with results, and the relational model or normalization analysis | 3 of 4 captures |

### Gallery · Partial 2

<table>
<tr><th>Original project · 3 captures</th><th>Assigned project · 3 captures</th></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-2/01-app-inicio.png" width="260" alt="Public application home page" loading="lazy"><br><sub>Public application home page</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-2/01-diseno-sistema.png" width="260" alt="System design of the Seismic Observatory" loading="lazy"><br><sub>System design of the Seismic Observatory</sub></td></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-2/02-app-registro.png" width="260" alt="Outage report registration" loading="lazy"><br><sub>Outage report registration</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-2/02-inicio.png" width="260" alt="Observatory home view" loading="lazy"><br><sub>Observatory home view</sub></td></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-2/03-select-postgresql.png" width="260" alt="SQL query showing the stored report in PostgreSQL" loading="lazy"><br><sub>SQL query showing the stored report in PostgreSQL</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-2/03-fuentes.png" width="260" alt="Catalog sources" loading="lazy"><br><sub>Catalog sources</sub></td></tr>
</table>

## Partial 3

| Project | Required evidence | Submitted |
| --- | --- | --- |
| [Original project · Sistema de Prevención de Apagones (CFE)](propio/README.md) | Five distinct captures of the finished application in use and the demo video | 4 of 5 captures |
| [Assigned project · Almacén de Datos Sísmicos (Seismic_Data_Geosciences)](principal/README.md) | At least one capture per implemented improvement with before-and-after results, and the demo video | 5 captures |

### Original project · Sistema de Prevención de Apagones (CFE)

#### Demo video

<img src="https://img.shields.io/badge/Video%20not%20submitted%20yet-6E7781?style=for-the-badge" alt="Video not submitted yet" loading="lazy">

### Assigned project · Almacén de Datos Sísmicos (Seismic_Data_Geosciences)

A browser-based observatory of North American earthquake catalogs. The student updated the SSN-UNAM catalog to 312,352 events (2000–2026) and built a star-schema SQLite data warehouse with a Python ETL script and a local OLAP viewer.

<p>
  <a href="https://github.com/zacksito6/Seismic_Data_Geosciences"><img src="https://img.shields.io/badge/Source%20code-181717?style=for-the-badge&amp;logo=github&amp;logoColor=white" alt="Source code" loading="lazy"></a>
</p>

#### Demo video

<img src="https://img.shields.io/badge/Video%20not%20submitted%20yet-6E7781?style=for-the-badge" alt="Video not submitted yet" loading="lazy">

### Gallery · Partial 3

<table>
<tr><th>Original project · 4 captures</th><th>Assigned project · 5 captures</th></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-3/01-consulta.png" width="260" alt="Citizen lookup by borough or neighborhood" loading="lazy"><br><sub>Citizen lookup by borough or neighborhood</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-3/01-mapa-catalogo.png" width="260" alt="Active catalog map" loading="lazy"><br><sub>Active catalog map</sub></td></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-3/02-estadisticas.png" width="260" alt="Network statistics dashboard" loading="lazy"><br><sub>Network statistics dashboard</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-3/02-comparacion-regiones.png" width="260" alt="Comparing two regions" loading="lazy"><br><sub>Comparing two regions</sub></td></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-3/03-mapa-riesgo.png" width="260" alt="Interactive risk map" loading="lazy"><br><sub>Interactive risk map</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-3/03-proximidad.png" width="260" alt="Proximity search" loading="lazy"><br><sub>Proximity search</sub></td></tr>
<tr><td align="center" width="50%"><img src="propio/docs/img/parcial-3/04-portal-personal.png" width="260" alt="CFE staff sign-in portal" loading="lazy"><br><sub>CFE staff sign-in portal</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-3/04-top10.png" width="260" alt="Top 10 events view" loading="lazy"><br><sub>Top 10 events view</sub></td></tr>
<tr><td></td><td align="center" width="50%"><img src="principal/docs/img/parcial-3/05-mapas-catalogos.png" width="260" alt="Catalog maps by country" loading="lazy"><br><sub>Catalog maps by country</sub></td></tr>
</table>

## Team notes

<details>
<summary>The team's own summary, as submitted</summary>

### Portafolio de Bases de Datos — Tercer Parcial (2027-1)

* **Institución:** Instituto Politécnico Nacional (IPN) — Escuela Superior de Cómputo (ESCOM)
* **Programa Académico:** Ingeniería en Sistemas Computacionales (Plan 2020)
* **Unidad de Aprendizaje:** Bases de Datos
* **Profesor:** M. en C. Gabriel Hurtado Avilés
* **Grupo:** 3CV2
* **Integrante:** Ramírez González José Issac *(Trabajo individual)*

---

#### Proyectos Integrados

1. **[Proyecto Propio: Sistema de Prevención de Apagones (CFE)](./propio/README.md)**
   * Capa interna de análisis y gestión operativa para la detección temprana de transformadores en riesgo de falla, generación de alertas preventivas y despacho de cuadrillas antes de que ocurra una interrupción del suministro eléctrico.
2. **[Proyecto Asignado: Almacén de Datos Sísmicos (`Seismic_Data_Geosciences`)](./principal/README.md)**
   * Repositorio modificado: `https://github.com/zacksito6/Seismic_Data_Geosciences`
   * Actualización del catálogo histórico del Servicio Sismológico Nacional (SSN - UNAM, 2000–2026) con **312,352 registros** e implementación de un Data Warehouse en esquema en estrella (`sismos_dw.sqlite`) con visor OLAP interactivo.

---

#### Índice de Evidencias por Parcial

| Parcial | Proyecto Propio (`propio/`) | Proyecto Asignado (`principal/`) |
| :--- | :--- | :--- |
| **Primer Parcial** | [Idea, ER, EER, Modelo Relacional, DDL y Landing Page](./propio/README.md#primer-parcial-diseño-y-landing-page) | [Lectura del artículo original y repositorio base](./principal/README.md#primer-parcial-repositorio-y-lectura-de-partida) |
| **Segundo Parcial** | [Aplicación conectada, Arquitectura, Normalización (3FN/FNBC) y RelaX](./propio/README.md#segundo-parcial-aplicación-conectada-y-normalización) | [Manuscrito R3, Álgebra Relacional, Normalización Dimensional y Propuestas](./principal/README.md#segundo-parcial-artículo-actualizado-r3-álgebra-relacional-y-normalización) |
| **Tercer Parcial** | [Sistema final en Internet, Modelos finales y Prácticas](./propio/README.md#tercer-parcial-sistema-final-y-evidencias-integradas) | [Mejoras implementadas (312,352 sismos), Data Warehouse y Cubo OLAP](./principal/README.md#tercer-parcial-mejoras-implementadas-y-cubo-de-datos) |

---

#### Video de Demostración (YouTube)

* **Enlace al video:** [COMPLETAR: Pegar URL de YouTube en modo Público o No listado]
* **Marcas de tiempo:**
  * `00:00` — Presentación e introducción al portafolio (Grupo 3CV2 — Ramírez González José Issac)
  * `01:00` — Demostración Proyecto Propio: Sistema de Prevención de Apagones (Arquitectura, BD y operación en vivo)
  * `13:30` — Demostración Proyecto Asignado: Almacén Sísmico actualizado (312,352 registros SSN y Data Warehouse OLAP)

---

#### Aportaciones del Integrante

* **Ramírez González José Issac (100%):** Diseño conceptual (ER/EER), conversión al modelo relacional y DDL, desarrollo frontend/backend y despliegue público del *Sistema de Prevención de Apagones*; clonación, análisis en álgebra relacional (RelaX), actualización del catálogo SSN (2000–2026), construcción ETL del Data Warehouse en esquema en estrella (`build_dw.py`) y desarrollo del visor OLAP (`view_dw.py`) para *Seismic_Data_Geosciences*.

---

#### Compendio de Evidencias Visuales (PDF)
* **[Descargar Documento de Evidencias (PDF)](./img/Evidencias%20Visuales%20del%20Portafolio%20de%20Bases%20de%20Datos.pdf)** — Contiene las capturas organizadas por parcial de los diagramas ER, EER, modelo relacional, terminal y despliegues.

</details>
