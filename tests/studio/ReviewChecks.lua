local Checks={}
function Checks.Run(mode)
 local runner=require(script.Parent.ReviewRunner)
 local Input=game:GetService('UserInputService');local Http=game:GetService('HttpService')
 local virtual=runner.Virtual();local count=0
 local function check(ok,label) assert(ok,label);count+=1;print('[REVIEW_CHECK] PASS '..label) end
 local e=runner.Load('Candidate',true,{SearchShortcut={KeyCode=Enum.KeyCode.F,Modifier=Enum.KeyCode.LeftControl},RememberWindow=true},nil,mode or 'native')
 local w=e.Window;Checks.Entry=e;task.wait(1)
 local function shortcut()
  virtual:SendKey(true,Enum.KeyCode.LeftControl,false);runner.Key(virtual,Enum.KeyCode.F);virtual:SendKey(false,Enum.KeyCode.LeftControl,false);task.wait(0.2)
 end
 local function searchClosed() return not w.CurrentSearch or not w.CurrentSearch.Container.Visible end
 runner.Click(virtual,w.UIElements.Search);task.wait(0.2)
 check(w.CurrentSearch and w.CurrentSearch.Container.Visible,'Original mouse search opens')
 w.CurrentSearch:Close(true);task.wait(0.2)
 local text=e.Handles.Input.InputFrame.UIElements.Main:FindFirstChildWhichIsA('TextBox',true)
 text:CaptureFocus();shortcut()
 check(Input:GetFocusedTextBox()==text and searchClosed(),'Shortcut does not steal active input')
 text:ReleaseFocus()
 local controls=w.TabModule.Tabs[1].UIElements.ContainerFrame
 local selection=w.TabModule.Tabs[2].UIElements.ContainerFrame
 local function spacer(parent,order)
  local f=Instance.new('Frame');f.BackgroundTransparency=1;f.Size=UDim2.fromOffset(1,900);f.LayoutOrder=order;f.Parent=parent;return f
 end
 local a=spacer(controls,10000);local b=spacer(selection,1)
 e.Handles.Color.ElementFrame.LayoutOrder=10000
 task.wait(0.2);controls.CanvasPosition=Vector2.new(0,80)
 local before=controls.CanvasPosition.Y
 shortcut();local search=w.CurrentSearch
 check(Input:GetFocusedTextBox()==search.TextBox,'Shortcut focuses original search field')
 virtual:SendTextInput('Color picker');task.wait(0.2)
 check(search.TopMatch and search.TopMatch.Tab==2,'Top control match identified')
 local color=e.Handles.Color.Default
 runner.Key(virtual,Enum.KeyCode.Return);task.wait(0.25)
 check(w.CurrentTab==2 and selection.CanvasPosition.Y>0,'Enter selects tab and scrolls control into view')
 check(e.Handles.Color.Default==color,'Enter does not activate the control')
 local escapeDelivered=pcall(function()runner.Key(virtual,Enum.KeyCode.Escape)end)
 if not escapeDelivered then
  print('[REVIEW_LIMIT] VirtualInput reserves Escape for CoreGui; invoking the same cancellation handler. Physical Escape needs human review.')
  search:CancelKeyboard()
 end
 task.wait(0.25)
 check(w.CurrentTab==1 and math.abs(controls.CanvasPosition.Y-before)<1 and searchClosed(),'Esc restores original tab and scroll')
 check(Input:GetFocusedTextBox()==nil,'Esc releases search focus')
 -- Contract double for the existing profile Get/Set/Save/Load interface, not a production backend.
 local values={};local disk
 local profile={Get=function(_,k)return values[k]end,Set=function(_,k,v)values[k]=v end,
  Save=function()disk=Http:JSONEncode({__version=1.2,__custom=values});return true end,
  Load=function()values=Http:JSONDecode(disk).__custom;return values end}
 w:SetCurrentConfig(profile);w:SetSize(UDim2.fromOffset(640,420));w:SelectTab(2)
 w.Position=UDim2.fromScale(0.99,0.99);w.UIElements.Main.Position=w.Position
 task.wait(0.2);selection.CanvasPosition=Vector2.new(0,300);profile:Save()
 check(values.__winduiWindowState.Size.X==640 and values.__winduiWindowState.ActiveTab.Index==2,'Existing profile custom data stores size/tab/position/scroll')
 w:SetSize(UDim2.fromOffset(720,520));w:SelectTab(1);selection.CanvasPosition=Vector2.zero
 profile:Load();task.wait(0.3)
 check(w.CurrentTab==2 and w.Size.X.Offset==640 and selection.CanvasPosition.Y==300,'Existing profile load restores window state')
 local pos=w.UIElements.Main.AbsolutePosition;local size=w.UIElements.Main.AbsoluteSize;local view=e.UI.ScreenGui.AbsoluteSize
 check(pos.X>=-1 and pos.Y>=-1 and pos.X+size.X<=view.X+1 and pos.Y+size.Y<=view.Y+1,'Restored geometry clamped into viewport')
 check(not w:RestoreWindowState({Version=99}),'Stale schema safely ignored')
 check(w:RestoreWindowState({Version=1,Position={X=0/0,Y=math.huge},Size={X=-999,Y=0/0},ActiveTab={Index=999,Title='Removed'},Tabs={bad=true}}),'Malformed fields use safe defaults')
 values.__winduiWindowState={Version=99,Unknown='retain'};profile:Save()
 check(values.__winduiWindowState.Unknown=='retain','Incompatible existing state never overwritten')
 values.__winduiWindowState=nil
 w:SetReducedMotion(true);check(e.UI.Creator.MotionDuration(0.8)==0,'Reduced motion skips decorative duration')
 w:Close();task.wait(0.08);check(not w.UIElements.Main.Visible,'Reduced close has no decorative delay')
 w:Open();task.wait(0.08);check(w.UIElements.Main.Main.Visible,'Reduced reopen interactive')
 w:SetReducedMotion(false);check(e.UI.Creator.MotionDuration(0.8)==0.8,'Default motion restored')
 local started=os.clock();w:SetBanner({ResolveImage=function()task.wait(2);return 'rbxasset://textures/sky/sky512_ft.tex' end,Image='slow'})
 check(os.clock()-started<0.05 and w.UIElements.Banner.Size.Y.Offset==80,'Slow banner resolver does not block or change reserved height')
 runner.Click(virtual,w.UIElements.Search);task.wait(0.2);check(w.CurrentSearch.Container.Visible,'Search interactive while banner is pending')
 w.CurrentSearch:Close(true);task.wait(0.2)
 w:SetBanner({Image='bad',ResolveImage=function()error('expected unavailable image')end});task.wait()
 check(w.BannerLoadStatus=='Failed' and w.UIElements.Banner.Size.Y.Offset==80,'Missing art retains layout without blocking')
 w:SetBanner({Image='rbxasset://textures/sky/sky512_ft.tex',ResolveImage=false})
 a:Destroy();b:Destroy();w:SelectTab(1);controls.CanvasPosition=Vector2.zero
 w:SetSize(UDim2.fromOffset(560,350));w:ClampWindowGeometry();task.wait(0.25)
 local right=w.UIElements.Main.Main.Topbar.Right;local s=w.UIElements.Search
 check(s.AbsolutePosition.X+s.AbsoluteSize.X<right.AbsolutePosition.X,'Minimum-width search and window buttons do not overlap')
 runner.Click(virtual,s);task.wait(0.2);check(w.CurrentSearch.Container.Visible,'Minimum-width search hitbox works')
 w.CurrentSearch:Close(true);task.wait(0.2)
 local minimize
 for _,button in pairs(w.TopBarButtons) do if button.Name=='Minimize' then minimize=button.Object end end
 runner.Click(virtual,minimize);task.wait(0.1);check(w.Closed,'Minimum-width minimize hitbox works')
 w:Open();task.wait(1);w:SetSize(UDim2.fromOffset(720,520));w.Position=UDim2.fromScale(0.5,0.5);w.UIElements.Main.Position=w.Position
 print('[REVIEW_CHECK] COMPLETE '..count)
 return e,count
