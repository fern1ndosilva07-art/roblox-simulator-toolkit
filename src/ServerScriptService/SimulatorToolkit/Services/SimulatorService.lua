--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UpgradeConfig = require(ReplicatedStorage:WaitForChild("SimulatorToolkit"):WaitForChild("Config"):WaitForChild("UpgradeConfig"))

local SimulatorService = {}
local CLICK_COOLDOWN = 0.12
local lastClickAt: {[number]: number} = {}

local function updateLeaderstats(player: Player, data)
    local stats = player:FindFirstChild("leaderstats")
    if not stats then return end

    local mapping = {
        Coins = data.Coins,
        Clicks = data.Clicks,
        ClickPower = UpgradeConfig.GetClickPower(data.ClickPowerLevel, data.Rebirths),
        Rebirths = data.Rebirths,
    }

    for name, value in pairs(mapping) do
        local stat = stats:FindFirstChild(name)
        if stat and stat:IsA("IntValue") then
            stat.Value = value
        end
    end
end

function SimulatorService.CreateLeaderstats(player: Player, data)
    local folder = Instance.new("Folder")
    folder.Name = "leaderstats"
    folder.Parent = player

    for name, value in pairs({
        Coins = data.Coins,
        Clicks = data.Clicks,
        ClickPower = UpgradeConfig.GetClickPower(data.ClickPowerLevel, data.Rebirths),
        Rebirths = data.Rebirths,
    }) do
        local stat = Instance.new("IntValue")
        stat.Name = name
        stat.Value = value
        stat.Parent = folder
    end
end

function SimulatorService.Click(player: Player, data): boolean
    local now = os.clock()
    local previous = lastClickAt[player.UserId] or 0
    if now - previous < CLICK_COOLDOWN then
        return false
    end

    lastClickAt[player.UserId] = now
    local power = UpgradeConfig.GetClickPower(data.ClickPowerLevel, data.Rebirths)
    data.Coins += power
    data.Clicks += 1
    updateLeaderstats(player, data)
    return true
end

function SimulatorService.BuyClickPower(player: Player, data): boolean
    local cost = UpgradeConfig.GetClickPowerCost(data.ClickPowerLevel)
    if not cost or data.Coins < cost then
        return false
    end

    data.Coins -= cost
    data.ClickPowerLevel += 1
    updateLeaderstats(player, data)
    return true
end

function SimulatorService.Rebirth(player: Player, data): boolean
    local cost = UpgradeConfig.GetRebirthCost(data.Rebirths)
    if not cost or data.Coins < cost then
        return false
    end

    data.Coins = 0
    data.Clicks = 0
    data.ClickPowerLevel = 0
    data.Rebirths += 1
    updateLeaderstats(player, data)
    return true
end

function SimulatorService.Forget(player: Player)
    lastClickAt[player.UserId] = nil
end

return SimulatorService
