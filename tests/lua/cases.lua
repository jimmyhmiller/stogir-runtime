-- One place that meets one more kind of thing at a time, each often enough for its code to be made again.
local mt = {}
mt.__add = function(a, b) return 1 end
mt.__index = function(t, k) return 2 end
mt.__call = function(self, x) return 3 end
local function add(a, b) return a + b end
local function field(t) return t.name end
local function call(f, x) return f(x) end
local inherit = setmetatable({}, { __index = { name = 5 } })
local deep = setmetatable({}, { __index = inherit })
local adds = { { 1, 2 }, { "3", 4 }, { 5, "6" }, { setmetatable({}, mt), 1 }, { 1, setmetatable({}, mt) }, { "7", "8" } }
local fields = { { name = 1 }, { other = 1, name = 2 }, {}, inherit, deep, setmetatable({}, mt), { a = 1, b = 2, name = 3 }, "text" }
string.name = 9
local calls = { function(x) return x end, math.abs, setmetatable({}, mt), tostring, function(...) return select("#", ...) end }
local N = tonumber((...)) or 400
local out = {}
for round = 1, 2 do
  for i = 1, #adds do local s = 0 for _ = 1, N do s = s + add(adds[i][1], adds[i][2]) end out[#out + 1] = s end
  for i = 1, #fields do local s = 0 for _ = 1, N do s = s + (field(fields[i]) or 0) end out[#out + 1] = s end
  for i = 1, #calls do local s = 0 for _ = 1, N do s = s + call(calls[i], -4) end out[#out + 1] = s end
end
print(table.concat(out, " "))
