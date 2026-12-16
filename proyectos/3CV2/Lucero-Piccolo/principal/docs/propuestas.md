### Mejora 1: Validación con incidentes etiquetados y distinción explícita de ceros estructurales/de cobertura
* **Limitación observada:**
  Aunque el manuscrito ya separa las listas de exceso, déficit y ceros en `atipicos.html` y analiza la sensibilidad de $A_g$ y $\log\text{-}A_g$, la evaluación de anomalías sigue descansando en perturbaciones sintéticas de una sola familia (sin datos etiquetados de fugas reales), y los ceros o valores bajos de facturación pueden responder a falta de cobertura, promedios o cuotas fijas más que a caídas anómalas de consumo.
* **Qué cambiaría:**
  Enriquecer la vista exploratoria (`atipicos.html`) y el flujo analítico para que, junto con las listas de exceso, déficit y ceros, se muestre de forma explícita la cobertura/reportes asociados (cuando existan) y se incorpore un esquema de evaluación que compare métodos sobre curvas de precisión-recuerdo (PR) completas y casos de prueba con distintos perfiles de perturbación o reportes de escasez/incidencia, aclarando en la interfaz que los valores atípicos de facturación no equivalen por sí solos a fugas confirmadas.
* **Cómo comprobaría si la mejora funciona:**
  Ejecutar los scripts de evaluación (`evaluacion-ml/sensibilidad_anomalias.py` y `evaluacion-ml/ranking_real.py`) y pruebas de control verificando que las unidades con consumo cero no provoquen errores en el cálculo logarítmico, queden aisladas con su etiqueta de cobertura y que las métricas/curvas PR queden registradas de forma reproducible entre corridas.

### Mejora 2: Visibilidad de vigencia temporal y metadatos de calidad por capa en la interfaz metropolitana
* **Limitación observada:**
  La extensión metropolitana integra 62 fuentes con distintos años y periodos de referencia (facturación del primer semestre de 2019, Censo 2020, proyecciones de población, reportes ciudadanos sin fugas antes de 2021 y municipios filtrados por plausibilidad de 10–400 L/hab/día), además de usar polígonos de CONAPO en lugar de polígonos de la utilidad para colonias. Si la interfaz no expone claramente el periodo de referencia y las reglas de exclusión de cada capa al consultar, un usuario puede mezclar periodos o interpretar ausencias de datos como valores nulos reales.
* **Qué cambiaría:**
  Incorporar en las consultas/exportaciones y en los paneles del mapa y tablas una ficha de metadatos por capa o indicador que muestre explícitamente:
  1. El periodo de referencia de cada fuente involucrada.
  2. El criterio de filtraje aplicado (por ejemplo, banda de 10–400 L/hab/día y población asignada $> 0$).
  3. El conteo o marca de unidades excluidas o sin dato, sentando base para contrastar polígonos de la utilidad frente a los de CONAPO.
* **Cómo comprobaría si la mejora funciona:**
  Correr las verificaciones SQL/JSON de consistencia (al estilo de `verificar_mapa.py`) comprobando que las 15 capas mantienen sus totales exactos frente a PostgreSQL y que cada exportación/vista expone los campos de periodo de referencia y estado de validez sin alterar las tablas de hechos.
