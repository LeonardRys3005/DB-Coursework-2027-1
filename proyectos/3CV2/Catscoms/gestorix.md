# Proyecto Propio — Gestorix (Gestor Académico ESCOM-IPN)

**Repositorio de código y SQL:** <https://github.com/pablo140706/Gestorix-Web>  
**Demo en vivo (nube):** <https://gestorix-web.onrender.com>  
**Versión estática (GitHub Pages):** <https://pablo140706.github.io/gestorix-estatico/>  
**Diagrama de arquitectura separado:** [arquitectura.md](./arquitectura.md)

---

## Primer parcial · Diseño y lectura de partida

### 1. Idea, problema, público objetivo y alcance
- **Problema:** Los alumnos de ESCOM (ISC, IIA y LCD) consultan su mapa curricular, seriación, horarios de SAES, salones en PDF y métricas de profesores (MisProfesores) en fuentes dispersas e inconexas, lo que dificulta evitar choques, calcular unidades de aprendizaje (UA) o detectar desfase y dictamen.
- **A quién le sirve:** Estudiantes de las tres carreras del plan 2020 de ESCOM-IPN, así como moderadores y administradores académicos encargados de mantener actualizada la oferta por periodo.
- **Alcance:** Gestión de avance académico por carrera (incluyendo recurse, ETS y proyectos sin clase), generador manual y automático de horario sin choques, ficha unificada por profesor (métricas, horarios, comentarios moderados y respuestas), rutas de optativas, programas sintéticos en PDF y agenda escolar.

