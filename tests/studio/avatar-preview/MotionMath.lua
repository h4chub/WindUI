-- Pure geometry and keyframes. Rotation is a flat GuiObject Z rotation, not a 3D flip.
local Motion={}
Motion.ArrowKeyframes={{Time=0,Angle=0},{Time=0.25,Angle=180},{Time=0.5,Angle=360},{Time=0.75,Angle=540},{Time=1,Angle=720}}
function Motion.RestRotation(open) return open and 180 or 0 end
function Motion.SpinTarget(startAngle,open)
 return startAngle+720+(Motion.RestRotation(open)-startAngle%360)%360
end
function Motion.ArrowRotation(time,startAngle,targetAngle)
 startAngle=startAngle or 0;targetAngle=targetAngle or 720
 time=math.max(0,math.min(1,time))
 for i=2,#Motion.ArrowKeyframes do
  local a,b=Motion.ArrowKeyframes[i-1],Motion.ArrowKeyframes[i]
  if time<=b.Time then return startAngle+(targetAngle-startAngle)*(a.Angle+(b.Angle-a.Angle)*(time-a.Time)/(b.Time-a.Time))/720 end
 end
 return targetAngle
end
function Motion.Fit(viewW,viewH,mainW,mainH,previewW,previewH)
 local span=mainW+64+previewW
 return math.max(0.05,math.min(1,math.max(1,viewW-24)/span,math.max(1,viewH-24)/math.max(mainH,previewH)))
end
function Motion.Right(mainX,mainY,mainW,mainH,scale,previewH,progress)
 return {CircleX=mainX+mainW+32*scale,CircleY=mainY+mainH/2,
  PreviewX=mainX+mainW+(64-68*progress)*scale,PreviewY=mainY+(mainH-previewH*scale)/2,
  MaskOffset=1.2-2.4*progress}
end
-- Matches the gradient's 0/.4 -> 0, .6/1 -> 1 transparency ramp.
function Motion.MaskTransparency(x,progress)
 local sample=x-(1.2-2.4*progress)
 return math.max(0,math.min(1,(sample-0.4)/0.2))
end
return Motion
