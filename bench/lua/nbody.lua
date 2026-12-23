local sqrt = math.sqrt local PI = 3.141592653589793 local SM = 4 * PI * PI local D = 365.24
local bodies = {{x = 0, y = 0, z = 0, vx = 0, vy = 0, vz = 0, mass = SM},
 {x = 4.84143144246472090, y = -1.16032004402742839, z = -0.103622044471123109, vx = 0.00166007664274403694 * D, vy = 0.00769901118419740425 * D, vz = -0.0000690460016972063023 * D, mass = 0.000954791938424326609 * SM},
 {x = 8.34336671824457987, y = 4.12479856412430479, z = -0.403523417114321381, vx = -0.00276742510726241112 * D, vy = 0.00499852801234917238 * D, vz = 0.0000230417297573763929 * D, mass = 0.000285885980666130812 * SM}}
local function advance(bodies, n, dt) for i = 1, n do local a = bodies[i] for j = i + 1, n do local b = bodies[j]
  local dx, dy, dz = a.x - b.x, a.y - b.y, a.z - b.z local d2 = dx * dx + dy * dy + dz * dz local mag = dt / (d2 * sqrt(d2))
  local bm = b.mass * mag a.vx = a.vx - dx * bm a.vy = a.vy - dy * bm a.vz = a.vz - dz * bm local am = a.mass * mag b.vx = b.vx + dx * am b.vy = b.vy + dy * am b.vz = b.vz + dz * am end end
 for i = 1, n do local b = bodies[i] b.x = b.x + dt * b.vx b.y = b.y + dt * b.vy b.z = b.z + dt * b.vz end end
for i = 1, 1000000 do advance(bodies, 3, 0.01) end print(string.format("%.9f %.9f", bodies[1].x, bodies[2].y))
