-- day 7
-- I am kinda assuming that 1 node will not have multiple definitions. I.E.
-- there will not be a case like:
-- A is +17, -16 from B
-- A is between C and D
--
-- although, I don't see why that could not be the case
--
--
-- will need some work on the in_nodes / out_nodes side of things.
-- currently, the functions won't take these as inputs, though it should? should nt?
-- not sure it really matters if i'm fully defining the functions with node refernces anyway


local log_file = assert(io.open("day7.log", "w"))
local _print = print
print = function(...)
    _print(...)
    local args = {...}
    log_file:write(table.concat(args, "\t") .. "\n")
    log_file:flush()
end


local function FromConnection()
    return {
        type = 'from',
        node1= nil, -- a node
        node2 = nil, -- reference node
        x_offset = nil, -- a number
        y_offset = nil, -- a number

        isSolvable = function(self)
            if self.node1:isSolved() or self.node2:isSolved() then
                return true
            else
                return false
            end
        end,
        solve = function(self)
            local node1 = self.node1
            local node2 = self.node2

            if node1:isSolved() then
                -- solve reversed
                node2.x = node1.x - self.x_offset
                node2.y = node1.y - self.y_offset
            elseif node2:isSolved() then
                -- standard case, solve as written
                node1.x = self.x_offset + node2.x
                node1.y = self.y_offset + node2.y
            else
                -- print('From connection is not currently solvable')
                return false
            end
            return true
        end,
        print = function(self, prefix)
            prefix = prefix or ''
            print(prefix .. 'type: ' .. self.type)
            print(prefix .. 'node1: ' .. self.node1.name)
            print(prefix .. 'node2: ' .. self.node2.name)
            print(prefix .. 'x_offset: ' .. self.x_offset)
            print(prefix .. 'y_offset: ' .. self.y_offset)
        end

    }
end

local function BetweenConnection()
    return {
        type = 'between',
        node1 = nil,
        node2 = nil,
        node3 = nil,
        solve = function(self)
            local node1 = self.node1
            local node2 = self.node2
            local node3 = self.node3
            if node2:isSolved() and node3:isSolved() then
                -- standard case, solve as written
                node1.x = (node2.x+node3.x)/2
                node1.y = (node2.y+node3.y)/2
            elseif node1:isSolved() and node3:isSolved() then
                node2.x = (node1.x+node3.x)/2
                node2.y = (node1.y+node3.y)/2
            elseif node1:isSolved() and node2:isSolved() then
                node3.x = (node1.x+node2.x)/2
                node3.y = (node1.y+node2.y)/2
            else
                --print('Between connection is not currently solvable')
                return false
            end
            return true
        end,
        print = function(self)
            print('type: ' .. self.type)
            print('node1: ' .. self.node1.name)
            print('node2: ' .. self.node2.name)
            print('node3: ' .. self.node3.name)
        end,
        isSolvable = function(self)
            local count = 0

            for _, nodeID in ipairs({'node1', 'node2', 'node3'}) do
                if self[nodeID]:isSolved() then
                    count = count +1
                end
            end
            if count >1 then    return true
            else                return false end
        end,
    }
end


-- node registry forward declarations
NODES = {}
local get_node

