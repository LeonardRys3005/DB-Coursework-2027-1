"""Pruebas locales. Las decisiones de ejemplo se descartan al terminar."""
import csv
from pathlib import Path
import sqlite3
import sys
from tempfile import TemporaryDirectory
from auditar import construir, revisar

def comprobar(carpeta=None):
    db = construir(carpeta)
    def uno(consulta):
        return db.execute(consulta).fetchone()[0]
    def verificar(cond, etiqueta):
        if not cond:
            raise AssertionError(etiqueta)
        print("OK  " + etiqueta)
    verificar(uno("SELECT count(*) FROM pares WHERE estado='pendiente'")==889, "Estado inicial")
    verificar(uno("SELECT count(*) FROM muestra")==184, "Un par por estrato")
    verificar(uno("SELECT sum(registros) FROM perfil")==3036, "Suma de registros")
    verificar(uno("SELECT sum(sin_tipo) FROM cobertura WHERE fuente='SSN'")==1780, "SSN sin tipo")
    verificar(uno("SELECT acuerdo_pct FROM escenarios WHERE orden=3") is None, "Porcentaje sin denominador")
    a,b = db.execute("SELECT ssn,usgs FROM muestra ORDER BY ssn LIMIT 2").fetchall()
    ensayo = ("indeterminada","Prueba en memoria. No constituye un dictamen.","2026-12-13")
    with TemporaryDirectory() as tmp:
        ruta = Path(tmp)/"ensayo.csv"
        def importar(filas):
            with ruta.open("w",encoding="utf-8",newline="") as f:
                w=csv.writer(f)
                w.writerow(["ssn","usgs","decision","evidencia","fecha"])
                w.writerows(filas)
            revisar(db,ruta)
        for motivo, fila in [
            ("Falta evidencia",(*b,ensayo[0]," ",ensayo[2])),
            ("Fecha imposible",(*b,*ensayo[:2],"2026-02-30")),
            ("Decisión fuera del dominio",(*b,"probable",*ensayo[1:])),
            ("Clave de par inexistente",(a[0],b[1],*ensayo)),
            ("Clave repetida",(*a,*ensayo))
        ]:
            try:
                importar([(*a,*ensayo),fila])
            except (ValueError,sqlite3.IntegrityError):
                verificar(uno("SELECT count(*) FROM revision")==0, motivo+" revierte el lote")
            else:
                raise AssertionError(motivo)
        importar([(*a,*ensayo),(*b,"","","")])
        verificar(uno("SELECT count(*) FROM pares WHERE estado='indeterminada'")==1 and
                  uno("SELECT count(*) FROM pares WHERE estado='pendiente'")==888,"Solo se aplica la fila de ensayo completa")
        verificar(uno("SELECT pares FROM escenarios WHERE orden=4")==0, "El caso indeterminado no se cuenta como confirmado")
    db.close()
    print("Fin de las pruebas. La base en memoria se ha descartado.")

if __name__ == "__main__":
    comprobar(Path(sys.argv[1]) if len(sys.argv)>1 else None)

