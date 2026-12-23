#!/bin/zsh
# Lua, made from its description, against what the official Lua 5.1.5 says of the same programs
# (tests/lua/NAME.out: what it prints, and its status), in the eight ways tests/lox.sh has. All at once.
# `tests/lua.sh --write LUA` writes those files anew, with the official Lua given.
cd ${0:A:h}/..
if [[ $1 == --write ]]; then
  for f in tests/lua/*.lua; do { $2 $f 2>/dev/null; echo "status $?" } > ${f%.lua}.out; done
  exit
fi
mkdir -p build/lua-out
coil build tools/lua.coil -o build/lua || exit 1
ways=("" "--bytecode" "--compiled" "--soon" "--stress" "--bytecode --stress" "--compiled --stress" "--soon --stress")
rm -f build/lua-out/*(N)
# Fibers reserve far more memory than they touch, so what a run may have is counted by what it uses.
cap=(); systemd-run --user --scope -q true 2>/dev/null && cap=(systemd-run --user --scope -q -p MemoryMax=8G)
for w in "$ways[@]"; do for f in tests/lua/*.lua; do printf '%s\0%s\0' "$w" $f; done; done |
  $cap xargs -0 -n 2 -P ${JOBS:-8} sh -c '
    b=$(basename $2 .lua); o="build/lua-out/$b$(echo "$1" | tr -d " ")"
    { timeout 100 build/lua $1 $2 2>"$o.err"; echo "status $?"; } > "$o.got"
    if cmp -s "$o.got" tests/lua/$b.out; then echo ok; else echo "FAILED $b $1"; diff "$o.got" tests/lua/$b.out | head -5; fi' run > build/lua.results
grep -v '^ok$' build/lua.results
ok=$(grep -c '^ok$' build/lua.results); all=$(( ${#ways} * $(ls tests/lua/*.lua | wc -l) ))
echo "$ok of $all passed"
[[ $ok == $all ]]
