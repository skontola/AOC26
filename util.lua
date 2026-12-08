util = {}

-- Debug table print
local function tblPrint(t, depth)
  local currDepth = depth or 1
  if currDepth > 5 then print("tblPrint depth bailout") return end
  for k,v in pairs(t) do
    if type(v) ~= "table" then
      print(string.rep("  ", currDepth - 1)..tostring(k),v)
    else
      tblPrint(v, currDepth + 1)
    end
  end
end
util.tblPrint = tblPrint

local function str2tbl(str)
  local tbl = {}
  for i = 1, #str do
    tbl[i] = str:sub(i,i)
  end
  return tbl
end
util.str2tbl = str2tbl

local function tbl2num(t)
  if type(t) == "number" then return t end
  local str = table.concat(t)
  local num, err = tonumber(str)
  assert(not err, "tbl2num non-numeric input table")
  return num
end
util.tbl2num = tbl2num

local function num2tbl(num)
  if type(num) == "table" then return num end
  local str = tostring(num)
  local t = {}
  for i = 1,#str do
    table.insert(t, str:sub(i,i))
  end
  return t
end
util.num2tbl = num2tbl

return util
