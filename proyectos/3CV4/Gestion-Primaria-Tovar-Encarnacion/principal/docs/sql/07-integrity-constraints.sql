ALTER TABLE fact_impacto_sismos_imputed
    ALTER COLUMN id_sismo SET NOT NULL,
    ALTER COLUMN id_zonas SET NOT NULL,
    ALTER COLUMN id_economia SET NOT NULL,
    ALTER COLUMN id_tiempo SET NOT NULL;

ALTER TABLE fact_impacto_sismos_imputed
    ADD CONSTRAINT chk_fact_poblacion_no_negativa CHECK (poblacion_afectada IS NULL OR poblacion_afectada >= 0),
    ADD CONSTRAINT chk_fact_impacto_no_negativo CHECK (impacto_economico IS NULL OR impacto_economico >= 0);

ALTER TABLE dim_sismos
    ADD CONSTRAINT chk_dim_sismos_magnitud CHECK (magnitud IS NULL OR (magnitud >= 0 AND magnitud <= 10)),
    ADD CONSTRAINT chk_dim_sismos_profundidad CHECK (profundidad IS NULL OR profundidad >= 0);