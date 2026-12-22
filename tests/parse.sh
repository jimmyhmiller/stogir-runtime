#!/bin/zsh
# Whether the descriptions are what the notations say, and Lox's valid programs what its grammar says.
cd ${0:A:h}/..
OK=(${(f)"$(grep -rLE '// (\[.*\] )?Error' ../stogir-lox/tests/lox | grep '\.lox$')"})
failed=0
build/parse lang/runtime.syntax lox/values.rt lox/basic.rt lox/objects.rt lox/calls.rt lox/bytecode.rt std/*.rt || failed=1
build/parse lang/meaning.syntax lox/meaning.rt || failed=1
build/parse lox/lox.syntax $OK ../stogir-lox/bench/**/*.lox || failed=1
exit $failed
