<?php
require_once 'seguridad.php';
require_once 'conexion.php';

verificar_csrf();

if (isset($_POST['id'])) {
    $id = (int) $_POST['id'];

    $resultado = pg_query_params($conexion, 'DELETE FROM mascota WHERE codigo_mascota = $1', [$id]);

    if ($resultado && pg_affected_rows($resultado) > 0) {
        echo "<script>
                alert('La mascota se eliminó correctamente.');
                window.location.href = 'mascotas.php';
              </script>";
    } else {
        error_log(pg_last_error($conexion));
        echo "<script>
                alert('No se pudo eliminar la mascota.');
                window.location.href = 'mascotas.php';
              </script>";
    }
} else {
    header('Location: mascotas.php');
}
exit;
?>