-- day 4
--
--
-- valid entries roygbv?
--  ? can be anything, doesn't matter
--
-- want to provide shortest repeating sequence which can recreate the instruction
-- ?rv
-- answer: vr
--  ? rv
-- (v)rv
-- question marks don't need to match
--
-- OK if it spills over on the end 
-- solution: ovyvo
-- o ?  ? v ?  ?  ? y
-- o(v)(y)v(o)(o)(v)y
--
-- final answer is sume of all instructions required to recreate all codes
-- 
--
--
-- BFS of the possible tree? eliminating tree branches early as possible
-- how to build this "tree"
-- table copying { table.unpack() }
--
-- problem is a single instruction will fail everytime (non-trivial)
-- need an associated "score" with each (how far did it make it?)
-- process branches with good scores first?
-- how to know when a branch is certainly "dead"?
-- might be better to start with a deeper branch?
-- should be possible to "a solution" relatively cheaply (assume we need the whole string)
--
--
-- instead of an "all" instruction set, use the unqiue values of the code
-- to populate what "could" the answer be
-- could be some smart pruning where
-- "if a letter is not in the upstream branch (but in the solution)
--
--could do bfs style search where "success" means you must achieve at LEAST as many
--digits as your instruction set:
--
--barcode: royroyg
-- r --> valid
-- ro --> valid
-- roy --> valid (+ more)
-- royr --> valid
-- rogy
--
-- stop as soon as a solution "beats" the problem. 
-- each potential solution will always be the "lowest" possible cost
-- search space can still be limited by only chars in the barcode
-- doing some sort of "uniqiue"? functikjon might be quite expensive?
--  they'll all fail soon enough,just ignore


data =[[
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
]]


wildcard = "?"
DEBUG = false 

tbl = {data = {1,2,3}}
tbl.view = function(self)
    for _, v in ipairs(self.data) do print(v) end
end


tbl:view()



function process_barcode(barcode)
    target_score = string.len(barcode)
    -- initialize solution tree
    solution_tree = {}
    solution_tree.view = function(self)
        for i, solution in ipairs(self) do
            print('=================')
            print('Solution #: ' .. i)
            print('Solution  : ' .. solution.path)
            print('Score     : ' .. tostring(solution.score))
            print('=================')
        end
    end
    possible_instructions = {'r', 'o', 'y', 'g', 'b', 'v'}
    depth = 1
    if DEBUG then print('DEPTH 1') end
    for _, instruction in ipairs(possible_instructions) do
        -- print('\tprocessing instruction: ' .. instruction)
        score = instruction_set_score(instruction, barcode)
        if DEBUG then print('\tSolution ' .. tostring(instruction) .. ' | score: ' .. tostring(score)) end
        if score >=depth then
            table.insert(solution_tree, { path=instruction, score=score})
        end
    end

    print('depth 1')
    print('-----------')
    solution_tree:view()
    print('-----------')


    -- =============================
    -- don't understand how any of these solutions could end up being longer than depth
    -- ?? at a given depth, the solutions are continuing to grow in length
    -- at each DEPTH, all 6 letters are being added to solution.path
    -- ==============================
    -- the solution loop
    while true do
        depth = depth + 1
        if depth > target_score then 
            print('NO SOLUTION FOUND')
            return nil
        end
        print('Starting Depth: ' .. depth)
        solution_tree:view()

        -- process queue
        -- pack vs table.unpack? not sure why table.unpack not always working, may be version dependent
        queue = { unpack(possible_instructions) }
        while #queue > 0 do
            node = table.remove(queue) -- a single letter
            -- print('processing node: ' .. node .. ' | queue length: ' .. #queue)

            -- think the issue might be modifying "solution" 
            -- use index instead?
            for i, _ in ipairs(solution_tree) do
                -- I have verified that this DOES modify the solution tree
                -- i think the issue is that I need to do a queue PER solution
                -- NOT a full pass of the tree per the queue. invert the loops
                local solution = solution_tree[i]
                solution.path = solution.path .. node
                solution.score = instruction_set_score(solution.path, barcode)

                if DEBUG then
                    -- print('--')
                    print('\tSolution: ' .. tostring(solution.path) .. ' | score: ' .. tostring(solution.score))
                    -- print('\tSolution: ' .. tostring(solution_tree[i].path) .. ' | score: ' .. tostring(solution_tree[i].score))
                    -- print('--')
                end

                -- bad solution (drop from tree)
                if solution.score < depth then
                    solution.score = nil     
                end
                -- final solution, end here
                if solution.score == target_score then
                    solution.cost = string.len(solution.path)
                    return solution
                end

            end
            --
            -- --> don't want to traverse this withing the solution tree queue?
            -- prune invalid solutions from tree
            print('pruning tree')
            print('length of tree: ' .. #solution_tree)
            for i = #solution_tree, 1, -1 do
                if solution_tree[i].score == nil then
                    print('\tpurning solution: ' .. i )
                    table.remove(solution_tree[i])
                end
            end

            solution_tree:view()

        end
    end
end

function instruction_set_score(instruction_set, barcode)
    -- can this instruction set recreate this barcode
    i = 1
    for digit in string.gmatch(barcode, '.') do
        -- if instruction_set is empty, instruction == nil, OK
        pos = ((i-1) % #instruction_set)+1
        instruction = string.sub(instruction_set, pos,pos)
        if DEBUG then

            print('solution: ' .. tostring(instruction) .. ' | barcode: ' .. digit)
        end
        if (digit ~= instruction) and (digit ~= wildcard) then
            return i-1
        end
        i=i+1
    end

    return i-1 
end

function is_valid_instruction_set(instruction_set, barcode)
    score = instruction_set_score(instruction_set, barcode)
    if score == string.len(barcode) then return true else return false end
end




barcode = 'o??v???y'
instruction_set = {'o', 'v', 'y', 'v', 'o'}
instruction_set = 'ovyvo'
-- print(string.sub(instruction_set, 6,6))
-- print(is_valid_instruction_set(instruction_set, barcode))

sol= process_barcode(barcode)
print('the cost:')
print(sol.cost)
print('the solution')
print(sol.path)


