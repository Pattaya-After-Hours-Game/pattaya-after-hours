#!/usr/bin/env python3
"""Retain immutable old deployments before updating the existing Pages project."""
import json
import os
from pathlib import Path
import tomllib
import urllib.error
import urllib.request

urllib.request.install_opener(urllib.request.build_opener())
urllib.request._opener.addheaders = [('User-Agent','PattayaKings-release-verification/1.0')]
account = 'd4d0853fa7c000fb4081b97fe40aea36'
project = 'farm-brb-pattaya-kings'
token = os.environ.get('CLOUDFLARE_API_TOKEN')
if not token:
    config = Path.home()/'.config/.wrangler/config/default.toml'
    token = tomllib.loads(config.read_text())['oauth_token']
request = urllib.request.Request(f'https://api.cloudflare.com/client/v4/accounts/{account}/pages/projects/{project}',headers={'Authorization':'Bearer '+token})
try:
    state = json.load(urllib.request.urlopen(request,timeout=30))['result']
except urllib.error.HTTPError as error:
    raise SystemExit(f'Cloudflare inventory failed ({error.code}). Refresh Wrangler login.') from None
if 'pattayakings.com' not in state['domains']:
    raise SystemExit('PattayaKings.com is not attached to the expected project')
previous = state['canonical_deployment']['url']

def read_json(path):
    with urllib.request.urlopen(previous+path,timeout=30) as response:
        return json.load(response)

try:
    build = read_json('/build.json')
    history = read_json('/deployment-history.json')
    history[build['build']] = previous
except (urllib.error.HTTPError,json.JSONDecodeError):
    # Only the verified original holding-page deployment can lack build metadata.
    if previous != 'https://d914de9c.farm-brb-pattaya-kings.pages.dev':
        raise SystemExit('Existing deployment lacks build history; refusing to lose older payload routes') from None
    history = {}
root = Path(__file__).resolve().parent.parent
(root/'dist').mkdir(exist_ok=True)
(root/'dist/deployment-history.json').write_text(json.dumps(history,indent=2)+'\n')
print(f'Preserved {len(history)} prior builds; rollback deployment: {previous}')
