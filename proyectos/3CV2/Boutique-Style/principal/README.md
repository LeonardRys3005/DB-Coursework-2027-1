# Assigned project · Boutique-Style

<!-- Replace the placeholder links and paths with your team's work. -->

## Run and verify

- **Tested environment.** Specify the DBMS and version, app stack, ports and prerequisites.
- **Setup.** Paste the exact commands to start the assigned system, apply any new migrations, load test data, and verify the improvements. Link a sample configuration file with placeholders.
- **Submitted revision.** Link the [fork at the submitted commit or tag](ASSIGNED_SOURCE_TREE_URL) and identify the upstream revision.
- **Demo.** Link the [submitted revision](ASSIGNED_SOURCE_TREE_URL), the [complete project demo on YouTube](https://youtu.be/dvEIrd6KniU), and any [applicable analytical queries](ANALYTICAL_QUERIES_URL) that compare results with the article or dashboard. Include applicable work through Practice 11 or 12, depending on the group. Aim for up to 15 minutes for the demo. If one video covers both projects, link to the timestamp where the assigned project's demo starts.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Link the [original repository](https://github.com/gabrielhuav/Seismic-Data-Visualization-System) and the [commit or tag you downloaded](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/tree/main). Link your [fork](https://github.com/ValeAlonso-star/practica1-bd) if you used one.
- **Original reading.** Link the [original article](https://doi.org/10.24275/AZC2026E1004). Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). *Cuando México tiembla: la historia contada por los datos*. AZCATL Revista de Divulgación en Ciencias, Ingeniería e Innovación, 4(6), 28-33. https://doi.org/10.24275/AZC2026E1004 — Aborda la dificultad para consultar e interpretar registros sísmicos mediante una interfaz visual que apoya la prevención y la investigación, utilizando datos CSV del Servicio Sismológico Nacional (SSN) y del INEGI (población y economía) procesados con Python para depurar valores vacíos, coordenadas inconsistentes y formatos incompatibles y cargados en PostgreSQL para relacionar epicentros con poblaciones cercanas.
- **Reconstructed model.** Link the [EER domain model and its correspondence with the published schema](P1_EER_MAPPING_URL) if you documented them in the practices.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors, and DOI if available, or the publication source |
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Project location and the commit or tag downloaded |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Project files on the computer |
| [Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Where the repository or article shows or describes the data and database |

## Partial 2

- **Updated article.** Link the [updated manuscript](P2_ARTICLE_URL) and cite the version you used in APA 7. Link the corresponding code and data revision. Compare the problem, data, method, and result with the reading from Partial 1.
- **Local clones.** Each team member clones the repository on their own computer and provides a screenshot identified with their GitHub username.
- **Relational algebra and SQL.** Link the [three queries from the backend or documentation](P2_ALGEBRA_SQL_URL). Provide the question, algebraic expression, operator tree, runnable SQL, and results from the database you set up.
- **Relational model or normalization.** Link the [relational model or normalization analysis](P2_MODEL_OR_NORMALIZATION_URL). If you document the warehouse's normalization, identify the normal form of each dimension, the transitive dependencies it retains, and how those dependencies support analysis.
- **Proposed improvements.** Link the [issues for the proposed improvements](P2_PROPOSALS_URL). For each, describe the limitation, proposed change, and how you would verify it.
* **Propuestas ALONSO PEÑA VALERIA ELIDE (`#2`):**
 * **Propuesta 1 — Filtro Geográfico Interactivo y Radio de Afectación (`#2`):**
    * **Limitación:** No es posible consultar sismos ocurridos dentro de un radio en kilómetros desde una coordenada o dentro de un polígono municipal; las consultas actuales se limitan a rangos planos de texto o fechas sin aprovechar la extensión PostGIS activa.
    * **Cambio planteado:** Incorporar el atributo espacial `geom GEOMETRY(Point, 4326)` en `dim_sismos` y agregar un control circular/de coordenadas en el mapa web respaldado por funciones espaciales de PostGIS como `ST_DWithin` y `ST_DistanceSphere`.
    * **Prueba de comprobación:** Seleccionar un punto o coordenada en el mapa con un radio definido (por ejemplo, 50 km) y verificar que la consulta espacial devuelva únicamente los sismos dentro de esa distancia y coincida con el cálculo en PostGIS.

  * **Propuesta 2 — Módulo de Gestión y Monitoreo de Estado de Estaciones Sismológicas (`#3`):**
    * **Limitación:** Falta visibilidad sobre si las estaciones de monitoreo del SSN están activas, en mantenimiento o con fallas de transmisión, lo cual afecta la confianza en los datos recopilados.
    * **Cambio planteado:** Crear la entidad `estaciones` (`id_estacion`, `nombre`, `codigo`, `latitud`, `longitud`, `estado_operativo`, `ultima_conexion`), relacionarla de `1` a `N` con `dim_sismos` mediante la llave foránea `id_estacion` y habilitar una vista/CRUD de estaciones con indicadores de estado e historial de eventos.
    * **Prueba de comprobación:** Registrar o actualizar el `estado_operativo` y `ultima_conexion` de una estación, asociar eventos sísmicos mediante `id_estacion` y comprobar en la vista de estaciones y mediante consulta relacional que se reflejen su estado y sus eventos vinculados.

  * **Propuesta 3 — Generador de Reportes de Sismicidad Exportables (PDF / CSV) (`#4`):**
    * **Limitación:** Los datos filtrados en pantalla no se pueden descargar directamente para análisis estadístico externo (Python, R, Excel) ni para reportes institucionales.
    * **Cambio planteado:** Agregar un filtro por rango de fechas y magnitudes con botón de exportación que genere archivos CSV (datos crudos) o PDF (resumen gráfico con histogramas de magnitud y mapas de distribución), junto con una bitácora `reportes_generados` (`id_reporte`, `id_usuario`, `fecha_generacion`, `parametros_filtro`, `formato`).
    * **Prueba de comprobación:** Aplicar un filtro de fechas y magnitudes, ejecutar la exportación en CSV y en PDF, verificar que el archivo descargado contenga los registros/resumen correspondientes al filtro y confirmar que se inserte el registro de descarga en `reportes_generados`.
 * **Propuestas PEREZ MATEOS EVELYN YAMILET** 
    * **Propuesta 1- Sistema de Alertas de Daños y Reportes Ciudadanos en Tiempo Real:**
    * **Problema que atiende:** Tras un sismo, el almacén de datos actual descarta los reportes intermedios y las observaciones comunitarias, perdiendo trazabilidad sobre los daños.
    * **Cambios en el modelo de datos:** Nueva Entidad: Reporte_Ciudadano (id_reporte_ciudadano [PK], fecha_hora, nivel_severidad, descripcion, fotografia_url).
Relaciones: Sismo (1) tiene (N) Reporte_Ciudadano. Ubicación_Geográfica (1) se asocia a (N) Reporte_Ciudadano.
**Modificación en entidad existente:** Se agregan los atributos nivel_revision y estado_validacion a la entidad débil Reporte_Sísmico para validar los reportes de campo frente a los boletines oficiales.
    * **Propuesta 2- Módulo de Auditoría Instrumental y Calidad de Monitoreo por Estación**
    * **Problema que atiende:** Falta de trazabilidad técnica sobre qué estaciones registraron un sismo y con qué calidad/salud instrumental lo hicieron, al estar esta información abstraída.
    * **Cambios en el modelo de datos** Nueva Relación N:M (Entidad Intermedia): Registro_Lectura (id_estacion [FK], id_sismo [FK], tiempo_llegada_p, tiempo_llegada_s, amplitud_maxima, margen_error). Relación: Ubicación_Geográfica (1) a Estación_Sismológica (N).
    * **En qué se apoya:** En la ausencia de una tabla explícita para Estación_Sismológica en el esquema publicado, lo que condensa las mediciones de la red en un único valor.
    * **Propuesta 3- Clasificación y Análisis de Sismos Inducidos y Antrópicos**
    * **Problema que atiende:** La jerarquía actual solo contempla causas tectónicas y volcánicas, excluyendo sismos por actividad humana (minería, fracking o colapsos).
    * **Cambios en el modelo de datos:** Modificación de Restricción: La completitud en la jerarquía de Sismo pasa de Parcial (p) a Total (t).Nueva Subclase Disjunta: Sismo_Inducido (id_sismo [PK, FK], actividad_asociada, empresa_responsable, profundidad_inyeccion_m). Atributos Modificados: Se agregan atributos específicos para esta subclase en la estructura de disyunción (d).
    * **En qué se apoya:** En la justificación del modelo EER sobre la completitud parcial (p) dada la presencia de sismos inducidos sin tipificar.
  
### Propuestas de mejora — Martinez Gonzalez Irvin

#### Propuesta 1. Módulo de Alertas en Tiempo Real y Notificaciones por Correo/Webhooks

- **Limitación:** El sistema carece de un mecanismo de notificaciones automáticas ante eventos sísmicos de gran magnitud, obligando al usuario a consultar constantemente la aplicación.
- **Cambio planteado:** Implementar un módulo de alertas que permita configurar un umbral de magnitud y un canal de notificación mediante correo electrónico o webhook.
- **Cambios en el modelo de datos:** Crear la entidad `configuracion_alertas`, con los atributos `id_alerta`, `id_usuario`, `magnitud_minima`, `canal_notificacion` y `estado_activo`, estableciendo una relación de 1:N con la tabla de usuarios.
- **Prueba de comprobación:** Registrar un evento sísmico que supere el umbral configurado y verificar que se genere la notificación correspondiente.
- **Dificultad estimada:** Media.


#### Propuesta 2. Tablero de Análisis Estadístico de Recurrencia y Tendencias Sísmicas

- **Limitación:** El sistema carece de herramientas estadísticas avanzadas que permitan identificar patrones de actividad sísmica por meses o años.
- **Cambio planteado:** Implementar un tablero con gráficas dinámicas de líneas y barras para analizar la frecuencia, recurrencia y tendencias de los eventos sísmicos.
- **Cambios en el modelo de datos:** Crear una vista materializada en PostgreSQL denominada `vista_tendencias_anuales`, que almacene resultados agrupados por mes, año y rangos de magnitud, sin modificar las entidades principales.
- **Prueba de comprobación:** Ejecutar consultas estadísticas sobre la vista materializada, comparar sus resultados con los registros originales y verificar el rendimiento de las consultas.
- **Dificultad estimada:** Media.


#### Propuesta 3. Módulo de Clasificación de Intensidad Mercalli y Estimación de Riesgo Estructural

- **Limitación:** La magnitud de un sismo no proporciona por sí sola información suficiente sobre su intensidad percibida ni sobre sus posibles efectos en las construcciones.
- **Cambio planteado:** Incorporar un clasificador de intensidad estimada basado en la escala de Mercalli Modificada, utilizando indicadores visuales de color verde, amarillo y rojo para representar posibles niveles de afectación.
- **Cambios en el modelo de datos:** Agregar el atributo `intensidad_mercalli_estimada` de tipo VARCHAR y, en caso de no existir, `profundidad_km` de tipo INT dentro de la tabla `dim_sismos`.
- **Prueba de comprobación:** Procesar eventos sísmicos con diferentes magnitudes y profundidades mediante un modelo de estimación adecuado y verificar que la clasificación corresponda con los criterios establecidos.
- **Dificultad estimada originalmente:** baja


### Evidence for Partial 2

| Evidencia | Captura | Qué comprueba (pie de foto) |
| --- | --- | --- |
| Clonación del repositorio | ![Clonación del repositorio](docs/img/parcial-2/clon-ValeAlonso-star.png) | Comprueba la clonación local del repositorio `Seismic-Data-Visualization-System` en VS Code realizada por `ValeAlonso-star`. |
| Consulta 1 (Álgebra relacional) | ![Consulta 1](docs/img/parcial-2/consulta-01.png) | Comprueba la ejecución y resultado en `datawarehouse` de la consulta sobre zonas con más de 50,000 habitantes (`dim_zonas`). |
| Consulta 2 (Álgebra relacional) | ![Consulta 2](docs/img/parcial-2/consulta-02.png) | Comprueba la ejecución y resultado en `datawarehouse` de la producción bruta total por entidad (`dim_economia`). |
| Consulta 3 (Álgebra relacional) | ![Consulta 3](docs/img/parcial-2/consulta-03.png) | Comprueba la ejecución y resultado en `datawarehouse` de la población afectada acumulada por entidad (`fact_impacto_sismos_imputed` y `dim_zonas`). |
| Modelo / Normalización | ![Modelo del proyecto asignado](docs/img/parcial-2/modelo-o-normalizacion.png) | Comprueba el esquema entidad-relación extendido del proyecto asignado de Sismos. |

## Partial 3

- **Implementation.** Se implementó el índice B-Tree `idx_fact_sismos_pob_desc` sobre la columna `poblacion_afectada DESC` en la tabla `fact_impacto_sismos_imputed` dentro del almacén sísmico (`Seismic-Data-Visualization-System`), actualizando estadísticas con `ANALYZE fact_impacto_sismos_imputed;`.
- **Verification.** Se ejecutó la misma consulta (`SELECT id_sismo, id_zonas, id_tiempo, poblacion_afectada, impacto_economico FROM fact_impacto_sismos_imputed WHERE poblacion_afectada > 5000000 ORDER BY poblacion_afectada DESC;`) con `EXPLAIN ANALYZE` antes y después de crear el índice (`12,654` filas devueltas). El plan pasó de `Seq Scan` (`cost=5314.28..5344.85`, `Execution Time: 7.091 ms`) a `Bitmap Heap Scan` / `Bitmap Index Scan` sobre `idx_fact_sismos_pob_desc` (`cost=3197.20..3229.03`, `Execution Time: 4.886 ms`).
- **Final models.** Si el diseño cambió, link both the [editable](FINAL_EDITABLE_MODELS_URL) and [exported](FINAL_EXPORTED_MODELS_URL) versions of the final EER and relational models. Explain how they map to the [implemented schema](FINAL_SCHEMA_URL).
- **Demo.** Link the [submitted revision](ASSIGNED_SOURCE_TREE_URL), the [complete project demo on YouTube](ASSIGNED_YOUTUBE_URL), and any [applicable analytical queries](ANALYTICAL_QUERIES_URL) that compare results with the article or dashboard. Include applicable work through Practice 11 or 12, depending on the group. Aim for up to 15 minutes for the demo. If one video covers both projects, link to the timestamp where the assigned project's demo starts.
- **Completed extras.** Where applicable, link the [SQL injection lab report](ASSIGNED_SQL_INJECTION_LAB_URL) with lab evidence free of sensitive data, and the [data cube evidence](ASSIGNED_DATA_CUBE_URL).

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| Índice en `poblacion_afectada DESC` (`fact_impacto_sismos_imputed`) ([Issue](IMPROVEMENT_ISSUE_URL)) | [Commit o PR](IMPROVEMENT_CHANGE_URL) | ![Antes del índice](docs/img/parcial-3/mejora-01-antes.png) ![Después del índice](docs/img/parcial-3/mejora-01-despues.png) | `EXPLAIN ANALYZE`: pasa de `Seq Scan` (`7.091 ms`, costo `5314.28..5344.85`) a `Bitmap Heap Scan` / `Bitmap Index Scan` (`4.886 ms`, costo `3197.20..3229.03`) ([Prueba](IMPROVEMENT_TEST_URL)) |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| FULL_NAME | CONTRIBUTION_AND_PARTIAL | [Commits or pull requests](CONTRIBUTIONS_URL) |

Credit the original team, data sources, reused code, and their licenses. Disclose any use of generative AI tools in the README.
