# Database projects · POLIMERCADO

Semester 2027-1 · 3CV2 · IPN · ESCOM

<p align="center">
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
</p>

Format reference · [Android coursework repository](https://github.com/gabrielhuav/MobileApp-Coursework-2027-1) · [Android project README example](https://github.com/gabrielhuav/MobileApp-Coursework-2027-1/blob/main/plantillas/README_PROYECTO.md)

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Antonio Giovanni García Carrasco | [@giovaniscoo](https://github.com/giovaniscoo) | ER/EER modeling, 3NF/BCNF normalization, PoliMercado SPA frontend & Supabase integration, Docker setup, and SQL improvements for the Seismic Data Warehouse |
| Yair Tereso Ramirez | [@Yair07rm](https://github.com/yair07rm) | Relational schema transformation, DDL/DML scripts, relational algebra queries (Relax & PostgreSQL), and test validation |
| Emiliano Moctezuma Pérez | [@emoctezumap](https://github.com/emoctezumap) | Technical documentation, APA 7 literature review (original and R3 manuscripts), functional testing, and portfolio integration |

[Team pull request](https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/46). Each student pastes this URL in their own Classroom submission. All team members use the same pull request URL.

## Partial 1

| Project | Evidence |
| --- | --- |
| [Original project · PoliMercado](propio/README.md#partial-1) | Project idea, ER diagram, EER diagram, complete relational model, and the published landing page |
| [Assigned project · Seismic Data Visualization System](#partial-1) | Original article, repository and revision, downloaded folder, and source, data, or schema visible in the repository or article |

### Gallery · Partial 1

| Original project · 4 captures | Assigned project · 4 captures |
| --- | --- |
| [![ER diagram](evidencias/ModeloER.png)](evidencias/ModeloER.png)<br>ER diagram | [![Title and authors of the original article](evidencias/autor.png)](evidencias/autor.png)<br>Original article with title, authors, and DOI or source |
| [![EER diagram](evidencias/ModeloEER.jpg)](evidencias/ModeloEER.jpg)<br>EER diagram | [![Original repository and revision](evidencias/PrimerParcial2.jpeg)](evidencias/PrimerParcial2.jpeg)<br>Original repository and downloaded revision |
| [![Complete relational model](evidencias/ModeloRelacionalCompleto.png)](evidencias/ModeloRelacionalCompleto.png)<br>Complete relational model | [![Downloaded local project folder](evidencias/PrimerParcial%283%29.jpeg)](evidencias/PrimerParcial%283%29.jpeg)<br>Downloaded folder |
| [![Public landing page](evidencias/landingPage.png)](evidencias/landingPage.png)<br>Public landing page | [![Source, data, or schema](evidencias/PrimerParcial%284%29.jpeg)](evidencias/PrimerParcial%284%29.jpeg)<br>Source, data, or schema in the repository or article |

## Partial 2

| Project | Evidence |
| --- | --- |
| [Original project · PoliMercado](propio/README.md#partial-2) | Public web application, backend connection to the DBMS, and SQL result for the same test record. Deployment architecture diagram: pending |
| [Assigned project · Seismic Data Visualization System](#partial-2) | Updated manuscript, a local clone per team member, relational algebra queries and results, relational model or normalization analysis, and proposed improvements |

### Gallery · Partial 2

| Original project · 4 captures | Assigned project |
| --- | --- |
| [![Entry screen of the public application](evidencias/landingPage.png)](evidencias/landingPage.png)<br>Entry screen of the public application | ![Screenshot not submitted](https://img.shields.io/badge/Screenshot%20not%20submitted-6c757d?style=for-the-badge)<br>Updated manuscript (R3) |
| [![Test record submitted through the public application](evidencias/2Parcial/TestRecord.png)](evidencias/2Parcial/TestRecord.png)<br>Test record submitted through the public application | [![Local repository clone](evidencias/2Parcial/SegundoParcial2.png)](evidencias/2Parcial/SegundoParcial2.png)<br>Local repository clone |
| [![Backend connection to the DBMS](evidencias/SegundoParcial.jpeg)](evidencias/SegundoParcial.jpeg)<br>Backend connection to the DBMS with credentials out of view | [![Relational algebra query with its result](evidencias/2Parcial/SegundoParcial3.png)](evidencias/2Parcial/SegundoParcial3.png)<br>Relational algebra query and result |
| [![SELECT shows the same test record](evidencias/prueba_select.png)](evidencias/prueba_select.png)<br>SELECT for the same test record | [![Relational model or normalization analysis](evidencias/2Parcial/SegundoParcial4.png)](evidencias/2Parcial/SegundoParcial4.png)<br>Dimensional normalization analysis |
## Partial 3

Show each complete project in a YouTube demo, preferably within 15 minutes per project. Use two videos or one shared video. For a shared video, link each project's button and thumbnail to the timestamp where its demo starts.

### Original project · PoliMercado

PoliMercado is a full-stack student marketplace web application built for the 26 academic units of the Instituto Politécnico Nacional (IPN). It enables students, faculty, and administrative staff to publish academic materials and everyday items, filter listings by school or category, register transactions, and contact sellers directly via WhatsApp, backed by a normalized PostgreSQL database hosted on Supabase.

<p>
  <a href="propio/README.md#partial-3"><img alt="Original project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/giovaniscoo/polimercado"><img alt="Original project source at the submitted revision" src="https://img.shields.io/badge/Source%20code-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://giovaniscoo.github.io/polimercado/"><img alt="Open the public application" src="https://img.shields.io/badge/Public%20application-116466?style=for-the-badge"></a>
</p>

[Team contributions](https://github.com/giovaniscoo/polimercado/commits/main) · [GitHub Pages](https://giovaniscoo.github.io/polimercado/)

#### Demo video

![Video not submitted](https://img.shields.io/static/v1?label=&message=Video%20not%20submitted&color=6E7781&style=for-the-badge)

### Assigned project · Seismic Data Visualization System

The assigned project implements a containerized PostgreSQL Data Warehouse based on the updated R3 seismic impact manuscript (`dim_sismos` and `fact_impacto_sismos_imputed`). For Partial 3, our team implements three warehouse extensions proposed in Partial 2: a structured damage registry (`fact_registro_danos`), an analytical view for spatiotemporal seismic swarm detection (`vw_deteccion_enjambres`), and an automated zone threshold alert trigger (`trg_alerta_sismo`).

<p>
  <a href="#partial-3"><img alt="Assigned project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/giovaniscoo/Seismic-Data-Visualization-System"><img alt="Assigned project fork at the submitted revision" src="https://img.shields.io/badge/Fork-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://github.com/giovaniscoo/Seismic-Data-Visualization-System#readme"><img alt="Open the assigned project documentation" src="https://img.shields.io/badge/Repository%20Docs-116466?style=for-the-badge"></a>
</p>

[Team contributions](https://github.com/giovaniscoo/Seismic-Data-Visualization-System/commits/main)

#### Demo video

[![Assigned project demo video thumbnail](https://img.youtube.com/vi/HOmBKGRZy5k/hqdefault.jpg)](https://www.youtube.com/watch?v=HOmBKGRZy5k)

[Watch the assigned project demo on YouTube](https://youtu.be/H-3kx6mvEEE)

[Extra video of church project](https://www.youtube.com/watch?v=C0PRyQ31Mus)

### Gallery · Partial 3

| Original project · 5 distinct captures |  |
| --- | --- |
| [![Final public application](evidencias/prueba_2.png)](evidencias/prueba_2.png)<br>Public entry screen | 
| [![Registration in the final application](evidencias/prueba_2.png)](evidencias/prueba_2.png)<br> |
| [![Query result in the final application](evidencias/prueba_3.png)](evidencias/prueba_3.png)<br> |
| [![Report in the final application](evidencias/prueba_4.png)](evidencias/prueba_4.png)<br> | 
