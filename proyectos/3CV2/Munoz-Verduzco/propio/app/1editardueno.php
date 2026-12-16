<?php 
require_once 'seguridad.php';
require_once 'conexion.php'; 

$codigo_dueno = 0;
$nombre = "";
$apellidos = "";
$telefono = "";
$correo = "";
$direccion = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") 
{
    verificar_csrf();

    $codigo_dueno = (int) ($_POST['codigo_dueno'] ?? 0);
    $nombre       = mb_substr(trim($_POST['nombre'] ?? ''), 0, 100);
    $apellidos    = mb_substr(trim($_POST['apellidos'] ?? ''), 0, 100);
    $telefono     = mb_substr(trim($_POST['telefono'] ?? ''), 0, 20);
    $correo       = mb_substr(trim($_POST['correo'] ?? ''), 0, 100);
    $direccion    = mb_substr(trim($_POST['direccion'] ?? ''), 0, 250);

    if ($codigo_dueno <= 0 || $nombre === '' || $apellidos === '' || $telefono === '') {
        echo "<script>alert('Datos inválidos.'); window.location.href = '1duenos.php';</script>";
        exit();
    }

    $sql = "UPDATE dueno 
            SET nombre = $1, apellidos = $2, telefono = $3, correo = $4, direccion = $5 
            WHERE codigo_dueno = $6";
            
    $params = [$nombre, $apellidos, $telefono, $correo, $direccion, $codigo_dueno];
    $resultado = pg_query_params($conexion, $sql, $params);

    if ($resultado) {
        echo "<script>
                alert('Datos actualizados correctamente.');
                window.location.href = '1duenos.php';
              </script>";
    } else {
        echo "<script>
                alert('Error al actualizar los datos.');
                window.location.href = '1duenos.php';
              </script>";
    }
    exit();
}

if (isset($_GET['id'])) {
    $codigo_dueno = (int) $_GET['id'];
    
    $sql = "SELECT * FROM dueno WHERE codigo_dueno = $1";
    $result = pg_query_params($conexion, $sql, [$codigo_dueno]);

    if ($result && $row = pg_fetch_assoc($result)) 
    {
        $nombre    = $row['nombre'];
        $apellidos = $row['apellidos'];
        $telefono  = $row['telefono'];
        $correo    = $row['correo'];
        $direccion = $row['direccion'];
    } else {
        echo "<script>
                alert('No se encontró ningún dueño con ese código.');
                window.location.href = '1duenos.php';
              </script>";
        exit();
    }
} else {
    header('Location: 1duenos.php');
    exit();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Editar Dueño</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,600;12..96,800&family=Public+Sans:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body>

  <aside>
    <a class="brand" href="1duenos.php" style="text-decoration:none; align-self:flex-start;">
      <svg viewBox="0 0 40 40" aria-hidden="true">
        <circle cx="20" cy="20" r="20" fill="#f2b84b"/>
        <g fill="#0f3d3e">
          <ellipse cx="13" cy="15" rx="3" ry="4"/>
          <ellipse cx="27" cy="15" rx="3" ry="4"/>
          <ellipse cx="8.5" cy="23" rx="2.6" ry="3.4"/>
          <ellipse cx="31.5" cy="23" rx="2.6" ry="3.4"/>
          <path d="M20 20c-5 0-9 4-9 8 0 3 2.5 4.5 5 4.5 1.6 0 2.8-.7 4-.7s2.4.7 4 .7c2.5 0 5-1.5 5-4.5 0-4-4-8-9-8z"/>
        </g>
      </svg>
      Clínica Veterinaria
    </a>
    <nav aria-label="Secciones del sistema">
      <a href="index.php">Agenda</a>
      <a href="mascotas.php">Mascotas</a>
      <a href="veterinarios.php">Veterinarios</a>
      <a href="1duenos.php" aria-current="page">Dueños</a>
      <a href="tratamientos.php">Tratamientos</a>
    </nav>
  </aside>

  <main>
    <div class="top">
      <div class="title">
        <h1>Editar Dueño #<?php echo $codigo_dueno; ?></h1>
        <a href="1duenos.php" class="btn">Volver a la tabla</a>
      </div>
    </div>

    <div class="panel">
      <form action="" method="POST" class="form-grid">
        <?php echo campo_csrf(); ?>
        <input type="hidden" name="codigo_dueno" value="<?php echo $codigo_dueno; ?>">

        <div class="form-group full-width">
          <label>Código / ID de Dueño</label>
          <input type="text" value="<?php echo $codigo_dueno; ?>" disabled style="opacity: 0.7; cursor: not-allowed;">
        </div>

        <div class="form-group">
          <label for="nombre">Nombre</label>
          <input type="text" id="nombre" name="nombre" maxlength="100" value="<?php echo htmlspecialchars($nombre ?? '', ENT_QUOTES, 'UTF-8'); ?>" required>
        </div>

        <div class="form-group">
          <label for="apellidos">Apellidos</label>
          <input type="text" id="apellidos" name="apellidos" maxlength="100" value="<?php echo htmlspecialchars($apellidos ?? '', ENT_QUOTES, 'UTF-8'); ?>" required>
        </div>

        <div class="form-group">
          <label for="telefono">Teléfono</label>
          <input type="tel" id="telefono" name="telefono" maxlength="20" value="<?php echo htmlspecialchars($telefono ?? '', ENT_QUOTES, 'UTF-8'); ?>" required>
        </div>

        <div class="form-group">
          <label for="correo">Correo Electrónico</label>
          <input type="email" id="correo" name="correo" maxlength="100" value="<?php echo htmlspecialchars($correo ?? '', ENT_QUOTES, 'UTF-8'); ?>">
        </div>

        <div class="form-group full-width">
          <label for="direccion">Dirección</label>
          <textarea id="direccion" name="direccion" rows="3" maxlength="250"><?php echo htmlspecialchars($direccion ?? '', ENT_QUOTES, 'UTF-8'); ?></textarea>
        </div>

        <div class="form-actions">
          <a href="1duenos.php" class="btn">Cancelar</a>
          <button type="submit" class="btn-primary">Actualizar Cambios</button>
        </div>
      </form>
    </div>
  </main> 

</body>
</html>