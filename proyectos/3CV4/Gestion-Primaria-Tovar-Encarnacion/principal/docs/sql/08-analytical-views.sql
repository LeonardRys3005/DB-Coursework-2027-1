CREATE OR REPLACE VIEW vw_impacto_por_entidad AS
SELECT z.nom_ent AS entidad, COUNT(f.id_sismo) AS total_sismos,
       ROUND(AVG(s.magnitud)::numeric, 2) AS magnitud_promedio,
       SUM(f.poblacion_afectada) AS poblacion_afectada_total,
       ROUND(SUM(f.impacto_economico)::numeric, 2) AS impacto_economico_total,
       DENSE_RANK() OVER (ORDER BY SUM(f.impacto_economico) DESC) AS ranking_impacto
FROM fact_impacto_sismos_imputed f
JOIN dim_zonas z ON z.id_zonas = f.id_zonas
JOIN dim_sismos s ON s.id_sismo = f.id_sismo
GROUP BY z.nom_ent;

CREATE OR REPLACE VIEW vw_evolucion_anual_sismos AS
SELECT t.anio, COUNT(f.id_sismo) AS sismos_anio,
       ROUND(MAX(s.magnitud)::numeric, 2) AS magnitud_maxima,
       ROUND(SUM(f.impacto_economico)::numeric, 2) AS impacto_anual,
       SUM(COUNT(f.id_sismo)) OVER (ORDER BY t.anio ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS sismos_acumulados
FROM fact_impacto_sismos_imputed f
JOIN dim_tiempo t ON t.id_tiempo = f.id_tiempo
JOIN dim_sismos s ON s.id_sismo = f.id_sismo
GROUP BY t.anio;