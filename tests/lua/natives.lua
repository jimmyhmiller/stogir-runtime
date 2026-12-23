-- Functions of the library called often enough to be built into compiled code, and then given
-- what they were not built for.
local function root(x) return math.sqrt(x) end
local s = 0
for i = 1, 5000 do s = s + root(i) end
print(string.format("%.6f", s), root("16"), root(-1) ~= root(-1), root(1/0))
print(pcall(root, {}))
print(pcall(root))
for i = 1, 200 do s = pcall(root, "x") end
print(s, root(4))

local function rounds(x) return math.floor(x), math.ceil(x), math.abs(x) end
for i = -2500, 2500 do s = rounds(i / 4) end
print(rounds(2.5)) print(rounds(-2.5)) print(rounds("-7.25")) print(rounds(-0.25))
print(pcall(rounds, true))

-- The function a name means may change while its caller runs.
local calls = 0
for i = 1, 3000 do
  if i == 2000 then local was = math.sqrt; math.sqrt = function(x) calls = calls + 1; return was(x) end end
  s = root(i)
end
print(calls, s == 3000 ^ 0.5)

local Point = {}
Point.__index = Point
function Point.new(x) return setmetatable({ x = x }, Point) end
function Point:twice() return Point.new(self.x * 2) end
local p
for i = 1, 5000 do p = Point.new(i):twice() end
print(p.x, getmetatable(p) == Point)
local held = setmetatable({}, { __metatable = "held" })
local function set(t, m) local r = setmetatable(t, m) return r end
print(pcall(set, 1, Point))
print(pcall(set, {}, 1))
for i = 1, 3000 do set({}, Point) end
print(getmetatable(held), pcall(set, held, Point))
print(getmetatable(set(set({}, Point), nil)))

-- Types, and tables read past what they do.
local function kinds(...) local n = "" for i = 1, select("#", ...) do n = n .. type((select(i, ...))) .. " " end return n end
for i = 1, 2000 do s = kinds(i, "a", nil, {}, print, true) end
print(s)
local seen = setmetatable({}, { __index = function(_, k) return k end })
for i = 1, 2000 do s = rawget(seen, i) end
print(s, seen[7], rawequal(seen, seen), pcall(function() local r = rawget(1, 2) return r end))
