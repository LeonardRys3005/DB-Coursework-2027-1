<?php 
require_once 'seguridad.php';
require_once 'conexion.php'; 

$codigo_cita_og = "";
$codigo_mascota_og = "";

$codigo_cita = "";
$codigo_mascota = "";
$codigo_veterinario = "";
$fecha = "";
$hora = "";
$notas = "";
$diagnostico = "";

// 2. Procesar la actualización
if ($_SERVER["REQUEST_METHOD"] === "POST") 
{
    verificar_csrf();

    $codigo_cita_og     = (int) ($_POST['codigo_cita_og'] ?? 0);
    $codigo_mascota_og  = (int) ($_POST['codigo_mascota_og'] ?? 0);

    $codigo_cita_nv     = (int) ($_POST['codigo_cita'] ?? 0);
    $codigo_mascota_nv  = (int) ($_POST['codigo_mascota'] ?? 0);
    $codigo_veterinario = (int) ($_POST['codigo_veterinario'] ?? 0);
    $fecha              = trim($_POST['fecha'] ?? '');
    $hora               = trim($_POST['hora'] ?? '');
    $notas              = mb_substr(trim($_POST['notas'] ?? ''), 0, 500);
    $diagnostico        = mb_substr(trim($_POST['diagnostico'] ?? ''), 0, 500);

    if ($notas === '')       { $notas = null; }
    if ($diagnostico === '') { $diagnostico = null; }

    $sql = "UPDATE cita 
            SET codigo_cita = $1, codigo_mascota = $2, codigo_veterinario = $3, fecha = $4, hora = $5, notas = $6, diagnostico = $7 
            WHERE codigo_cita = $8 AND codigo_mascota = $9";
            
    $params = 
    [
        $codigo_cita_nv, 
        $codigo_mascota_nv, 
        $codigo_veterinario, 
        $fecha, 
        $hora, 
        $notas, 
        $diagnostico, 
        $codigo_cita_og,
        $codigo_mascota_og
    ];

    $resultado = pg_query_params($conexion, $sql, $params);

    if ($resultado) 
    {
        echo "<script>
                alert('Cita actualizada correctamente.');
                window.location.href = 'index.php';
              </script>";
        exit();
    } else {
        echo "<script>
                alert('Error al actualizar la cita.');
                window.location.href = 'index.php';
              </script>";
        exit();
    }
}

