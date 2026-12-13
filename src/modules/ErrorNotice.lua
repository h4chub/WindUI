local Creator=require('./Creator')
local Gui=require('./OwnedGui')
local Scope=require('./CleanupScope')
local Notice={}
function Notice.new(ui,options)
 local self={Closed=false,Count=0};local scope=Scope.new();local root,title,body,copyButton
 local seen={};local order={};local lastKey;local dismissed
 local function ensure()
  if root then return end
  root=Creator.NewRoundFrame(18,'Squircle',{Name='WindUIErrorNotice',Parent=ui.NotificationGui,
   AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-12,1,-12),Size=UDim2.fromOffset(440,290),
   ThemeTag={ImageColor3='NotificationBackground'},ImageTransparency=0,Visible=false})
  title=Creator.New('TextLabel',{Parent=root,Position=UDim2.fromOffset(14,12),Size=UDim2.new(1,-68,0,42),
   Text='',TextSize=18,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,
   FontFace=Font.new(Creator.Font,Enum.FontWeight.SemiBold),ThemeTag={TextColor3='NotificationTitle'}})
  local close=Creator.New('TextButton',{Parent=root,Text='×',TextSize=22,BackgroundTransparency=1,
   Size=UDim2.fromOffset(44,44),Position=UDim2.new(1,-44,0,0),ThemeTag={TextColor3='Text'}})
  local scroll=Creator.New('ScrollingFrame',{Parent=root,Position=UDim2.fromOffset(14,58),Size=UDim2.new(1,-28,1,-112),
   BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y})
  body=Creator.New('TextBox',{Parent=scroll,Text='',TextEditable=false,ClearTextOnFocus=false,MultiLine=true,
   TextWrapped=true,RichText=false,TextSize=14,Size=UDim2.new(1,-8,0,0),AutomaticSize=Enum.AutomaticSize.Y,
   BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
   FontFace=Font.new(Creator.Font),ThemeTag={TextColor3='NotificationContent'}})
  copyButton=Creator.New('TextButton',{Parent=root,Text='Copy error',TextSize=15,BackgroundTransparency=1,
   Size=UDim2.new(1,-28,0,44),Position=UDim2.new(0,14,1,-48),ThemeTag={TextColor3='Text'},FontFace=Font.new(Creator.Font)})
  scope:Add(close.Activated:Connect(function()dismissed=lastKey;root.Visible=false;body:ReleaseFocus()end))
  scope:Add(copyButton.Activated:Connect(function()
   local ok,result=false,false
   if type(options.CopyError)=='function'then ok,result=pcall(options.CopyError,self.Text)end
   if ok and result==true then copyButton.Text='Copied'else
    body:CaptureFocus();body.SelectionStart=1;body.CursorPosition=#body.Text+1
    copyButton.Text='Selected · use your device’s Copy command'
   end
  end))
  local function resize()
   local size=ui.NotificationGui.AbsoluteSize
   root.Size=UDim2.fromOffset(math.max(1,math.min(440,size.X-24)),math.max(1,math.min(290,size.Y-24)))
  end
  scope:Add(ui.NotificationGui:GetPropertyChangedSignal('AbsoluteSize'):Connect(resize));resize()
 end
 function self:Report(source,detail)
  if self.Closed then return end
  self.Count=self.Count+1;source=tostring(source);detail=tostring(detail)
  local text='[WindUI] '..source..'\n'..detail
  local key=string.sub(text,1,8192)
  if not seen[key]then
   seen[key]=true;table.insert(order,key)
   if #order>16 then seen[table.remove(order,1)]=nil end
   -- An actual console error, in a separate thread, without crashing UI input.
   task.defer(function()error(text,0)end)
  end
  ensure();self.Text=string.sub(text,1,32768)
  title.Text=source..' · callback error ('..self.Count..')'
  body.Text=self.Text;copyButton.Text='Copy error';lastKey=key
  if dismissed~=key then root.Visible=true end
 end
 function self:Destroy()
  if self.Closed then return end;self.Closed=true;scope:Clean()
  if root then Gui.Destroy(Creator,root)end
  seen={};order={};self.Text=nil
 end
 return self
end
return Notice
