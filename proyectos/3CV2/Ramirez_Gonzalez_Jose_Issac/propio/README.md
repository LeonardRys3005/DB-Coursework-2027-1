# Proyecto Propio — Sistema de Prevención de Apagones (CFE)

* **Autor:** Ramírez González José Issac (Grupo 3CV2)
* **URL Pública de la Aplicación:** [COMPLETAR: Pegar URL pública desplegada]
* **Repositorio del Proyecto Propio:** [COMPLETAR: Pegar URL del repositorio de tu sistema eléctrico]

---

## Primer Parcial: Diseño y Landing Page

### 1. Planteamiento del Problema, Usuarios y Alcance
* **Problema:** En la red de distribución eléctrica, las fallas en transformadores de distribución provocan apagones que afectan colonias o cuadras completas. Actualmente, gran parte de la atención es reactiva tras el reporte ciudadano.
* **A quién le sirve:** Operadores de centros de control, supervisores y cuadrillas técnicas de la Comisión Federal de Electricidad (CFE), así como indirectamente a los usuarios domésticos y comerciales conectados a la red de media/baja tensión.
* **Alcance:** Plataforma interna de análisis operativo que centraliza la topología eléctrica (subestación -> transformador -> suministro), monitorea lecturas periódicas de carga (`lectura_carga`) contra umbrales configurados, genera alertas preventivas antes de la falla y gestiona reportes ciudadanos (por servicio o ubicación) mediante órdenes de trabajo auditables con cumplimiento de SLA.

### 2. Modelos Conceptual (ER / EER) y Conversión al Modelo Relacional
El **Transformador** actúa como entidad central que conecta la infraestructura física con los reportes y la atención técnica:

* **Entidades Fuertes:** `alcaldia`, `subestacion`, `transformador`, `suministro`, `reporte`, `cuadrilla`, `tecnico`, `supervisor`.
* **Entidades Débiles:**
  * `colonia` (débil respecto a `alcaldia`, clave compuesta `(id_alcaldia, nombre_colonia)`).
  * `lectura_carga` (débil respecto a `transformador`, identificada por `(id_transformador, fecha_hora)`).
  * `orden_trabajo` (débil por existencia respecto a `reporte`, vinculada mediante `id_reporte`).
* **Jerarquía de Especialización (`reporte`):**
  * **Supertipo:** `reporte` (`id_reporte`, `folio_institucional`, `origen_reporte`, `fecha_hora`, `tipo_falla`, `descripcion`, `estatus`, dirección y `id_transformador`).
  * **Subtipos:** `reporte_por_servicio` (`numero_servicio`, `telefono_contacto`, `medio_reporte`), `reporte_por_ubicacion` (`latitud`, `longitud`, `radio_afectacion_m`) y `reporte_preventivo` (`porcentaje_carga`, `umbral_configurado`, `estado_operativo`).
  * **Tipo de jerarquía y garantía:** Participación **total** y **disjunta** (implementada mediante tablas separadas por subtipo que heredan `id_reporte` como `PRIMARY KEY` y `FOREIGN KEY` hacia `reporte(id_reporte)` con `ON DELETE CASCADE`, discriminadas por `origen_reporte`).
* **Relaciones y Atributos de Relación:**
  * `auditoria_atencion` (relación entre `orden_trabajo` y `supervisor` con atributos `fecha_auditoria` y `cumplio_sla`).
  * `tecnico_especialidad` y `cuadrilla_telefono` (atributos multivaluados normalizados en tablas independientes).
* **Esquema y DDL:** Guardado en [`sql/schema.sql`](./sql/schema.sql).

