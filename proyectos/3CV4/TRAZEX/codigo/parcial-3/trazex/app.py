"""TRAZEX academic demo. PostgreSQL is accessed using restricted server-side role."""
import os,json,re,socket
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlsplit
import psycopg
from psycopg.rows import dict_row

EXPECTED={'rfc':'DEM261215P3A','razon_social':'Cliente prueba P3','correo':'p3@example.invalid'}
QUERIES={
 '/api/clientes': 'SELECT id_cliente,rfc,razon_social,correo FROM trazex.cliente ORDER BY id_cliente DESC LIMIT 30',
 '/api/expedientes': 'SELECT id_operacion,folio,estado,obligatorios,satisfechos,avance_documental FROM trazex.v_demo_expedientes ORDER BY folio LIMIT 50',
 '/api/requisitos': 'SELECT folio,codigo,nombre,obligatorio,cantidad_minima,validos,satisfecho FROM trazex.v_demo_requisitos ORDER BY folio,codigo LIMIT 100',
}
def connect():
    return psycopg.connect(host=os.environ['DB_HOST'],dbname=os.environ['DB_NAME'],user=os.environ['DB_USER'],password=os.environ['DB_PASSWORD'],connect_timeout=5,row_factory=dict_row)
class Handler(BaseHTTPRequestHandler):
    def setup(self):super().setup();self.connection.settimeout(10)
    def send(self,body,status=200,mime='application/json; charset=utf-8'):
        if not isinstance(body,bytes):body=json.dumps(body,ensure_ascii=False,default=str).encode('utf-8')
        self.send_response(status);self.send_header('Content-Type',mime);self.send_header('Content-Length',str(len(body)));self.send_header('Cache-Control','no-store');self.send_header('X-Content-Type-Options','nosniff');self.end_headers();self.wfile.write(body)
    def do_GET(self):
        path=urlsplit(self.path).path
        if path=='/':return self.send(Path(__file__).with_name('index.html').read_bytes(),mime='text/html; charset=utf-8')
        if path in QUERIES:
            try:
                with connect() as c:rows=c.execute(QUERIES[path]).fetchall()
                return self.send(rows)
            except psycopg.Error:return self.send({'error':'No se pudo consultar PostgreSQL.'},503)
        return self.send({'error':'Ruta inexistente'},404)
    def do_POST(self):
        if self.path!='/api/clientes':return self.send({'error':'Ruta inexistente'},404)
        try:
            if self.headers.get('Transfer-Encoding') or self.headers.get('Content-Type','').split(';')[0].strip().lower()!='application/json':raise ValueError()
            length=int(self.headers.get('Content-Length','0'))
            if not 0<length<=2048:raise ValueError()
            d=json.loads(self.rfile.read(length))
            if d!=EXPECTED:raise ValueError()
        except (ValueError,TypeError,OSError):return self.send({'error':'Solo se admite el registro ficticio previsto para P3.'},400)
        try:
            with connect() as c:row=c.execute('SELECT trazex.registrar_cliente(%s,%s,%s) AS id_cliente',(d['rfc'],d['razon_social'],d['correo'])).fetchone()
            return self.send({'id_cliente':row['id_cliente'],**d},201)
        except psycopg.errors.UniqueViolation:return self.send({'error':'El RFC ya está registrado.'},409)
        except psycopg.Error:return self.send({'error':'PostgreSQL rechazó el registro o no está disponible.'},400)
    def log_message(self,*args):pass
if __name__=='__main__':ThreadingHTTPServer(('0.0.0.0',8000),Handler).serve_forever()
