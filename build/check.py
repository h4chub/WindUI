"""Fail release builds if the library picks up application or Studio code."""
from pathlib import Path
import hashlib
root=Path(__file__).resolve().parents[1]
license_hash=hashlib.sha256((root/'LICENSE').read_bytes()).hexdigest()
assert license_hash=='44d844d76e61f8a2ce40cba22d1962d65153c8f140d94d52eb2cbad3c25f6020', 'Original MIT license changed'
bundle=(root/'dist/main.lua').read_text()
assert len(bundle)>10000
for token in ['HUSS_TEST','HUSS_SHOWCASE','HussHubBootstrap','src/core/Hub','SaveProfile','PlaceId']:
 assert token not in bundle, f'Non-library code in production bundle: {token}'
print('Library boundary and original-license checks passed')
