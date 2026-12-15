# Database projects · TRAZEX

Semester 2027-1 · 3CV4 · IPN · ESCOM

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Esparza Ramón Fernando Adán | [@adamighti2](https://github.com/adamighti2) | Individual project; documented local execution and verification of TRAZEX and the expanded Water warehouse. |

## Partial 1

| Project | Evidence |
| --- | --- |
| [Original project · TRAZEX](propio/README.md#partial-1) | Project idea, ER, EER, relational model, DDL and public introductory landing page. |
| [Assigned project · Water consumption in Mexico City](principal/README.md#partial-1) | Original conference manuscript, archived repository revision, downloaded folder, reading summary and original SQL schema. |

### Gallery · Partial 1

| Original project | Assigned project |
| --- | --- |
| [![ER diagram](propio/docs/img/parcial-1/01-er.png)](propio/docs/img/parcial-1/01-er.png)<br>ER model, reconstructed | [![Original article](principal/docs/img/parcial-1/01-articulo-original.png)](principal/docs/img/parcial-1/01-articulo-original.png)<br>Title and authors; contact details omitted |
| [![EER diagram](propio/docs/img/parcial-1/02-eer.png)](propio/docs/img/parcial-1/02-eer.png)<br>EER model, revised | [![Original repository](principal/docs/img/parcial-1/02-repositorio-revision.png)](principal/docs/img/parcial-1/02-repositorio-revision.png)<br>Archived revision c4de86d |
| [![Relational model](propio/docs/img/parcial-1/03-relacional.png)](propio/docs/img/parcial-1/03-relacional.png)<br>Relational model | [![Downloaded folder](principal/docs/img/parcial-1/03-carpeta-descargada.png)](principal/docs/img/parcial-1/03-carpeta-descargada.png)<br>Original revision downloaded on @adamighti2’s computer |
| [![Public landing page](propio/docs/img/parcial-1/04-landing-publica.png)](propio/docs/img/parcial-1/04-landing-publica.png)<br>[GitHub Pages](https://adamighti2.github.io/DB-Coursework-2027-1/proyectos/3CV4/TRAZEX/propio/landing/) | [![Original SQL schema](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)<br>Exported view of verified upstream DDL |

## Partial 2

| Project | Evidence |
| --- | --- |
| [Original project · TRAZEX](propio/README.md#partial-2) | Existing local web application, normalization, relational algebra and SQL. Public ngrok demonstration, matching registration and SELECT, and actual deployment architecture. |
| [Assigned project · Water consumption in Mexico City](principal/README.md#partial-2) | Updated v3 manuscript, historical warehouse execution, three SQL queries, dimensional normalization and two improvement proposals. |

The current evidence for this period is linked to exact source revisions. The public registration and matching SELECT were verified on 15 December. Water SQL was reproduced from a six-table snapshot on 14 December; all 27,990 reproduced SQL rows also matched the archived December outputs after the documented historical encoding repair. Full new warehouse reconstruction and Water RelaX comparison are not established; the latter attempt stopped at sample extraction. See [comparison](principal/docs/pruebas/parcial-2/comparacion-historica.txt) and [diagnostic](principal/docs/pruebas/parcial-2/relax-diagnostico.txt). The public application requires the laptop, Docker and ngrok to remain online.

### Gallery · Partial 2

| Original project | Assigned project |
| --- | --- |
| [Public form](propio/docs/img/parcial-2/01-app-publica.jpg) · [Public registration](propio/docs/img/parcial-2/02-registro-publico.jpg) | [Updated manuscript](principal/docs/img/parcial-2/01-articulo-actualizado.png) · [Updated clone](principal/docs/img/parcial-2/02-clon-adamighti2.png) |
| [Backend connection report](propio/docs/img/parcial-2/03-backend-sgbd.png) · [Matching SELECT](propio/docs/img/parcial-2/04-select-registro.png) | [Selection](principal/docs/img/parcial-2/consulta-01.png) · [Projection](principal/docs/img/parcial-2/consulta-02.png) · [Join](principal/docs/img/parcial-2/consulta-03.png) |
| [Actual deployment architecture](propio/docs/arquitectura/parcial-2.svg) · [Public application](https://quadrant-truck-unbiased.ngrok-free.dev/) | [Dimensional normalization](principal/docs/img/parcial-2/modelo-o-normalizacion.png) |

## Partial 3

| Project | Results |
| --- | --- |
| [TRAZEX](propio/README.md#partial-3) | Public P3 registration, direct SELECT, progress and documentary reports, duplicate rejection, 27 executed SQL queries. |
| [Water consumption in Mexico City](principal/README.md#partial-3) | Real B5 recovery and synthetic technical alert evaluation. Real independent validation and warehouse integration of the second improvement remain incomplete. |

[Architecture](propio/docs/arquitectura/parcial-3.svg) · [Exact code](codigo/parcial-3/LEEME.md) · [Water before/after results](principal/docs/mejoras/resultados-p3.md).

| TRAZEX | Water |
| --- | --- |
| [Public entry](propio/docs/img/parcial-3/01-acceso-publico.png) · [Registration](propio/docs/img/parcial-3/02-registro.png) · [Clients](propio/docs/img/parcial-3/03-clientes.png) | [B5 recovery JSON](principal/docs/pruebas/parcial-3/recuperacion-b5.json) · [Recovered file and SHA-256](principal/docs/img/parcial-3/01-recuperacion-b5.png) |
| [Expeditions](propio/docs/img/parcial-3/04-expedientes.png) · [Documents](propio/docs/img/parcial-3/05-control-documental.png) · [Duplicate rejection](propio/docs/img/parcial-3/06-rfc-duplicado.png) | [Synthetic alert evaluation](principal/docs/img/parcial-3/02-alertas.png) |

Video of both projects: pending. The PR is not yet opened. The public demo is temporary and depends on the running laptop and tunnel. The limitations from P2 remain documented.

## Contributions and credits

Individual coursework. ChatGPT (OpenAI) was used during project development and documentation. See [contributions](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/aportaciones.md). The models are revised reconstructions, and the original Water project is credited in its project sheet.
