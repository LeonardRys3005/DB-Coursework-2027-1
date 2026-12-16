# Comparativa: Antes vs. Después — Mejora 1: Validación con Incidentes Etiquetados y Distinción Explícita de Ceros Estructurales/de Cobertura

Este documento contrasta el estado inicial del sistema y del flujo analítico frente a la implementación de la **Mejora 1**, enfocada en fortalecer la validación de anomalías de consumo/facturación (`Ag` y `$\log\text{-Ag}$`), aislar los ceros o valores bajos asociados a cobertura, promedios o cuotas fijas, y contrastar los métodos sobre curvas de precisión-recuerdo (PR) y reportes/incidentes disponibles.

---

## 1. Resumen Ejecutivo: Antes vs. Después

| Aspecto | Estado Anterior (Antes) | Estado Mejorado (Después) |
| :--- | :--- | :--- |
| **Base de Evaluación de Anomalías** | Depende de perturbaciones sintéticas de una sola familia, sin incidentes reales etiquetados. | Incorpora un esquema de evaluación que compara métodos sobre curvas de precisión-recuerdo (PR) completas y perfiles variados de perturbación o reportes de escasez/incidencia (cuando existan). |
| **Tratamiento de Ceros y Valores Bajos** | Se separan listas de exceso, déficit y ceros en `atipicos.html`, pero sin distinguir explícitamente si obedecen a falta de cobertura, promedios o cuotas fijas. | Distingue explícitamente ceros estructurales/de cobertura, muestra cobertura/reportes asociados en `atipicos.html` y los aísla con etiqueta de cobertura. |
| **Estabilidad Numérica ($\log\text{-Ag}$)** | Riesgo de errores o ambigüedades al operar sobre unidades con consumo cero si no se aíslan o tratan explícitamente. | Pruebas de control verifican que el consumo cero no provoque errores en el cálculo logarítmico y que las unidades queden aisladas con su etiqueta correspondiente. |
| **Interpretación en la Interfaz** | Los listados atípicos pueden interpretarse de forma implícita como fugas o caídas anómalas directas. | `atipicos.html` aclara explícitamente que los valores atípicos de facturación no equivalen por sí solos a fugas confirmadas. |
| **Reproducibilidad y Verificación** | Verificación parcial o no estandarizada entre corridas de evaluación y ranking. | Ejecución sistemática de `evaluacion-ml/sensibilidad_anomalias.py` y `evaluacion-ml/ranking_real.py` con registro reproducible de métricas y curvas PR. |

---

## 2. Comparativa Detallada por Dimensión de Cambio

### A. Limitación Observada (Punto de Partida)
* **Antes:**
  * Aunque ya existía separación de listas de **exceso**, **déficit** y **ceros** en `atipicos.html` y análisis de sensibilidad de `Ag` y `$\log\text{-Ag}$`, la evaluación se apoyaba en perturbaciones sintéticas de una sola familia sin incidentes etiquetados de fugas reales.
  * Los valores en cero o bajos de facturación podían deberse a falta de cobertura, promedios o cuotas fijas, y no necesariamente a caídas anómalas de consumo.
* **Después:**
  * Se mantiene el trabajo previo sobre `Ag` y `$\log\text{-Ag}$` y las listas base, pero se corrige la dependencia exclusiva de una sola familia sintética y se explicita el origen potencial de ceros/valores bajos (cobertura, promedios, cuotas fijas) frente a anomalías reales.

### B. Cambios en el Flujo Analítico y la Vista Exploratoria (`atipicos.html`)
* **Antes:**
  * `atipicos.html` presentaba las listas de exceso, déficit y ceros sin vincular de forma explícita la cobertura o los reportes asociados cuando existían, ni una nota clara sobre el alcance de los valores atípicos de facturación.
  * La comparación de métodos carecía de un marco unificado con curvas PR completas y múltiples perfiles de perturbación o reportes de escasez/incidencia.
* **Después:**
  * **Enriquecimiento de `atipicos.html`:** Junto con las listas de exceso, déficit y ceros, se muestra de forma explícita la cobertura y los reportes asociados (cuando existan).
  * **Claridad interpretativa:** La interfaz aclara que los valores atípicos de facturación no equivalen por sí solos a fugas confirmadas.
  * **Esquema de evaluación ampliado:** Se comparan métodos sobre **curvas de precisión-recuerdo (PR) completas** y casos de prueba con distintos perfiles de perturbación o reportes de escasez/incidencia.

### C. Comprobación, Pruebas de Control y Reproducibilidad
* **Antes:**
  * No se contaba con un protocolo explícito de verificación que confirmara en conjunto la ausencia de fallos logarítmicos en ceros, el aislamiento etiquetado por cobertura y el registro reproducible de métricas y curvas PR entre corridas.
* **Después:**
  * Se ejecutan `evaluacion-ml/sensibilidad_anomalias.py` y `evaluacion-ml/ranking_real.py` junto con pruebas de control.
  * Se comprueba que las unidades con consumo cero:
    1. No provoquen errores en el cálculo logarítmico (`$\log\text{-Ag}$`).
    2. Queden aisladas con su etiqueta de cobertura.
  * Se verifica que las métricas y curvas PR queden registradas de forma reproducible entre corridas.

---

## 3. Lista de Verificación de la Mejora

1. **Vista `atipicos.html`:** Muestra exceso, déficit y ceros junto con cobertura/reportes asociados (cuando existan) y aclara que los atípicos de facturación no equivalen por sí solos a fugas confirmadas.
2. **Evaluación comparativa:** Contrasta métodos sobre curvas PR completas y distintos perfiles de perturbación o reportes de escasez/incidencia.
3. **Scripts de evaluación (`evaluacion-ml/sensibilidad_anomalias.py` y `evaluacion-ml/ranking_real.py`):** Corren sin errores en ceros logarítmicos, aíslan unidades con etiqueta de cobertura y registran resultados reproducibles entre ejecuciones.