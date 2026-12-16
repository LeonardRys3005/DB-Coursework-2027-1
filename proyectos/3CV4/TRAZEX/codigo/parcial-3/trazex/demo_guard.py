"""Restricted public academic demo gateway; no direct database exposure."""
import os,json,http.client,threading
from urllib.parse import urlsplit
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
EXPECTED={'rfc':'DEM261215P3A','razon_social':'Cliente prueba P3','correo':'p3@example.invalid'}
UPSTREAM=os.environ.get('P3_UPSTREAM','web');PORT=int(os.environ.get('P3_UPSTREAM_PORT','8000'))
LIMIT=threading.BoundedSemaphore(12)
READ={'/','/api/clientes','/api/expedientes','/api/requisitos'}
class Handler(BaseHTTPRequestHandler):
    protocol_version='HTTP/1.0'
    def setup(self):super().setup();self.connection.settimeout(10)
    def reply(self,status,body,content_type='application/json; charset=utf-8'):
        if not isinstance(body,bytes):body=json.dumps(body,ensure_ascii=False).encode('utf-8')
        self.send_response(status);self.send_header('Content-Type',content_type);self.send_header('Content-Length',str(len(body)));self.send_header('Cache-Control','no-store');self.send_header('X-Content-Type-Options','nosniff');self.send_header('X-Frame-Options','DENY');self.end_headers();self.wfile.write(body)
    def forward(self,method,path,data=None):
        if not LIMIT.acquire(blocking=False):return self.reply(429,{'error':'Demostración ocupada.'})
        conn=http.client.HTTPConnection(UPSTREAM,PORT,timeout=8)
        try:
            conn.request(method,path,body=data,headers={'Content-Type':'application/json'} if data else {})
            res=conn.getresponse();body=res.read(1000001)
            if len(body)>1000000:return self.reply(502,{'error':'Respuesta demasiado grande'})
            return self.reply(res.status,body,res.getheader('Content-Type','application/json'))
        except (OSError,http.client.HTTPException):return self.reply(503,{'error':'Backend no disponible'})
        finally:conn.close();LIMIT.release()
    def do_GET(self):
        try:path=urlsplit(self.path).path
        except ValueError:return self.reply(400,{'error':'URL inválida'})
        if path not in READ:return self.reply(404,{'error':'Ruta inexistente'})
        # Strip query parameters, e.g. tracking parameters, never forward arbitrary targets.
        return self.forward('GET',path)
    def do_POST(self):
        if self.path!='/api/clientes':return self.reply(404,{'error':'Ruta inexistente'})
        try:
            if self.headers.get('Transfer-Encoding') or self.headers.get('Content-Type','').split(';')[0].strip().lower()!='application/json':raise ValueError()
            n=int(self.headers.get('Content-Length','0'))
            if not 0<n<=2048:raise ValueError()
            value=json.loads(self.rfile.read(n))
            if value!=EXPECTED:raise ValueError()
        except (ValueError,TypeError,OSError):return self.reply(400,{'error':'Solo se admite el registro ficticio previsto para P3.'})
        return self.forward('POST','/api/clientes',json.dumps(EXPECTED).encode('utf-8'))
    def log_message(self,*args):pass
if __name__=='__main__':ThreadingHTTPServer(('0.0.0.0',8081),Handler).serve_forever()
