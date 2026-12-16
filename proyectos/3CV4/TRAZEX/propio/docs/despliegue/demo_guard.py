"""Temporary demo-only gateway for the unchanged TRAZEX web container.
No credentials or actual business data. Only one predefined fictional tuple can be inserted.
"""
import os, json, http.client, socket, threading
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

EXPECTED = {"rfc": os.environ.get("P2_RFC", "DEM261214P2A"),
            "razon_social": "Cliente prueba P2", "correo": "p2@example.invalid"}
UPSTREAM = os.environ.get("P2_UPSTREAM", "web")
LIMIT = threading.BoundedSemaphore(12)

class Handler(BaseHTTPRequestHandler):
    protocol_version = 'HTTP/1.0'
    def setup(self):
        super().setup(); self.connection.settimeout(10)
    def reply(self, status, body, content_type='application/json; charset=utf-8'):
        if not isinstance(body, bytes): body=json.dumps(body, ensure_ascii=False).encode('utf-8')
        self.send_response(status)
        self.send_header('Content-Type',content_type)
        self.send_header('Content-Length',str(len(body)))
        self.send_header('Cache-Control','no-store')
        self.send_header('X-Content-Type-Options','nosniff')
        self.send_header('X-Frame-Options','DENY')
        self.end_headers(); self.wfile.write(body)
    def forward(self, method, data=None):
        if not LIMIT.acquire(blocking=False): return self.reply(429, {'error':'Demostracion ocupada; reintenta.'})
        conn=http.client.HTTPConnection(UPSTREAM,8000,timeout=8)
        try:
            conn.request(method,self.path,body=data,headers={'Content-Type':'application/json'} if data else {})
            res=conn.getresponse(); body=res.read(1000001)
            if len(body)>1000000: return self.reply(502,{'error':'Respuesta demasiado grande'})
            return self.reply(res.status,body,res.getheader('Content-Type','application/json'))
        except (OSError,http.client.HTTPException): return self.reply(503,{'error':'Backend no disponible'})
        finally: conn.close(); LIMIT.release()
    def do_GET(self):
        if self.path not in ('/','/api/clientes'): return self.reply(404,{'error':'Ruta inexistente'})
        return self.forward('GET')
    def do_POST(self):
        if self.path!='/api/clientes': return self.reply(404,{'error':'Ruta inexistente'})
        try:
            if self.headers.get('Transfer-Encoding') or self.headers.get('Content-Type','').split(';')[0].strip().lower()!='application/json': raise ValueError()
            n=int(self.headers.get('Content-Length','0'))
            if not 0<n<=2048: raise ValueError()
            value=json.loads(self.rfile.read(n))
            if value!=EXPECTED: raise ValueError()
        except (ValueError,UnicodeError,OSError): return self.reply(400,{'error':'Solo se admite el registro ficticio previsto para esta demostracion.'})
        return self.forward('POST',json.dumps(EXPECTED).encode('utf-8'))
    def log_message(self, fmt, *args):
        # Do not record client IP, request bodies, or headers.
        return

if __name__=='__main__':
    ThreadingHTTPServer(('0.0.0.0',8081),Handler).serve_forever()
