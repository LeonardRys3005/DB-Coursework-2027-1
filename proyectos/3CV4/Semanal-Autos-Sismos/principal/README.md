# Sismos de México

[Portafolio](../README.md) · [Parcial 1](#parcial-1) · [Parcial 2](#parcial-2) · [Parcial 3](#parcial-3) · [Equipo](../README.md#equipo)

[Mapa de México](https://sismos-mexico.onrender.com/?anio=2017&magnitud=7) · [Comparar magnitudes](#mapas-de-2017) · [Observatorio de catálogos](https://danonnninoooo.github.io/Seismic_Data_Geosciences/) · [Código y pruebas de las mejoras](mejoras/README.md)

## Parcial 1

¿Cómo consultar los sismos de México por fecha, magnitud y ubicación? El proyecto original reúne registros del Servicio Sismológico Nacional (SSN) e información demográfica y económica de INEGI. La interfaz PHP consulta PostgreSQL para presentar mapas y reportes. Un registro de impacto puede referirse a una zona y compartir sismo con otra fila.

| Artículo y archivos | Repositorio y esquema |
| --- | --- |
| [![Página de AZCATL con título, autores y DOI](docs/img/parcial-1/01-articulo-original.jpg)](docs/img/parcial-1/01-articulo-original.jpg) | [![Repositorio original del mapa en la revisión 8569667](docs/img/parcial-1/02-repositorio-revision.jpg)](docs/img/parcial-1/02-repositorio-revision.jpg) |
| **1 · Artículo.** [Cuando México tiembla: la historia contada por los datos](https://doi.org/10.24275/AZC2026E1004), de J. M. Villa Vargas, G. Hurtado Avilés y J. A. Climent Hernández. AZCATL, 4(6), 28–33 (2026). | **2 · Código.** [Revisión original 8569667](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/tree/8569667cf4f46fab640dba3f82a7b324ca7efaf7) utilizada para este cotejo. Es una referencia verificable del proyecto original, sin atribuirle una fecha de descarga del primer parcial. |
| [![Carpeta local de la descarga parcial de revisión](docs/img/parcial-1/03-carpeta-descargada.png)](docs/img/parcial-1/03-carpeta-descargada.png) | [![DDL de las cuatro dimensiones y la tabla de hechos](docs/img/parcial-1/04-fuente-datos-esquema.png)](docs/img/parcial-1/04-fuente-datos-esquema.png) |
| **3 · Archivos.** Carpeta abierta en el visor de revisión con código, esquema y dos scripts de datos descargados. Se omitieron los grandes volcados y las imágenes del repositorio. | **4 · Esquema.** El [DDL original](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/blob/8569667cf4f46fab640dba3f82a7b324ca7efaf7/sql/00-datawarehouse_tables.sql) conecta tiempo, sismos, zonas y economía mediante cuatro claves foráneas. |

[Versión del equipo para Render](https://github.com/Danonnninoooo/Seismic-Data-Visualization-System/tree/d4608c461eed228b2c3715ae6cc7bce26e3f8dd6) · [Consulta del mapa](https://github.com/Danonnninoooo/Seismic-Data-Visualization-System/blob/d4608c461eed228b2c3715ae6cc7bce26e3f8dd6/src/sismo.php#L68-L84) · [Integridad del almacén](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica5/sismos-integridad.md) · [Lecturas del primer parcial](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/exposicion/fichas-articulos.md)

## Parcial 2

### Del mapa al observatorio

El [manuscrito R3](https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/1bfc0e69f7ffa26df5e843d69995e0e07901d7f3/paper/manuscript/out/Seismic_CG_manuscript_R3.pdf) de J. M. Villa Vargas y G. Hurtado Avilés (2026), *A browser-based seismic data observatory for detecting and comparing earthquake sequences across North American catalogues*, pregunta cómo cambia la agrupación de los sismos al comparar fuentes y métodos. Para México compara el SSN y ComCat del USGS. El observatorio también incluye datos norteamericanos y de Canadá.

| Manuscrito y datos | Modelo del explorador |
| --- | --- |
| [![Título y autores del manuscrito R3](docs/img/parcial-2/01-articulo-actualizado.png)](docs/img/parcial-2/01-articulo-actualizado.png) | [![Modelo de SQLite en el explorador de consultas](docs/img/parcial-2/modelo-actual.png)](docs/img/parcial-2/modelo-actual.png) |
| [Análisis de R3 y propuestas originales](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/manuscrito-r3.md). Se usó la revisión que indica el curso. | [Código del esquema en sql.js 1.13.0](https://github.com/Danonnninoooo/Seismic_Data_Geosciences/blob/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/system/dist/sql-explorer.js#L3-L11) · [Diagrama editable](docs/img/parcial-2/modelo-actual.svg). |

El [observatorio del equipo](https://github.com/Danonnninoooo/Seismic_Data_Geosciences/tree/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f) carga datos estáticos y crea una instantánea SQLite en el navegador. Los cuatro catálogos de la [pantalla inicial](docs/img/parcial-2/observatorio.jpg) suman **287,936 registros fuente**. Un mismo evento puede estar representado varias veces. Las consultas analizan la selección activa. La prueba de las mejoras se concentra en un recorte mexicano más pequeño.

### Ejecución y clones

En una carpeta nueva, con Git y Python, repetir lo siguiente para abrir la versión del equipo. Si el repositorio ya está instalado se puede comprobar su revisión en una copia de trabajo sin cambios pendientes.

```bash
git clone --filter=blob:none --sparse https://github.com/Danonnninoooo/Seismic_Data_Geosciences.git
cd Seismic_Data_Geosciences
git sparse-checkout set system/dist
git checkout 61bdf734d72bef9e43b2efb8d6c7c472b3b6576f
git rev-parse --short HEAD
python -m http.server 8787 --bind 127.0.0.1 --directory system/dist
```

Abrir `http://localhost:8787/` con el servidor activo. [Montaje ya documentado](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/evidencias/29-sismos-observatorio-local.png) · [Datos de la revisión](https://github.com/Danonnninoooo/Seismic_Data_Geosciences/tree/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/system/dist/sequences/data)

**Clon local de Daniel Patiño Farias.** El equipo trabajó en la computadora de Daniel. En VS Code se ve la carpeta `system/dist`. La terminal identifica el repositorio de origen y muestra la revisión `61bdf73`.

[![Clon del observatorio en la computadora de Daniel](docs/img/parcial-2/clon-Danonnninoooo.png)](docs/img/parcial-2/clon-Danonnninoooo.png)

### Tres consultas en SQLite y RelaX

Activar los cuatro catálogos sin agrupar copias exactas y sin filtros adicionales. Aplicar los filtros dentro de las consultas. En RelaX se usó el [grupo exportado](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/grupo-relax-actual.txt) con las columnas pertinentes. El [conversor](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/csv-a-relax.py) valida el [CSV de consulta](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/sqlite-relax.csv). En este grupo la única columna compartida entre `records` y `catalogs` es `catalogue_id`.

#### 01 · ¿Qué registros de 2017 alcanzan magnitud 6?

```sql
SELECT DISTINCT record_key, year, mag
FROM records
WHERE year = 2017 AND mag >= 6
ORDER BY record_key;
```

`π record_key, year, mag (σ year = 2017 ∧ mag >= 6 (records))`

Árbol de hojas a raíz — `records` → selección por año y magnitud → **proyección** de clave, año y magnitud. Se obtienen [10 registros en SQLite](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/evidencias/30-sismos-sqlite-seleccion.png).

#### 02 · ¿De qué catálogo viene cada registro?

```sql
SELECT DISTINCT r.record_key, c.label
FROM records AS r
JOIN catalogs AS c ON c.catalogue_id = r.catalogue_id
WHERE r.year = 2017 AND r.mag >= 6
ORDER BY r.record_key;
```

`π record_key, label (σ year = 2017 ∧ mag >= 6 (records ⋈ catalogs))`

El árbol parte de las dos proyecciones exportadas. La **reunión** por `catalogue_id` integra las ramas. Siguen la selección y la proyección final. El [resultado de SQLite](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/evidencias/31-sismos-sqlite-join.png) contiene 4 registros del SSN, 4 de USGS México y 2 de NRCan.

#### 03 · ¿Cuántos registros por año tienen magnitud de 5.9 a 10?

```sql
SELECT year, COUNT(*) AS cantidad
FROM records
WHERE year BETWEEN 2017 AND 2025 AND mag BETWEEN 5.9 AND 10
GROUP BY year
ORDER BY year;
```

`γ year; count(*)->cantidad (σ year >= 2017 ∧ year <= 2025 ∧ mag >= 5.9 ∧ mag <= 10 (records))`

Árbol de hojas a raíz — `records` → selección de años y magnitudes → **agrupación** por año y conteo. El [resultado en SQLite](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/evidencias/32-sismos-sqlite-agrupacion.png) incluye 169 registros repartidos en nueve años. El año con más registros de esta selección es 2020, con 28.

| 01 · Selección y proyección | 02 · Reunión | 03 · Agrupación |
| --- | --- | --- |
| [![Selección y proyección ejecutadas en RelaX](docs/img/parcial-2/consulta-01.png)](docs/img/parcial-2/consulta-01.png) | [![Reunión con catálogos en RelaX](docs/img/parcial-2/consulta-02.png)](docs/img/parcial-2/consulta-02.png) | [![Agrupación anual en RelaX](docs/img/parcial-2/consulta-03.png)](docs/img/parcial-2/consulta-03.png) |
| 10 filas en RelaX | 10 filas en RelaX | 9 filas en RelaX |

[Montaje, operadores y resultados completos](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/observatorio-actual.md) · [Consultas del almacén anterior](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/sismos/consultas.md)

### Dependencias y normalización

En el [almacén original](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/blob/8569667cf4f46fab640dba3f82a7b324ca7efaf7/sql/00-datawarehouse_tables.sql), las cuatro dimensiones tienen claves primarias simples. La clasificación siguiente explicita qué se deduce de las reglas de negocio y qué declara el SQL.

| Dimensión | Dependencias y alcance |
| --- | --- |
| `dim_tiempo` | `id_tiempo` determina los atributos de tiempo. Con varias horas por fecha, `fecha → anio, mes, dia, trimestre` y `mes → trimestre` introducen dependencias transitivas. Se alcanza 2FN. Se conservan columnas de calendario para agrupar por periodo. |
| `dim_sismos` | La clave es `id_sismo`. Si cada código de estado se asocia a un solo nombre y se repite en muchos sismos, `estado → nombre_estado` deja la dimensión en 2FN. Se conserva el nombre para los reportes. El DDL no obliga a esa correspondencia. |
| `dim_zonas` y `dim_economia` | `id_zonas` e `id_economia` determinan sus mediciones. Con solo esas dependencias, ambas cumplen BCNF. Si `entidad` se repite y determina el nombre de la entidad sin ser clave, la dependencia transitiva dejaría la tabla correspondiente en 2FN. Conviene verificar esa regla al actualizar la fuente. |

La tabla de hechos carece de una clave primaria declarada en el DDL original. Para contar eventos por zona se usa `COUNT(DISTINCT id_sismo)`. En la instantánea de R3, `catalogue_id` identifica la procedencia y `row_no` identifica una fila de la selección. Se conserva el año y parte de los metadatos de origen para filtrar y exportar sin perder contexto.

### Propuestas de mejora

1. **Identidad entre catálogos.** La proximidad produce candidatos. Para respaldar una decisión se necesitan ambos identificadores, evidencia y fecha. [Prueba de revisión y reversión de lotes](mejoras/README.md#revisión-de-pares).
2. **Cobertura y magnitud.** La ausencia del tipo de magnitud limita la comparación. Se propone medir la cobertura por fuente, año y zona y contrastar los mismos datos con más filtros. [Prueba de cobertura y escenarios](mejoras/README.md#cobertura).

## Parcial 3

### Mejoras sobre los datos de R3

[Ejecutar el complemento local](mejoras/README.md) · [SQL](mejoras/esquema.sql) · [Python](mejoras/auditar.py) · [Resultados](mejoras/resultados/resultado.txt) · [Pruebas](mejoras/resultados/pruebas.txt)

| Revisión de pares candidatos | Cobertura y magnitud |
| --- | --- |
| [![Informe ejecutado de revisión por distancia y estado](docs/img/parcial-3/mejora-01.png)](docs/img/parcial-3/mejora-01.png) | [![Informe de cobertura, exclusiones y acuerdos](docs/img/parcial-3/mejora-02.png)](docs/img/parcial-3/mejora-02.png) |
| **Antes** había 889 pares candidatos. **Ahora** se pueden registrar dictámenes y se identifican 184 pares para revisión estratificada. Los 889 permanecen pendientes de evaluación independiente. | **Antes** coincidían 772 de 889 roles. **Al exigir mismo año y celda**, coinciden 684 de 783. Si además se exige el mismo tipo conocido, quedan cero pares comparables. |

Las capturas muestran los informes HTML abiertos en un visor local después de ejecutar el complemento con los archivos de referencia. Se trabajó sobre la [revisión 61bdf734](https://github.com/Danonnninoooo/Seismic_Data_Geosciences/tree/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f). El [commit de ambas mejoras](https://github.com/Danonnninoooo/DB-Coursework-2027-1/commit/afa47a97ad92da18afdc90f26f71acedbc9ef1b2) incluye el código, las capturas y las pruebas de esta extensión local. El observatorio público se conserva como referencia. El piloto organiza la revisión y analiza cobertura. No se ha medido precisión ni recuperación contra un conjunto de referencia independiente.

### Mapas de 2017

Fijamos el año en 2017 y cambiamos únicamente la magnitud mínima. El botón **Filtrar** vuelve a consultar el almacén. Las dos imágenes muestran la aplicación de Render con los filtros y el resumen de resultados.

| [Magnitud mínima de 7](https://sismos-mexico.onrender.com/?anio=2017&magnitud=7) | [Magnitud mínima de 8](https://sismos-mexico.onrender.com/?anio=2017&magnitud=8) |
| --- | --- |
| [![Dos eventos en el mapa de 2017](docs/img/parcial-3/mapa-2017.jpg)](docs/img/parcial-3/mapa-2017.jpg) | [![Un evento en el mapa de 2017](docs/img/parcial-3/mapa-2017-m8.jpg)](docs/img/parcial-3/mapa-2017-m8.jpg) |
| **Dos resultados.** Las magnitudes son 7.1 y 8.2. | **Un resultado.** El de 7.1 queda fuera del filtro. El máximo se mantiene en 8.2. |

[Comparador en línea](https://danonnninoooo.github.io/practica-1-bases-de-datos/mapas-2017.html) · [Comparador HTML para abrir localmente](mapas-2017.html) · [Consulta de ambos filtros](sql/comparar-mapas.sql) · [Resultados de PostgreSQL](docs/img/parcial-3/analiticas.png) · [Consultas S01 a S03](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/consultas/sismos-analiticas.sql)

S01 confirma los dos eventos para el filtro de 7 y S02 los sitúa en septiembre. El comparador incluye las dos capturas y permite abrir los filtros en el sitio publicado. La consulta adicional permite repetir la comparación con el extracto de laboratorio.

S03 parte de la tabla de hechos y usa magnitud mínima 6. Cuenta un evento en Oaxaca de 6.1 y otro en Puebla de 7.1. Aunque también suma dos, la selección es distinta. La ejecución de integración emplea un extracto limitado a las consultas documentadas.

[Prácticas 9 a 12 · Análisis](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/sismos.md) · [Salida de integración](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/resultados-integracion-total.txt) · [Licencia del proyecto original](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/blob/8569667cf4f46fab640dba3f82a7b324ca7efaf7/LICENSE) · [Licencia del observatorio](https://github.com/Danonnninoooo/Seismic_Data_Geosciences/blob/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/LICENSE)

[Volver al portafolio](../README.md) · [Semanal Autos](../propio/README.md)
