-- Reproducible checks on the water warehouse (fork ddl + etl). Run in psql or pgAdmin on database data_warehouse.

-- Improvement 1: year 2019, bimester 2, AZCAPOTZALCO, AGUILERA.
-- The interface groups fact rows by neighborhood, period and development index, as scripts/exportar_estatico.py does.
-- Checked result: 2 records (ALTO and BAJO), total 13115.45, mean 31.17, 1 neighborhood (the 2 groups come from 9 fact rows).
WITH g AS (
  SELECT d.indice_des, sum(f.consumo_total) AS total, avg(f.consumo_prom) AS prom
  FROM fact_consumo_agua f JOIN dim_tiempo t USING (id_tiempo) JOIN dim_ubicacion u USING (id_ubicacion)
       JOIN dim_indice_des d USING (id_indice_des)
  WHERE t.anio = 2019 AND t.bimestre = 2 AND u.alcaldia = 'AZCAPOTZALCO' AND u.colonia = 'AGUILERA'
  GROUP BY d.indice_des)
SELECT count(*) AS registros, round(sum(total),2) AS total, round(avg(prom),2) AS promedio FROM g;

-- Improvement 2: seasons and climatic periods are computed in the interface from the reading date (mapa.html).
-- The warehouse has readings dated 2019-02-28, 2019-04-30 and 2019-06-30, so spring + dry period (April) matches the 2019-04-30 reading.

-- Improvement 3: winter taken as December to February (the data only has February).
-- Checked result: CUAUHTEMOC 5809982.26, MIGUEL HIDALGO 4468830.27, BENITO JUAREZ 4416820.03,
-- GUSTAVO A. MADERO 4173356.44, ALVARO OBREGON 2927463.79.
SELECT u.alcaldia, round(sum(f.consumo_total),2) AS total,
       rank() OVER (ORDER BY sum(f.consumo_total) DESC) AS posicion
FROM fact_consumo_agua f JOIN dim_tiempo t USING (id_tiempo) JOIN dim_ubicacion u USING (id_ubicacion)
WHERE t.mes IN (12, 1, 2)
GROUP BY u.alcaldia ORDER BY total DESC LIMIT 5;
