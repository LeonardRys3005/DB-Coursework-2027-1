-- PostgreSQL 16 · Ejecutar en la base que recibió el registro de prueba.
-- Cambiar el 2 por el código que muestra la confirmación de la nueva alta.
-- Devuelve la clave, los datos ficticios mínimos y cuántos teléfonos se guardaron.
SELECT c.cod_cliente, c.nombre, c.ap_paterno, c.correo,
       count(t.telefono) AS telefonos
FROM cliente AS c
LEFT JOIN cliente_telefono AS t ON t.cod_cliente = c.cod_cliente
WHERE c.cod_cliente = 2
GROUP BY c.cod_cliente, c.nombre, c.ap_paterno, c.correo;

-- La captura del segundo parcial usó el correo UNIQUE como clave alterna.
-- SELECT cod_cliente, nombre, ap_paterno, correo
-- FROM cliente WHERE correo = 'carlos.demo01@example.com';
