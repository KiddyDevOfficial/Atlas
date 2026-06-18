local Framework = require("@game/ReplicatedStorage/Framework")
local DataService = require("./DataService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local USE_DEBUG = false and RunService:IsStudio()

local DebugService = {
    Name = "DebugService",
    Dependencies = { "DataService" },
}

function DebugService:Init()
    if not USE_DEBUG then
        return
    end

    local logger = Framework.Log.new("DebugService")
    Players.PlayerAdded:Connect(function(player)
        DataService:WaitForData(player) -- yield until data is ready
        logger:info(`Player {player.Name} joined`)
        
        while player and player:IsDescendantOf(Players) do
            local data = DataService:Get(player)
            if not data then
                break
            end
            DataService:Update(player, "level", function(level)
                return level + 1
            end)
            task.wait(1)
        end
        logger:info(`Player {player.Name} left`)
    end)
end

return DebugService