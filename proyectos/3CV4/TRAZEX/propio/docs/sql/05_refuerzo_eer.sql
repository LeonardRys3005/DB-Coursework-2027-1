-- TRAZEX v4.2-R1. Propuesta de refuerzo; no ejecutada ni publicada.
-- Ejecutar después de 01_esquema.sql y 02_migracion.sql, en una BD de prueba.
-- No modifica tablas, columnas, PK, UK, FK, ni datos existentes.
\set ON_ERROR_STOP on
BEGIN;
SET LOCAL search_path TO trazex, pg_temp;
LOCK TABLE operacion, regla_requisito, requisito_operacion, tipo_documento,
    documento, version_documento, factura_comercial, pedimento
    IN SHARE ROW EXCLUSIVE MODE;

CREATE OR REPLACE FUNCTION trazex.validar_integridad_eer_global() RETURNS void
LANGUAGE plpgsql SET search_path = trazex, pg_temp AS $$
BEGIN
    -- R03–R04: cada operación materializa exactamente las reglas de su política.
    -- Los requisitos manuales adicionales no sustituyen las reglas de política.
    IF EXISTS (
        SELECT 1 FROM operacion o
        WHERE NOT EXISTS (
            SELECT 1 FROM regla_requisito rr
            WHERE rr.id_politica = o.id_politica AND rr.obligatorio
        ) OR EXISTS (
            SELECT 1 FROM regla_requisito rr
            WHERE rr.id_politica = o.id_politica AND NOT EXISTS (
                SELECT 1 FROM requisito_operacion r
                WHERE r.id_operacion = o.id_operacion
                  AND r.id_tipo_documento = rr.id_tipo_documento
                  AND r.origen = 'POLITICA'
                  AND r.obligatorio = rr.obligatorio
                  AND r.cantidad_minima = rr.cantidad_minima
            )
        ) OR EXISTS (
            SELECT 1 FROM requisito_operacion r
            WHERE r.id_operacion = o.id_operacion AND r.origen = 'POLITICA'
              AND NOT EXISTS (
                  SELECT 1 FROM regla_requisito rr
                  WHERE rr.id_politica = o.id_politica
                    AND rr.id_tipo_documento = r.id_tipo_documento
              )
        )
    ) THEN
        RAISE EXCEPTION 'Integridad EER: requisitos de operación incompatibles con su política'
            USING ERRCODE = '23514';
    END IF;

    -- R08: FACTURA y PEDIMENTO requieren exactamente su subtipo; GENERICO ninguno.
    -- Se revisan todas las versiones, incluso una clave OLD o una ruta indirecta.
    IF EXISTS (
        SELECT 1 FROM version_documento v
        JOIN documento d USING (id_documento)
        JOIN requisito_operacion r USING (id_requisito)
        JOIN tipo_documento t USING (id_tipo_documento)
        WHERE (EXISTS (
            SELECT 1 FROM factura_comercial f
            WHERE (f.id_documento, f.num_version) = (v.id_documento, v.num_version)
        )) <> (t.categoria_estructural = 'FACTURA')
        OR (EXISTS (
            SELECT 1 FROM pedimento p
            WHERE (p.id_documento, p.num_version) = (v.id_documento, v.num_version)
        )) <> (t.categoria_estructural = 'PEDIMENTO')
    ) THEN
        RAISE EXCEPTION 'Integridad EER: especialización documental incompatible'
            USING ERRCODE = '23514';
    END IF;
END $$;

CREATE OR REPLACE FUNCTION trazex.ct_validar_integridad_eer_global() RETURNS trigger
LANGUAGE plpgsql SET search_path = trazex, pg_temp AS $$
BEGIN
    PERFORM validar_integridad_eer_global();
    RETURN NULL;
END $$;

-- Conserva los triggers originales; añade cobertura de todas las rutas DML.
DO $$
DECLARE n text;
BEGIN
    FOREACH n IN ARRAY ARRAY['operacion','regla_requisito','requisito_operacion',
        'tipo_documento','documento','version_documento','factura_comercial','pedimento']
    LOOP
        EXECUTE format('DROP TRIGGER IF EXISTS ct_eer_global ON trazex.%I', n);
        EXECUTE format('CREATE CONSTRAINT TRIGGER ct_eer_global AFTER INSERT OR UPDATE OR DELETE ON trazex.%I DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION trazex.ct_validar_integridad_eer_global()', n);
    END LOOP;
END $$;

-- Rechaza la instalación si los datos que ya existen violan estas reglas.
SELECT trazex.validar_integridad_eer_global();
COMMIT;
-- Límite: esta propuesta requiere pruebas reales de DML y concurrencia.
-- La validación global repetida por fila tiene coste; no se afirma garantía
-- frente a TRUNCATE, cambios de privilegios ni operaciones concurrentes.
