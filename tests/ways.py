#!/usr/bin/env python3
"""Runs programs in each way the engine has, and compares with what they are to say.

    tests/ways.py BINARY DIRECTORY SUFFIX [--jobs N] [--ways a,b] [--only TEXT] [--seconds N]

NAME.SUFFIX in the directory says what NAME.out has: its output, and then `status N`. The ways are
those of tests/lua.sh; each program and way is a run of its own."""
import argparse, concurrent.futures, pathlib, subprocess, sys, time

WAYS = ["", "--bytecode", "--compiled", "--soon", "--stress", "--bytecode --stress", "--compiled --stress", "--soon --stress"]
p = argparse.ArgumentParser()
p.add_argument("binary"); p.add_argument("directory"); p.add_argument("suffix")
p.add_argument("--jobs", type=int, default=4); p.add_argument("--ways"); p.add_argument("--only", default=""); p.add_argument("--seconds", type=int, default=60)
a = p.parse_args()
ways = a.ways.split(",") if a.ways is not None else WAYS
programs = [f for f in sorted(pathlib.Path(a.directory).glob("*." + a.suffix)) if a.only in f.name]

def run(job):
    way, f = job
    began = time.time()
    try:
        r = subprocess.run([a.binary, *way.split(), str(f)], capture_output=True, timeout=a.seconds)
        got, err = r.stdout + b"status %d\n" % r.returncode, r.stderr
    except subprocess.TimeoutExpired:
        got, err = b"", b"took too long"
    return way, f, got == f.with_suffix(".out").read_bytes(), got, err, time.time() - began

jobs = [(w, f) for w in ways for f in programs]
if not jobs: sys.exit("no programs")
failed, slowest = 0, (0, "")
with concurrent.futures.ThreadPoolExecutor(a.jobs) as pool:
    for way, f, ok, got, err, took in pool.map(run, jobs):
        slowest = max(slowest, (took, f"{f.name} {way}"))
        if ok: continue
        failed += 1
        want = f.with_suffix(".out").read_bytes().splitlines()
        at = next((i for i, (x, y) in enumerate(zip(got.splitlines(), want)) if x != y), min(len(want), len(got.splitlines())))
        print(f"FAILED {f.name} {way}: line {at + 1}: {got.splitlines()[at:at+1]} for {want[at:at+1]}; {err[-300:].decode(errors='replace')}")
print(f"{len(jobs) - failed} of {len(jobs)} passed; the slowest took {slowest[0]:.1f} s ({slowest[1]})")
sys.exit(failed > 0)
