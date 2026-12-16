-- D'tailing Auto: relational schema (PostgreSQL). Matches the corrected EER.
BEGIN;

CREATE TABLE cliente (
  id_cliente SERIAL PRIMARY KEY,
  nombre     VARCHAR(100) NOT NULL,
  email      VARCHAR(120) UNIQUE CHECK (email LIKE '%_@_%.__%'),
  calle      VARCHAR(100) NOT NULL,
  colonia    VARCHAR(80)  NOT NULL,
  cp         CHAR(5)      NOT NULL CHECK (cp ~ '^[0-9]{5}$')
);

CREATE TABLE telefono_cliente (
  id_cliente INT NOT NULL REFERENCES cliente(id_cliente) ON DELETE CASCADE,
  telefono   VARCHAR(15) NOT NULL,
  PRIMARY KEY (id_cliente, telefono)
);

CREATE TABLE vehiculo (
  placa      VARCHAR(10) PRIMARY KEY,
  id_cliente INT NOT NULL REFERENCES cliente(id_cliente) ON DELETE RESTRICT,
  marca      VARCHAR(40) NOT NULL,
  modelo     VARCHAR(40) NOT NULL,
  anio       SMALLINT CHECK (anio BETWEEN 1950 AND 2100),
  color      VARCHAR(30)
);

CREATE TABLE empleado (
  id_empleado SERIAL PRIMARY KEY,
  nombre      VARCHAR(100) NOT NULL,
  puesto      VARCHAR(60)  NOT NULL,
  salario     NUMERIC(10,2) NOT NULL CHECK (salario > 0),
  tipo        VARCHAR(15) NOT NULL CHECK (tipo IN ('TECNICO','ADMINISTRATIVO','GERENTE')),
  UNIQUE (id_empleado, tipo)
);

CREATE TABLE tecnico (
  id_empleado  INT PRIMARY KEY,
  tipo         VARCHAR(15) NOT NULL DEFAULT 'TECNICO' CHECK (tipo = 'TECNICO'),
  especialidad VARCHAR(60) NOT NULL,
  FOREIGN KEY (id_empleado, tipo) REFERENCES empleado(id_empleado, tipo) ON DELETE CASCADE
);

CREATE TABLE administrativo (
  id_empleado INT PRIMARY KEY,
  tipo        VARCHAR(15) NOT NULL DEFAULT 'ADMINISTRATIVO' CHECK (tipo = 'ADMINISTRATIVO'),
  area        VARCHAR(60) NOT NULL,
  FOREIGN KEY (id_empleado, tipo) REFERENCES empleado(id_empleado, tipo) ON DELETE CASCADE
);

CREATE TABLE gerente (
  id_empleado INT PRIMARY KEY,
  tipo        VARCHAR(15) NOT NULL DEFAULT 'GERENTE' CHECK (tipo = 'GERENTE'),
  sucursal    VARCHAR(60) NOT NULL,
  FOREIGN KEY (id_empleado, tipo) REFERENCES empleado(id_empleado, tipo) ON DELETE CASCADE
);

CREATE TABLE servicio_catalogo (
  id_servicio     SERIAL PRIMARY KEY,
  nombre_servicio VARCHAR(80) NOT NULL UNIQUE,
  descripcion     TEXT,
  precio_base     NUMERIC(10,2) NOT NULL CHECK (precio_base >= 0)
);

CREATE TABLE orden_servicio (
  id_orden      SERIAL PRIMARY KEY,
  placa         VARCHAR(10) NOT NULL REFERENCES vehiculo(placa) ON DELETE RESTRICT,
  fecha_cita    TIMESTAMP,
  fecha_ingreso TIMESTAMP NOT NULL DEFAULT now(),
  estado        VARCHAR(15) NOT NULL DEFAULT 'ABIERTA'
                CHECK (estado IN ('ABIERTA','EN_PROCESO','TERMINADA','CANCELADA')),
  CHECK (fecha_cita IS NULL OR fecha_cita <= fecha_ingreso)
);

CREATE TABLE detalle_orden (
  id_orden       INT NOT NULL REFERENCES orden_servicio(id_orden) ON DELETE CASCADE,
  num_linea      INT NOT NULL CHECK (num_linea > 0),
  id_servicio    INT NOT NULL REFERENCES servicio_catalogo(id_servicio),
  id_tecnico     INT NOT NULL REFERENCES tecnico(id_empleado),
  precio_cobrado NUMERIC(10,2) NOT NULL CHECK (precio_cobrado >= 0),
  PRIMARY KEY (id_orden, num_linea)
);

