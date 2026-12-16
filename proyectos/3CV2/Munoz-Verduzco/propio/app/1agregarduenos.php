<?php
require_once 'seguridad.php';
require_once 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['submit'])) 
{
    verificar_csrf();

    $coddueno  = (int)$_POST['codigo_dueno'];
    $nomdueno  = mb_substr(trim($_POST['nombre'] ?? ''), 0, 100);
    $apdueno   = mb_substr(trim($_POST['apellidos'] ?? ''), 0, 100);
    $telefono  = mb_substr(trim($_POST['telefono'] ?? ''), 0, 20);
    $correo    = mb_substr(trim($_POST['correo'] ?? ''), 0, 100);
    $direccion = mb_substr(trim($_POST['direccion'] ?? ''), 0, 250);

    if ($coddueno <= 0 || $nomdueno === '' || $apdueno === '' || $telefono === '') 
    {
        echo "<script>alert('Datos inválidos o incompletos.'); window.location.href = '1agregarduenos.php';</script>";
        exit;
    }

    $sql = "INSERT INTO dueno (codigo_dueno, nombre, apellidos, telefono, correo, direccion)
            VALUES ($1, $2, $3, $4, $5, $6)";

    $params = [$coddueno, $nomdueno, $apdueno, $telefono, $correo, $direccion];
    $resultado = pg_query_params($conexion, $sql, $params);

    if ($resultado) 
    {
        echo "<script>
                alert('Dueño agregado correctamente');
                window.location.href = '1duenos.php';
              </script>";
    } 
    else 
    {
        echo "<script>
                alert('Error al agregar el dueño (verifica que el código no esté repetido)');
                window.location.href = '1duenos.php';
              </script>";
    }
    exit;
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Nuevo Dueño</title>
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
        <h1>Registrar Nuevo Dueño</h1>
        <a href="1duenos.php" class="btn">Volver a la tabla</a>
      </div>
    </div>
    <div class="panel">
      <form action="" method="POST" class="form-grid">
        <?php echo campo_csrf(); ?>
        
        <div class="form-group full-width">
          <label for="codigo_dueno">Código / ID de Dueño</label>
          <input type="number" id="codigo_dueno" name="codigo_dueno" min="1" required placeholder="Ej. 1">
        </div>

        <div class="form-group">
          <label for="nombre">Nombre</label>
          <input type="text" id="nombre" name="nombre" maxlength="100" required placeholder="Ej. María">
        </div>

        <div class="form-group">
          <label for="apellidos">Apellidos</label>
          <input type="text" id="apellidos" name="apellidos" maxlength="100" required placeholder="Ej. Pérez">
        </div>

        <div class="form-group">
          <label for="telefono">Teléfono</label>
          <input type="tel" id="telefono" name="telefono" maxlength="20" required placeholder="Ej. 555-1234">
        </div>

        <div class="form-group">
          <label for="correo">Correo Electrónico</label>
          <input type="email" id="correo" name="correo" maxlength="100" placeholder="ejemplo@correo.com">
        </div>

        <div class="form-group full-width">
          <label for="direccion">Dirección</label>
          <textarea id="direccion" name="direccion" rows="3" maxlength="250" placeholder="Dirección completa..."></textarea>
        </div>

        <div class="form-actions">
          <a href="1duenos.php" class="btn">Cancelar</a>
          <button type="submit" name="submit" class="btn-primary">Guardar Dueño</button>
        </div>
      </form>
    </div>
  </main> 

</body>
</html>