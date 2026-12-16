#!/usr/bin/env python3
"""Historical recovery mode; never downloads a replacement or rewrites manifests.
Run against a pinned checkout of Data_Warehouse_IJCOPI, into a new staging dir.
--solo selects extension inputs. Full mode delegates to upstream corpus verifier.
"""
import argparse, hashlib, json, shutil, subprocess, sys, tempfile, os
from pathlib import Path

PIN = '8971c9b5daad3e6edc8174ba326b36bbc73e3a08'
CHUNK = 1024 * 1024

def safe(root, relative):
    root = root.resolve()
    rel = Path(relative)
    if rel.is_absolute() or '..' in rel.parts or not rel.parts:
        raise ValueError(f'Unsafe path: {relative}')
    p = root / rel
    if any(q.is_symlink() for q in [p, *p.parents] if q != root and root in q.parents):
        raise ValueError(f'Symlink: {relative}')
    if root not in p.resolve().parents:
        raise ValueError(f'Path outside root: {relative}')
    return p

def digest(path):
    sha, md5, size = hashlib.sha256(), hashlib.md5(), 0
    with path.open('rb') as f:
        for chunk in iter(lambda: f.read(CHUNK), b''):
            size += len(chunk); sha.update(chunk); md5.update(chunk)
    return {'bytes':size, 'sha256':sha.hexdigest(), 'md5':md5.hexdigest()}

def verify(actual, expected, label):
    for key in ('bytes','sha256','md5','md5_oficial'):
        if expected.get(key) is not None and actual['md5' if key=='md5_oficial' else key] != expected[key]:
            raise ValueError(f'{label}: {key} mismatch')

def expected_path(f):
    return ('warehouse_ampliado/snapshots/' if f.get('snapshot') else f'warehouse_ampliado/datos_crudos/{f["id"]}/') + f['archivo']

def recover_selected(repo, destination, ids):
    repo, destination = repo.resolve(), destination.resolve()
    if destination == repo or repo in destination.parents or destination in repo.parents:
        raise ValueError('Use an external staging directory')
    catalogue = json.loads((repo/'corpus/catalogo.json').read_text(encoding='utf-8'))
    manifest = json.loads((repo/'warehouse_ampliado/fuentes.json').read_text(encoding='utf-8'))
    fs={f['id']:f for f in manifest['fuentes']}; cs={f['id']:f for f in catalogue['sources'] if f['scope']=='extension_manifest'}
    if len(fs)!=len(manifest['fuentes']) or len(cs)!=sum(f['scope']=='extension_manifest' for f in catalogue['sources']):
        raise ValueError('Duplicate input IDs')
    tasks=[]
    for id in dict.fromkeys(ids):
        if id not in fs or id not in cs: raise ValueError(f'{id}: missing metadata')
        f,c=fs[id],cs[id]; exp=c['expected']
        if c['availability']!='preserved' or not f.get('sha256') or not f.get('md5') or not f.get('bytes'):
            raise ValueError(f'{id}: incomplete pinned metadata')
        verify(exp, f, id+' catalogue vs manifest')
        if c['restore_path']!=expected_path(f): raise ValueError(f'{id}: wrong restore path')
        target=safe(destination,c['restore_path']); parts=[]
        for part in c['storage']['files']:
            path=safe(repo/'corpus',part['path']); verify(digest(path),part,id+' part'); parts.append(path)
        if not parts: raise ValueError(f'{id}: no parts')
        if target.exists(): verify(digest(target),exp,id+' existing')
        tasks.append((id,target,parts,exp))
    destination.mkdir(parents=True,exist_ok=True)
    required=sum(exp['bytes'] for _,target,_,exp in tasks if not target.exists())
    if shutil.disk_usage(destination).free < required: raise OSError(f'Insufficient staging space: {required} bytes required')
    report=[]
    for id,target,parts,exp in tasks:
        reused=target.exists()
        if not reused:
            target.parent.mkdir(parents=True,exist_ok=True)
            fd,tmp=tempfile.mkstemp(dir=target.parent,prefix='.history-')
            try:
                with os.fdopen(fd,'wb') as out:
                    for p in parts:
                        with p.open('rb') as inp: shutil.copyfileobj(inp,out,CHUNK)
                verify(digest(Path(tmp)),exp,id+' restored')
                # Never replace a conflicting preexisting file.
                if target.exists(): raise FileExistsError(target)
                os.replace(tmp,target)
            finally:
                if os.path.exists(tmp): os.unlink(tmp)
        report.append({'id':id,'status':'verified_existing' if reused else 'restored','path':str(target.relative_to(destination)),**digest(target)})
    return report

def pinned(repo):
    if shutil.which('git'):
        revision=subprocess.check_output(['git','-C',str(repo),'rev-parse','HEAD'],text=True).strip()
        if revision!=PIN: raise ValueError(f'Expected revision {PIN}, got {revision}')
    else:
        revision=PIN  # metadata is independently verified against pinned Git blob IDs below
    blobs={'corpus/catalogo.json':'e136d7bd3818d424e1ffa92285d5d355e44221e7','warehouse_ampliado/fuentes.json':'c30500921966fcb01c2f7e68e6687b61ed2c2d13','corpus/scripts/preparar_corpus.py':'e59bbc33c5992f155cf6047480e6347ed81765b2'}
    for rel,expected in blobs.items():
        if not (repo/rel).exists():
            if rel.endswith('preparar_corpus.py'):continue
            raise ValueError('Missing '+rel)
        raw=(repo/rel).read_bytes()
        actual=hashlib.sha1(f'blob {len(raw)}\0'.encode()+raw).hexdigest()
        if actual!=expected:raise ValueError('Modified metadata: '+rel)
    return revision

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--repo',type=Path,required=True);p.add_argument('--destino',type=Path,required=True)
    p.add_argument('--solo',nargs='+');p.add_argument('--informe',type=Path)
    a=p.parse_args(); repo=a.repo.resolve(); dest=a.destino.resolve()
    try:
        rev=pinned(repo)
        if dest==repo or repo in dest.parents or dest in repo.parents: raise ValueError('External staging required')
        if a.solo:
            result={'revision':rev,'mode':'selected_inputs','full_warehouse_rebuilt':False,'sources':recover_selected(repo,dest,a.solo)}
        else:
            cat=json.loads((repo/'corpus/catalogo.json').read_text(encoding='utf-8'))
            dest.mkdir(parents=True,exist_ok=True)
            if shutil.disk_usage(dest).free<cat['summary']['expected_bytes']: raise OSError('Insufficient free space for full restoration')
            proc=subprocess.run([sys.executable,str(repo/'corpus/scripts/preparar_corpus.py'),'--restore-to',str(dest)],cwd=repo,check=True,capture_output=True,text=True)
            result={'revision':rev,'mode':'full_corpus_restore','full_warehouse_rebuilt':False,'upstream_report':json.loads(proc.stdout)}
        s=json.dumps(result,indent=2,ensure_ascii=True);print(s)
        if a.informe:a.informe.write_text(s+'\n',encoding='utf-8')
        return 0
    except (OSError,ValueError,KeyError,TypeError,subprocess.SubprocessError) as e:
        print('Historical recovery failed:',e,file=sys.stderr);return 1
if __name__=='__main__': sys.exit(main())
