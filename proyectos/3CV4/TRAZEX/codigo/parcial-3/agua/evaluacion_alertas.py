#!/usr/bin/env python3
"""Technical evaluation of deficit alerts at territory-period grain.
No claim of real-world effectiveness without independently verified labels.
Input files are separate: measurements and incidents. Standard library only.
"""
import argparse,csv,datetime as dt,json,math,random,sqlite3,statistics,hashlib
from pathlib import Path

DDL='''CREATE TABLE medicion (
 territorio TEXT NOT NULL, periodo TEXT NOT NULL, alcaldia TEXT NOT NULL,
 particion TEXT NOT NULL CHECK(particion IN ('ajuste','prueba')),
 facturado REAL CHECK(facturado>=0), medido REAL CHECK(medido>=0),
 referencia REAL CHECK(referencia>0), metodo TEXT NOT NULL CHECK(metodo IN ('medido','estimado','sin_dato')),
 universo INTEGER NOT NULL CHECK(universo>0), observados INTEGER NOT NULL CHECK(observados>=0 AND observados<=universo),
 fuente TEXT NOT NULL, origen TEXT NOT NULL CHECK(origen IN ('sintetico','real')),
 PRIMARY KEY(territorio,periodo),
 CHECK((metodo='medido' AND medido IS NOT NULL AND observados>0) OR (metodo<>'medido' AND medido IS NULL)));
CREATE TABLE incidente_verificado (
 territorio TEXT NOT NULL, periodo TEXT NOT NULL, etiqueta INTEGER CHECK(etiqueta IN (0,1)),
 fuente TEXT NOT NULL, verificacion TEXT NOT NULL CHECK(verificacion IN ('confirmado','sin_incidente_confirmado','desconocido')),
 origen TEXT NOT NULL CHECK(origen IN ('sintetico','real')),
 PRIMARY KEY(territorio,periodo), FOREIGN KEY(territorio,periodo) REFERENCES medicion(territorio,periodo),
 CHECK((etiqueta IS NOT NULL AND etiqueta=1 AND verificacion='confirmado') OR (etiqueta IS NOT NULL AND etiqueta=0 AND verificacion='sin_incidente_confirmado') OR (etiqueta IS NULL AND verificacion='desconocido')));'''
M_FIELDS='territorio periodo alcaldia particion facturado medido referencia metodo universo observados fuente origen'.split()
I_FIELDS='territorio periodo etiqueta fuente verificacion origen'.split()

def read(path,fields):
    with Path(path).open(encoding='utf-8-sig',newline='') as f:
        reader=csv.DictReader(f)
        if reader.fieldnames!=fields:raise ValueError(f'Unexpected columns: {path}')
        for row in reader:
            if None in row or any(v is None for v in row.values()): raise ValueError('Invalid row width')
            yield row

def numeric(v):
    if v=='':return None
    x=float(v)
    if not math.isfinite(x):raise ValueError('Nonfinite number')
    return x

def load(con,measurement,incidents):
    con.execute('PRAGMA foreign_keys=ON');con.executescript(DDL)
    for d in read(measurement,M_FIELDS):
        for k in ['facturado','medido','referencia']:d[k]=numeric(d[k])
        for k in ['universo','observados']:d[k]=int(d[k])
        if not all(d[k].strip() for k in ['territorio','alcaldia','fuente']):raise ValueError('Blank identity/source')
        dt.date.fromisoformat(d['periodo'])
        con.execute('INSERT INTO medicion VALUES ('+','.join('?' for _ in M_FIELDS)+')',[d[k] for k in M_FIELDS])
    for d in read(incidents,I_FIELDS):
        d['etiqueta']=None if d['etiqueta']=='' else int(d['etiqueta'])
        if not d['fuente'].strip():raise ValueError('Blank label source')
        con.execute('INSERT INTO incidente_verificado VALUES (?,?,?,?,?,?)',[d[k] for k in I_FIELDS])
    con.commit()

def ap(scores,labels):
    # Average precision by score thresholds, not trapezoid PR area; ties grouped.
    positives=sum(labels)
    if not positives:return None
    groups={}
    for s,y in zip(scores,labels): groups.setdefault(s,[]).append(y)
    tp=n=0;result=0
    for _,ys in sorted(groups.items(),reverse=True):
        g=sum(ys);tp+=g;n+=len(ys);result+=(g/positives)*(tp/n)
    return result

def metrics(rows,score,k):
    order=sorted(rows,key=lambda r:(-r[score],r['territorio'],r['periodo']))
    positives=sum(r['etiqueta'] for r in rows);tp=sum(r['etiqueta'] for r in order[:k]);
    return {'alerts':k,'tp':tp,'precision':tp/k,'recall':tp/positives if positives else None,'ap':ap([r[score] for r in rows],[r['etiqueta'] for r in rows])}

