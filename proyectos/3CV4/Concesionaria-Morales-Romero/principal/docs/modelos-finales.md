# Modelos finales del almacén de datos

Modelo entidad-relación extendido (notación de Chen) y modelo relacional del almacén de consumo de agua con las dos mejoras implementadas. Ambos se publican en SVG, PDF y PNG:

| Modelo | SVG | PDF | PNG |
| --- | --- | --- | --- |
| EER final | [eer-final.svg](modelos/eer-final.svg) | [eer-final.pdf](modelos/eer-final.pdf) | [eer-final.png](modelos/eer-final.png) |
| Modelo relacional final | [modelo-relacional-final.svg](modelos/modelo-relacional-final.svg) | [modelo-relacional-final.pdf](modelos/modelo-relacional-final.pdf) | [modelo-relacional-final.png](modelos/modelo-relacional-final.png) |

El esquema implementado está en `warehouse/ddl/0_schema.sql` (tablas originales), `warehouse/etl/2_geo.sql` (coordenadas y adyacencia), `warehouse/etl/4_mejora_alertas_atipicas.sql` y `warehouse/etl/5_mejora_tipo_consumo.sql` (mejoras) del fork.

## Qué cambió respecto al EER de la práctica 2

- **Mejora 1, registro y revisión de zonas atípicas.** Se agregaron las entidades débiles `ALERTA ATÍPICA`, identificada por `COLONIA` y `BIMESTRE` mediante `GENERADA PARA` y `GENERADA EN`, y `REVISIÓN`, que depende de `ALERTA ATÍPICA` mediante `SE REVISA MEDIANTE` y tiene a `fecha_revisión` como clave parcial. Ninguna entidad existente se modificó.
- **Mejora 2, consumo por tipo de uso.** El EER ya contenía la entidad débil `CONSUMO POR USO`, con `tipo_uso` como clave parcial y cardinalidad (1,3) respecto de `LECTURA DE CONSUMO`. El almacén original no la implementaba; la mejora la lleva al esquema, así que el EER no cambia en esta parte.

## Correspondencia entre el EER y el esquema

| Elemento del EER | Representación en el esquema |
| --- | --- |
| `ALCALDÍA` | Columna `alcaldia` de `dim_ubicacion`; no tiene tabla propia. |
| `COLONIA` (débil, identificada por la alcaldía) | Fila de `dim_ubicacion`, con clave `(alcaldia, colonia)` sin repeticiones y clave sustituta `id_ubicacion`. El atributo compuesto `centroide` son las columnas `latitud` y `longitud`. |
| `CERCANA A`, con `distancia_km` | Tabla `dim_ubicacion_adyacencia (id_origen, id_vecino, distancia_km)`, sin restricciones de llave foránea declaradas. |
| `MANZANA` | No tiene tabla. Sus lecturas se guardan en `fact_consumo_agua` asociadas a la colonia, y la coordenada de la manzana no se almacena. |
| `BIMESTRE` y `DÍA` | Filas de `dim_tiempo`, de grano diario. `anio`, `mes`, `dia` y `bimestre` son columnas almacenadas; `bimestre` depende de `mes`. |
| `ÍNDICE DE DESARROLLO` | `dim_indice_des (id_indice_des, indice_des)`. El atributo `orden` no se almacena. |
| `LECTURA DE CONSUMO` | Fila de `fact_consumo_agua`, con llaves foráneas a `dim_tiempo`, `dim_ubicacion` y `dim_indice_des` y las medidas de consumo. |
| `CONSUMO POR USO` | `dim_tipo_consumo (id_tipo_consumo, categoria)` y `fact_consumo_tipo`, con clave `(id_fact, id_tipo_consumo)`. `tipo_uso` es `categoria`, `consumo` es `consumo_total` y `promedio_por_cuenta` es `consumo_prom`. `núm_cuentas`, derivado, no se almacena. |
| `OBSERVACIÓN CLIMÁTICA DIARIA` | Fila de `fact_clima`, con llave foránea `id_tiempo` hacia `dim_tiempo`. |
| `ESTACIÓN CLIMÁTICA` | No tiene tabla: la serie climática proviene de una sola estación, identificada en el nombre del archivo de datos. |
| `ALERTA ATÍPICA` | `alerta_atipica`, con clave `(id_ubicacion, anio, bimestre)`. `id_ubicacion` es llave foránea hacia `dim_ubicacion`; `anio` y `bimestre` corresponden a las columnas del mismo nombre de `dim_tiempo`, sin llave foránea porque el bimestre no es una tabla. `puntaje_ag` es el atributo derivado, almacenado. |
| `REVISIÓN` | `revision_alerta`, con clave `(id_ubicacion, anio, bimestre, fecha_revision)` y llave foránea compuesta hacia `alerta_atipica` con `ON DELETE CASCADE`. `resultado` está limitado por `CHECK` a `FUGA_CONFIRMADA`, `CONSUMO_LEGITIMO` o `SIN_DETERMINAR`. |

## Cardinalidades verificadas en la base

- `SE DESGLOSA EN` (1,3): `fact_consumo_tipo` tiene 212,658 filas, tres por cada una de las 70,886 filas de `fact_consumo_agua`.
- `GENERADA PARA` y `GENERADA EN`: `alerta_atipica` tiene una fila por colonia y bimestre señalados, 34 por bimestre con el umbral 3, y su clave impide repetir la misma colonia en el mismo bimestre.
- `SE REVISA MEDIANTE`: una alerta admite varias revisiones, porque `fecha_revision` forma parte de la clave de `revision_alerta`; la verificación registra dos revisiones para una misma alerta.
