-- day 5
--[[
Regular button press <>
- append to number

*<>
multiply current number by input

/<>
Divide curret number by input, rounded down

[A->B] 
replaces all instances of A with B
    if screen had: AAAABBB
    would become:  BBBBBBB

[oct]
replace displayed value with the digits of its "octal" representation
    - base 8 [0-255] ?
    print(2^8)


    this will convert us from base 10 to base 8 "%o" --> format as octal
    print(string.format("%o", 9))
[bksp]
removes rightmost digit.
if no digits remain, value becomes zero


part 1
=====
sum of all unique numbers reachable in at most 3 button presses (1) button press counts as well
screen begins at zero
? questions?
    - it is unclear what digits we have available. only 9?
    - all digits 0->9
    - my assumption that a single number is a single button press
    -   therefore, this could really be any of 10 possibilities
    -   it is representing 10 buttons

other observations:
    - modifier buttons which take a digit input could as a single button press
    - [*9] is ONE button


    - my microwave does not have all possible buttons, only a subset of a few?
    --> only 9 possible buttons
    possiblities then become:

    1 + 9 + 9^2 + 9^3 = 820 ... seem very low?

brute force approach:
    how many possible combinations:
    6 functions
        how many take a digit (and are therefore 10 unique possibilities) ?
        - digit
        - multiply
        - divide
        - replace
        4 of 6

    on a given button press, there are:
        4*10 + 2*6 = 52 possibilities (deck of cards, is that a coincidence?)
    
    with 3 buttons, that is 52^3 = 140608 combinations to check (if all buttons pressed)
    We can do all combinations of 0 to 3 buttons pressed:

    1 + 52 + 52^2 + 52^3 = 143365
    --> still not looking that bad for a brute force approach, ... yet



Part 2 guesses:
    - I think that part 2 will dramatically increase the number of combinations
        such that a brute force approach will not be possible
    - will probably need a way to identify combinations of button pressres which
        generate duplicate numbers

    Things we could potentially pair down:
    1. octal does nothing if current digit is [0-7]
    2. backspace does nothing if current digit is 0
    3. * does nothing if current digit is zero
    4. * does nothing is subsequent digit is 1
    5. / does nothing if A == screen
    6. / is equivalent for all values of screen that would get rounded down
            due to floor operation
    7. / does nothing if screen = 0
    8. replace does nothing if pressed repeatedly (only first operation can be meaningful)
    9. replace does nothing if all digits are already the same



PART 2 NEW INFORMATION:
    1. IF a button would make a number exceed 9999, it does nothing
    2. mis read the question for part 2.... you may have ANY number of button presses
    ---> 
--]]

-- the functions
local function append(screen, x)

    if string.len(screen) == 1 and screen == '0' then
        return x
    end

    return screen .. x
end

local function multiply(screen, x)
    return tostring(tonumber(screen) * tonumber(x))
end

local function divide(screen, x)
    return tostring(math.floor(tonumber(screen) / tonumber(x)))
end

local function replace(screen, old, new)
    local out = string.gsub(screen, old, new)
    return out
end

local function octal(screen)
    return string.format('%o', screen)
end

