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
    -- in_nodes: nodes which depend on the coordinates of this node
    -- out_nodes: nodes which define the coordinates of this node
    -- fnc: calculates this nodes x&y coordinates
    return {
        name='',
        x = nil,
        y = nil,
        in_nodes = {},
        out_nodes = {},
        fnc = function(self)
        end,
        isSolved = function(self)
            if self.x ~= nil and self.y ~=nil then
                return true
            end
        end,
        
        solve = function()
            -- this should keep looking deeper and deeper until it finds solved nodes to reference & resolve the current node's position
        end
    }
end

-- various node function types
--------------------------------------------------------------------------------
local function known(self, x, y)
    self.x = x
    self.y = y
end

local function between(self, node1, node2)
    local ref1 = get_node(node1)
    local ref2 = get_node(node2)
    self.x = (node1.x + node2.x) / 2
    self.y = (node1.y + node2.y) / 2
end

local function from(self, dx, dy, ref_name)

    local node = get_node(ref_name)
    self.x = node.x + dx
    self.y = node.y + dy
end
--------------------------------------------------------------------------------


local function parseInput(input)
    -- takes puzzle input & creates all of the unique nodes
    -- types of instructions:
    -- 1. is at
    -- 2. is between
    -- 3. (x,y) from

    for row in string.gmatch(input, '[^\n]+') do
        local node = Node()
        node.name = string.match(row, '[^ ]+') --> grabs the first word
        if string.find(row, 'at') then
            local coords = {}
            for x in string.gmatch(row, '%d+') do table.insert(coords) end
            node.fnc = function()
                return known(node, tonumber(coords[1]), tonumber(coords[2]))
            end

        elseif string.find(row, 'between') then
            local ref1 = string.match(row, 'between ([^ ]+)')
            local ref2 = string.match(row, 'and ([^ ]+)')
            node.fnc = function()
                return between(node, ref1, ref2)
            end
        elseif string.find(row, 'from') then
            local deltas = {}
            local refNode = string.reverse(string.match(string.reverse(row), '[^ ]+')) --> grabs the last word
            for x in string.gmatch(row, '[+-][0-9]+') do table.insert(deltas) end
            node.fnc = from(node, tonumber(deltas[1]), tonumber(deltas[2]), refNode)

        else
            print('INVALID NODE DEFINITION')
            os.exit()
        end

        set_node(node)
    end
end

-- node registry
NODES = {}
local function get_node(name)
    local n = {}
    if NODES[name] == nil then
        n = Node()
        NODES[name] = n
    else
        n = NODES[name]
    end
    return n
end
local function set_node(node)
    if NODES[node.name] == nil then
        NODES[node.name] = node
    else
        print("ATTEMPTED TO ADD DUPLICATE NODE")
        print(node.name)
        os.exit()
    end
end
