# Álgebra Relacional, SQL y Normalización — Almacén de Sismos (`datawarehouse`)

Base de datos: PostgreSQL 17 (`datawarehouse`) · Esquema estrella con 4 dimensiones (`dim_zonas`, `dim_tiempo`, `dim_sismos`, `dim_economia`) y 1 tabla de hechos (`fact_impacto_sismos_imputed`).

## 1. Tres consultas: Álgebra Relacional, Árbol de Operadores y SQL

### Consulta 1 — Sismos fuertes registrados (magnitud >= 6.0)
- **Pregunta:** ¿Qué sismos del catálogo presentan una magnitud igual o superior a 6.0, en qué entidad ocurrieron y a qué profundidad?
- **Operador principal:** Selección (σ) y Proyección (π).
- **Expresión en Álgebra Relacional / RelaX:**
```text
pi id_sismo, magnitud, profundidad, nombre_estado (sigma magnitud >= 6.0 (dim_sismos))
```
- **Árbol de operadores:**
```text
      π (id_sismo, magnitud, profundidad, nombre_estado)
                       |
             σ (magnitud >= 6.0)
                       |
                  dim_sismos
```
- **SQL equivalente (PostgreSQL 17):**
```sql
SELECT id_sismo, magnitud, profundidad, nombre_estado
FROM dim_sismos
WHERE magnitud >= 6.0
ORDER BY magnitud DESC, id_sismo ASC;
```

### Consulta 2 — Cruce espacio-temporal de eventos relevantes (magnitud >= 5.5)
- **Pregunta:** ¿En qué fecha, año y entidad federativa ocurrieron los sismos con magnitud mayor o igual a 5.5 vinculados a la tabla de hechos?
- **Operador principal:** Reunión (⋈), Selección (σ) y Proyección (π).
- **Expresión en Álgebra Relacional / RelaX:**
```text
pi fecha, anio, nom_ent, magnitud, profundidad (
  ((fact_impacto_sismos_imputed ⋈ (sigma magnitud >= 5.5 (dim_sismos))) ⋈ dim_tiempo) ⋈ dim_zonas
)
```
- **Árbol de operadores:**
```text
      π (fecha, anio, nom_ent, magnitud, profundidad)
                           |
                     ⋈ (id_zonas)
                    /            \
             ⋈ (id_tiempo)      dim_zonas
            /             \
      ⋈ (id_sismo)      dim_tiempo
     /            \
fact_impacto    σ (magnitud >= 5.5)
_sismos_imputed        |
                  dim_sismos
```
- **SQL equivalente (PostgreSQL 17):**
```sql
SELECT t.fecha, t.anio, z.nom_ent, s.magnitud, s.profundidad
FROM fact_impacto_sismos_imputed f
JOIN dim_sismos s ON s.id_sismo = f.id_sismo
JOIN dim_tiempo t ON t.id_tiempo = f.id_tiempo
JOIN dim_zonas z ON z.id_zonas = f.id_zonas
WHERE s.magnitud >= 5.5
ORDER BY t.fecha DESC, s.magnitud DESC;
```

### Consulta 3 — Impacto económico y población afectada por entidad federativa
- **Pregunta:** ¿Cuántos eventos sísmicos, cuánta población afectada acumulada y qué impacto económico total concentra cada entidad federativa?
- **Operador principal:** Reunión (⋈) y Agrupación con agregación (γ).
- **Expresión en Álgebra Relacional / RelaX:**
```text
gamma nom_ent; count(id_sismo)->total_sismos, sum(poblacion_afectada)->poblacion_total, sum(impacto_economico)->impacto_total (
  fact_impacto_sismos_imputed ⋈ dim_zonas
)
```
- **Árbol de operadores:**
```text
   γ (nom_ent; COUNT, SUM(poblacion_afectada), SUM(impacto_economico))
                                  |
                           ⋈ (id_zonas)
                          /            \
      fact_impacto_sismos_imputed     dim_zonas
```
- **SQL equivalente (PostgreSQL 17):**
```sql
SELECT
    z.nom_ent AS entidad,
    COUNT(f.id_sismo) AS total_sismos,
    SUM(f.poblacion_afectada) AS poblacion_total,
    ROUND(SUM(f.impacto_economico)::numeric, 2) AS impacto_total
FROM fact_impacto_sismos_imputed f
JOIN dim_zonas z ON z.id_zonas = f.id_zonas
GROUP BY z.nom_ent
ORDER BY impacto_total DESC;
```

## 2. Normalización de las dimensiones y justificación dimensional

| Tabla | Rol | Forma normal | Dependencias transitivas o derivadas que conserva | Ventaja analítica |
| :--- | :--- | :---: | :--- | :--- |
| `dim_tiempo` | Dimensión | **2FN** | `id_tiempo -> fecha -> {anio, mes, dia, trimestre}` | Agrupa por año/trimestre sin funciones `EXTRACT()` ni tablas calendario en copo de nieve. |
| `dim_sismos` | Dimensión | **2FN** | `id_sismo -> estado -> nombre_estado` | Evita un `JOIN` adicional al catálogo estatal al renderizar mapas y etiquetas. |
| `dim_zonas` | Dimensión | **2FN** | `id_zonas -> entidad -> nom_ent` y `pobtot = pobfem + pobmas` | Acelera indicadores demográficos en un solo salto desde la tabla de hechos. |
| `dim_economia` | Dimensión | **2FN** | `id_economia -> entidad -> nombre_entidad` y agregados censales | Permite cruzar producción y valor agregado sin recalcular sumas contables. |
| `fact_impacto_sismos_imputed` | Hechos | **3FN / FNBC** | 4 llaves foráneas + medidas numéricas imputadas | Conserva grano atómico por sismo sin duplicar texto descriptivo. |