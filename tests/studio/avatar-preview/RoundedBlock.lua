-- Pure rounded cuboid geometry. Native primitives only, no mesh or image assets.
local Rounded={}
function Rounded.Spec(size,radius)
 local x,y,z=size[1],size[2],size[3]
 assert(type(x)=='number'and type(y)=='number'and type(z)=='number'and x>0 and y>0 and z>0,'Positive dimensions required')
 assert(type(radius)=='number'and radius>0 and radius<math.min(x,y,z)/2,'Invalid radius')
 local r=radius;local ix,iy,iz=x-2*r,y-2*r,z-2*r
 local hx,hy,hz=ix/2,iy/2,iz/2
 local result={}
 local function add(shape,s,p,axis)result[#result+1]={Shape=shape,Size=s,Position=p,Axis=axis}end
 -- Only one core reaches each pair of outer flat faces; no coplanar exterior boxes.
 add('Block',{x,iy,iz},{0,0,0});add('Block',{ix,y,iz},{0,0,0});add('Block',{ix,iy,z},{0,0,0})
 for _,a in ipairs({-1,1})do for _,b in ipairs({-1,1})do
  add('Cylinder',{ix,2*r,2*r},{0,a*hy,b*hz},'X')
  add('Cylinder',{iy,2*r,2*r},{a*hx,0,b*hz},'Y')
  add('Cylinder',{iz,2*r,2*r},{a*hx,b*hy,0},'Z')
  for _,c in ipairs({-1,1})do add('Ball',{2*r,2*r,2*r},{a*hx,b*hy,c*hz})end
 end end
 return result
end
return Rounded
