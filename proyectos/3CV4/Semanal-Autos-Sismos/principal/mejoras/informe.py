"""Generación local de dos vistas HTML a partir de la base calculada."""
from html import escape

STYLE = """
*{box-sizing:border-box}
html{background:#f2f6f6}body{max-width:1060px;margin:30px auto;padding:0 24px}
main{display:block;background-color:white;border-top:7px solid #106553;padding:25px 34px 28px}
body,table{font-family:Arial,sans-serif;color:#16363f;font-size:17px;line-height:1.4}
h1{font-size:32px;color:#173942;margin:7px 0 8px}
.kicker{font-size:14px;letter-spacing:1.4px;color:#106553;font-weight:bold;margin:0}
p{margin:8px 0 16px}b,strong{color:#095b50}
table{width:100%;border-collapse:collapse;margin:14px 0}
th{color:#15483e;background-color:#e4f0ee;text-align:left;font-weight:normal;font-size:16px}
th,td{padding:9px 8px;border-bottom:1px solid #cedfdf}
.alt td{background-color:#edf6f4}td.num,th.num{text-align:right}
.val{font-size:31px;font-weight:bold;line-height:1.15;color:#135e52}
.cards td{background-color:#f0f7f6;border-right:4px solid white;border-bottom:0}
.hint{font-size:16px;color:#355766;padding-left:13px;border-left:4px solid #deaa55;margin:18px 0 12px}
.foot{font-family:monospace;font-size:13px;color:#45646f;margin-bottom:0}
@media(max-width:690px){body{margin:0;padding:0}main{padding:16px 12px}table,th{font-size:13px}th,td{padding:6px 3px}h1,.val{font-size:24px}div{overflow-x:auto}}
"""

def tabla(campos, filas):
    def celda(tag, i, s):
        return '<' + tag + (' class="num"' if i else '') + '>' + escape(str(s)) + '</' + tag + '>'
    cabecera = ''.join(celda("th", i, nombre) for i,nombre in enumerate(campos))
    cuerpo = ''.join(('<tr class="alt">' if j%2 else '<tr>') +
                     ''.join(celda("td", i, valor) for i,valor in enumerate(fila)) + '</tr>'
                     for j,fila in enumerate(filas))
    return '<div><table><tr>'+cabecera+'</tr>'+cuerpo+'</table></div>'

def indicadores(pares):
    return '<table class="cards"><tr>' + ''.join(
        f'<td><span class="val">{n}</span><br>{etiqueta}</td>' for n,etiqueta in pares) + '</tr></table>'

def informes(db, destino, version):
    def guardar(n, titulo, contenido, vistas):
        html = f"""<!doctype html><html lang="es"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{titulo}</title><style>{STYLE}</style></head><body><main>
<p class="kicker">SISMOS &nbsp; / &nbsp; MÉXICO &nbsp; / &nbsp; 2016–2025 &nbsp; / &nbsp; M ≥ 4.5 &nbsp; / &nbsp; 0{n}</p>
<h1>{titulo}</h1>{contenido}<p class="foot">SQLite · {vistas} · datos {version[:10]}</p>
</main></body></html>"""
        (destino/f"informe-0{n}.html").write_text(html,encoding="utf-8")

    cuenta = lambda vista: db.execute("SELECT count(*) FROM " + vista).fetchone()[0]
    estados = dict(db.execute("SELECT estado,count(*) FROM pares GROUP BY estado"))
    muestra = cuenta('muestra')
    candidatos = cuenta('candidato')
    filas = db.execute("""SELECT tramo_km,count(*),sum(estado='pendiente'),sum(estado='confirmada'),
        sum(estado='rechazada'),sum(estado='indeterminada') FROM muestra GROUP BY tramo_km
        ORDER BY min(km)""").fetchall()
    guardar(1,"¿Qué pares siguen pendientes?",
        '<p>Antes solo teníamos la lista de candidatos del SSN y el USGS. Ahora cada par admite una decisión, su fecha y la evidencia que la respalda.</p>' +
        indicadores([(candidatos,"pares candidatos"),(muestra,"pares en la muestra"),
                     (estados.get("pendiente",0),"pendientes del total")]) +
        '<p><b>Revisión de la muestra por distancia entre reportes</b></p>' +
        tabla(["Distancia","Pares","Pendientes","Confirmados","Rechazados","Indeterminados"],
              [({"0-10":"< 10 km","10-25":"10 a < 25 km","25+":"≥ 25 km"}[f[0]],*f[1:]) for f in filas]) +
        '<p class="hint">Se toma un par por combinación de celda, distancia y desfase de tiempo. Una selección para revisión no acredita la identidad de los eventos.</p>',
        'candidato / pares / muestra')
    perfiles = {k:(n,v) for k,n,v in db.execute("SELECT fuente,count(*),sum(tipo IS NULL) FROM registro GROUP BY fuente")}
    filas = list(db.execute("SELECT * FROM escenarios ORDER BY orden"))
    rows = [(nombre,n,e,a,"N/D" if p is None else f"{p:.2f}%","N/D" if j is None else f"{j:.4f}")
            for _,nombre,n,e,a,p,j in filas[:3]]
    guardar(2,"¿Cómo cambia la comparación al filtrar?",
        f'<p>El SSN registra {perfiles["SSN"][1]} de {perfiles["SSN"][0]} filas sin tipo de magnitud. En el USGS faltan {perfiles["USGS"][1]} de {perfiles["USGS"][0]}. Se conserva el valor de origen.</p>' +
        indicadores([(cuenta('registro'),"registros fuente"),(filas[0][2],"pares de partida"),(filas[1][2],"mismo año y celda")]) +
        tabla(["Escenario","Pares","Fuera","Roles iguales","Acuerdo","Jaccard"],rows) +
        '<p class="hint">El año se toma en UTC y la celda mide 2° por 2°. Exigir un tipo conocido e igual deja cero pares. N/D significa que falta un denominador para comparar.</p>',
        'perfil / cobertura / escenarios')

