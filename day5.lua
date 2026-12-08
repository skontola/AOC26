local util = require("util")

local ops = {}

local function append(t, A)
    if #t == 1 and t[1] == "0" then return {A} end
    local t2 = {}
    for i = 1,#t do table.insert(t2,t[i]) end
    table.insert(t2,A)
    return t2
end
ops.append = append

local function mul(t, A)
    local num = util.tbl2num(t)
    local res = tostring(num * tonumber(A))
    return util.str2tbl(res)
end
ops.mul = mul

local function div(t, A)
    local num = util.tbl2num(t)
    local res = tostring(math.floor(num / tonumber(A)))
    return util.str2tbl(res)
end
ops.div = div

local function subst(t, A, B)
    local t2 = {}
    for i = 1,#t do table.insert(t2,t[i]) end
    for i = 1,#t2 do
        if t2[i] == tostring(A) then
            t2[i] = tostring(B)
        end
    end
    return t2
end
ops.subst = subst

local function oct(t)
    -- A bit hacky but works
    local octal = string.format("%o", util.tbl2num(t))
    return util.str2tbl(octal)
end
ops.oct = oct

local function bksp(t)
    if #t == 1 then return {"0"} end
    local t2 = {}
    for i = 1,#t do table.insert(t2,t[i]) end
    t2[#t2] = nil
    return t2
end
ops.bksp = bksp

local function noop(t)
    return t
end
ops.noop = noop

-- Parse input into operators and values, add noop
local f = io.open("inputs/day5.txt")
if not f then print("bajs"); return end
local inputStr = f:read("*a")
f:close()
local inputTbl = {}
inputTbl[1] = {"noop"}
for inp in inputStr:gmatch("%[(.-)%]") do
    if     inp == "bksp" then inputTbl[#inputTbl+1] = {"bksp"}
    elseif inp == "oct" then inputTbl[#inputTbl+1] = {"oct"}
    elseif inp:match("^%*(.+)$") then inputTbl[#inputTbl+1] = {"mul", tonumber(inp:match("^%*(.+)$"))}
    elseif inp:match("^/(.+)$") then inputTbl[#inputTbl+1] = {"div", tonumber(inp:match("^/(.+)$"))}
    elseif inp:match("^(.+)->(.+)$") then inputTbl[#inputTbl+1] = {"subst", tonumber(inp:match("^(.+)->.+$")), tonumber(inp:match("^.+->(.+)$"))}
    else inputTbl[#inputTbl+1] = {"append", tonumber(inp)}
    end
end

-- Triple for loop to find all combos, store all unique answers
local uniqueOutputs = {}
for i = 1, #inputTbl do
    local istr = inputTbl[i][1]
    local ifunc = ops[istr]
    local iarg1 = inputTbl[i][2]
    local iarg2 = inputTbl[i][3]
    for j = 1, #inputTbl do
        local jstr = inputTbl[j][1]
        local jfunc = ops[jstr]
        local jarg1 = inputTbl[j][2]
        local jarg2 = inputTbl[j][3]
        for k = 1, #inputTbl do
            local kstr = inputTbl[k][1]
            local kfunc = ops[kstr]
            local karg1 = inputTbl[k][2]
            local karg2 = inputTbl[k][3]
            local t = {"0"}
            t = ifunc(t,iarg1,iarg2)
            t = jfunc(t,jarg1,jarg2)
            t = kfunc(t,karg1,karg2)
            ijkStr = istr..jstr..kstr
            uniqueOutputs[util.tbl2num(t)] = true
            --uniqueOutputs[util.tbl2num(t)] = not uniqueOutputs[util.tbl2num(t)] and ijkStr or uniqueOutputs[util.tbl2num(t)].."|"..ijkStr
        end
    end
end
--print(util.tblPrint(uniqueOutputs))
local sum = 0
for k,_ in pairs(uniqueOutputs) do
    sum = sum + tonumber(k)
end
print("Day 5 part 1:",sum)


-- Part 2
-- After my brutish part 1 solution, this feels.. hard.
-- Did some googling - "graph reachability", "DFS" etc.
-- Cool. I will implement a pseudo-code solution I found online. Elegant.

-- Quickly modified "ops" so they do not mutate original table
table.remove(inputTbl, 1) -- And noop is not needed anymore
-- Lets go
local visited = {[0] = true}
local queue = {0}
while #queue > 0 do
    -- pop
    local v = queue[#queue]
    queue[#queue] = nil
    for i = 1, #inputTbl do
        local w = util.tbl2num(ops[inputTbl[i][1]](util.num2tbl(v), inputTbl[i][2], inputTbl[i][3]))
        if w ~= v and w <= 9999 and not visited[w] then
            visited[w] = true
            -- push
            queue[#queue+1] = w
        end
    end
end
--util.tblPrint(visited)
sum = 0
for k,_ in pairs(visited) do
    sum = sum + tonumber(k)
end
print("Day 5 part 2:",sum)

-- Well all this turned out ugly as sin. But it works.
