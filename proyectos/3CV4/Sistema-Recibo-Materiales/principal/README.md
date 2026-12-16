# Proyecto Asignado: Almacén de Datos de Consumo de Agua (CDMX)

- **Portafolio del equipo:** [Volver al README](..)
- **Repositorio original:** https://github.com/gabrielhuav/Data_Warehouse_IJCOPI
- **Fork del alumno:** https://github.com/AngelSL1405/Data_Warehouse_IJCOPI
- **Versión estática publicada:** https://angelsl1405.github.io/Data_Warehouse_IJCOPI/
- **Commit de mejoras implementadas:** [`ec9579e`](https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/commit/ec9579e)
- **Video de demostración (YouTube):** https://youtu.be/Z9e3wlp_xv0

---

## Primer parcial — Repositorio y lectura de partida

- **Lectura original:** Velázquez Arrieta, E. U., Pulido Morales, O. F., García López, E., Hernández Martínez, C. A., & Hurtado Avilés, G. (en prensa). *Territorial information retrieval from heterogeneous open data through the construction of a data warehouse for water management in Mexico City*. Proceedings of ICOKG 2026, Springer.
- **Problema y datos:** Integra datos abiertos de consumo de agua de SACMEX (1er semestre 2019: 71,102 filas fuente → 70,886 cargadas tras descartar 216 con etiqueta `NA`) y clima diario de Open-Meteo (181 días) en un esquema en estrella en PostgreSQL 16 (`data_warehouse_cdmx`, puerto 5433).

---

## Segundo parcial — Manuscrito actualizado, álgebra relacional y normalización

### 1. Manuscrito actualizado (v3)
- **Referencia APA 7:** Hurtado Avilés, G., Velázquez Arrieta, E. U., Pulido Morales, O. F., García López, E., Hernández Martínez, C. A., & Zagal Flores, R. E. (2026). *Territorial information retrieval from heterogeneous open data: Extending a water data warehouse from Mexico City to its metropolitan area* [Manuscrito inédito, v3]. ESCOM-IPN. https://github.com/gabrielhuav/Data_Warehouse_IJCOPI/blob/main/paper/ijcopi/dw_agua_IJCOPI_v3_grafo.docx
- **Cambios respecto a la versión original:** Aclara que el dato es volumen facturado y no lectura de medidor (Sec. 3.4); agrega análisis per cápita contra Censo 2020 (47.3 L/hab/día = 38% del consumo publicado, Sec. 5.3); incluye análisis de sensibilidad del detector `A_g` (82% picos, 2% caídas, Sec. 5.5–5.6); y extiende el almacén a 63 municipios (2.79 M filas y grafo RDF de 91,230 tripletas, Sec. 5.7–5.8).

### 2. Consultas, RelaX y normalización de dimensiones
- **Tres consultas verificadas:** Q1 selección/proyección sobre `fact_clima` (`temp_maxima >= 28`, 47 filas); Q2 reunión de 3 tablas por alcaldía en bimestre 2 (16 filas, 41,519,580.96 m³); Q3 reunión agua frente a clima por bimestre (3 filas).
- **Formas normales de dimensiones:** `dim_indice_des` y `dim_ubicacion_adyacencia` en **3FN/FNBC**; `dim_tiempo` y `dim_ubicacion` se mantienen intencionalmente en **2FN** (desnormalización de Kimball) para evitar múltiples `JOIN` de copo de nieve sobre 70,886 hechos ([`mejoras/normalizacion_asignado.md`](https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/blob/ec9579e/mejoras/normalizacion_asignado.md)).
- **Incidencias de montaje resueltas:** (1) `failed to connect to the docker API` con Docker Desktop cerrado; (2) workflow de GitHub Pages en fork falló inicialmente (`Found 0 artifact(s)`) hasta habilitar Actions y relanzar el job.
- **Verificación en RelaX (Q2 — reunión de 3 tablas + agrupación por alcaldía en bimestre 2, 4 filas en muestra):**
  ![RelaX Q2 asignado](../capturas/p2_asig_relax_Q2.jpg)

---

## Tercer parcial — Mejoras implementadas y verificadas

