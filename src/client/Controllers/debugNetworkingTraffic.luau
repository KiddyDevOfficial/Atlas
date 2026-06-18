local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Framework = require("@game/ReplicatedStorage/Framework")
local DebugNet = require("@game/ReplicatedStorage/Shared/Networks/DebugNet")

local DebugNetworkingTrafficController = {
    Name = "DebugNetworkingTrafficController",
}

function DebugNetworkingTrafficController:Init()
    local Logger = Framework.Log.new("NetworkingTraffic")

    local input = Framework.Input.new()
    input:bind("ToggleNetworkingTraffic", { Enum.KeyCode.X })

    input:onBegan("ToggleNetworkingTraffic", function()
        Logger:info("Fire event")
        DebugNet.Ping:FireServer("packet")
        task.wait(1)
        local response = DebugNet.Echo:InvokeServer("packet") 
        Logger:info(`Response: {response.Message}`)
        Logger:info(`Server time: {response.ServerTime}`)
    end)
end

return DebugNetworkingTrafficController