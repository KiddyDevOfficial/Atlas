--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Atlas = require(ReplicatedStorage:WaitForChild("Atlas"))
local DataService = require(script.Parent.DataService)

local USE_DEBUG = false and RunService:IsStudio()

local DebugService = {
	Name = "DebugService",
	Dependencies = { "DataService" },
}

function DebugService:Init()
	if not USE_DEBUG then
		return
	end

	local logger = Atlas.Log.new("DebugService")

	Players.PlayerAdded:Connect(function(player)
		DataService:WaitForData(player)
		logger:info(`Player {player.Name} joined`)

		while player:IsDescendantOf(Players) do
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
