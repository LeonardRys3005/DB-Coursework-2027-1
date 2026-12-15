#!/usr/bin/env python3
"""Compare the archived December presentation CSVs with the later SQL reproduction.
Usage: python comparar_csv.py EXPOSICION_TRAZEX_8DIC.zip [reproduced_csv_directory]
Read-only. CP850 repair is applied in memory to historical strings only.
This is a CSV comparison, not execution in RelaX or a new warehouse load.
"""
from pathlib import Path
import csv, io, hashlib, zipfile, collections, sys

def parse(raw):
    return list(csv.reader(io.StringIO(raw.decode('utf-8-sig'), newline='')))

def repair(value):
    try:
        return value.encode('cp850').decode('utf-8')
    except UnicodeError:
        return value

def main():
    source=Path(sys.argv[1]); target=Path(sys.argv[2]) if len(sys.argv)>2 else Path(__file__).parent
    print('Comparison: archived historical CSVs vs 2026-12-14 SQL snapshot reproduction.')
    print('Archive SHA-256:', hashlib.sha256(source.read_bytes()).hexdigest())
    print('Historical text normalization: CP850 bytes decoded as UTF-8 when valid; no file rewritten.')
    ok=True
    with zipfile.ZipFile(source) as z:
        for name,expected in [('09_sequia_zm.csv',27531),('10_calidad_zm.csv',133),('14_vecinos_municipio.csv',326)]:
            matches=[n for n in z.namelist() if n.endswith('/Resultados_Agua/'+name)]
            if len(matches)!=1: raise ValueError('Historical source ambiguous: '+name)
            old=z.read(matches[0]); new=(target/name).read_bytes()
            x,y=parse(old),parse(new)
            a=collections.Counter(map(tuple,x[1:])); b=collections.Counter(map(tuple,y[1:]))
            repaired=collections.Counter(tuple(repair(v) for v in r) for r in x[1:])
            widths_ok=all(len(r)==len(x[0]) for r in x+y)
            match=x[0]==y[0] and widths_ok and len(x)-1==len(y)-1==expected and repaired==b
            ok &= match
            print('\n'+name)
            print('Historical member:',matches[0])
            print('Historical SHA-256:',hashlib.sha256(old).hexdigest())
            print('Reproduced SHA-256:',hashlib.sha256(new).hexdigest())
            print('Rows historical/reproduced:',len(x)-1,len(y)-1)
            print('Headers and widths match:',x[0]==y[0] and widths_ok)
            print('Raw matching rows:',sum((a&b).values()))
            print('Matching rows after repair:',sum((repaired&b).values()))
            print('Unmatched rows after repair (historical/reproduced):',sum((repaired-b).values()),sum((b-repaired).values()))
            print('Distinct reproduced rows:',len(b))
            print('Result:', 'PASS' if match else 'FAIL')
    print('\nOverall:', 'PASS' if ok else 'FAIL')
    return 0 if ok else 1
if __name__=='__main__': sys.exit(main())
