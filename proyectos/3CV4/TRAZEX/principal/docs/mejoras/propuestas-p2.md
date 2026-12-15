# Agua CDMX — Propuestas de mejora del segundo parcial

Fuente: [análisis original del manuscrito y propuestas](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/agua/manuscrito.md). Revisión del almacén: [8971c9b](https://github.com/adamighti2/Data_Warehouse_IJCOPI/tree/8971c9b5daad3e6edc8174ba326b36bbc73e3a08). Las propuestas no acreditan implementación ni resultados del tercer parcial.

## 1. Recuperación reproducible de fuentes desde el corpus

**Limitación.** Durante el montaje histórico, B5 de DENUE cambió de 45,439,249 bytes esperados a 48,157,585 bytes descargados. El verificador rechazó la versión por sus hashes distintos. La disponibilidad y estabilidad de los portales externos son un riesgo de reproducción.

**Cambio.** Integrar al flujo habitual un modo histórico que recupere automáticamente los archivos originales del [corpus preservado](https://github.com/adamighti2/Data_Warehouse_IJCOPI/blob/8971c9b5daad3e6edc8174ba326b36bbc73e3a08/corpus/README.md), valide sus hashes y trabaje en un directorio separado. No aceptar datos distintos ni modificar hashes. Distinguir reconstrucción histórica y actualización explícita; diagnosticar archivos faltantes y espacio disponible.

**Prueba propuesta.** Comparar el comportamiento anterior y el modificado con una fuente inaccesible y una fuente de hash distinto. Verificar recuperación de bytes esperados o detención explicada. Para acreditar reconstrucción integral, comprobar las 15 exportaciones SQL, cardinalidades y trazabilidad con el manifiesto histórico. No confundir una prueba acotada del recuperador con una reconstrucción completa.

## 2. Validación territorial de alertas de déficit con evidencia independiente

**Limitación.** La facturación no equivale a medición física. Las perturbaciones sintéticas no prueban detección de incidentes reales y los reportes ciudadanos pueden tener sesgos de cobertura.

**Cambio.** Solicitar datos anonimizados por territorio y periodo sobre medición, método de facturación e interrupciones confirmadas, con denominadores. Incorporar procedencia y calidad de las etiquetas mediante una tabla de hechos de incidentes verificados, manteniendo la distinción de exceso, déficit y cero observado frente a ausencia de datos.

**Prueba propuesta.** Validar en territorios y periodos no usados para ajustar el método, a igual presupuesto de alertas. Comparar precisión, recall y AP, cobertura e incertidumbre. La validación ante incidentes reales exige etiquetas independientes suficientes; aún no se han obtenido. Una prueba sintética puede verificar el funcionamiento técnico del procedimiento, pero no demuestra eficacia territorial real.

No se afirma haber creado issues, implementado cambios ni validado detección de fugas. Se utilizó ChatGPT (OpenAI) durante el desarrollo y documentación.
