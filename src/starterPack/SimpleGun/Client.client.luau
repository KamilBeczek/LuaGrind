local Tool = script.Parent
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()

local FireEvent = Tool:WaitForChild("Fire")

Tool.Activated:Connect(function()
	FireEvent:FireServer(Mouse.Hit.Position)
end)
