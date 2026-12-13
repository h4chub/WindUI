local Rounded=dofile(arg[1]..'/RoundedBlock.lua')
local count=0
local function check(ok,label)assert(ok,label);count=count+1 end
for _,case in ipairs({{Size={1,2,1},Radius=0.075},{Size={2,2,1},Radius=0.09}})do
 local specs=Rounded.Spec(case.Size,case.Radius)
 check(#specs==23,'bounded native primitive count')
 local shapes={Block=0,Cylinder=0,Ball=0}
 for _,s in ipairs(specs)do
  shapes[s.Shape]=shapes[s.Shape]+1
  local extents={table.unpack(s.Size)}
  if s.Axis=='Y'then extents={s.Size[2],s.Size[1],s.Size[3]}end
  if s.Axis=='Z'then extents={s.Size[3],s.Size[2],s.Size[1]}end
  for axis=1,3 do
   check(extents[axis]>0 and math.abs(s.Position[axis])+extents[axis]/2<=case.Size[axis]/2+1e-8,'outer bounds preserved')
  end
 end
 check(shapes.Block==3 and shapes.Cylinder==12 and shapes.Ball==8,'rounded cuboid topology')
 -- Face centers and corners of every outer bound are reached by construction.
 check(specs[1].Size[1]==case.Size[1]and specs[2].Size[2]==case.Size[2]and specs[3].Size[3]==case.Size[3],'same flat faces')
end
check(not pcall(Rounded.Spec,{1,2,1},0.5),'reject excessive radius')
check(not pcall(Rounded.Spec,{0,2,1},0.1),'reject invalid size')
-- Minimal geometry-only doubles. This does not emulate rendering or Roblox physics.
local vecMeta={__add=function(a,b)return setmetatable({X=a.X+b.X,Y=a.Y+b.Y,Z=a.Z+b.Z},getmetatable(a))end}
local Vector3={new=function(x,y,z)return setmetatable({X=x or 0,Y=y or 0,Z=z or 0},vecMeta)end}
local Color3={fromRGB=function(r,g,b)return {Lerp=function(self,other,t)return {Amount=t}end}end}
local cfmeta={__mul=function(a,b)return a end}
local CFrame={new=function(...)return setmetatable({},cfmeta)end,Angles=function(...)return setmetatable({},cfmeta)end}
local objects={}
local Instance={new=function(kind)local o={ClassName=kind,PivotTo=function()end};objects[#objects+1]=o;return o end}
local env=setmetatable({Vector3=Vector3,Color3=Color3,CFrame=CFrame,Instance=Instance,Enum={Material={SmoothPlastic=1},SurfaceType={Smooth=1},PartType={Cylinder=1,Ball=2},MeshType={Head=1}},script={Parent={RoundedBlock={}}},require=function()return Rounded end},{__index=_G})
local model=assert(loadfile(arg[1]..'/NoobModel.lua','t',env))().Build({})
check(model.PartCount==199,'199 parts fixed at creation, no per-frame rebuilding')
check(model.BodyRadius==0.075 and model.TorsoRadius==0.09,'subtle radius')
for _,o in ipairs(objects)do
 check(o.ClassName=='Model'or o.ClassName=='Part'or o.ClassName=='SpecialMesh','no face, scripts, remotes or Humanoid')
 if o.ClassName=='Part'then check(o.Anchored and not o.CanCollide and not o.CanTouch and not o.CanQuery,'passive mannequin')end
end
print(count..' pure geometry/model-double checks passed; NOT Studio rendering proof')
