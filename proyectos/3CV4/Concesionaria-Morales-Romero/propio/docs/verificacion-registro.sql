\echo '1. Conexión con la base de datos'
SELECT current_database() AS base, current_user AS usuario, version() AS version, now() AS fecha_servidor;

\echo '2. Tablas y registros del esquema público'
SELECT count(*) AS tablas FROM information_schema.tables WHERE table_schema = 'public' AND table_type = 'BASE TABLE';
SELECT count(*) AS clientes_registrados FROM cliente;

\echo '3. Registro de prueba, buscado por su correo único'
SELECT idcliente, nombre, apellidopaterno, apellidomaterno, correo, calle, numero, colonia, codigopostal, alcaldiamunicipio, estadocliente
FROM cliente
WHERE correo = 'prueba.parcial2@example.com';

\echo '4. El mismo registro con su teléfono y comprobación de unicidad'
SELECT c.idcliente, c.correo, t.telefono
FROM cliente c
LEFT JOIN telefonocliente t ON t.idcliente = c.idcliente
WHERE c.correo = 'prueba.parcial2@example.com';
SELECT count(*) AS registros_con_ese_correo FROM cliente WHERE correo = 'prueba.parcial2@example.com';