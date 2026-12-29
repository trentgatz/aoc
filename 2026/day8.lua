-- day8
-- required total string length will be start + length



_debug = false
-- sample puzzle input
-- seed = 'abcde'
-- start = 60
-- len = 8



-- actual input
seed = 'grbnkwpq'
start = 1349
len = 16


local function getExpansionNum(idx)
    -- for a given index, reduce to the expansion number which creates it
    --
    -- equation:
    -- len(seed) + n(n+1)/2 = idx
    -- n^2 +n - (idx-len(seed))*2 = 0
    --
    -- simplifying with quadratic formula, always round UP
    -- n = (-1 + sqrt(1 +4*(idx-len(seed))*2))/2
    --
    
    return math.ceil((-1 + math.sqrt(1 +4*(idx-string.len(seed))*2))/2)
end

local function appendIdxMap(idxMap, n)
    -- for a given expansion number, populate replacements in the idxMap
    idxMap = {}
    local smallIdx= {}

    -- the large numbers we want to replace
    local L = string.len(seed) + n*(n+1)/2
    local bigIdx = {}
    
    for i = 0,(n-1) do
        table.insert(smallIdx, n+i)
        table.insert(bigIdx, L+i-n+1)
    end
    table.sort(smallIdx, function(a,b) return a>b end)

    for i, _ in ipairs(smallIdx) do
        idxMap[bigIdx[i]] = smallIdx[i]
    end

    --for k, v in pairs(idxMap) do print(k .. ' | ' .. v) end
    return idxMap

end

local function max(tbl)
    local ret = 0
    for _, v in ipairs(tbl) do
        ret = math.max(ret, v)
    end
    return ret
end

local function reduceExpansionIdx(tbl)
    -- reduce all indicies until they're below the threshold
    local idxMap = {} -- save off determined mappings for reuse
                      -- of the form idxMap[6] = 1 --> input the current value, returns the reduced value

    local maxIdx = max(tbl)
    local iters = 1
    while maxIdx> string.len(seed) do
        if _debug then
            for _, v in ipairs(tbl) do io.write(string.format('%-3d', v)) end
            io.write('\n')
            io.write('IDX MAP:\n')
            for k, v in pairs(idxMap) do print(k .. ' --> ' .. v) end
            io.read()
        end
        local n = getExpansionNum(maxIdx)
        idxMap = appendIdxMap(idxMap, n)
        for i, v in ipairs(tbl) do
            if idxMap[v] ~=nil then
                tbl[i] = idxMap[v]
            end
        end
        maxIdx = max(tbl)
        iters = iters+1
        if iters > 10000 then print('inf loop') os.exit() end
    end
    return tbl
end

local function replaceIdx(idxList)
    -- replace table of indicies with a string of associated chars
    local str = ''
    
    for _, idx in ipairs(idxList) do
        str = str .. string.sub(seed,idx,idx)
    end
    return str
end


local function tblToString(tbl)
    local str = ''
    for _, v in ipairs(tbl) do
        str = str .. string.sub(seed,v,v)
    end
    return str
end

local function makeTbl()
    local tbl = {}
    for i = start,start+len-1 do
        table.insert(tbl, i)
    end
    return tbl
end


-- Part 1
print('Seed: ' .. seed)
print('Start: ' .. start)
print('Length: ' .. len)

print('Part 1: ' .. tblToString(reduceExpansionIdx(makeTbl())))
start = 100000000000000 + start
print('Seed: ' .. seed)
print('Start: ' .. start)
print('Length: ' .. len)
print('Part 2: ' .. tblToString(reduceExpansionIdx(makeTbl())))
-- works, but it's incredibly slow ?