local function Node() 
    -- x: X coordinate of the node
    -- y: Y coordinate of the node
    -- in_nodes:  a node which depends on the coordinates of this node
    -- out_nodes: nodes which define the coordinates of this node
    -- fnc: calculates this nodes x&y coordinates
    return {
        name='',
        x = nil,
        y = nil,
        connectionList = {},
        -- in_nodes = {},
        -- out_nodes = {},
        fnc = function(x)
            return nil
        end,
        isSolved = function(self)
            if self.x ~= nil and self.y ~=nil then
                return true
            end
            return false
        end,
        
        solve = function(self)
            -- if this node is already solved, we're done
            if self:isSolved() then return end
            local visited = {} -- diary of connections we've attempted to solve
            local visitedIdx = {} -- indexewd for backward traversal, seems unnecessary ?
            local queue = { unpack(self.connectionList) }

            -- print("Starting node: " .. self.name)
            while #queue > 0 do
                local connection = table.remove(queue)
                print('----------------')
                print('Processing: ')
                connection:print()
                print('----------------')
                visited[connection] = true
                table.insert(visitedIdx, connection)

                if connection:isSolvable() then
                    -- print('.. is solvable')
                    -- connection:print()
                    -- local nodes = {'KF', 'VGRHSF','MGMNV'}
                    --
                    -- for _, node in pairs(nodes) do
                    --     print('---')
                    --     get_node(node):print()
                    --     print('---')
                    -- end
                    -- os.exit()
                    connection:solve()

                else
                    -- looks like we get here and add nothing to the queue
                    --
                    -- add all new connections to parse to the queue, at the beginning
                    -- 
                    local nodeList = {'node1', 'node2', 'node3'}
                    for _, nodeID in pairs(nodeList) do
                        if connection.type == 'from' and nodeID == "node3" then
                            -- do nothing, this nodeID will not exist for from types
                        else 
                            -- print('connectiontype: ' .. connection.type .. ' | ' .. nodeID)
                            local node = connection[nodeID]
                            for _, subConnection in ipairs(node.connectionList) do
                                if visited[subConnection] == nil then
                                    table.insert(queue, 1, subConnection)
                                    visited[subConnection] = true --> #TODO this might be redundant? certainly does not hurt though
                                end
                            end
                        end
                    end
                end
            end

            -- backwards traversal to solve all connections
            print('****************')
            for i = #visitedIdx, 1, -1 do
                print('----------------')
                print('Attempting to solve:')
                visitedIdx[i]:print('\t')
                local j= visitedIdx[i]:solve()
                print('Solved: ' .. tostring(j))
                
            end
        end,
        add_ref_edge = function(self, node)
            -- adds node as a out_node of the self, implying that self depends
            -- upon the value of node.
            -- likewise, adds self as an in-node of node
            table.insert(self.out_nodes, node)
            table.insert(node.in_nodes, self)
        end,
        print = function(self)
            print('NodeName:' .. self.name)
            print('x: ' .. tostring(self.x))
            print('y: ' .. tostring(self.y))
            print('solved: ' .. tostring(self:isSolved()))
            print(#self.connectionList .. ' connections:')
            for _, con in ipairs(self.connectionList) do
                print(con:print('\t'))
            end
            -- print('in-nodes:')
            -- for _, n in ipairs(self.in_nodes) do print('\t' .. n.name) end
            -- print('out-nodes:')
            -- for _, n in ipairs(self.out_nodes) do print('\t' .. n.name) end
        end,
        add_connection = function(self, connection)
            -- adds a connection to the connection list of this node and all
            -- associated nodes

            -- #TODO: should I protect against duplicate instructions?
            --          assuming all instructions are unique

            local nodeList = {'node1', 'node2', 'node3'}
            for _, nodeID in ipairs(nodeList) do 
                if nodeID == 'node3' and connection.type == 'from' then
                    -- skip
                else
                    local node = connection[nodeID]
                    table.insert(node.connectionList, connection)
                end
            end
        end
    }
end


function get_node(name)
    local n = {}
    if NODES[name] == nil then
        n = Node()
        n.name = name
        NODES[name] = n
    else
        n = NODES[name]
    end
    return n
end

-- various node function types
-- alll assumed to be of the form
-- function fnc(self) when provided to a node
--- the other refernces nodes should be accessible through self
--------------------------------------------------------------------------------
local function known(node, x, y) 
    node.x = x
    node.y = y
end

local function between(node)
    local node1 = node.out_nodes[1]
    local node2 = node.out_nodes[2]
    node.x = (node1.x + node2.x) / 2
    node.y = (node1.y + node2.y) / 2
end

local function from(node, dx, dy)
    local node1 = node.out_nodes[1]
    if node1.x == nil then
        print('***************')
        node:print()
        print('\n')
        node1:print()
        print('***************')
    end
    node.x = node1.x + dx
    node.y = node1.y + dy
end
--------------------------------------------------------------------------------

local function parseInput(input)
    -- takes puzzle input & creates all of the unique nodes
    -- types of instructions:
    -- 1. is at
    -- 2. is between
    -- 3. (x,y) from

    for line in string.gmatch(input, '[^\n]+') do
        -- print('parsing line: ' .. line)
        -- changing the below line to "get_node" seems to have been a bad change?
        local row = line:gsub("\r$", "") -- remove \r\n
        local name = string.match(row, '[^ ]+')
        if name == nil then
            print('nil name')
            print(row)
            os.exit()
        end
        --print('the name is: [' .. name .. ']')
        local node = get_node(name) --> grabs the first word
        if string.find(row, 'at') then
            -- at has no out nodes, it is fully defined
            local coords = {}
            for x in string.gmatch(row, '%d+') do table.insert(coords, x) end
            node.x = tonumber(coords[1])
            node.y = tonumber(coords[2])
        elseif string.find(row, 'between') then
            -- these references define the ccoordinates of the current node
            -- --> therefore, they are out_nodes
            local ref1 = get_node(string.match(row, 'between ([^ ]+)'))
            local ref2 = get_node(string.match(row, 'and ([^ ]+)'))
            -- node.fnc = function(node)
            --     return between(node)
            -- end
            -- node:add_ref_edge(ref1)
            -- node:add_ref_edge(ref2)
            local con = BetweenConnection()
            con.node1 = node
            con.node2 = ref1
            con.node3 = ref2

            node:add_connection(con)


        elseif string.find(row, 'from') then
            local deltas = {}
            local refNode = get_node(string.reverse(string.match(string.reverse(row), '[^ ]+'))) --> grabs the last word
            for x in string.gmatch(row, '[+-][0-9]+') do table.insert(deltas, x) end
            -- node.fnc = function(node)
            --     return from(node, tonumber(deltas[1]), tonumber(deltas[2]))
            -- end
            -- node:add_ref_edge(refNode)
            local con = FromConnection()
            con.node1 = node
            con.node2 = refNode
            con.x_offset = deltas[1]
            con.y_offset = deltas[2]
            node:add_connection(con)
        else
            print('INVALID NODE DEFINITION')
            os.exit()
        end

    end
end

----------------------------------
---PART 1
-- puzzle_input = [[
-- A is at 10606,13707
-- B is +17,-161 from A
-- C is -91,+60 from D
-- E is at 10379,13888
-- G is +0,-0 from H
-- SHOVEL is between F and C
-- F is at 9960,13817
-- D is between E and B
-- ]]


-- better test input which shows the blocks which must be solved (from & between
--  reorientation)
puzzle_input = [[
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
X is +0,-0 from ONE
TWO is +0,-0 from ONE
THREE is between TWO and FOUR
FIVE is +0,-0 from THREE
FIVE is +0,-0 from SIX
SIX is at 69,420
FOUR is at 69,420
]]

-- i don't understand what edge case I'm missing
puzzle_input = [[
X is +0,-0 from ONE
TWO is +0,-0 from ONE
THREE is +0,-0 from TWO
THREE is +0,-0 from FOUR
FOUR is +0,-0 from FIVE
FOUR is +0,-0 from SIX
SIX is at 69,4200
SIX is between SEVEN and EIGHT
SEVEN is +0,-0 from NINE
TEN is +0,-0 from EIGHT
]]




--comment out to use sample
-- local file, err = io.open('day7.txt')
-- local puzzle_input= file:read("*a")
-- file:close()
--
parseInput(puzzle_input)
n = get_node("X")
n:solve()
n:print()

-- n = get_node("SHOVEL")
-- n:solve()
-- n:print()
--> part 1 answer : 17803,19883
--> part 2
--[[
--breaks assumption about node strucutre. drilling DOWN does not need to give a solution
--my solution path no longer works because they become coupled in a way that a single
-- connection node is insufficient to define a point.
--]]
-- print('============')
-- x = get_node("X")
-- x:solve()
-- x:print()
