-- Owned Studio only. Exercises the same WideReview.Show entry point as the owner.
-- Uses official experience VirtualInput; confirmations only append to a local table.
local Checks={Results={},Confirmed={}}
local Run=game:GetService('RunService')
local Gui=game:GetService('GuiService')
local Input=game:GetService('UserInputService')
Checks.Destinations={
 {Label='Discord community',Url='https://discord.gg/PROJECT_PLACEHOLDER'},
 {Label='Project documentation',Url='https://docs.example.com/huss'},
 {Label='Product storefront',Url='https://store.example.com/products/PROJECT_PLACEHOLDER'},
}
local function check(name,condition,detail)
 table.insert(Checks.Results,{Name=name,Passed=condition==true,Detail=detail})
 assert(condition,name..': '..tostring(detail))
end
function Checks.Run(art)
 assert(Run:IsStudio(),'Owned Studio only')
 local scripts=script.Parent
 local review=require(scripts.HussWideReview)
 local runner=require(scripts.ReviewRunner)
 local virtual=runner.Virtual()
 Checks.Results={};Checks.Confirmed={}
 local function observe(link)table.insert(Checks.Confirmed,{Host=link.Host,Url=link.Url,Label=link.Label})end
 local function show(items,width,height)
  return review.Show('After',true,width or 720,height or 520,false,art,{Links=items,OnLinkConfirmed=observe})
 end
 local function click(button)runner.Click(virtual,button);task.wait(.25)end
 local function key(code)runner.Key(virtual,code);task.wait(.15)end
 local e=show({});local w=e.Window
 check('no links is passive',not w.UIElements.BannerHitbox and not w.BannerLinkModal)
 click(w.UIElements.Banner)
 check('passive pointer does nothing',not w.BannerLinkModal and #Checks.Confirmed==0)
 local radius=w.UICorner-w.UIPadding/2
 check('native image corner uses panel radius',w.UIElements.Banner.BannerImage:FindFirstChildWhichIsA('UICorner').CornerRadius.Offset==radius)
 e=show({Checks.Destinations[2]});w=e.Window
 click(w.UIElements.BannerHitbox)
 check('one link skips chooser',w.BannerLinkModal and w.BannerLinkModal.Kind=='Confirm')
 check('actual host parsed',w.BannerLinkModal.Destination.Host=='docs.example.com')
 check('opening confirmation is inert',#Checks.Confirmed==0)
 click(w.BannerLinkModal.Buttons[1])
 check('pointer Cancel harmless and focus restored',not w.BannerLinkModal and Gui.SelectedObject==w.UIElements.BannerHitbox and #Checks.Confirmed==0)
 click(w.UIElements.BannerHitbox);click(w.BannerLinkModal.Buttons[2])
 check('pointer Continue emits once',#Checks.Confirmed==1 and Checks.Confirmed[1].Host=='docs.example.com')
 Gui.SelectedObject=w.UIElements.BannerHitbox;key(Enum.KeyCode.Return)
 check('keyboard opens existing confirmation',w.BannerLinkModal and w.BannerLinkModal.Kind=='Confirm')
 check('confirmation defaults to Cancel',Gui.SelectedObject==w.BannerLinkModal.Buttons[1])
 key(Enum.KeyCode.Return)
 check('keyboard Cancel harmless',not w.BannerLinkModal and #Checks.Confirmed==1 and Gui.SelectedObject==w.UIElements.BannerHitbox)
 e=show(Checks.Destinations);w=e.Window
 click(w.UIElements.BannerHitbox)
 check('multiple links show small chooser',w.BannerLinkModal and w.BannerLinkModal.Kind=='Choose' and #w.BannerLinkModal.Buttons==4)
 click(w.BannerLinkModal.Buttons[2])
 check('choice still requires confirmation',w.BannerLinkModal and w.BannerLinkModal.Kind=='Confirm' and #Checks.Confirmed==1)
 click(w.BannerLinkModal.Buttons[2])
 check('chosen destination emitted',#Checks.Confirmed==2 and Checks.Confirmed[2].Host=='docs.example.com')
 Gui.SelectedObject=w.UIElements.BannerHitbox;key(Enum.KeyCode.Return);key(Enum.KeyCode.Down);key(Enum.KeyCode.Return)
 check('keyboard navigates chooser to confirmation',w.BannerLinkModal and w.BannerLinkModal.Kind=='Confirm' and w.BannerLinkModal.Destination.Host=='docs.example.com')
 key(Enum.KeyCode.Right);key(Enum.KeyCode.Return)
 check('keyboard Continue emits once',#Checks.Confirmed==3)
 local input=e.TextBox;input:CaptureFocus();Run.RenderStepped:Wait();key(Enum.KeyCode.Return);input:ReleaseFocus()
 check('keyboard does not steal active textbox',not w.BannerLinkModal and #Checks.Confirmed==3)
 local prior=w.BannerConfig.Links
 for _,url in ipairs({'http://docs.example.com','javascript:alert(1)','https://user@evil.example','https://docs.example.com\\@evil.example','https://bad..example','https://docs.example.com:0','https://docs.example.com/%zz','https://docs.example.com/a b','https://999.1.1.1','https://docs.123'})do
  local ok,reason=w:SetBanner({Links={{Label='Invalid',Url=url}}})
  check('invalid URL rejected: '..url,ok==nil and type(reason)=='string' and w.BannerConfig.Links==prior and #Checks.Confirmed==3)
 end
 e=show(Checks.Destinations,560,350);w=e.Window
 click(w.UIElements.BannerHitbox)
 local box=w.BannerLinkModal.Dialog.UIElements.MainContainer
 local main=w.UIElements.Main
 check('tiny chooser stays in window',box.AbsolutePosition.X>=main.AbsolutePosition.X and box.AbsolutePosition.Y>=main.AbsolutePosition.Y
  and box.AbsolutePosition.X+box.AbsoluteSize.X<=main.AbsolutePosition.X+main.AbsoluteSize.X+1
  and box.AbsolutePosition.Y+box.AbsoluteSize.Y<=main.AbsolutePosition.Y+main.AbsoluteSize.Y+1)
 click(w.BannerLinkModal.Buttons[1])
 check('tiny confirmation host',w.BannerLinkModal and w.BannerLinkModal.Destination.Host=='discord.gg')
 click(w.BannerLinkModal.Buttons[1])
 check('tiny Cancel does not emit',#Checks.Confirmed==3)
 local tapped,why=pcall(function()
  local point=w.UIElements.BannerHitbox.AbsolutePosition+w.UIElements.BannerHitbox.AbsoluteSize/2+Gui:GetGuiInset()
  virtual:SendTouch(1,Enum.UserInputState.Begin,point);Run.RenderStepped:Wait()
  virtual:SendTouch(1,Enum.UserInputState.End,point);task.wait(.25)
 end)
 Checks.Touch={Supported=tapped,Detail=tapped and 'Official VirtualInput.SendTouch path' or tostring(why)}
 if tapped then
  check('tap opens chooser',w.BannerLinkModal and w.BannerLinkModal.Kind=='Choose')
  click(w.BannerLinkModal.Buttons[#w.BannerLinkModal.Buttons])
 end
 w:SetBanner({Links={}})
 check('clearing links restores passive banner',not w.UIElements.BannerHitbox and not w.BannerLinkModal and #Checks.Confirmed==3)
 local result={Assertions=Checks.Results,Confirmed=Checks.Confirmed,Touch=Checks.Touch,PhysicalEscape='Not yet verified; native delivery required',NoOutboundAction=true}
 print('[HUSS_BANNER_LINK_RESULTS]'..game:GetService('HttpService'):JSONEncode(result))
 return result
end
return Checks
