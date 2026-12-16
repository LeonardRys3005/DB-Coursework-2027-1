### 1. Conjunto F de dependencias funcionales (reglas del negocio)

Una dependencia funcional **X → Y** indica que si dos registros coinciden en los atributos de **X**, también deben coincidir en los de **Y** según las reglas del supermercado:

* **Persona:**
  * `Identificador` → `PrimerNombre`, `SegundoNombre`, `ApellidoPaterno`, `ApellidoMaterno`, `TipoPersona`
    * *Regla del negocio:* Cada persona tiene un identificador único que determina su nombre completo y el tipo de persona registrado.
* **Cliente:**
  * `Identificador` → `Identificador` (clave foránea hacia `Persona(Identificador)`)
    * *Regla del negocio:* Un cliente queda identificado unívocamente por su `Identificador` heredado de `Persona`.
* **Empleado:**
  * `Identificador` → `Puesto`
    * *Regla del negocio:* Cada empleado tiene un único puesto vigente asignado en el registro.
* **Proveedores:**
  * `Identificador` → `Calle`, `Ciudad`, `Num_Calle`
    * *Regla del negocio:* Cada proveedor tiene una única dirección registrada (`Calle`, `Ciudad`, `Num_Calle`).
* **PersonaTeléfono:**
  * `Identificador`, `Teléfono` → `Identificador`, `Teléfono`
    * *Regla del negocio:* Una persona puede tener varios teléfonos y el par identifica cada registro de contacto.
* **ClienteCorreo:**
  * `Identificador`, `Correo` → `Identificador`, `Correo`
    * *Regla del negocio:* Un cliente puede tener varios correos electrónicos; la pareja identifica cada fila.
* **ProveedorCorreo:**
  * `Identificador`, `Correo` → `Identificador`, `Correo`
    * *Regla del negocio:* Un proveedor puede tener varios correos electrónicos; la pareja identifica cada fila.
* **Productos:**
  * `Cod_Barra` → `Nombre`, `Marca`, `Precio`
    * *Regla del negocio:* Cada código de barras identifica un único producto con su nombre, marca (opcional) y precio.
* **Categoria:**
  * `Identificador` → `Nombre`
    * *Regla del negocio:* Cada identificador de categoría corresponde a un único nombre de categoría. (En el esquema actual la clave primaria es `(Cod_Barra, Identificador)`, por lo que `Nombre` depende en realidad de `Identificador` y no de `Cod_Barra`.)
* **Inventario:**
  * `Cod_Barra`, `Fecha_Actu` → `Cantidad`
    * *Regla del negocio:* Para cada producto y fecha de actualización existe una única cantidad registrada.
* **Surtir:**
  * `Cod_Barra`, `Identificador` → `Cod_Barra`, `Identificador`
    * *Regla del negocio:* La relación entre producto y proveedor queda determinada por el par (`Cod_Barra`, `Identificador`).
* **Venta:**
  * `Ticket` → `Identificador_cliente`, `Identificador_empleado`, `Total`, `Dia`, `Mes`, `Año`, `Empleadoventas`
    * *Regla del negocio:* Cada ticket identifica una venta con su cliente, el empleado que atendió, el total, la fecha desglosada y `Empleadoventas`.
  * `Identificador_empleado` → `Empleadoventas`
    * *Regla del negocio:* El identificador del empleado determina el dato de `Empleadoventas` asociado.
* **Incluir:**
  * `Ticket`, `Cod_Barra` → `Ticket`, `Cod_Barra`
    * *Regla del negocio:* Un producto aparece a lo sumo una vez en cada ticket en el esquema actual.

### 2. Cierre de atributos paso a paso y claves candidatas

Para calcular el cierre de un conjunto de atributos (se escribe con `+` arriba, por ejemplo `X⁺`), se parte de los mismos atributos y se agregan los que determinan las reglas cuyo lado izquierdo ya esté incluido. Si el cierre cubre todos los atributos de la tabla y ningún subconjunto más pequeño lo logra, es una **clave candidata**:

* **Persona:**
  * Inicio: `{Identificador}⁺` = `{Identificador}`.
  * Con `Identificador` → `PrimerNombre`, `SegundoNombre`, `ApellidoPaterno`, `ApellidoMaterno`, `TipoPersona`: cubre todos los atributos de `Persona`.
  * **Clave candidata:** `{Identificador}`.
* **Cliente:**
  * `{Identificador}⁺` = `{Identificador}`.
  * **Clave candidata:** `{Identificador}`.
* **Empleado:**
  * Inicio: `{Identificador}⁺` = `{Identificador}`.
  * Con `Identificador` → `Puesto`: `{Identificador}⁺` = `{Identificador, Puesto}`.
  * **Clave candidata:** `{Identificador}`.
* **Proveedores:**
  * Inicio: `{Identificador}⁺` = `{Identificador}`.
  * Con `Identificador` → `Calle`, `Ciudad`, `Num_Calle`: `{Identificador}⁺` = `{Identificador, Calle, Ciudad, Num_Calle}`.
  * **Clave candidata:** `{Identificador}`.
* **PersonaTeléfono:**
  * `{Identificador, Teléfono}⁺` = `{Identificador, Teléfono}`.
  * **Clave candidata:** `{Identificador, Teléfono}`.
