"""Reproduce la revisión de pares y la auditoría de cobertura de Sismos R3.
Uso: python auditar.py [--datos CARPETA] [--revisiones archivo.csv] [--salida CARPETA]
Python 3.9+ con SQLite 3.25+. No requiere instalar paquetes.
"""
from informe import informes
import argparse
import csv
import hashlib
import json
import math
import sqlite3
import urllib.request
from pathlib import Path
from datetime import date

BASE = Path(__file__).resolve().parent
REV = "61bdf734d72bef9e43b2efb8d6c7c472b3b6576f"
URL = f"https://raw.githubusercontent.com/Danonnninoooo/Seismic_Data_Geosciences/{REV}/system/dist/sequences/data/"
HASH = {
    "inputs_4_5.json": "9751f4c6fd79f75dde7c203af3310932e2d4a7ae8a182c382fe96e553e1369b5",
    "candidates_4_5.json": "54c5f4254e9d6700ec4de6df000796297e9c27de57e9dba9e7650a36f0cbc2b8",
    "calibration.json": "bac8ac3d0e142595980c58b9f1d623ca557a95492383602ee291a520e9c4d278",
}


def cargar(nombre, carpeta):
    if carpeta:
        raw = (carpeta / nombre).read_bytes()
    else:
        with urllib.request.urlopen(URL + nombre, timeout=45) as respuesta:
            raw = respuesta.read()
    digest = hashlib.sha256(raw).hexdigest()
    if digest != HASH[nombre]:
        raise ValueError(f"Versión inesperada de {nombre}. Se requiere el contenido original sin cambios de fin de línea.")
    return json.loads(raw)


def roles(filas, umbral):
    """Referencia exhaustiva con d=1.6, w=1 y el umbral por fuente del observatorio."""
    grupos, familias = [], {}
    for i, a in enumerate(filas):
        menor, raiz = math.inf, i
        for j in range(i):
            b = filas[j]
            dt = a["t_year"] - b["t_year"]
            if dt <= 0:
                continue
            coseno = a["sin_lat"] * b["sin_lat"] + a["cos_lat"] * b["cos_lat"] * math.cos(a["lon_rad"] - b["lon_rad"])
            km = 6367.3 * math.acos(max(-1, min(1, coseno)))
            valor = dt * (km ** 1.6) * 10 ** (-b["magnitude"])
            if valor < menor:
                menor, raiz = valor, grupos[j]
        if menor > 10 ** umbral:
            raiz = i
        grupos.append(raiz)
        familias.setdefault(raiz, []).append(i)
    etiquetas = {}
    for miembros in familias.values():
        mayor = max(miembros, key=lambda i: filas[i]["magnitude"])
        for i in miembros:
            etiquetas[filas[i]["record_id"]] = ("isolated" if len(miembros) == 1 else
                                                "main" if i == mayor else "associated")
    return etiquetas


def construir(carpeta=None):
    datos = cargar("inputs_4_5.json", carpeta)["sources"]
    candidatos = cargar("candidates_4_5.json", carpeta)["pairs"]
    umbral = cargar("calibration.json", carpeta)["cuts"]["4.5"]
    db = sqlite3.connect(":memory:")
    db.executescript((BASE / "esquema.sql").read_text(encoding="utf-8"))
    for fuente in ("ssn", "usgs"):
        filas = datos[fuente]
        etiquetas = roles(filas, umbral[fuente]["threshold_log10"])
        for r in filas:
            celda = f"{2*math.floor(r['latitude']/2)},{2*math.floor(r['longitude']/2)}"
            db.execute("INSERT INTO registro VALUES (?,?,?,?,?,?,?)", (
                r["record_id"], fuente.upper(), int(r["time_utc"][:4]), celda,
                r["magnitude"], r["magnitude_type"] or None, etiquetas[r["record_id"]]))
    db.executemany("INSERT INTO candidato VALUES (?,?,?,?,?)", (
        (p["ssn"], p["usgs"], p["distance_km"], p["delta_seconds"], REV) for p in candidatos))
    db.commit()
    return db


def revisar(db, ruta):
    with ruta.open(encoding="utf-8-sig", newline="") as f, db:
        filas = csv.DictReader(f)
        campos = ["ssn", "usgs", "decision", "evidencia", "fecha"]
        if filas.fieldnames != campos:
            raise ValueError("Use el encabezado de revisiones.csv sin cambios.")
        for fila in filas:
            if not any((fila[k] or "").strip() for k in campos[2:]):
                continue
            date.fromisoformat(fila["fecha"])
            if not fila["evidencia"].strip():
                raise ValueError("Toda decisión necesita evidencia.")
            db.execute("INSERT INTO revision VALUES (?,?,?,?,?)", tuple(fila[k] for k in campos))


def guardar_csv(db, ruta, consulta):
    cursor = db.execute(consulta)
    with ruta.open("w", encoding="utf-8-sig", newline="") as archivo:
        escritor = csv.writer(archivo)
        escritor.writerow([x[0] for x in cursor.description])
        escritor.writerows(cursor)
    with ruta.open(encoding="utf-8-sig", newline="") as archivo:
        return len(list(csv.reader(archivo))) - 1


