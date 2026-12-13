-- Native local geometry. Soft contact shading is simulated, never cast shadows.
-- No Humanoid, face, uploaded mesh, external texture, game target or idle loop.
local Rounded=require(script.Parent.RoundedBlock)
local Noob={}
function Noob.Build(parent)
 local model=Instance.new('Model');model.Name='FacelessPreviewNoob';model.Parent=parent
 local yellow=Color3.fromRGB(245,205,48);local blue=Color3.fromRGB(13,105,172);local green=Color3.fromRGB(75,151,75)
 local count=0
 local function part(name,size,position,color)
  local p=Instance.new('Part');p.Name=name;p.Size=size;p.CFrame=CFrame.new(position)
  p.Color=color;p.Material=Enum.Material.SmoothPlastic;p.Reflectance=0;p.Anchored=true;p.CanCollide=false
  p.CanTouch=false;p.CanQuery=false;p.CastShadow=false;p.TopSurface=Enum.SurfaceType.Smooth;p.BottomSurface=Enum.SurfaceType.Smooth
  p.Parent=model;count=count+1;return p
 end
 local function rounded(name,size,position,color,radius)
  for i,spec in ipairs(Rounded.Spec(size,radius))do
   local offset=Vector3.new(table.unpack(spec.Position))
   local p=part(name..i,Vector3.new(table.unpack(spec.Size)),position+offset,color)
   if spec.Shape=='Ball'then p.Shape=Enum.PartType.Ball end
   if spec.Shape=='Cylinder'then
    p.Shape=Enum.PartType.Cylinder
    if spec.Axis=='Y'then p.CFrame=p.CFrame*CFrame.Angles(0,0,math.pi/2)
    elseif spec.Axis=='Z'then p.CFrame=p.CFrame*CFrame.Angles(0,math.pi/2,0)end
   end
  end
 end
 local head=part('Head',Vector3.new(1.75,1.1,1.2),Vector3.new(0,2.1,0),yellow)
 local mesh=Instance.new('SpecialMesh');mesh.MeshType=Enum.MeshType.Head;mesh.Parent=head
 -- Same outer bounds and proportions as 1.0.2. Small radii, not capsule limbs.
 rounded('Torso',{2,2,1},Vector3.new(0,0.55,0),blue,0.09)
 rounded('LeftArm',{1,2,1},Vector3.new(-1.54,0.55,0),yellow,0.075)
 rounded('RightArm',{1,2,1},Vector3.new(1.54,0.55,0),yellow,0.075)
 rounded('LeftLeg',{1,2,1},Vector3.new(-0.52,-1.5,0),green,0.075)
 rounded('RightLeg',{1,2,1},Vector3.new(0.52,-1.5,0),green,0.075)
 local dark=Color3.fromRGB(14,17,20)
 -- Lower-contrast contact falloff stays inside the flat portions of rounded faces.
 -- Both front/back contacts are shaded by the native directional light; these
 -- small front patches only add ambient contact depth at the resting view.
 local function verticalFade(name,x0,direction,y,z,height,width,color,strength)
  for i=1,8 do
   local t=(i-0.5)/8
   part(name..i,Vector3.new(width/8,height,0.002),Vector3.new(x0+direction*t*width,y,z),color:Lerp(dark,strength*(1-t)^2))
  end
 end
 for _,side in ipairs({-1,1})do
  verticalFade('ArmContact',side*1.116,side,0.55,0.502,1.84,0.14,yellow,0.22)
  verticalFade('TorsoContact',side*0.909,-side,0.55,0.502,1.80,0.12,blue,0.16)
  part('InnerArmShade',Vector3.new(0.002,1.84,0.84),Vector3.new(side*1.039,0.55,0),yellow:Lerp(dark,0.20))
  verticalFade('LegContact',side*0.096,side,-1.5,0.502,1.84,0.12,green,0.22)
  part('InnerLegShade',Vector3.new(0.002,1.84,0.84),Vector3.new(side*0.019,-1.5,0),green:Lerp(dark,0.20))
 end
 for i=1,8 do
  local t=(i-0.5)/8
  part('HipShade'..i,Vector3.new(1.80,0.12/8,0.002),Vector3.new(0,-0.359+t*0.12,0.502),blue:Lerp(dark,0.16*(1-t)^2))
  for _,side in ipairs({-1,1})do
   part('LegTopShade'..i,Vector3.new(0.84,0.12/8,0.002),Vector3.new(side*0.52,-0.576-t*0.12,0.502),green:Lerp(dark,0.20*(1-t)^2))
  end
 end
 part('UnderHeadShade',Vector3.new(1.25,0.002,0.70),Vector3.new(0,1.551,0),blue:Lerp(dark,0.18))
 -- Soft nested elliptical footprint. The lighter outside rings blend into the panel.
 for i=1,6 do
  local p=part('GroundContact'..i,Vector3.new(0.002,2.0+i*0.18,0.9+i*0.13),Vector3.new(0,-2.515-i*0.003,0),dark)
  p.Shape=Enum.PartType.Cylinder;p.CFrame=p.CFrame*CFrame.Angles(0,0,math.pi/2);p.Transparency=0.93+i*0.009
 end
 model:PivotTo(CFrame.new())
 return {Model=model,PartCount=count,Shading='soft_static_contact_geometry',BodyRadius=0.075,TorsoRadius=0.09}
end
return Noob