### 3. Landing Page y Evidencias Visuales (Primer Parcial)
* **URL de Landing Page:** [COMPLETAR: URL pública de portada del 1er parcial]
* ![Diagrama ER](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Modelo Entidad-Relación (ER) inicial del sistema de prevención de apagones.
* ![Diagrama EER](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Modelo Entidad-Relación Extendido (EER) detallando entidades débiles (`colonia`, `lectura_carga`, `orden_trabajo`) y la especialización de `reporte`.
* ![Modelo Relacional](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Diagrama del esquema relacional con claves primarias, foráneas e índices.
* ![Landing Page Pública](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Portada web publicada del proyecto en el primer parcial.

---

## Segundo Parcial: Aplicación Conectada y Normalización

### 1. Conexión Web con Backend y SGBD
* **URL Pública:** [COMPLETAR: URL pública de la aplicación]
* **Prueba de Operación:** Se realizó el registro de un reporte preventivo/ciudadano desde fuera de la red local, verificando su persistencia mediante consulta directa por clave primaria (`SELECT * FROM reporte WHERE id_reporte = ...;`).

### 2. Diagrama de Arquitectura
* **Flujo de comunicación:** `Navegador del usuario (HTTPS)` -> `[COMPLETAR: Túnel / Hosting / Proxy]` -> `Backend / API ([COMPLETAR: Tecnología y versión])` -> `SGBD ([COMPLETAR: Motor y versión])`.
* ![Diagrama de Arquitectura](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Arquitectura de despliegue indicando componentes, versiones, red privada del SGBD e ingreso de tráfico desde Internet.

### 3. Capturas de Operación (Segundo Parcial)
* ![Apertura Página Pública](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Vista inicial de la aplicación accedida desde Internet.
* ![Registro Completado](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Confirmación en interfaz web tras enviar un registro de prueba.
* ![Conexión Backend-SGBD](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Evidencia de conexión activa entre el backend y el gestor de base de datos.
* ![Consulta SELECT por clave](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Consulta `SELECT` comprobando el almacenamiento del registro de prueba por su clave primaria.

### 4. Normalización (3FN / FNBC) y Álgebra Relacional (Prácticas 6, 7 y 8)
* **Decisión de Normalización (`transformador` y `colonia`):**
  * *Dependencias funcionales:* En la entidad `transformador`, `id_transformador -> numero_serie_cfe, capacidad_kva, tipo_instalacion, latitud, longitud, id_subestacion, id_alcaldia, nombre_colonia`. Asimismo, `numero_serie_cfe` es clave candidata alterna (`numero_serie_cfe -> id_transformador`).
  * *Justificación de 3FN y comprobación FNBC:* Al separar `alcaldia(id_alcaldia, nombre)` y `colonia(id_alcaldia, nombre_colonia)` de `transformador`, se eliminó la dependencia transitiva `id_transformador -> id_alcaldia -> nombre_alcaldia`. Todas las dependencias funcionales no triviales en estas tablas tienen como determinante una superclave, cumpliendo **3FN** y **FNBC**. De igual forma, `cuadrilla_telefono` y `tecnico_especialidad` garantizan **1FN** y **FNBC** al aislar atributos multivaluados.
* **Consulta comparada en RelaX y SQL:**
  * *Álgebra Relacional (RelaX):* `π folio_institucional, tipo_falla, estatus, numero_serie_cfe ( σ estatus = 'ABIERTO' (reporte) ⋈ reporte.id_transformador = transformador.id_transformador transformador )`
  * *SQL Equivalente:*
    ```sql
    SELECT r.folio_institucional, r.tipo_falla, r.estatus, t.numero_serie_cfe
    FROM reporte r
    JOIN transformador t ON r.id_transformador = t.id_transformador
    WHERE r.estatus = 'ABIERTO';
    ```
  * ![Comparación RelaX y SQL](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
    * *Pie de figura:* Ejecución y equivalencia de resultados entre RelaX y SQL.

---

## Tercer Parcial: Sistema Final y Evidencias Integradas

### 1. Versión Final y Guía de Reproducción
* **URL Final en Producción:** [COMPLETAR: URL pública final]
* **Pasos para reproducir el entorno:**
  1. Clonar el repositorio del proyecto propio: `git clone [COMPLETAR_URL_REPO]`
  2. Ejecutar el script DDL (`sql/schema.sql`) y verificación (`sql/verify.sql`) en el SGBD.
  3. Configurar las variables de entorno de conexión (`.env.example` -> `.env`, sin credenciales en el repositorio).
  4. Iniciar el servidor backend y abrir la aplicación web.

### 2. Capturas de la Versión Final Funcionando (5 Capturas)
* ![Acceso público final](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Acceso público desde Internet a la versión final del sistema.
* ![Operación principal - Alertas/Reportes](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Monitoreo de carga de transformadores y generación de alerta preventiva/reporte.
* ![Datos persistidos en BD](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Consulta en el SGBD mostrando los registros y órdenes de trabajo almacenadas.
* ![Asignación de cuadrilla y SLA](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Flujo de atención de orden de trabajo y auditoría de cumplimiento de SLA.
* ![Validación / Vista analítica](https://img.shields.io/static/v1?label=&message=Screenshot%20not%20submitted&color=6E7781&style=for-the-badge)
  * *Pie de figura:* Consulta de vista operativa (`v_orden_tiempos`) o validación de restricciones de integridad.

### 3. Modelos Finales y Prácticas Aplicables
* **Modelos Finales:** [COMPLETAR: Enlaces a los archivos editables y vistas finales de EER y Relacional].
* **Prácticas Aplicables (hasta Práctica 11/12) y Actividades Adicionales:** [COMPLETAR: Enlaces a prácticas integradas y pruebas adicionales].
