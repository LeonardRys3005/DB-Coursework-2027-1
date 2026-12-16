\set ON_ERROR_STOP on
BEGIN;
CREATE OR REPLACE VIEW trazex.v_demo_expedientes AS
 SELECT id_operacion,folio,estado,obligatorios,satisfechos,avance_documental
 FROM trazex.v_operacion_avance;
CREATE OR REPLACE VIEW trazex.v_demo_requisitos AS
 SELECT o.folio,t.codigo,t.nombre,r.obligatorio,r.cantidad_minima,r.validos,r.satisfecho
 FROM trazex.v_requisito_avance r
 JOIN trazex.operacion o USING(id_operacion)
 JOIN trazex.tipo_documento t USING(id_tipo_documento);
REVOKE ALL ON trazex.v_demo_expedientes,trazex.v_demo_requisitos FROM PUBLIC;
GRANT SELECT ON trazex.v_demo_expedientes,trazex.v_demo_requisitos TO trazex_app;
COMMIT;
