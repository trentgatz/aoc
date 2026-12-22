data = {
    [1] = true,
    [5] = true,
    [100] = true
}

-- NOPE
-- for i = 1, #data-1 do
--     print(data[i])
-- end

--          iteratte, list, stepsize, start point
for k, _ in next, data, 1, #data-1 do
    print(k)
end

-- this won't do all of them
for k, _ in ipairs(data) do
    print(k)
end


-- this will do all, but acan't skip one
for k, _ in pairs(data) do
    print(k)
end


for a = 5, 10 do print(a) end