### 2. Modelos ER, EER y conversión al modelo relacional
- **Modelo ER y EER (Prácticas 2, 3 y 3.1):**
  - [EER en notación Chen (`eer-chen.png`)](https://github.com/pablo140706/Catscoms/blob/practica2/proyecto-propio/eer-chen.png)
  - [EER en notación Crow's Foot (`eer-crows-feet.png`)](https://github.com/pablo140706/Catscoms/blob/practica2/proyecto-propio/eer-crows-feet.png)
  - [Documentación del modelo EER (`ejercicio4-modelo-eer.md`)](https://github.com/pablo140706/Catscoms/blob/practica2/proyecto-propio/ejercicio4-modelo-eer.md)
- **Conversión al modelo relacional:** Documentada con diagramas Mermaid, cardinalidades, acciones referenciales (`CASCADE`, `SET NULL`, `NO ACTION`) y restricciones de dominio en [`docs/diagrama-er.md`](https://github.com/pablo140706/Gestorix-Web/blob/main/docs/diagrama-er.md).
  - **Entidades y claves:** 28 tablas normalizadas en [`sql/00-tablas.sql`](https://github.com/pablo140706/Gestorix-Web/blob/main/sql/00-tablas.sql) más la vista `avance_status`.
  - **Reglas de generalización/especialización y subtipos:** En el diagrama EER ([`02-eer.png`](./capturas/gestorix/parcial-1/02-eer.png)) y en el modelo relacional ([`03-relacional.png`](./capturas/gestorix/parcial-1/03-relacional.png)) se definió la jerarquía **`MATERIA` → `ISA (d, t)`** (**disjunta y total**) con los subtipos `materia_obligatoria` (`sin_clase`, `orden`) y `materia_optativa` (`nombre_en`, `se_ofrece`, vinculada a `ruta_optativa` en `ruta_materia`). En PostgreSQL ([`sql/00-tablas.sql`](https://github.com/pablo140706/Gestorix-Web/blob/main/sql/00-tablas.sql) y [`migraciones/2026-12-14-subtipos-materia.sql`](https://github.com/pablo140706/Gestorix-Web/blob/main/migraciones/2026-12-14-subtipos-materia.sql)): (1) la **totalidad** se garantiza en `materia` mediante `tipo CHAR(3) NOT NULL CHECK (tipo IN ('OBL', 'OPT'))` + el trigger `trg_sync_materia_subtipo` que sincroniza cada alta/cambio; (2) la **disjunción** se garantiza mediante `UNIQUE (clave, tipo)` en `materia` y las tablas de subtipo `materia_obligatoria` (`CHECK (tipo = 'OBL')`) y `materia_optativa` (`CHECK (tipo = 'OPT')`) con `FOREIGN KEY (clave, tipo) REFERENCES materia (clave, tipo) ON DELETE CASCADE`. Asimismo, las entidades débiles (`sesion`, `rubrica`, `alias_cambio`) preservan su clave parcial y dependencia existencial mediante llaves primarias compuestas y `ON DELETE CASCADE`.
  - **DDL completo:** [`sql/00-tablas.sql`](https://github.com/pablo140706/Gestorix-Web/blob/main/sql/00-tablas.sql) + [`migraciones/`](https://github.com/pablo140706/Gestorix-Web/tree/main/migraciones).

### 3. Landing page
- **URL pública:** <https://pablo140706.github.io/gestorix-estatico/> (versión estática / landing publicada).

### 4. Capturas del primer parcial
| Qué comprueba | Archivo (vista legible) | Editable |
|---|---|---|
| Modelo Entidad-Relación (ER · notación Peter Chen) | [![01-er.png](./capturas/gestorix/parcial-1/01-er.png)](./capturas/gestorix/parcial-1/01-er.png) | [01-er.svg](./modelos/01-er.svg) |
| Modelo Entidad-Relación Extendido (EER · notación Peter Chen, `ISA (d, t)`) | [![02-eer.png](./capturas/gestorix/parcial-1/02-eer.png)](./capturas/gestorix/parcial-1/02-eer.png) | [02-eer.svg](./modelos/02-eer.svg) |
| Modelo Relacional final (28 tablas con especialización `ISA (d, t)` + vista `avance_status`) | [![03-relacional.png](./capturas/gestorix/parcial-1/03-relacional.png)](./capturas/gestorix/parcial-1/03-relacional.png) | [03-relacional.svg](./modelos/03-relacional.svg) |
| Landing page en URL pública | [![04-landing-publica.png](./capturas/gestorix/parcial-1/04-landing-publica.png)](./capturas/gestorix/parcial-1/04-landing-publica.png) | — |

---

## Segundo parcial · Aplicación conectada y Prácticas 6, 7 y 8

### 1. Aplicación web conectada a PostgreSQL y evidencia de registro
- **URL pública probada:** `thwarting-earthling-evasive.ngrok-free.dev` (túnel en 2.º parcial) → <https://gestorix-web.onrender.com> (despliegue fijo en la nube en 3.er parcial).
- **Flujo de prueba:** Registro de cuenta nueva desde el formulario web (`POST api/cuenta/registro.php` en JSON) → validación en PHP + `password_hash()` (bcrypt) + consulta preparada con rol de mínimo privilegio `gestorix_app` → verificación por enlace (`token` SHA-256) → comprobación en pgAdmin con:
  ```sql
  SELECT id, correo, alias, carrera, rol, verificado, creado
  FROM usuario
  WHERE correo = 'prueba.parcial2@example.com';
  ```
- **Guía y evidencia completa:** [`docs/evidencia-registro.md`](https://github.com/pablo140706/Gestorix-Web/blob/main/docs/evidencia-registro.md).

### 2. Diagrama de arquitectura
- Ver documento independiente: **[arquitectura.md](./arquitectura.md)** (describe `Navegador → Túnel/Render → Apache + PHP 8.2 → PostgreSQL 17`).

### 3. Capturas del segundo parcial
| Qué comprueba | Captura |
|---|---|
| Página pública al abrirla | [![01-publica-inicio.png](./capturas/gestorix/parcial-2/01-publica-inicio.png)](./capturas/gestorix/parcial-2/01-publica-inicio.png) |
| Flujo de registro de prueba completado | [![02-registro-completado.png](./capturas/gestorix/parcial-2/02-registro-completado.png)](./capturas/gestorix/parcial-2/02-registro-completado.png) |
| Conexión backend ↔ base de datos | [![03-conexion-backend-bd.png](./capturas/gestorix/parcial-2/03-conexion-backend-bd.png)](./capturas/gestorix/parcial-2/03-conexion-backend-bd.png) |
| `SELECT` del registro por su clave en Neon / pgAdmin | [![04-select-pgadmin.png](./capturas/gestorix/parcial-2/04-select-pgadmin.png)](./capturas/gestorix/parcial-2/04-select-pgadmin.png) |
| Diagrama de arquitectura por separado | [arquitectura.md](./arquitectura.md) |

### 4. Evidencia de prácticas 6, 7 y 8
- **Normalización (3FN y FNBC):** [`docs/normalizacion.md`](https://github.com/pablo140706/Gestorix-Web/blob/main/docs/normalizacion.md) — justifica la separación de la tabla `cupo` respecto a `oferta` (porque en SAES el cupo depende de `{periodo, grupo, materia}` y no del profesor, evitando anomalías de redundancia, actualización e inserción en grupos de Trabajo Terminal).
- **Álgebra relacional y SQL comparados en RelaX:** [`docs/algebra.md`](https://github.com/pablo140706/Gestorix-Web/blob/main/docs/algebra.md) (13 ejercicios comparados) y grupo exportado en [`docs/relax/gestorix.txt`](https://github.com/pablo140706/Gestorix-Web/blob/main/docs/relax/gestorix.txt).

---

## Tercer parcial · Sistema final en Internet

### 1. Entrega terminada y cómo reproducirla
- **Versión final en la nube:** Render (contenedor Docker Apache/PHP 8.2) + Neon (PostgreSQL 17) + GitHub Pages (versión estática sin *cold start*).
- **Cómo reproducir en local con Docker:**
  1. Copiar `.env.example` como `.env` y definir contraseñas locales.
  2. Ejecutar `docker compose up -d --build` (crea Postgres 17 con `sql/` + rol de mínimo privilegio `sql/99-rol-app.sh`, web en `http://localhost:8080` y pgAdmin en `http://localhost:5051`).
- **Cómo reproducir en la nube:** Cargar `sql/init-nube.sql` en Neon/PostgreSQL y desplegar el `Dockerfile` en Render configurando `DATABASE_URL` y `APP_URL` en variables de entorno.
- **Cuenta demo para pruebas** *(sin exponer secretos de BD ni tokens)*: solicitar o consultar las instrucciones de prueba en el Pull Request (`demo@gestorix.escom`).

### 2. Capturas de la versión final (5+ capturas reales)
| # | Qué comprueba | Captura |
|---|---|---|
| 1 | Acceso público / portada con métricas reales del catálogo | ![Acceso público](./capturas/gestorix/parcial-3/01-acceso-publico.png) |
| 2 | Operación principal: mapa curricular por semestre y cálculo de avance/créditos | ![Avance](./capturas/gestorix/parcial-3/02-operacion-avance.png) |
| 3 | Otra función: directorio de maestros con métricas, filtros y enlaces | ![Maestros](./capturas/gestorix/parcial-3/03-maestros.png) |
| 4 | Operación con datos y validación de reglas: horario generado en UA, cupos y aviso de choques | ![Horario y validación](./capturas/gestorix/parcial-3/04-horario-y-validacion.png) |
| 5 | Planeación de trayectorias optativas (ISC/IA/LCD) | ![Optativas](./capturas/gestorix/parcial-3/05-optativas.png) |
| 6 | Calendario oficial del IPN y agenda de recordatorios | ![Calendario](./capturas/gestorix/parcial-3/06-calendario.png) |

### 3. Modelos finales, prácticas y actividades adicionales
- **Modelos finales corregidos (legibles y editables, alineados al DDL de 28 tablas):**
  - ER en notación Peter Chen: [01-er.png](./capturas/gestorix/parcial-1/01-er.png) · Editable: [01-er.svg](./modelos/01-er.svg)
  - EER en notación Peter Chen (`ISA (d, t)` y entidades débiles): [02-eer.png](./capturas/gestorix/parcial-1/02-eer.png) · Editable: [02-eer.svg](./modelos/02-eer.svg)
  - Modelo Relacional (28 tablas con especialización `materia_obligatoria` / `materia_optativa` + `avance_status`): [03-relacional.png](./capturas/gestorix/parcial-1/03-relacional.png) · Editable: [03-relacional.svg](./modelos/03-relacional.svg)
- **Esquema y DDL final sincronizado:** [`sql/00-tablas.sql`](https://github.com/pablo140706/Gestorix-Web/blob/main/sql/00-tablas.sql) + script consolidado [`sql/init-nube.sql`](https://github.com/pablo140706/Gestorix-Web/blob/main/sql/init-nube.sql) (incluye las migraciones de `migraciones/` hasta `2026-12-14-subtipos-materia.sql`).
- **Prácticas aplicables (2–12) en `pablo140706/Catscoms`:**
  - [Práctica 2 (Modelo ER / EER)](https://github.com/pablo140706/Catscoms/tree/practica2/)
  - [Práctica 3 (Conversión al Modelo Relacional)](https://github.com/pablo140706/Catscoms/tree/practica3/)
  - [Prácticas 4–5 (DDL / DML en SQL)](https://github.com/pablo140706/Catscoms/tree/practica4-5/)
  - [Prácticas 6–8 (Normalización y Álgebra Relacional / RelaX)](https://github.com/pablo140706/Catscoms/tree/practica6-8/)
  - [Prácticas 9–12 (Transacciones, Índices, Seguridad y Respaldo)](https://github.com/pablo140706/Catscoms/tree/practica9-12/)
- **Actividades adicionales y verificación:**
  - Pruebas automatizadas de 46 reglas de negocio en [`pruebas/reglas.test.js`](https://github.com/pablo140706/Gestorix-Web/blob/main/pruebas/reglas.test.js).
  - Blindaje contra inyección SQL mediante consultas preparadas (`prepare` + `execute`) y rol `gestorix_app` sin permisos DDL, además de pruebas de control de acceso desde consola descritas en [`docs/guion-expo.md`](https://github.com/pablo140706/Gestorix-Web/blob/main/docs/guion-expo.md).
