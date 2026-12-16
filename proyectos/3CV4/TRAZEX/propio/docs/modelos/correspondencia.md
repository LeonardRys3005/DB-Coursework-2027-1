# TRAZEX — Correspondencia entre el EER y el modelo relacional

TRAZEX administra expedientes documentales y el seguimiento de operaciones de comercio exterior mexicano para personal de un despacho. El alcance incluye clientes, empleados, políticas documentales por régimen, requisitos, documentos versionados, partidas, embarques, incidencias y eventos. No realiza validación legal automática ni cálculo fiscal.

## Modelos

- [ER — Chen](er.svg): proyección básica del dominio. Las especializaciones se muestran como asociaciones 1:0..1; la dependencia de identificación y las restricciones conjuntas se explicitan en el EER. Esta vista se reconstruye a partir del diseño v4.2, no se presenta como una entrega histórica de octubre.
- [EER — Chen](eer-chen.svg): entidades fuertes, débiles, atributos y relaciones, incluida la especialización disjunta y parcial.
- [EER — Crow’s Foot](eer-crows-foot.svg): representación conceptual alternativa; conserva los identificadores heredados, los atributos derivados y los teléfonos multivaluados como elementos del dominio, no como columnas físicas adicionales.
- [Grafo relacional](relacional.svg) y [esquema escrito](esquema-escrito.svg): representación del DDL fijado a la revisión `61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5`. El código [DDL base](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/01_esquema.sql) y la [migración](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/02_migracion.sql) son fuentes de las restricciones. El [diccionario de datos](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/documentacion/diccionario_de_datos.csv) aporta las descripciones de las columnas.

Se reutilizaron los archivos SVG de la exposición del 8 de diciembre de 2026, corrigiendo las líneas de participación de Chen y regenerando el grafo relacional y el esquema escrito. Se conservan las 17 tablas, 115 columnas, 17 PK, 9 restricciones UNIQUE que representan claves alternativas, 20 FK y 37 CHECK del DDL base. El EER contiene 16 conceptos (10 fuertes, 4 débiles por identificación, 2 subtipos), 17 relaciones ordinarias y una jerarquía.

## Transformación

| Entidad o elemento EER | Relación resultante | Clave primaria | Regla de la Práctica 3 |
|---|---|---|---|
| CLIENTE | `cliente` | `id_cliente` | 1 — entidad fuerte |
| EMPLEADO | `empleado` | `id_empleado` | 1 — entidad fuerte |
| REGIMEN_ADUANERO | `regimen_aduanero` | `id_regimen` | 1 — entidad fuerte |
| TIPO_DOCUMENTO | `tipo_documento` | `id_tipo_documento` | 1 — entidad fuerte |
| POLITICA_REQUISITOS | `politica_requisitos` | `id_politica` | 1 — entidad fuerte |
| REGLA_REQUISITO | `regla_requisito` | `id_politica, num_regla` | 8 — entidad débil |
| OPERACION | `operacion` | `id_operacion` | 1 — entidad fuerte |
| PARTIDA | `partida` | `id_operacion, num_partida` | 8 — entidad débil |
| REQUISITO_OPERACION | `requisito_operacion` | `id_requisito` | 1 — entidad fuerte |
| DOCUMENTO | `documento` | `id_documento` | 1 — entidad fuerte |
| VERSION_DOCUMENTO | `version_documento` | `id_documento, num_version` | 8 — entidad débil |
| FACTURA_COMERCIAL | `factura_comercial` | `id_documento, num_version` | 9A — subtipo |
| PEDIMENTO | `pedimento` | `id_documento, num_version` | 9A — subtipo |
| EMBARQUE | `embarque` | `id_embarque` | 1 — entidad fuerte |
| INCIDENCIA | `incidencia` | `id_incidencia` | 1 — entidad fuerte |
| EVENTO_OPERACION | `evento_operacion` | `id_operacion, secuencia` | 8 — entidad débil |
| CLIENTE.telefonos | `cliente_telefono` | `id_cliente, telefono` | 3 — multivaluado |

Las entidades débiles no se identifican de forma independiente: `regla_requisito` depende de la política, `partida` y `evento_operacion` dependen de la operación, y `version_documento` del documento. Cada una usa la PK de su propietaria más su discriminante local. `RESTRICT` conserva la historia y evita eliminar el padre con dependientes; la dependencia de identificación no exige necesariamente `CASCADE`.

