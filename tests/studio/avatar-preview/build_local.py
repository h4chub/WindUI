"""Local fixture packaging only. No network, editor execution, git or permission changes."""
from pathlib import Path
import copy,hashlib,xml.etree.ElementTree as ET
HERE=Path(__file__).resolve().parent
IDENTITY='HussAvatarPreview-1.0.3-Owned-Local'
MODULES=['RoundedBlock','MotionMath','NoobModel','AvatarPreview','Scenario']
def item(parent,cls,name):
 n=ET.SubElement(parent,'Item',{'class':cls});p=ET.SubElement(n,'Properties');ET.SubElement(p,'string',{'name':'Name'}).text=name;return n,p
def source(p,s):ET.SubElement(p,'ProtectedString',{'name':'Source'}).text=s
def document():
 d=ET.Element('roblox',{'version':'4'})
 for value in ['null','nil']:ET.SubElement(d,'External').text=value
 return d
def addon(parent):
 n,_=item(parent,'Folder','HussAvatarPrototype')
 for module in MODULES:
  _,p=item(n,'ModuleScript',module);source(p,(HERE/(module+'.lua')).read_text())
base=ET.parse(HERE/'HussWindUI-1.0.0-local.rbxmx').getroot().find('Item')
baseVersion=[n for n in base.iter('Item')if n.findtext("Properties/string[@name='Name']")=='V1_0_0'][0]
assert hashlib.sha256(baseVersion.findtext("Properties/ProtectedString[@name='Source']").encode()).hexdigest()=='40924974d5c0293caaf948c6e14672254d9f6fb408753c0c5bdb0005729fa1a0'
d=document();item(d,'Workspace','Workspace');rep,_=item(d,'ReplicatedStorage','ReplicatedStorage');rep.append(copy.deepcopy(base));addon(rep)
_,p=item(rep,'StringValue','FixtureIdentity');ET.SubElement(p,'string',{'name':'Value'}).text=IDENTITY
_,p=item(d,'Players','Players');ET.SubElement(p,'bool',{'name':'CharacterAutoLoads'}).text='false'
_,p=item(d,'HttpService','HttpService');ET.SubElement(p,'bool',{'name':'HttpEnabled'}).text='false'
sp,_=item(d,'StarterPlayer','StarterPlayer');scripts,_=item(sp,'StarterPlayerScripts','StarterPlayerScripts')
_,p=item(scripts,'LocalScript','AvatarReviewBootstrap')
boot=f"""-- Exact owned local fixture: {IDENTITY}
-- Verify this filename, FixtureIdentity and this bootstrap BEFORE Test/client.
local Run=game:GetService('RunService')
assert(Run:IsStudio() and Run:IsClient(),'Owned Studio client only; never Run')
local storage=game:GetService('ReplicatedStorage')
assert(storage:WaitForChild('FixtureIdentity').Value=='{IDENTITY}','Wrong fixture')
require(storage:WaitForChild('HussAvatarPrototype'):WaitForChild('Scenario')).Start('{IDENTITY}')
"""
source(p,boot);(HERE/'AvatarReviewBootstrap.client.lua').write_text(boot)
path=HERE/(IDENTITY+'.rbxlx');ET.ElementTree(d).write(path,encoding='utf-8',xml_declaration=True)
model=document();addon(model);ET.ElementTree(model).write(HERE/'HussAvatarPrototype-1.0.3-local.rbxmx',encoding='utf-8',xml_declaration=True)
parsed=ET.parse(path)
for module in MODULES:
 nodes=[n for n in parsed.iter('Item')if n.findtext("Properties/string[@name='Name']")==module]
 assert len(nodes)==1 and nodes[0].findtext("Properties/ProtectedString[@name='Source']")== (HERE/(module+'.lua')).read_text()
print('Packaged exact pinned WindUI, five local modules, unique client fixture; XML sources match. No Studio run or clip is implied.')
