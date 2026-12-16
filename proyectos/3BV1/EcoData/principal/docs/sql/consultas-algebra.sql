-- Partial 2 · Assigned project · three relational algebra queries translated to SQL.
-- Database: obras_publicas built with practica9-12/almacen (seed 42, Faker 40.69.0).

-- Q1 (selection): works in the "Ejecución" stage that are inactive.
SELECT obra_id, nombre_obra
FROM warehouse.dim_obra
WHERE etapa_nombre = 'Ejecución' AND estado_nombre = 'Inactiva'
ORDER BY obra_id;                       -- 30 rows

-- Q2 (projection): distinct communities in the region dimension.
SELECT DISTINCT comunidad
FROM warehouse.dim_region
ORDER BY comunidad;                     -- 55 rows (330 region rows)

-- Q3 (join): works located in the community "El Cerrito", with their neighborhood.
SELECT o.obra_id, o.nombre_obra, r.barrio
FROM warehouse.dim_obra o
JOIN warehouse.dim_region r ON o.region_key = r.region_key
WHERE r.comunidad = 'El Cerrito'
ORDER BY o.obra_id;                     -- 26 rows
