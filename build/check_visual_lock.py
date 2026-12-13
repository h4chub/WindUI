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
optional=lock.get('optInUserControls',{})
expected |= set(optional.get('modules',{}))
for path,sha in optional.get('modules',{}).items():assert blob(root/path)==sha,'Opt-in source changed: '+path
if optional:
 entry='-- Opt-in user-facing controls; no GUI or listener is created until requested.\nfunction WindUI:UserControls(Window, Options)\n return require("./modules/UserControls").new(self, Window, Options)\nend\n\n'
 init=(root/'src/Init.lua').read_bytes()
 assert init.count(entry.encode())==1,'Entry point must occur once'
 baseline=init.replace(entry.encode(),b'',1)
 actualBaseline=hashlib.sha1(b'blob '+str(len(baseline)).encode()+b'\0'+baseline).hexdigest()
 assert actualBaseline==optional['baselineInit'],'Stock initialization changed beyond the opt-in method'
actual={p.relative_to(root).as_posix() for p in (root/'src').rglob('*.lua') if 'Icons' not in p.relative_to(root/'src').parts}
assert actual==expected,'Unexpected source outside the locked upstream set: '+str(actual^expected)
print(str(len(lock['visualSource']))+' upstream modules match; reviewed exceptions and banner boundary match')