def evaluate(con,budget):
    con.row_factory=sqlite3.Row
    allrows=[dict(r) for r in con.execute('''SELECT m.*, i.etiqueta, i.fuente AS fuente_etiqueta,i.origen AS origen_etiqueta FROM medicion m LEFT JOIN incidente_verificado i USING(territorio,periodo)''')]
    if not allrows:raise ValueError('Empty measurement input')
    adjustment=[r for r in allrows if r['particion']=='ajuste'];test=[r for r in allrows if r['particion']=='prueba']
    if not adjustment or not test:raise ValueError('Need disjoint adjustment and test data')
    if {r['territorio'] for r in adjustment}&{r['territorio'] for r in test} or max(r['periodo'] for r in adjustment)>=min(r['periodo'] for r in test):raise ValueError('Territorial or temporal leakage')
    origins={r['origen'] for r in allrows}|{r['origen_etiqueta'] for r in allrows if r['origen_etiqueta'] is not None}
    if len(origins)!=1:raise ValueError('Cannot mix real and synthetic input')
    for r in allrows:
        if r['fuente_etiqueta'] and r['fuente_etiqueta']==r['fuente']:raise ValueError('Label and measurement source must be distinct')
        if r['metodo']=='medido' and r['referencia'] is not None:
            r['deficit']=max(0,(r['referencia']-r['medido'])/r['referencia'])
            r['tipo']='cero_observado' if r['medido']==0 else ('deficit' if r['medido']<r['referencia'] else 'exceso' if r['medido']>r['referencia'] else 'equilibrio')
        else:r['deficit']=None;r['tipo']='sin_medicion_utilizable'
    # Same A_g formula as the published ranking, applied to each fixed period and borough.
    # This benchmark uses territory-period input, not the original 2019 panel.
    groups={}
    for r in test:
        if r['facturado'] is not None:groups.setdefault((r['alcaldia'],r['periodo']),[]).append(r)
    for g in groups.values():
        values=[r['facturado'] for r in g];mu=statistics.mean(values);sd=statistics.pstdev(values)
        for r in g:r['baseline']=abs(r['facturado']-mu)/(sd+1e-9)
    eligible=[r for r in test if r['etiqueta'] is not None and r['deficit'] is not None and 'baseline' in r]
    if not eligible or not 0<budget<=len(eligible):raise ValueError('Invalid budget / no comparable labelled rows')
    if not any(r['etiqueta'] for r in eligible) or all(r['etiqueta'] for r in eligible):raise ValueError('Need positive and negative labels')
    labels_known=sum(r['etiqueta'] is not None for r in test)
    counts={k:sum(r['tipo']==k for r in test) for k in sorted({r['tipo'] for r in test})}
    # Bootstrap by territorial clusters, resampling whole territory histories. Descriptive only.
    rng=random.Random(42);by={}
    for r in eligible:by.setdefault(r['territorio'],[]).append(r)
    units=sorted(by);sample_stats={m:{q:[] for q in ('precision','recall','ap')} for m in ('baseline','deficit')}
    for _ in range(300):
        sample=[r for _ in units for r in by[rng.choice(units)]]
        if not sample:continue
        k=max(1,min(len(sample),round(budget*len(sample)/len(eligible))))
        for m in sample_stats:
            v=metrics(sample,m,k)
            for q in sample_stats[m]:
                if v[q] is not None:sample_stats[m][q].append(v[q])
    def interval(vals):
        if not vals:return None
        v=sorted(vals);return [v[int(.025*(len(v)-1))],v[int(.975*(len(v)-1))]]
    return {'mode':next(iter(origins)),'scientific_validation_established':False,'grain':'territory-period','adjustment_rows':len(adjustment),'test_rows':len(test),'eligible_rows':len(eligible),'eligible_fraction':len(eligible)/len(test),'label_coverage':labels_known/len(test),'meter_coverage':sum(r['observados'] for r in test)/sum(r['universo'] for r in test),'status_counts':counts,'positive_labels':sum(r['etiqueta'] for r in eligible),'budget':budget,'before':metrics(eligible,'baseline',budget),'after':metrics(eligible,'deficit',budget),'bootstrap_95_descriptive':{m:{q:interval(v) for q,v in s.items()} for m,s in sample_stats.items()},'uncertainty_note':'300 territorial cluster resamples, descriptive; does not establish real-world performance.'}

def main():
    p=argparse.ArgumentParser();p.add_argument('measurement');p.add_argument('incidents');p.add_argument('--budget',type=int,required=True);p.add_argument('--output',type=Path);a=p.parse_args()
    with sqlite3.connect(':memory:') as con:
        load(con,a.measurement,a.incidents);result=evaluate(con,a.budget)
    result['input_sha256']={Path(f).name:hashlib.sha256(Path(f).read_bytes()).hexdigest() for f in [a.measurement,a.incidents]}
    s=json.dumps(result,indent=2,ensure_ascii=True);print(s)
    if a.output:a.output.write_text(s+'\n',encoding='utf-8')
if __name__=='__main__':main()
