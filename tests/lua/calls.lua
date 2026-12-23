-- many values, wherever they may be
local function none() end local function one() return 1 end local function three() return 1, 2, 3 end
local function count(...) return select("#", ...) end
print(count(none()), count(one()), count(three()), count(none(), none()), count(three(), three()), count((none())))
local t = {three(), three()} print(#t) t = {none()} print(#t) t = {three(), nil} print(#t) t = {(three())} print(#t)
local a, b, c, d = three() print(a, b, c, d) a, b, c, d = 0, three() print(a, b, c, d) a, b = three(), 10 print(a, b)
a, b, c = none() print(a, b, c) local x, y = (three()) print(x, y)
local function va(...) local a, b = ... local t = {...} return #t, a, b, ... end
print(va()) print(va(1)) print(va(1, 2, 3)) print((va(1, 2, 3)))
local function mixed(p, q, ...) return q, p, count(...), ... end
print(mixed()) print(mixed(1)) print(mixed(1, 2)) print(mixed(1, 2, 3, nil))
print(count(nil), count(nil, nil), count(unpack({}, 1, 5)))
local o = {k = 2} function o:m(...) return self.k, ... end function o:v() return self end
print(o:m(three())) print(o:v():v():m(1)) print(o.m(o, 7), (o:m(1, 2)))
print(("abc"):len(), #("x"):rep(4), ("%d"):format(12))
local function f(a, b) return a, b end print(f(1)) print(f(1, 2, 3)) print(f(three()))
print(pcall(three)) print(select(2, pcall(three))) print(type(print), type(f))
-- closures share variables
local function pair() local n = 0 return function() n = n + 1 return n end, function() return n end end
local inc, get = pair() inc() inc() print(get()) local inc2, get2 = pair() inc2() print(get(), get2())
local fs = {} for i = 1, 3 do local j = i * 10 fs[#fs + 1] = function() j = j + i return j end end
print(fs[1](), fs[1](), fs[2](), fs[3]()) 
local k = 1 while k < 4 do local z = k fs[k] = function() return z end k = k + 1 end print(fs[1](), fs[2](), fs[3]())
local function fact(n) if n < 2 then return 1 end return n * fact(n - 1) end print(fact(20))
local function sum(n) local s = 0 for i = 1, n do s = s + i end return s end print(sum(100000))
function g(n) if n == 0 then return "done" end return g(n - 1) end print(g(5000))
local C = setmetatable({}, {__call = function(self, a, ...) return a, select("#", ...) end}) print(C(1, 2, 3)) print(C(three()))
print((function(...) return ... end)(nil, nil)) do return print("last", three()) end
