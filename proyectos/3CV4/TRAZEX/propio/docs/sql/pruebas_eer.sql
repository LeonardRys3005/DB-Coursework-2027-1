-- Ejecutar únicamente en una base de prueba con el esquema y la migración candidata.
-- No conserva registros de prueba; las secuencias identity pueden avanzar.
\set ON_ERROR_STOP on
BEGIN;
SET LOCAL search_path TO trazex, pg_temp;
DO $$
DECLARE
    rg bigint; tf bigint; tp bigint; tg bigint; pol bigint; cl bigint; emp bigint;
    op bigint; rf bigint; rp bigint; rgen bigint; df bigint; dp bigint; dg bigint;
BEGIN
    INSERT INTO regimen_aduanero(clave,nombre) VALUES ('P1TEST','Prueba P1') RETURNING id_regimen INTO rg;
    INSERT INTO tipo_documento(codigo,nombre,categoria_estructural) VALUES ('P1FACT','Factura prueba','FACTURA') RETURNING id_tipo_documento INTO tf;
    INSERT INTO tipo_documento(codigo,nombre,categoria_estructural) VALUES ('P1PED','Pedimento prueba','PEDIMENTO') RETURNING id_tipo_documento INTO tp;
    INSERT INTO tipo_documento(codigo,nombre,categoria_estructural) VALUES ('P1GEN','Genérico prueba','GENERICO') RETURNING id_tipo_documento INTO tg;
    INSERT INTO politica_requisitos(direccion,numero_version,vigente_desde,estado,id_regimen) VALUES ('IMP',1,CURRENT_DATE,'PUBLICADA',rg) RETURNING id_politica INTO pol;
    INSERT INTO regla_requisito(id_politica,num_regla,obligatorio,cantidad_minima,fundamento,id_tipo_documento) VALUES
        (pol,1,true,1,'Prueba',tf),(pol,2,true,1,'Prueba',tp),(pol,3,false,1,'Prueba',tg);
    INSERT INTO cliente(rfc,razon_social) VALUES ('ZZZ991231ZZ9','Cliente ficticio P1') RETURNING id_cliente INTO cl;
    INSERT INTO empleado(numero_empleado,nombre,correo_laboral,puesto) VALUES ('P1TEST','Empleado ficticio','p1-test@example.invalid','Prueba') RETURNING id_empleado INTO emp;
    INSERT INTO operacion(folio,abierta_en,pais_destino,id_cliente,responsable_id_empleado,id_politica) VALUES ('P1-TEST',now(),'MX',cl,emp,pol) RETURNING id_operacion INTO op;
    INSERT INTO requisito_operacion(origen,obligatorio,cantidad_minima,id_operacion,id_tipo_documento) VALUES ('POLITICA',true,1,op,tf) RETURNING id_requisito INTO rf;
    INSERT INTO requisito_operacion(origen,obligatorio,cantidad_minima,id_operacion,id_tipo_documento) VALUES ('POLITICA',true,1,op,tp) RETURNING id_requisito INTO rp;
    INSERT INTO requisito_operacion(origen,obligatorio,cantidad_minima,id_operacion,id_tipo_documento) VALUES ('POLITICA',false,1,op,tg) RETURNING id_requisito INTO rgen;
    INSERT INTO documento(titulo,creado_en,id_requisito) VALUES ('Factura',now(),rf) RETURNING id_documento INTO df;
    INSERT INTO documento(titulo,creado_en,id_requisito) VALUES ('Pedimento',now(),rp) RETURNING id_documento INTO dp;
    INSERT INTO documento(titulo,creado_en,id_requisito) VALUES ('Genérico',now(),rgen) RETURNING id_documento INTO dg;
    INSERT INTO version_documento(id_documento,num_version,nombre_archivo,localizador_privado,hash_sha256,cargada_en) VALUES
        (df,1,'f.pdf','prueba/f',repeat('a',64),now()),
        (dp,1,'p.pdf','prueba/p',repeat('b',64),now()),
        (dg,1,'g.pdf','prueba/g',repeat('c',64),now());
    INSERT INTO factura_comercial VALUES (df,1,'F1',CURRENT_DATE,'Emisor ficticio',10,'MXN');
    INSERT INTO pedimento VALUES (dp,1,'P1','C1',NULL,NULL);
    SET CONSTRAINTS ALL IMMEDIATE;
    RAISE NOTICE 'P1-OK: factura, pedimento y genérico válidos';
    SET CONSTRAINTS ALL DEFERRED;

    BEGIN
        UPDATE tipo_documento SET categoria_estructural='GENERICO' WHERE id_tipo_documento=tf;
        SET CONSTRAINTS ALL IMMEDIATE;
        RAISE EXCEPTION 'FALLO: cambio indirecto de categoría admitido';
    EXCEPTION WHEN check_violation THEN RAISE NOTICE 'P1-OK: cambio indirecto de categoría rechazado'; END;
    BEGIN
        UPDATE documento SET id_requisito=rgen WHERE id_documento=df;
        SET CONSTRAINTS ALL IMMEDIATE;
        RAISE EXCEPTION 'FALLO: cambio indirecto de documento admitido';
    EXCEPTION WHEN check_violation THEN RAISE NOTICE 'P1-OK: cambio indirecto de documento rechazado'; END;
    BEGIN
        INSERT INTO pedimento VALUES (df,1,'P2','C1',NULL,NULL);
        SET CONSTRAINTS ALL IMMEDIATE;
        RAISE EXCEPTION 'FALLO: solapamiento admitido';
    EXCEPTION WHEN check_violation THEN RAISE NOTICE 'P1-OK: solapamiento rechazado'; END;
    BEGIN
        DELETE FROM factura_comercial WHERE id_documento=df AND num_version=1;
        SET CONSTRAINTS ALL IMMEDIATE;
        RAISE EXCEPTION 'FALLO: factura sin subtipo admitida';
    EXCEPTION WHEN check_violation THEN RAISE NOTICE 'P1-OK: factura sin subtipo rechazada'; END;
    BEGIN
        UPDATE regla_requisito SET cantidad_minima=2 WHERE id_politica=pol AND num_regla=1;
        SET CONSTRAINTS ALL IMMEDIATE;
        RAISE EXCEPTION 'FALLO: modificación de regla incompatible admitida';
    EXCEPTION WHEN check_violation THEN RAISE NOTICE 'P1-OK: modificación de regla incompatible rechazada'; END;
    BEGIN
        INSERT INTO operacion(folio,abierta_en,pais_destino,id_cliente,responsable_id_empleado,id_politica) VALUES ('P1-SIN-REQ',now(),'MX',cl,emp,pol);
        SET CONSTRAINTS ALL IMMEDIATE;
        RAISE EXCEPTION 'FALLO: operación sin requisitos admitida';
    EXCEPTION WHEN check_violation THEN RAISE NOTICE 'P1-OK: operación sin requisitos rechazada'; END;
    PERFORM trazex.validar_integridad_eer_global();
END $$;
ROLLBACK;
