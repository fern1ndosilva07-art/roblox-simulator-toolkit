--!strict
-- Example only: replace these keybinds with buttons in your own interface.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local remotes = ReplicatedStorage:WaitForChild("SimulatorToolkit"):WaitForChild("Remotes")
local clickRequest = remotes:WaitForChild("ClickRequest") :: RemoteEvent
local upgradeRequest = remotes:WaitForChild("UpgradeRequest") :: RemoteEvent
local rebirthRequest = remotes:WaitForChild("RebirthRequest") :: RemoteEvent

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        clickRequest:FireServer()
    elseif input.KeyCode == Enum.KeyCode.U then
        upgradeRequest:FireServer()
    elseif input.KeyCode == Enum.KeyCode.R then
        rebirthRequest:FireServer()
    end
end)
