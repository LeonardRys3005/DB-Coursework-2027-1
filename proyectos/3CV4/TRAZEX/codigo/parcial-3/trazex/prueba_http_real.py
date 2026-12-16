"""Read-only smoke test + invalid payload rejected; never creates the P3 record."""
import urllib.request,urllib.error,json,sys
base=sys.argv[1].rstrip('/')
def request(path,body=None):
    q=urllib.request.Request(base+path,data=json.dumps(body).encode() if body is not None else None,headers={'Content-Type':'application/json','ngrok-skip-browser-warning':'1'})
    try:
        with urllib.request.urlopen(q,timeout=12) as r:return r.status,r.read()
    except urllib.error.HTTPError as e:return e.code,e.read()
for path in ('/','/?utm_source=test'):
    status,body=request(path);assert status==200 and b'Demostraci' in body and b'Control documental' in body,(path,status);print(path,status,'P3 HTML')
for path in ('/api/clientes','/api/expedientes','/api/requisitos'):
    status,body=request(path);assert status==200,(path,status);rows=json.loads(body);assert isinstance(rows,list)
    if path=='/api/clientes':assert all(x['rfc'].startswith('DEM') and x['correo'].endswith('.invalid') for x in rows)
    if path=='/api/expedientes':assert any(x['folio']=='TRX-DEMO-001' and x['obligatorios']==3 for x in rows)
    if path=='/api/requisitos':assert len([x for x in rows if x['folio']=='TRX-DEMO-001'])==3
    print(path,status,len(rows),'rows')
assert request('/api/private')[0]==404
assert request('/api/clientes',{'rfc':'INVALID'})[0]==400
print('Allowlist and invalid write verified. No valid record submitted.')