// 1. Obtener la cita por la clave compuesta
if (isset($_GET['cd_cita']) && isset($_GET['cd_mascota'])) 
{
    $codigo_cita_og = (int) $_GET['cd_cita'];
    $codigo_mascota_og = (int) $_GET['cd_mascota'];

    $codigo_cita    = $codigo_cita_og;
    $codigo_mascota = $codigo_mascota_og;
    
    $sql = "SELECT * FROM cita WHERE codigo_cita = $1 AND codigo_mascota = $2";
    $result = pg_query_params($conexion, $sql, [$codigo_cita_og, $codigo_mascota_og]);

    if ($result && $row = pg_fetch_assoc($result)) 
    {
        $codigo_veterinario = $row['codigo_veterinario'];
        $fecha              = $row['fecha'];
        $hora               = $row['hora'];
        $notas              = $row['notas'] ?? '';
        $diagnostico        = $row['diagnostico'] ?? '';
    } 
    else 
    {
        echo "<script>
                alert('No se encontró ninguna cita con ese código.');
                window.location.href = 'index.php';
              </script>";
        exit();
    }
} else {
    header('Location: index.php');
    exit();
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Editar Cita</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,600;12..96,800&family=Public+Sans:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body>

  <!-- Barra Lateral -->
  <aside>
    <a class="brand" href="index.php" style="text-decoration:none; align-self:flex-start;">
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
      <a href="index.php" aria-current="page">Agenda</a>
      <a href="mascotas.php">Mascotas</a>
      <a href="veterinarios.php">Veterinarios</a>
      <a href="1duenos.php">Dueños</a>
      <a href="tratamientos.php">Tratamientos</a>
    </nav>
  </aside>

  <!-- Área Principal -->
  <main>
    <div class="top">
      <div class="title">
        <h1>Editar Cita #<?php echo htmlspecialchars((string)$codigo_cita, ENT_QUOTES, 'UTF-8'); ?></h1>
        <a href="index.php" class="btn">Volver a la agenda</a>
      </div>
    </div>

    <div class="panel">
      <form action="" method="POST" class="form-grid">
        <?php echo campo_csrf(); ?>
        <input type="hidden" name="codigo_cita_og" value="<?= (int) $codigo_cita_og ?>">
        <input type="hidden" name="codigo_mascota_og" value="<?= (int) $codigo_mascota_og ?>">
        
        <div class="form-group">
        <label for="codigo_cita">Código Cita</label>
        <input type="number" id="codigo_cita" name="codigo_cita" value="<?php echo htmlspecialchars((string)$codigo_cita, ENT_QUOTES, 'UTF-8'); ?>" required>
        </div>

        <div class="form-group">
        <label for="codigo_mascota">Mascota</label>
        <select id="codigo_mascota" name="codigo_mascota" required>
          <?php
            $r = pg_query($conexion, "SELECT codigo_mascota, nombre FROM mascota ORDER BY nombre, codigo_mascota");
            while ($m = pg_fetch_assoc($r)) {
          ?>
            <option value="<?= (int) $m['codigo_mascota'] ?>" <?= ((int) $m['codigo_mascota'] === (int) $codigo_mascota) ? 'selected' : '' ?>>
              <?= htmlspecialchars($m['nombre'], ENT_QUOTES, 'UTF-8') ?> (#<?= (int) $m['codigo_mascota'] ?>)
            </option>
          <?php } ?>
        </select>
        </div>
  
        <div class="form-group">
          <label for="codigo_veterinario">Veterinario</label>
          <select id="codigo_veterinario" name="codigo_veterinario" required>
            <?php
              $r = pg_query($conexion, "SELECT codigo_veterinario, nombre, apellidos FROM veterinario ORDER BY nombre, apellidos");
              while ($v = pg_fetch_assoc($r)) {
            ?>
              <option value="<?= (int) $v['codigo_veterinario'] ?>" <?= ((int) $v['codigo_veterinario'] === (int) $codigo_veterinario) ? 'selected' : '' ?>>
                <?= htmlspecialchars($v['nombre'] . ' ' . $v['apellidos'], ENT_QUOTES, 'UTF-8') ?>
              </option>
            <?php } ?>
          </select>
        </div>

        <div class="form-group">
          <label for="fecha">Fecha</label>
          <input type="date" id="fecha" name="fecha" value="<?php echo htmlspecialchars((string)$fecha, ENT_QUOTES, 'UTF-8'); ?>" required>
        </div>

        <div class="form-group">
          <label for="hora">Hora</label>
          <input type="time" id="hora" name="hora" value="<?php echo htmlspecialchars((string)$hora, ENT_QUOTES, 'UTF-8'); ?>" required>
        </div>

        <div class="form-group full-width">
          <label for="notas">Notas</label>
          <textarea id="notas" name="notas" rows="2" maxlength="500"><?php echo htmlspecialchars((string)$notas, ENT_QUOTES, 'UTF-8'); ?></textarea>
        </div>

        <div class="form-group full-width">
          <label for="diagnostico">Diagnóstico</label>
          <textarea id="diagnostico" name="diagnostico" rows="2" maxlength="500"><?php echo htmlspecialchars((string)$diagnostico, ENT_QUOTES, 'UTF-8'); ?></textarea>
        </div>

        <div class="form-actions">
          <a href="index.php" class="btn">Cancelar</a>
          <button type="submit" class="btn-primary">Actualizar Cambios</button>
        </div>
      </form>
    </div>
  </main> 

</body>
</html>