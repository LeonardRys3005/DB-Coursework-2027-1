<?php 
require_once 'seguridad.php';
require_once 'conexion.php';
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Clínica Veterinaria - Dueños</title>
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
        <h1>Tabla de Dueños</h1>
        <a href="1agregarduenos.php" class="btn-primary">+ Agregar dueño</a>
      </div>
    </div>
    <div class="panel scroll">
      <table>
        <thead>
          <tr>
            <th>Codigo</th>
            <th>Nombre</th>
            <th>Apellidos</th>
            <th>Telefono</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          <?php
            $query = "SELECT codigo_dueno, nombre, apellidos, telefono FROM dueno ORDER BY codigo_dueno ASC";
            $result = pg_query($conexion, $query);
            while ($mostrar = pg_fetch_assoc($result)) 
            {
                $id = (int)$mostrar['codigo_dueno'];
          ?>
                <tr class='fila'>
                  <td><?php echo $id; ?></td>
                  <td><?php echo htmlspecialchars($mostrar['nombre'] ?? '', ENT_QUOTES, 'UTF-8'); ?></td>
                  <td><?php echo htmlspecialchars($mostrar['apellidos'] ?? '', ENT_QUOTES, 'UTF-8'); ?></td>
                  <td><?php echo htmlspecialchars($mostrar['telefono'] ?? '', ENT_QUOTES, 'UTF-8'); ?></td>
                  <td>
                    <div class="acciones">
                      <a href="1editardueno.php?id=<?php echo $id; ?>" class="btn-edit">Editar</a>
                      
                      <form action="1eliminardueno.php" method="POST" style="display:inline;" onsubmit="return confirm('¿Eliminar a este dueño?');">
                        <?php echo campo_csrf(); ?>
                        <input type="hidden" name="id" value="<?php echo $id; ?>">
                        <button type="submit" class="btn-delete">Eliminar</button>
                      </form>
                    </div>
                  </td>
                </tr>
          <?php  
            }
          ?>
        </tbody>
      </table>
    </div>
  </main> 

</body>
</html>