-- Comparación del mapa, año 2017. Consulta de solo lectura.
-- Usar el esquema del almacén de Sismos o su extracto de integración.
-- Igual que S01, la relación sismo-tiempo coincide por identificador.
-- A diferencia de la interfaz, la consulta cuenta todas las filas sin límite.
WITH umbrales (minima) AS (VALUES (7.0), (8.0)),
eventos AS (
    SELECT s.id_sismo, s.magnitud
    FROM dim_sismos AS s
    JOIN dim_tiempo AS t ON t.id_tiempo = s.id_sismo
    WHERE t.fecha >= '2017-01-01' AND t.fecha < '2018-01-01'
)
SELECT u.minima AS magnitud_minima,
       COUNT(e.id_sismo) AS sismos,
       MAX(e.magnitud) AS maxima
FROM umbrales AS u
LEFT JOIN eventos AS e ON e.magnitud >= u.minima
GROUP BY u.minima
ORDER BY u.minima;
