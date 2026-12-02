local util = require("util")
local colorTbl =   {"r","o","y","g","b","v","r","o","y","g","b","v"}
local colorIndex = {r = 1, o = 2, y = 3, g = 4, b = 5, v = 6}
local colorRank =  {       o = 2, y = 3, g = 4, b = 5, v = 6, r = 7}

local function stepsBetween(startIndex, targetColor)
    for i = startIndex+1, #colorTbl do
        if colorTbl[i] == targetColor then
            return i - startIndex
        end
    end
    assert(false, "stepsBetween error")
end

local function findTotDist(str)
    local totalDist = 0
    for i = 1,#str do
        local prevColor = i == 1 and "r" or str:sub(i-1,i-1)
        local color = str:sub(i,i)
        local startIndex = colorIndex[prevColor]
        local distance = stepsBetween(startIndex, color)
        assert(distance <= 6, string.format("distance error: %s -> %s = %d",
            prevColor, color, distance))
        totalDist = totalDist + distance
    end
    return totalDist
end

-- Parse input
local f = io.open("inputs/day2.txt","r")
if not f then print("bajs") return end
local inpStr = f:read("*all")

-- Part 1 - calculate distance
local part1Res = findTotDist(inpStr)
print("Part 1:", part1Res)

-- Part 2 - make input have max distance possible
-- r v b g y o
local function sortRankDesc(a,b)
    return colorRank[a] > colorRank[b]
end

local inpTbl = util.str2tbl(inpStr)
table.sort(inpTbl, sortRankDesc)
local sortedInpStr = table.concat(inpTbl)
local part2Res = findTotDist(sortedInpStr)
print("Part 2:", part2Res)

-- Part 2 bonus - linear time solution
local maxDistOrder = {"r","v","b","g","y","o"}
local counts = {}
for char in inpStr:gmatch("%a") do
    counts[char] = (counts[char] or 0) + 1
end
local parts = {}
for _, c in ipairs(maxDistOrder) do
    parts[#parts+1] = c:rep(counts[c] or 0)
end
local countedInpStr = table.concat(parts)
local part2Res2 = findTotDist(countedInpStr)
print("Part 2 version 2:", part2Res2)
