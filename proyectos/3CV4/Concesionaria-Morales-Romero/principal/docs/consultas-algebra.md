# Consultas de álgebra relacional sobre el almacén de datos

Almacén de consumo de agua de la Ciudad de México, tomado del repositorio del proyecto asignado. Las tres consultas reproducen resultados que el artículo reporta (Tabla 3 y sección 5.2), de modo que cada resultado se puede comparar con el manuscrito.

Notación: `⋈` es la reunión natural, `γ` agrupa y agrega, `τ` ordena. Las reuniones se hacen sobre la clave sustituta que comparten la tabla de hechos y la dimensión (`id_ubicacion`, `id_tiempo` o `id_indice_des`), por lo que la reunión natural equivale a la reunión por esa columna.

## Ejecución

Con el contenedor `data_warehouse_cdmx` levantado desde `warehouse/` (`docker compose up -d --build`), desde la carpeta `warehouse` del repositorio:

```powershell
Get-Content verificacion\consultas_articulo.sql -Raw | docker exec -i data_warehouse_cdmx psql -U postgres -d data_warehouse
```

El script es `warehouse/verificacion/consultas_articulo.sql` y la salida guardada de esta ejecución es `warehouse/verificacion/resultados/consultas_articulo.txt`.

## Consulta 1. Consumo total por alcaldía

**Pregunta del dominio:** ¿Qué cinco alcaldías concentran el mayor consumo total de agua?

**Álgebra relacional:**

```text
R1 = fact_consumo_agua ⋈ dim_ubicacion
R2 = γ alcaldia; SUM(consumo_total) → consumo_total (R1)
R3 = τ consumo_total ↓ (R2)
```

Se conservan las cinco primeras tuplas de `R3`.

**Árbol de operadores:**

![Árbol de la consulta 1](img/parcial-2/arbol-q1.png)

**SQL ejecutable:**

```sql
SELECT u.alcaldia, SUM(f.consumo_total) AS consumo_total
FROM fact_consumo_agua f
JOIN dim_ubicacion u ON u.id_ubicacion = f.id_ubicacion
GROUP BY u.alcaldia
ORDER BY consumo_total DESC
LIMIT 5;
```

**Resultado:**

| alcaldia | consumo_total |
| --- | ---: |
| CUAUHTEMOC | 18401765.79 |
| MIGUEL HIDALGO | 14490397.15 |
| BENITO JUAREZ | 13780118.64 |
| GUSTAVO A. MADERO | 13480100.57 |
| ALVARO OBREGON | 9608545.20 |

**Comparación con el artículo:** los cinco valores son idénticos a los de la Tabla 3, que lista Cuauhtémoc, Miguel Hidalgo, Benito Juárez, Gustavo A. Madero y Álvaro Obregón con esos totales.

## Consulta 2. Consumo total por bimestre

**Pregunta del dominio:** ¿En qué bimestre del primer semestre de 2019 se consumió más agua?

**Álgebra relacional:**

```text
R1 = fact_consumo_agua ⋈ dim_tiempo
R2 = γ anio, bimestre; SUM(consumo_total) → consumo_total (R1)
R3 = τ consumo_total ↓ (R2)
```

**Árbol de operadores:**

![Árbol de la consulta 2](img/parcial-2/arbol-q2.png)

**SQL ejecutable:**

```sql
SELECT t.anio, t.bimestre, SUM(f.consumo_total) AS consumo_total
FROM fact_consumo_agua f
JOIN dim_tiempo t ON t.id_tiempo = f.id_tiempo
GROUP BY t.anio, t.bimestre
ORDER BY consumo_total DESC;
```

**Resultado:**

| anio | bimestre | consumo_total |
| ---: | ---: | ---: |
| 2019 | 2 | 41519580.96 |
| 2019 | 3 | 41174097.68 |
| 2019 | 1 | 37663466.692 |

**Comparación con el artículo:** la sección 5.2 indica que el mayor consumo total se observa en el bimestre 2, seguido del 3 y del 1, que es el orden obtenido.

## Consulta 3. Consumo promedio por nivel de índice de desarrollo

**Pregunta del dominio:** ¿Cómo cambia el consumo promedio por registro según el índice de desarrollo de la colonia?

**Álgebra relacional:**

```text
R1 = fact_consumo_agua ⋈ dim_indice_des
R2 = γ indice_des; COUNT(*) → registros, AVG(consumo_total) → promedio_consumo_total, AVG(consumo_prom) → promedio_consumo_prom (R1)
R3 = τ promedio_consumo_total ↓ (R2)
```

**Árbol de operadores:**

![Árbol de la consulta 3](img/parcial-2/arbol-q3.png)

**SQL ejecutable:**

```sql
SELECT i.indice_des, COUNT(*) AS registros,
       ROUND(AVG(f.consumo_total), 2) AS promedio_consumo_total,
       ROUND(AVG(f.consumo_prom), 2) AS promedio_consumo_prom
FROM fact_consumo_agua f
JOIN dim_indice_des i ON i.id_indice_des = f.id_indice_des
GROUP BY i.indice_des
ORDER BY promedio_consumo_total DESC;
```

**Resultado:**

| indice_des | registros | promedio_consumo_total | promedio_consumo_prom |
| --- | ---: | ---: | ---: |
| ALTO | 15495 | 2191.81 | 96.74 |
| POPULAR | 16479 | 1823.22 | 273.70 |
| BAJO | 29164 | 1476.83 | 47.86 |
| MEDIO | 9748 | 1362.31 | 50.50 |

**Comparación con el artículo:** la sección 5.2 señala que las colonias con índice de desarrollo alto muestran un consumo promedio mayor que las de índice bajo. El resultado lo confirma: 2191.81 frente a 1476.83. Los cuatro niveles suman 70,886 registros, el volumen de `fact_consumo_agua` de la Tabla 2.
