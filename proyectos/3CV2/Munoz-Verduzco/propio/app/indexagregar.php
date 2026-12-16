<?php
require_once 'seguridad.php';
require_once 'conexion.php';
function h($v) { return htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8'); }

$codigo_mascota     = '';
$codigo_veterinario = '';
$fecha              = '';
$hora               = '';
$notas              = '';
$diagnostico        = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['submit'])) {
    verificar_csrf();

    $codigo_mascota     = (int) ($_POST['codigo_mascota'] ?? 0);
    $codigo_veterinario = (int) ($_POST['codigo_veterinario'] ?? 0);
    $fecha              = trim($_POST['fecha'] ?? '');
    $hora               = trim($_POST['hora'] ?? '');
    $notas              = mb_substr(trim($_POST['notas'] ?? ''), 0, 500);
    $diagnostico        = mb_substr(trim($_POST['diagnostico'] ?? ''), 0, 500);

    $notas_bd       = ($notas === '') ? null : $notas;
    $diagnostico_bd = ($diagnostico === '') ? null : $diagnostico;

    $error = '';
    if ($codigo_mascota <= 0)          { $error = 'Selecciona una mascota.'; }
    elseif ($codigo_veterinario <= 0)  { $error = 'Selecciona un veterinario.'; }
    elseif ($fecha === '' || $hora === '') { $error = 'La fecha y la hora son obligatorias.'; }
    else {
        $r = pg_query_params($conexion,
            'SELECT 1 FROM cita WHERE codigo_veterinario = $1 AND fecha = $2 AND hora = $3',
            [$codigo_veterinario, $fecha, $hora]);
        if ($r && pg_num_rows($r) > 0) { $error = 'Ese veterinario ya tiene una cita a esa fecha y hora.'; }
    }

    if ($error === '') {
        $sql = "INSERT INTO cita (codigo_cita, codigo_mascota, codigo_veterinario, fecha, hora, notas, diagnostico)
                VALUES ((SELECT COALESCE(MAX(codigo_cita), 0) + 1 FROM cita WHERE codigo_mascota = $1), $1, $2, $3, $4, $5, $6)";
        $params = [$codigo_mascota, $codigo_veterinario, $fecha, $hora, $notas_bd, $diagnostico_bd];
        $resultado = pg_query_params($conexion, $sql, $params);

        if ($resultado) {
            echo "<script>
                    alert('Cita registrada correctamente');
                    window.location.href = 'index.php';
                  </script>";
            exit;
        }
        error_log(pg_last_error($conexion));
        $error = 'No se pudo registrar la cita.';
    }
    echo "<script>alert(" . json_encode($error) . ");</script>";
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Nueva Cita</title>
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
        <h1>Agendar Nueva Cita</h1>
        <a href="index.php" class="btn">Volver a la agenda</a>
      </div>
    </div>

    <div class="panel">
      <form action="" method="POST" class="form-grid">
        <?php echo campo_csrf(); ?>
        
        <div class="form-group">
          <label for="codigo_mascota">Mascota</label>
          <select id="codigo_mascota" name="codigo_mascota" required>
            <option value="">Selecciona una mascota…</option>
            <?php
              $r = pg_query($conexion, "SELECT m.codigo_mascota, m.nombre, d.nombre AS dueno
                                        FROM mascota m LEFT JOIN dueno d ON d.codigo_dueno = m.codigo_dueno
                                        ORDER BY m.nombre, m.codigo_mascota");
              while ($m = pg_fetch_assoc($r)) {
            ?>
              <option value="<?= (int) $m['codigo_mascota'] ?>" <?= ((int) $m['codigo_mascota'] === (int) $codigo_mascota) ? 'selected' : '' ?>>
                <?= h($m['nombre']) ?> (#<?= (int) $m['codigo_mascota'] ?> · dueño: <?= h($m['dueno'] ?? 'sin dueño') ?>)
              </option>
            <?php } ?>
          </select>
        </div>

        <div class="form-group">
          <label for="codigo_veterinario">Veterinario</label>
          <select id="codigo_veterinario" name="codigo_veterinario" required>
            <option value="">Selecciona un veterinario…</option>
            <?php
              $r = pg_query($conexion, "SELECT codigo_veterinario, nombre, apellidos FROM veterinario ORDER BY nombre, apellidos");
              while ($v = pg_fetch_assoc($r)) {
            ?>
              <option value="<?= (int) $v['codigo_veterinario'] ?>" <?= ((int) $v['codigo_veterinario'] === (int) $codigo_veterinario) ? 'selected' : '' ?>>
                <?= h($v['nombre'] . ' ' . $v['apellidos']) ?>
              </option>
            <?php } ?>
          </select>
        </div>

        <div class="form-group">
          <label for="fecha">Fecha</label>
          <input type="date" id="fecha" name="fecha" value="<?= h($fecha) ?>" required>
        </div>

        <div class="form-group">
          <label for="hora">Hora</label>
          <input type="time" id="hora" name="hora" value="<?= h($hora) ?>" required>
        </div>

        <div class="form-group full-width">
          <label for="notas">Notas de la cita</label>
          <textarea id="notas" name="notas" rows="2" maxlength="500" placeholder="Motivo de la consulta..."><?= h($notas) ?></textarea>
        </div>

        <div class="form-group full-width">
          <label for="diagnostico">Diagnóstico</label>
          <textarea id="diagnostico" name="diagnostico" rows="2" maxlength="500" placeholder="Diagnóstico o indicaciones preliminares..."><?= h($diagnostico) ?></textarea>
        </div>

        <div class="form-actions">
          <a href="index.php" class="btn">Cancelar</a>
          <button type="submit" name="submit" class="btn-primary">Guardar Cita</button>
        </div>
      </form>
    </div>
  </main>

</body>
</html>