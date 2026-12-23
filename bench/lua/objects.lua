local P = {} P.__index = P function P.new(x, y) return setmetatable({x = x, y = y}, P) end function P:add(o) return P.new(self.x + o.x, self.y + o.y) end function P:len2() return self.x * self.x + self.y * self.y end
local p, d = P.new(0, 0), P.new(1, 2) for i = 1, 4000000 do p = p:add(d) end print(p.x, p.y, p:len2())
