--!strict
--[=[
	@controller DebugController
	Controller for the debug overlay.
]=]

local Framework = require("@game/ReplicatedStorage/Framework")
local DataController = require("./DataController")
local RunService = game:GetService("RunService")

local DebugController = {
    Name = "DebugController",
    Dependencies = { "DataController" },
}

function DebugController:Init()
    if not RunService:IsStudio() then -- only run in studio
        return
    end

    DataController:WaitForData() -- yield until data is ready

    local logger = Framework.Log.new("Debug")
    logger:info("Debug controller initialized")

    local input = Framework.Input.new()
    input:bind("ToggleDebugOverlay", { Enum.KeyCode.P })

    local debugOverlay = Framework.DebugOverlay.new()
    debugOverlay:show()

    debugOverlay:attachData(function()
        return DataController:Get()
    end)

    input:onBegan("ToggleDebugOverlay", function()
        debugOverlay:toggle()
    end)
end

return DebugController
