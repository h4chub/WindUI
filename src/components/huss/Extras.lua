-- Additional components share Creator, tokens and cleanup with the maintained fork.
local Extras={}
function Extras.Card(ui,tab,title,body,status)
 local card=tab:Paragraph({Title=title,Desc=body})
 if status then
  local label=ui.Creator.New('TextLabel',{Name='Status',Parent=card.ElementFrame,Text=status,
   FontFace=Font.new(ui.Creator.Font,Enum.FontWeight.Medium),TextSize=11,TextColor3=Color3.fromRGB(178,190,204),
   BackgroundTransparency=1,Size=UDim2.fromOffset(100,16),Position=UDim2.new(1,-112,0,10),TextXAlignment=Enum.TextXAlignment.Right})
  label:SetAttribute('HussStatus',true)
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
