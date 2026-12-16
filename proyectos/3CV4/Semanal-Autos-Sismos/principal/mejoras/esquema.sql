-- Extensión de análisis local. SQLite, datos de México y corte M >= 4.5.
PRAGMA foreign_keys = ON;

CREATE TABLE registro (
    id TEXT PRIMARY KEY NOT NULL,
    fuente TEXT NOT NULL CHECK (fuente IN ('SSN','USGS')),
    anio INTEGER NOT NULL,
    celda TEXT NOT NULL,
    magnitud REAL NOT NULL,
    tipo TEXT,
    rol TEXT NOT NULL CHECK (rol IN ('isolated','main','associated'))
);
CREATE TABLE candidato (
    ssn TEXT PRIMARY KEY NOT NULL REFERENCES registro(id),
    usgs TEXT UNIQUE NOT NULL REFERENCES registro(id),
    km REAL NOT NULL CHECK(km >= 0),
    segundos REAL NOT NULL,
    version TEXT NOT NULL,
    UNIQUE(ssn, usgs)
);
CREATE TABLE revision (
    ssn TEXT NOT NULL,
    usgs TEXT NOT NULL,
    decision TEXT NOT NULL CHECK (decision IN ('confirmada','rechazada','indeterminada')),
    evidencia TEXT NOT NULL CHECK (length(trim(evidencia)) > 0),
    fecha TEXT NOT NULL CHECK (date(fecha,'+0 days') IS NOT NULL AND fecha = date(fecha,'+0 days')),
    PRIMARY KEY (ssn, usgs),
    FOREIGN KEY (ssn, usgs) REFERENCES candidato(ssn, usgs)
);
CREATE VIEW pares AS
SELECT c.*, s.anio AS anio, s.celda AS celda, u.anio AS anio_usgs, u.celda AS celda_usgs,
       s.rol AS rol_ssn, u.rol AS rol_usgs, s.tipo AS tipo_ssn, u.tipo AS tipo_usgs,
       s.anio=u.anio AND s.celda=u.celda AS mismo_estrato,
       s.tipo IS NOT NULL AND u.tipo IS NOT NULL AND s.tipo=u.tipo AS tipo_comparable,
       CASE WHEN c.km<10 THEN '0-10' WHEN c.km<25 THEN '10-25' ELSE '25+' END AS tramo_km,
       CASE WHEN abs(c.segundos)<1 THEN '0-1' WHEN abs(c.segundos)<3 THEN '1-3' ELSE '3+' END AS tramo_s,
       coalesce(r.decision,'pendiente') AS estado, r.evidencia, r.fecha
FROM candidato c JOIN registro s ON s.id=c.ssn AND s.fuente='SSN'
JOIN registro u ON u.id=c.usgs AND u.fuente='USGS'
LEFT JOIN revision r ON r.ssn=c.ssn AND r.usgs=c.usgs;

-- Un par por combinación de zona del SSN, distancia y desfase absoluto.
CREATE VIEW muestra AS
SELECT * FROM (
    SELECT *, row_number() OVER (PARTITION BY celda,tramo_km,tramo_s ORDER BY ssn,usgs) AS turno
    FROM pares
) WHERE turno=1;

CREATE VIEW perfil AS
SELECT fuente, anio, celda, tipo, count(*) AS registros,
       sum(tipo IS NULL) AS sin_tipo
FROM registro GROUP BY fuente, anio, celda, tipo;

CREATE VIEW cobertura AS
SELECT fuente, anio, celda, count(*) AS total, sum(tipo IS NULL) AS sin_tipo,
       round(100.0 * sum(tipo IS NULL)/count(*),2) AS porcentaje_sin_tipo
FROM registro GROUP BY fuente, anio, celda;

CREATE VIEW soporte AS
SELECT anio,celda FROM registro GROUP BY anio,celda HAVING count(DISTINCT fuente)=2;

CREATE VIEW escenarios AS
WITH filtros(orden,nombre) AS (
    VALUES (1,'Base'),(2,'Mismo año y celda'),(3,'Además, mismo tipo conocido'),(4,'Confirmados por revisión')
), elegidos AS (
   SELECT f.orden, p.* FROM filtros f CROSS JOIN pares p
   WHERE f.orden=1 OR (f.orden=2 AND mismo_estrato)
      OR (f.orden=3 AND mismo_estrato AND tipo_comparable)
      OR (f.orden=4 AND estado='confirmada')
)
SELECT f.orden,f.nombre, count(e.ssn) AS pares,
       (SELECT count(*) FROM candidato)-count(e.ssn) AS excluidos,
       coalesce(sum(rol_ssn=rol_usgs),0) AS coinciden,
       round(100.0*sum(rol_ssn=rol_usgs)/nullif(count(e.ssn),0),2) AS acuerdo_pct,
       round(1.0*sum(rol_ssn='main' AND rol_usgs='main')/
             nullif(sum(rol_ssn='main' OR rol_usgs='main'),0),4) AS jaccard
FROM filtros f LEFT JOIN elegidos e ON e.orden=f.orden
GROUP BY f.orden,f.nombre ORDER BY f.orden;

CREATE VIEW anual AS
SELECT anio, mismo_estrato, count(*) AS pares, sum(rol_ssn=rol_usgs) AS coinciden,
       round(100.0*avg(rol_ssn=rol_usgs),2) AS acuerdo_pct,
       round(1.0*sum(rol_ssn='main' AND rol_usgs='main')/
                 nullif(sum(rol_ssn='main' OR rol_usgs='main'),0),4) AS jaccard
FROM pares GROUP BY anio, mismo_estrato ORDER BY anio, mismo_estrato;
