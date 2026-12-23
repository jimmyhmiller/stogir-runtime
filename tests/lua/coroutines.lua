local function gen(n) return coroutine.wrap(function() for i = 1, n do coroutine.yield(i, i * i) end end) end
for a, b in gen(4) do io.write(a, ":", b, " ") end print()
local co = coroutine.create(function(a, ...) print("in", a, ...) local b, c = coroutine.yield("y1") print("got", b, c) print("got", coroutine.yield()) return "end", 1 end)
print(coroutine.status(co)) print(coroutine.resume(co, 1, 2, 3)) print(coroutine.status(co)) print(coroutine.resume(co, "b", "c")) print(coroutine.resume(co)) print(coroutine.status(co)) print(coroutine.resume(co))
local bad = coroutine.create(function() error("inside") end) print(coroutine.resume(bad)) print(coroutine.status(bad))
bad = coroutine.create(function() error({}) end) print(type(select(2, coroutine.resume(bad))))
local outer outer = coroutine.create(function() local inner = coroutine.create(function() print(coroutine.status(outer)) coroutine.yield(1) end) print(coroutine.resume(inner)) print(coroutine.status(inner), coroutine.status(outer)) coroutine.yield(2) end)
print(coroutine.resume(outer)) print(coroutine.running()) print(coroutine.resume(coroutine.create(function() return coroutine.running() ~= nil end)))
print(pcall(coroutine.wrap(function() error("w", 0) end))) print(coroutine.resume(coroutine.create(function() return pcall(error, "p") end)))
-- a producer, a filter and a consumer
local function producer() return coroutine.create(function() for _, x in ipairs{"a", "b", "c"} do coroutine.yield(x) end end) end
local function filter(p) return coroutine.create(function() local n = 1 while true do local _, x = coroutine.resume(p) if not x then return nil end coroutine.yield(n .. x) n = n + 1 end end) end
local f = filter(producer()) while true do local _, x = coroutine.resume(f) if not x then break end io.write(x, " ") end print()
local function perms(a, n) n = n or #a if n <= 1 then coroutine.yield(a) else for i = 1, n do a[n], a[i] = a[i], a[n] perms(a, n - 1) a[n], a[i] = a[i], a[n] end end end
for p in coroutine.wrap(function() perms{1, 2, 3} end) do print(table.concat(p, " ")) end
local all = {} for i = 1, 200 do all[i] = coroutine.wrap(function() local s = 0 while true do s = s + i coroutine.yield(s) end end) end
local total = 0 for r = 1, 3 do for i = 1, 200 do total = total + all[i]() end end print(total)
for i = 1, 2000 do local c = coroutine.wrap(function(x) coroutine.yield(x) end) c(i) end print("many")
print(pcall(coroutine.resume, 1) == false, pcall(coroutine.create, 1) == false) print(coroutine.resume(coroutine.create(function(...) return select("#", ...) end), nil, nil))
