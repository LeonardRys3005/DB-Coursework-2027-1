# Proyecto Asignado — Almacén de Sismos (`Seismic_Data_Geosciences`)

**Repositorio del equipo (`Catscoms`):** <https://github.com/pablo140706/Catscoms>  
**Fork / Demo publicado del equipo:** <https://ayddoous10.github.io/Seismic_Data_Geosciences/> (mejoras de Parcial 3 en <https://github.com/pablo140706/Seismic_Data_Geosciences>)

---

## Primer parcial · Repositorio y lectura de partida

1. **Repositorio original y artículo original:**
   - **Repositorio original del almacén asignado:** <https://github.com/gabrielhuav/Seismic-Data-Visualization-System> (commit `8569667`, *Seismic Data Visualization System for Mexico*; fork en [`pablo140706/Seismic-Data-Visualization-System`](https://github.com/pablo140706/Seismic-Data-Visualization-System)).
   - **Artículo original:** Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). *Cuando México tiembla: la historia contada por los datos*. Revista *Azcatl* (Universidad Autónoma Metropolitana, Azcapotzalco). <https://azcatl.azc.uam.mx/index.php/azcatl/article/view/75> · DOI: <https://doi.org/10.24275/AZC2026E1004>
   - **Resumen (problema y datos):** El almacén original implementa en **PHP + JavaScript + Docker + PostgreSQL** una plataforma interactiva de visualización e historia sísmica de México (consultando registros sísmicos almacenados en esquemas SQL). En su evolución posterior al manuscrito R3 (`Seismic_Data_Geosciences`, DOI <https://doi.org/10.5281/zenodo.24361244>), el sistema resuelve la unificación entre agencias que reportan el «mismo» sismo y acelera la búsqueda de vecinos sobre **287,936 registros ($M \ge 3.5$)** de **4 catálogos** (`USGS NA`, `USGS MX`, `NRCan` y `SSN/UNAM`) cargados en memoria con **`sql.js`** (`records`, `catalogs`, `exact_membership`).
2. **Capturas del primer parcial:**
   - *Artículo original (título, autores y ORCID):*<br>[![01-articulo-original.jpg](./capturas/sismos/parcial-1/01-articulo-original.jpg)](./capturas/sismos/parcial-1/01-articulo-original.jpg)
   - *Repositorio `gabrielhuav/Seismic-Data-Visualization-System`, revisión `8569667`:*<br>[![02-repositorio-original.png](./capturas/sismos/parcial-1/02-repositorio-original.png)](./capturas/sismos/parcial-1/02-repositorio-original.png)
   - *Carpeta local descargada `Seismic-Data-Visualization-System`:*<br>[![03-proyecto-descargado.png](./capturas/sismos/parcial-1/03-proyecto-descargado.png)](./capturas/sismos/parcial-1/03-proyecto-descargado.png)
   - *Contenedor Docker `seismic-data-visualization-system` corriendo:*<br>[![04-docker-corriendo.png](./capturas/sismos/parcial-1/04-docker-corriendo.png)](./capturas/sismos/parcial-1/04-docker-corriendo.png)
   - *Vista de datos en `localhost/vista.html` mostrando mapa y métricas sísmicas de México desde PostgreSQL:*<br>[![05-vista-datos-esquema.jpg](./capturas/sismos/parcial-1/05-vista-datos-esquema.jpg)](./capturas/sismos/parcial-1/05-vista-datos-esquema.jpg)

---

## Segundo parcial · Artículo actualizado, álgebra y propuestas

1. **Artículo actualizado y versión asociada:**
   - **Manuscrito actualizado:** `Sismos · manuscrito R3` — DOI <https://doi.org/10.5281/zenodo.24361244> (`2026.11.18.1-review`, carpeta `system/dist/` en [`Ayddoous10/Seismic_Data_Geosciences`](https://github.com/Ayddoous10/Seismic_Data_Geosciences))
   - **Cambios respecto a la lectura original:** Evolucionó de un esquema con Docker + PostgreSQL centrado en datos de México a una aplicación **100 % en el navegador** (`sql.js` + GitHub Pages) que compara **4 catálogos de Norteamérica** (`287,936` registros), e incorpora búsqueda exacta con **KD-tree** (**88.46× más rápida**: de `524.04 s` a `5.92 s` de mediana en `170,880` registros del SSN), validada contra búsqueda exhaustiva, Gardner-Knopoff y 60 catálogos sintéticos ETAS. Para su montaje local se sirvió `system/dist/index.html` con **Live Server**, ya que los Web Workers y archivos `.json.gz` requieren HTTP (CORS).
2. **Álgebra relacional y normalización (Prácticas 6, 7 y 8):**
   - **Archivo de referencia del equipo:** `tres_consultas_algebra_arbol_sql_y_relax.md` (en el repo del equipo) y grupo de RelaX (`sismos-relax.txt`).
   - **Consulta 1 (Selección):** Sismos con magnitud $M \ge 7.0$ desde 2017 *(8 filas en muestra RelaX por semántica de conjunto de $\pi$ sobre 9 tuplas filtradas; 7 filas en SQL explorer)*.
     - **Álgebra (RelaX):** `pi time, mag, depth_km, place (sigma mag >= 7.0 and year >= 2017 (records))`
     - **SQL:** `SELECT time, mag, depth_km, place FROM records WHERE mag >= 7.0 AND year >= 2017;`
     - **Árbol de operadores:** nodo raíz `π time, mag, depth_km, place` → `σ mag >= 7.0 ∧ year >= 2017` → relación base `records` (operador principal: selección $\sigma$).
   - **Consulta 2 (Proyección):** Catálogos cargados *(4 filas)*.
     - **Álgebra (RelaX):** `pi catalogue_id, label, provider, snapshot, depth_unit (catalogs)`
     - **SQL:** `SELECT catalogue_id, label, provider, snapshot, depth_unit FROM catalogs;`
     - **Árbol de operadores:** nodo raíz `π catalogue_id, label, provider, snapshot, depth_unit` → relación base `catalogs` (operador principal: proyección $\pi$).
   - **Consulta 3 (Reunión):** Sismos con $M \ge 6.5$ en 2022 junto con su catálogo *(8 filas)*.
     - **Álgebra (RelaX):** `pi c.label, c.provider, r.time, r.mag, r.place (sigma r.mag >= 6.5 and r.year = 2022 ((rho r (records)) join r.catalogue_id = c.catalogue_id (rho c (catalogs))))`
     - **SQL:** `SELECT c.label, c.provider, r.time, r.mag, r.place FROM records AS r JOIN catalogs AS c ON r.catalogue_id = c.catalogue_id WHERE r.mag >= 6.5 AND r.year = 2022;`
     - **Árbol de operadores:** nodo raíz `π c.label, c.provider, r.time, r.mag, r.place` → `σ r.mag >= 6.5 ∧ r.year = 2022` → `⋈ r.catalogue_id = c.catalogue_id` → hojas `ρ r (records)` y `ρ c (catalogs)` (operador principal: reunión $\bowtie$).
   - **Normalización de dimensiones y desnormalización (esquema real en `sql.js`):**
     - **`catalogs` (`catalogue_id` PK) — 3FN / FNBC:** Sus 8 columnas (`catalogue_id`, `label`, `provider`, `snapshot`, `source_hash`, `manifest_hash`, `identifier_kind`, `depth_unit`) dependen únicamente de `catalogue_id`, sin dependencias parciales ni transitivas.
     - **`exact_membership` (`member_key` PK) — 2FN:** Almacena `group_key`, `representative_key`, `member_key`, `catalogue_id` y `source_event_id`. Conserva la dependencia transitiva `group_key → representative_key` de forma intencional para resolver el representante sin tabla intermedia.
     - **`records` (`row_no` PK; clave candidata `record_key`) — 2FN con desnormalización controlada para lectura analítica:** Además de sus 21 atributos sísmicos (`catalogue_id`, `event_id`, `time`, `latitude`, `longitude`, `mag`, `mag_type`, `depth_km`, `country_id`, `admin1_id`, `location_source`, `mag_source`, `place`, `original_fields`), repite intencionalmente: (1) `provider` e `identifier_kind` de `catalogs` (`catalogue_id → provider, identifier_kind`), (2) `year` derivado de `time` (`time → year`), y (3) `exact_group_key` y `source_record_count` derivados de `exact_membership`. **Justificación:** es un almacén analítico **de solo lectura** cargado desde instantáneas inmutables con `SHA-256`; no sufre anomalías de escritura/actualización y evitar *joins* o parseos de fecha sobre `287,936` filas mantiene interactivo el filtrado en el navegador.
3. **Propuestas de mejora (a partir del manuscrito R3):**
   - **Propuesta 1 — Paginación y memoria en el SQL explorer:** *Limitación:* el explorador corta los resultados en `5,000` filas y no reporta el pico de memoria del Worker. *Cambio planteado:* paginar con `LIMIT/OFFSET` y mostrar tiempo y memoria estimada. *Prueba de verificación:* en una consulta de más de `5,000` filas, el total paginado debe coincidir con `SELECT COUNT(*)` sin congelar la pestaña.
   - **Propuesta 2 — Alerta de discrepancia de magnitud:** *Limitación:* SSN no reporta el tipo de magnitud (`mag_type`) y `1,112` de `2,989` pares difieren en $|\Delta M| \ge 0.3$ sin aviso visual. *Cambio planteado:* marcar `mag_type` nulo y $|\Delta M| \ge 0.3$ en *Compare* y *SQL explorer* mediante un filtro rápido. *Prueba de verificación:* en México ($M \ge 3.5$), los pares marcados deben coincidir exactamente con los `1,112` del manuscrito.
4. **Capturas del segundo parcial:**
   - *Portada y resumen del manuscrito actualizado `R3/R4` + Registro Zenodo `2026.11.19-r3` (DOI `10.5281/zenodo.24361244`):*<br>[![01-manuscrito-r3.jpg](./capturas/sismos/parcial-2/01-manuscrito-r3.jpg)](./capturas/sismos/parcial-2/01-manuscrito-r3.jpg)<br>[![01b-zenodo-r3.jpg](./capturas/sismos/parcial-2/01b-zenodo-r3.jpg)](./capturas/sismos/parcial-2/01b-zenodo-r3.jpg)
   - *Clon local de `Seismic_Data_Geosciences` — Mora Acosta Pablo:*<br>[![02-clon-pablo.png](./capturas/sismos/parcial-2/02-clon-pablo.png)](./capturas/sismos/parcial-2/02-clon-pablo.png)
   - *Fork `Ayddoous10/Seismic_Data_Geosciences`, commit `61bdf73` — Estrada Sánchez Emiliano:*<br>[![03-fork-emiliano.jpg](./capturas/sismos/parcial-2/03-fork-emiliano.jpg)](./capturas/sismos/parcial-2/03-fork-emiliano.jpg)
   - *Fork `daenesgo/Seismic_Data_Geosciences`, commit `61bdf73` — Espinosa Gómez David Enrique:*<br>[![04-fork-david.jpg](./capturas/sismos/parcial-2/04-fork-david.jpg)](./capturas/sismos/parcial-2/04-fork-david.jpg)
   - *Árbol RelaX de Consulta 1 — 8 filas:*<br>[![05-consulta-1-algebra.jpg](./capturas/sismos/parcial-2/05-consulta-1-algebra.jpg)](./capturas/sismos/parcial-2/05-consulta-1-algebra.jpg)
   - *Árbol RelaX de Consulta 2 — 4 catálogos:*<br>[![06-consulta-2-algebra.jpg](./capturas/sismos/parcial-2/06-consulta-2-algebra.jpg)](./capturas/sismos/parcial-2/06-consulta-2-algebra.jpg)
   - *Árbol RelaX de Consulta 3 — 8 filas en reunión:*<br>[![07-consulta-3-algebra.jpg](./capturas/sismos/parcial-2/07-consulta-3-algebra.jpg)](./capturas/sismos/parcial-2/07-consulta-3-algebra.jpg)
   - *Esquema real de `catalogs`, `records`, `exact_membership` y análisis de normalización/desnormalización:*<br>[![08-modelo-normalizacion.png](./capturas/sismos/parcial-2/08-modelo-normalizacion.png)](./capturas/sismos/parcial-2/08-modelo-normalizacion.png)

---

## Tercer parcial · Mejoras implementadas y verificadas

Para cada mejora propuesta en el 2.º parcial e implementada sobre el almacén actualizado:

1. **Mejora 1 — Paginación y memoria en el SQL explorer:**
   - **Dónde está el cambio y cómo se ejecuta:** Implementado en `system/dist/sql-explorer.js` (`execute` con `LIMIT`/`OFFSET`, `SELECT COUNT(*)` y `PRAGMA page_count`/`page_size`), `system/dist/sql-worker.js`, `system/dist/sql-panel.js` (`WORKER_PAGE_SIZE = 500`, recarga automática por bloques de 500 filas en páginas de 50 y telemetría de memoria del Worker) y `system/dist/sql-panel.css`; pruebas en `tests/test_sql_explorer.cjs` y `tests/test_sql_panel.cjs` (`node tests/test_sql_explorer.cjs && node tests/test_sql_panel.cjs`; para probar en navegador, servir `system/dist` por HTTP y ejecutar `SELECT row_no, catalogue_id, mag, mag_type, place FROM records ORDER BY row_no;` en el **Editor SQL avanzado**).
   - **Commit o etiqueta:** [`91429f2`](https://github.com/pablo140706/Seismic_Data_Geosciences/commit/91429f2) (`Add SQL explorer LIMIT/OFFSET pagination and magnitude discrepancy alerts`)
   - **Evidencia antes vs. después:** **Antes:** cualquier consulta mayor a `5,000` filas se truncaba de forma fija en `5,000` filas sin conocer el total ni el consumo de memoria de SQLite en el Worker. **Después:** sobre los `287,936` registros cargados, el explorador calcula `totalRows = 287,936` con `COUNT(*)`, pagina por bloques desde SQLite (`Paginado desde SQLite (LIMIT 500 / OFFSET 0): 287,936 filas totales disponibles sin cortar en 5,000`), permite navegar todas las páginas (`Página 2 de 5759 · Filas 51–100 de 287,936` en `129 ms`) y reporta la memoria del Worker (`128.7 MB SQLite · 35.8 KB` del bloque).
   - **Captura:**<br>[![01-mejora-1.png](./capturas/sismos/parcial-3/01-mejora-1.png)](./capturas/sismos/parcial-3/01-mejora-1.png)
2. **Mejora 2 — Alerta de discrepancia de magnitud (`mag_type` / $|\Delta M| \ge 0.3$):**
   - **Dónde está el cambio y cómo se ejecuta:** Implementado en `system/dist/sequences/diagnostics-math.js` (`magnitudeDiscrepancies`), `system/dist/sequences/native-diagnostics.js` (líneas de referencia `±0.3`, barra `.nd-alert-bar` con filtro rápido `Filtrar |ΔM| ≥ 0.3` y columnas `SSN tipo` / `ComCat tipo` / `ΔM` en el inspector), `system/dist/sequences/native-diagnostics.css` y `system/dist/sql-panel.js` (ejemplo SQL `Alertar mag_type nulo (SSN)` y etiqueta `NULL · tipo no suministrado (SSN)` en celdas `mag_type`); prueba en `tests/test_sequence_diagnostics.cjs` (`node tests/test_sequence_diagnostics.cjs` + vista **`Secuencias entre catálogos` → `Magnitudes y T–R · Figura 3`** / *Diagnósticos del catálogo*).
   - **Commit o etiqueta:** [`91429f2`](https://github.com/pablo140706/Seismic_Data_Geosciences/commit/91429f2) (`Add SQL explorer LIMIT/OFFSET pagination and magnitude discrepancy alerts`)
   - **Evidencia antes vs. después:** **Antes:** las cajas de diferencias por tipo no distinguían cuántas parejas superaban $|\Delta M| \ge 0.3$ ni señalaban en tabla la ausencia de `mag_type` del SSN. **Después:** la vista calcula y alerta **`1,112` de `2,989` parejas con $|\Delta M| \ge 0.3$** y **`2,989` registros SSN sin `mag_type` (`NULL`)**, ofrece el botón **`Filtrar |ΔM| ≥ 0.3 (1112)`** (tabla paginada de `1,112` parejas coincidiendo con el manuscrito) y en el *SQL explorer* resalta explícitamente `NULL · tipo no suministrado (SSN)`.
   - **Captura:**<br>[![02-mejora-2.png](./capturas/sismos/parcial-3/02-mejora-2.png)](./capturas/sismos/parcial-3/02-mejora-2.png)
