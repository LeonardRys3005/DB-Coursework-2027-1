<?php
require_once 'seguridad.php';
require_once 'conexion.php';
function h($v) { return htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8'); }

$codigo_mascota = 0;
$nombre = $especie = $raza = $edad = $color_pelaje = $peso_ideal = $codigo_dueno = $notas = "";
$sexo = "M";

// 2. Procesar los cambios (POST)
if ($_SERVER["REQUEST_METHOD"] === "POST")
{
    verificar_csrf();

    $codigo_mascota = (int) ($_POST['codigo_mascota'] ?? 0);
    $nombre       = mb_substr(trim($_POST['nombre'] ?? ''), 0, 100);
    $especie      = ucfirst(mb_strtolower(mb_substr(trim($_POST['especie'] ?? ''), 0, 50)));
    $raza         = mb_substr(trim($_POST['raza'] ?? ''), 0, 50);
    $edad         = trim($_POST['edad'] ?? '');
    $sexo         = trim($_POST['sexo'] ?? '');
    $color_pelaje = mb_substr(trim($_POST['color_pelaje'] ?? ''), 0, 40);
    $peso_ideal   = trim($_POST['peso_ideal'] ?? '');
    $codigo_dueno = trim($_POST['codigo_dueno'] ?? '');
    $notas        = mb_substr(trim($_POST['notas'] ?? ''), 0, 100);

    $error = '';
    if ($nombre === '')                      { $error = 'El nombre es obligatorio.'; }
    elseif ($especie === '')                 { $error = 'La especie es obligatoria.'; }
    elseif (!in_array($sexo, ['M', 'H'], true)) { $error = 'Selecciona el sexo.'; }

    $raza_bd  = ($raza  === '') ? null : $raza;
    $notas_bd = ($notas === '') ? null : $notas;
    $edad_bd  = ($edad  === '') ? null : (int) $edad;
    $dueno_bd = ($codigo_dueno === '') ? null : (int) $codigo_dueno;

    $color_bd = ($especie === 'Gato'  && $color_pelaje !== '') ? $color_pelaje : null;
    $peso_bd  = ($especie === 'Perro' && $peso_ideal   !== '') ? (int) round((float) $peso_ideal) : null;

    if ($error === '') {
        $sql = "UPDATE mascota
                SET nombre = $1, especie = $2, raza = $3, edad = $4, sexo = $5,
                    color_pelaje = $6, peso_ideal = $7, codigo_dueno = $8, notas = $9
                WHERE codigo_mascota = $10";

        $params = [$nombre, $especie, $raza_bd, $edad_bd, $sexo, $color_bd, $peso_bd, $dueno_bd, $notas_bd, $codigo_mascota];
        $resultado = pg_query_params($conexion, $sql, $params);

        if ($resultado) {
            echo "<script>
                    alert('Mascota actualizada correctamente.');
                    window.location.href = 'mascotas.php';
                  </script>";
            exit();
        }
        error_log("id=$codigo_mascota error=" . pg_last_error($conexion));
        $error = 'No se pudo actualizar la mascota.';
    }
    echo "<script>alert(" . json_encode($error) . ");</script>";
} elseif (isset($_GET['codigo_mascota'])) {
    $codigo_mascota = (int) $_GET['codigo_mascota'];

    $sql = "SELECT * FROM mascota WHERE codigo_mascota = $1";
    $result = pg_query_params($conexion, $sql, [$codigo_mascota]);

    if ($result && $row = pg_fetch_assoc($result)) {
        $nombre       = $row['nombre'];
        $especie      = $row['especie'];
        $raza         = $row['raza'];
        $edad         = $row['edad'];
        $sexo         = $row['sexo'];
        $color_pelaje = $row['color_pelaje'];
        $peso_ideal   = $row['peso_ideal'];
        $codigo_dueno = $row['codigo_dueno'];
        $notas        = $row['notas'];
    } else {
        echo "<script>
                alert('No se encontró la mascota.');
                window.location.href = 'mascotas.php';
              </script>";
        exit();
    }
} else {
    header('Location: mascotas.php');
    exit();
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Editar Mascota</title>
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
      <a href="mascotas.php" aria-current="page">Mascotas</a>
      <a href="veterinarios.php">Veterinarios</a>
      <a href="1duenos.php">Dueños</a>
      <a href="tratamientos.php">Tratamientos</a>
    </nav>
  </aside>

  <main>
    <div class="top">
      <div class="title">
        <h1>Editar Mascota #<?= (int) $codigo_mascota ?></h1>
        <a href="mascotas.php" class="btn">Volver a mascotas</a>
      </div>
    </div>

    <div class="panel">
      <form action="" method="POST" class="form-grid">
        <?php echo campo_csrf(); ?>
        <input type="hidden" name="codigo_mascota" value="<?= (int) $codigo_mascota ?>">

        <div class="form-group">
          <label>Código Mascota</label>
          <input type="number" value="<?= (int) $codigo_mascota ?>" disabled style="opacity: 0.7; cursor: not-allowed;">
        </div>

        <div class="form-group">
          <label for="nombre">Nombre</label>
          <input type="text" id="nombre" name="nombre" maxlength="100" value="<?= h($nombre) ?>" required >
        </div>

        <div class="form-group">
          <label for="especie">Especie</label>
          <input type="text" id="especie" name="especie" list="especies" maxlength="50" value="<?= h($especie) ?>" required placeholder="Ej. Perro, Gato, Conejo">
          <datalist id="especies">
            <option value="Perro">
            <option value="Gato">
            <?php
              $r = pg_query($conexion, "SELECT DISTINCT especie FROM mascota WHERE especie NOT IN ('Perro','Gato') ORDER BY especie");
              while ($x = pg_fetch_assoc($r)) {
            ?>
              <option value="<?= h($x['especie']) ?>">
            <?php } ?>
          </datalist>
        </div>

        <div class="form-group">
          <label for="raza">Raza</label>
          <input type="text" id="raza" name="raza" maxlength="50" value="<?= h($raza) ?>" placeholder="Ej. Labrador">
        </div>

        <div class="form-group">
          <label for="edad">Edad (años)</label>
          <input type="number" id="edad" name="edad" min="0" max="40" value="<?= h($edad) ?>" placeholder="Ej. 3">
        </div>

        <div class="form-group">
          <label for="sexo">Sexo</label>
          <select id="sexo" name="sexo" required>
            <option value="M" <?= $sexo === 'M' ? 'selected' : '' ?>>Macho</option>
            <option value="H" <?= $sexo === 'H' ? 'selected' : '' ?>>Hembra</option>
          </select>
        </div>

        <div class="form-group">
          <label for="color_pelaje">Color de pelaje (solo gatos)</label>
          <input type="text" id="color_pelaje" name="color_pelaje" maxlength="40" value="<?= h($color_pelaje) ?>" placeholder="Ej. Atigrado">
        </div>

        <div class="form-group">
          <label for="peso_ideal">Peso ideal en kg (solo perros)</label>
          <input type="number" id="peso_ideal" name="peso_ideal" min="1" step="1" value="<?= h($peso_ideal) ?>" placeholder="Ej. 12">
        </div>

        <div class="form-group">
          <label for="codigo_dueno">Dueño</label>
          <select id="codigo_dueno" name="codigo_dueno">
            <option value="">Sin dueño</option>
            <?php
              $duenos = pg_query($conexion, "SELECT codigo_dueno, nombre, apellidos FROM dueno ORDER BY nombre, apellidos");
              while ($d = pg_fetch_assoc($duenos)) {
            ?>
              <option value="<?= (int) $d['codigo_dueno'] ?>" <?= ((string) $d['codigo_dueno'] === (string) $codigo_dueno) ? 'selected' : '' ?>>
                <?= h($d['nombre'] . ' ' . $d['apellidos']) ?>
              </option>
            <?php } ?>
          </select>
        </div>

        <div class="form-group full-width">
          <label for="notas">Notas</label>
          <textarea id="notas" name="notas" rows="2" maxlength="100" placeholder="Alergias, comportamiento, etc."><?= h($notas) ?></textarea>
        </div>

        <div class="form-actions">
          <a href="mascotas.php" class="btn">Cancelar</a>
          <button type="submit" class="btn-primary">Actualizar Cambios</button>
        </div>
      </form>
    </div>
  </main>

</body>
</html>