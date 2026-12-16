-- =====================================================================
-- 05-datos.sql · Carga inicial desde los CSV (los mismos de la Práctica 4)
-- Se ejecuta UNA sola vez, al crear la base vacía. Los CSV están montados
-- en /datos/csv (ver docker-compose.yml). Orden: primero las tablas de las
-- que dependen las demás (por las llaves foráneas).
-- =====================================================================
\set ON_ERROR_STOP on

\copy dueno (codigo_dueno,nombre,apellidos,correo,telefono,direccion) FROM '/datos/csv/dueno.csv' WITH (FORMAT csv, HEADER true)
\copy veterinario (codigo_veterinario,nombre,apellidos,num_certificado,es_dermatologo,num_pacientes,es_cirujano,num_cirugias) FROM '/datos/csv/veterinario.csv' WITH (FORMAT csv, HEADER true)
\copy mascota (codigo_mascota,nombre,especie,raza,edad,sexo,notas,color_pelaje,peso_ideal,codigo_dueno) FROM '/datos/csv/mascota.csv' WITH (FORMAT csv, HEADER true)
\copy cita (codigo_mascota,codigo_cita,fecha,hora,notas,diagnostico,codigo_veterinario) FROM '/datos/csv/cita.csv' WITH (FORMAT csv, HEADER true)
\copy tratamiento (codigo_tratamiento,descripcion,fecha_tratamiento,fecha_vencimiento,codigo_mascota,codigo_cita) FROM '/datos/csv/tratamiento.csv' WITH (FORMAT csv, HEADER true)

SELECT 'dueno' AS tabla, count(*) FROM dueno
UNION ALL SELECT 'veterinario', count(*) FROM veterinario
UNION ALL SELECT 'mascota', count(*) FROM mascota
UNION ALL SELECT 'cita', count(*) FROM cita
UNION ALL SELECT 'tratamiento', count(*) FROM tratamiento;
