-- Optional banner destinations from trusted project configuration only.
-- No browser, HTTP, purchase, clipboard or executor action is implemented here.
local Creator=require('../modules/Creator')
local Input=game:GetService('UserInputService')
local Gui=game:GetService('GuiService')
local Actions=game:GetService('ContextActionService')
local Links={}

local function escape(value)
 return (value:gsub('&','&amp;'):gsub('<','&lt;'):gsub('>','&gt;'):gsub('"','&quot;'):gsub("'",'&apos;'))
end
function Links.Validate(values)
 if type(values)~='table' then return nil,'Banner.Links must be an array' end
 local count=0
 for key in pairs(values) do
  if type(key)~='number' or key%1~=0 or key<1 or key>#values then return nil,'Banner.Links must be a dense array' end
  count+=1
 end
 if count~=#values or count>8 then return nil,'Banner.Links supports up to eight destinations' end
 local result={}
 for _,value in ipairs(values) do
  if type(value)~='table' or type(value.Label)~='string' or not value.Label:match('%S') or #value.Label>48
   or value.Label:find('[%c]') then return nil,'Each banner link needs a plain label of 1 to 48 characters' end
  local url=value.Url
  if type(url)~='string' or #url>2048 or url:find('[%c%s\\]') then return nil,'Invalid HTTPS destination' end
  local authority,tail=url:match('^[Hh][Tt][Tt][Pp][Ss]://([^/?#]+)(.*)$')
  if not authority or authority:find('[@%%]') then return nil,'Only HTTPS destinations without credentials are supported' end
  local host,port=authority:match('^([^:]+):(%d+)$')
  host=host or authority
  if host:find(':') or #host>253 or not host:find('%.') or host:find('%.%.')
   or host:find('[^%w%.%-]') or host:sub(1,1)=='.' or host:sub(-1)=='.' then return nil,'Invalid HTTPS host' end
  for label in host:gmatch('[^.]+') do
   if #label>63 or label:sub(1,1)=='-' or label:sub(-1)=='-' then return nil,'Invalid HTTPS host label' end
  end
  if host:match('^[%d%.]+$') then
   local octets=0
   for part in host:gmatch('[^.]+') do
    octets+=1
    if tonumber(part)>255 or (#part>1 and part:sub(1,1)=='0') then return nil,'Invalid canonical IPv4 host' end
   end
   if octets~=4 then return nil,'Invalid canonical IPv4 host' end
  elseif host:match('%.(%d+)$') then return nil,'Invalid numeric top-level host' end
  if port and (tonumber(port)<1 or tonumber(port)>65535) then return nil,'Invalid HTTPS port' end
  local cursor=1
  while true do
   local at=tail:find('%',cursor,true)
   if not at then break end
   if not tail:sub(at+1,at+2):match('^%x%x$') then return nil,'Invalid URL escape' end
   cursor=at+3
  end
  table.insert(result,table.freeze({Label=value.Label,Url=url,Host=host:lower()..(port and ':'..port or '')}))
 end
 return table.freeze(result)
end

function Links.Mount(window,frame)
 local controller={Items={},Disposed=false}
 local button,activation,keyConnection,textConnection,modal,menuConnection,restoreConnection
 local actionName='WindUIBannerLinks:'..game:GetService('HttpService'):GenerateGUID(false)
 local function focusBanner()
  if not controller.Disposed and button and button.Parent and button.Visible and not window.Closed and not window.Destroyed then
   Gui.SelectedObject=button
  end
 end
 local function closeModal(cancelled,restore)
  local current=modal
  if not current then return end
  current.Cancelled=cancelled==true
  current.Restore=restore~=false
  current.Dialog:Close()
 end
 local function installModal(dialog,kind)
  local session={Dialog=dialog,Kind=kind,Buttons={},Actions={},Restore=true,Cancelled=false}
  modal=session;window.BannerLinkModal=session
  local original=dialog.Close
  function dialog:Close()
   if session.Closed then return function()end end
   session.Closed=true
   if modal==session then
    modal=nil;window.BannerLinkModal=nil
    Actions:UnbindAction(actionName)
    if menuConnection then menuConnection:Disconnect();menuConnection=nil end
   end
   original(self)
   if session.AwaitCoreMenu or Gui.MenuIsOpen then
    if restoreConnection then restoreConnection:Disconnect() end
    local pendingFocus
    pendingFocus=Gui.MenuClosed:Connect(function()
     pendingFocus:Disconnect()
     if restoreConnection==pendingFocus then restoreConnection=nil;focusBanner() end
    end)
    restoreConnection=pendingFocus
   end
   if session.Restore then focusBanner() end
   return function()end
  end
  local wanted
  local function select(index)
   local target=session.Buttons[index]
   if not target then return end
   if not dialog.UIElements.Main.Visible then wanted=index;return end
   wanted=nil
   Gui.SelectedObject=target
   if session.List and target:IsDescendantOf(session.List) then
    local list=session.List
    local scale=window:GetUIScale()
    local y=target.AbsolutePosition.Y-list.AbsolutePosition.Y
    if y<0 then list.CanvasPosition+=Vector2.new(0,y/scale)
    elseif y+target.AbsoluteSize.Y>list.AbsoluteSize.Y then
     list.CanvasPosition+=Vector2.new(0,(y+target.AbsoluteSize.Y-list.AbsoluteSize.Y)/scale)
    end
   end
  end
  Actions:BindActionAtPriority(actionName,function(_,state,input)
   if modal~=session then return Enum.ContextActionResult.Pass end
   if state~=Enum.UserInputState.Begin then return Enum.ContextActionResult.Sink end
   local key=input.KeyCode
   if key==Enum.KeyCode.Escape or key==Enum.KeyCode.ButtonB then
    session.AwaitCoreMenu=key==Enum.KeyCode.Escape;closeModal(true)
   elseif key==Enum.KeyCode.Return or key==Enum.KeyCode.Space or key==Enum.KeyCode.ButtonA then
    local action=session.Actions[Gui.SelectedObject]
    if action then action() end
   else
    local index=table.find(session.Buttons,Gui.SelectedObject) or 1
    local reverse=key==Enum.KeyCode.Up or key==Enum.KeyCode.Left
     or (key==Enum.KeyCode.Tab and (Input:IsKeyDown(Enum.KeyCode.LeftShift) or Input:IsKeyDown(Enum.KeyCode.RightShift)))
    select((index-1+(reverse and -1 or 1))%#session.Buttons+1)
   end
   return Enum.ContextActionResult.Sink
  end,false,Enum.ContextActionPriority.High.Value+100,Enum.KeyCode.Escape,Enum.KeyCode.Tab,
   Enum.KeyCode.Up,Enum.KeyCode.Down,Enum.KeyCode.Left,Enum.KeyCode.Right,
   Enum.KeyCode.Return,Enum.KeyCode.Space,Enum.KeyCode.ButtonA,Enum.KeyCode.ButtonB)
  -- Escape can be owned by Roblox CoreGui. Opening that menu also cancels safely.
  menuConnection=Gui.MenuOpened:Connect(function() session.AwaitCoreMenu=true;closeModal(true,false) end)
  local scale=Creator.New('UIScale',{Scale=1,Parent=dialog.UIElements.MainContainer})
  local fitting=false
  local function fit()
   if fitting or session.Closed then return end
   local size=dialog.UIElements.MainContainer.AbsoluteSize
   if size.X<=0 or size.Y<=0 then return end
   local available=window.UIElements.Main.AbsoluteSize-Vector2.new(24,24)
   local factor=math.min(1,available.X/(size.X/scale.Scale),available.Y/(size.Y/scale.Scale))
   fitting=true;scale.Scale=math.max(0.1,factor);fitting=false
  end
  local resizing=window.UIElements.Main:GetPropertyChangedSignal('AbsoluteSize'):Connect(fit)
  local sizing=dialog.UIElements.MainContainer:GetPropertyChangedSignal('AbsoluteSize'):Connect(fit)
  local visible=dialog.UIElements.Main:GetPropertyChangedSignal('Visible'):Connect(function()
   if dialog.UIElements.Main.Visible and wanted then select(wanted) end
  end)
  dialog.UIElements.FullScreen.Destroying:Connect(function() resizing:Disconnect();sizing:Disconnect();visible:Disconnect() end)
  return session,select
 end
 local function footer(dialog)
  local holder=dialog.UIElements.Main:FindFirstChildWhichIsA('Frame')
  for _,child in ipairs(dialog.UIElements.Main:GetChildren()) do
   if child:IsA('Frame') and child.LayoutOrder==4 then holder=child;break end
  end
  local buttons={}
  for _,child in ipairs(holder:GetChildren()) do if child:IsA('GuiButton') then table.insert(buttons,child) end end
  return buttons
 end
 local function confirm(destination)
  local session
  local function cancel() if session then session.Cancelled=true;session.Dialog:Close() end end
  local function proceed()
   if not session or session.Cancelled or session.Confirmed or controller.Disposed or window.Destroyed or window.Closed or not frame.Visible then return end
   session.Confirmed=true;session.Dialog:Close()
   window.BannerLinkStatus='ConfirmedInert'
   -- The trusted host may observe confirmation. There is deliberately no built-in URL opener.
   if controller.OnConfirmed then
    local ok,message=pcall(controller.OnConfirmed,destination)
    if not ok then window.BannerLinkStatus='CallbackFailed';window.BannerLinkError=tostring(message) end
   end
  end
  local dialog=window:Dialog({Title='Open link?',Width=320,
   Content='Destination: <b>'..escape(destination.Host)..'</b>\nExternal opening is unavailable here.',
   Buttons={{Title='Cancel',Variant='Secondary',Callback=cancel},{Title='Continue',Variant='Primary',Callback=proceed}}})
  local select
  session,select=installModal(dialog,'Confirm');session.Destination=destination
  local buttons=footer(dialog)
  session.Buttons=buttons;session.Actions[buttons[1]]=cancel;session.Actions[buttons[2]]=proceed
  select(1) -- Explicit safe default.
 end
 local function open()
  if controller.Disposed or modal or not frame.Visible or window.Closed or window.Destroyed or Input:GetFocusedTextBox() or Gui.MenuIsOpen then return end
  if #controller.Items==1 then confirm(controller.Items[1]);return end
  if #controller.Items==0 then return end
  local session
  local function cancel() if session then session.Cancelled=true;session.Dialog:Close() end end
  local dialog=window:Dialog({Title='Banner links',Width=320,Buttons={{Title='Cancel',Variant='Secondary',Callback=cancel}}})
  local select
  session,select=installModal(dialog,'Choose')
  local list=Creator.New('ScrollingFrame',{Name='Destinations',Parent=dialog.UIElements.Main,LayoutOrder=3,
   Size=UDim2.new(1,0,0,math.min(#controller.Items*46,138)),BackgroundTransparency=1,
   AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ScrollBarThickness=3,
   ScrollingDirection=Enum.ScrollingDirection.Y},
   {Creator.New('UIListLayout',{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder})})
  session.List=list
  for index,destination in ipairs(controller.Items) do
   local function choose()
    if modal~=session then return end
    session.Restore=false;session.Dialog:Close();confirm(destination)
   end
   local row=require('./ui/Button').New(destination.Label,nil,choose,'Secondary',list,nil,false,10)
   row.Name='Destination'..index;row.LayoutOrder=index
   row.AutomaticSize=Enum.AutomaticSize.None;row.Size=UDim2.new(1,-4,0,40)
   row.Selectable=true;row.SelectionOrder=index
   local label=row.Frame:FindFirstChildWhichIsA('TextLabel')
   if label then label.RichText=false;label.TextTruncate=Enum.TextTruncate.AtEnd;label.AutomaticSize=Enum.AutomaticSize.None;label.Size=UDim2.new(1,0,1,0) end
   table.insert(session.Buttons,row);session.Actions[row]=choose
  end
  local cancelButton=footer(dialog)[1]
  table.insert(session.Buttons,cancelButton);session.Actions[cancelButton]=cancel
  select(1)
 end
 function controller:Set(items,callback)
  closeModal(true,false)
  if restoreConnection then restoreConnection:Disconnect();restoreConnection=nil end
  self.Items=items;self.OnConfirmed=callback
  if #items==0 then
   if keyConnection then keyConnection:Disconnect();keyConnection=nil end
   if textConnection then textConnection:Disconnect();textConnection=nil end
   if activation then activation:Disconnect();activation=nil end
   if button then
    if Gui.SelectedObject==button then Gui.SelectedObject=nil end
    button:Destroy();button=nil;window.UIElements.BannerHitbox=nil
   end
   return
  end
  if button then return end
  button=Creator.New('TextButton',{Name='BannerHitbox',Text='',BackgroundTransparency=1,
   Size=UDim2.fromScale(1,1),Parent=frame,Selectable=true,Active=true,AutoButtonColor=false,ZIndex=3},
   {Creator.New('UICorner',{CornerRadius=UDim.new(0,window.UICorner-window.UIPadding/2)})})
  window.UIElements.BannerHitbox=button
  activation=button.Activated:Connect(open)
  textConnection=Input.TextBoxFocused:Connect(function()
   if Gui.SelectedObject==button then Gui.SelectedObject=nil end
  end)
  keyConnection=Input.InputBegan:Connect(function(input)
   if not modal and Gui.SelectedObject==button and not Input:GetFocusedTextBox()
    and (input.KeyCode==Enum.KeyCode.Return or input.KeyCode==Enum.KeyCode.Space) then open() end
  end)
 end
 function controller:Dispose()
  if self.Disposed then return end
  self.Disposed=true;self:Set({},nil);Actions:UnbindAction(actionName)
 end
 frame.Destroying:Connect(function() controller:Dispose() end)
 frame:GetPropertyChangedSignal('Visible'):Connect(function() if not frame.Visible then closeModal(true,false) end end)
 window.UIElements.Main.Main:GetPropertyChangedSignal('Visible'):Connect(function()
  if not window.UIElements.Main.Main.Visible then closeModal(true,false) end
 end)
 return controller
end
return Links
