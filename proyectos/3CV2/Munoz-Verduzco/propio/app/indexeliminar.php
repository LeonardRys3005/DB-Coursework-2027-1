<?php
require_once 'seguridad.php';
require_once 'conexion.php';

verificar_csrf();

if (isset($_POST['cd_cita']) && isset($_POST['cd_mascota'])) {
    $id = (int) $_POST['cd_cita'];
    $mascota = (int) $_POST['cd_mascota'];

    $sql = 'DELETE FROM cita WHERE codigo_cita = $1 AND codigo_mascota = $2';
    $resultado = pg_query_params($conexion, $sql, [$id, $mascota]);

    if ($resultado) {
        echo "<script>
                alert('La cita se eliminó correctamente.');
                window.location.href = 'index.php';
              </script>";
    } else {
        echo "<script>
                alert('Hubo un error al eliminar la cita.');
                window.location.href = 'index.php';
              </script>";
    }
} else {
    header('Location: index.php');
}
exit;
?>