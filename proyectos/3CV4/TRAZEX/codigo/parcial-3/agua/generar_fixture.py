"""Deterministic simulated inputs for functional tests only, not observations of CDMX."""
from pathlib import Path
import csv,random
from evaluacion_alertas import M_FIELDS,I_FIELDS

def generate(target):
    target.mkdir(exist_ok=True);rng=random.Random(20261215);ms=[];ls=[]
    for split,n,periods in [('ajuste',12,['2025-01-01','2025-03-01']),('prueba',20,['2026-01-01','2026-03-01'])]:
        for i in range(n):
            terr=f'SIM-{split}-{i:02}'
            for j,period in enumerate(periods):
                incident=(i+2*j)%7==0;missing=(i+3*j)%11==0;unknown=(i+j)%13==0
                expected=100; measured=None if missing else (0 if incident and i%2==0 else rng.randrange(35,85) if incident else rng.randrange(75,135))
                billed=rng.randrange(55,150) # independent from label in this fixture
                ms.append([terr,period,f'SIM-B{(i%2)+1}',split,billed,'' if missing else measured,expected,'estimado' if missing else 'medido',100,0 if missing else 80,'SIM_MEDICION','sintetico'])
                ls.append([terr,period,'' if unknown else int(incident),'SIM_INCIDENTES','desconocido' if unknown else 'confirmado' if incident else 'sin_incidente_confirmado','sintetico'])
    for filename,fields,rows in [('mediciones-sinteticas.csv',M_FIELDS,ms),('incidentes-sinteticos.csv',I_FIELDS,ls)]:
        with (target/filename).open('w',encoding='utf-8',newline='') as f:w=csv.writer(f);w.writerow(fields);w.writerows(rows)
if __name__=='__main__':generate(Path(__file__).parent/'fixtures')
