"""Controlled fixtures: no upstream scientific bytes are represented by these tests."""
import unittest,tempfile,json,hashlib
from pathlib import Path
from recuperar_historico import recover_selected,digest,verify

class Recovery(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory(); self.base=Path(self.tmp.name); self.repo=self.base/'repo';self.dst=self.base/'staging'
        c=self.repo/'corpus'; w=self.repo/'warehouse_ampliado';(c/'originales/B5').mkdir(parents=True);w.mkdir()
        self.data=b'controlled historical fixture\n'*23
        self.parts=[]
        for i,raw in enumerate([self.data[:93],self.data[93:]],1):
            p=c/f'originales/B5/test.zip.{i:03}';p.write_bytes(raw);self.parts.append({'path':str(p.relative_to(c)),**{k:v for k,v in digest(p).items() if k!='md5'}})
        self.exp={'bytes':len(self.data),'sha256':hashlib.sha256(self.data).hexdigest(),'md5':hashlib.md5(self.data).hexdigest()}
        self.f={'id':'B5','archivo':'test.zip',**self.exp};self.path='warehouse_ampliado/datos_crudos/B5/test.zip'
        (w/'fuentes.json').write_text(json.dumps({'fuentes':[self.f]}));(c/'catalogo.json').write_text(json.dumps({'sources':[{'id':'B5','scope':'extension_manifest','expected':self.exp,'availability':'preserved','storage':{'files':self.parts},'restore_path':self.path}]}))
    def tearDown(self): self.tmp.cleanup()
    def test_unavailable_source(self):
        # Baseline precondition: upstream file unavailable, no local input.
        with self.assertRaises(FileNotFoundError):digest(self.base/'unavailable.zip')
        r=recover_selected(self.repo,self.dst,['B5']);self.assertEqual(r[0]['status'],'restored');self.assertEqual((self.dst/self.path).read_bytes(),self.data)
    def test_changed_upstream(self):
        p=self.base/'changed.zip';p.write_bytes(b'changed source');
        with self.assertRaises(ValueError):verify(digest(p),self.exp,'historical hash')
        r=recover_selected(self.repo,self.dst,['B5']);self.assertEqual(r[0]['sha256'],self.exp['sha256'])
    def test_corrupt_part(self):
        (self.repo/'corpus'/self.parts[0]['path']).write_bytes(b'bad')
        with self.assertRaises(ValueError):recover_selected(self.repo,self.dst,['B5'])
        self.assertFalse((self.dst/self.path).exists())
    def test_no_overwrite(self):
        p=self.dst/self.path;p.parent.mkdir(parents=True);p.write_bytes(b'keep me')
        with self.assertRaises(ValueError):recover_selected(self.repo,self.dst,['B5'])
        self.assertEqual(p.read_bytes(),b'keep me')
    def test_repeat(self):
        recover_selected(self.repo,self.dst,['B5']);self.assertEqual(recover_selected(self.repo,self.dst,['B5'])[0]['status'],'verified_existing')
    def test_inside_repo(self):
        with self.assertRaises(ValueError):recover_selected(self.repo,self.repo/'staging',['B5'])
if __name__=='__main__': unittest.main(verbosity=2)
