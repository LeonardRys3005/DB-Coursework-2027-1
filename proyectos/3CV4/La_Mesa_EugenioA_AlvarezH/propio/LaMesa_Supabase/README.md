# La Mesa — prototipo con Supabase y Netlify

## Estructura

- `index.html`: estructura de la página.
- `css/estilos.css`: diseño visual.
- `js/config.js`: URL y Publishable key de Supabase.
- `js/supabase.js`: conexión con Supabase JS v2.
- `js/app.js`: inicio de sesión y operaciones de lectura, búsqueda, inserción, actualización, eliminación y cálculos.
- `sql/01_esquema.sql`: definición de las seis tablas, tipos de datos, relaciones, restricciones e índices.
- `sql/02_datos_iniciales.sql`: inserción de empleados, platillos y mesas de demostración.

No se crean funciones SQL personalizadas, procedimientos almacenados ni triggers. La lógica de la aplicación está en JavaScript.

## 1. Preparar Supabase

1. Usa un proyecto Supabase vacío o una base preparada para esta versión.
2. Abre SQL Editor y ejecuta primero `sql/01_esquema.sql`.
3. Después ejecuta `sql/02_datos_iniciales.sql`.
4. En Project Settings → API Keys, copia la `Publishable key` (`sb_publishable_...`) o la antigua `anon`. Nunca uses `secret` ni `service_role` en el navegador.
5. Abre `js/config.js` y reemplaza `PEGA_AQUI_TU_PUBLISHABLE_KEY` por la Publishable key del mismo proyecto (empieza con `sb_publishable_`). También se acepta la antigua clave `anon` (normalmente empieza con `eyJ`). La URL del proyecto ya está configurada.

**Importante:** los SQL están pensados para una instalación nueva. Si ya existen tablas de una versión anterior, no ejecutes estos archivos encima sin revisar/migrar primero la estructura.

## 2. Publicar en Netlify

1. Conserva la carpeta completa `LaMesa_Supabase`.
2. Entra a https://app.netlify.com/drop.
3. Arrastra la carpeta completa; `index.html` debe quedar en la raíz.
4. Abre la dirección `*.netlify.app` que te proporcione Netlify.

## 3. Cuentas de demostración

| Puesto | Correo | Contraseña |
|---|---|---|
| Administrador | ari@lamesa.com | Ari1234 |
| Administrador | miguel@lamesa.com | Miguel1234 |
| Mesero | andrea@lamesa.com | Andrea1234 |
| Mesero | sofia@lamesa.com | Sofia1234 |
| Chef | marco@lamesa.com | Marco1234 |
| Chef | valeria@lamesa.com | Valeria1234 |

## 4. Funcionamiento

La página consulta y modifica directamente las tablas mediante Supabase JS. El inicio de sesión compara el correo y la contraseña desde `app.js`; los cálculos de pedidos y la lógica de las vistas también se ejecutan en JavaScript. No se utilizan llamadas `.rpc()` ni funciones SQL personalizadas.

- Público: consulta el menú y registra reservaciones.
- Mesero: crea pedidos y consulta los suyos.
- Chef: consulta los platillos asignados.
- Administrador: administra platillos, mesas, empleados, pedidos y reservaciones.

## 5. Acceso y seguridad

Al final de `01_esquema.sql` se incluye únicamente la configuración técnica mínima para que el rol `anon` pueda acceder a las tablas desde la API de Supabase: permisos CRUD y RLS desactivado. No contiene funciones ni lógica del restaurante. Es deliberadamente abierto para que el prototipo funcione sin autenticación de Supabase.

Las contraseñas se guardan como texto simple y se consultan desde el navegador. Cualquier persona con la clave pública puede leer o modificar los datos. Utiliza exclusivamente cuentas y datos ficticios; no uses información real de clientes ni contraseñas personales. Para producción se necesitarían Supabase Auth, contraseñas protegidas y políticas RLS basadas en identidad y rol.
