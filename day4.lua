-- Parse input
local input = {}
for line in io.lines("inputs/day4.txt") do
    table.insert(input, line)
end

-- Try to find the shortest string that works.
-- Use modulo to figure out if a string is valid.
local function find(str)
    for len = 1,#str do
        local valid = true
        local temp = string.rep("?",len)
        for i = 1,#str do
            local char = str:sub(i,i)
            local slot = (i % len) + 1
            if char == "?" then
                -- Do nothing
            elseif temp:sub(slot,slot) == "?" then
                -- Replace with char
                temp = temp:sub(1, slot-1)..char..temp:sub(slot+1)
            elseif temp:sub(slot,slot) ~= char then
                -- Fail
                valid = false
                break
            end
        end
        if valid then return len end
    end
    return #str
end

-- Part 1
local finalScore = 0
for i = 1,#input do
    local score = find(input[i])
    finalScore = finalScore + score
end
print("Day 4 part 1:", finalScore)

-- Part 2
local inputStr = table.concat(input)
local part2score = find(inputStr)
print("Day 4 part 2:", part2score)