CREATE TABLE producto_insumo (
  id_producto    SERIAL PRIMARY KEY,
  nombre_producto VARCHAR(80) NOT NULL,
  costo_unidad   NUMERIC(10,2) NOT NULL CHECK (costo_unidad >= 0),
  tipo           VARCHAR(15) NOT NULL CHECK (tipo IN ('CONSUMIBLE','HERRAMIENTA')),
  UNIQUE (id_producto, tipo)
);

CREATE TABLE consumible (
  id_producto INT PRIMARY KEY,
  tipo        VARCHAR(15) NOT NULL DEFAULT 'CONSUMIBLE' CHECK (tipo = 'CONSUMIBLE'),
  stock       INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
  FOREIGN KEY (id_producto, tipo) REFERENCES producto_insumo(id_producto, tipo) ON DELETE CASCADE
);

CREATE TABLE herramienta (
  id_producto   INT PRIMARY KEY,
  tipo          VARCHAR(15) NOT NULL DEFAULT 'HERRAMIENTA' CHECK (tipo = 'HERRAMIENTA'),
  estado_mantto VARCHAR(20) NOT NULL DEFAULT 'OPERATIVA'
                CHECK (estado_mantto IN ('OPERATIVA','EN_MANTENIMIENTO','BAJA')),
  FOREIGN KEY (id_producto, tipo) REFERENCES producto_insumo(id_producto, tipo) ON DELETE CASCADE
);

CREATE TABLE utilizar (
  id_orden      INT NOT NULL REFERENCES orden_servicio(id_orden) ON DELETE CASCADE,
  id_producto   INT NOT NULL REFERENCES producto_insumo(id_producto),
  cantidad_usada NUMERIC(8,2) NOT NULL CHECK (cantidad_usada > 0),
  PRIMARY KEY (id_orden, id_producto)
);

-- Derived attribute: computed, not stored
CREATE VIEW v_orden_total AS
SELECT o.id_orden, COALESCE(SUM(d.precio_cobrado), 0) AS monto_total
FROM orden_servicio o LEFT JOIN detalle_orden d USING (id_orden)
GROUP BY o.id_orden;

-- Totality of the specializations (cannot be declarative)
CREATE FUNCTION chk_empleado_subtipo() RETURNS trigger AS $$
BEGIN
  IF (NEW.tipo = 'TECNICO'        AND NOT EXISTS (SELECT 1 FROM tecnico        WHERE id_empleado = NEW.id_empleado))
  OR (NEW.tipo = 'ADMINISTRATIVO' AND NOT EXISTS (SELECT 1 FROM administrativo WHERE id_empleado = NEW.id_empleado))
  OR (NEW.tipo = 'GERENTE'        AND NOT EXISTS (SELECT 1 FROM gerente        WHERE id_empleado = NEW.id_empleado))
  THEN
    RAISE EXCEPTION 'Empleado % de tipo % sin fila en su subtipo', NEW.id_empleado, NEW.tipo;
  END IF;
  RETURN NULL;
END $$ LANGUAGE plpgsql;

CREATE CONSTRAINT TRIGGER trg_empleado_subtipo
AFTER INSERT ON empleado DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW EXECUTE FUNCTION chk_empleado_subtipo();

CREATE FUNCTION chk_producto_subtipo() RETURNS trigger AS $$
BEGIN
  IF (NEW.tipo = 'CONSUMIBLE'  AND NOT EXISTS (SELECT 1 FROM consumible  WHERE id_producto = NEW.id_producto))
  OR (NEW.tipo = 'HERRAMIENTA' AND NOT EXISTS (SELECT 1 FROM herramienta WHERE id_producto = NEW.id_producto))
  THEN
    RAISE EXCEPTION 'Producto % de tipo % sin fila en su subtipo', NEW.id_producto, NEW.tipo;
  END IF;
  RETURN NULL;
END $$ LANGUAGE plpgsql;

CREATE CONSTRAINT TRIGGER trg_producto_subtipo
AFTER INSERT ON producto_insumo DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW EXECUTE FUNCTION chk_producto_subtipo();

COMMIT;
