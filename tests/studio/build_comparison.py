"""Matched native Studio fixtures. No production source is rewritten for Studio."""
from pathlib import Path
import json,re,xml.etree.ElementTree as ET,os,subprocess,tempfile,tarfile,io
ROOT=Path(__file__).resolve().parents[2]
if os.environ.get('WINDUI_UPSTREAM_DIR'):
 UP=Path(os.environ['WINDUI_UPSTREAM_DIR']).resolve()
else:
 _temporary=tempfile.TemporaryDirectory(prefix='windui-upstream-')
 UP=Path(_temporary.name)
 archive=subprocess.run(['git','archive','d2c9bac5f96f997418d680d19cb759892542e492'],cwd=ROOT,check=True,stdout=subprocess.PIPE).stdout
 with tarfile.open(fileobj=io.BytesIO(archive)) as tar:tar.extractall(UP,filter='data')
OUT=ROOT/'tests/studio/generated';OUT.mkdir(exist_ok=True)
# Load only the comment scanner and XML helpers, without executing the legacy generator.
ns={'__file__':str(ROOT/'tests/studio/build_preview.py')}
code=(ROOT/'tests/studio/build_preview.py').read_text();exec(code[:code.index('def make(mode):')],ns)
strip_comments,item,source=ns['strip_comments'],ns['item'],ns['source']
def add_library(parent,base,original):
 module,pr=item(parent,'ModuleScript','WindUI');source(pr,'return require(script.src.Init)')
 nodes={'':module}
 files=sorted((base/'src').rglob('*.lua'))+[base/'build/package.lua']
 if original:
  # The upstream submodule is pinned to the same icon data as production.
  files=[p for p in files if 'Icons' not in p.relative_to(base).parts]
  files+=sorted((ROOT/'src/Icons').rglob('*.lua'))
 for p in files:
  rel=p.relative_to(ROOT) if 'Icons' in p.parts else p.relative_to(base)
  parts=rel.with_suffix('').parts
  for i,name in enumerate(parts[:-1]):
   key='/'.join(parts[:i+1]);par='/'.join(parts[:i])
   if key not in nodes:nodes[key]=item(nodes[par],'Folder',name)[0]
  def convert(m):
   target=(p.parent/m[1]).resolve();relpath=target.relative_to(base.resolve()) if target.is_relative_to(base.resolve()) else target.relative_to(ROOT.resolve())
   if relpath.suffix=='.lua':relpath=relpath.with_suffix('')
   expr='script:FindFirstAncestor("WindUI")'
   for name in relpath.parts:expr+=':WaitForChild('+json.dumps(name)+')'
   return 'require('+expr+')'
  text=re.sub(r'require\(["\'](\.[^"\']+)["\']\)',convert,p.read_text() if 'Icons' in p.parts else strip_comments(p.read_text()))
  node,pr=item(nodes['/'.join(parts[:-1])],'ModuleScript',parts[-1]);source(pr,text)
 return module
root=ET.Element('roblox',{'version':'4'});ET.SubElement(root,'External').text='null';ET.SubElement(root,'External').text='nil'
item(root,'Workspace','Workspace')
players,pr=item(root,'Players','Players');ET.SubElement(pr,'bool',{'name':'CharacterAutoLoads'}).text='false'
sp,_=item(root,'StarterPlayer','StarterPlayer');scripts,_=item(sp,'StarterPlayerScripts','StarterPlayerScripts')
for name,base,original in [('Original',UP,True),('Modified',ROOT,False)]:
 folder,_=item(scripts,'Folder',name);add_library(folder,base,original)
scenario,pr=item(scripts,'ModuleScript','ComparisonScenario');source(pr,(ROOT/'tests/studio/ComparisonScenario.lua').read_text())
checks,pr=item(scripts,'ModuleScript','BannerChecks');source(pr,(ROOT/'tests/studio/Checks.lua').read_text())
controller,pr=item(scripts,'ModuleScript','Comparison')
source(pr,'''local Comparison={}
function Comparison.Show(which,banner)
 local scripts=script.Parent
 local root=scripts[which].WindUI
 local ui=require(root)
 ui:SetParent(game.Players.LocalPlayer.PlayerGui)
 for _,name in ipairs({'Original','Modified'}) do
  if Comparison[name] then
   for _,gui in ipairs({Comparison[name].UI.ScreenGui,Comparison[name].UI.DropdownGui,Comparison[name].UI.TooltipGui,Comparison[name].UI.NotificationGui}) do gui.Enabled=false end
  end
 end
 if not Comparison[which] then
  local w=require(scripts.ComparisonScenario).Create(ui,banner)
  Comparison[which]={UI=ui,Window=w}
 end
 local entry=Comparison[which]
 for _,gui in ipairs({ui.ScreenGui,ui.DropdownGui,ui.TooltipGui,ui.NotificationGui}) do gui.Enabled=true end
 if which=='Modified' then entry.Window:SetBanner(banner==true) end
 print('[WINDUI_COMPARE]',which,banner,entry.Window.UIElements.Main.AbsolutePosition,entry.Window.UIElements.Main.AbsoluteSize,ui.Creator.Font,ui:GetCurrentTheme())
 return entry
end
return Comparison
''')
boot,pr=item(scripts,'LocalScript','ComparisonReady');source(pr,"print('[WINDUI_COMPARE] Ready. Use the client command bar to show Original or Modified.')")
ET.ElementTree(root).write(OUT/'WindUI-Locked-Comparison.rbxlx',encoding='utf-8',xml_declaration=True)
print('Built matched comparison fixture')
