"""Package native ModuleScripts for isolated Studio previews. Production uses DarkLua."""
from pathlib import Path
import re,json,xml.etree.ElementTree as ET
ROOT=Path(__file__).resolve().parents[2]
OUT=ROOT/'tests/studio/generated';OUT.mkdir(exist_ok=True)
def strip_comments(s):
 out=[];i=0
 while i<len(s):
  if s.startswith('--',i):
   m=re.match(r'--\[(=*)\[',s[i:])
   if m:
    end=s.find(']'+m[1]+']',i+len(m[0]));end=len(s) if end<0 else end+2+len(m[1])
   else:
    end=s.find('\n',i);end=len(s) if end<0 else end
   out.append('\n'*s[i:end].count('\n'));i=end
  elif s[i] in ('"',"'"):
   quote=s[i];start=i;i+=1
   while i<len(s):
    if s[i]=='\\':i+=2;continue
    if s[i]==quote:i+=1;break
    i+=1
   out.append(s[start:i])
  else:
   m=re.match(r'\[(=*)\[',s[i:])
   if m:
    end=s.find(']'+m[1]+']',i+len(m[0]));end=len(s) if end<0 else end+2+len(m[1]);out.append(s[i:end]);i=end
   else:out.append(s[i]);i+=1
 return ''.join(out)
def item(parent,cls,name):
 node=ET.SubElement(parent,'Item',{'class':cls});pr=ET.SubElement(node,'Properties');ET.SubElement(pr,'string',{'name':'Name'}).text=name;return node,pr
def source(pr,s):ET.SubElement(pr,'ProtectedString',{'name':'Source'}).text=s
def make(mode):
 doc=ET.Element('roblox',{'version':'4'});ET.SubElement(doc,'External').text='null';ET.SubElement(doc,'External').text='nil'
 item(doc,'Workspace','Workspace')
 sp,_=item(doc,'StarterPlayer','StarterPlayer');scripts,_=item(sp,'StarterPlayerScripts','StarterPlayerScripts')
 root,pr=item(scripts,'ModuleScript','WindUI');source(pr,'return require(script.src.Init)')
 nodes={'':root}
 files=sorted(list((ROOT/'src').rglob('*.lua'))+list((ROOT/'apps').rglob('*.lua'))+list((ROOT/'examples').rglob('*.lua'))+[ROOT/'build/package.lua',ROOT/'tests/studio/Checks.lua'])
 for p in files:
  path=p.relative_to(ROOT).with_suffix('');parts=path.parts
  for i,name in enumerate(parts[:-1]):
   key='/'.join(parts[:i+1]);parent='/'.join(parts[:i])
   if key not in nodes:nodes[key]=item(nodes[parent],'Folder',name)[0]
  def convert(m):
   target=(p.parent/m[1]).resolve()
   if target.suffix!='.lua':target=target.with_suffix('.lua')
   assert target.exists(),str(target)
   expr='script:FindFirstAncestor("WindUI")'
   for name in target.relative_to(ROOT).with_suffix('').parts:expr+=':WaitForChild('+json.dumps(name)+')'
   return 'require('+expr+')'
  text=re.sub(r'require\(["\'](\.[^"\']+)["\']\)',convert,strip_comments(p.read_text()))
  n,pr=item(nodes['/'.join(parts[:-1])],'ModuleScript',parts[-1]);source(pr,text)
 boot,pr=item(scripts,'LocalScript','PreviewBootstrap')
 code="local started=os.clock();local heap=gcinfo()\nlocal root=script.Parent:WaitForChild('WindUI')\n"
 if mode=='Showcase':code+="local ui=require(root.examples.Showcase)\nui.PreviewMetrics={initializationMs=(os.clock()-started)*1000,heapDeltaKiB=gcinfo()-heap}\nprint('[HUSS_PREVIEW] READY',ui.Version,ui.PreviewMetrics.initializationMs,ui.PreviewMetrics.heapDeltaKiB)\n"
 else:code+="local ui=require(root);local app=require(root.apps['huss-hub'].src.core.Hub).Start({Library=ui})\nprint('[HUSS_PREVIEW] HUB READY',ui.Version)\n"
 source(pr,code)
 ET.ElementTree(doc).write(OUT/f'Huss-WindUI-{mode}.rbxlx',encoding='utf-8',xml_declaration=True)
 if mode=='Showcase':
  exports=[]
  def walk(node,path):
   for child in node.findall('Item'):
    name=child.find("Properties/string[@name='Name']").text
    src=child.find("Properties/ProtectedString[@name='Source']")
    if src is not None:exports.append({'path':path+[name],'source':src.text})
    walk(child,path+[name])
  walk(root,[])
  (OUT/'sources.json').write_text(json.dumps(exports))
for mode in ('Showcase','Hub'):make(mode)
print('Built isolated Studio fixtures. Production source unchanged.')
