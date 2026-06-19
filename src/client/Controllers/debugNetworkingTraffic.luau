--!strict
--[=[
	@controller DebugNetworkingTrafficController
	Studio helper for manually exercising the debug networking bank.
]=]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Atlas = require(ReplicatedStorage:WaitForChild("Atlas"))
local DebugNet = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Networks"):WaitForChild("DebugNet"))
local InputController = require(script.Parent.InputController)

local DebugNetworkingTrafficController = {
	Name = "DebugNetworkingTrafficController",
	Dependencies = { "InputController" },
}

function DebugNetworkingTrafficController:Init()
	InputController:bind("ToggleNetworkingTraffic", { Enum.KeyCode.X })
end

function DebugNetworkingTrafficController:Start()
	local logger = Atlas.Log.new("NetworkingTraffic")

	InputController:onBegan("ToggleNetworkingTraffic", function()
		logger:info("Fire event")
		DebugNet.Ping:FireServer("packet")

		task.wait(1)

		local response = DebugNet.Echo:InvokeServer("packet")
		logger:info(`Response: {response.Message}`)
		logger:info(`Server time: {response.ServerTime}`)
	end)
end

return DebugNetworkingTrafficController
