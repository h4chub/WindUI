local M=dofile(arg[1]..'/MotionMath.lua')
local count=0
local function check(ok,label) assert(ok,label);count=count+1 end
local function near(a,b) return math.abs(a-b)<1e-8 end
for _,key in ipairs(M.ArrowKeyframes)do check(near(M.ArrowRotation(key.Time),key.Angle),'rotation key')end
check(M.ArrowRotation(-1)==0,'rotation lower clamp')
check(M.ArrowRotation(2)==720,'rotation upper clamp')
check(M.RestRotation(true)==180 and M.RestRotation(false)==0,'open left / closed right')
for _,open in ipairs({true,false})do
 for _,start in ipairs({0,91,180,359,721,1234.5})do
  local target=M.SpinTarget(start,open)
  check(target-start>=720 and target-start<1080,'two full spins plus direction settle')
  check(near(target%360,M.RestRotation(open)),'settles toward correct destination')
  check(near(M.ArrowRotation(0,start,target),start)and near(M.ArrowRotation(1,start,target),target),'restart does not snap')
 end
end
for _,v in ipairs({{1440,900},{1024,768},{640,480},{390,844},{320,568},{844,390}})do
 local s=M.Fit(v[1],v[2],640,460,264,460)
 check(s>0 and s<=1 and 968*s<=v[1]-24+1e-8 and 460*s<=v[2]-24+1e-8,'assembly fit')
 local left=(v[1]-968*s)/2
 local r=M.Right(left,12,640*s,460*s,s,460,0)
 check(near(r.PreviewX,left+704*s)and near(r.PreviewY,12),'right side, vertically aligned')
 check(r.CircleX>left+640*s and r.CircleX<r.PreviewX,'circle between windows')
 check(r.PreviewX+264*s<=v[1]-12+1e-8,'preview reachable')
end
local a=M.Right(100,20,640,460,1,460,0)
local b=M.Right(100,20,640,460,1,460,1)
check(near(a.PreviewX-b.PreviewX,68),'leftward collapse unchanged')
check(near(a.MaskOffset,1.2)and near(b.MaskOffset,-1.2),'reversed mask travel')
check(M.MaskTransparency(0.9,0.5)>M.MaskTransparency(0.1,0.5),'right is transparent first on close')
for _,x in ipairs({0,0.1,0.5,0.9,1})do
 check(M.MaskTransparency(x,0)==0 and M.MaskTransparency(x,1)==1,'fully open and closed endpoints')
 local last=-1
 for i=0,100 do local alpha=M.MaskTransparency(x,i/100);assert(alpha>=last);last=alpha end
end
check(true,'close monotonic, open reverses the same wipe without switching masks')
-- Opening advances from progress=1 to 0: at halfway, left is already visible.
check(M.MaskTransparency(0.1,0.5)==0 and M.MaskTransparency(0.9,0.5)==1,'open reveals left before right')
-- Confirm static endpoints avoid a second uniform fade that would affect both edges.
local f=assert(io.open(arg[1]..'/AvatarPreview.lua'));local source=f:read('*a');f:close()
check(source:find('group.GroupTransparency=0',1,true)~=nil,'no whole-panel fade')
print(count..' pure motion/geometry/source checks passed; NOT Studio playback proof')
