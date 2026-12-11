-- Additional components share Creator, tokens and cleanup with the maintained fork.
local Extras={}
function Extras.Card(ui,tab,title,body,status)
 local card=tab:Paragraph({Title=title,Desc=body})
 if status then
  local C=ui.Creator
  local badge=C.New('TextLabel',{Name='Status',Parent=card.ParagraphFrame.UIElements.Title,Text=status,
   FontFace=Font.new(C.Font,Enum.FontWeight.Medium),TextSize=9,
   ThemeTag={TextColor3='StatusText',BackgroundColor3='StatusBackground'},
   Size=UDim2.fromOffset(76,20),Position=UDim2.new(1,8,0,0)},
   {C.New('UICorner',{CornerRadius=UDim.new(0,5)})})
  card.ParagraphFrame.UIElements.Title.Size=UDim2.new(1,-90,0,0)
  badge:SetAttribute('HussStatus',true)
 end
 return card
end
function Extras.Tooltip(ui,target,text)
 local C=ui.Creator;local label=C.New('TextLabel',{Parent=ui.TooltipGui,Text=text,Visible=false,TextSize=12,
  FontFace=Font.new(C.Font),TextColor3=Color3.fromRGB(235,238,244),BackgroundColor3=Color3.fromRGB(38,42,50),
  Size=UDim2.fromOffset(250,34),ZIndex=100}, {C.New('UICorner',{CornerRadius=UDim.new(0,7)})})
 local generation=0
 C.AddSignal(target.MouseEnter,function()
  generation+=1;local token=generation
  C.Delay(0.4,function()
   if token~=generation or not target.Parent then return end
   label.Position=UDim2.fromOffset(target.AbsolutePosition.X, target.AbsolutePosition.Y+target.AbsoluteSize.Y+5)
   label.Visible=true;label.TextTransparency=1;C.Tween(label,0.12,{TextTransparency=0}):Play()
  end)
 end)
 C.AddSignal(target.MouseLeave,function() generation+=1;label.Visible=false end)
 return label
end
function Extras.Search(ui,tab)
 local input=tab:Input({Title='Search components',Placeholder='Type a component name',Callback=function(query)
  for _,element in ipairs(tab.Elements) do
   if element.ElementFrame and element.Title~='Search components' then
    element.ElementFrame.Visible=query=='' or string.find(string.lower(element.Title or ''),string.lower(query),1,true)~=nil
   end
  end
 end})
 return input
end
return Extras
