--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Atlas = require(ReplicatedStorage:WaitForChild("Atlas"))
local DataController = require(script.Parent.DataController)
local InputController = require(script.Parent.InputController)

local DebugController = {
	Name = "DebugController",
	Dependencies = { "DataController", "InputController" },
}

function DebugController:Init()
	if not RunService:IsStudio() then
		return
	end
	InputController:bind("ToggleDebugOverlay", { Enum.KeyCode.P })
end

function DebugController:Start()
	if not RunService:IsStudio() then
		return
	end

	DataController:WaitForData()

	local logger = Atlas.Log.new("Debug")
	logger:info("Debug controller initialized")

	local debugOverlay = Atlas.DebugOverlay.new()
	debugOverlay:show()

	debugOverlay:attachData(function()
		return DataController:Get()
	end)

	InputController:onBegan("ToggleDebugOverlay", function()
		debugOverlay:toggle()
	end)
end

return DebugController
