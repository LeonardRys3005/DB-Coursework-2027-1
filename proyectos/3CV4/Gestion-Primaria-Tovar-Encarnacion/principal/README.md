# Proyecto asignado · Sistema de Visualización de Datos Sísmicos (Sismos)

## Ejecución y verificación

- **Entorno probado.** PostgreSQL `17`, PHP `8.2-apache` (`pdo_pgsql`, `pgsql`), Docker Compose v2. Puertos: web `8080->80`, base de datos `5434->5432`.
- **Configuración y arranque.**
bash
git clone https://github.com/SebasTMC/Seismic-Data-Visualization-System.git
cd Seismic-Data-Visualization-System
docker compose up -d
# Esperar carga inicial (00..05) y aplicar mejoras (06..08):
cat sql/06-indexes.sql sql/07-integrity-constraints.sql sql/08-analytical-views.sql | docker compose exec -T db psql -U postgres -d datawarehouse

- **Revisión entregada.** [Fork (`SebasTMC/Seismic-Data-Visualization-System`)](https://github.com/SebasTMC/Seismic-Data-Visualization-System/tree/ee44706) · Repositorio original: [`gabrielhuav/Seismic-Data-Visualization-System`](https://github.com/gabrielhuav/Seismic-Data-Visualization-System).
- **Demo pública.** [GitHub Pages](https://sebastmc.github.io/Seismic-Data-Visualization-System/). Las consultas dinámicas en PHP/PostgreSQL y las pruebas `EXPLAIN ANALYZE` se reproducen localmente con `docker compose up -d` en `http://localhost:8080/vista.html`.

<p>
  <a href="#parcial-1"><img alt="Ver Parcial 1" src="https://img.shields.io/badge/Parcial%201-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-2"><img alt="Ver Parcial 2" src="https://img.shields.io/badge/Parcial%202-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-3"><img alt="Ver Parcial 3" src="https://img.shields.io/badge/Parcial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Volver al portafolio" src="https://img.shields.io/badge/Portafolio-116466?style=for-the-badge"></a>
</p>

## Parcial 1

- **Descarga.** [Repositorio original](https://github.com/gabrielhuav/Seismic-Data-Visualization-System) · [Fork del equipo](https://github.com/SebasTMC/Seismic-Data-Visualization-System).
- **Lectura original.** [Artículo original (DOI: 10.24275/AZC2026E1004)](https://doi.org/10.24275/AZC2026E1004).
  - **Cita APA 7:** Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. *AZCATL Revista de Divulgación en Ciencias, Ingeniería e Innovación*, 4(6), 28–33. https://doi.org/10.24275/AZC2026E1004
  - **Resumen:** Atiende la baja accesibilidad técnica del catálogo del SSN (>300,000 sismos) construyendo un almacén dimensional en PostgreSQL integrado con datos censales demográficos (2020) y económicos (2019) del INEGI, visualizado mediante mapas interactivos en PHP y Docker.
- **Modelo reconstruido.** [Diagrama EER reconstruido](docs/img/parcial-1/eer-reconstruido.png) · [Repositorio Práctica 2 y correspondencia](https://github.com/SebasTMC/Practica-2-).

### Evidencias del Parcial 1

| Captura | Qué comprueba |
| --- | --- |
| [Artículo original](docs/img/parcial-1/01-articulo-original.png) | Título, autores y DOI `10.24275/AZC2026E1004` |
| [Repositorio y revisión](docs/img/parcial-1/02-repositorio-revision.png) | Ubicación del repositorio original y revisión descargada |
| [Carpeta descargada](docs/img/parcial-1/03-carpeta-descargada.png) | Archivos del proyecto en disco local |
| [Datos y esquema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Correspondencia entre las tablas cargadas y el artículo |

## Parcial 2

- **Artículo actualizado.** Manuscrito actualizado R3 (Sismos) vinculado a la tabla de hechos imputada (`fact_impacto_sismos_imputed`) y las 4 dimensiones (`dim_zonas`, `dim_tiempo`, `dim_sismos`, `dim_economia`). Frente al artículo original de divulgación, R3 formaliza indicadores imputados de riesgo (`determinante_de_riesgo`, `riesgo_proporcional`, `indice_zscore`) y el cruce de impacto económico.
- **Clones locales.** Clon verificado de forma independiente por `@SebasTMC` y `@bRYANNDAVID78`.
- **Álgebra relacional y SQL.** [Tres consultas con expresión algebraica, árbol de operadores, RelaX y SQL](docs/algebra-y-normalizacion.md).
- **Normalización dimensional.** [Formas normales de las 4 dimensiones (2FN) vs. tabla de hechos (3FN) y justificación](docs/algebra-y-normalizacion.md#2-normalización-de-las-dimensiones-y-justificación-dimensional).
- **Propuestas de mejora.** [Issues en el fork](https://github.com/SebasTMC/Seismic-Data-Visualization-System/issues): (1) Índices B-Tree sobre FKs y columnas de filtro, (2) Restricciones `NOT NULL` y `CHECK` de dominio en `fact_impacto_sismos_imputed` y `dim_sismos`, (3) Vistas analíticas reutilizables (`vw_impacto_por_entidad`, `vw_evolucion_anual_sismos`) y corrección de enrutamiento raíz/Dockerfile.

### Evidencias del Parcial 2

| Captura | Qué comprueba |
| --- | --- |
| [Artículo actualizado](docs/img/parcial-2/01-articulo-actualizado.png) | Identidad y versión del manuscrito R3 |
| [Clon de SebasTMC](docs/img/parcial-2/clon-SebasTMC.png) | Repositorio clonado en la PC de Sebastián Tovar Muñoz (`@SebasTMC`) |
| [Clon de bRYANNDAVID78](docs/img/parcial-2/clon-bRYANNDAVID78.png) | Repositorio clonado en la PC de Bryan David Encarnación Lorenzana (`@bRYANNDAVID78`) |
| [Consulta 1](docs/img/parcial-2/consulta-01.png) | Selección y proyección con resultado |
| [Consulta 2](docs/img/parcial-2/consulta-02.png) | Reunión en esquema estrella con resultado |
| [Consulta 3](docs/img/parcial-2/consulta-03.png) | Reunión con agrupación y resultado |
| [Normalización](docs/img/parcial-2/modelo-o-normalizacion.png) | Modelo dimensional y análisis de formas normales |

## Parcial 3

- **Implementación.** Tres scripts SQL (`06-indexes.sql`, `07-integrity-constraints.sql`, `08-analytical-views.sql`) y ajuste de enrutamiento/contenedor aplicados sobre el fork.
- **Verificación antes vs. después.** (1) `EXPLAIN (ANALYZE, BUFFERS)` pasó de `36.865 ms` (`Parallel Seq Scan`, `7,570` buffers) a `4.071 ms` (`Bitmap Index Scan` + `Index Scan`, `2,154` buffers; **9.0x más rápido**, -89% tiempo y -71.5% páginas); (2) `INSERT` inválido (`NULL` en `id_sismo` y valores negativos `-10`/`-50`) aceptado antes (`INSERT 0 1`) vs. rechazado después (`not-null constraint` y `chk_fact_impacto_no_negativo`); (3) raíz HTTP `/` pasó de `403 Forbidden` a `302 Found` → `200 OK` (`/vista.html`), y las vistas `vw_impacto_por_entidad` (Oaxaca #1) y `vw_evolucion_anual_sismos` (`196,576` sismos acumulados) operan correctamente.
- **Demo.** [Fork en la revisión entregada](https://github.com/SebasTMC/Seismic-Data-Visualization-System/tree/ee44706) · [Demostración completa en YouTube](ASSIGNED_YOUTUBE_URL) · [Consultas analíticas con funciones de ventana](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/blob/practica9-12/practica9-12/consultas/sismos-analiticas.sql).

### Evidencias del Parcial 3

| Mejora propuesta | Implementación | Captura | Verificación |
| --- | --- | --- | --- |
| [Issue #1 · Índices B-Tree](https://github.com/SebasTMC/Seismic-Data-Visualization-System/issues/1) | [`06-indexes.sql`](docs/sql/06-indexes.sql) | [Antes](docs/img/parcial-3/mejora-01-antes.png) · [Después](docs/img/parcial-3/mejora-01-despues.png) | `36.865 ms` (`Seq Scan`) → `4.071 ms` (`Index Scan`, 9.0x más rápido) |
| [Issue #2 · Restricciones de integridad](https://github.com/SebasTMC/Seismic-Data-Visualization-System/issues/2) | [`07-integrity-constraints.sql`](docs/sql/07-integrity-constraints.sql) | [Rechazo de inserción inválida](docs/img/parcial-3/mejora-02.png) | `INSERT 0 1` (antes) → rechazo `NOT NULL` y `chk_fact_impacto_no_negativo` (después) |
| [Issue #3 · Vistas analíticas y enrutamiento](https://github.com/SebasTMC/Seismic-Data-Visualization-System/issues/3) | [`08-analytical-views.sql`](docs/sql/08-analytical-views.sql) | [Vistas y tablero](docs/img/parcial-3/mejora-03.png) | HTTP `403` → `302`/`200` en `/` + resultados de 2 vistas analíticas |

## Aportaciones y créditos

| Integrante | Aportación | Evidencia |
| --- | --- | --- |
| Sebastián Tovar Muñoz | Entorno Docker/PostgreSQL 17, mejoras SQL (`06`–`08`), consultas analíticas y fork | [Commits (`SebasTMC`)](https://github.com/SebasTMC/Seismic-Data-Visualization-System/commits/main) |
| Bryan David Encarnación Lorenzana | Clon local, validación de álgebra relacional, normalización y pruebas de tablero | [Aportaciones P6–P8](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/blob/main/practica6-8/integrantes/bryan-david-encarnacion-lorenzana.md) |

**Créditos y declaración de IA:** Sistema original y datos base por Villa Vargas, Hurtado Avilés y Climent Hernández (Licencia MIT), con datos abiertos del SSN e INEGI. Se utilizó IA generativa (Gemini) como apoyo en optimización SQL y estructura documental; todas las pruebas fueron ejecutadas y verificadas localmente por el equipo.