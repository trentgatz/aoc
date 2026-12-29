-- day8
-- required total string length will be start + length

-- sample puzzle input
seed = 'abcde'
start = 60
len = 8

-- actual input
-- seed = 'grbnkwpq'
-- start = 1349
-- len = 16


--start = start + 100000000000000
N = 1
str = seed

while string.len(str) < start+len do
    print(str)
    str = str .. string.reverse(string.sub(str, N, N-1+N))
    N = N+1
    io.read()
end

print(N)
print('Part 1: ' .. string.sub(str, start, start+len-1))
--> answer: krbknbpwkngqpwkr

-- part 2
-- what is the rate that the password will grow at ?
-- 5
-- 5+1
-- 5+1+2
-- 5+1+2+3
--
-- in lua 1 string char == 1 byte
-- 100000000000000 bytes /1e9 == 100000GB to store the final string.... obviously impossible
-- can delete everything before position N each cycle, just need to remember what the first char should be
-- what value would N even be here? could still be a massive amount of memory
-- 
-- if it were required to do all the iterations, it would required:
-- n^2 -n - 1e15 =0 iterations
-- n = 4.5E7
-- this would be to create the whole string. only need to create the to be reversed letters
--
start = start +   100000000000000


