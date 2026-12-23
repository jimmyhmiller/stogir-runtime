local function counter(step) local n = 0 return function() n = n + step return n end end
local total = 0 for i = 1, 2000000 do local c = counter(i % 7) for j = 1, 10 do total = total + c() end end print(total)
