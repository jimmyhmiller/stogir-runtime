#!/bin/sh
# Both languages, built and then run in all eight ways: tests/all.sh LOX-SUITE [JOBS]
# LOX-SUITE is a checkout with the official tests of Lox and what runs them (tests/run.py, tests/lox).
cd "$(dirname "$0")/.." || exit 1
suite=$1; jobs=${2:-5}
mkdir -p build out
coil build tools/lua.coil -o build/lua > out/build-lua.txt 2>&1 & lua=$!
coil build tools/lox.coil -o build/lox > out/build-lox.txt 2>&1 & lox=$!
wait $lua || { cat out/build-lua.txt; exit 1; }
wait $lox || { cat out/build-lox.txt; exit 1; }
i=0
for way in "" "--bytecode" "--compiled" "--soon" "--stress" "--bytecode --stress" "--compiled --stress" "--soon --stress"; do
  printf '#!/bin/sh\nexec "%s/build/lox" %s "$@"\n' "$PWD" "$way" > "build/way$i"; chmod +x "build/way$i"
  i=$((i+1))
done
tests/ways.py build/lua tests/lua lua --jobs "$((jobs - 1))" --seconds 200 > out/lua.txt 2>&1 &
for i in 0 1 2 3 4 5 6 7; do
  for d in "$suite/tests/lox" tests/lox; do echo "lox way $i: $(python3 "$suite/tests/run.py" "build/way$i" "$d" 2>&1 | tail -6 | tr '\n' ' ')"; done
done
wait
cat out/lua.txt
