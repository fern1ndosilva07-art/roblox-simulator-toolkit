--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local toolkit = ReplicatedStorage:WaitForChild("SimulatorToolkit")
local remotesFolder = toolkit:FindFirstChild("Remotes")
if not remotesFolder then
    remotesFolder = Instance.new("Folder")
    remotesFolder.Name = "Remotes"
    remotesFolder.Parent = toolkit
end

local function getRemote(name: string): RemoteEvent
    local existing = remotesFolder:FindFirstChild(name)
    if existing and existing:IsA("RemoteEvent") then
        return existing
    end
    local remote = Instance.new("RemoteEvent")
    remote.Name = name
    remote.Parent = remotesFolder
    return remote
end

local clickRequest = getRemote("ClickRequest")
local upgradeRequest = getRemote("UpgradeRequest")
local rebirthRequest = getRemote("RebirthRequest")

local services = script.Parent:WaitForChild("Services")
local DataService = require(services:WaitForChild("DataService"))
local SimulatorService = require(services:WaitForChild("SimulatorService"))

local loaded: {[number]: boolean} = {}

local function onPlayerAdded(player: Player)
    local data, success = DataService.Load(player.UserId)
    if not success then
        player:Kick("Your data could not be loaded safely. Please rejoin in a moment.")
        return
    end

    loaded[player.UserId] = true
    SimulatorService.CreateLeaderstats(player, data)
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(onPlayerAdded, player)
end

local function withData(player: Player, callback)
    if not loaded[player.UserId] then return end
    local data = DataService.Get(player.UserId)
    if not data then return end

    local changed = callback(player, data)
    if changed then
        DataService.MarkDirty(player.UserId)
    end
end

clickRequest.OnServerEvent:Connect(function(player)
    withData(player, function(p, data)
        return SimulatorService.Click(p, data)
    end)
end)

upgradeRequest.OnServerEvent:Connect(function(player)
    withData(player, function(p, data)
        return SimulatorService.BuyClickPower(p, data)
    end)
end)

rebirthRequest.OnServerEvent:Connect(function(player)
    withData(player, function(p, data)
        return SimulatorService.Rebirth(p, data)
    end)
end)

Players.PlayerRemoving:Connect(function(player)
    loaded[player.UserId] = nil
    SimulatorService.Forget(player)
    DataService.Release(player.UserId)
end)

DataService.StartAutosave()

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        DataService.Save(player.UserId)
    end
end)
