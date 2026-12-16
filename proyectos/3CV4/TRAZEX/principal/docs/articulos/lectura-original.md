# Lectura original — Consumo de agua en la Ciudad de México

## Referencia

Velázquez Arrieta, E. U., Pulido Morales, O. F., García López, E., Hernández Martínez, C. A., & Hurtado Avilés, G. (2026). *Territorial information retrieval from heterogeneous open data through the construction of a data warehouse for water management in Mexico City* [Manuscrito de congreso]. 5th International Conference on Ontologies and Knowledge Graphs (ICOKG 2026), Benemérita Universidad Autónoma de Puebla. https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/paper/dw_agua_icokg2026_FINAL.pdf

La guía de la Práctica 2 identifica el capítulo como en prensa en *Advances in Computer Science Applications and Research* (Springer). Se usa la versión archivada de congreso, `v1.5-icokg2026`, no el manuscrito IJCOPI v3. No se ha confirmado un DOI para esta versión; se cita la fuente original. La ficha se preparó a partir del [texto fuente del artículo](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/paper/dw_agua_icokg2026.tex). No acredita una lectura individual histórica.

## Problema, datos y método

La dispersión y heterogeneidad de datos abiertos de consumo de agua dificulta realizar consultas territoriales. El almacén integra los registros históricos de SACMEX del primer semestre de 2019 y una serie meteorológica de Open-Meteo mediante ETL, con PostgreSQL y consultas SQL. El alcance temporal comprende tres bimestres, no una serie multianual. Los datos de consumo contienen medidas domésticas, mixtas y no domésticas, así como datos territoriales e índice de desarrollo.

El modelo usa tres dimensiones —tiempo, ubicación e índice de desarrollo— y dos tablas de hechos —consumo y clima—. Las consultas permiten examinar consumo por alcaldía, colonia o bimestre; la versión estática publica exportaciones para visualizar los resultados. La versión archivada también incluye una proyección RDF y consultas sobre el grafo.

## Resultados y límites

El artículo reporta 71,102 registros de consumo de origen, 216 descartados por etiquetas territoriales sin correspondencia, y 70,886 incorporados (99.70 %). Son cifras del artículo, no una nueva ejecución local de esta revisión. Cuauhtémoc y Miguel Hidalgo encabezan el consumo total en el conjunto analizado. El alcance temporal y la agregación territorial impiden inferir causalidad climática o generalizar a otros años.

## Correspondencia con el esquema publicado

| Elemento | Relación SQL de la revisión archivada |
| --- | --- |
| Tiempo | `dim_tiempo` |
| Ubicación territorial | `dim_ubicacion` |
| Índice de desarrollo | `dim_indice_des` |
| Consumo | `fact_consumo_agua` |
| Clima | `fact_clima` |

El [DDL](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/warehouse/ddl/0_schema.sql) declara tres FK desde `fact_consumo_agua` y una desde `fact_clima`. Los scripts [de dimensiones](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/warehouse/etl/2_dim.sql) y [de hechos](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/warehouse/etl/3_fact.sql) documentan las reuniones de carga. Existe una diferencia de descripción: el artículo menciona latitud y longitud en la dimensión de ubicación, pero el DDL archivado las contiene en `staging_consumo`, no en `dim_ubicacion`; esta última guarda alcaldía y colonia. No se atribuyen columnas inexistentes al esquema.

- [Repositorio original](https://github.com/gabrielhuav/Data_Warehouse_static) y [revisión archivada](https://github.com/gabrielhuav/Data_Warehouse_static/tree/c4de86d76106ba6ad37b4016109cf37bfc6da1d4).
- [Demostración original](https://gabrielhuav.github.io/Data_Warehouse_static/).
- [Fork del almacén ampliado](https://github.com/adamighti2/Data_Warehouse_IJCOPI), utilizado posteriormente; no acredita el clon local de esta revisión original.

Se utilizó ChatGPT (OpenAI) durante el desarrollo y la documentación.
