local v = 0
local v1 = false
local v2 = ""
local url = "https://raw.githubusercontent.com/fang-zun/new-titan/refs/heads/main/script.lua"

game:GetService("GuiService").ErrorMessageChanged:Connect(function()
    pcall(function()
        game:GetService("TeleportService"):Teleport(14641667067, game:GetService("Players").LocalPlayer)
    end)
end)

for i=1, 10 do
    local scc, err = pcall(function()
        loadstring(game:HttpGet(url, true))()
    end)
    if not scc then
        v2 = (v2 ~= "" and (v2 .. "\n") or "") .. "[" .. i .. "] " .. tostring(err)
    else
        v1 = true
        break
    end
end
if not v1 then
    writefile("TitanTDError/".. tick() .. ".txt", v2)
    game.Players.LocalPlayer:Kick("脚本加载失败")
end
