<?php
// Conexión a PostgreSQL (funciones pg_*). Los datos salen de variables de entorno,
// así la contraseña NO queda escrita en el código ni en el repositorio.
// Dentro de Docker las define docker-compose.yml. Para correr con `php -S` en tu
// equipo, define DB_PASS en la terminal (ver LEEME-docker.md).
date_default_timezone_set('America/Mexico_City');

$db_host = getenv('DB_HOST') ?: 'localhost';
$db_port = getenv('DB_PORT') ?: '5435';
$db_name = getenv('DB_NAME') ?: 'clinica_vet';
$db_user = getenv('DB_USER') ?: 'usr_app';
$db_pass = getenv('DB_PASS') ?: '';

// Comillas simples y barras escapadas, por si la contraseña lleva caracteres raros
$esc = function ($v) { return "'" . addcslashes($v, "'\\") . "'"; };

$conexion = @pg_connect(
    "host=" . $esc($db_host) . " port=" . $esc($db_port) . " dbname=" . $esc($db_name) .
    " user=" . $esc($db_user) . " password=" . $esc($db_pass)
);

if (!$conexion) {
    error_log('No se pudo conectar a PostgreSQL en ' . $db_host . ':' . $db_port);
    http_response_code(500);
    die('No se pudo conectar a la base de datos.');
}
pg_set_client_encoding($conexion, 'UTF8');
