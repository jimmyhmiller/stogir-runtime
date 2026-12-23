local V = {} V.__index = V local function new(x, y) return setmetatable({x = x, y = y}, V) end
V.__add = function(a, b) return new(a.x + b.x, a.y + b.y) end V.__sub = function(a, b) return new(a.x - b.x, a.y - b.y) end
V.__mul = function(a, b) if type(a) == "number" then a, b = b, a end return new(a.x * b, a.y * b) end V.__div = function(a, b) return "div" end
V.__mod = function() return "mod" end V.__pow = function() return "pow" end V.__unm = function(a) return new(-a.x, -a.y) end
V.__eq = function(a, b) return a.x == b.x and a.y == b.y end V.__lt = function(a, b) return a.x < b.x end V.__le = function(a, b) return a.x <= b.x end
V.__tostring = function(a) return "(" .. a.x .. "," .. a.y .. ")" end V.__concat = function(a, b) return tostring(a) .. "&" .. tostring(b) end
local a, b = new(1, 2), new(3, 4) print(tostring(a + b), tostring(a - b), tostring(a * 2), tostring(2 * a), a / b, a % b, a ^ b, tostring(-a))
print(a == b, a == new(1, 2), a ~= b, a < b, a <= b, a > b, a >= b) print(a .. b, a .. "s", 1 .. a) print(a) print(rawequal(a, new(1, 2)))
print(pcall(function() return a < 1 end)) print(pcall(function() return {} < {} end)) print(pcall(function() return 1 < "2" end)) print(pcall(function() return {} .. "x" end) == false)
print(pcall(function() return "a" + 1 end) == false, pcall(function() return #5 end) == false, pcall(function() return nil + 1 end) == false)
print(({pcall(error)})[1], pcall(error, nil)) print(pcall(error, "m", 0)) print(pcall(error, {1}) == false)
local ok, e = pcall(function() error({code = 7}) end) print(ok, e.code) print(pcall(function() error("one", 1) end)) print(pcall(function() error("two", 2) end))
print(pcall(pcall, error, "x")) print(select("#", pcall(error))) print(pcall(function() assert(false) end)) print(pcall(function() assert(nil, "said") end)) print(assert(1, 2, 3))
print(xpcall(function() return 1, 2 end, print)) print(xpcall(function() local x = nil; x() end, function(m) return "handled" end))
local function deep() return 1 + deep() end local ok, m = pcall(deep) print(ok, (string.find(m, "stack overflow")) ~= nil)
print(tostring(nil), tostring(true), tonumber(""), tonumber(" "), tonumber("1e2"), tonumber("0x"), tonumber("1 2"), tonumber("ff", 16), tonumber("8", 8))
print(type(tostring({})), tostring({}):match("^table: ") ~= nil, tostring(print):match("^function: ") ~= nil, tostring(deep):match("^function: ") ~= nil)
