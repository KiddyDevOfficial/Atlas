local Framework = require("@game/ReplicatedStorage/Framework")
local DebugNet = require("@game/ReplicatedStorage/Shared/Networks/DebugNet")

local DebugTrafficService = {
    Name = "DebugTrafficService",
}

function DebugTrafficService:Init()
    local logger = Framework.Log.new("DebugTraffic")
    DebugNet.Ping:OnServerEvent(function(player, message)
        logger:info(`Player {player.Name} fired event: {message}`)
    end)
    
    DebugNet.Echo:OnServerInvoke(function(player, message)
        logger:info(`Player {player.Name} invoked echo: {message}`)
        return {
            Message = message,
            ServerTime = os.time(),
        }
    end)
end

return DebugTrafficService