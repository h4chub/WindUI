"""Guard the upstream appearance lock, including the three documented exceptions."""
from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parents[1]
lock=json.loads((root/'build/visual-lock.json').read_text())
def blob(path):
 data=path.read_bytes();return hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
for path,sha in lock['visualSource'].items():assert blob(root/path)==sha,'Locked upstream source changed: '+path
for path,data in lock['limitedChanges'].items():assert blob(root/path)==data['current'],'Reviewed exception changed: '+path
expected=set(lock['visualSource'])|set(lock['limitedChanges'])|{'src/components/SidebarBanner.lua','src/components/BannerLinks.lua','src/modules/IconProvider.lua','src/modules/StudioFeatures.lua'}
actual={p.relative_to(root).as_posix() for p in (root/'src').rglob('*.lua') if 'Icons' not in p.relative_to(root/'src').parts}
assert actual==expected,'Unexpected source outside the locked upstream set: '+str(actual^expected)
print(str(len(lock['visualSource']))+' upstream modules match; reviewed exceptions and banner boundary match')
