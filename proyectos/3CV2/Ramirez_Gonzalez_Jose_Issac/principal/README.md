# Proyecto Asignado — Almacén de Datos Sísmicos (`Seismic_Data_Geosciences`)

* **Repositorio base:** `gabrielhuav/Seismic_Data_Geosciences`
* **Repositorio con mejoras (Fork del alumno):** `https://github.com/zacksito6/Seismic_Data_Geosciences`

---

## Primer Parcial: Repositorio y Lectura de Partida

### 1. Resumen del Artículo Original y Problema Abordado
* **Título:** [COMPLETAR: Título exacto del artículo original leído en el 1er parcial]
* **Autores y Fuente/DOI:** [COMPLETAR: Autores y enlace/DOI]
* **Problema y Datos:** El sistema aborda la preservación, verificación criptográfica (SHA-256) y consulta reproducible de catálogos sísmicos históricos en un entorno web ligero ejecutado directamente en el navegador mediante WebAssembly (`sql.js`). Integra catálogos de Norteamérica y México (`USGS-NA`, `USGS-MX`, `NRCan-CA` y `SSN-MX`) para permitir análisis comparativos sin depender de servidores externos.

### 2. Evidencias Visuales (Primer Parcial)
* ![Artículo original](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Identificación del artículo original revisado (título, autores y fuente).
* ![Repositorio original](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Vista del repositorio original en GitHub y la revisión/commit base consultada.
* ![Repositorio descargado](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Estructura del proyecto clonado y ejecutado localmente.
* ![Correspondencia de datos](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Vista del esquema y estructura de los catálogos que confirma la correspondencia entre el artículo y el repositorio.

---

## Segundo Parcial: Artículo Actualizado (R3), Álgebra Relacional y Normalización

### 1. Cambios en el Manuscrito Actualizado (R3)
* **Versión revisada:** Sismos Manuscrito R3 y código asociado en `gabrielhuav/Seismic_Data_Geosciences`.
* **Principales cambios respecto a la lectura original:** [COMPLETAR: Cambios observados en R3 respecto a contratos de datos, filtros SQL y trazabilidad].

### 2. Álgebra Relacional y SQL (Prácticas 6, 7 y 8)

#### Consulta 1: Selección y Proyección (Sismos de magnitud mayor o igual a 7.0)
* **Pregunta:** ¿Qué sismos con magnitud >= 7.0 se han registrado, en qué fecha ocurrieron y cuál fue su referencia de localización?
* **Álgebra Relacional:** `π time, mag, depth, place ( σ mag >= 7.0 (sismos) )`
* **Operador principal:** Selección (`σ`) seguida de Proyección (`π`).
* **SQL Equivalente:** `SELECT time, mag, depth, place FROM sismos WHERE mag >= 7.0 ORDER BY mag DESC;`

#### Consulta 2: Selección compuesta (Sismos superficiales en Oaxaca con magnitud >= 5.0)
* **Pregunta:** ¿Cuáles son los sismos superficiales (`depth < 70 km`) ocurridos en Oaxaca (`OAX`) con magnitud >= 5.0?
* **Álgebra Relacional:** `π id, time, mag, depth, place ( σ mag >= 5.0 ∧ depth < 70 ∧ place LIKE '%OAX' (sismos) )`
* **Operador principal:** Selección (`σ`) con predicado conjuntivo.
* **SQL Equivalente:** `SELECT id, time, mag, depth, place FROM sismos WHERE mag >= 5.0 AND depth < 70 AND place LIKE '%OAX';`

#### Consulta 3: Reunión (Join) entre Tabla de Hechos y Dimensiones (Sismos por Estado)
* **Pregunta:** ¿Cuántos sismos y qué magnitud máxima se registran por entidad federativa en el almacén dimensional?
* **Álgebra Relacional:** `γ estado; COUNT(id_sismo)->total, MAX(magnitud)->mag_max ( fact_sismos ⋈ fact_sismos.id_ubicacion = dim_ubicacion.id_ubicacion dim_ubicacion )`
* **Operador principal:** Reunión (`⋈`) y Agrupación (`γ`).
* **SQL Equivalente:** `SELECT u.estado, COUNT(f.id_sismo) AS total, MAX(f.magnitud) AS mag_max FROM fact_sismos f JOIN dim_ubicacion u ON f.id_ubicacion = u.id_ubicacion GROUP BY u.estado ORDER BY total DESC;`

### 3. Análisis de Normalización del Diseño Dimensional
* **Formas Normales de las Dimensiones:** `dim_catalogo` y `dim_estatus` cumplen **3FN / FNBC** al depender sus atributos únicamente de su clave primaria sin dependencias transitivas. `dim_tiempo` (`fecha_utc -> anio, mes, trimestre, dia_semana`) y `dim_ubicacion` (`referencia_completa -> distancia_km, direccion, localidad, estado`) se mantienen intencionalmente en **2FN**.
* **Justificación de la Desnormalización:** En un esquema en estrella OLAP se evita normalizar en copo de nieve para reducir operaciones `JOIN` sobre los 312,352 hechos y acelerar las agregaciones analíticas.

### 4. Propuestas de Mejora Planteadas
1. **Actualización del catálogo histórico del SSN:** Integrar y empaquetar el catálogo oficial del SSN-UNAM (2000–2026) con **312,352 registros** en `events.json` (limitación original: corte anterior con 242,288 eventos). Prueba: conteo y rango temporal en SQL.
2. **Data Warehouse en Esquema en Estrella y Visor OLAP:** Implementar pipeline ETL (`scripts/build_dw.py`) que genera `research-data/sismos_dw.sqlite` (`fact_sismos` + 4 dimensiones) y visor web (`scripts/view_dw.py`). Prueba: consultas de agregación multidimensional con respuesta < 1 s.

### 5. Evidencias Visuales (Segundo Parcial)
* ![Manuscrito R3](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Manuscrito actualizado R3.
* ![Clon Integrante](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Repositorio clonado por Ramírez González José Issac.
* ![Consulta 1](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Consulta 1 de álgebra relacional y resultados.
* ![Consulta 2](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Consulta 2 de álgebra relacional y resultados.
* ![Consulta 3](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Consulta 3 (reunión) y resultados.
* ![Normalización](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Esquema dimensional y análisis de normalización.

---

## Tercer Parcial: Mejoras Implementadas y Cubo de Datos

### 1. Detalle de Implementación y Commits
* **Repositorio:** `https://github.com/zacksito6/Seismic_Data_Geosciences` (Rama `main`, commits `ca822a8` y `18t2190`).
* **Archivos agregados/modificados:** `system/dist/data/catalogs/ssn-mx/events.json` (**312,352** sismos SSN 2000–2026), `scripts/build_dw.py` (ETL estrella), `research-data/sismos_dw.sqlite` (65.12 MB), `scripts/view_dw.py` (visor OLAP puerto `8899`) y [`sql/consultas_olap.sql`](./sql/consultas_olap.sql).

### 2. Instrucciones de Ejecución
1. Clonar: `git clone https://github.com/zacksito6/Seismic_Data_Geosciences.git`
2. Reconstruir DW (ETL): `python scripts/build_dw.py`
3. Abrir Visor OLAP: `python scripts/view_dw.py` (`http://127.0.0.1:8899/`)
4. Abrir Observatorio Web: `python -m http.server 8787 --bind 127.0.0.1 --directory system/dist` (`http://127.0.0.1:8787/`)

### 3. Evidencia Comparable (Antes vs. Después) y Cubo de Datos
* **Antes:** 242,288 eventos en JSON plano sin modelado dimensional.
* **Después:** **312,352 eventos** (2000–2026) y Data Warehouse en esquema en estrella (`sismos_dw.sqlite`) con operaciones *Slice & Dice*, *Drill-Down* (estado/localidad) y *Roll-Up* (año/década).
* ![Ejecución ETL](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Ejecución de `build_dw.py` creando `sismos_dw.sqlite`.
* ![Visor OLAP](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Visor OLAP del Data Warehouse con KPIs y consulta por estado.
* ![Verificación](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge) — *Pie:* Observatorio web con el catálogo actualizado.
