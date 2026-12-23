-- What compiled code takes for granted of what it read before, and then is not so.
local function sum(p) return p.x + p.y end
local p = { x = 1, y = 2 }
local s = 0
for i = 1, 5000 do s = s + sum(p) end
print(s)
-- A number to the machine that is none: it is still a number to the program.
local nan = 0 / 0
p.x = nan
for i = 1, 300 do s = sum(p) end
print(s ~= s, type(p.x), p.x == p.x)
p.x = -nan
for i = 1, 300 do s = sum(p) end
print(s ~= s, type(p.x))
-- A text that says a number, a table that adds, nothing at all.
p.x = "40"
print(sum(p))
p.x = setmetatable({}, { __add = function(_, b) return "added " .. b end })
print(sum(p))
p.x = nil
print((pcall(sum, p)))
setmetatable(p, { __index = { x = 7 } })
for i = 1, 300 do s = sum(p) end
print(s)
p.x = 1
for i = 1, 300 do s = sum(p) end
print(s)

-- Only looked at, not counted with.
local function get(t) return t.v end
local kinds = {}
local values = { 1, "a", true, false, nan, print }
for i = 1, 3000 do get({ v = i }) end
for i = 1, 6 do kinds[#kinds + 1] = type(get({ v = values[i] })) end
print(table.concat(kinds, " "), get({}))

-- Items, upvalues and globals, with writes between two reads of one.
local items = {}
for i = 1, 100 do items[i] = i end
local function total(t) local n = 0 for i = 1, #t do n = n + t[i] end return n end
for i = 1, 200 do s = total(items) end
print(s)
items[50] = "50"
print(total(items))
items[50] = {}
print((pcall(total, items)))
local up = 1
local function add() up = up + 1 return up end
for i = 1, 3000 do add() end
up = "5"
print(add(), up)
count = 0
local function tick() count = count + 1 local was = count count = count * 2 return count - was end
for i = 1, 3000 do count = i tick() end
print(count, tick())
count = "8"
print(tick())
count = nil
print((pcall(tick)))

-- A place read, written through another name, and read again.
local function twice(a, b) local x = a.v b.v = x + 1 return a.v end
local one, two = { v = 1 }, { v = 1 }
for i = 1, 3000 do one.v = i twice(one, two) end
print(twice(one, two), twice(one, one))

-- What a metatable has may come later, and go.
local Meta = {}
local function make() local r = setmetatable({}, Meta) return r end
for i = 1, 3000 do make() end
print(getmetatable(make()) == Meta)
Meta.__metatable = "kept"
print(getmetatable(make()))
local made = make()
print((pcall(function() local r = setmetatable(made, nil) return r end)))
Meta.__metatable = nil
print(getmetatable(setmetatable(made, nil)))
local metas = {}
for i = 1, 40 do metas[i] = { ["field" .. i] = i, __index = { which = i } } end
for i = 1, 4000 do local r = setmetatable({}, metas[i % 40 + 1]) s = r.which end
print(s)
