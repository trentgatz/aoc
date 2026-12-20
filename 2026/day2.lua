-- day 2
--[[
For each instruction in the instruction list, need to count how MANY waypoints
we have traversed to get the distance. result is the final distance traveled

we start on R. if the next instruction is R, we must go to a NEW R. we do not stay
in the current position
- each instruction must result in at least 1 step forward



--]]


-- instruction_list = {"r", "o", "y", "g", "b", "v"}
instruction_list = 'yyyyrooroogoyorgvgggvryrrrgoggrrgrrgvrgryrgyryvgyoyyvvooggoryyvvgggvyyyyyrgvroyorrrggrrryrggrygrrorgrggrgrvgrvyvogyrrvvoyrorgyrryrooroogyvrvogvrvryvyvroroorggoyoyoygrvyvrvgyggoggrgyoggyooyryvvygyovorrryvyygyvggrggrrgyggvvrrrgrgyyrogyvovgrrrrggrggoyyrgryrrgrrryyygvrgvvovovyyovrgyoyrrvrgrvrrrrrrorgyrvvrggryrryvgvrgyrvgrvoyovyvgrorrygrrvrovgyrvorovvggyrgovyryvryyyyrrgovrygovvgorvgoryrrygooygvgyrgyvgryyovrryyrvooogrrgygogyrvyvrrgrvrgvrrgrgryyyyroyrvvvorggovyyyrorrvgygggrvryyyoyrggrrrvrgvroyggrrgvororyryooroygyroovyyrvyvyyrrgvvggoyrooyogoyyoyrryrorrrgrgvgvgyogvgorvrvyrgooyyoyyrgyyygrvryrrvgvrrggyvrrvrvgoyyyvgoyvoyryyovrryyyovvvygoggvoygyoovoyoyyovrgrrvrgggrygggvyvvygvgrgvgroygyoyyrrorrroroyoygvvgrrgoyyryvvgyvrovgrogyvryrovovvyorgygvyrvvgryygyygoygryroryyrgovyvvvgroggrygyryyyyygygyyvyorgryyrvggrorgyvoggyrgrrrggyovgvvgyyyyogyroygygvryyrygyrovrryooovygvgryrgrroyyrggvggrgrgvgryroyvgoyvrgyroyygyggrryygrorygrgyorvgoogyyvgggrvrrrrrvvygvryyrryggryogyyrygygyvoyvvvvoggoggryryyrvyrygrorrryyrrrogggyyogyrgvyyryyvryryrryyvgrgvvovorrrgyrgygrvygryyrorvgoryrovyrgryrooorrygvgyggr'

sequence = {"r", "o", "y", "g", "b", "v"}


-- traverse a string char by char
    -- a = "vbgyor"
    -- for b in string.gmatch(a, '.') do print(b) end

function process_instruction_set(instruction_set)
    local position = 0
    local maxiters = #sequence +2
    local maxitersouter = 100
    for instruction in string.gmatch(instruction_set, '.') do
        -- each instruction must at minimum result in 1 step forward
        position = position + 1
        local itersouter =1 
        while true do
            local iters = 1
            waypoint = sequence[(position % #sequence)+1]
            -- print("Instruction: " .. tostring(instruction) .. " | Waypoint: " .. tostring(waypoint))
            -- instruction satisfied
            if waypoint == instruction then
                -- print('    instruction satisfied')
                break
            end
            -- print('Enter to continue...')
            -- io.read()
            position = position + 1
            iters = iters +1
            if iters > maxiters then print("too may iters") break end
        end
        itersouter = itersouter+1
        if itersouter > maxitersouter then print("outer broke") break end
    end
    return position
end

-- part 1
print('PART 1')
print(process_instruction_set(instruction_list)) -- 3930



-- part 2 modification
-- rearrange the colors in the instruction set such that the robot moves as fast as posible
--
-- instruction_list = 'vrvbvg' -- should be moved to rvvvbg, final answer 33
--                             -- i.e. always pick the answer closest to what we're currently standing on
-- instruction_list = 'roygbvroygbvroygbv'
--
-- step 1, reorganize inputs, step 2, run through the program
-- 1. reuse code from day 1 to get all unqiue counts of instructions
-- 2. arrange them in reverse sequence order:
--      -- r,v,o,y,g,b,v
--      -- not really even worth importing tho as this is easier. we already know the possibilities
--

function arrange_instructions_set(instruction_set)
    -- intentionally made in reverse order
    instruction_counts = {
        r=0,
        v=0,
        b=0,
        g=0,
        y=0,
        o=0
    }

    for instruction in string.gmatch(instruction_set, '.') do
        instruction_counts[instruction] = instruction_counts[instruction] + 1
    end

    -- order of above k,v pairs not certain. this table order is
    key_order = {'r','v','b','g', 'y', 'o'}
    long_instructions = ''

    for _, k in ipairs(key_order) do 
        long_instructions = long_instructions .. string.rep(k,instruction_counts[k])
    end
    return long_instructions
end      



-- ANSWER 6433
print('PART 2')
print(process_instruction_set(arrange_instructions_set(instruction_list)))


