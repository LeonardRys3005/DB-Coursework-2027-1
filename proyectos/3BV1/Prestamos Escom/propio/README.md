# Proyecto propio · Préstamos ESCOM

## Ejecutar y verificar

- **Entorno probado.** PostgreSQL 17 (`postgres:17-alpine`), PHP 8.3 + Apache (`php:8.3-apache`), PDO `pdo_pgsql`, Podman Compose (también funciona Docker Compose). Puertos: web `127.0.0.1:8080`, base de datos `127.0.0.1:5432` (solo local).
- **Montaje.**
  ```bash
  git clone https://github.com/hacmoni2/proyecto_propio
  cd proyecto_propio/prestamos-escom      # o: cd code  (dentro de esta carpeta del portafolio)
  cp .env.example .env                    # edita .env con tus propios valores
  podman compose up -d --build
  # datos de prueba opcionales para las consultas:
  podman compose exec -T db psql -U admin_bd -d prestamos_escom < sql/demo/datos_demo.sql
  ```
  Abre http://127.0.0.1:8080. Configuración de ejemplo: [`code/.env.example`](code/.env.example) (solo marcadores; `.env` lo ignora Git). Los scripts se ejecutan en orden con el volumen vacío: [`01-schema.sql`](code/sql/01-schema.sql), [`02-seed.sql`](code/sql/02-seed.sql), [`03-migracion.sql`](code/sql/03-migracion.sql).
