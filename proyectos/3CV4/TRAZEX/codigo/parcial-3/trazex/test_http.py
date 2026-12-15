"""HTTP integration test of actual app+gateway, with controlled fake psycopg, not PostgreSQL."""
import sys,types,unittest,threading,json,urllib.request,urllib.error
from http.server import ThreadingHTTPServer
# Stub driver is exclusively local test fixture, never copied into deployed Python paths.
class DbError(Exception):pass
class Duplicate(DbError):pass
fake=types.ModuleType('psycopg');fake.Error=DbError;fake.errors=types.SimpleNamespace(UniqueViolation=Duplicate)
rows=types.ModuleType('psycopg.rows');rows.dict_row=object();sys.modules['psycopg']=fake;sys.modules['psycopg.rows']=rows
import app,demo_guard
class Result:
    def __init__(self,r):self.rows=r
    def fetchall(self):return self.rows
    def fetchone(self):return self.rows[0]
class Connection:
    def __enter__(self):return self
    def __exit__(self,*x):return False
    def execute(self,q,args=()):
        if q==app.QUERIES['/api/clientes']:return Result(client_rows.copy())
        if q==app.QUERIES['/api/expedientes']:return Result([dict(id_operacion=1,folio='TRX-DEMO-001',estado='EN_GESTION',obligatorios=3,satisfechos=0,avance_documental='0.00')])
        if q==app.QUERIES['/api/requisitos']:return Result([dict(folio='TRX-DEMO-001',codigo='FAC',nombre='Factura comercial',obligatorio=True,cantidad_minima=1,validos=0,satisfecho=False)])
        if q.startswith('SELECT trazex.registrar_cliente'):
            if args[0] in {r['rfc'] for r in client_rows}:raise Duplicate()
            client_rows.append({'id_cliente':9,**dict(zip(['rfc','razon_social','correo'],args))});return Result([{'id_cliente':9}])
        raise AssertionError(q)
app.connect=Connection;client_rows=[]
class HTTP(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.a=ThreadingHTTPServer(('127.0.0.1',0),app.Handler);demo_guard.UPSTREAM='127.0.0.1';demo_guard.PORT=cls.a.server_port
        cls.g=ThreadingHTTPServer(('127.0.0.1',0),demo_guard.Handler)
        for s in (cls.a,cls.g):threading.Thread(target=s.serve_forever,daemon=True).start()
        cls.base=f'http://127.0.0.1:{cls.g.server_port}'
    @classmethod
    def tearDownClass(cls):
        for s in (cls.g,cls.a):s.shutdown();s.server_close()
    def setUp(self):client_rows.clear()
    def req(self,path,payload=None):
        req=urllib.request.Request(self.base+path,data=json.dumps(payload).encode() if payload is not None else None,headers={'Content-Type':'application/json'})
        try:
            with urllib.request.urlopen(req,timeout=4) as r:return r.status,r.read()
        except urllib.error.HTTPError as e:return e.code,e.read()
    def test_root(self):
        s,b=self.req('/');self.assertEqual(s,200);self.assertIn(b'TRAZEX',b)
    def test_tracking(self):self.assertEqual(self.req('/?utm_source=chatgpt.com')[0],200)
    def test_unknown(self):self.assertEqual(self.req('/api/private')[0],404)
    def test_expedientes(self):
        s,b=self.req('/api/expedientes');self.assertEqual(s,200);self.assertEqual(json.loads(b)[0]['obligatorios'],3)
    def test_requisitos(self):self.assertEqual(json.loads(self.req('/api/requisitos')[1])[0]['codigo'],'FAC')
    def test_reject_arbitrary(self):self.assertEqual(self.req('/api/clientes',{'rfc':'REAL'})[0],400);self.assertFalse(client_rows)
    def test_register_and_duplicate(self):
        self.assertEqual(self.req('/api/clientes',app.EXPECTED)[0],201);self.assertEqual(json.loads(self.req('/api/clientes')[1])[0]['rfc'],app.EXPECTED['rfc']);self.assertEqual(self.req('/api/clientes',app.EXPECTED)[0],409);self.assertEqual(len(client_rows),1)
if __name__=='__main__':unittest.main(verbosity=2)
