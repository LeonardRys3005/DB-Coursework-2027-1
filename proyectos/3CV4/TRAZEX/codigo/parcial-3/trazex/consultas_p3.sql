\set ON_ERROR_STOP on
\pset pager off
BEGIN READ ONLY;
SET LOCAL search_path=trazex,pg_catalog;
\echo 01 Regimenes distintos en las politicas, por direccion y version
SELECT DISTINCT direccion,numero_version FROM politica_requisitos ORDER BY direccion,numero_version;
\echo 02 Paises destino y estados de expedientes, orden doble
SELECT DISTINCT pais_destino,estado FROM operacion ORDER BY estado,pais_destino;
\echo 03 Clientes de demostracion por patron RFC
SELECT id_cliente,rfc FROM cliente WHERE rfc LIKE 'DEM%' ORDER BY id_cliente;
\echo 04 Partidas de valor unitario en intervalo
SELECT id_operacion,num_partida,valor_unitario FROM partida WHERE valor_unitario BETWEEN 0 AND 1000 ORDER BY id_operacion,num_partida;
\echo 05 Politicas publicadas sin fecha final, direccion admitida
SELECT id_politica,direccion FROM politica_requisitos WHERE direccion IN ('IMP','EXP') AND vigente_hasta IS NULL AND estado='PUBLICADA';
\echo 06 Totales de partidas y valores por moneda
SELECT moneda,COUNT(*) AS partidas,SUM(cantidad*valor_unitario) AS total FROM partida GROUP BY moneda;
\echo 07 Distribucion de cantidades y valores, nulos excluidos por agregados
SELECT AVG(cantidad),MIN(valor_unitario),MAX(valor_unitario),COUNT(fraccion_arancelaria) AS con_fraccion,COUNT(*) AS total FROM partida;
\echo 08 Operaciones agrupadas por estado
SELECT estado,COUNT(*) AS total FROM operacion GROUP BY estado HAVING COUNT(*)>=1;
\echo 09 Requisitos obligatorios por operacion
SELECT id_operacion,COUNT(*) AS total FROM requisito_operacion WHERE obligatorio GROUP BY id_operacion HAVING COUNT(*)>=2;
\echo 10 Partidas por pais con suma positiva
SELECT pais_origen,SUM(cantidad) AS cantidad FROM partida GROUP BY pais_origen HAVING SUM(cantidad)>0;
\echo 11 Reunión interna de clientes y expedientes
SELECT c.rfc,o.folio FROM cliente c JOIN operacion o USING(id_cliente) ORDER BY o.folio;
\echo 12 Reunión externa conserva clientes sin expediente
SELECT c.rfc,o.folio FROM cliente c LEFT JOIN operacion o USING(id_cliente) ORDER BY c.rfc,o.folio;
\echo 13 Autorrelacion de empleados con supervisor, conserva ausencia de supervisor
SELECT e.numero_empleado,s.numero_empleado AS supervisor FROM empleado e LEFT JOIN empleado s ON s.id_empleado=e.supervisor_id_empleado ORDER BY e.numero_empleado;
\echo 14 Reunión de expedientes, clientes, empleados y politicas
SELECT o.folio,c.rfc,e.numero_empleado,p.direccion FROM operacion o JOIN cliente c USING(id_cliente) JOIN empleado e ON o.responsable_id_empleado=e.id_empleado JOIN politica_requisitos p USING(id_politica) ORDER BY o.folio;
\echo 15 Catalogo de paises de operaciones y partidas
SELECT pais_destino AS pais FROM operacion UNION SELECT pais_origen FROM partida ORDER BY pais;
\echo 16 Clientes activos sin expediente, diferencia de conjuntos
SELECT id_cliente FROM cliente WHERE activo EXCEPT SELECT id_cliente FROM operacion ORDER BY id_cliente;
\echo 17 Clientes que tienen expediente en gestion
SELECT rfc FROM cliente WHERE id_cliente IN (SELECT id_cliente FROM operacion WHERE estado='EN_GESTION') ORDER BY rfc;
\echo 18 Partidas de valor unitario superior a algun valor de referencia real
SELECT id_operacion,num_partida FROM partida WHERE valor_unitario>=ANY(SELECT valor_unitario FROM partida WHERE moneda='USD') ORDER BY id_operacion,num_partida;
\echo 19 Partidas de valor unitario mayor o igual a todos los valores de su moneda USD
SELECT id_operacion,num_partida,valor_unitario FROM partida WHERE moneda='USD' AND valor_unitario>=ALL(SELECT valor_unitario FROM partida WHERE moneda='USD') ORDER BY id_operacion,num_partida;
\echo 20 Expedientes con al menos una partida, agregacion derivada
SELECT o.folio,p.n FROM operacion o JOIN (SELECT id_operacion,COUNT(*) AS n FROM partida GROUP BY id_operacion) p USING(id_operacion) ORDER BY o.folio;
\echo 21 Media del avance por estado de expediente
SELECT estado,AVG(avance) FROM (SELECT estado,avance_documental AS avance FROM v_operacion_avance WHERE obligatorios>0) s GROUP BY estado;
\echo 22 Clientes con operaciones, EXISTS correlacionado
SELECT c.rfc FROM cliente c WHERE EXISTS (SELECT 1 FROM operacion o WHERE o.id_cliente=c.id_cliente) ORDER BY c.rfc;
\echo 23 Clientes sin operaciones, NOT EXISTS correlacionado
SELECT c.rfc FROM cliente c WHERE NOT EXISTS (SELECT 1 FROM operacion o WHERE o.id_cliente=c.id_cliente) ORDER BY c.rfc;
\echo 24 Operaciones que tienen requisitos y satisfacen todos los obligatorios, doble NOT EXISTS
SELECT o.folio FROM operacion o WHERE EXISTS (SELECT 1 FROM requisito_operacion r WHERE r.id_operacion=o.id_operacion AND r.obligatorio) AND NOT EXISTS (SELECT 1 FROM v_requisito_avance r WHERE r.id_operacion=o.id_operacion AND r.obligatorio AND NOT r.satisfecho) ORDER BY o.folio;
\echo 25 Conteos de requisitos por expediente mediante CTE
WITH r AS (SELECT id_operacion,COUNT(*) AS n FROM requisito_operacion GROUP BY id_operacion) SELECT o.folio,COALESCE(r.n,0) AS requisitos FROM operacion o LEFT JOIN r USING(id_operacion) ORDER BY o.folio;
\echo 26 Ranking de avance documental con empates
SELECT folio,avance_documental,DENSE_RANK() OVER (ORDER BY avance_documental DESC NULLS LAST) AS rango FROM v_operacion_avance ORDER BY rango,folio;
\echo 27 Valor acumulado por moneda y expediente
SELECT id_operacion,num_partida,moneda,cantidad*valor_unitario AS valor,SUM(cantidad*valor_unitario) OVER (PARTITION BY id_operacion,moneda ORDER BY num_partida ROWS UNBOUNDED PRECEDING) AS acumulado FROM partida ORDER BY id_operacion,moneda,num_partida;
ROLLBACK;
