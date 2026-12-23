--!strict
-- Minimal DataStore wrapper. For larger games, consider a mature profile/session-locking library.
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local PlayerData = {}
local STORE = DataStoreService:GetDataStore("SimulatorToolkit_PlayerData_v1")

local DEFAULT_DATA = {
    Coins = 0,
    ClickPower = 1,
    Clicks = 0,
}

local cache: {[number]: {[string]: number}} = {}

local function copyDefaults()
    return {
        Coins = DEFAULT_DATA.Coins,
        ClickPower = DEFAULT_DATA.ClickPower,
        Clicks = DEFAULT_DATA.Clicks,
    }
end

function PlayerData.Load(player: Player): {[string]: number}
    local key = "Player_" .. tostring(player.UserId)
    local success, result = pcall(function()
        return STORE:GetAsync(key)
    end)

    local data = copyDefaults()
    if success and typeof(result) == "table" then
        for field, defaultValue in pairs(DEFAULT_DATA) do
            local savedValue = result[field]
            if typeof(savedValue) == "number" and savedValue >= 0 then
                data[field] = savedValue
            else
                data[field] = defaultValue
            end
        end
    elseif not success then
        warn("[SimulatorToolkit] Failed to load data for", player.UserId, result)
    end

    cache[player.UserId] = data
    return data
end

function PlayerData.Get(player: Player): {[string]: number}?
    return cache[player.UserId]
end

function PlayerData.Save(player: Player): boolean
    local data = cache[player.UserId]
    if not data then
        return false
    end

    local key = "Player_" .. tostring(player.UserId)
    local success, err = pcall(function()
        STORE:UpdateAsync(key, function()
            return {
                Coins = math.max(0, math.floor(data.Coins)),
                ClickPower = math.max(1, math.floor(data.ClickPower)),
                Clicks = math.max(0, math.floor(data.Clicks)),
            }
        end)
    end)

    if not success then
        warn("[SimulatorToolkit] Failed to save data for", player.UserId, err)
    end

    return success
end

function PlayerData.Remove(player: Player)
    PlayerData.Save(player)
    cache[player.UserId] = nil
end

Players.PlayerRemoving:Connect(function(player)
    PlayerData.Remove(player)
end)

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        PlayerData.Save(player)
    end
end)

return PlayerData