### Mejora 1: Detector robusto con puntaje z modificado (`M_g`, mediana y MAD) y evaluación multi-generador
- **Limitación (Sec. 5.5, 5.6 y 7.2):** `A_g` usa media y desviación estándar y es estructuralmente ciego a caídas; `log-A_g` solo se probó con un generador log-normal.
- **Ubicación y commit:** [`mejoras/mejora1_detector_robusto.py`](https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/blob/ec9579e/mejoras/mejora1_detector_robusto.py) (commit [`ec9579e`](https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/commit/ec9579e)).
- **Ejecución:** `py -3 mejoras\mejora1_detector_robusto.py --csv mejoras\colonias_reales.csv --out-png mejoras\mejora1_resultados.png`
- **Evidencia antes vs. después (20 semillas, 1,553 colonias, 47 anomalías):**

| Escenario | Método | P=R=F1 | AP | Rec. Picos | Rec. Caídas |
|---|---|---:|---:|---:|---:|
| Log-normal (70% picos / 30% caídas) | `A_g` (original) | 0.273 | 0.230 | 0.389 | **0.000** |
| Log-normal (70% picos / 30% caídas) | `log-A_g` (manuscrito) | 0.352 | 0.317 | 0.289 | 0.500 |
| Log-normal (70% picos / 30% caídas) | **`M_g` (Mejora 1: Mediana+MAD)** | 0.327 | 0.303 | 0.264 | **0.475** |
| Log-normal (10% picos / 90% caídas) | `A_g` (original) | 0.048 | 0.082 | 0.450 | **0.000** |
| Log-normal (10% picos / 90% caídas) | **`M_g` (Mejora 1: Mediana+MAD)** | **0.417** | **0.403** | 0.240 | **0.438** |
| Colas pesadas `t(df=3)` (70/30) | `A_g` (original) | 0.149 | 0.091 | 0.212 | **0.000** |
| Colas pesadas `t(df=3)` (70/30) | `log-A_g` (manuscrito) | 0.129 | 0.125 | 0.097 | 0.204 |
| Colas pesadas `t(df=3)` (70/30) | **`M_g` (Mejora 1: Mediana+MAD)** | **0.130** | **0.129** | 0.102 | **0.196** |

- **Evidencia sobre datos reales exportados de PostgreSQL (`colonias_reales.csv`):**
  - `A_g` (original): Top 15 = **15 sobre mediana, 0 bajo mediana (déficit)**.
  - `M_g` (Mejora 1): Top 15 = **0 sobre mediana, 15 bajo mediana (déficit)**, confirmando el diagnóstico de la Sección 5.6 del manuscrito.
- **Capturas de Mejora 1 funcionando:**
  ![Gráfica Mejora 1](../capturas/p3_asig_mejora1_grafica.png)
  ![Terminal Mejora 1](../capturas/p3_asig_mejora1_terminal.png)

### Mejora 2: Vista materializada `mv_consumo_colonia_bimestre`
- **Limitación (Sec. 5.9, Tabla 7):** La agregación por colonia y bimestre recorre las 70,886 filas de `fact_consumo_agua` en cada consulta.
- **Ubicación y commit:** [`mejoras/mejora2_vista_materializada.sql`](https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/blob/ec9579e/mejoras/mejora2_vista_materializada.sql) (commit [`ec9579e`](https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/commit/ec9579e)).
- **Ejecución:** `Get-Content mejoras\mejora2_vista_materializada.sql | docker exec -i data_warehouse_cdmx psql -U postgres -d data_warehouse`
- **Evidencia antes vs. después (medida en PostgreSQL 16 local):**

| Métrica (`EXPLAIN (ANALYZE, BUFFERS)`) | Antes (consulta original) | Después (`mv_consumo_colonia_bimestre`) | Mejora |
|---|---:|---:|---:|
| `Execution Time` | **51.413 ms** | **1.665 ms** | **30.9× más rápida (-96.8%)** |
| `Planning Time` | 5.159 ms | 0.115 ms | -97.8% |
| Filas escaneadas | 70,886 | 4,651 | -93.4% |
| Buffers leídos / hit | 945 (3 hit, 942 read) | 64 (64 hit) | -93.2% |
| Verificación `EXCEPT` (`solo_en_original` / `solo_en_vista`) | — | **0 / 0** (4,651 filas idénticas) | Equivalencia exacta |

- **Captura de Mejora 2 funcionando:**
  ![EXPLAIN ANALYZE Mejora 2](../capturas/p3_asig_mejora2_explain.png)
