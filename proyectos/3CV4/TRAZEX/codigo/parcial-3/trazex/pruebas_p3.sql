\set ON_ERROR_STOP on
BEGIN READ ONLY;
SET ROLE trazex_app;
SELECT current_user AS rol, current_database() AS base;
SELECT id_cliente,rfc,razon_social,correo FROM trazex.cliente ORDER BY id_cliente;
SELECT * FROM trazex.v_demo_expedientes ORDER BY folio;
SELECT * FROM trazex.v_demo_requisitos ORDER BY folio,codigo;
DO $$ BEGIN
 IF NOT EXISTS (SELECT 1 FROM trazex.v_demo_expedientes WHERE folio='TRX-DEMO-001' AND obligatorios=3 AND satisfechos=0 AND avance_documental=0) THEN RAISE EXCEPTION 'Fixture documental inesperado'; END IF;
 IF (SELECT count(*) FROM trazex.v_demo_requisitos WHERE folio='TRX-DEMO-001')<>3 THEN RAISE EXCEPTION 'Requisitos esperados ausentes'; END IF;
 IF has_table_privilege(current_user,'trazex.cliente','INSERT') OR has_table_privilege(current_user,'trazex.operacion','SELECT') OR has_table_privilege(current_user,'trazex.v_demo_expedientes','UPDATE') THEN RAISE EXCEPTION 'Permiso excesivo'; END IF;
 IF NOT has_function_privilege(current_user,'trazex.registrar_cliente(text,text,text)','EXECUTE') THEN RAISE EXCEPTION 'Falta permiso de registro'; END IF;
 RAISE NOTICE 'P3: reporte documental y permisos correctos';
END $$;
ROLLBACK;
