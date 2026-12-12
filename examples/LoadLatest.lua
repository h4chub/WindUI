-- Load on demand in a compatible Luau host. This file is not auto-executed.
-- Normal Roblox LocalScripts do not expose this remote-load pattern.
local VERSION = "review/huss-theme" -- Or a full 40-character commit SHA to pin it.
local URL = "https://raw.githubusercontent.com/h4chub/WindUI/" .. VERSION .. "/dist/main.lua"
local WindUI = assert(loadstring(game:HttpGet(URL), "@huss-windui/" .. VERSION))()
return WindUI
