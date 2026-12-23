local seed = 42 local function rnd() seed = (seed * 1103515245 + 12345) % 2147483648 return seed end
local function qsort(a, lo, hi) while lo < hi do local p, i, j = a[math.floor((lo + hi) / 2)], lo, hi
  while i <= j do while a[i] < p do i = i + 1 end while a[j] > p do j = j - 1 end if i <= j then a[i], a[j] = a[j], a[i] i = i + 1 j = j - 1 end end
  if j - lo < hi - i then qsort(a, lo, j) lo = i else qsort(a, i, hi) hi = j end end end
local a = {} for i = 1, 1000000 do a[i] = rnd() end qsort(a, 1, #a) local ok = true for i = 2, #a do if a[i - 1] > a[i] then ok = false end end print(ok, a[1], a[#a])
