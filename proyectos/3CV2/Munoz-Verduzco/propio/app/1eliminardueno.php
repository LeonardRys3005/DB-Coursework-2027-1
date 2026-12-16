<?php
require_once 'seguridad.php';
require_once 'conexion.php';

verificar_csrf();

if (isset($_POST['id'])) 
{
    $id = (int) $_POST['id'];

    $resultado = pg_query_params($conexion, 'DELETE FROM dueno WHERE codigo_dueno = $1', [$id]);

    if ($resultado) 
    {
        echo "<script>
                alert('Los datos se eliminaron correctamente de la base de datos');
                window.location.href = '1duenos.php';
              </script>";
    } 
    else 
    {
        echo "<script>
                alert('Hubo un error al eliminar (verifica que el dueño no tenga mascotas registradas)');
                window.location.href = '1duenos.php';
              </script>";
    }
} 
else 
{
    header('Location: 1duenos.php');
}
exit;
?>