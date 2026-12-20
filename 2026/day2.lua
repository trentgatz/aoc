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

position = 0
maxiters = #sequence +2
maxitersouter = 100




for instruction in string.gmatch(instruction_list, '.') do
    -- each instruction must at minimum result in 1 step forward
    position = position + 1
    itersouter =1 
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

-- part 1
print(position) -- 3930



-- part 2 modification
-- rearrange the colors in the instruction set such that the robot moves as fast as posible
--
instruction_list = 'vrvbvg' -- should be moved to rvvvbg, final answer 33
                            -- i.e. always pick the answer closest to what we're currently standing on
