<?php
require_once 'seguridad.php';
require_once 'conexion.php';
function h($v) { return htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8'); }

$codigo_veterinario = 0;
$nombre = $apellidos = $num_certificado = $num_pacientes = $num_cirugias = "";
$es_dermatologo = $es_cirujano = false;

// 2. Procesar los cambios (POST)
if ($_SERVER["REQUEST_METHOD"] === "POST") {
    verificar_csrf();

    $codigo_veterinario = (int) ($_POST['codigo_veterinario'] ?? 0);
    $nombre          = mb_substr(trim($_POST['nombre'] ?? ''), 0, 100);
    $apellidos       = mb_substr(trim($_POST['apellidos'] ?? ''), 0, 100);
    $num_certificado = mb_substr(trim($_POST['num_certificado'] ?? ''), 0, 50);
    $es_dermatologo  = isset($_POST['es_dermatologo']);
    $es_cirujano     = isset($_POST['es_cirujano']);
    $num_pacientes   = trim($_POST['num_pacientes'] ?? '');
    $num_cirugias    = trim($_POST['num_cirugias'] ?? '');

    if ($nombre === '' || $apellidos === '' || $num_certificado === '') {
        echo "<script>alert('Nombre, apellidos y número de certificado son obligatorios.'); window.location.href = 'veterinarios.php';</script>";
        exit();
    }

    $pacientes = ($es_dermatologo && $num_pacientes !== '') ? (int) $num_pacientes : null;
    $cirugias  = ($es_cirujano    && $num_cirugias  !== '') ? (int) $num_cirugias  : null;

    $sql = "UPDATE veterinario
            SET nombre = $1, apellidos = $2, num_certificado = $3,
                es_dermatologo = $4, num_pacientes = $5, es_cirujano = $6, num_cirugias = $7
            WHERE codigo_veterinario = $8";

    $params = [$nombre, $apellidos, $num_certificado, $es_dermatologo ? 't' : 'f', $pacientes, $es_cirujano ? 't' : 'f', $cirugias, $codigo_veterinario];
    $resultado = pg_query_params($conexion, $sql, $params);

    if ($resultado && pg_affected_rows($resultado) > 0) {
        echo "<script>
                alert('Veterinario actualizado correctamente.');
                window.location.href = 'veterinarios.php';
              </script>";
        exit();
    } else {
        $err = pg_last_error($conexion);
        error_log("id=$codigo_veterinario error=" . $err);
        $msg = (strpos($err, 'num_certificado') !== false)
            ? 'Ya existe otro veterinario con ese número de certificado.'
            : 'No se pudo actualizar al veterinario.';
        echo "<script>alert(" . json_encode($msg) . ");</script>";
    }
} elseif (isset($_GET['id'])) {
    $codigo_veterinario = (int) $_GET['id'];

    $result = pg_query_params($conexion, 'SELECT * FROM veterinario WHERE codigo_veterinario = $1', [$codigo_veterinario]);

    if ($result) {
        $nombre          = $row['nombre'];
        $apellidos       = $row['apellidos'];
        $num_certificado = $row['num_certificado'];
        $es_dermatologo  = ($row['es_dermatologo'] === 't');
        $num_pacientes   = $row['num_pacientes'];
        $es_cirujano     = ($row['es_cirujano'] === 't');
        $num_cirugias    = $row['num_cirugias'];
    } else {
        echo "<script>
                alert('No se encontró al veterinario.');
                window.location.href = 'veterinarios.php';
              </script>";
        exit();
    }
} else {
    header('Location: veterinarios.php');
    exit();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Editar Veterinario</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,600;12..96,800&family=Public+Sans:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="estilos/estilos.css">
</head>
<body>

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
      <a href="index.php">Agenda</a>
      <a href="mascotas.php">Mascotas</a>
      <a href="veterinarios.php" aria-current="page">Veterinarios</a>
      <a href="1duenos.php">Dueños</a>
      <a href="tratamientos.php">Tratamientos</a>
    </nav>
  </aside>

  <main>
    <div class="top">
      <div class="title">
        <h1>Editar Veterinario #<?= (int) $codigo_veterinario ?></h1>
        <a href="veterinarios.php" class="btn">Volver a veterinarios</a>
      </div>
    </div>

    <div class="panel">
      <form action="" method="POST" class="form-grid">
        <?php echo campo_csrf(); ?>
        <input type="hidden" name="codigo_veterinario" value="<?= (int) $codigo_veterinario ?>">

        <div class="form-group">
          <label>Código Veterinario</label>
          <input type="number" value="<?= (int) $codigo_veterinario ?>" disabled style="opacity: 0.7; cursor: not-allowed;">
        </div>

        <div class="form-group">
          <label for="nombre">Nombre</label>
          <input type="text" id="nombre" name="nombre" maxlength="100" value="<?= h($nombre) ?>" required>
        </div>

        <div class="form-group">
          <label for="apellidos">Apellidos</label>
          <input type="text" id="apellidos" name="apellidos" maxlength="100" value="<?= h($apellidos) ?>" required>
        </div>

        <div class="form-group">
          <label for="num_certificado">Número de certificado</label>
          <input type="text" id="num_certificado" name="num_certificado" maxlength="50" value="<?= h($num_certificado) ?>" required>
        </div>

        <div class="form-group">
          <label><input type="checkbox" id="es_dermatologo" name="es_dermatologo" <?= $es_dermatologo ? 'checked' : '' ?>> Es dermatólogo</label>
          <input type="number" min="0" id="num_pacientes" name="num_pacientes" value="<?= h($num_pacientes) ?>" placeholder="Número de pacientes">
        </div>

        <div class="form-group">
          <label><input type="checkbox" id="es_cirujano" name="es_cirujano" <?= $es_cirujano ? 'checked' : '' ?>> Es cirujano</label>
          <input type="number" min="0" id="num_cirugias" name="num_cirugias" value="<?= h($num_cirugias) ?>" placeholder="Número de cirugías">
        </div>

        <div class="form-actions">
          <a href="veterinarios.php" class="btn">Cancelar</a>
          <button type="submit" class="btn-primary">Actualizar Cambios</button>
        </div>
      </form>
    </div>
  </main>

  <script>
    function enlazar(casilla, campo) {
      var c = document.getElementById(casilla), n = document.getElementById(campo);
      function actualizar() { n.disabled = !c.checked; }
      c.addEventListener('change', actualizar);
      actualizar();
    }
    enlazar('es_dermatologo', 'num_pacientes');
    enlazar('es_cirujano', 'num_cirugias');
  </script>

</body>
</html>