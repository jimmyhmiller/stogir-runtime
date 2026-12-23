for i = 10, 1 do print("never") end for i = 1, 2, 0.5 do io.write(i, " ") end print() for i = 1, 0 do end for i = 3, 1, -1 do io.write(i, " ") end print()
for i = 1, 3 do local i = i * 2 io.write(i, " ") end print()
print(pcall(function() for i = 1, "x" do end end)) print(pcall(function() for i = {}, 2 do end end)) print(pcall(function() for x in nil do end end) == false)
local n = 0 while n < 10 do n = n + 1 if n % 2 == 0 then else if n > 7 then break end end end print(n)
repeat local done = n > 12 n = n + 1 until done print(n) repeat local x = 1 do break end until x == 1
for i = 1, 3 do for j = 1, 3 do if j == 2 then break end io.write(i, j, " ") end end print()
if nil then print("no") elseif false then print("no") elseif 0 then print("zero is true") else print("no") end if "" then print("so is the empty text") end
print(1 and 2, nil and 1, false or nil, nil or false, 1 or error("no"), false and error("no"), not 0, not not nil, 1 and nil or 3)
print(2 + 3 * 4 ^ 2 / 2, (2 + 3) * 4, -2 ^ 2, 2 ^ 3 ^ 2, not 1 == 2, 1 .. 2 == "12", "a" .. "b" == "ab" and 1 < 2, 5 - 3 - 1, 2 ^ -1, #"ab" + 1, -3 % 5, 1 + 1 == 2)
local x = 1 do local x = 2 print(x) end print(x) local x = x + 1 print(x) local function f() return x end x = 9 print(f())
y = 5 print(y, _G.y, _G["y"], z) _G.z = 6 print(z) local g = _G g.y = nil print(y) print(_VERSION, _G._G == _G)
local s = 0 for i = 1, 3e4 do if i % 3 == 0 then s = s + i elseif i % 5 == 0 then s = s - 1 else s = s + 0.5 end end print(s)
-- a comment --[[ no block
--[[ a block
comment ]] print("after") --[==[ x ]] ]==] print("again") ; local t = {} ; (function() t.x = 1 end)() print(t.x)
local a = {b = {c = {}}} a.b.c.d = 4 a["b"].c["e"] = 5 print(a.b.c.d + a.b.c.e) a.b.c.f = function(q) return q * 2 end print(a.b.c.f(4), a.b.c.f"3") function a.b.f() return "abf" end function a.b:g() return self == a.b end print(a.b.f(), a.b:g())
print(loadstring("return ...")(1, 2)) print(loadstring("x =")) print((loadstring("break"))) print(loadstring("for")) print((loadstring("return '"))) print(loadstring("goto = 1; return goto")()) print(loadstring("local function f() return ... end")) print(loadstring("x = }", "=name")) print(loadstring("f(", "@file"))
local parts = {"return ", "1 ", "+ 2"} local i = 0 print(load(function() i = i + 1 return parts[i] end)()) print(math.floor(2.7), math.ceil(2.1), math.abs(-3), math.sqrt(16), math.min(3, 1, 2), math.fmod(-5, 3), math.modf(3.7), math.frexp(8), math.ldexp(1, 4), math.pow(2, 3))
print(math.random() < 1, math.random(5) <= 5, math.random(3, 3), pcall(function() math.random(2, 1) end)) print(os.time() > 0, os.clock() >= 0, type(os.time()))  print(select(-2, 1, 2, 3)) print(pcall(function() select(0) end))
