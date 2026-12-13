-- Remove only the new opt-in GUI's theme/font references before destroying it.
local Gui={}
function Gui.Destroy(Creator,root)
 local owned={[root]=true}
 for _,object in ipairs(root:GetDescendants())do owned[object]=true end
 for i=#Creator.FontObjects,1,-1 do if owned[Creator.FontObjects[i]]then table.remove(Creator.FontObjects,i)end end
 for object in pairs(owned)do Creator.Objects[object]=nil end
 root:Destroy()
end
return Gui
