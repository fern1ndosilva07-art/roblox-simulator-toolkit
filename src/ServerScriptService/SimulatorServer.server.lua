--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Modules = script.Parent:WaitForChild("Modules")
local PlayerData = require(Modules:WaitForChild("PlayerData"))
local ClickService = require(Modules:WaitForChild("ClickService"))

local clickRequest = ReplicatedStorage:WaitForChild("ClickRequest") :: RemoteEvent

local function createLeaderstats(player: Player, data: {[string]: number})
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local coins = Instance.new("IntValue")
    coins.Name = "Coins"
    coins.Value = data.Coins
    coins.Parent = leaderstats

    local clicks = Instance.new("IntValue")
    clicks.Name = "Clicks"
    clicks.Value = data.Clicks
    clicks.Parent = leaderstats
end

local function syncStats(player: Player, data: {[string]: number})
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end

    local coins = leaderstats:FindFirstChild("Coins") :: IntValue?
    local clicks = leaderstats:FindFirstChild("Clicks") :: IntValue?
    if coins then coins.Value = data.Coins end
    if clicks then clicks.Value = data.Clicks end
end

Players.PlayerAdded:Connect(function(player)
    local data = PlayerData.Load(player)
    createLeaderstats(player, data)
end)

clickRequest.OnServerEvent:Connect(function(player)
    local data = PlayerData.Get(player)
    if not data then return end

    if ClickService.TryAward(player, data) then
        syncStats(player, data)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    ClickService.Forget(player)
end)
