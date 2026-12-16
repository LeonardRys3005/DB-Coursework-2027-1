CREATE INDEX IF NOT EXISTS idx_fact_sismos_id_sismo ON fact_impacto_sismos_imputed (id_sismo);
CREATE INDEX IF NOT EXISTS idx_fact_sismos_id_zonas ON fact_impacto_sismos_imputed (id_zonas);
CREATE INDEX IF NOT EXISTS idx_fact_sismos_id_economia ON fact_impacto_sismos_imputed (id_economia);
CREATE INDEX IF NOT EXISTS idx_fact_sismos_id_tiempo ON fact_impacto_sismos_imputed (id_tiempo);
CREATE INDEX IF NOT EXISTS idx_dim_sismos_magnitud ON dim_sismos (magnitud);
CREATE INDEX IF NOT EXISTS idx_dim_tiempo_anio_trimestre ON dim_tiempo (anio, trimestre);
ANALYZE;