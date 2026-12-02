#!/usr/bin/env python3
"""Create a portable static site; Cloudflare transport is packaged separately."""
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess

root = Path(__file__).resolve().parent.parent
export = root / 'dist/web'
site = root / 'dist/site'
# Hash the actual executable/data, including uncommitted development builds.
digest = hashlib.sha256()
for name in ('index.js', 'index.wasm', 'index.pck'):
    digest.update((export / name).read_bytes())
for source in [export/'index.html', *sorted((root/'website/public').rglob('*'))]:
    if source.is_file():
        digest.update(str(source.relative_to(root)).encode())
        digest.update(source.read_bytes())
build = digest.hexdigest()[:20]
prefix = f'/play/releases/{build}'
if site.exists():
    shutil.rmtree(site)
shutil.copytree(root / 'website/public', site)
payload = site / prefix.lstrip('/')
payload.mkdir(parents=True)
for source in export.iterdir():
    if source.is_file() and source.suffix != '.html':
        shutil.copy2(source, payload / source.name)
for name in ('player.js','player.css'):
    shutil.copy2(site/'play'/name,payload/name)
html = (export / 'index.html').read_text()
for name in ('player.js','player.css','index.icon.png','index.apple-touch-icon.png'):
    html = html.replace(f'/play/{name}',f'{prefix}/{name}').replace(f'"{name}"',f'"{prefix}/{name}"')
# Godot emits local executable URLs. Anchor all of them to this atomic build.
html = html.replace('src="index.js"', f'src="{prefix}/index.js"')
html = html.replace('"executable":"index"', f'"executable":"{prefix}/index"')
html = html.replace('"index.pck":', f'"{prefix}/index.pck":').replace('"index.wasm":', f'"{prefix}/index.wasm":')
(site / 'play/index.html').write_text(html)
version = re.search(r'config/version="([^"]+)"', (root / 'project.godot').read_text())[1]
metadata = dict(build=build, version=version, commit=subprocess.check_output(['git','rev-parse','HEAD'],cwd=root,text=True).strip(),engine=(root/'.godot-version').read_text().strip(),threaded=False)
(site / 'build.json').write_text(json.dumps(metadata, indent=2)+'\n')
(site / '_headers').write_text('''/*
  X-Content-Type-Options: nosniff
  Referrer-Policy: strict-origin-when-cross-origin
  X-Frame-Options: SAMEORIGIN
/play/
  Cache-Control: public, max-age=0, must-revalidate
/play/releases/*
  Cache-Control: public, max-age=31536000, immutable
''')
(site / '_redirects').write_text('/play /play/ 301\n')
print(f'Portable site: {site} · build {build}')
