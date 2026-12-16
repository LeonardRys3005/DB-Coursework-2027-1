# Formas normales de las dimensiones del almacén

Análisis de las tres dimensiones definidas en `warehouse/ddl/0_schema.sql`. Las dependencias funcionales se comprobaron contra los datos cargados con `warehouse/verificacion/dependencias_dimensiones.sql`; la salida guardada es `warehouse/verificacion/resultados/dependencias_dimensiones.txt`. Una comprobación sobre una instancia no demuestra una dependencia, por lo que cada una se contrasta además con el significado del atributo.

| Dimensión | Claves candidatas | Forma normal | Dependencia transitiva que conserva |
| --- | --- | --- | --- |
| `dim_tiempo` | `id_tiempo`, `fecha` | 2FN | `id_tiempo → mes → bimestre` |
| `dim_ubicacion` | `id_ubicacion`, `(alcaldia, colonia)` | BCNF | Ninguna |
| `dim_indice_des` | `id_indice_des`, `indice_des` | BCNF | Ninguna |

## `dim_tiempo(id_tiempo, fecha, anio, mes, dia, bimestre)`

- **Dependencias.** `id_tiempo → fecha, anio, mes, dia, bimestre`; `fecha → id_tiempo, anio, mes, dia, bimestre`; `mes → bimestre`, porque el bimestre es el número de mes dividido entre dos, redondeado hacia arriba. La comprobación D3 da 0 fechas con más de una combinación y la D2 da 0 meses con más de un bimestre, sobre 181 fechas.
- **Forma normal: 2FN.** Las dos claves candidatas son simples, así que ningún atributo depende de una parte de una clave. No cumple la 3FN: `mes` no es clave y determina a `bimestre`, que tampoco es clave.
- **Dependencia transitiva que conserva:** `id_tiempo → mes → bimestre`.
- **Qué gana el almacén.** `bimestre` queda almacenado como columna, y las consultas agrupan por periodo de facturación sin calcularlo con funciones de fecha: la consulta 2 del documento de álgebra relacional es `GROUP BY anio, bimestre`. El bimestre es la unidad en la que SACMEX publica el consumo y en la que el artículo compara.
- **Costo.** `bimestre` se repite en cada fila de un mismo mes, y un cambio de `mes` sin su `bimestre` dejaría una fila inconsistente. El riesgo es bajo porque la dimensión la puebla el ETL una sola vez.

## `dim_ubicacion(id_ubicacion, alcaldia, colonia)`

- **Dependencias.** `id_ubicacion → alcaldia, colonia` y `(alcaldia, colonia) → id_ubicacion`. La comprobación D4 da 0 pares repetidos en 1,553 filas. La dependencia `colonia → alcaldia` **no se cumple**: la comprobación D1 encuentra 54 nombres de colonia que aparecen en más de una alcaldía.
- **Forma normal: BCNF.** Todo determinante es superclave y todos los atributos pertenecen a alguna clave candidata, de modo que tampoco hay dependencias parciales ni transitivas.
- **Dependencia transitiva que conserva:** ninguna.
- **Qué gana el almacén.** La jerarquía alcaldía–colonia se guarda plana en una sola tabla. Agrupar o filtrar por alcaldía requiere una sola reunión con la tabla de hechos (consulta 1), no una cadena de reuniones por una tabla de alcaldías. Separar la alcaldía en otra tabla no eliminaría ninguna redundancia definida por una dependencia funcional, porque no existe `colonia → alcaldia`; solo añadiría una reunión.

## `dim_indice_des(id_indice_des, indice_des)`

- **Dependencias.** `id_indice_des → indice_des`. La comprobación D5 da 0 valores repetidos entre 4 niveles, por lo que `indice_des → id_indice_des` también se cumple en los datos, aunque la tabla no declara la restricción `UNIQUE`.
- **Forma normal: BCNF.** Tiene un solo atributo fuera de la clave.
- **Dependencia transitiva que conserva:** ninguna.
- **Qué gana el almacén.** La tabla de hechos guarda un entero y no el texto del nivel (`ALTO`, `MEDIO`, `BAJO`, `POPULAR`) en cada una de sus 70,886 filas. La consulta 3 recupera el texto con una reunión.

## Tablas que añaden las mejoras

| Tabla | Clave primaria | Forma normal |
| --- | --- | --- |
| `alerta_atipica` | `(id_ubicacion, anio, bimestre)` | BCNF: `consumo_agregado` y `puntaje_ag` dependen de la clave completa |
| `revision_alerta` | `(id_ubicacion, anio, bimestre, fecha_revision)` | BCNF: `resultado` y `observaciones` dependen de la clave completa |
| `dim_tipo_consumo` | `id_tipo_consumo` (`categoria` es única) | BCNF |
| `fact_consumo_tipo` | `(id_fact, id_tipo_consumo)` | BCNF: `consumo_total` y `consumo_prom` dependen de la clave completa |
