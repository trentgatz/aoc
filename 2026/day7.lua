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
        in_nodes = {},
        out_nodes = {},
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
            -- this should keep looking deeper and deeper until it finds solved nodes to reference & resolve the current node's position
            -- if out_nodes is empty, or solved, we're done

            -- no out_nodes implies the current node's position must be known
            if #self.out_nodes == 0 then
                self:fnc() --> sets x & y values for node
            else
                -- in the case where we have out nodes, we need to perform a depth first queue
                -- first in, last out, until we find a definition for point which
                -- can be used to solved for the start node's position
                --
            end

            a = {1,2,3,4,5,6}
            table.remove(a)
            print(a[#a])
            local queue = {}
            queue = { unpack(self.out_nodes) }
            while #queue > 0 do
                local node = table.remove(queue) -- last in, first out
                
                if #node.out_nodes == 0 then
                    -- DONE? 
                    node:fnc()
                end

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
            print('in-nodes:')
            for _, n in ipairs(self.in_nodes) do print('\t' .. n.name) end
            print('out-nodes:')
            for _, n in ipairs(self.out_nodes) do print('\t' .. n.name) end
        end
    }
end


-- node registry
NODES = {}
local function get_node(name)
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
    local node1 = node.in_nodes[1]
    local node2 = node.in_nodes[2]
    node.x = (node1.x + node2.x) / 2
    node.y = (node1.y + node2.y) / 2
end

local function from(node, dx, dy)
    local node1 = node.in_nodes[1]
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

    for row in string.gmatch(input, '[^\n]+') do
        -- changing the below line to "get_node" seems to have been a bad change?
        local name = string.match(row, '[^ ]+')
        if name == nil then
            print('nil name')
            print(row)
            os.exit()
        end
        print('the name is: [' .. name .. ']')
        local node = get_node(name) --> grabs the first word
        if string.find(row, 'at') then
            -- at has no out nodes, it is fully defined
            local coords = {}
            for x in string.gmatch(row, '%d+') do table.insert(coords, x) end
            node.fnc = function(node)
                return known(node, tonumber(coords[1]), tonumber(coords[2]))
            end
            node:fnc() --> execute so node is known

        elseif string.find(row, 'between') then
            -- these references define the ccoordinates of the current node
            -- --> therefore, they are out_nodes
            local ref1 = get_node(string.match(row, 'between ([^ ]+)'))
            local ref2 = get_node(string.match(row, 'and ([^ ]+)'))
            node.fnc = function(node)
                return between(node)
            end
            node:add_ref_edge(ref1)
            node:add_ref_edge(ref2)
            
        elseif string.find(row, 'from') then
            local deltas = {}
            local refNode = get_node(string.reverse(string.match(string.reverse(row), '[^ ]+'))) --> grabs the last word
            for x in string.gmatch(row, '[+-][0-9]+') do table.insert(deltas, x) end
            node.fnc = function(node)
                return from(node, tonumber(deltas[1]), tonumber(deltas[2]))
            end
            node:add_ref_edge(refNode)
        else
            print('INVALID NODE DEFINITION')
            os.exit()
        end

    end
end



----------------------------------
---PART 1
puzzle_input = [[
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
]]

parseInput(puzzle_input)

get_node('SHOVEL'):print()
print('\n')
get_node('F'):print()
print('\n')
get_node('D'):print()

