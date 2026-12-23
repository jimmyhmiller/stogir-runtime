#!/bin/zsh
# Lox, made from its description, against the 246 tests of clox (../stogir-lox/tests), and the
# runtime's own (tests/lox: what clox's do not reach, as the heap and the tiers): run as it is by
# default (bytecode, then compiled code), as bytecode alone, as compiled code alone, and with better
# code as soon as it can be (--soon); and each of those collecting at every chance (--stress). All at once.
cd ${0:A:h}/..
mkdir -p build
coil build tools/lox.coil -o build/lox || exit 1
ways=(lox-tiers lox-bytecode lox-compiled lox-soon lox-tiers-stress lox-bytecode-stress lox-compiled-stress lox-soon-stress)
flags=("" "--bytecode" "--compiled" "--soon" "--stress" "--bytecode --stress" "--compiled --stress" "--soon --stress")
# Each run has at most 4 GB, so that one that goes wrong cannot take the machine's memory.
for i in {1..8}; do printf '#!/bin/sh\nulimit -v 4000000\nexec %s/build/lox %s "$@"\n' $PWD "$flags[$i]" > build/$ways[$i]; chmod +x build/$ways[$i]; done
for b in $ways; do
  python3 ../stogir-lox/tests/run.py build/$b ../stogir-lox/tests/lox "$@" > build/$b.out 2>&1 &
  python3 ../stogir-lox/tests/run.py build/$b tests/lox "$@" > build/$b.own.out 2>&1 &
done
wait
failed=0
for b in $ways; do
  echo "== $b"; sed -n '2,$p' build/$b.out; sed -n '2,$p' build/$b.own.out
  grep -q ' 0 failed' build/$b.out || failed=1
  grep -q ' 0 failed' build/$b.own.out || failed=1
done
exit $failed
