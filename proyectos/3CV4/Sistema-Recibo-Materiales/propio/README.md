# Proyecto Propio: Citas de Recibo de Materiales (`recibo-citas`)

- **Portafolio del equipo:** [Volver al README](..)
- **Repositorio:** https://github.com/AngelSL1405/recibo-citas (commit [`a0c9eda`](https://github.com/AngelSL1405/recibo-citas/commit/a0c9eda))
- **Landing page pública (GitHub Pages):** https://angelsl1405.github.io/recibo-citas/
- **Video de demostración (YouTube):** https://youtu.be/Z9e3wlp_xv0

---

## Primer parcial — Diseño y modelos

### 1. Idea, problema y alcance
- **Problema:** La programación de entregas de proveedores en almacenes suele llevarse en hojas de cálculo planas, causando duplicidad de datos, empalmes en andenes y pérdida de trazabilidad entre lo programado y lo recibido/rechazado.
- **Usuarios:** Programadores de citas (agendan entregas por andén y horario) y operadores de andén (registran llegada, descarga y cantidades recibidas o rechazadas).
- **Alcance:** 12 tablas en PostgreSQL 16 (catálogos, jerarquía disjunta y total `usuario → programador_cita | operador_anden`, citas y recepciones). Todos los datos son ficticios.

### 2. Conversión EER → Modelo Relacional y DDL
- Conversión completa (entidades fuertes/débiles, relaciones M:N, jerarquía disjunta y total con `FOREIGN KEY (id_usuario, tipo)` + `CHECK`): [`modelos/conversion_eer_relacional.md`](https://github.com/AngelSL1405/recibo-citas/blob/main/modelos/conversion_eer_relacional.md)
- DDL, roles de mínimo privilegio (`app_web`, `analista`), carga y migración: [`01_esquema.sql`](https://github.com/AngelSL1405/recibo-citas/blob/main/db/init/01_esquema.sql), [`02_roles.sql`](https://github.com/AngelSL1405/recibo-citas/blob/main/db/init/02_roles.sql), [`03_datos.sql`](https://github.com/AngelSL1405/recibo-citas/blob/main/db/init/03_datos.sql), [`002_agregar_observaciones_cita.sql`](https://github.com/AngelSL1405/recibo-citas/blob/main/db/migraciones/002_agregar_observaciones_cita.sql).

### 3. Capturas del primer parcial
- **Modelo ER:** ![Modelo ER](../capturas/p1_propio_er.png)
- **Modelo EER:** ![Modelo EER](../capturas/p1_propio_eer.png)
- **Modelo Relacional:** ![Modelo Relacional](../capturas/p1_propio_relacional.png)
- **Landing page publicada:** https://angelsl1405.github.io/recibo-citas/

---

## Segundo parcial — Aplicación conectada y prácticas 6, 7 y 8

### 1. Acceso público y arquitectura
- **URL pública usada en pruebas (Cloudflare Tunnel HTTPS):** `https://complex-unsubscribe-tax-elliott.trycloudflare.com` (accedida desde datos móviles fuera de la red local).
- **Recorrido:** Navegador externo → Cloudflare Tunnel (`*.trycloudflare.com`, HTTPS) → Flask (`Python 3.11+`, `psycopg 3.2`, `127.0.0.1:5050`, credenciales en `app/.env` fuera de Git, rol `app_web`) → PostgreSQL 16 en Docker (`recibo_citas_db:5434`, red privada).
- **Diagrama de arquitectura:** ![Arquitectura](../capturas/p2_propio_arquitectura.png)

### 2. Prácticas 6, 7 y 8 (Normalización y Álgebra Relacional)
- **Normalización (hoja plana → DF → 1FN, 2FN, 3FN → comprobación FNBC):** [`normalizacion.md`](https://github.com/AngelSL1405/recibo-citas/blob/main/normalizacion.md)
- **Álgebra relacional y SQL (E1–E11, división representativa E11):** [`algebra.md`](https://github.com/AngelSL1405/recibo-citas/blob/main/algebra.md)
- **Grupo de RelaX:** [`relax/grupo_relax.txt`](https://github.com/AngelSL1405/recibo-citas/blob/main/relax/grupo_relax.txt)
- **Ejecución en RelaX (E11 — división, resultado: 1 fila `Empaques del Centro`, idéntico a PostgreSQL):**
  ![RelaX E11](../capturas/p2_propio_relax_E11.jpg)

### 3. Capturas del segundo parcial
- **Página pública al abrir (datos móviles, `BD: conectada`):** ![Inicio público](../capturas/p2_propio_publica_inicio.jpg)
- **Registro completado desde URL pública (Cita #100):** ![Registro Cita 100](../capturas/p2_propio_registro_ok.jpg)
- **Comprobación de conexión backend ↔ BD (`/salud`):** ![Salud BD](../capturas/p2_propio_conexion_bd.jpg)
- **Verificación `SELECT` en PostgreSQL (`id_cita = 100` en `cita` y `cita_material`):** ![SELECT Cita 100](../capturas/p2_propio_select_bd.png)

---

## Tercer parcial — Sistema final funcionando

### 1. Reproducción y operaciones finales
- Levantar PostgreSQL 16 (`docker compose up -d`, puerto 5434), crear `app/.env` desde `app/.env.example`, correr `py -3 tests\test_validacion.py`, iniciar `app.py` (puerto 5050) y abrir túnel con `cloudflared tunnel --url http://127.0.0.1:5050`.
- **Funciones verificadas:** registro transaccional (`POST /api/citas`), detalle con materiales (`GET /api/citas/<id>`), filtro por estado (`GET /api/citas?estado=...`), cambio de estado `PROGRAMADA → EN_ANDEN` (`PATCH /api/citas/<id>/estado` usando el permiso mínimo `UPDATE (estado)` de `app_web`) y validación de reglas de negocio/dominio.

### 2. Capturas del tercer parcial (5 distintas)
1. **Acceso público desde Internet (`BD: conectada`):** ![Acceso público](../capturas/p2_propio_publica_inicio.jpg)
2. **Operación principal (registro de Cita #100 con 2 materiales):** ![Registro principal](../capturas/p2_propio_registro_ok.jpg)
3. **Datos guardados verificados en `psql` (`cita` y `cita_material`):** ![Datos en BD](../capturas/p2_propio_select_bd.png)
4. **Otra función (detalle de Cita #100 y actualización de estado a `EN_ANDEN`):** ![Cambio de estado](../capturas/p3_propio_otra_funcion.jpg)
5. **Validación en interfaz (rechazo de `hora_fin <= hora_inicio`) y pruebas unitarias (8/8 OK):**
   ![Validación web](../capturas/p3_propio_validacion.jpg)
   ![Pruebas unitarias](../capturas/p3_propio_tests.png)
