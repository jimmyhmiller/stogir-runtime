local s = "caf\233 éÎÿ" print(#s, s:byte(6, -1)) print(#[[€]]) print(loadstring("return #'\200\255'")()) print((loadstring("\200 = 1"))) -- ÿ
