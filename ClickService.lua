--!strict
-- Server-side click validation and reward logic.
local ClickService = {}

local COOLDOWN_SECONDS = 0.12
local lastClickAt: {[number]: number} = {}

function ClickService.TryAward(player: Player, data: {[string]: number}): boolean
    local now = os.clock()
    local previous = lastClickAt[player.UserId] or 0

    if now - previous < COOLDOWN_SECONDS then
        return false
    end

    lastClickAt[player.UserId] = now
    local reward = math.max(1, math.floor(data.ClickPower))
    data.Coins += reward
    data.Clicks += 1
    return true
end

function ClickService.Forget(player: Player)
    lastClickAt[player.UserId] = nil
end

return ClickService
