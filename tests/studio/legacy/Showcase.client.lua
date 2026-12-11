local root=script.Parent:WaitForChild('HussHub')
local app=require(root.src.init).Start({Library=require(game.ReplicatedStorage:WaitForChild("WindUI")),Showcase=true})
print('[Huss Hub] standalone showcase initialized')