def ejecutar(datos, revisiones, carpeta):
    db = construir(datos)
    if revisiones:
        revisar(db, revisiones)
    resumen = list(db.execute("SELECT * FROM escenarios ORDER BY orden"))
    fuentes = list(db.execute("SELECT fuente,count(*),sum(tipo IS NULL) FROM registro GROUP BY fuente ORDER BY fuente"))
    n = sum(f[1] for f in fuentes)
    if (db.execute("PRAGMA foreign_key_check").fetchall() or
        db.execute("SELECT sum(registros) FROM perfil").fetchone()[0] != n or
        db.execute("SELECT count(*) FROM pares").fetchone()[0] != 889 or
        resumen[0][2:5] != (889, 0, 772) or resumen[0][-1] != 0.413 or
        resumen[1][2:5] != (783, 106, 684) or resumen[2][2] != 0):
        raise RuntimeError("No se reprodujo el corte de referencia. Verificar datos y versiones.")
    carpeta.mkdir(parents=True, exist_ok=True)
    exports = {
        "perfil": "SELECT * FROM perfil ORDER BY fuente,anio,celda,tipo",
        "cobertura": "SELECT * FROM cobertura ORDER BY fuente,anio,celda",
        "anual": "SELECT * FROM anual ORDER BY anio,mismo_estrato",
        "escenarios": "SELECT * FROM escenarios ORDER BY orden",
        "muestra": "SELECT * FROM muestra ORDER BY celda,tramo_km,tramo_s",
        "soporte": "SELECT * FROM pares WHERE mismo_estrato ORDER BY ssn",
        "tipos_comparables": "SELECT * FROM pares WHERE mismo_estrato AND tipo_comparable ORDER BY ssn",
        "excluidos": """SELECT ssn,usgs,CASE WHEN NOT mismo_estrato THEN 'año o celda diferentes'
                       WHEN tipo_ssn IS NULL OR tipo_usgs IS NULL THEN 'falta tipo'
                       ELSE 'tipos distintos' END AS motivo FROM pares
                       WHERE NOT (mismo_estrato AND tipo_comparable) ORDER BY ssn""",
    }
    if not revisiones:
        exports["revisiones"] = "SELECT ssn,usgs,'' AS decision,'' AS evidencia,'' AS fecha FROM muestra ORDER BY ssn"
    rutas = [carpeta / (k + ".csv") for k in exports] + [carpeta / "sismos.sqlite", carpeta / "roles.json", carpeta / "resultado.txt", carpeta / "informe-01.html", carpeta / "informe-02.html"]
    if revisiones and revisiones.resolve() in {f.resolve() for f in rutas}:
        raise ValueError("Seleccione otra salida para conservar el archivo de revisiones.")
    # Conservar siempre el formulario original si el usuario ya lo completó.
    if (carpeta / "revisiones.csv").exists():
        exports.pop("revisiones", None)
    total = {k: guardar_csv(db, carpeta / (k+".csv"), q) for k,q in exports.items()}
    if total["muestra"] != 184 or (total["soporte"], total["tipos_comparables"], total["excluidos"]) != (783, 0, 889):
        raise RuntimeError("La exportación y las vistas no coinciden.")
    with sqlite3.connect(carpeta / "sismos.sqlite") as disco:
        db.backup(disco)
    disco.close()
    texto = ["SISMOS    /    MÉXICO    /    M >= 4.5    /    2016-2025", f"Versión {REV}",
             "", "01   Revisión de pares", f"Antes    889 pares candidatos de los dos catálogos.",
             f"Después  {total['muestra']} pares en la muestra estratificada."]
    for estado in ("pendiente", "indeterminada", "confirmada", "rechazada"):
        cuenta = db.execute("SELECT count(*) FROM pares WHERE estado=?", (estado,)).fetchone()[0]
        texto.append(f"   {estado:<17} {cuenta:>5}")
    texto += ["", "02   Cobertura y tipo de magnitud", f"Registros en México    {n}"]
    for fuente, cuenta, nulos in fuentes:
        texto.append(f"   {fuente:<6} {cuenta:>4} registros    {nulos:>4} sin tipo ({nulos/cuenta*100:.1f} %)")
    texto += ["", "Escenario                       Pares   Fuera   Acuerdos    Acuerdo   Jaccard"]
    for _, nombre, pares, fuera, iguales, pct, jaccard in resumen:
        pc = "N/D" if pct is None else f"{pct:.2f} %"
        jc = "N/D" if jaccard is None else f"{jaccard:.4f}"
        texto.append(f"{nombre:<31}{pares:5}   {fuera:5}   {iguales:8}   {pc:>8}   {jc:>7}")
    texto += ["", "N/D indica ausencia de denominador. La coincidencia de roles no prueba identidad.",
              "Controles de integridad, totales y exportaciones correctos."]
    resultado = "\n".join(texto)+"\n"
    (carpeta / "resultado.txt").write_text(resultado, encoding="utf-8")
    (carpeta / "roles.json").write_text(
        json.dumps(dict(db.execute("SELECT id, rol FROM registro ORDER BY id")), ensure_ascii=False), encoding="utf-8")
    informes(db, carpeta, REV)
    print(resultado)
    db.close()


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--datos", type=Path, help="Carpeta con los tres JSON de R3. Por defecto se leen desde GitHub.")
    ap.add_argument("--revisiones", type=Path, help="CSV con decisiones justificadas")
    ap.add_argument("--salida", type=Path, default=BASE / "salida", help="Carpeta para resultados regenerables")
    args = ap.parse_args()
    ejecutar(args.datos, args.revisiones, args.salida)
