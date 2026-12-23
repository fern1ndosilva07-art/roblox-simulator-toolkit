--!strict
local DataStoreService = game:GetService("DataStoreService")

local DataService = {}
local STORE = DataStoreService:GetDataStore("RST_PlayerData_v1")
local AUTOSAVE_SECONDS = 60

local DEFAULT_DATA = {
    Coins = 0,
    Clicks = 0,
    ClickPowerLevel = 0,
    Rebirths = 0,
}

type PlayerData = {
    Coins: number,
    Clicks: number,
    ClickPowerLevel: number,
    Rebirths: number,
}

local profiles: {[number]: PlayerData} = {}
local dirty: {[number]: boolean} = {}

local function freshData(): PlayerData
    return {
        Coins = DEFAULT_DATA.Coins,
        Clicks = DEFAULT_DATA.Clicks,
        ClickPowerLevel = DEFAULT_DATA.ClickPowerLevel,
        Rebirths = DEFAULT_DATA.Rebirths,
    }
end

local function sanitize(raw: any): PlayerData
    local data = freshData()
    if typeof(raw) ~= "table" then
        return data
    end

    for key, defaultValue in pairs(DEFAULT_DATA) do
        local value = raw[key]
        if typeof(value) == "number" and value == value and value >= 0 then
            data[key] = math.floor(value)
        else
            data[key] = defaultValue
        end
    end
    return data
end

function DataService.Load(userId: number): (PlayerData, boolean)
    local key = "Player_" .. tostring(userId)
    local ok, result = pcall(function()
        return STORE:GetAsync(key)
    end)

    if not ok then
        warn("[RobloxSimulatorToolkit] Data load failed for user", userId, result)
        -- Do not cache defaults after a failed load: that could overwrite existing progress.
        return freshData(), false
    end

    local data = sanitize(result)
    profiles[userId] = data
    dirty[userId] = false
    return data, true
end

function DataService.Get(userId: number): PlayerData?
    return profiles[userId]
end

function DataService.MarkDirty(userId: number)
    if profiles[userId] then
        dirty[userId] = true
    end
end

function DataService.Save(userId: number): boolean
    local data = profiles[userId]
    if not data then
        return false
    end

    local snapshot = sanitize(data)
    local key = "Player_" .. tostring(userId)
    local ok, err = pcall(function()
        STORE:UpdateAsync(key, function()
            return snapshot
        end)
    end)

    if not ok then
        warn("[RobloxSimulatorToolkit] Data save failed for user", userId, err)
        return false
    end

    dirty[userId] = false
    return true
end

function DataService.Release(userId: number)
    if dirty[userId] then
        DataService.Save(userId)
    end
    profiles[userId] = nil
    dirty[userId] = nil
end

function DataService.StartAutosave()
    task.spawn(function()
        while true do
            task.wait(AUTOSAVE_SECONDS)
            for userId in pairs(profiles) do
                if dirty[userId] then
                    DataService.Save(userId)
                end
            end
        end
    end)
end

return DataService
