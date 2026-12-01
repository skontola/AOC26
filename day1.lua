print("Start day 1")

-- Parse input; make use of keyed table unique keys
local keyTbl = {}
for line in io.lines("inputs/day1.txt") do
  local id = tonumber(line)
  if not id then print("Parsing error"); return end
  if not keyTbl[id] then
    keyTbl[id] = 1
  else
    keyTbl[id] = keyTbl[id] + 1
  end
end

-- Keyed table -> array
local arrTbl = {}
for id, amt in pairs(keyTbl) do
  arrTbl[#arrTbl+1] = {id = id, amt = amt}
end

-- Part 1 ----------------------------------------------------------------------

local function amtSort(a, b)
  return a.amt > b.amt
end

table.sort(arrTbl, amtSort)

local part1Res = arrTbl[1].id * arrTbl[2].id * arrTbl[3].id
print("Day 1 Part 1 result", part1Res)

-- Part 2 ----------------------------------------------------------------------

local tblLen = #arrTbl
local part2Res = arrTbl[tblLen].id * arrTbl[tblLen-1].id * arrTbl[tblLen-2].id
print("Day 1 Part 2 result", part2Res)

print("End day 1")
