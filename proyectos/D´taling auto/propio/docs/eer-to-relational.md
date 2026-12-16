# EER → relational traceability (D'tailing Auto)

Assumptions to confirm: employee and product specializations are **total and disjoint**; no company/fleet clients; payments out of scope.

| EER element | Relational representation | Where the rule is enforced |
|---|---|---|
| CLIENTE (strong) | `cliente` | PK |
| Composite attribute `direccion` | columns `calle`, `colonia`, `cp` | NOT NULL |
| Multivalued `telefono` | table `telefono_cliente(id_cliente, telefono)` | composite PK |
| VEHÍCULO, POSEER (1:N) | `vehiculo.id_cliente` FK | NOT NULL (min. participation 1) |
| GENERAR (1:N) | `orden_servicio.placa` FK | NOT NULL |
| DETALLE_ORDEN (weak) + TIENE | `detalle_orden` PK `(id_orden, num_linea)` | FK `ON DELETE CASCADE` |
| REFERENCIA | `detalle_orden.id_servicio` FK | NOT NULL |
| EJECUTA | `detalle_orden.id_tecnico` FK → `tecnico` | NOT NULL: one technician per line |
| UTILIZAR (N:M) + `cantidad_usada` | table `utilizar` | composite PK, `CHECK (cantidad_usada > 0)` |
| Derived `monto_total` | view `v_orden_total` (SUM of `precio_cobrado`) | computed, not stored |
| EMPLEADO specialization (total, disjoint) | `empleado` + `tecnico`, `administrativo`, `gerente`, same PK | disjoint: `tipo` column + composite FK `(id, tipo)`; total: deferred constraint trigger |
| PRODUCTO_INSUMO specialization (total, disjoint) | `producto_insumo` + `consumible`, `herramienta` | same mechanism |

Why a trigger for totality: declarative SQL cannot require that a supertype row has a matching subtype row. A `DEFERRABLE INITIALLY DEFERRED` constraint trigger checks it at COMMIT, so both rows can be inserted in one transaction.
