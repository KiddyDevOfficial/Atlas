--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Framework = require(ReplicatedStorage:WaitForChild("Framework"))
local Networking = Framework.Networking

local Bank = Networking.Bank("Debug")

export type EchoResponse = {
	Message: string,
	ServerTime: number,
}

return {
	Ping = Bank:Event("Ping") :: Framework.NetworkEvent<string>,
	Echo = Bank:Request("Echo") :: Framework.NetworkRequest<string, EchoResponse>,
}
