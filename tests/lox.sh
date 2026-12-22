#!/bin/zsh
# Lox, made from its description, against the 246 tests of clox (../stogir-lox/tests): run as it is
# by default (bytecode, then compiled code), as bytecode alone and as compiled code alone, at once.
cd ${0:A:h}/..
mkdir -p build
coil build tools/lox.coil -o build/lox || exit 1
for way in bytecode compiled; do printf '#!/bin/sh\nexec %s/build/lox --%s "$@"\n' $PWD $way > build/lox-$way; chmod +x build/lox-$way; done
for b in lox lox-bytecode lox-compiled; do python3 ../stogir-lox/tests/run.py build/$b ../stogir-lox/tests/lox "$@" > build/$b.out 2>&1 & done
wait
failed=0
for b in lox lox-bytecode lox-compiled; do
  echo "== $b"; sed -n '2,$p' build/$b.out
  grep -q ' 0 failed' build/$b.out || failed=1
done
exit $failed
