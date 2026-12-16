# Semanal Autos

[Portafolio](../README.md) · [Parcial 1](#parcial-1) · [Parcial 2](#parcial-2) · [Parcial 3](#parcial-3) · [Reproducción](#reproducción)

[Aplicación en Render](https://semanal-autos.onrender.com/) · [Página pública](https://danonnninoooo.github.io/practica-1-bases-de-datos/) · [Código y SQL](https://github.com/Danonnninoooo/practica-1-bases-de-datos/tree/561333f96fb610c0465d79973fed89e3e1a94e6b) · [Equipo](../README.md#equipo)

## Parcial 1

Una arrendadora necesita saber quién tiene cada auto, qué semana pagó y cuándo se revisó la unidad. El personal administrativo registra clientes y consulta disponibilidad. Los mecánicos documentan el mantenimiento. El prototipo web permite consultar el catálogo y registrar clientes. Los contratos, los pagos y las reparaciones se trabajan también en SQL.

| Diseño conceptual | Diseño e información pública |
| --- | --- |
| [![ER clásico corregido de la renta semanal](docs/img/parcial-1/01-er.svg)](docs/img/parcial-1/01-er.svg) | [![EER corregido con especialización de EMPLEADO](docs/img/parcial-1/02-eer.svg)](docs/img/parcial-1/02-eer.svg) |
| **1 · ER.** Modelo clásico con entidades, atributos, relaciones y cardinalidades; EMPLEADO es una sola entidad, con tipo y atributos específicos. [Ejercicio original, página 5](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica1/ejercicios-2b-5.pdf#page=5). | **2 · EER.** EMPLEADO se especializa de forma total (doble línea) y disjunta (círculo d) en MECÁNICO y ADMINISTRATIVO; solo MECÁNICO participa en revisiones y reparaciones. [Práctica 2](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/diagramas_BD.pdf). |
| [![Modelo relacional del primer parcial](docs/img/parcial-1/03-relacional.png)](docs/img/parcial-1/03-relacional.png) | [![Página de presentación en GitHub Pages](docs/img/parcial-1/04-landing-publica.jpg)](docs/img/parcial-1/04-landing-publica.jpg) |
| **3 · Relacional.** Primera transformación a tablas. [Práctica 3](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica3/proyecto-propio/Transformacion.pdf). | **4 · Página pública.** Integrantes, diagramas y enlaces en [danonnninoooo.github.io/practica-1-bases-de-datos](https://danonnninoooo.github.io/practica-1-bases-de-datos/). [Práctica 3.1 · Portada actualizada](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/0b43d2bb0ecef13d06dfe750626e1ce5e6f8c9bb/index.html). |

### De las entidades a las tablas

La empresa define el contexto de esta instalación. Se modela una sola arrendadora. La renta se convirtió en un contrato para conservar el historial y los tipos de inspección pasaron a una entidad dependiente de cada revisión.

[DDL de las 13 tablas](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica3/sql/esquema.sql) · [Diccionario inicial](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica3/proyecto-propio/diccionario-de-datos.pdf) · [Dominios y cierres](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica4/migraciones/001-dominios.sql) · [Cilindradas](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica4/migraciones/002-motores-mx.sql) · [Modelo editable](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/exposicion/modelo-relacional.drawio) · [Modelo legible](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/exposicion/modelo-relacional.md)

| Entidad o relación | Claves, atributos y reglas en PostgreSQL |
| --- | --- |
| `cliente` y `cliente_telefono` | `cod_cliente` identifica a la persona. El nombre y el domicilio se descomponen en columnas. CURP y correo son únicos. La cuenta es opcional. La clave del teléfono combina cliente y número de diez dígitos. Permite varios números distintos por cliente. |
| `modelo` y `vehiculo` | Cada VIN de 17 caracteres apunta a un `id_modelo`. El vehículo conserva año y color. Un modelo puede repetirse en varias unidades. Marca, nombre y litros identifican la versión de catálogo. |
| `contrato` | La clave `id_contrato` relaciona un cliente y un VIN con fecha de inicio, cuota y estado. Dos índices únicos parciales impiden más de un contrato vigente por cliente o vehículo. Solo un contrato cerrado lleva `fecha_cierre`, igual o posterior al inicio. |
| `pago_semanal` | Cada pago depende de un contrato. La clave compuesta `(id_contrato, num_semana)` evita registrar dos pagos para la misma semana de un contrato. Se guardan fecha y monto positivo. |
| `empleado`, `mecanico` y `administrativo` | El supertipo conserva código, nombre, apellido, ingreso y tipo. Cada subtipo usa el código como clave primaria y referencia el par `(cod_empleado, tipo)`. El mecánico guarda especialidad y certificación. El administrativo guarda área y turno. |
| `revision` e `inspeccion` | Cada folio apunta a una unidad y un mecánico. `UNIQUE (vin, fecha)` evita una segunda revisión diaria. Calificaciones de 1 a 20. La clave `(folio, tipo)` limita cada revisión a una inspección visual, una mecánica y una de fuerza. |
| `refaccion` y `reparacion` | La refacción tiene código, nombre único y costo. La relación ternaria usa `(cod_empleado, vin, cod_refaccion, fecha)` como clave. Cantidad positiva y costo no negativo. |

**Dos límites del DDL.** La especialización de empleado es total y disjunta en el EER. Las claves foráneas compuestas y el valor fijo de `tipo` impiden pertenecer a dos subtipos. El empleado aún puede existir sin fila hija. La base tampoco obliga a completar las tres inspecciones. Para imponer ambos mínimos haría falta validar la transacción completa.

La vista `v_vehiculo_condicion` toma la última calificación por VIN. Los modelos se eligieron del catálogo vPIC de NHTSA y se documentaron las cilindradas por separado. Las unidades, clientes y operaciones de demostración son sintéticos.

[Práctica 4 · Fuente](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica4/fuente.md) · [Motores](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica4/motores-mx.md) · [Carga](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica4/poblar/poblar.sh) · [Práctica 5 · Integridad](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica5/auditoria-integridad.md) · [Edición de datos](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica5/edicion-de-valores.md)

## Parcial 2

### Comprobación del alta

En la prueba remota, el formulario recibió el código **2**. En pgAdmin se buscó el correo único `carlos.demo01@example.com` y se obtuvo el mismo cliente. En una nueva ejecución se usa la clave que devuelva el formulario.

| Operación en la web | Comprobación |
| --- | --- |
| [![Inicio de la aplicación en Render](docs/img/parcial-2/01-app-entrada.png)](docs/img/parcial-2/01-app-entrada.png) | [![Respuesta del alta con el código de cliente](docs/img/parcial-2/02-app-registro.png)](docs/img/parcial-2/02-app-registro.png) |
| **1 · Acceso.** La aplicación abre desde el dominio de Render. | **2 · Alta.** El formulario muestra el registro guardado y su código. |
| [![Catálogo consultado desde PostgreSQL](docs/img/parcial-2/03-backend-sgbd.png)](docs/img/parcial-2/03-backend-sgbd.png) | [![Consulta de pgAdmin por correo de prueba](docs/img/parcial-2/04-select-registro.png)](docs/img/parcial-2/04-select-registro.png) |
| **3 · Lectura.** El catálogo consume [GET /api/vehiculos](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/web/app.py#L159-L179). La consulta une unidades y modelos, y obtiene el estado del contrato. | **4 · Persistencia.** El SELECT en PostgreSQL devuelve el código 2 al filtrar por el correo de la demostración. |

[Verificación por código y conteo de teléfonos](sql/verificar-alta.sql) · [Operación en Flask](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/web/app.py#L181-L217) · [Formulario y respuesta](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/index.html#L246-L270) · [Evidencias originales](https://github.com/Danonnninoooo/practica-1-bases-de-datos/tree/561333f96fb610c0465d79973fed89e3e1a94e6b/web/evidencias)

### Arquitectura del despliegue

[![Arquitectura desde el navegador hasta PostgreSQL en Neon](docs/arquitectura.png)](docs/arquitectura.png)

[Diagrama editable](docs/arquitectura.svg) · [Dockerfile](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/web/Dockerfile) · [Versiones](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/web/requirements.txt) · [Configuración documentada](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/web/README.md)

La entrada pública es HTTPS en el dominio de Render. El contenedor sirve la interfaz y la API con Gunicorn y Flask. La conexión de psycopg a Neon usa TLS y un rol de aplicación. El navegador desconoce las credenciales del gestor. Este despliegue prescinde de túneles y de abrir puertos de la red doméstica. La ruta `/healthz` verifica el proceso. La ruta protegida `/api/health` sí consulta la base.

### Prácticas 6 a 8

Si guardáramos la marca en cada auto, corregir una sola versión obligaría a modificar varias filas. En la relación ampliada, la clave candidata es `vin` y se cumple `vin → id_modelo → marca, nombre, litros_motor`. El determinante intermedio identifica el modelo pero puede corresponder a muchas unidades, lo que viola 3FN.

Separamos `vehiculo(vin, color, anio, id_modelo)` y `modelo(id_modelo, marca, nombre, litros_motor)`. La reunión es sin pérdida porque el atributo común es clave en `modelo`. Bajo estas dependencias, los determinantes de cada tabla son superclaves y ambas cumplen BCNF. Con cilindrada conocida también es candidata la terna de marca, nombre y litros. PostgreSQL usa `UNIQUE NULLS NOT DISTINCT` cuando se desconoce la cilindrada.

**Consulta 07.** ¿Qué marca y modelo corresponden al vehículo de prueba? La reunión combina 240 vehículos con 73 modelos. Seleccionar el VIN y proyectar tres columnas devuelve una fila en ambos motores, **TEST0000000000001 · Chevrolet · Aveo**.

```sql
SELECT v.vin, m.marca, m.nombre
FROM vehiculo AS v JOIN modelo AS m ON v.id_modelo = m.id_modelo
WHERE v.vin = 'TEST0000000000001';
```

En RelaX se evaluó `π vin, marca, nombre (σ vin = 'TEST0000000000001' (vehiculo ⋈ modelo))`.

[Normalización](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/normalizacion.md) · [Álgebra y SQL](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/algebra.md) · [Resultado en RelaX](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/evidencias/13-relax-join.png) · [Comparación](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica6-8/evidencias/14-comparacion-sql-relax.png)

## Parcial 3

### Sistema publicado

[Aplicación de Semanal Autos](https://semanal-autos.onrender.com/) · [Versión de referencia del servicio](https://github.com/Danonnninoooo/practica-1-bases-de-datos/tree/f32db18b496a12e81adc895210c84275f092ddc3/web) · [Código de la aplicación](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/web/app.py)

| Acceso público en Render | Alta de prueba confirmada por la aplicación |
| --- | --- |
| [![Portada de Autos con el dominio público](docs/img/parcial-3/01-acceso.png)](docs/img/parcial-3/01-acceso.png) | [![Confirmación del alta del cliente 6](docs/img/parcial-3/02-alta.png)](docs/img/parcial-3/02-alta.png) |

La aplicación devolvió el código **6** y el correo ficticio `demo186047@ejemplo.test`. Una consulta posterior a `/api/clientes/6` recuperó el mismo código, correo y teléfono.

| Consulta del cliente por la API | Catálogo filtrado | Validación del alta |
| --- | --- | --- |
| [![Respuesta JSON del cliente 6](docs/img/parcial-3/03-consulta.png)](docs/img/parcial-3/03-consulta.png) | [![Cinco Nissan sin contrato vigente](docs/img/parcial-3/04-catalogo.png)](docs/img/parcial-3/04-catalogo.png) | [![Rechazo del registro repetido](docs/img/parcial-3/05-validacion.png)](docs/img/parcial-3/05-validacion.png) |
| La consulta devuelve el registro guardado. | El filtro muestra cinco Nissan sin contrato vigente entre 240 vehículos. | Al reenviar el formulario, la aplicación informa que la CURP o el correo ya existen. |

### Procedimientos y pruebas de laboratorio

La prueba de renta usa una base aislada. Al ingresar el contrato `990001` se genera su primer pago de $2,300. Si se intenta registrar otro contrato con un pago anterior a su inicio, el disparador rechaza la operación completa.

| Paso de la prueba | Contratos | Pagos | Resultado |
| --- | ---: | ---: | --- |
| Carga inicial | 240 | 960 | Datos de prueba |
| Alta válida | 241 | 961 | Primer pago registrado |
| Segundo intento con fecha inválida | 241 | 961 | SQLSTATE 23514 y cero contratos inválidos |
| Cierre válido del primer contrato | 241 | 961 | CERRADO el 8 de enero de 2026 |
| ROLLBACK de la prueba | 240 | 960 | Conteos iniciales restaurados |

[Procedimientos y permisos](docs/img/parcial-3/procedimientos.png) · [Integración](docs/img/parcial-3/integracion.png) · [Registro de la ejecución](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/resultados-integracion-total.txt#L3592-L3651) · [Prueba SQL](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/consultas/06-pruebas-procedimientos.sql)

En el laboratorio, las migraciones 003 a 008 agregan vistas, historial de pagos, una tabla de rendimiento, un índice, disparadores, auditoría de color y procedimientos. El campo `contrato.pagos_registrados` cuenta pagos operativos. Se muestran por separado los objetos del laboratorio porque no se ha confirmado su instalación en Neon.

[Modelo físico actualizado](docs/modelo-fisico.png) · [Fuente editable Graphviz](docs/modelo-fisico.dot) · [Migraciones](https://github.com/Danonnninoooo/practica-1-bases-de-datos/tree/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/migraciones) · [DBML del dominio](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/exposicion/modelo-relacional.dbml)

**Rendimiento.** Sobre 300,000 vehículos sintéticos, una ejecución de la consulta por color y año pasó de 31.166 ms a 7.697 ms al agregar un índice compuesto. Los tiempos dependen de la máquina y de la caché.

[Prácticas 9 a 12](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/README.md) · [27 consultas](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/consultas.md) · [Rendimiento](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/rendimiento.md) · [Disparadores](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/disparadores.md) · [Procedimientos](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/procedimientos.md) · [Consultas individuales de Daniel](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/practica9-12/integrantes/daniel-patino-farias.md)

## Reproducción

Con Docker Compose y Bash, en una carpeta de trabajo nueva, se pueden repetir las pruebas de integración. El script reconstruye **bases de laboratorio** dentro de su contenedor. Usa una reconstrucción didáctica de Universidad y un extracto de Sismos. La aplicación pública usa otra base.

```bash
git clone https://github.com/Danonnninoooo/practica-1-bases-de-datos.git
cd practica-1-bases-de-datos
git checkout 561333f96fb610c0465d79973fed89e3e1a94e6b
bash practica9-12/integrar-todo.sh
```

Para la aplicación local, el [montaje web](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/web/README.md) presupone PostgreSQL 16 en `pg-curso`, base `practica45`, puerto 5432, las 13 tablas y el rol de aplicación. Crear `web/.env` a partir del [ejemplo](https://github.com/Danonnninoooo/practica-1-bases-de-datos/blob/561333f96fb610c0465d79973fed89e3e1a94e6b/web/.env.example) y definir las credenciales fuera del repositorio. Desde la raíz ejecutar `docker compose --env-file web/.env -f web/compose.yaml up --build -d`. Abrir `http://localhost:8081/` y verificar el alta por su código. La referencia de código corresponde a la rama de despliegue. La revisión activa del servidor se comprueba en el panel de Render.

[Volver al portafolio](../README.md) · [Continuar con Sismos](../principal/README.md)
