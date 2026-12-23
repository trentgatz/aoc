-- DAY6
--

local function str2AdjList(input)
    local adjList = {}
    for row in string.gmatch(input, '[^\n]+') do
        print('processing: ' .. row)
        local i = 1
        local node = nil
        local neighbors = {}
        for match in string.gmatch(row,'(%d+)') do 
            -- first digit is start node
            if i == 1 then
                node = match
            else
                table.insert(neighbors, match)
            end
            i = i+1
        end
    
        -- bi-directionally connect nodes
        for _, this_neighbor in ipairs(neighbors) do
            -- initialize numbers in list
            if adjList[node] == nil then
                adjList[node] = {}
            end
            if adjList[this_neighbor] == nil then
                adjList[this_neighbor] = {}
            end

            -- append numbers to list
            adjList[node][this_neighbor] = true
            adjList[this_neighbor][node] = true  -- this doesn't work ? 
        end
    end
    return adjList
end

-- this might be better to do above during creation? not sure
-- that's a lot of table appending? but so is this?
local function sortNodes(adjList)
    local corners = {}
    local edges = {}
    print(adjList)
    
    for node, _ in pairs(adjList) do -- node is just a number (node number)
        local i =0
        print(node)
        for neighbor, _ in pairs(adjList[node]) do i = i+1 end -- table expected, got string
        if i == 2 then
            corners[node] = true
        elseif i == 3 then
            edges[node] = true
        elseif i == 4 then
            -- nothing
        else
            print('ERROR: impossible configuration detected')
        end
    end

    return corners, edges
end



puzzle_input = [[
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
]]


adjList = str2AdjList(puzzle_input)
corners, edges = sortNodes(adjList)


print('corners')
for corner, _ in pairs(corners) do print(corner) end

