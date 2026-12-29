-- Day9

local function inputToMatrix(input)
    local tbl = {}
    local irow = 0
    for row in string.gmatch(input, '[^\n]+') do
        irow = irow+1
        table.insert(tbl, {})
        for char in string.gmatch(row, '.') do
            --print('[' .. char .. ']')
            table.insert(tbl[irow], char)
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
viewGrid(tbl)
