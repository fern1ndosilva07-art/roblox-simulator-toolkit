--!strict
-- Formats non-negative numbers into compact readable strings.
local NumberFormat = {}

local SUFFIXES = {
    { value = 1e12, suffix = "T" },
    { value = 1e9, suffix = "B" },
    { value = 1e6, suffix = "M" },
    { value = 1e3, suffix = "K" },
}

function NumberFormat.Compact(value: number, decimals: number?): string
    assert(typeof(value) == "number", "value must be a number")
    local places = math.clamp(decimals or 1, 0, 3)

    if value ~= value then
        return "0"
    end

    local sign = if value < 0 then "-" else ""
    local absolute = math.abs(value)

    for _, item in ipairs(SUFFIXES) do
        if absolute >= item.value then
            local scaled = absolute / item.value
            local formatted = string.format("%." .. tostring(places) .. "f", scaled)
            formatted = formatted:gsub("%.?0+$", "")
            return sign .. formatted .. item.suffix
        end
    end

    if absolute % 1 == 0 then
        return sign .. string.format("%.0f", absolute)
    end

    return sign .. string.format("%." .. tostring(places) .. "f", absolute):gsub("%.?0+$", "")
end

return NumberFormat
