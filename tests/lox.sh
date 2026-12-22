#!/bin/zsh
# Lox, made from its description, against the 246 tests of clox (../stogir-lox/tests).
cd ${0:A:h}/..
mkdir -p build
coil build tools/lox.coil -o build/lox || exit 1
python3 ../stogir-lox/tests/run.py build/lox ../stogir-lox/tests/lox "$@"
