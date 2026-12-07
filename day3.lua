-- parse input
local util = require("util")
local forest = {}
local yCount = 1
for line in io.lines("inputs/day3.txt") do
    local xs = util.str2tbl(line)
    if xs[#xs] == "\n" then xs[#xs] = nil end
    forest[yCount] = xs
    yCount = yCount + 1
end

-- Part 1 - find squares
local squareCount = 0
for y = 1, #forest do
    for x = 1, #forest[y] do
        if forest[y][x] == "#" then
            local limit = math.min(#forest-y, #forest[y]-x)
            --print("x:", x, "y:", y, "limit:", limit)
            for i = 1, limit do
                if forest[y][x+i] == "#" and
                   forest[y+i][x] == "#" and
                   forest[y+i][x+i] == "#" then
                    --print(string.format("Found square at %d,%d with size %d", x, y, i))
                    squareCount = squareCount + 1
                end
            end
        end
    end
end
print("Day 3 part 1 - total squares found:", squareCount)

-- Part 2 - rotation
-- Find all squares rotated [0,90) degrees by brute force..
-- Some napkin math tells me that we can find the vector to another tree,
-- and then we keep rotating the vector and check that we hit trees :)
squareCount = 0
for y1 = 1, #forest do
    for x1 = 1, #forest[y1] do
        if forest[y1][x1] == "#" then
            local xLimit = #forest[y1]-x1
            for i = 1, xLimit do
                local yLimit = math.min(#forest-y1-i, x1-1) -- Fall out the bottom, fall out to the left
                for j = 0, yLimit do
                    if forest[y1+j][x1+i] == "#" and     -- (i,j)
                       forest[y1+j+i][x1+i-j] == "#" and -- (i-j,i+j)
                       forest[y1+i][x1-j] == "#" then    -- (-j,i)
                        squareCount = squareCount + 1
                    end
                end
            end
        end
    end
end
print("Day 3 part 2 - total squares found:", squareCount)