# Revisión de pares y cobertura de Sismos

[Volver a Sismos](../README.md#parcial-3) · [Propuestas del segundo parcial](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/manuscrito-r3.md) · [Datos de referencia](https://github.com/Danonnninoooo/Seismic_Data_Geosciences/tree/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/system/dist/sequences/data) · [Resultados de la ejecución](resultados/resultado.txt)

Este complemento de análisis trabaja con la selección mexicana de 2016 a 2025 y magnitud reportada de al menos 4.5. Se implementó en Python y SQLite, separado del sitio público. Se usan los pares candidatos originales y se recalculan los roles de cada catálogo con los parámetros del observatorio.

## Ejecución

Desde la carpeta que contiene [auditar.py](auditar.py), con Python 3.9 o posterior y SQLite 3.25 o posterior. Las pruebas aquí incluidas se ejecutaron con Python 3.12 y SQLite 3.53. Se utiliza la biblioteca estándar.

```bash
python auditar.py
python pruebas.py
```

Por defecto se leen tres JSON de la revisión `61bdf734d72bef9e43b2efb8d6c7c472b3b6576f` en GitHub y se verifica su SHA-256. Para usar el clon descrito en la [ficha de Sismos](../README.md#ejecución-y-clones), indicar la carpeta local que contiene `inputs_4_5.json`, `candidates_4_5.json` y `calibration.json`. Por ejemplo, si se tiene una carpeta llamada `datos` junto al programa, ejecutar `python auditar.py --datos datos` y `python pruebas.py datos`. Se probó la ejecución con archivos locales idénticos a los del repositorio.

El programa crea `salida/` con la base `sismos.sqlite`, dos informes HTML, resultados y CSV. Abrir los dos informes en el navegador. Los archivos de la carpeta `resultados/` son una referencia de esta ejecución inicial. El programa vuelve a calcular los resultados en cada corrida. Conservar aparte cualquier dictamen que se quiera reutilizar.

[Esquema y vistas](esquema.sql) · [Generador de informes](informe.py) · [Pruebas de integridad](pruebas.py) · [Salida de las 12 comprobaciones](resultados/pruebas.txt)

## Revisión de pares

**Pregunta.** Cuando dos reportes están cerca en tiempo y espacio, ¿qué evidencia existe para tratarlos como el mismo sismo?

- Antes había 889 parejas de identificadores candidatos. La vista `pares` une el registro del SSN y el del USGS. Incluye distancia, diferencia temporal, versión, fecha de revisión, evidencia y estado.
- `muestra` elige el primer par en orden de identificadores por combinación de celda del SSN, distancia y desfase absoluto. Las celdas son de 2° × 2°. Los límites de distancia son 10 y 25 km. Los de tiempo son 1 y 3 segundos. El valor del límite entra en el tramo superior.
- De los 184 pares seleccionados, 61 tienen menos de 10 km de distancia, 68 quedan entre 10 y menos de 25 km y 55 alcanzan al menos 25 km. La muestra es determinista y sirve para organizar la revisión. Ningún par tiene aún un dictamen independiente.

[Informe de la muestra](resultados/informe-01.html) · [Captura del informe en el visor local](../docs/img/parcial-3/mejora-01.png)

### Cómo registrar una revisión real

1. Copiar `salida/revisiones.csv` a `dictamenes.csv` fuera de la carpeta de salida. Conservar el encabezado `ssn,usgs,decision,evidencia,fecha`.
2. Contrastar los reportes con los boletines correspondientes y solicitar una revisión independiente. Usar únicamente `confirmada`, `rechazada` o `indeterminada` si hay un dictamen. Registrar la referencia y la fecha en formato AAAA-MM-DD. Dejar en blanco las tres columnas mientras no exista decisión.
3. Ejecutar `python auditar.py --revisiones dictamenes.csv --salida salida-revisada`. Si se trabaja sin red, añadir `--datos datos`. Cada corrida lee el conjunto completo de decisiones de ese CSV.
4. Consultar el renglón de confirmados en `escenarios.csv`. Las claves, el dominio, la evidencia y la fecha se validan en una transacción. Si una fila falla, se revierte todo el lote.

Las pruebas generan una decisión ficticia en memoria y al terminar descartan esa base. Para estimar precisión y recuperación se necesitaría un conjunto adjudicado que también incluyera correspondencias omitidas por el algoritmo. El piloto no dispone de ese conjunto.

## Cobertura

El perfil conserva la fuente, el año UTC, la celda y el tipo de magnitud de los 3,036 registros. Los 1,780 del SSN carecen de tipo de magnitud en este archivo. Los 1,256 del USGS tienen tipo. La comparación conserva los valores faltantes.

| Selección | Pares | Excluidos desde la base | Igual rol | Acuerdo | Jaccard de representantes |
| --- | ---: | ---: | ---: | ---: | ---: |
| Original | 889 | 0 | 772 | 86.84 % | 57/138 = 0.4130 |
| Mismo año UTC y celda | 783 | 106 | 684 | 87.36 % | 47/121 = 0.3884 |
| Además, mismo tipo conocido | 0 | 889 | 0 | N/D | N/D |

El **acuerdo** cuenta pares con el mismo rol entre los pares seleccionados. El rol puede ser aislado, principal o asociado. **Jaccard** divide los pares donde ambas fuentes señalan al principal entre los pares donde al menos una lo hace. El acuerdo sube ligeramente al cambiar la selección, mientras que Jaccard baja. Cambia la población comparada y no se demuestra mayor exactitud.

En el subconjunto del mismo año y celda, 2017 tiene 158 coincidencias en 164 pares y 2020 tiene 48 en 61. En la exportación anual, `mismo_estrato = 1` corresponde a ese filtro y `0` identifica los pares excluidos. Cuando no quedan pares, ambas tasas se reportan como N/D.

[Informe de escenarios](resultados/informe-02.html) · [Captura del informe en el visor local](../docs/img/parcial-3/mejora-02.png) · [Escenarios en CSV](resultados/escenarios.csv) · [Desglose anual](resultados/anual.csv)

### Comprobación cruzada

La referencia exhaustiva usa distancia esférica, exponente 1.6, peso 1 y el umbral de cada fuente en `calibration.json`. Se cotejaron los 3,036 roles con el método `reference` de [nearest-parent.js](https://github.com/Danonnninoooo/Seismic_Data_Geosciences/blob/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/system/dist/sequences/nearest-parent.js). Todos coinciden en este corte. Esta prueba compara clasificaciones y deja fuera el rendimiento del árbol KD del artículo.

Para repetir el cotejo opcional se requiere Node.js 18 o posterior y la carpeta `sequences` del clon. Desde esta carpeta, ejecutar `node comparar.js RUTA_SEQUENCES salida/roles.json` con la ruta real de `system/dist/sequences`. [Comparador](comparar.js) · [Resultado](resultados/cotejo.txt)

**Créditos.** Datos del SSN, Instituto de Geofísica de la UNAM, y de USGS ComCat y sus redes colaboradoras. [Manifiesto de procedencia](https://github.com/Danonnninoooo/Seismic_Data_Geosciences/blob/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/system/dist/sequences/data/manifest.json) · [Manuscrito R3](https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/1bfc0e69f7ffa26df5e843d69995e0e07901d7f3/paper/manuscript/out/Seismic_CG_manuscript_R3.pdf) · [Licencia del código de referencia](LICENCIA-OBSERVATORIO.txt). La carpeta publicada contiene resultados agregados. Las observaciones permanecen sujetas a las condiciones de sus proveedores.
