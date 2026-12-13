"""Package the built bundle into a local owned Studio fixture. Never launches Studio."""
from pathlib import Path
import argparse,hashlib,xml.etree.ElementTree as ET
ROOT=Path(__file__).resolve().parents[2]
args=argparse.ArgumentParser();args.add_argument('--out',required=True);dest=Path(args.parse_args().out)
dest.mkdir(parents=True,exist_ok=False)
identity='HussUserControls-1.1.0-Owned-Local'
def doc():
 d=ET.Element('roblox',{'version':'4'})
 for value in ['null','nil']:ET.SubElement(d,'External').text=value
 return d
def item(parent,cls,name):
 n=ET.SubElement(parent,'Item',{'class':cls});p=ET.SubElement(n,'Properties');ET.SubElement(p,'string',{'name':'Name'}).text=name;return n,p
def source(p,s):ET.SubElement(p,'ProtectedString',{'name':'Source'}).text=s
bundle=(ROOT/'dist/main.lua').read_text();assert 'UserControls'in bundle
fallback=(ROOT/'versions/1.0.0.lua').read_text()
versions={'V1_1_0':bundle,'V1_0_0':fallback}
def package(parent):
 root,p=item(parent,'ModuleScript','HussWindUI')
 source(p,"""assert(game:GetService('RunService'):IsStudio() and game:GetService('RunService'):IsClient(),'Use a local Studio client')
return function(version)
 local map={['1.1.0']='V1_1_0',['1.0.0']='V1_0_0'}
 return require(script.Versions[assert(map[version or '1.1.0'],'Choose 1.1.0 or 1.0.0')])
end
""")
 v,_=item(root,'Folder','Versions')
 for name,text in versions.items():_,p=item(v,'ModuleScript',name);source(p,text)
model=doc();package(model);ET.ElementTree(model).write(dest/'HussWindUI-1.1.0-review.rbxmx',encoding='utf-8',xml_declaration=True)
d=doc();item(d,'Workspace','Workspace');rep,_=item(d,'ReplicatedStorage','ReplicatedStorage');package(rep)
_,p=item(rep,'StringValue','FixtureIdentity');ET.SubElement(p,'string',{'name':'Value'}).text=identity
_,p=item(rep,'ModuleScript','UserControlsDemo');source(p,(ROOT/'examples/UserControlsStudio.lua').read_text())
_,p=item(d,'Players','Players');ET.SubElement(p,'bool',{'name':'CharacterAutoLoads'}).text='false'
_,p=item(d,'HttpService','HttpService');ET.SubElement(p,'bool',{'name':'HttpEnabled'}).text='false'
sp,_=item(d,'StarterPlayer','StarterPlayer');scripts,_=item(sp,'StarterPlayerScripts','StarterPlayerScripts')
_,p=item(scripts,'LocalScript','UserControlsReviewBootstrap')
source(p,f"""-- Exact local fixture: {identity}. Never substitute an older review window.
local Run=game:GetService('RunService')
assert(Run:IsStudio() and Run:IsClient(),'Studio client only')
local storage=game:GetService('ReplicatedStorage')
assert(storage:WaitForChild('FixtureIdentity').Value=='{identity}','Wrong fixture')
local ui=require(storage:WaitForChild('HussWindUI'))('1.1.0')
require(storage:WaitForChild('UserControlsDemo'))(ui)
""")
path=dest/(identity+'.rbxlx');ET.ElementTree(d).write(path,encoding='utf-8',xml_declaration=True)
parsed=ET.parse(path)
for name,text in versions.items():
 nodes=[n for n in parsed.iter('Item')if n.findtext("Properties/string[@name='Name']")==name]
 assert len(nodes)==1 and nodes[0].findtext("Properties/ProtectedString[@name='Source']")==text
(dest/'LICENSE').write_bytes((ROOT/'LICENSE').read_bytes())
(dest/'README.txt').write_text('Local Studio review, not a release.\nOpen '+path.name+' and confirm its title, FixtureIdentity and bootstrap before Test/client. Never Run or execute in an older window or Player.\nUse the existing original dark Settings demo. Search inside Quality; use its refresh icon; drag Level and inspect live counter versus applied count; try repeated Refresh preview clicks; Check error notification deliberately prints a console error. Copy selects text unless a supported host action is supplied.\nDesktop and phone rendering/input/clipboard/performance are NOT VERIFIED by this package build. Script HTTP is off; engine font/image cache or network is separate. Stop Test and close only this fixture.\nThe embedded original version 1.0.0 stays available for rollback without the new demo.\n')
(dest/'SHA256SUMS.txt').write_text(''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+p.name+'\n'for p in sorted(dest.iterdir())if p.is_file()))
print('Packaged local ModuleScript model and uniquely named fixture; XML sources round-trip exactly. Studio was not launched.')
