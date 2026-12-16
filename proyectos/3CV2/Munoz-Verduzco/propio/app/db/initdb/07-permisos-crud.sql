-- =====================================================================
-- 07-permisos-crud.sql · Ajuste para el CRUD web
-- En la Práctica 4 (permisos.sql) el rol de la aplicación NO podía borrar
-- veterinarios. El CRUD de veterinarios sí ofrece "Eliminar", así que se
-- concede ese único permiso extra. (Si hay citas, la base lo sigue
-- impidiendo por la llave foránea ON DELETE RESTRICT.)
-- =====================================================================
GRANT DELETE ON veterinario TO rol_app;
