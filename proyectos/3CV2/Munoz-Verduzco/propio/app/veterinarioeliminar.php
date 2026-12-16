<?php
require_once 'seguridad.php';
require_once 'conexion.php';

verificar_csrf();

if (isset($_POST['id'])) {
    $id = (int)$_POST['id'];

    // cita -> veterinario es RESTRICT: no se puede borrar si tiene citas
    $r = pg_query_params($conexion, 'SELECT COUNT(*) AS n FROM cita WHERE codigo_veterinario = $1', [$id]);
    $citas = (int) pg_fetch_result($r, 0, 'n');

    if ($citas > 0) {
        echo "<script>
                alert('No se puede eliminar: el veterinario tiene " . $citas . " cita(s) asignada(s).');
                window.location.href = 'veterinarios.php';
              </script>";
        exit;
    }

    $resultado = pg_query_params($conexion, 'DELETE FROM veterinario WHERE codigo_veterinario = $1', [$id]);

    if ($resultado && pg_affected_rows($resultado) > 0) {
        echo "<script>
                alert('El veterinario se eliminó correctamente.');
                window.location.href = 'veterinarios.php';
              </script>";
    } else {
        error_log(pg_last_error($conexion));
        echo "<script>
                alert('No se pudo eliminar al veterinario.');
                window.location.href = 'veterinarios.php';
              </script>";
    }
} else {
    header('Location: veterinarios.php');
}
exit;
?>