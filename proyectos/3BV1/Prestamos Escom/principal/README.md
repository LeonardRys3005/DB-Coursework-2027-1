# Proyecto asignado · Seismic Data Geosciences (datos sísmicos)

## Ejecutar y verificar

- **Entorno probado.** Aplicación web estática servida por nginx (contenedor), PostgreSQL 16 (tabla `events` cargada desde `system/dist/data`), pgAdmin y Podman Compose. Puertos: web `127.0.0.1:8787`, pgAdmin `127.0.0.1:5050`, base de datos `127.0.0.1:5432`.
- **Montaje.** Ver [`docs/montaje.md`](docs/montaje.md):
  ```bash
  git clone https://github.com/hacmoni2/Seismic_Data_Geosciences
  cd Seismic_Data_Geosciences
  podman compose up -d --build web db loader pgadmin
  ```
  Verificación: `SELECT catalog_id, COUNT(*) FROM events GROUP BY catalog_id;`. La base local usa credenciales de prueba desechables definidas en el `compose.yml` original.
- **Revisión entregada.** [Fork en la revisión entregada](https://github.com/hacmoni2/Seismic_Data_Geosciences/tree/main). Revisión del original: [`61bdf73`](https://github.com/gabrielhuav/Seismic_Data_Geosciences/commit/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f); la punta del fork al revisarlo era [`5908668`](https://github.com/hacmoni2/Seismic_Data_Geosciences/commit/59086682c9a45211b1e1f47f95a9e4d390b9d6ef) («Agrega contenedor Podman con nginx, túnel Cloudflare, Postgres y pgAdmin»).
- **Demo pública.** [GitHub Pages](https://gabrielhuav.github.io/Seismic_Data_Geosciences/) del original. Las funciones que requieren el SGBD (la tabla `events` en PostgreSQL) necesitan el montaje local con Compose; el panel SQL del navegador funciona sin backend.

<p>
  <a href="#parcial-1"><img alt="Ver Parcial 1" src="https://img.shields.io/badge/Parcial%201-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-2"><img alt="Ver Parcial 2" src="https://img.shields.io/badge/Parcial%202-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-3"><img alt="Ver Parcial 3" src="https://img.shields.io/badge/Parcial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Volver al portafolio" src="https://img.shields.io/badge/Portafolio-116466?style=for-the-badge"></a>
</p>

## Parcial 1

- **Descarga.** [Repositorio original](https://github.com/gabrielhuav/Seismic_Data_Geosciences), [commit descargado](https://github.com/gabrielhuav/Seismic_Data_Geosciences/commit/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f) y mi [fork](https://github.com/hacmoni2/Seismic_Data_Geosciences).
- **Lectura original.** `PENDIENTE`: enlaza la primera versión del artículo que leíste en el Parcial 1 y cítala en APA 7 (título, autores, DOI o fuente). El manuscrito actualizado se cita en el Parcial 2. Describe en 3 o 4 líneas el problema, los datos, el modelo y el resultado que identificaste en esa primera lectura.
- **Modelo reconstruido.** `PENDIENTE` (solo si lo documentaste en las prácticas).

## Parcial 2

- **Artículo actualizado.** Villa Vargas, J. M., y Hurtado Avilés, G. (2026). *A browser-based seismic data observatory for detecting and comparing earthquake sequences across North American catalogues* [Manuscrito R4]. GitHub. https://github.com/hacmoni2/Seismic_Data_Geosciences/blob/main/paper/manuscript/out/Seismic_CG_manuscript_R4.pdf · archivo de código y datos: https://doi.org/10.5281/zenodo.24361244. Comparación con la primera lectura y resumen: [`docs/articulo-y-mejoras.md`](docs/articulo-y-mejoras.md).
- **Álgebra relacional y SQL.** [Tres consultas](docs/consultas.md) con pregunta, expresión, árbol de operadores, SQL y resultados (selección, proyección, reunión y agrupación).
- **Normalización.** Las formas normales del almacén asignado están `PENDIENTE`; la normalización del proyecto propio está en [su ficha](../propio/docs/normalizacion.md).
- **Propuestas de mejora.** [Dos propuestas](docs/articulo-y-mejoras.md#mejora-1-margen-de-búsqueda-en-los-límites-de-la-región) (limitación, cambio y prueba): margen de búsqueda en los límites de la región y tabla `event_match` de coincidencias entre catálogos. Issues: `PENDIENTE_URL_ISSUES`.

## Parcial 3

- **Implementación.** `PENDIENTE`: para cada mejora, enlaza el issue, el pull request o commit y la evidencia. Mejoras por implementar: [1](docs/articulo-y-mejoras.md#mejora-1-margen-de-búsqueda-en-los-límites-de-la-región) y [2](docs/articulo-y-mejoras.md#mejora-2-tabla-de-coincidencias-entre-catálogos).
- **Verificación.** Registra el antes y el después con los mismos datos y criterios, y enlaza los scripts.
- **Modelos finales.** Si cambió el diseño (por ejemplo, la tabla `event_match`), enlaza las versiones editable y exportada.
- **Demo.** [Revisión entregada](https://github.com/hacmoni2/Seismic_Data_Geosciences/tree/main) · [demostración en YouTube](https://youtu.be/T1_tMn1kD50); el proyecto asignado inicia en `PENDIENTE_MM:SS`.
- **Actividades adicionales.** `PENDIENTE` (práctica de inyección SQL o cubo de datos, si se hizo).

### Evidencia del Parcial 3

| Mejora propuesta | Implementación | Verificación |
| --- | --- | --- |
| [Margen en los límites de la región](docs/articulo-y-mejoras.md#mejora-1-margen-de-búsqueda-en-los-límites-de-la-región) | `PENDIENTE_COMMIT_1` | `PENDIENTE` antes y después |
| [Tabla `event_match`](docs/articulo-y-mejoras.md#mejora-2-tabla-de-coincidencias-entre-catálogos) | `PENDIENTE_COMMIT_2` | `PENDIENTE` antes y después |

## Aportaciones y créditos

| Integrante | Aportación | Evidencia |
| --- | --- | --- |
| Diego Hacmoni | Fork, montaje local, lectura, consultas, propuestas y mejoras | [Commits](https://github.com/hacmoni2/Seismic_Data_Geosciences/commits/main) |


