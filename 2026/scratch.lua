
local function Tree(v,c)
    local node = {
        char=v,
        active = true, -- was the branch deemed NOT a solution
        parent=nil,
        children = c or {},
        depth = 0
    }

    for _, child in ipairs(node.children) do
        child.parent = node
    end
    return node
end


local function add_list_of_children(parent)
    local list = {'r', 'o', 'y', 'g', 'b', 'v'}
    for _, v in ipairs(list) do
        local child = Tree()
        table.insert(parent.children, child)
        child.parent = parent
        child.char = parent.char .. v
        child.depth = parent.depth+1
    end
end
-- =============================================================================

local function process_barcode(barcode)
    local t = Tree('')
    local queue = {t}

    while #queue > 0 do
        local node = table.remove(queue,1) -- first in, first out
        add_list_of_children(node, possible_instructions)
        local children = node.children

        for _, child in ipairs(children) do 
            -- idk how to walk from tree head to node? just gonna store the whole path in each node w/e
            -- could build the string backwards? #TODO --> future improvement if I ever figure this otu
            -- do processing to see if this is a good fit
            -- set the 
            local score = instruction_set_score(child.char, barcode)
            if score == string.len(barcode) then
                print('SOLUTION FOUND') 
                return child.char
            elseif score < child.depth then
                child.active = false
            else
                table.insert(queue, child)
            end
        end
    end
end
