-- Day9

queue = {} --> nodes which must be checked for updates
DEBUG = false

-- shape definitions
rightCon = {
    J = true,
}
rightCon["7"] = true
rightCon["-"] = true

leftCon = {
    F = true,
    L = true
}
leftCon["-"] = true

botCon = {
    L = true,
    J = true
}
botCon["|"] = true

topCon = {
}
topCon["F"] = true
topCon["7"] = true
topCon["|"] = true

-- all can connect to .
leftCon["."] = true
rightCon["."] = true
topCon["."] = true
botCon["."] = true


local function inputToMatrix(input)
    local tbl = {}
    local irow = 0
    local i col = 0
    for row in string.gmatch(input, '[^\n]+') do
        local this_row = row:gsub("\r$", "") -- remove \r
        irow = irow+1
        table.insert(tbl, {})
        local icol = 0
        for char in string.gmatch(this_row, '.') do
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

local function get_time(tbl)
    local cost = {}
    cost["|"] = 2
    cost["-"] = 3
    cost["F"] = 5
    cost["7"] = 7
    cost["L"] = 11
    cost["J"] = 13
    cost["."] = 0
    cost["#"] = 0

    local time = 0
    for row = 1,#tbl do
        for col = 1,#tbl[1] do
            local positionFactor = 1 + (row-1) + (col-1)*1000
            local char = tbl[row][col]
            if time == nil then
                print('time is inl')
            end
            if cost[char] == nil then
                print('cost is nil. char is: [' .. tostring(char) .. ']')
            end
            time = time + cost[char]*positionFactor
        end
    end
    return time
end


local function viewGrid(tbl)
    for _, row in ipairs(tbl) do 
        for _, char in ipairs(row) do
            io.write(char .. ' ') 
        end
        io.write('\n')
    end
end

local function processQueue()
    while #queue > 0 do
        local idxPair = table.remove(queue,1)
        local row = idxPair[1]
        local col = idxPair[2]
        --local char = tbl[row][col] not sure why this doesn't work
        local openPorts = {
            left = false,
            right = false,
            top = false,
            bot = false
        }

        -- if row == 6 and col ==2 then
        --     DEBUG = true
        -- else
        --     DEBUG = false
        -- end
        if DEBUG then
            print('Processing: (' .. row .. ', ' .. col .. ')')
        end


        -- check what is coming into this block
        -- check for each of the six possible chars it could be
        --

        if leftCon[tbl[row][col-1]] then
            openPorts["left"] = tbl[row][col-1]
        end

        if rightCon[tbl[row][col+1]] then
            openPorts["right"] = tbl[row][col+1]
        end

        if row>1 and topCon[tbl[row-1][col]] then
            openPorts["top"] = tbl[row-1][col]
        end

        if row<#tbl and botCon[tbl[row+1][col]] then
            openPorts["bot"] = tbl[row+1][col]
        end
        
        if DEBUG then
            for k, v in pairs(openPorts) do print('\t' .. k .. '-->' .. tostring(v)) end
        end


        -- if 2 and only 2 porst are open, connect them and add adjacent indicies to queue
        -- --> need to also show that DOTS as less important.
        -- --> 2 known shapes and 2 dots should follow the known shapes
        local count = 0
        local dotCount = 0
        for k, x in pairs(openPorts) do
            if x then count=count+1 end --> total open ports
            if x == "." then dotCount=dotCount+1 end --> open ports which are "."
        end

        -- if 2 certain ports are open, close the dots
        if count - dotCount == 2 then
            for k, v in pairs(openPorts) do
                if v == "." then openPorts[k] = false end
            end
            count = 2
        end

        if DEBUG then
            print('\tCount: ' .. count)
        end

        if count == 2 then
            -- changing all these to "char" makes an inf loop, dunno why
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

            -- something wrong with getting added to the queue
            local rows = {row, row, row-1, row+1}
            local cols = {col-1, col+1, col, col}
            for i = 1,#rows do
                -- protect against out of bounds & ensure it's a "."
                if rows[i]>0 and rows[i]<=#tbl and tbl[rows[i]][cols[i]] == "." then
                    table.insert(queue, {rows[i], cols[i]})
                    if DEBUG then
                        print('\tAdding (' .. rows[i] .. ', ' .. cols[i] .. ') to queue')
                    end
                end
            end
        end
        if DEBUG then
            print('New Grid:')
            print('----------------')
            viewGrid(tbl)
            print('----------------')
            io.read()
        end
    end
end

puzzleInput = [[
..........
.|.F..|...
..|....-..
...L.F-..J
L...#...-.
.....-...|
..7#L..|..
|.........
..||..-.-.
..........
]]

local file, err = io.open('day9.txt')
local puzzleInput= file:read("*a")
file:close()
tbl = inputToMatrix(puzzleInput)
if DEBUG then
    print('Initial grid')
    viewGrid(tbl)
end
processQueue()

if DEBUG then
    print('Final Grid')
    viewGrid(tbl)
end
time = get_time(tbl)
print('PART1: Time to print: ' .. time .. 'us')


