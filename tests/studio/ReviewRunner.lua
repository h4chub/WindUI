-- Instrumentation only. VirtualInput targets our experience UI, never Roblox Player or CoreGui.
local Run=game:GetService('RunService')
local Input=game:GetService('UserInputService')
local Runner={Results={}}
local function frame() Run.RenderStepped:Wait() end
function Runner.Virtual()
 local v=Input:CreateVirtualInput();assert(v,'VirtualInput unavailable; do not substitute a direct callback timing');return v
end
function Runner.Click(v,object)
 local inset=game:GetService('GuiService'):GetGuiInset()
 local point=object.AbsolutePosition+object.AbsoluteSize/2+inset
 v:SendMousePosition(point+Vector2.new(2,2));frame()
 v:SendMousePosition(point)
 frame()
 local sent=os.clock()
 v:SendMouseButton(point,Enum.UserInputType.MouseButton1,true)
 frame()
 v:SendMouseButton(point,Enum.UserInputType.MouseButton1,false)
 return sent
end
function Runner.Key(v,code)
 v:SendKey(true,code,false);frame();v:SendKey(false,code,false);frame()
end
function Runner.Load(which,banner,features,probe,mode)
 assert(Run:IsStudio(),'Owned Studio fixture only')
 local root=script.Parent[which][mode=='native' and 'WindUI' or 'Bundle']:Clone()
 root.Parent=script.Parent
 local ui=require(root)
 local window,handles=require(script.Parent.ReviewScenario).Create(ui,banner,features,probe)
 return {UI=ui,Window=window,Handles=handles,Root=root}
end
function Runner.Dispose(entry)
 entry.Window:Destroy();task.wait(0.5);entry.Root:Destroy()
end
function Runner.Benchmark(which,banner,run)
 local virtual=Runner.Virtual()
 local started=os.clock();local clicked;local armed=false;local attempts=0
 local features=which=='Candidate' and {SearchShortcut=true,RememberWindow=true,ReducedMotion=false} or nil
 local entry=Runner.Load(which,banner,features,function() if armed and not clicked then clicked=os.clock() end end)
 local made=os.clock()
 local hitbox=entry.Handles.Toggle.ToggleFrame.UIElements.Main:FindFirstChild('Hitbox',true)
 assert(hitbox,'Original toggle hitbox missing')
 -- Bounded input probe during opening. This loop exists only in this test fixture.
 for _=1,120 do
  frame()
  if entry.Window.UIElements.Main.Main.Visible then
   armed=true;attempts+=1;Runner.Click(virtual,hitbox)
   frame();if clicked then break end
  end
 end
 assert(clicked,'No real toggle click reached its callback')
 local record={Variant=which,Banner=banner,Run=run,ConstructionMs=(made-started)*1000,
  FirstClickMs=(clicked-started)*1000,Attempts=attempts,StudioVersion=version(),FeaturesEnabled=features~=nil,
  Viewport={X=entry.UI.ScreenGui.AbsoluteSize.X,Y=entry.UI.ScreenGui.AbsoluteSize.Y}}
 table.insert(Runner.Results,record)
 print('[WINDUI_PROFILE] '..game:GetService('HttpService'):JSONEncode(record))
 Runner.Dispose(entry)
 return record
end
function Runner.Batch(run)
 local orders={
  {{'Baseline',false},{'Candidate',false},{'Candidate',true},{'Baseline',true}},
  {{'Candidate',true},{'Baseline',true},{'Baseline',false},{'Candidate',false}},
  {{'Baseline',true},{'Candidate',true},{'Candidate',false},{'Baseline',false}},
  {{'Candidate',false},{'Baseline',false},{'Baseline',true},{'Candidate',true}},
 }
 local sequence=orders[(run-1)%4+1]
 for _,case in ipairs(sequence) do Runner.Benchmark(case[1],case[2],run) end
 print('[WINDUI_PROFILE] SESSION COMPLETE '..run)
end
function Runner.Responsiveness(which)
 local e=Runner.Load(which,true,nil,nil);local w=e.Window;local v=Runner.Virtual();task.wait(1)
 local hidden,closed,opened,settled,dragged
 local conns={
  w.UIElements.Main:GetPropertyChangedSignal('Visible'):Connect(function()if not w.UIElements.Main.Visible then hidden=os.clock() end end),
  w.UIElements.Main.Main:GetPropertyChangedSignal('Visible'):Connect(function()if w.UIElements.Main.Main.Visible then opened=os.clock()else closed=os.clock()end end),
  w.UIElements.Main:GetPropertyChangedSignal('Size'):Connect(function()if w.UIElements.Main.Size==w.Size then settled=os.clock()end end),
 }
 local minimize
 for _,b in pairs(w.TopBarButtons)do if b.Name=='Minimize'then minimize=b.Object end end
 local press=Runner.Click(v,minimize);task.wait(0.6)
 assert(closed and hidden,'Minimize input or close did not complete')
 local reopen=os.clock();w:Open();task.wait(1)
 assert(opened and settled,'Open did not settle')
 local main=w.UIElements.Main;local startPosition=main.AbsolutePosition
 local p=main.Main.Topbar.AbsolutePosition+Vector2.new(100,26)+game:GetService('GuiService'):GetGuiInset()
 v:SendMousePosition(p);frame();v:SendMouseButton(p,Enum.UserInputType.MouseButton1,true);frame()
 local dragStart=os.clock()
 local c=main:GetPropertyChangedSignal('Position'):Connect(function()if not dragged then dragged=os.clock()end end)
 v:SendMousePosition(p+Vector2.new(40,0));frame();frame();v:SendMouseButton(p+Vector2.new(40,0),Enum.UserInputType.MouseButton1,false);task.wait(0.2)
 local data={Variant=which,CloseInputMs=(closed-press)*1000,CloseHiddenMs=(hidden-press)*1000,OpenReadyMs=(opened-reopen)*1000,OpenSettledMs=(settled-reopen)*1000,
  DragFirstChangeMs=dragged and (dragged-dragStart)*1000 or nil,DragDistance=(main.AbsolutePosition-startPosition).X}
 c:Disconnect();for _,conn in ipairs(conns)do conn:Disconnect()end
 print('[WINDUI_RESPONSE] '..game:GetService('HttpService'):JSONEncode(data));Runner.Dispose(e);return data
end
return Runner
