--!strict
--[=[
	@service DebugTrafficService
	Server handlers for the debug networking bank.
]=]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Atlas = require(ReplicatedStorage:WaitForChild("Atlas"))
local DebugNet = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Networks"):WaitForChild("DebugNet"))

local DebugTrafficService = {
	Name = "DebugTrafficService",
}

function DebugTrafficService:Init()
	local logger = Atlas.Log.new("DebugTraffic")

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
