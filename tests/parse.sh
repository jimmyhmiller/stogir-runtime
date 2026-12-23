#!/bin/zsh
# Whether the descriptions are what the notations say, and valid programs of Lox and Lua what their grammars say.
cd ${0:A:h}/..
OK=(${(f)"$(grep -rLE '// (\[.*\] )?Error' ../stogir-lox/tests/lox | grep '\.lox$')"})
failed=0
build/parse lang/runtime.syntax lox/values.rt lox/basic.rt lox/objects.rt lox/calls.rt lox/bytecode.rt std/*.rt || failed=1
build/parse lang/meaning.syntax lox/meaning.rt || failed=1
build/parse lang/runtime.syntax lua/{values,tables,operations,calls,errors,library,strings,patterns,format}.rt || failed=1
build/parse lang/meaning.syntax lua/meaning.rt || failed=1
build/parse lua/lua.syntax tests/lua/*.lua || failed=1
build/parse lox/lox.syntax $OK ../stogir-lox/bench/**/*.lox || failed=1
exit $failed
