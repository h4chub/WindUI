-- Real local geometry. Contact shading is static colored geometry, not cast shadows.
-- No Humanoid, face, image assets, scripts, external model, game target or physics loop.
local Noob={}
function Noob.Build(parent)
 local model=Instance.new('Model');model.Name='FacelessPreviewNoob';model.Parent=parent
 local yellow=Color3.fromRGB(245,205,48);local blue=Color3.fromRGB(13,105,172);local green=Color3.fromRGB(75,151,75)
 local count=0
 local function part(name,size,position,color)
  local p=Instance.new('Part');p.Name=name;p.Size=size;p.CFrame=CFrame.new(position)
  p.Color=color;p.Material=Enum.Material.SmoothPlastic;p.Anchored=true;p.CanCollide=false
  p.CanTouch=false;p.CanQuery=false;p.CastShadow=false;p.TopSurface=Enum.SurfaceType.Smooth;p.BottomSurface=Enum.SurfaceType.Smooth
  p.Parent=model;count=count+1;return p
 end
 local head=part('Head',Vector3.new(1.75,1.1,1.2),Vector3.new(0,2.1,0),yellow)
 local mesh=Instance.new('SpecialMesh');mesh.MeshType=Enum.MeshType.Head;mesh.Parent=head
 part('Torso',Vector3.new(2,2,1),Vector3.new(0,0.55,0),blue)
 part('LeftArm',Vector3.new(1,2,1),Vector3.new(-1.54,0.55,0),yellow)
 part('RightArm',Vector3.new(1,2,1),Vector3.new(1.54,0.55,0),yellow)
 part('LeftLeg',Vector3.new(1,2,1),Vector3.new(-0.52,-1.5,0),green)
 part('RightLeg',Vector3.new(1,2,1),Vector3.new(0.52,-1.5,0),green)
 local dark=Color3.fromRGB(5,7,8)
 -- Small non-overlapping shade bands on front surfaces around actual contact seams.
 local function verticalFade(name,x0,direction,y,z,height,width,color,strength)
  local bands=8
  for i=1,bands do
   local t=(i-0.5)/bands
   part(name..i,Vector3.new(width/bands,height,0.002),Vector3.new(x0+direction*t*width,y,z),color:Lerp(dark,strength*(1-t)^2))
  end
 end
 for _,side in ipairs({-1,1})do
  verticalFade('ArmContact',side*1.04,side,0.55,0.502,1.98,0.17,yellow,0.48)
  verticalFade('TorsoContact',side*1,-side,0.55,0.502,1.98,0.10,blue,0.28)
  part('InnerArmShade',Vector3.new(0.002,1.98,0.98),Vector3.new(side*1.039,0.55,0),yellow:Lerp(dark,0.40))
  verticalFade('LegContact',side*0.02,side,-1.5,0.502,1.98,0.12,green,0.42)
  part('InnerLegShade',Vector3.new(0.002,1.98,0.98),Vector3.new(side*0.019,-1.5,0),green:Lerp(dark,0.38))
 end
 for i=1,8 do
  local t=(i-0.5)/8
  part('HipShade'..i,Vector3.new(1.98,0.16/8,0.002),Vector3.new(0,-0.45+t*0.16,0.502),blue:Lerp(dark,0.30*(1-t)^2))
  for _,side in ipairs({-1,1})do
   part('LegTopShade'..i,Vector3.new(0.98,0.16/8,0.002),Vector3.new(side*0.52,-0.5-t*0.16,0.502),green:Lerp(dark,0.30*(1-t)^2))
  end
 end
 -- A subtle under-head contact patch on the torso top. No mark is put on the face.
 part('UnderHeadShade',Vector3.new(1.35,0.002,0.85),Vector3.new(0,1.551,0),blue:Lerp(dark,0.24))
 -- Static flattened contact discs under the feet, clearly not a real shadow renderer.
 for i=1,4 do
  local p=part('GroundContact'..i,Vector3.new(0.002,2.8+i*0.16,1.3+i*0.14),Vector3.new(0,-2.515-i*0.003,0),dark)
  p.Shape=Enum.PartType.Cylinder;p.CFrame=p.CFrame*CFrame.Angles(0,0,math.pi/2);p.Transparency=0.78+i*0.035
 end
 model:PivotTo(CFrame.new())
 return {Model=model,PartCount=count,Shading='static_contact_geometry'}
end
return Noob
