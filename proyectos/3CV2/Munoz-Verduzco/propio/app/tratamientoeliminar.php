<?php
require_once 'seguridad.php';
require_once 'conexion.php';

verificar_csrf();

if (isset($_POST['id'])) {
    $id = (int) $_POST['id'];

    $resultado = pg_query_params($conexion, 'DELETE FROM tratamiento WHERE codigo_tratamiento = $1', [$id]);

    if ($resultado && pg_affected_rows($resultado) > 0) {
        echo "<script>
                alert('El tratamiento se eliminó correctamente.');
                window.location.href = 'tratamientos.php';
              </script>";
    } else {
        error_log(pg_last_error($conexion));
        echo "<script>
                alert('No se pudo eliminar el tratamiento.');
                window.location.href = 'tratamientos.php';
              </script>";
    }
} else {
    header('Location: tratamientos.php');
}
exit;
?>