* **ClienteCorreo:**
  * `{Identificador, Correo}⁺` = `{Identificador, Correo}`.
  * **Clave candidata:** `{Identificador, Correo}`.
* **ProveedorCorreo:**
  * `{Identificador, Correo}⁺` = `{Identificador, Correo}`.
  * **Clave candidata:** `{Identificador, Correo}`.
* **Productos:**
  * Inicio: `{Cod_Barra}⁺` = `{Cod_Barra}`.
  * Con `Cod_Barra` → `Nombre`, `Marca`, `Precio`: cubre todos los atributos de `Productos`.
  * **Clave candidata:** `{Cod_Barra}`.
* **Categoria** *(esquema actual)*:
  * Inicio: `{Cod_Barra, Identificador}⁺`.
  * Con `Identificador` → `Nombre`: `{Cod_Barra, Identificador, Nombre}`.
  * **Clave candidata actual:** `{Cod_Barra, Identificador}`.
* **Inventario:**
  * Inicio: `{Cod_Barra, Fecha_Actu}⁺`.
  * Con `Cod_Barra, Fecha_Actu` → `Cantidad`: `{Cod_Barra, Fecha_Actu, Cantidad}`.
  * **Clave candidata:** `{Cod_Barra, Fecha_Actu}`.
* **Surtir:**
  * `{Cod_Barra, Identificador}⁺` = `{Cod_Barra, Identificador}`.
  * **Clave candidata:** `{Cod_Barra, Identificador}`.
* **Venta:**
  * Inicio: `{Ticket}⁺` = `{Ticket}`.
  * Con `Ticket` → `Identificador_cliente`, `Identificador_empleado`, `Total`, `Dia`, `Mes`, `Año`, `Empleadoventas`: cubre todos los atributos de `Venta`.
  * **Clave candidata:** `{Ticket}`.
* **Incluir:**
  * `{Ticket, Cod_Barra}⁺` = `{Ticket, Cod_Barra}`.
  * **Clave candidata:** `{Ticket, Cod_Barra}`.


### 3. Forma normal de cada tabla en el esquema actual

* **1FN (Primera Forma Normal):** todas las tablas del esquema tienen atributos con valores atómicos (sin listas ni valores múltiples en una misma celda) y cuentan con clave primaria definida.
* **2FN (Segunda Forma Normal):** las tablas con clave primaria compuesta (`PersonaTeléfono`, `ClienteCorreo`, `ProveedorCorreo`, `Categoria`, `Inventario`, `Surtir`, `Incluir`) no presentan dependencias parciales de atributos no clave sobre parte de la clave; sin embargo, en `Categoria` la clave compuesta `(Cod_Barra, Identificador)` junto con `Nombre` mezcla la entidad de categoría con la relación producto-categoría.
* **3FN (Tercera Forma Normal) y BCNF:** las tablas `Persona`, `Cliente`, `Empleado`, `Proveedores`, `PersonaTeléfono`, `ClienteCorreo`, `ProveedorCorreo`, `Productos`, `Inventario`, `Surtir` e `Incluir` cumplen 3FN y BCNF (en cada dependencia funcional no trivial, el lado izquierdo es clave o superclave).
  * **Tabla que incumple 3FN:** `Venta`, debido a que `Empleadoventas` depende transitivamente de `Ticket` a través de `Identificador_empleado` (`Ticket → Identificador_empleado → Empleadoventas`), duplicando información asociada al empleado.

### 4. Transformación a 3FN y comprobación de BCNF

1. **En `Venta`:** se elimina la columna `Empleadoventas` para suprimir la dependencia transitiva `Ticket → Identificador_empleado → Empleadoventas`. La relación con el empleado se conserva mediante `Identificador_empleado` (clave foránea a `Empleado`).
2. **En `Categoria`:** se crea la tabla catálogo `Categoria_Catalogo(Id_Categoria, Nombre)` para almacenar una sola vez cada categoría y se relaciona con `Categoria` mediante clave foránea, evitando repetir `Nombre` en cada fila de producto-categoría.
3. **Comprobación de BCNF:** tras eliminar `Empleadoventas` de `Venta` y normalizar `Categoria`, cada determinante en las dependencias funcionales no triviales es clave o superclave en su tabla respectiva. No se pierden dependencias funcionales del negocio al permanecer las claves y referencias correspondientes, por lo que el esquema queda en **3FN y BCNF**.

### 5. Reunión sin pérdida y preservación de dependencias

* **Reunión sin pérdida (prueba de atributos comunes):** al descomponer una tabla en dos relaciones y reunirlas por sus atributos en común, no se generan tuplas espurias cuando el conjunto de atributos comunes es clave en al menos una de las dos relaciones resultantes.
  * Al enlazar `Venta` con `Empleado` mediante el identificador del empleado, dicho atributo es clave en `Empleado` (y en `Persona`), por lo que la reunión natural conserva exactamente las filas reales.
  * Al enlazar `Categoria` con `Categoria_Catalogo` por el identificador de categoría, ese identificador es clave primaria en `Categoria_Catalogo`, asegurando que no se produzcan combinaciones falsas.
* **Preservación de dependencias:** las dependencias funcionales del negocio quedan contenidas dentro de las tablas resultantes, permitiendo validar las reglas del dominio sin depender de uniones adicionales para cada regla.
