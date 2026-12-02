#!/usr/bin/env python3
"""Check the portable release and actual Cloudflare transport, not just export success."""
import gzip
import hashlib
from html.parser import HTMLParser
import json
from pathlib import Path
import sys
import urllib.request

urllib.request.install_opener(urllib.request.build_opener())
urllib.request._opener.addheaders = [('User-Agent','PattayaKings-release-verification/1.0')]
base = sys.argv[1] if len(sys.argv)>1 else 'http://localhost:8788'
root = Path(__file__).resolve().parent.parent
site = root/'dist/site'
class Links(HTMLParser):
    def __init__(self): super().__init__(); self.links=[]; self.ids=set(); self.images=[]
    def handle_starttag(self,tag,attrs):
        attrs=dict(attrs)
        if 'id' in attrs: self.ids.add(attrs['id'])
        if tag in ('a','link') and 'href' in attrs: self.links.append(attrs['href'])
        if tag=='img': self.images.append(attrs); self.links.append(attrs['src'])

for page in (site/'index.html',site/'play/index.html'):
    parsed=Links();parsed.feed(page.read_text())
    for img in parsed.images: assert img.get('alt'),f'Missing alt: {img}'
    for link in parsed.links:
        if link.startswith('#'): assert link[1:] in parsed.ids,link
        if link.startswith('/'):
            target=site/link.split('#')[0].lstrip('/')
            assert target.exists(),f'Missing {target}'
assert '.wasm' not in (site/'index.html').read_text()
assert '.pck' not in (site/'index.html').read_text()
metadata=json.loads((site/'build.json').read_text())
with urllib.request.urlopen(base+'/build.json',timeout=30) as response:
    assert json.load(response)==metadata,'Hosted build does not match local artifact'
for suffix in ('wasm','pck'):
    path=f'/play/releases/{metadata["build"]}/index.{suffix}'
    request=urllib.request.Request(base+path)
    with urllib.request.urlopen(request,timeout=120) as response:
        data=response.read()
        if response.headers.get('Content-Encoding')=='gzip': data=gzip.decompress(data)
        local=(site/path.lstrip('/')).read_bytes()
        assert hashlib.sha256(data).digest()==hashlib.sha256(local).digest(),f'Corrupted {suffix}'
        if suffix=='wasm': assert response.headers['Content-Type'].startswith('application/wasm')
        assert 'immutable' in response.headers['Cache-Control']
        etag=response.headers['ETag']
    with urllib.request.urlopen(urllib.request.Request(base+path,method='HEAD'),timeout=30) as response:
        assert response.status==200 and response.headers['ETag']==etag and not response.read()
    print(f'{suffix}: verified {len(data):,} decoded bytes, MIME, immutable caching and HEAD')
print('PASS: local links, image descriptions, deferred game payload and exact hosted build')
