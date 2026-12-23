local keep = {} for i = 1, 4000 do local t = {i, tostring(i), {i}} if i % 200 == 0 then keep[#keep + 1] = t end end
local s = 0 for _, t in ipairs(keep) do s = s + t[1] + #t[2] + t[3][1] end print(#keep, s) collectgarbage() print(collectgarbage("count") > 0)
local function list(n) local l = nil for i = 1, n do l = {next = l, v = i} end return l end local l, c = list(1500), 0 while l do c = c + l.v l = l.next end print(c)
local cache = {} for r = 1, 5 do for i = 1, 200 do cache["k" .. i] = function() return i + r end end end print(cache.k200())
