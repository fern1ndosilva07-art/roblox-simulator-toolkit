--!strict
local UpgradeConfig = {}

UpgradeConfig.ClickPower = {
    DisplayName = "Click Power",
    BaseCost = 25,
    CostMultiplier = 1.35,
    BasePower = 1,
    PowerPerLevel = 1,
    MaxLevel = 250,
}

UpgradeConfig.Rebirth = {
    BaseCost = 10000,
    CostMultiplier = 5,
    MaxRebirths = 100,
    BonusPerRebirth = 0.25,
}

function UpgradeConfig.GetClickPowerCost(level: number): number?
    if level < 0 or level % 1 ~= 0 or level >= UpgradeConfig.ClickPower.MaxLevel then
        return nil
    end
    return math.floor(UpgradeConfig.ClickPower.BaseCost * (UpgradeConfig.ClickPower.CostMultiplier ^ level))
end

function UpgradeConfig.GetRebirthCost(rebirths: number): number?
    if rebirths < 0 or rebirths % 1 ~= 0 or rebirths >= UpgradeConfig.Rebirth.MaxRebirths then
        return nil
    end
    return math.floor(UpgradeConfig.Rebirth.BaseCost * (UpgradeConfig.Rebirth.CostMultiplier ^ rebirths))
end

function UpgradeConfig.GetClickPower(level: number, rebirths: number): number
    local base = UpgradeConfig.ClickPower.BasePower + (UpgradeConfig.ClickPower.PowerPerLevel * level)
    local multiplier = 1 + (UpgradeConfig.Rebirth.BonusPerRebirth * rebirths)
    return math.max(1, math.floor(base * multiplier))
end

return UpgradeConfig
