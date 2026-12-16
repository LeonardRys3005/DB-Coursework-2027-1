# Proyecto propio · Sistema Integral de Gestión Escolar (Primaria)

## Ejecución y verificación

- **Entorno probado.** PostgreSQL `16-alpine` (Docker local, puerto `5435->5432`) y Neon Serverless PostgreSQL (nube con TLS), Python `3.12-slim`, Flask `3.0.3`, Flask-CORS `5.0.0`, Gunicorn `23.0.0`, `psycopg2-binary 2.9.9`, Docker Compose v2.
- **Configuración y arranque.** Archivo de ejemplo sin secretos: [`.env.example`](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/blob/main/practica6-8/.env.example).
```bash
git clone https://github.com/SebasTMC/Primer-Entrega-de-Proyecto.git
cd Primer-Entrega-de-Proyecto/practica6-8
cp .env.example .env
docker compose up --build
```
- **Revisión entregada.** [Código fuente (`main`)](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/tree/117f441) · [Rama Prácticas 9–12](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/tree/practica9-12).
- **Demo pública.** [Aplicación web](https://sebastmc.github.io/Primer-Entrega-de-Proyecto/Proyecto_Primaria/index.html) · [Landing en GitHub Pages](https://sebastmc.github.io/Primer-Entrega-de-Proyecto/) · [Endpoint `/health`](https://primer-entrega-de-proyecto.onrender.com/health). Para verificar persistencia en línea, registre un reporte de mantenimiento o atención de enfermería y consulte la clave insertada en Neon PostgreSQL.

<p>
  <a href="#parcial-1"><img alt="Ver Parcial 1" src="https://img.shields.io/badge/Parcial%201-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-2"><img alt="Ver Parcial 2" src="https://img.shields.io/badge/Parcial%202-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-3"><img alt="Ver Parcial 3" src="https://img.shields.io/badge/Parcial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Volver al portafolio" src="https://img.shields.io/badge/Portafolio-116466?style=for-the-badge"></a>
</p>

## Parcial 1

- **Idea del proyecto.** Centraliza la gestión académica, financiera y operativa de una escuela primaria de alto volumen (6 grados, 18 grupos activos `1°A`–`6°C`, hasta 1,800 alumnos), eliminando inconsistencias de hojas de cálculo, empalmes de horarios docentes y pérdida de historial para dirección, docentes, padres y personal operativo.
- **Modelos.** [Diagrama ER](docs/img/parcial-1/01-er.png) · [Diagrama EER](docs/img/parcial-1/02-eer.png) · [Modelo relacional completo](docs/img/parcial-1/03-relacional.png) · [Modelos editables](docs/modelos/) · [DDL base (`01`–`05`)](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/tree/main/practica6-8/migraciones).
  - **Generalización y especialización:**
    1. `PERSONAL` (`personal.puesto`): **total y disjunta** en 6 puestos mediante `NOT NULL CHECK (puesto IN (...))`, con especialización **parcial** hacia `docentes` para atributos académicos y titularidad de grupos.
    2. `USUARIOS` (`usuarios.rol`): **total y disjunta** en 7 roles mediante `usuarios_rol_check`, con enlaces **parciales y disjuntos** a `docentes` (`id_docente UNIQUE`) y `alumnos` (`id_alumno UNIQUE`).
  - **Reglas N:M y entidades asociativas:** `alumno_tutores` limita a máximo 2 tutores exclusivos por alumno con `UNIQUE(id_tutor)` y el trigger `trg_validar_max_dos_tutores`; `horarios` evita empalmes de salón y grupo con restricciones `UNIQUE` compuestas y `CHECK (hora_fin > hora_inicio)`.
- **Landing page publicada.** [GitHub Pages](https://sebastmc.github.io/Primer-Entrega-de-Proyecto/) · [Presentación del Parcial 1](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/blob/main/docs/Presentacion.pdf) · [Repositorio Práctica 2](https://github.com/SebasTMC/Practica-2-).

### Evidencias del Parcial 1

| Captura | Qué comprueba |
| --- | --- |
| [Diagrama ER](docs/img/parcial-1/01-er.png) | Entidades, relaciones y cardinalidades del dominio |
| [Diagrama EER](docs/img/parcial-1/02-eer.png) | Elementos extendidos, jerarquías ISA y restricciones |
| [Modelo relacional](docs/img/parcial-1/03-relacional.png) | Tablas, claves y correspondencia con el EER |
| [Landing pública](docs/img/parcial-1/04-landing-publica.png) | Portada publicada en GitHub Pages |

## Parcial 2

- **Aplicación pública conectada al SGBD.** [Aplicación web pública](https://sebastmc.github.io/Primer-Entrega-de-Proyecto/Proyecto_Primaria/index.html) conectada por HTTPS al backend Flask/Gunicorn en Render (`primer-entrega-de-proyecto.onrender.com`) y a Neon Serverless PostgreSQL (`DATABASE_URL` con TLS). Probada desde fuera de la red local enviando un registro de prueba y consultándolo con `SELECT` por su clave.
- **Arquitectura.** [Diagrama editable (`arquitectura.mmd`)](docs/modelos/arquitectura.mmd) · [Diagrama exportado](docs/img/parcial-2/arquitectura.png). El tráfico ingresa por HTTPS/DNS a GitHub Pages y Render; el SGBD permanece en el endpoint gestionado privado de Neon (`:5432` TLS).
- **Esquema y Prácticas 6–8.** [Modelo relacional actualizado](docs/modelos/modelo-relacional-final.mmd) · [Migraciones (`01`–`05`)](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/tree/main/practica6-8/migraciones) · [Normalización (3FN/FNBC) y comparación RelaX vs. SQL](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/tree/main/practica6-8).
- **Verificación.** Registro de prueba enviado por `POST /api/mantenimiento` y verificado con `SELECT * FROM reportes_mantenimiento WHERE folio = 'MANT-TEST-01';`.

### Evidencias del Parcial 2

| Captura | Qué comprueba |
| --- | --- |
| [Entrada de la aplicación](docs/img/parcial-2/01-app-entrada.png) | Pantalla inicial con URL pública visible |
| [Flujo de registro](docs/img/parcial-2/02-app-registro.png) | Envío de registro de prueba con su identificador |
| [Conexión backend–SGBD](docs/img/parcial-2/03-backend-sgbd.png) | Conexión activa (`/health` / Render) sin exponer credenciales |
| [`SELECT` del registro](docs/img/parcial-2/04-select-registro.png) | Clave y campos guardados en PostgreSQL coinciden con el envío |

Adjunto separado: [Diagrama de arquitectura de despliegue](docs/img/parcial-2/arquitectura.png).

## Parcial 3

- **Aplicación terminada.** [Versión final pública](https://sebastmc.github.io/Primer-Entrega-de-Proyecto/Proyecto_Primaria/index.html) (`index.html`, `padres.html`, `alumnos.html`) respaldada por 27 endpoints REST en [`app.py`](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/blob/main/Proyecto_Primaria/backend/app.py).
- **Reproducción y prácticas aplicables.** [Migraciones finales (`01`–`09`)](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/tree/practica9-12/practica9-12/migraciones) · [Prácticas 6–8](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/tree/main/practica6-8) · [Prácticas 9–12](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/tree/practica9-12/practica9-12) · [Verificación CI en GitHub Actions](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/actions). Un alta válida se ejecuta mediante `sp_registrar_pago_con_aviso` o los formularios web; operaciones inválidas son rechazadas por `trg_validar_pago_colegiatura` y `trg_validar_max_dos_tutores`.
- **Modelos finales.** [Modelo relacional final editable (`modelo-relacional-final.mmd`)](docs/modelos/modelo-relacional-final.mmd) · [Vista exportada](docs/img/parcial-3/modelo-relacional-final.png), correspondiendo 100% con las 21 tablas ejecutadas (`01`–`09`).
- **Demo.** [Demostración completa en YouTube](ORIGINAL_YOUTUBE_URL).

### Evidencias del Parcial 3

| Captura | Qué comprueba |
| --- | --- |
| [Acceso público final](docs/img/parcial-3/01-inicio.png) | Acceso al sistema terminado por HTTPS |
| [Registro exitoso](docs/img/parcial-3/02-registro.png) | Alta persistida correctamente en PostgreSQL |
| [Consulta](docs/img/parcial-3/03-consulta.png) | Resultado de consulta del dominio escolar |
| [Reporte](docs/img/parcial-3/04-reporte.png) | Resumen o tablero presentado al usuario |
| [Validación](docs/img/parcial-3/05-validacion.png) | Regla de negocio validada con datos de prueba |

## Aportaciones y créditos

| Integrante | Aportación | Evidencia |
| --- | --- | --- |
| Sebastián Tovar Muñoz | Migraciones DDL (`01`–`09`), API Flask, despliegue Render/Neon/Docker y CI | [Commits (`SebasTMC`)](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/commits?author=SebasTMC) |
| Bryan David Encarnación Lorenzana | Normalización (`normalizacion.md`), consultas RelaX, interfaz y pruebas | [Trabajo individual (`bRYANNDAVID78`)](https://github.com/SebasTMC/Primer-Entrega-de-Proyecto/blob/main/practica6-8/integrantes/bryan-david-encarnacion-lorenzana.md) |

**Créditos y declaración de IA:** Desarrollado con software libre (PostgreSQL, Python, Flask, Gunicorn, Docker, Mermaid.js). Se utilizó IA generativa (Gemini) como apoyo para revisar migraciones SQL, estructura documental y diagramas Mermaid; todos los esquemas, consultas y despliegues fueron ejecutados y verificados por el equipo.