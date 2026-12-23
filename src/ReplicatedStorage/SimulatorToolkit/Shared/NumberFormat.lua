--!strict
local NumberFormat = {}

local SUFFIXES = {
    { Threshold = 1e12, Suffix = "T" },
    { Threshold = 1e9, Suffix = "B" },
    { Threshold = 1e6, Suffix = "M" },
    { Threshold = 1e3, Suffix = "K" },
}

function NumberFormat.Compact(value: number, decimalPlaces: number?): string
    assert(typeof(value) == "number", "value must be a number")

    if value ~= value or value == math.huge or value == -math.huge then
        return "0"
    end

    local places = math.clamp(math.floor(decimalPlaces or 1), 0, 3)
    local sign = if value < 0 then "-" else ""
    local absolute = math.abs(value)

    for _, item in ipairs(SUFFIXES) do
        if absolute >= item.Threshold then
            local rounded = string.format("%." .. tostring(places) .. "f", absolute / item.Threshold)
            rounded = rounded:gsub("%.?0+$", "")
            return sign .. rounded .. item.Suffix
        end
    end

    if absolute % 1 == 0 then
        return sign .. string.format("%.0f", absolute)
    end

    local formatted = string.format("%." .. tostring(places) .. "f", absolute)
    return sign .. formatted:gsub("%.?0+$", "")
end

return NumberFormat
