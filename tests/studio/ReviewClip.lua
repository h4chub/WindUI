-- Real experience UI input sequence for a short native Studio capture.
local Clip={}
function Clip.Run()
 assert(game:GetService('RunService'):IsStudio(),'Owned Studio fixture only')
 local r=require(script.Parent.ReviewRunner)
 local e=r.Load('Candidate',true,{SearchShortcut=true,RememberWindow=true,ReducedMotion=false})
 local w=e.Window;Clip.Entry=e;local v=r.Virtual()
 local function phase(name)script:SetAttribute('Phase',name);print('[REVIEW_CLIP] '..name)end
 phase('Original motion / approved appearance');task.wait(2.5)
 r.Click(v,e.Handles.Toggle.ToggleFrame.UIElements.Main:FindFirstChild('Hitbox',true));task.wait(1)
 phase('Keyboard search')
 v:SendKey(true,Enum.KeyCode.LeftControl,false);r.Key(v,Enum.KeyCode.F);v:SendKey(false,Enum.KeyCode.LeftControl,false)
 task.wait(0.5);v:SendTextInput('Color picker');task.wait(1);r.Key(v,Enum.KeyCode.Return);task.wait(1)
 phase('Cancellation handler (physical Escape is not synthesized)');w.CurrentSearch:CancelKeyboard();task.wait(1)
 phase('Original close/reopen');w:Close();task.wait(0.65);w:Open();task.wait(1.2)
 phase('Reduced motion');w:SetReducedMotion(true);w:Close();task.wait(0.4);w:Open();task.wait(0.8)
 phase('Original motion restored');w:SetReducedMotion(false)
 local p=w.UIElements.Main.Main.Topbar.AbsolutePosition+Vector2.new(100,26)+game:GetService('GuiService'):GetGuiInset()
 v:SendMousePosition(p);game:GetService('RunService').RenderStepped:Wait()
 v:SendMouseButton(p,Enum.UserInputType.MouseButton1,true)
 v:SendMousePosition(p+Vector2.new(40,0));game:GetService('RunService').RenderStepped:Wait()
 v:SendMouseButton(p+Vector2.new(40,0),Enum.UserInputType.MouseButton1,false)
 task.wait(2);phase('Complete')
 return e
end
return Clip
