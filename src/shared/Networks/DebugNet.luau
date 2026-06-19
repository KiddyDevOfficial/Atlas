--!strict
--[=[
	@module DebugNet
	Shared debug remotes for manually testing Atlas networking traffic.
]=]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Atlas = require(ReplicatedStorage:WaitForChild("Atlas"))
local Networking = Atlas.Networking

local Bank = Networking.Bank("Debug")

export type EchoResponse = {
	Message: string,
	ServerTime: number,
}

return {
	Ping = Bank:Event("Ping") :: Atlas.NetworkEvent<string>,
	Echo = Bank:Request("Echo") :: Atlas.NetworkRequest<string, EchoResponse>,
}