El teléfono de CLIENTE es multivaluado: se transforma en una relación con PK conjunta `(id_cliente, telefono)`. Los tres atributos derivados (`valor_partida`, `estado_validacion_actual`, `avance_documental`) no se almacenan; las vistas de la migración calculan sus valores. No hay atributos compuestos ni asociaciones ordinarias ternarias o N:M en esta versión conceptual; `requisito_operacion` y `regla_requisito` son entidades con identidad y atributos propios, además de asociaciones a sus catálogos. La especialización se transforma mediante estrategia A, no como dos asociaciones ordinarias independientes.

## Claves foráneas y cardinalidades

En la tabla se usa la participación propia de cada entidad (convención mín–máx de Chen). El extremo de la FK admite NULL únicamente en FK01 y FK13. Una FK no impone por sí sola el mínimo de participaciones de su tabla referenciada. Para las dos FK de herencia, la cardinalidad 0..1 por subtipo se obtiene de la PK compuesta del subtipo.

| FK | Referencia desde | Referencia hacia | Participación origen : destino | ON DELETE | ON UPDATE |
|---|---|---|---|---|---|
| FK01 | `empleado(supervisor_id_empleado)` | `empleado(id_empleado)` | (0,1) : (0,N) | SET NULL | RESTRICT |
| FK02 | `politica_requisitos(id_regimen)` | `regimen_aduanero(id_regimen)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK03 | `regla_requisito(id_politica)` | `politica_requisitos(id_politica)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK04 | `regla_requisito(id_tipo_documento)` | `tipo_documento(id_tipo_documento)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK05 | `operacion(id_cliente)` | `cliente(id_cliente)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK06 | `operacion(responsable_id_empleado)` | `empleado(id_empleado)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK07 | `operacion(id_politica)` | `politica_requisitos(id_politica)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK08 | `partida(id_operacion)` | `operacion(id_operacion)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK09 | `requisito_operacion(id_operacion)` | `operacion(id_operacion)` | (1,1) : (1,N) | RESTRICT | RESTRICT |
| FK10 | `requisito_operacion(id_tipo_documento)` | `tipo_documento(id_tipo_documento)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK11 | `documento(id_requisito)` | `requisito_operacion(id_requisito)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK12 | `version_documento(id_documento)` | `documento(id_documento)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK13 | `version_documento(revisor_id_empleado)` | `empleado(id_empleado)` | (0,1) : (0,N) | RESTRICT | RESTRICT |
| FK14 | `embarque(id_operacion)` | `operacion(id_operacion)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK15 | `incidencia(id_operacion)` | `operacion(id_operacion)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK16 | `evento_operacion(id_operacion)` | `operacion(id_operacion)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK17 | `evento_operacion(actor_id_empleado)` | `empleado(id_empleado)` | (1,1) : (0,N) | RESTRICT | RESTRICT |
| FK18 | `factura_comercial(id_documento, num_version)` | `version_documento(id_documento, num_version)` | (1,1) : (0,1) | RESTRICT | RESTRICT |
| FK19 | `pedimento(id_documento, num_version)` | `version_documento(id_documento, num_version)` | (1,1) : (0,1) | RESTRICT | RESTRICT |
| FK20 | `cliente_telefono(id_cliente)` | `cliente(id_cliente)` | (1,1) : (0,N) | CASCADE | RESTRICT |

Ejemplos de reglas de negocio: cada operación corresponde a exactamente un cliente; un cliente puede no tener operaciones o tener varias. Cada versión pertenece a exactamente un documento; un documento puede estar registrado sin versión o tener varias. Cada operación debe contar al menos con un requisito documental. Cada empleado puede tener cero o un supervisor, y supervisar a cero o más empleados.

## Generalización y especialización

`VERSION_DOCUMENTO` es el supertipo. `FACTURA_COMERCIAL` y `PEDIMENTO` son subtipos disjuntos y parciales. Las versiones genéricas (por ejemplo, listas de empaque) no requieren pertenecer a ninguno. La estrategia A conserva el supertipo y crea una tabla por subtipo, con la misma PK `(id_documento, num_version)`, que también es FK hacia el supertipo. Cada subtipo tiene más de dos atributos propios. Esto evita repetir los atributos comunes y permite consultar todas las versiones sin exigir pertenencia a un subtipo. Las consultas de un subtipo concreto requieren reunir su tabla con el supertipo.

El discriminante de negocio es `tipo_documento.categoria_estructural`, alcanzable mediante `version_documento → documento → requisito_operacion → tipo_documento`. La regla es: FACTURA exige exclusivamente `factura_comercial`; PEDIMENTO exige exclusivamente `pedimento`; GENERICO no admite ninguno. Las PK y FK aseguran existencia y unicidad individual, no disyunción conjunta. La función `comprobar_subtipo()` y sus disparadores diferidos validan inserciones, modificaciones y eliminaciones en las tablas de versiones y subtipos. **Límite de la revisión implementada:** no cubren todas las modificaciones indirectas de la categoría o del camino de referencia, ni comprueban la clave OLD al mover un subtipo mediante UPDATE. La [migración adicional](../sql/05_refuerzo_eer.sql) incorpora `validar_integridad_eer_global()` y disparadores diferidos en las ocho tablas relevantes; comprueba la pertenencia correcta y exclusiva de cada versión, incluyendo cambios indirectos y claves anteriores. La cobertura se comprobó para los casos DML secuenciales ensayados; no se garantiza aquí concurrencia ni TRUNCATE.

## Restricciones y verificación

| Regla | Mecanismo presente | Alcance comprobado |
|---|---|---|
| Identidad de cada relación | PRIMARY KEY | Correspondencia estática de las 17 PK con el DDL. |
| Claves alternativas | UNIQUE + NOT NULL | Las 9 claves alternativas están identificadas y agrupadas; los atributos de cada clave compuesta no son claves individuales. |
| Integridad referencial | FOREIGN KEY | 20 referencias con orden y tipos compatibles; acciones referenciales identificadas. |
| Dominios | tipos SQL, NOT NULL, 37 CHECK | El DDL contiene las restricciones; consultar el script para sus expresiones exactas. |
| Mínimo de requisitos por operación | `abrir_operacion()`, `comprobar_requisitos()` y triggers diferidos | La función de apertura materializa los requisitos; la validación de operación/requisito exige correspondencia con una política que tiene una regla obligatoria. El mecanismo base no comprueba todos los cambios posteriores de `regla_requisito`; la migración adicional verifica globalmente la correspondencia con las reglas de política, incluidos los cambios de cantidad mínima. |
| Disyunción y parcialidad | PK/FK compuesta y `comprobar_subtipo()` | La migración adicional amplía la cobertura; las pruebas secuenciales confirman los casos positivos y negativos descritos arriba. |
| Atributos derivados | vistas `v_partida_valor`, `v_documento_actual`, `v_requisito_avance`, `v_operacion_avance` | No añaden columnas almacenadas. |

La correspondencia estructural se comprobó estáticamente sobre la revisión indicada. El 14 de diciembre de 2026 se ejecutó la revisión base y la migración adicional en PostgreSQL 16 aislado. [Pruebas](../sql/pruebas_eer.sql) y [salida registrada](../pruebas/postgres-pruebas.txt): siete casos adicionales superados y regresión original superada antes y después, con 17 tablas conservadas. Las pruebas anteriores se conservan como evidencia histórica en el [repositorio de TRAZEX](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/evidencias). Los resultados se limitan al DML secuencial ensayado. La revisión base del repositorio fuente permanece intacta; el refuerzo se entrega como script adicional en este portafolio. El prototipo no garantiza integralmente todas las reglas empresariales avanzadas de la especificación v4.2 (ciclos de supervisión, inmutabilidad completa del historial, vigencias de políticas, concurrencia y control de duplicados documentales).

## Preguntas que habilita el EER

1. ¿Qué versión de una factura o pedimento corresponde a un requisito de una operación y qué atributos específicos contiene?
2. ¿Qué partidas o eventos pertenecen a una operación determinada y cuál es su discriminante dentro del expediente?
3. ¿Qué versiones son genéricas y cuáles requieren atributos especializados, sin perder las versiones que no pertenecen a ningún subtipo?

## Fuentes

- Hurtado Avilés, G. (2026). *Unidad II, parte 1: Modelo entidad-relación; parte 2: Modelo ER extendido; parte 3: Del modelo EER al relacional*. Material docente, ESCOM-IPN. Convención escrita del esquema relacional: parte 3, diapositiva 6; convenciones de participación y de jerarquías: partes 1 y 2.
- ESCOM-IPN. (2026). *Práctica 2: Modelo entidad-relación extendido* y *Práctica 3: Transformación del modelo entidad-relación extendido al modelo relacional*.
- [Especificación conceptual TRAZEX v4.2](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/documentacion/arquitectura_v4_2.md).

Herramientas: edición de SVG y generación de grafo con Graphviz para mantener fuentes editables y referencias verificables; Se utilizó ChatGPT (OpenAI) durante el desarrollo y la documentación. No se atribuyen pruebas no realizadas.
