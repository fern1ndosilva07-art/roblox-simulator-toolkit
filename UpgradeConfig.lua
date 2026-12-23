--!strict
-- Example upgrade configuration. Tune these values for your own game.
local UpgradeConfig = {}

UpgradeConfig.ClickPower = {
    DisplayName = "Click Power",
    BaseCost = 25,
    CostMultiplier = 1.35,
    BaseIncrease = 1,
    IncreasePerLevel = 1,
    MaxLevel = 250,
}

function UpgradeConfig.GetCost(upgradeName: string, currentLevel: number): number?
    local config = UpgradeConfig[upgradeName]
    if typeof(config) ~= "table" or typeof(currentLevel) ~= "number" then
        return nil
    end

    if currentLevel < 0 or currentLevel % 1 ~= 0 then
        return nil
    end

    if currentLevel >= config.MaxLevel then
        return nil
    end

    return math.floor(config.BaseCost * (config.CostMultiplier ^ currentLevel))
end

function UpgradeConfig.GetIncrease(upgradeName: string, currentLevel: number): number?
    local config = UpgradeConfig[upgradeName]
    if typeof(config) ~= "table" or typeof(currentLevel) ~= "number" then
        return nil
    end

    return config.BaseIncrease + (config.IncreasePerLevel * currentLevel)
end

return UpgradeConfig
