#!/bin/sh
# Runs CMD on the Linux host, in a copy of this checkout, with a Coil that is new enough: tests/linux.sh CORES CMD...
# The host's own `coil` may be older than what the notations are written in.
cd "$(dirname "$0")/.." || exit 1
cores=$1; shift
backend=$(cd ../../../coil-stogir-declarative/.worktrees/stogir-runtime && pwd)
lox=$(cd ../../../stogir-lox && pwd)
exec work --on linux --cores "$cores" --with "$backend" --with "$lox" \
  env PATH="/home/jimmyhmiller/coilpy-toolchain-20261216/bin:/usr/local/bin:/usr/bin:/bin" "$@"
