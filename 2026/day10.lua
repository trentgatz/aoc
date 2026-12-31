-- Day10


local function Graph(x,y,type)
    return {
        x=x,
        y=y,
        type = type, -- path, shelter, robot
        inNodes = {},
        outNodes = {},
        print = function(self)
            print('(' .. tostring(self.x) .. ', ' .. tostring(self.y) .. ')')
            print('Type: ' .. tostring(self.type))
            print('#Adj nodes: ' .. tostring(#self.inNodes))
        end,
        addEdge = function(self, node)
            -- graph is not directional, add to both in/out nodes of each
            -- ensure no duplicates are added to either list

            -- check if node is already listed as a neighbor, if so skip
            for _, n in ipairs(self.inNodes) do
                if n == node then return end
            end
            
            table.insert(self.inNodes, node)
            table.insert(self.outNodes, node)
            table.insert(node.inNodes, self)
            table.insert(node.outNodes, self)
        end,
        findShelter = function(self, rows)
            -- Find the nearest shelter. Assuming only 1 is findable, but I'm sure part 2 will
            -- make this tougher

            if self.type ~= "robot" then
                print("Search must start from a robot node")
                return nil
            end

            local path = {}
            local queue = {{
                node = self,
                path = {}
            }}
            local visited = {}
            for i = 1, rows do 
                visited[i] = {}
            end

            -- also need to remember PATH taken such that we can back track the
            -- number of steps required to get here.
            -- actually, while the example shows a path, we're only asked for the 
            -- number of moves... not sure if  that really makes it easier tho?

            while #queue > 0 do
                local entry = table.remove(queue,1) -- first in, first out
                local node = entry.node
                local path = entry.path

                visited[node.x][node.y] = true


                -- DONE!
                if node.type == "shelter" then
                    return #path
                end


                
                -- add neighbors to queue
                for _, n in ipairs(node.outNodes) do
                    if visited[n.x][n.y] then
                        -- skip
                    else
                        local thisPath = { unpack(path) }
                        table.insert(thisPath, n)
                        table.insert(queue, {node=n, path=thisPath})
                    end
                end
            end

            print('Shelter not found')
            return nil 
        end
    }
end


-- a = {}
-- a[1] = {}
-- a[1][5] = 'a'
-- print(a[1][100])

local function buildRegion(regionString)
    -- builds the entire region, returning the starting positions of the robots
    -- as a list
    local robots = {}
    local x = 0
    local nodes = {} -- used to later connecting nodes
    for rawRow in string.gmatch(regionString, '[^\n]+') do
        x=x+1
        nodes[x] = {}
        local row = rawRow:gsub("\r$","")
        local y=0

        for char in string.gmatch(row, '.') do
            y = y+1
            local type = ''
            if char == "@" then type = "robot"
            elseif char == "S" then type = "shelter"
            elseif char == "." then type = "path"
            elseif char == "#" then type = "crystal"
            else
                print("Invalid region character: [" .. char .. "]")
            end

            if type ~= "crystal" then
                nodes[x][y] = Graph(x,y,type)
            end
            if type == "robot" then table.insert(robots, nodes[x][y]) end

        end
    end

    -- once all nodes are created, begin connecting them
    -- feels like I should be able to do this during creation, but I'm not sure how
    
    -- combinations of left, right, down, up
    local xArr = {0, 0, 1, -1}
    local yArr = {-1, 1, 0, 0}

    -- loop through all the nodes to make the edges
    for _, row in pairs(nodes) do
        for _, node in pairs(row) do
            for i, _ in ipairs(xArr) do 
                local neighbor = nil
                -- protect against nodes[xArr[i]] being nil
                if nodes[node.x+xArr[i]] then
                    neighbor = nodes[node.x+xArr[i]][node.y+yArr[i]] 
                end
                if neighbor then
                    node:addEdge(neighbor)
                end
            end
        end
    end
    return robots, x-1
end

local function inputToRegions(input)
    local regions = {}
    input = string.gsub(input, '\r\n', '\n')
    input = input .. '\n\n' --> to capture last group
    for r in string.gmatch(input,'(.-)\n\n') do
        table.insert(regions, r)
    end
    return regions
end

puzzleInput = [[
###################
#@#...#@....#@....#
#.#.#.#.###.#.#####
#...#.#.#.#.#.#...#
#.#####.#.#.#.#.#.#
#....S#...#S#...#S#
###################

#########################
#@..#.#@....#@..#.#@....#
#.###.#.#####.#.#.#####.#
#.....#.#...#.#.#.#.#...#
#####.#.#.###.###.#.#.###
#....S#....S#....S#....S#
#########################

#########################
#@..#...#@....#.#@......#
#.#.#.#.#.#####.#.#.#####
#.#...#.#.#.....#.#.....#
#.#######.#.###.#.#####.#
#...#...#.#...#.#.#...#.#
#.#.#.###.###.#.#.###.#.#
#.#....S#.....#S#...#..S#
#########################
]]

local file, err = io.open('day10.txt')
local puzzleInput = file:read("*a")
file:close()

-- need to split the puzzle input into chunks based on new lines
regions = inputToRegions(puzzleInput)


-- SUM per region, multiple regions by each other


result = 1
for _, region in ipairs(regions) do
    -- for each robot in the region
    local regionScore =0
    local robots, rows = buildRegion(region)
    for _, robot in ipairs(robots) do
        regionScore = regionScore + robot:findShelter(rows)
    end
    result = result * regionScore
end

print('PART 1: ' .. result) --> 39267072000


