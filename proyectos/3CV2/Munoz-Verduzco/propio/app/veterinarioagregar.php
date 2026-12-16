<?php
require_once 'seguridad.php';
require_once 'conexion.php';
function h($v) { return htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8'); }

$nombre = $apellidos = $num_certificado = $num_pacientes = $num_cirugias = '';
$es_dermatologo = $es_cirujano = false;

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['submit'])) {
    verificar_csrf();

    $nombre          = mb_substr(trim($_POST['nombre'] ?? ''), 0, 100);
    $apellidos       = mb_substr(trim($_POST['apellidos'] ?? ''), 0, 100);
    $num_certificado = mb_substr(trim($_POST['num_certificado'] ?? ''), 0, 50);
    $es_dermatologo  = isset($_POST['es_dermatologo']);
    $es_cirujano     = isset($_POST['es_cirujano']);
    $num_pacientes   = trim($_POST['num_pacientes'] ?? '');
    $num_cirugias    = trim($_POST['num_cirugias'] ?? '');

    if ($nombre === '' || $apellidos === '' || $num_certificado === '') {
        echo "<script>alert('Nombre, apellidos y número de certificado son obligatorios.');</script>";
    } else {
        $pacientes = ($es_dermatologo && $num_pacientes !== '') ? (int) $num_pacientes : null;
        $cirugias  = ($es_cirujano    && $num_cirugias  !== '') ? (int) $num_cirugias  : null;

        $sql = "INSERT INTO veterinario (codigo_veterinario, nombre, apellidos, num_certificado, es_dermatologo, num_pacientes, es_cirujano, num_cirugias)
                VALUES ((SELECT COALESCE(MAX(codigo_veterinario), 0) + 1 FROM veterinario), $1, $2, $3, $4, $5, $6, $7)";

        $params = [$nombre, $apellidos, $num_certificado, $es_dermatologo ? 't' : 'f', $pacientes, $es_cirujano ? 't' : 'f', $cirugias];
        $resultado = pg_query_params($conexion, $sql, $params);

        if ($resultado) {
            echo "<script>
                    alert('Veterinario registrado correctamente');
                    window.location.href = 'veterinarios.php';
                  </script>";
            exit;
        } else {
            $err = pg_last_error($conexion);
            error_log($err);
            $msg = (strpos($err, 'num_certificado') !== false)
                ? 'Ya existe un veterinario con ese número de certificado.'
                : 'No se pudo registrar al veterinario.';
            echo "<script>alert(" . json_encode($msg) . ");</script>";
        }
    }
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Nuevo Veterinario</title>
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
        <h1>Registrar Nuevo Veterinario</h1>
        <a href="veterinarios.php" class="btn">Volver a veterinarios</a>
      </div>
    </div>

    <div class="panel">
      <form action="" method="POST" class="form-grid">
        <?php echo campo_csrf(); ?>
        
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
          <input type="text" id="num_certificado" name="num_certificado" maxlength="50" value="<?= h($num_certificado) ?>" required placeholder="Ej. CED-1000037">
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
          <button type="submit" name="submit" class="btn-primary">Guardar Veterinario</button>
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