-- Day9

queue = {} --> nodes which must be checked for updates

local function inputToMatrix(input)
    local tbl = {}
    local irow = 0
    local i col = 0
    for row in string.gmatch(input, '[^\n]+') do
        irow = irow+1
        table.insert(tbl, {})
        local icol = 0
        for char in string.gmatch(row, '.') do
            --print('[' .. char .. ']')
            icol = icol+1
            table.insert(tbl[irow], char)
            if char == "." then
                table.insert(queue, {irow, icol})
            end

        end
    end
    return tbl
end


local function viewGrid(tbl)
    for _, row in ipairs(tbl) do 
        for _, char in ipairs(row) do
            io.write(char .. ' ') 
        end
        io.write('\n')
    end
end

puzzleInput = [[
...#..
......
F...F.
L..7..
......
...#..
]]



tbl = inputToMatrix(puzzleInput)
print('Initial grid')
viewGrid(tbl)



-- possible characters
-- #
-- .
-- | --> top, bot
-- - --> right, left
-- F --> right, bot
-- 7 --> left, bot
-- L --> top, right
-- J --> top, left

leftCon = {
    J = true,
}
leftCon["7"] = true
leftCon["-"] = true

rightCon = {
    F = true,
    L = true
}
rightCon["-"] = true

topCon = {
    L = true,
    J = true
}
topCon["|"] = true

botCon = {
}
botCon["F"] = true
botCon["7"] = true
botCon["|"] = true



-- examine each node in the queue to see if a connection is possible
-- - if a connection is made, add neighbors to queue
-- - need to check left/ right  as well as up/ down.
-- - if the index left / right does not exist, then it is treated as blocked
while #queue > 0 do
    local idxPair = table.remove(queue,1)
    local row = idxPair[1]
    local col = idxPair[2]
    local char = tbl[row][col]
    local openPorts = {
        left = false,
        right = false,
        top = false,
        bot = false
    }


    -- check what is coming into this block
    -- check for each of the six possible chars it could be
    --

    -- left
    if leftCon[tbl[row][col-1]] then
        openPorts["left"] = true
    end

    --right
    if rightCon[tbl[row][col+1]] then
        openPorts["right"] = true
    end

    --top
    if topCon[tbl[rows-1][col]] then
        openPorts["top"] = true
    end

    --bot
    if botCon[tbl[rows+1][col]] then
        openPorts["bot"] = true
    end


    -- if 2 and only 2 porst are open, connect them and add adjacent indicies to queue
    local count = 0
    for _, x in pairs(openPorts) do
        count = count+1
    end

    if count == 2 then
        if openPorts["left"] and openPorts["right"] then
            tbl[row][col] = "-"
        elseif openPorts["left"] and openPorts["top"] then
            tbl[row][col] = "J"
        elseif openPorts["left"] and openPorts["bot"] then
            tbl[row][col] = "7"
        elseif openPorts["right"] and openPorts["bot"] then
            tbl[row][col] = "F"
        elseif openPorts["right"] and openPorts["top"] then
            tbl[row][col] = "L"
        elseif openPorts["top"] and openPorts["bot"] then
            tbl[row][col] = "|"
        end

        local rows = {row, row, row-1, row+1}
        local cols = {col-1, col+1, col, col}
        for i = 1,#rows do
            if tbl[rows[i]][col[i]] == "." then
                table.insert(queue, {rows[i], cols[i]})
            end
        end
    end
end

viewGrid(tbl)