local function bksp(screen)
    screen = string.sub(screen, 1, #screen-1)
    if #screen == 0 then
        screen = '0'
    end
    return screen
end

local function button2function(button)
    -- convert all string inputs to functions
    -- all returned button functions will have a single input, the current
    --  screen value
    if button == 'bksp' then
        return bksp
    elseif button == 'oct' then
        return octal
    elseif string.sub(button,1,1) == "*" then
        return function(x)
            return multiply(x, string.sub(button, 2,2))
        end
    elseif string.sub(button,1,1) == "/" then
        return function(x)
            return divide(x,string.sub(button, 2,2))
        end
    elseif string.sub(button,2,3) == "->" then
        return function(x)
            return replace(x, string.sub(button,1,1), string.sub(button,4,4))
        end
    else -- simply a digit input, call append
        return function(x)
            return append(x, button)
        end
    end
end

local function input2functions(puzzle_input)
    -- convert input to a list of buttons (function list)
    local i = 0
    local startIdx = nil
    local endIdx = nil
    local buttons = {}
    for char in string.gmatch(puzzle_input, '.') do
        i = i +1
        if char == '[' then
            startIdx = i
        end
        if char == ']' then
            endIdx = i
            -- and need to clear these indicies
        end

        if startIdx ~= nil and endIdx ~= nil then
            table.insert(buttons, button2function(string.sub(puzzle_input,startIdx+1, endIdx-1)))
        end

        -- reset markers
        if endIdx ~= nil then
            startIdx = nil
            endIdx = nil
        end
    end

    return buttons
end

all_results = {}
unique_results = {}

function Tree()
    return {
        fnc = function(x)
            return '0'
        end,
        parent = nil,
        children = {},
        name = '',
        result = nil, -- save off result so future calls don't have to re-calculate
        add_child = function(self, child)
            table.insert(self.children, child)
            child.parent = self
        end,
        execute = function(self)
            -- build up button sequence
            local button_sequence = {}
            local node = self

            while node.result == nil do 
                if node.parent == nil and node.result == nil then
                    node:set_result(node.fnc())
                elseif node.result == nil and node.parent.result == nil then
                    node.parent:execute()
                elseif node.result == nil and node.parent.result ~= nil then
                    node:set_result(node.fnc(node.parent.result))
                else
                    print('this should not be possible')
                end
            end
            return node.result
        end,
        add_layer = function(self, buttons)
            for _, button in pairs(buttons) do
                child = Tree()
                child.fnc = button
                self:add_child(child)
            end
        end,
        set_result = function(self, result)
            -- upon setting own result, update the global table of all results
            -- 4 digit protection, day 2
            if string.len(result) > 3 then
                self.result = self.parent.result
            else
                self.result = result
            end
            table.insert(all_results, result)
            -- will already be true if seen before, no big deal
            --print('the result is : ' .. result)
            unique_results[result] = true
        end
    }
end


-- process numbers to only unique values
puzzle_input = "[*5] [6] [0->9] [/3] [1->9] [bksp] [oct] [*6] [7]"
--puzzle_input= "[9] [*9] [/2] [1->9] [oct] [bksp]"


buttons = input2functions(puzzle_input)



-- BUILD out and execute tree
local function part1(buttons)
    t = Tree()
    t:add_layer(buttons) -- depth = 1
    for _, node in pairs(t.children) do
        node:add_layer(buttons) -- depth == 2
        for _, sub_node in pairs(node.children) do
            sub_node:add_layer(buttons) -- depth == 3
            for _, deepest_node in pairs(sub_node.children) do
                deepest_node:add_layer(buttons) -- depth == 4
                for _, last in pairs(deepest_node.children) do
                    last:execute()
                end
            end
        end
    end
end

-- function Graph()
--     return {
--         value = '0',
--         fnc = nil,
--
--
--     }
-- end
--part 2
local function part2(buttons)
    -- find all possbile answers

    --start with a single node
    -- t = Tree()
    -- t:execute()
    --
    -- node_queue = { t }
    node_queue = {"0"}
    visited = {} -- unique numbers seen
    seen = {}
    seen["0"] = true
    -- for each NUMBER I see, need to try all buttons
    -- I made a tree for part1, but part 2 is more of a graph
    -- maybe even simpler?
    -- will need to remember that a given number has been seen?

    while #node_queue > 0 do
        node = table.remove(node_queue)
        fnc_queue = { unpack(buttons) }

        while #fnc_queue > 0 do
            fnc = table.remove(fnc_queue)
            output = fnc(node)

            if string.len(output) > 4 then
                output = node
            end

            seen[output] = true
            if visited[output] == nil then
                table.insert(node_queue, output)
            end
        end
        visited[node] = true
    end

    -- puzzle output
    local sum = 0
    i = 0
    for x, _ in pairs(seen) do
        i = i+1
        sum = sum + x
    end
    print('total numbers seen: ' .. i )
    return sum
end

print('part2 answer')
print(part2(buttons))


--
-- -- View results
-- count = 0
-- for _ in pairs(unique_results) do count = count+1 end
-- print('part 1: ' .. count .. ' unique answers')
-- -- print(' all answers:')
-- -- for _, x in pairs(all_results) do print(x) end
-- count = 0
-- for _, x in pairs(all_results) do count=count+1 end
-- print('total answeers: ' .. count)
-- -- for part 1, total answers = 
-- -- 1+9+9^2+9^3 = 820
-- -- for part 2, infinite number of "all_results"
-- -- --> can press any arbitrary sequence of the buttons
--
-- part1=0
-- for k, _ in pairs(unique_results) do part1 = part1+tonumber(k) end
-- print('Part 1: ' .. part1) -- 23,691
-- print('Part 2: ' .. part1) -- 762,598 --> answer TOO low (457 unique results)
--
--
-- -- with ANY number of button presses, need to find a way to detect cycles in the reuslts?
-- --
-- --
-- -- do we start with the list of all numbers (0--> 9999) and try to recreate them?)
--
