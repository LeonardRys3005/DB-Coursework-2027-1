# Database projects · Material receiving appointments (recibo-citas)

Semester 2027-1 · 3CV4 · IPN · ESCOM

<p align="center">
  <a href="#partial-1"><img src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge" alt="See Partial 1" loading="lazy"></a>
  <a href="#partial-2"><img src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge" alt="See Partial 2" loading="lazy"></a>
  <a href="#partial-3"><img src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge" alt="See Partial 3" loading="lazy"></a>
</p>

A web system to schedule supplier deliveries by dock and time slot and record what is received or rejected. The student designed a 12-table PostgreSQL 16 schema with least-privilege roles and built a Flask application with transactional registration, status changes and unit tests.

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Angel Ignacio Saavedra Lopez | [@AngelSL1405](https://github.com/AngelSL1405) | Not described by the team |

Team pull requests: [#12](https://github.com/gabrielhuav/DB-Coursework-2027-1/pull/12). Each student pastes the team pull request URL in their own Classroom submission.

## Partial 1

| Project | Required evidence | Submitted |
| --- | --- | --- |
| [Original project · Material receiving appointments (recibo-citas)](propio/README.md) | Project idea, ER diagram, EER diagram, complete relational model and the published landing page | 3 of 4 captures |
| [Assigned project · Mexico City water consumption data warehouse (Data_Warehouse_IJCOPI)](principal/README.md) | Original article, repository and revision, downloaded folder, and its data or schema | <img src="https://img.shields.io/badge/Not%20submitted-6E7781?style=for-the-badge" alt="Not submitted" loading="lazy"> |

### Gallery · Partial 1

<table>
<tr><th>Original project · 3 captures</th><th>Assigned project · 0 captures</th></tr>
<tr><td align="center" width="50%"><img src="capturas/p1_propio_er.png" width="260" alt="Modelo ER" loading="lazy"><br><sub>Modelo ER</sub></td><td align="center"><img src="https://img.shields.io/badge/Not%20submitted-6E7781?style=for-the-badge" alt="Not submitted" loading="lazy"></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p1_propio_eer.png" width="260" alt="Modelo EER" loading="lazy"><br><sub>Modelo EER</sub></td><td></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p1_propio_relacional.png" width="260" alt="Modelo Relacional" loading="lazy"><br><sub>Modelo Relacional</sub></td><td></td></tr>
</table>

## Partial 2

| Project | Required evidence | Submitted |
| --- | --- | --- |
| [Original project · Material receiving appointments (recibo-citas)](propio/README.md) | Public web application, backend connection to the DBMS, and SQL result for the same test record, plus the deployment architecture diagram | 6 captures |
| [Assigned project · Mexico City water consumption data warehouse (Data_Warehouse_IJCOPI)](principal/README.md) | Updated manuscript, one local clone per team member, relational algebra queries with results, and the relational model or normalization analysis | 1 of 4 captures |

### Gallery · Partial 2

<table>
<tr><th>Original project · 6 captures</th><th>Assigned project · 1 captures</th></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_arquitectura.png" width="260" alt="Arquitectura" loading="lazy"><br><sub>Arquitectura</sub></td><td align="center" width="50%"><img src="capturas/p2_asig_relax_Q2.jpg" width="260" alt="RelaX Q2 asignado" loading="lazy"><br><sub>RelaX Q2 asignado</sub></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_relax_E11.jpg" width="260" alt="RelaX E11" loading="lazy"><br><sub>RelaX E11</sub></td><td></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_publica_inicio.jpg" width="260" alt="Inicio público" loading="lazy"><br><sub>Inicio público</sub></td><td></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_registro_ok.jpg" width="260" alt="Registro Cita 100" loading="lazy"><br><sub>Registro Cita 100</sub></td><td></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_conexion_bd.jpg" width="260" alt="Salud BD" loading="lazy"><br><sub>Salud BD</sub></td><td></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_select_bd.png" width="260" alt="SELECT Cita 100" loading="lazy"><br><sub>SELECT Cita 100</sub></td><td></td></tr>
</table>

## Partial 3

| Project | Required evidence | Submitted |
| --- | --- | --- |
| [Original project · Material receiving appointments (recibo-citas)](propio/README.md) | Five distinct captures of the finished application in use and the demo video | 6 captures |
| [Assigned project · Mexico City water consumption data warehouse (Data_Warehouse_IJCOPI)](principal/README.md) | At least one capture per implemented improvement with before-and-after results, and the demo video | 4 captures |

### Original project · Material receiving appointments (recibo-citas)

<p>
  <a href="https://github.com/AngelSL1405/recibo-citas/commit/a0c9eda"><img src="https://img.shields.io/badge/Source%20code-181717?style=for-the-badge&amp;logo=github&amp;logoColor=white" alt="Source code" loading="lazy"></a>
  <a href="https://angelsl1405.github.io/recibo-citas/"><img src="https://img.shields.io/badge/Landing%20page-2ea44f?style=for-the-badge" alt="Landing page" loading="lazy"></a>
  <a href="https://youtu.be/Z9e3wlp_xv0"><img src="https://img.shields.io/badge/YouTube%20demo-FF0000?style=for-the-badge&amp;logo=youtube&amp;logoColor=white" alt="YouTube demo" loading="lazy"></a>
</p>

#### Demo video

<a href="https://youtu.be/Z9e3wlp_xv0"><img src="https://img.youtube.com/vi/Z9e3wlp_xv0/hqdefault.jpg" width="480" alt="Original project demo video" loading="lazy"></a>

### Assigned project · Mexico City water consumption data warehouse (Data_Warehouse_IJCOPI)

A star-schema data warehouse of Mexico City water consumption and weather data in PostgreSQL 16. The student implemented a robust median/MAD anomaly detector and a materialized view that made the colony-by-bimester query about 30 times faster.

<p>
  <a href="https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/commit/ec9579e"><img src="https://img.shields.io/badge/Repository-181717?style=for-the-badge&amp;logo=github&amp;logoColor=white" alt="Repository" loading="lazy"></a>
  <a href="https://angelsl1405.github.io/Data_Warehouse_IJCOPI/"><img src="https://img.shields.io/badge/Landing%20page-2ea44f?style=for-the-badge" alt="Landing page" loading="lazy"></a>
  <a href="https://youtu.be/Z9e3wlp_xv0"><img src="https://img.shields.io/badge/YouTube%20demo-FF0000?style=for-the-badge&amp;logo=youtube&amp;logoColor=white" alt="YouTube demo" loading="lazy"></a>
</p>

#### Demo video

<a href="https://youtu.be/Z9e3wlp_xv0"><img src="https://img.youtube.com/vi/Z9e3wlp_xv0/hqdefault.jpg" width="480" alt="Assigned project demo video" loading="lazy"></a>

### Gallery · Partial 3

<table>
<tr><th>Original project · 6 captures</th><th>Assigned project · 4 captures</th></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_publica_inicio.jpg" width="260" alt="Acceso público" loading="lazy"><br><sub>Acceso público</sub></td><td align="center" width="50%"><img src="capturas/p3_asig_mejora1_grafica.png" width="260" alt="Gráfica Mejora 1" loading="lazy"><br><sub>Gráfica Mejora 1</sub></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_registro_ok.jpg" width="260" alt="Registro principal" loading="lazy"><br><sub>Registro principal</sub></td><td align="center" width="50%"><img src="capturas/p3_asig_mejora1_terminal.png" width="260" alt="Terminal Mejora 1" loading="lazy"><br><sub>Terminal Mejora 1</sub></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p2_propio_select_bd.png" width="260" alt="Datos en BD" loading="lazy"><br><sub>Datos en BD</sub></td><td align="center" width="50%"><img src="capturas/p3_asig_mejora2_explain.png" width="260" alt="EXPLAIN ANALYZE Mejora 2" loading="lazy"><br><sub>EXPLAIN ANALYZE Mejora 2</sub></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p3_propio_otra_funcion.jpg" width="260" alt="Cambio de estado" loading="lazy"><br><sub>Cambio de estado</sub></td><td align="center" width="50%"><img src="principal/docs/img/parcial-3/mejora1-resultados.png" width="260" alt="Improvement 1: detector results compared" loading="lazy"><br><sub>Improvement 1: detector results compared</sub></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p3_propio_validacion.jpg" width="260" alt="Validación web" loading="lazy"><br><sub>Validación web</sub></td><td></td></tr>
<tr><td align="center" width="50%"><img src="capturas/p3_propio_tests.png" width="260" alt="Pruebas unitarias" loading="lazy"><br><sub>Pruebas unitarias</sub></td><td></td></tr>
</table>

## Team notes

<details>
<summary>The team's own summary, as submitted</summary>

- **Grupo:** `3CV4`
- **Equipo / Integrante:** Angel Ignacio Saavedra Lopez (`@AngelSL1405`, trabajo individual)
- **Ficha del proyecto propio (`recibo-citas`):** [Ver proyecto propio](propio/README.md)
- **Ficha del proyecto asignado (`Data_Warehouse_IJCOPI`):** [Ver proyecto asignado](principal/README.md)
- **Video de demostración (YouTube):** https://youtu.be/Z9e3wlp_xv0

#### Enlaces principales

| Proyecto | Repositorio | Versión publicada | Commit de referencia |
|---|---|---|---|
| **Proyecto propio** (Citas de recibo de materiales) | https://github.com/AngelSL1405/recibo-citas | https://angelsl1405.github.io/recibo-citas/ | [`a0c9eda`](https://github.com/AngelSL1405/recibo-citas/commit/a0c9eda) |
| **Proyecto asignado** (Consumo de agua CDMX — SACMEX) | https://github.com/AngelSL1405/Data_Warehouse_IJCOPI | https://angelsl1405.github.io/Data_Warehouse_IJCOPI/ | [`ec9579e`](https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/commit/ec9579e) |

#### Resumen por parcial

| Parcial | [Proyecto propio](propio/README.md) | [Proyecto asignado](principal/README.md) |
|---|---|---|
| **Primero** | Idea, modelos ER, EER, conversión al modelo relacional, DDL en PostgreSQL 16 y landing page en GitHub Pages | Fork y clon del repositorio base, lectura del artículo original (ICOKG 2026) y verificación de esquema/datos |
| **Segundo** | App Flask + PostgreSQL 16 expuesta vía Cloudflare Tunnel HTTPS, diagrama de arquitectura, normalización (3FN/FNBC) y RelaX (`E11`) | Manuscrito v3 actualizado, 3 consultas en álgebra relacional + SQL + RelaX (`Q2`), normalización de dimensiones y 2 mejoras propuestas |
| **Tercero** | Versión final con registro transaccional (Cita #100), detalle, filtro, cambio de estado (`EN_ANDEN` con rol `app_web`), pruebas unitarias (8/8 OK) y acceso desde Internet | Implementación y evidencia antes/después de **Mejora 1** (detector robusto `M_g`, datos sintéticos y reales) y **Mejora 2** (vista materializada: `51.413 ms → 1.665 ms`, `EXCEPT` = 0/0) |

#### Aportaciones de integrantes

| Integrante | Usuario GitHub | Aportaciones |
|---|---|---|
| Angel Ignacio Saavedra Lopez | `@AngelSL1405` | Trabajo individual completo: modelado ER/EER/relacional, scripts SQL, roles de mínimo privilegio, migraciones, backend Flask, pruebas unitarias, landing page en GitHub Pages, despliegue público con Cloudflare Tunnel, montaje y consultas del almacén asignado, análisis del manuscrito v3, implementación y evaluación de Mejora 1 y Mejora 2, documentación y video de demostración. |

</details>
