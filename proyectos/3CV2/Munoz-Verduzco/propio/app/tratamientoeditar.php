<?php
require_once 'seguridad.php';
require_once 'conexion.php';
function h($v) { return htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8'); }

function parsear_cita($v) {
    if (!preg_match('/^(\d+)-(\d+)$/', (string) $v, $m)) { return null; }
    return [(int) $m[1], (int) $m[2]];
}

$codigo_tratamiento = 0;
$descripcion = $fecha_tratamiento = $fecha_vencimiento = $cita = "";

// 2. Procesar los cambios (POST)
if ($_SERVER["REQUEST_METHOD"] === "POST") {
    verificar_csrf();

    $codigo_tratamiento = (int) ($_POST['codigo_tratamiento'] ?? 0);
    $descripcion       = mb_substr(trim($_POST['descripcion'] ?? ''), 0, 500);
    $fecha_tratamiento = trim($_POST['fecha_tratamiento'] ?? '');
    $fecha_vencimiento = trim($_POST['fecha_vencimiento'] ?? '');
    $cita              = $_POST['cita'] ?? '';

    $par   = parsear_cita($cita);
    $error = '';
    if ($descripcion === '')                  { $error = 'La descripción no puede estar vacía.'; }
    elseif ($par === null)                    { $error = 'Selecciona una cita.'; }
    elseif ($fecha_tratamiento === '')        { $error = 'La fecha del tratamiento es obligatoria.'; }
    elseif ($fecha_vencimiento !== '' && $fecha_vencimiento < $fecha_tratamiento) {
        $error = 'El vencimiento no puede ser anterior a la fecha del tratamiento.';
    }

    if ($error === '') {
        $venc = ($fecha_vencimiento === '') ? null : $fecha_vencimiento;

        $sql = "UPDATE tratamiento
                SET descripcion = $1, fecha_tratamiento = $2, fecha_vencimiento = $3,
                    codigo_mascota = $4, codigo_cita = $5
                WHERE codigo_tratamiento = $6";
        $params = [$descripcion, $fecha_tratamiento, $venc, $par[0], $par[1], $codigo_tratamiento];
        $resultado = pg_query_params($conexion, $sql, $params);

        if ($resultado && pg_affected_rows($resultado) > 0) {
            echo "<script>
                    alert('Tratamiento actualizado correctamente.');
                    window.location.href = 'tratamientos.php';
                  </script>";
            exit();
        }
        error_log("id=$codigo_tratamiento error=" . pg_last_error($conexion));
        $error = 'No se pudo actualizar el tratamiento.';
    }
    echo "<script>alert(" . json_encode($error) . ");</script>";
} elseif (isset($_GET['id'])) 
{
    $codigo_tratamiento = (int) $_GET['id'];

    $result = pg_query_params($conexion, 'SELECT * FROM tratamiento WHERE codigo_tratamiento = $1', [$codigo_tratamiento]);

    if ($result) {
        $descripcion       = $row['descripcion'];
        $fecha_tratamiento = $row['fecha_tratamiento'];
        $fecha_vencimiento = $row['fecha_vencimiento'];
        $cita              = (int) $row['codigo_mascota'] . '-' . (int) $row['codigo_cita'];
    } else {
        echo "<script>
                alert('No se encontró el tratamiento.');
                window.location.href = 'tratamientos.php';
              </script>";
        exit();
    }
} else {
    header('Location: tratamientos.php');
    exit();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Editar Tratamiento</title>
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
      <a href="veterinarios.php">Veterinarios</a>
      <a href="1duenos.php">Dueños</a>
      <a href="tratamientos.php" aria-current="page">Tratamientos</a>
    </nav>
  </aside>

  <main>
    <div class="top">
      <div class="title">
        <h1>Editar Tratamiento #<?= (int) $codigo_tratamiento ?></h1>
        <a href="tratamientos.php" class="btn">Volver a tratamientos</a>
      </div>
    </div>

    <div class="panel">
      <form action="" method="POST" class="form-grid">
        <?php echo campo_csrf(); ?>
        <input type="hidden" name="codigo_tratamiento" value="<?= (int) $codigo_tratamiento ?>">

        <div class="form-group">
          <label>Código Tratamiento</label>
          <input type="number" value="<?= (int) $codigo_tratamiento ?>" disabled style="opacity: 0.7; cursor: not-allowed;">
        </div>

        <div class="form-group full-width">
          <label for="cita">Cita</label>
          <select id="cita" name="cita" required>
            <option value="">Selecciona una cita…</option>
            <?php
              $citas = pg_query($conexion, "SELECT c.codigo_mascota, c.codigo_cita, c.fecha, c.hora, m.nombre
                                            FROM cita c JOIN mascota m ON m.codigo_mascota = c.codigo_mascota
                                            ORDER BY c.fecha DESC, c.hora DESC");
              while ($c = pg_fetch_assoc($citas)) {
                  $valor = (int) $c['codigo_mascota'] . '-' . (int) $c['codigo_cita'];
            ?>
              <option value="<?= $valor ?>" <?= ($cita === $valor) ? 'selected' : '' ?>>
                <?= h($c['nombre']) ?> — <?= h($c['fecha']) ?> <?= h(substr($c['hora'], 0, 5)) ?> (cita #<?= (int) $c['codigo_cita'] ?>)
              </option>
            <?php } ?>
          </select>
        </div>

        <div class="form-group full-width">
          <label for="descripcion">Descripción</label>
          <textarea id="descripcion" name="descripcion" rows="2" maxlength="500" required><?= h($descripcion) ?></textarea>
        </div>

        <div class="form-group">
          <label for="fecha_tratamiento">Fecha del tratamiento</label>
          <input type="date" id="fecha_tratamiento" name="fecha_tratamiento" value="<?= h($fecha_tratamiento) ?>" required>
        </div>

        <div class="form-group">
          <label for="fecha_vencimiento">Vencimiento (opcional)</label>
          <input type="date" id="fecha_vencimiento" name="fecha_vencimiento" value="<?= h($fecha_vencimiento) ?>">
        </div>

        <div class="form-actions">
          <a href="tratamientos.php" class="btn">Cancelar</a>
          <button type="submit" class="btn-primary">Actualizar Cambios</button>
        </div>
      </form>
    </div>
  </main>

</body>
</html>