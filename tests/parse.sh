OK=$(grep -rLE '// (\[.*\] )?Error' ../stogir-lox/tests/lox | grep '\.lox$')
build/parse lang/runtime.syntax lox/values.rt lox/operations.rt std/*.rt; build/parse lang/meaning.syntax lox/meaning.rt; build/parse lox/lox.syntax ${(f)OK} ../stogir-lox/bench/**/*.lox
