# Clínica Veterinaria en Docker

Dos contenedores que se levantan con un solo comando:

| Servicio | Qué es | Dónde lo ves |
|---|---|---|
| `db` | PostgreSQL 17 con la base ya creada y cargada | `localhost:5435` (para pgAdmin) |
| `web` | PHP 8.3 + Apache con tus páginas (construido con el `Dockerfile`) | http://localhost:8080 |

## 1. Dónde poner los archivos
Copia el **contenido** de esta carpeta dentro de la carpeta de tu proyecto (donde ya están `index.php`, `mascotas.php`, `estilos/`, etc.):

```
Proyecto_Personal_vet/
├─ index.php, mascotas.php, ...        (tus páginas, como ya las tienes)
├─ estilos/
├─ conexion.php                        ← REEMPLAZA al tuyo (guarda una copia del viejo)
├─ Dockerfile                          ← nuevo
├─ docker-compose.yml                  ← nuevo
├─ .dockerignore  .gitignore  .env.example   ← nuevos
└─ db/
   ├─ initdb/   01-esquema.sql ... 07-permisos-crud.sql
   └─ datos/csv/   dueno.csv, veterinario.csv, mascota.csv, cita.csv, tratamiento.csv
```

## 2. Crear tu archivo de contraseñas
```powershell
Copy-Item .env.example .env
```
Abre `.env` y cambia las contraseñas. **Ese archivo no se sube a GitHub** (ya está en `.gitignore`).

## 3. Levantar todo
```powershell
docker compose up -d --build
docker compose ps
```
La primera vez construye la imagen y la base ejecuta, en orden, los scripts de `db/initdb/`:

1. `01-esquema.sql`: las 5 tablas (Práctica 3)
2. `02-dominios.sql`, `03-restricciones.sql`, `04-amplia-raza.sql`: migraciones de la Práctica 4
3. `05-datos.sql`: carga los CSV (200 dueños, 20 veterinarios, 400 mascotas, 800 citas, 300 tratamientos)
4. `06-permisos.sql`: roles y usuarios de la Práctica 4 (`usr_app`, `usr_consulta`, `usr_admin`)
5. `07-permisos-crud.sql`: un permiso extra para poder eliminar veterinarios desde la web

Abre http://localhost:8080. Para ver si algo falló: `docker compose logs db` o `docker compose logs web`.

**Importante:** esos scripts solo corren cuando la base se crea vacía. Si después cambias un `.sql` de `initdb`, no se vuelve a ejecutar solo (ver sección 6).

## 4. Trabajar día a día
| Quiero... | Comando |
|---|---|
| Ver lo que está corriendo | `docker compose ps` |
| Apagar (los datos se conservan) | `docker compose down` |
| Volver a encender | `docker compose up -d` |
| Reflejar cambios en mis `.php` | `docker compose up -d --build` |
| Ver errores de PHP | `docker compose logs web` |
| Entrar a la base con psql | `docker compose exec db psql -U postgres -d clinica_vet` |

Los datos viven en el volumen `vet_pgdata`, que **sobrevive** a `docker compose down`.

**Conectar pgAdmin:** host `localhost`, puerto `5435`, base `clinica_vet`, usuario `postgres` y la contraseña de `POSTGRES_PASSWORD`.

## 5. Respaldo
```powershell
docker compose exec db pg_dump -U postgres clinica_vet > respaldo.sql
```
Hazlo antes de cualquier cambio grande. Guarda `respaldo.sql` fuera del repositorio si tiene datos reales.

## 6. Empezar desde cero (solo si lo necesitas)
```powershell
docker compose down -v
docker compose up -d --build
```
El `-v` **borra el volumen de ESTE proyecto** (`clinica-vet`) y la base se recrea con los scripts. Hazlo solo si ya tienes respaldo y estás dentro de esta carpeta. Nunca en la carpeta de otro proyecto (como el de sismos).

## 7. Qué hace cada pieza (para la defensa)
**Dockerfile**
- `FROM php:8.3-apache`: imagen oficial de PHP con Apache.
- `docker-php-ext-install pgsql pdo_pgsql`: instala la extensión que permite usar `pg_connect`, `pg_query_params`... (se necesita `libpq-dev` para compilarla). Sin esto, PHP no sabe hablar con PostgreSQL.
- `php.ini-production`: PHP no muestra errores en pantalla (van al log), para no darle pistas a un atacante.
- `COPY . /var/www/html/`: mete tus páginas en la carpeta que sirve Apache.

**docker-compose.yml**
- `name: clinica-vet`: nombre propio, para no mezclar contenedores ni volúmenes con otros proyectos.
- `db` y `web` se comunican por la red interna; la web usa `DB_HOST=db` (el nombre del servicio).
- `depends_on` + `healthcheck`: la web espera a que la base esté lista.
- `volumes`: `vet_pgdata` guarda los datos; `docker-entrypoint-initdb.d` ejecuta los scripts al crear la base.
- Las contraseñas vienen de `.env`, no del código.

**Seguridad (relaciona con SQL injection)**
- La página se conecta como `usr_app`, con permisos mínimos (Práctica 4): puede leer y escribir datos, pero no `DROP`, `ALTER` ni crear tablas.
- El puerto de la base solo se abre en `127.0.0.1` (tu equipo).
- `.env` no se sube al repositorio y no entra en la imagen (`.dockerignore`).

## 8. Si algo falla
| Síntoma | Causa probable |
|---|---|
| `Falta POSTGRES_PASSWORD en .env` | No creaste `.env` (paso 2) |
| El puerto 8080 o 5435 ya está en uso | Cambia el número de la izquierda en `ports:` |
| La web dice "No se pudo conectar a la base de datos" | La base aún arranca: espera unos segundos y recarga, o revisa `docker compose logs db` |
| Cambié un `.sql` de `initdb` y no pasa nada | Esos scripts solo corren con la base vacía (sección 6) |
| Página en blanco | PHP oculta errores: mira `docker compose logs web` |
