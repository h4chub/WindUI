-- LOCAL owned Studio prototype. Does not modify the pinned WindUI module.
local Run=game:GetService('RunService')
local Input=game:GetService('UserInputService')
local Tweens=game:GetService('TweenService')
local Motion=require(script.Parent.MotionMath)
local Noob=require(script.Parent.NoobModel)
local Preview={}
function Preview.Mount(ui,window,options)
 assert(Run:IsStudio()and Run:IsClient(),'Owned Studio client only')
 options=options or{}
 local width,height=264,460
 local self={Open=true,Destroyed=false,ReducedMotion=false,Connections={},Owned={},Tagged={}}
 local main=window.UIElements.Main
 local screen=Instance.new('ScreenGui');screen.Name='HussAvatarPreviewLocal';screen.ResetOnSpawn=false
 screen.IgnoreGuiInset=true;screen.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
 screen.DisplayOrder=ui.ScreenGui.DisplayOrder+1;screen.Parent=ui.ScreenGui.Parent
 local function connect(signal,fn)
  local c=signal:Connect(fn);table.insert(self.Connections,c);return c
 end
 local function new(kind,properties,tags)
  local object=Instance.new(kind)
  for key,value in pairs(properties)do object[key]=value end
  if tags then ui.Creator.AddThemeObject(object,tags);table.insert(self.Tagged,object)end
  table.insert(self.Owned,object);return object
 end
 local function label(parent,text,size,position,fontSize)
  return new('TextLabel',{Parent=parent,Text=text,Size=size,Position=position,TextSize=fontSize or 14,
   FontFace=Font.new(ui.Creator.Font,Enum.FontWeight.Medium),BackgroundTransparency=1,RichText=false,
   TextXAlignment=Enum.TextXAlignment.Left},{TextColor3='Text'})
 end
 local function corner(parent,radius)new('UICorner',{Parent=parent,CornerRadius=UDim.new(0,radius)})end
 local function remember(instance)
  table.insert(self.Owned,instance)
  for _,object in ipairs(instance:GetDescendants())do table.insert(self.Owned,object)end
 end
 local wrapper=new('Frame',{Name='PreviewPosition',Parent=screen,BackgroundTransparency=1,Size=UDim2.fromOffset(width,height)})
 local previewScale=new('UIScale',{Parent=wrapper,Scale=1})
 local group=new('CanvasGroup',{Name='PreviewSurface',Parent=wrapper,Size=UDim2.fromScale(1,1),BorderSizePixel=0,
  GroupTransparency=0,BackgroundTransparency=0,Active=true},{BackgroundColor3='Background'})
 corner(group,window.UICorner)
 local wipe=new('UIGradient',{Parent=group,Rotation=0,Offset=Vector2.new(1.2,0),
  Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.4,0),NumberSequenceKeypoint.new(0.6,1),NumberSequenceKeypoint.new(1,1)})})
 label(group,'ESP preview',UDim2.new(1,-54,0,44),UDim2.fromOffset(14,0),14)
 local close=new('TextButton',{Name='ClosePreview',Parent=group,Text='',BackgroundTransparency=1,
  Size=UDim2.fromOffset(40,40),Position=UDim2.new(1,-42,0,2),Selectable=true})
 local closeIcon=ui.Creator.Image('x','Close preview',0,window.Folder,'AvatarPreview',true)
 closeIcon.Parent=close;closeIcon.Size=UDim2.fromOffset(16,16);closeIcon.Position=UDim2.fromOffset(12,12);remember(closeIcon)
 local inner=new('Frame',{Parent=group,Position=UDim2.fromOffset(7,44),Size=UDim2.new(1,-14,1,-51),BorderSizePixel=0},{BackgroundColor3='PanelBackground',BackgroundTransparency='PanelBackgroundTransparency'})
 corner(inner,window.UICorner-4)
 local viewport=new('ViewportFrame',{Name='Mannequin',Parent=inner,BackgroundTransparency=1,
  Active=true,Position=UDim2.fromOffset(5,13),Size=UDim2.new(1,-10,1,-45),BorderSizePixel=0,
  Ambient=Color3.fromRGB(76,83,95),LightColor=Color3.fromRGB(230,230,225),LightDirection=Vector3.new(-1,-1,-0.8)})
 local world=new('WorldModel',{Parent=viewport,Name='OwnedPreviewWorld'})
 local mannequin=Noob.Build(world)
 local camera=new('Camera',{Parent=viewport,FieldOfView=35})
 camera.CFrame=CFrame.lookAt(Vector3.new(6.6,2.5,10),Vector3.new(0,0.1,0));viewport.CurrentCamera=camera
 local footer=label(inner,'Drag to rotate',UDim2.new(1,0,0,26),UDim2.new(0,0,1,-29),11)
 footer.TextXAlignment=Enum.TextXAlignment.Center;footer.TextTransparency=0.4
 local overlay=new('Frame',{Parent=inner,Position=viewport.Position,Size=viewport.Size,BackgroundTransparency=1,Active=false})
 local box=new('Frame',{Name='SampleBox',Parent=overlay,BackgroundTransparency=1,Position=UDim2.fromScale(0.1,0.08),Size=UDim2.fromScale(0.8,0.85),Active=false})
 local stroke=new('UIStroke',{Parent=box,Thickness=1,Color=Color3.fromRGB(132,181,255)})
 local name=label(overlay,'Preview',UDim2.new(1,0,0,20),UDim2.fromScale(0,0),12);name.TextXAlignment=Enum.TextXAlignment.Center
 local health=new('Frame',{Name='SampleHealth',Parent=overlay,Position=UDim2.fromScale(0.92,0.08),Size=UDim2.new(0,3,0.85,0),BorderSizePixel=0,BackgroundColor3=Color3.fromRGB(62,208,91),Active=false})
 local circleHolder=new('Frame',{Name='RightSideArrowPosition',Parent=screen,Size=UDim2.fromOffset(44,44),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,ZIndex=10})
 local circleScale=new('UIScale',{Parent=circleHolder,Scale=1})
 local circle=new('TextButton',{Name='TogglePreview',Parent=circleHolder,Text='',Size=UDim2.fromScale(1,1),BorderSizePixel=0,
  BackgroundTransparency=0,Selectable=true,AutoButtonColor=true},{BackgroundColor3='ElementBackground'})
 corner(circle,99)
 local arrow=ui.Creator.Image('arrow-right','Toggle avatar preview',0,window.Folder,'AvatarPreview',true)
 arrow.Rotation=Motion.RestRotation(true);arrow.Parent=circle;arrow.Size=UDim2.fromOffset(22,22);arrow.AnchorPoint=Vector2.new(0.5,0.5);arrow.Position=UDim2.fromScale(0.5,0.5);remember(arrow)
 local progress=new('NumberValue',{Name='RevealProgress',Value=0})
 local rotation=new('NumberValue',{Name='SpinProgress',Value=0})
 local revealTween,spinTween,revealDone,spinDone
 local spinning=false;local spinStart=180;local spinTarget=180
 local moving={};local yaw=0;local dragging=false
 local function stopDrag()
  dragging=false
  for _,c in ipairs(moving)do c:Disconnect()end;table.clear(moving)
 end
 local function stopReveal()
  if revealDone then revealDone:Disconnect();revealDone=nil end
  if revealTween then revealTween:Cancel();revealTween=nil end
 end
 local function stopSpin(settle)
  spinning=false
  if spinDone then spinDone:Disconnect();spinDone=nil end
  if spinTween then spinTween:Cancel();spinTween=nil end
  if settle~=false then arrow.Rotation=Motion.RestRotation(self.Open)end
  rotation.Value=0
 end
 local busy=false;local fitting=false
 local content=main:FindFirstChild('Main')
 local function layout()
  if self.Destroyed or busy then return end
  busy=true
  local scale=ui.UIScaleObj.Scale
  previewScale.Scale=scale;circleScale.Scale=scale
  local pos,size=main.AbsolutePosition,main.AbsoluteSize
  local layout=Motion.Right(pos.X,pos.Y,size.X,size.Y,scale,height,progress.Value)
  circleHolder.Position=UDim2.fromOffset(layout.CircleX,layout.CircleY)
  wrapper.Position=UDim2.fromOffset(layout.PreviewX,layout.PreviewY)
  wipe.Offset=Vector2.new(layout.MaskOffset,0)
  group.GroupTransparency=0 -- directional wipe only; no whole-panel dimming
  local show=main.Visible and not window.Closed and(not content or content.Visible)
  circleHolder.Visible=show
  wrapper.Visible=show and(progress.Value<1 or self.Open)
  busy=false
 end
 local function fit(center)
  if self.Destroyed or fitting then return end
  fitting=true
  local view=screen.AbsoluteSize
  if view.X<=0 or view.Y<=0 then fitting=false;return end
  local mainW,mainH=window.Size.X.Offset,window.Size.Y.Offset
  local scale=Motion.Fit(view.X,view.Y,mainW,mainH,width,height)
  -- Reuse WindUI's existing scale behavior. Never stack the preview below the window.
  if math.abs(window:GetUIScale()-scale)>0.001 then window:SetUIScale(scale)end
  if center then
   local left=(view.X-(mainW+64+width)*scale)/2
   window.Position=UDim2.fromOffset(left+mainW*scale/2,view.Y/2);main.Position=window.Position
  else
   local left=main.Position.X.Scale*view.X+main.Position.X.Offset-mainW*scale/2
   local top=main.Position.Y.Scale*view.Y+main.Position.Y.Offset-mainH*scale/2
   local minY=12+math.max(0,(height-mainH)*scale/2)
   local maxY=math.max(minY,view.Y-12-math.max(mainH,height)*scale+math.max(0,(height-mainH)*scale/2))
   local x=math.clamp(left,12,math.max(12,view.X-12-(mainW+64+width)*scale))
   local y=math.clamp(top,minY,maxY)
   if math.abs(x-left)>0.5 or math.abs(y-top)>0.5 then
    window.Position=UDim2.fromOffset(x+mainW*scale/2,y+mainH*scale/2);main.Position=window.Position
   end
  end
  layout();fitting=false
 end
 local function spin()
  if self.ReducedMotion then stopSpin();return end
  local current=arrow.Rotation
  stopSpin(false)
  spinStart=current;spinTarget=Motion.SpinTarget(current,self.Open);spinning=true
  rotation.Value=0
  spinTween=Tweens:Create(rotation,TweenInfo.new(0.9,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out),{Value=1})
  spinDone=spinTween.Completed:Connect(function(state)
   if state==Enum.PlaybackState.Completed then stopSpin()end
  end)
  spinTween:Play()
 end
 function self:SetOpen(value,animate,rotate)
  if self.Destroyed then return end
  self.Open=value==true
  if not self.Open then stopDrag()end
  stopReveal()
  local visible=main.Visible and not window.Closed and(not content or content.Visible)
  if rotate~=false and animate~=false and not self.ReducedMotion and visible then spin()else stopSpin()end
  if animate==false or self.ReducedMotion or not visible then
   progress.Value=self.Open and 0 or 1;layout();return
  end
  layout()
  revealTween=Tweens:Create(progress,TweenInfo.new(0.54,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Value=self.Open and 0 or 1})
  revealDone=revealTween.Completed:Connect(function(state)
   if state==Enum.PlaybackState.Completed then
    stopReveal();layout()
    print('[HUSS_AVATAR_REVEAL]',self.Open,'right-side only')
   end
  end)
  revealTween:Play()
 end
 function self:SetOverlay(values)
  if self.Destroyed then return end
  if values.Box~=nil then box.Visible=values.Box==true end
  if values.Name~=nil then name.Visible=values.Name==true end
  if values.Health~=nil then health.Visible=values.Health==true end
  if typeof(values.Color)=='Color3'then stroke.Color=values.Color end
 end
 function self:SetReducedMotion(value)
  self.ReducedMotion=value==true;stopSpin();self:SetOpen(self.Open,false,false)
 end
 function self:Inspect()
  return {Open=self.Open,Progress=progress.Value,ArrowRotation=arrow.Rotation,Parts=mannequin.PartCount,
   Side='Right',Face=false,Shading=mannequin.Shading,BodyRadius=mannequin.BodyRadius,TorsoRadius=mannequin.TorsoRadius,Scale=ui.UIScaleObj.Scale,ReducedMotion=self.ReducedMotion}
 end
 function self:Destroy()
  if self.Destroyed then return end;self.Destroyed=true
  stopDrag();stopReveal();stopSpin()
  for _,c in ipairs(self.Connections)do c:Disconnect()end;table.clear(self.Connections)
  local owned={};for _,o in ipairs(self.Owned)do owned[o]=true end
  for object in pairs(owned)do ui.Creator.Objects[object]=nil end
  for i=#ui.Creator.FontObjects,1,-1 do if owned[ui.Creator.FontObjects[i]]then table.remove(ui.Creator.FontObjects,i)end end
  progress:Destroy();rotation:Destroy();screen:Destroy();table.clear(self.Owned);table.clear(self.Tagged)
 end
 connect(progress.Changed,layout)
 connect(rotation.Changed,function(value)if not self.Destroyed and spinning then arrow.Rotation=Motion.ArrowRotation(value,spinStart,spinTarget)end end)
 connect(circle.Activated,function()self:SetOpen(not self.Open,true,true)end)
 connect(close.Activated,function()self:SetOpen(false,true,false)end)
 connect(main:GetPropertyChangedSignal('AbsolutePosition'),function()layout()end)
 connect(main:GetPropertyChangedSignal('AbsoluteSize'),function()fit(false)end)
 connect(ui.UIScaleObj:GetPropertyChangedSignal('Scale'),layout)
 connect(main:GetPropertyChangedSignal('Position'),function()fit(false)end)
 local function visibilityChanged()
  if not main.Visible or window.Closed or(content and not content.Visible)then stopDrag();stopReveal();stopSpin();progress.Value=self.Open and 0 or 1 end
  layout()
 end
 connect(main:GetPropertyChangedSignal('Visible'),visibilityChanged)
 if content then connect(content:GetPropertyChangedSignal('Visible'),visibilityChanged)end
 connect(screen:GetPropertyChangedSignal('AbsoluteSize'),function()fit(false)end)
 connect(main.Destroying,function()self:Destroy()end)
 connect(viewport.InputBegan,function(input)
  if not self.Open or not main.Visible or self.Destroyed then return end
  if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then return end
  stopDrag();dragging=true
  local start=input.Position.X;local original=yaw
  table.insert(moving,Input.InputChanged:Connect(function(nextInput)
   if not dragging then return end
   local mouse=input.UserInputType==Enum.UserInputType.MouseButton1 and nextInput.UserInputType==Enum.UserInputType.MouseMovement
   if mouse or nextInput==input then
    yaw=original+(nextInput.Position.X-start)*0.012
    mannequin.Model:PivotTo(CFrame.Angles(0,yaw,0))
   end
  end))
  table.insert(moving,Input.InputEnded:Connect(function(ended)if ended==input then stopDrag()end end))
  table.insert(moving,Input.WindowFocusReleased:Connect(stopDrag))
 end)
 fit(true);layout()
 print('[HUSS_AVATAR_MODEL] parts='..mannequin.PartCount..' shading=soft_static_contact_geometry face=false')
 return self
end
return Preview