- **Revisión entregada.** [Árbol de código](https://github.com/hacmoni2/proyecto_propio/tree/main). Una copia del código también está en [`code/`](code/).
- **Demo pública.** Aplicación pública (pendiente) (Cloudflare Tunnel hacia el servidor local) y [landing en GitHub Pages](https://hacmoni2.github.io/ladingpa/). La landing solo presenta el proyecto; la aplicación ofrece registro, inicio de sesión, solicitud de préstamos, aprobaciones, incidencias y bloqueos. Para comprobar que la base en línea guardó un registro: registra un estudiante de prueba desde la URL pública y ejecuta el SELECT de la sección [Verificar un registro](#verificar-un-registro) con la misma boleta.

<p>
  <a href="#parcial-1"><img alt="Ver Parcial 1" src="https://img.shields.io/badge/Parcial%201-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-2"><img alt="Ver Parcial 2" src="https://img.shields.io/badge/Parcial%202-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-3"><img alt="Ver Parcial 3" src="https://img.shields.io/badge/Parcial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Volver al portafolio" src="https://img.shields.io/badge/Portafolio-116466?style=for-the-badge"></a>
</p>

## Parcial 1

- **Idea del proyecto.** En ESCOM el material deportivo se prestaba solo con la credencial institucional y algunos alumnos se quedaban con el material: podían reponer la credencial física con la versión digital o pagando $160 en la DAE, por lo que nadie respondía por él. El préstamo terminó limitado a los entrenadores. El control es manual y no hay historial centralizado (ver la [entrevista](#entrevista)). **A quién sirve:** a estudiantes y personal que piden material, y al personal que administra el inventario. **Propuesta:** un sistema web con catálogo (libros, material deportivo y escolar), disponibilidad, solicitud de préstamos, fechas de devolución, historial e incidencias que bloquean temporalmente la boleta del alumno hasta que un administrador las resuelva. **Alcance:** registro y roles, catálogo y existencias, préstamos, incidencias y bloqueos, recuperación de contraseña. Fuera de alcance: multas o pagos e integración con el sistema escolar oficial.
- **Modelos.** [Diagrama ER](docs/modelos/01-er.png), [diagrama EER](docs/modelos/02-eer.png), [modelo relacional](docs/modelo-relacional.md) (tablas, llaves y restricciones; imagen: [03-relacional.png](docs/modelos/03-relacional.png)), [vista del esquema en pgAdmin](docs/modelos/pgadmin-esquema.png) y el [script del esquema](code/sql/01-schema.sql). Fuentes editables: `PENDIENTE` (agrega a `docs/modelos/` el archivo editable del ER y EER que hiciste en las prácticas).
- **Generalización en el EER.** `USUARIO` es el supertipo; `ESTUDIANTE` y `PERSONAL_INSTITUCIONAL` son subtipos (y `ADMINISTRADOR`, que no tiene atributos propios). La especialización es **total y disjunta**, con discriminante `usuario.tipo_usuario`.

  | Aspecto | Implementación | Dónde se garantiza |
  | --- | --- | --- |
  | Supertipo | Tabla `usuario` (PK `id_usuario`) con los atributos comunes | PK, `UNIQUE(correo)` |
  | Subtipos | Una tabla por subtipo (`estudiante`, `personal_institucional`) cuyo `id_usuario` es FK `UNIQUE NOT NULL` hacia `usuario` con `ON DELETE CASCADE` (1:1) | FK + UNIQUE en el DDL |
  | Administrador | Sin tabla: no tiene atributos propios, solo `tipo_usuario = 'ADMINISTRADOR'` | `CHECK` sobre `tipo_usuario` |
  | Disjunta | Un usuario tiene un solo valor de `tipo_usuario` | `CHECK (tipo_usuario IN ('ESTUDIANTE','ADMINISTRADOR','PERSONAL'))` en [`03-migracion.sql`](code/sql/03-migracion.sql) |
  | Total | `tipo_usuario` es `NOT NULL`, por lo que todo usuario pertenece a un tipo | `NOT NULL` + `CHECK` |
  | La fila del subtipo coincide con el tipo (p. ej. un `ESTUDIANTE` tiene fila en `estudiante`) | Se crea en una sola transacción en [`verificar.php`](code/app/verificar.php) / [`registrar_personal.php`](code/app/api/registrar_personal.php) | **Capa de aplicación (transacción), no un trigger de la base** |
- **Landing page publicada.** [Landing page en GitHub Pages](https://hacmoni2.github.io/ladingpa/) y [árbol de código en la revisión entregada para este parcial](https://github.com/hacmoni2/proyecto_propio/tree/main).

### Entrevista

Entrevista al personal encargado del préstamo de material deportivo (resumen, tomado de la [presentación del Parcial 1](docs/entregas/1a-entrega-presentacion.pdf)): la identificación es con la credencial institucional; el control es manual y no hay sistema central; el principal problema es el material que no se devuelve o se devuelve dañado; no hay historial organizado para dar seguimiento a los casos pendientes; sería útil un sistema digital con inventario, solicitudes, fechas de devolución, historial e incidencias que bloqueen nuevos préstamos.

### Evidencia del Parcial 1

| Captura | Qué comprueba |
| --- | --- |
| [Diagrama ER](docs/img/parcial-1/01-er.png) | Entidades, relaciones y cardinalidades del dominio |
| [Diagrama EER](docs/img/parcial-1/02-eer.png) | Especialización de `USUARIO` (total y disjunta) y entidad débil `DETALLE_PRESTAMO` |
| [Modelo relacional](docs/img/parcial-1/03-relacional.png) | Tablas, llaves y correspondencia con el EER |
| [Landing page pública](docs/img/parcial-1/04-landing-publica.png) | Página de presentación publicada |

## Parcial 2

- **Aplicación pública conectada al SGBD.** Aplicación (pendiente). Desde fuera de la red local: abre la URL, registra un estudiante de prueba (formulario → `api/registrar.php` → PostgreSQL), verifica el correo y comprueba el registro por boleta con el [SQL de verificación](#verificar-un-registro).
- **Arquitectura.** [Diagrama del despliegue](docs/img/parcial-2/arquitectura.svg): navegador → Cloudflare (dominio y DNS) → contenedor del túnel `cloudflared` → contenedor Apache + PHP 8.3 → PDO → contenedor PostgreSQL 17 (red privada, sin exposición a Internet). Orquestado con Podman Compose ([`compose.yaml`](code/compose.yaml)).

  ![Arquitectura](docs/img/parcial-2/arquitectura.svg)
- **Esquema.** [Diagrama relacional actualizado](docs/modelo-relacional.md), [migraciones y datos de prueba](code/sql/03-migracion.sql) ([datos demo](code/sql/demo/datos_demo.sql)) y [justificación de normalización e integridad](docs/normalizacion.md). El registro usa `registro_pendiente` → `usuario` + `estudiante`.
- **Normalización y álgebra relacional.** Decisión de normalización (separar el perfil del usuario, con dependencias, claves candidatas, 3FN y comprobación de FNBC): [normalizacion.md](docs/normalizacion.md). Consultas de álgebra relacional con su SQL equivalente: [algebra.md](docs/algebra.md).

### Evidencia del Parcial 2

| Captura | Qué comprueba |
| --- | --- |
| [Pantalla de entrada de la aplicación pública](docs/img/parcial-2/01-app-entrada.png) | Pantalla de entrada con la URL pública visible |
| [Flujo de registro](docs/img/parcial-2/02-app-registro.png) | Registro de prueba enviado |
| [Conexión del backend con el SGBD](docs/img/parcial-2/03-backend-sgbd.png) | Conexión funcionando, sin secretos a la vista |
| [SELECT del mismo registro](docs/img/parcial-2/04-select-registro.png) | La llave y los campos guardados coinciden con lo enviado |

Diagrama de arquitectura adjunto por separado: [arquitectura.svg](docs/img/parcial-2/arquitectura.svg) · [PNG](docs/img/parcial-2/arquitectura.png).

## Parcial 3

- **Aplicación terminada.** Aplicación pública final (pendiente) y [revisión entregada](https://github.com/hacmoni2/proyecto_propio/tree/main). Gestiona estudiantes, personal y administradores, catálogo y existencias, solicitud y aprobación de préstamos, incidencias con bloqueo, recuperación de contraseña y exportaciones; retoma los modelos del Parcial 1 y el despliegue del Parcial 2.
- **Reproducción.** [Esquema final y scripts](code/sql/), [consultas y pruebas](docs/algebra.md), `PENDIENTE` verificaciones automáticas (el repositorio no tiene). Registro válido: registra un estudiante con una boleta de prueba y compruébalo con el SELECT. Operación rechazada: sanciona a un estudiante (incidencia + bloqueo) e intenta solicitar un préstamo; el sistema lo rechaza.
- **Modelos finales.** No hubo cambios de diseño después del Parcial 2, salvo la tabla `recuperacion_password`, ya incluida en el [modelo final](docs/modelo-relacional.md) e implementada en [`03-migracion.sql`](code/sql/03-migracion.sql).
- **Demo.** [Demostración completa en YouTube](https://youtu.be/MsdJQWhF4Ds) · [Código fuente en GitHub](https://github.com/hacmoni2/proyecto_propio). El proyecto propio inicia en `PENDIENTE_MM:SS`.
- **Actividades adicionales.** `PENDIENTE` (práctica de inyección SQL o cubo de datos, solo si se hizo). El código usa consultas preparadas con PDO ([seguridad](#seguridad)).

### Evidencia del Parcial 3

| Captura | Qué comprueba |
| --- | --- |
| [Pantalla de entrada pública](docs/img/parcial-3/01-inicio.png) | Acceso al sistema final |

## Verificar un registro

Después de registrar un estudiante de prueba desde la aplicación y confirmar su correo, comprueba que se guardó en PostgreSQL con la misma boleta:

```sql
SELECT u.id_usuario, u.nombre_completo, u.correo, u.activo,
       e.boleta, e.carrera, e.semestre
FROM usuario u
JOIN estudiante e USING (id_usuario)
WHERE e.boleta = '2024630001';   -- boleta del registro de prueba
```

Los datos del SELECT deben coincidir con los capturados en el formulario. La contraseña no se compara: se guarda como hash bcrypt en `usuario.password_hash`.

## Seguridad

Consultas preparadas con PDO, `password_hash`, tokens con vencimiento, permisos comprobados en el servidor, secretos solo en `.env` (ignorado por Git) y base de datos publicada solo en `127.0.0.1`. El administrador de demostración (`admin@escom.ipn.mx`) tiene una contraseña débil a propósito: cámbiala antes de exponer el sistema. Ver [`code/`](code/).

## Aportaciones y créditos

| Integrante | Aportación | Evidencia |
| --- | --- | --- |
| Diego Hacmoni | Todo el proyecto propio (Parciales 1 a 3) | [Commits](https://github.com/hacmoni2/proyecto_propio/commits/main) |

Herramientas: PHP, PostgreSQL, Podman y Cloudflare Tunnel. Se usó IA generativa (Claude) como apoyo en la redacción de la documentación.
