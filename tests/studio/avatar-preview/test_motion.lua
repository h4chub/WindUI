local M=dofile(arg[1]..'/MotionMath.lua')
local count=0
local function check(ok,label) assert(ok,label);count=count+1 end
local function near(a,b) return math.abs(a-b)<1e-8 end
for _,key in ipairs(M.ArrowKeyframes)do check(near(M.ArrowRotation(key.Time),key.Angle),'rotation key')end
check(M.ArrowRotation(-1)==0,'rotation lower clamp')
check(M.ArrowRotation(2)==720,'rotation upper clamp')
local previous=-1
for i=0,1000 do local a=M.ArrowRotation(i/1000);assert(a>=previous and a<=720);previous=a end
check(true,'rotation monotonic across 1001 samples')
for _,v in ipairs({{1440,900},{1024,768},{640,480},{390,844},{320,568},{844,390}})do
 local s=M.Fit(v[1],v[2],640,460,264,460)
 check(s>0 and s<=1 and 968*s<=v[1]-24+1e-8 and 460*s<=v[2]-24+1e-8,'assembly fit')
 local left=(v[1]-968*s)/2
 local r=M.Right(left,12,640*s,460*s,s,460,0)
 check(near(r.PreviewX,left+704*s) and near(r.PreviewY,12),'right side, vertically aligned')
 check(r.CircleX>left+640*s and r.CircleX<r.PreviewX,'circle between windows')
 check(r.PreviewX+264*s<=v[1]-12+1e-8,'preview reachable')
end
local a=M.Right(100,20,640,460,1,460,0)
local b=M.Right(100,20,640,460,1,460,1)
check(near(a.PreviewX-b.PreviewX,68),'leftward collapse')
check(near(a.MaskOffset,-1.2)and near(b.MaskOffset,1.2),'left-to-right wipe range')
print(count..' pure motion/geometry checks passed; NOT Studio rendering/input proof')
