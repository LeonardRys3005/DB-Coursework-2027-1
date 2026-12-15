import unittest,sqlite3,tempfile,csv
from pathlib import Path
from generar_fixture import generate
from evaluacion_alertas import load,evaluate,ap
class Alerts(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();p=Path(self.tmp.name);generate(p);self.c=sqlite3.connect(':memory:');load(self.c,p/'mediciones-sinteticas.csv',p/'incidentes-sinteticos.csv')
    def tearDown(self):self.c.close();self.tmp.cleanup()
    def test_equal_budget(self):
        r=evaluate(self.c,6);self.assertEqual(r['before']['alerts'],r['after']['alerts']);self.assertEqual(r['mode'],'sintetico');self.assertFalse(r['scientific_validation_established']);self.assertGreater(r['eligible_rows'],6)
    def test_zero_missing(self):
        r=evaluate(self.c,6);self.assertGreater(r['status_counts']['cero_observado'],0);self.assertGreater(r['status_counts']['sin_medicion_utilizable'],0);self.assertLess(r['eligible_fraction'],1)
    def test_leakage(self):
        self.c.execute("UPDATE medicion SET particion='prueba' WHERE territorio='SIM-ajuste-00'")
        with self.assertRaises(ValueError):evaluate(self.c,6)
    def test_same_source(self):
        self.c.execute("UPDATE incidente_verificado SET fuente='SIM_MEDICION'")
        with self.assertRaises(ValueError):evaluate(self.c,6)
    def test_ap_ties(self):self.assertAlmostEqual(ap([.5,.5],[1,0]),.5)
    def test_mixed_origin(self):
        self.c.execute("UPDATE incidente_verificado SET origen='real' WHERE territorio='SIM-prueba-01'")
        with self.assertRaises(ValueError):evaluate(self.c,6)
    def test_null_confirmed(self):
        with self.assertRaises(sqlite3.IntegrityError):self.c.execute("UPDATE incidente_verificado SET etiqueta=NULL WHERE verificacion='confirmado'")
    def test_invalid_unknown(self):
        with self.assertRaises(sqlite3.IntegrityError):self.c.execute("UPDATE incidente_verificado SET etiqueta=0 WHERE verificacion='desconocido'")
if __name__=='__main__':unittest.main(verbosity=2)
