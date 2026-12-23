local parts = {} for i = 1, 1000000 do parts[#parts + 1] = "k" .. (i % 1000) end local s = table.concat(parts, ",") local count = {}
for w in s:gmatch("%w+") do count[w] = (count[w] or 0) + 1 end local n = 0 for k, v in pairs(count) do n = n + v end print(#s, n, (s:gsub("k1", "x")):sub(1, 20))
