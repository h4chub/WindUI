local root=script.Parent:WaitForChild('HussHub')
local app=require(root.src.init).Start({Library=require(game.ReplicatedStorage:WaitForChild("WindUI"))})
print('[Huss Hub] initialized',app.Version.version)