end
function Checks.RunIconPacks()
 local root=script.Parent.Candidate.WindUI:Clone();root.Parent=script.Parent
 local provider=require(root.src.modules.IconProvider)
 local count=0
 for _,name in ipairs({'lucide','solar','craft','geist','sfsymbols','gravity'}) do
  local pack=provider.Icons[name]
  assert(rawget(pack,'Icons')==nil and rawget(pack,'Spritesheets')==nil,'Pack allocated eagerly: '..name)
  local fields=0;for _ in pack do fields+=1 end
  assert(fields>0,'Generalized iteration failed: '..name)
  local original=require(root.src.Icons[name].dist.Icons)
  for field,value in pairs(original) do assert(pack[field]==value,'Pinned data identity changed: '..name..'.'..field) end
  if original.Icons then
   local icon,data=next(original.Icons)
   local actual=provider.Icon(name..':'..icon)
   assert(actual and actual[1]==original.Spritesheets[tostring(data.Image)] and actual[2]==data,'Resolver mismatch: '..name)
  else
   local icon,image=next(original)
   assert(provider.GetIcon(name..':'..icon)==image,'String resolver mismatch: '..name)
  end
  count+=1;print('[REVIEW_ICON] PASS '..name)
 end
 provider.AddIcons('review',{sample=123})
 assert(provider.GetIcon('review:sample')[1]=='rbxassetid://123','Custom pack compatibility')
 root:Destroy();print('[REVIEW_ICON] COMPLETE '..count)
 return count
end
return Checks
