#!/usr/bin/env python3
"""Stream large Godot files through Pages without R2 or a separate origin."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import re
import shutil

parser = argparse.ArgumentParser()
parser.add_argument('--history', type=Path, help='Verified map of prior build IDs to immutable Pages deployment URLs')
args = parser.parse_args()
root = Path(__file__).resolve().parent.parent
site, output = root/'dist/site', root/'dist/cloudflare'
history = json.loads(args.history.read_text()) if args.history else {}
for build, url in history.items():
    if not re.fullmatch(r'[a-f0-9]{20}',build) or not re.fullmatch(r'https://[a-f0-9]{8}\.farm-brb-pattaya-kings\.pages\.dev',url):
        raise SystemExit('Invalid prior deployment identity')
if output.exists(): shutil.rmtree(output)
shutil.copytree(site,output)
packages = {}
for file in list((output/'play/releases').rglob('*')):
    if file.suffix not in ('.wasm','.pck'): continue
    raw = file.read_bytes()
    data = gzip.compress(raw,compresslevel=9,mtime=0) if file.suffix=='.wasm' else raw
    parts = []
    for offset in range(0,len(data),20*1024*1024):
        part = file.with_name(file.name+f'.{offset//(20*1024*1024)}.bin')
        part.write_bytes(data[offset:offset+20*1024*1024])
        parts.append('/'+str(part.relative_to(output)))
    packages['/'+str(file.relative_to(output))] = dict(parts=parts,size=len(data),sha256=hashlib.sha256(raw).hexdigest(),type='application/wasm' if file.suffix=='.wasm' else 'application/octet-stream',encoding='gzip' if file.suffix=='.wasm' else None)
    file.unlink()
worker = (root/'website/cloudflare-worker.js').read_text().replace('__PACKAGES__',json.dumps(packages)).replace('__HISTORY__',json.dumps(history))
(output/'_worker.js').write_text(worker)
(output/'deployment-history.json').write_text(json.dumps(history,indent=2)+'\n')
(output/'_routes.json').write_text(json.dumps(dict(version=1,include=['/','/play','/play/*'],exclude=['/play/releases/*.bin','/play/player.*']))+'\n')
for file in output.rglob('*'):
    if file.is_file() and file.stat().st_size>25*1024*1024: raise SystemExit(f'File exceeds Pages limit: {file}')
print(f'Cloudflare package: {output}; {len(packages)} streamed payloads; {len(history)} older builds retained')
