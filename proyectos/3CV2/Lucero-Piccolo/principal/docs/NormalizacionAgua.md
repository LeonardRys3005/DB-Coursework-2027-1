# Análisis de Normalización del Almacén de Datos (Consumo de Agua CDMX)

Este documento presenta el análisis de normalización del esquema dimensional en estrella del almacén de datos de consumo de agua y clima de la Ciudad de México (`dim_tiempo`, `dim_ubicacion`, `dim_indice_des`, `fact_consumo_agua` y `fact_clima`), identificando la forma normal de cada dimensión, las dependencias transitivas retenidas de forma deliberada y su utilidad en el análisis OLAP.

---

## 1. Resumen por Dimensión

| Tabla de Dimensión | Atributos | Forma Normal | Dependencias Transitivas Retenidas | Propósito Analítico (OLAP) |
| :--- | :--- | :---: | :--- | :--- |
| **`dim_tiempo`** | `id_tiempo` (PK), `fecha`, `anio`, `mes`, `dia`, `bimestre` | **2FN** | `id_tiempo` $\rightarrow$ `fecha` $\rightarrow$ `{anio, mes, dia, bimestre}` | Evitar funciones de extracción de fecha en tiempo de ejecución y acelerar agrupaciones por bimestre, mes o año. |
| **`dim_ubicacion`** | `id_ubicacion` (PK), `alcaldia`, `colonia`, `latitud`, `longitud` | **2FN** | `id_ubicacion` $\rightarrow$ `colonia` $\rightarrow$ `alcaldia`<br>`id_ubicacion` $\rightarrow$ `(latitud, longitud)` | Permitir operaciones de *roll-up* jerárquico (de colonia a alcaldía) sin fragmentar el esquema en copo de nieve. |
| **`dim_indice_des`** | `id_indice_des` (PK), `indice_des` | **3FN** | Ninguna (solo llave subrogada y atributo descriptivo atómico). | Clasificar los registros de facturación en los 4 niveles ordinales (`alto`, `medio`, `bajo`, `popular`) con un único cruce simple. |

---

## 2. Evaluación Detallada por Forma Normal

### 2.1 Primera Forma Normal (1FN)
Todas las dimensiones del almacén cumplen con **1FN**:
* Cada tabla posee una clave primaria única (`id_tiempo`, `id_ubicacion`, `id_indice_des`).
* Todos los atributos almacenan valores atómicos (escalares: enteros, fechas, coordenadas decimales y cadenas de texto simples), sin grupos repetitivos ni arreglos multivaluados en una misma celda.

### 2.2 Segunda Forma Normal (2FN)
Todas las dimensiones cumplen con **2FN**:
* Al utilizar claves primarias subrogadas simples de un solo atributo (`id_tiempo`, `id_ubicacion`, `id_indice_des`), no existen claves primarias compuestas; por lo tanto, ningún atributo no clave depende parcialmente de una porción de la llave primaria.

### 2.3 Tercera Forma Normal (3FN) y Desnormalización Controlada

En un sistema transaccional (OLTP), alcanzar la **3FN** exige eliminar toda dependencia transitiva ($A \rightarrow B \rightarrow C$). Sin embargo, siguiendo los principios de modelado dimensional de Kimball, este Data Warehouse **retiene intencionalmente dependencias transitivas** en dos de sus dimensiones para mantener una arquitectura de **esquema estrella** en **2FN**:

1. **`dim_tiempo` (2FN):**
   * **Dependencia transitiva retenida:** `id_tiempo` determina de forma única a `fecha` (clave candidata natural), y `fecha` determina funcionalmente a los atributos derivados `anio`, `mes`, `dia` y `bimestre` (`id_tiempo` $\rightarrow$ `fecha` $\rightarrow$ `{anio, mes, dia, bimestre}`).
   * **Cómo apoya el análisis:** SACMEX publica los registros de agua de forma bimestral (`bimestre`), mientras que las observaciones meteorológicas de `fact_clima` tienen granularidad diaria (`fecha`). Al precalcular y almacenar `bimestre`, `mes` y `anio` dentro de la misma dimensión, las consultas analíticas pueden filtrar y agregar directamente (`GROUP BY anio, bimestre`) para cruzar consumo y clima sin ejecutar funciones costosas de calendario (`EXTRACT`) ni realizar múltiples `JOIN` adicionales.

2. **`dim_ubicacion` (2FN):**
   * **Dependencia transitiva retenida:** `id_ubicacion` identifica el par único alcaldía–colonia y su centroide (`latitud`, `longitud`). Dentro de la jerarquía territorial del almacén, la unidad `colonia` (en conjunto con su clave territorial) determina la demarcación `alcaldia` (`id_ubicacion` $\rightarrow$ `colonia` $\rightarrow$ `alcaldia`).
   * **Cómo apoya el análisis:** Mantener `colonia` y `alcaldia` en una misma tabla evita normalizar hacia una tabla separada `dim_alcaldia` (lo que convertiría el modelo en un esquema **copo de nieve**). Esto garantiza una profundidad constante de un solo `JOIN` entre `fact_consumo_agua` y `dim_ubicacion`, simplificando tanto las agregaciones por alcaldía (*roll-up*) como el despliegue geoespacial (coropletas por alcaldía y centroides por colonia) y el mapeo declarativo R2RML hacia el grafo de conocimiento.

3. **`dim_indice_des` (3FN):**
   * **Ausencia de dependencias transitivas:** La tabla contiene únicamente la clave primaria `id_indice_des` y el atributo categórico ordinal `indice_des` (`alto`, `medio`, `bajo`, `popular`). Al no existir atributos no clave que determinen a otros atributos no clave, esta dimensión cumple estrictamente con **3FN**.
   * **Cómo apoya el análisis:** Centraliza los cuatro niveles ordinales del índice de desarrollo en un catálogo compacto de 4 filas, evitando repetir cadenas de texto en los 70,886 registros de la tabla de hechos y facilitando el ordenamiento y filtrado por estrato fiscal.

---

## 3. Conclusión sobre el Diseño Dimensional

La combinación de **2FN en `dim_tiempo` y `dim_ubicacion`** junto con **3FN en `dim_indice_des`** responde a un equilibrio propio de los almacenes de datos analíticos: se sacrifican las reglas estrictas de 3FN en las jerarquías temporal y geográfica para **reducir el número de reuniones (`JOIN`)**, **optimizar el tiempo de escaneo y agregación** sobre la tabla de hechos (`fact_consumo_agua`) y **facilitar las operaciones OLAP** (*slice, dice y roll-up*) en el tablero interactivo.