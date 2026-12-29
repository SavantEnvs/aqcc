#!/usr/bin/env bash
#
# mayhem/build.sh — build aqcc's three CLIs (cc, as, ld) as AFL file-input targets (sanitized, libc-linked)
# and the project's own tools with their NORMAL flags (for test.sh). Re-runnable, no network.
set -euo pipefail

[ -n "${SOURCE_DATE_EPOCH:-}" ] || unset SOURCE_DATE_EPOCH

: "${SANITIZER_FLAGS=-fsanitize=address,undefined -fno-sanitize-recover=all -fno-omit-frame-pointer}"
: "${DEBUG_FLAGS:=-g -gdwarf-3}"
: "${CC:=clang}" ; : "${CXX:=clang++}"
: "${MAYHEM_JOBS:=$(nproc)}"
: "${COVERAGE_FLAGS=}"
export SANITIZER_FLAGS DEBUG_FLAGS CC CXX MAYHEM_JOBS COVERAGE_FLAGS

cd "$SRC"

# 1) The project's own tools with upstream's NORMAL flags (-nostdlib -static, own stdlib.c/system.s):
#    these are what test.sh exercises. gcc is upstream's compiler here (its Makefile hardcodes CC=gcc).
for d in cc as ld; do
  rm -f "$d/$d"
  make -C "$d" CC=gcc FLAGS="-O0 -g3 -std=c11 -fno-builtin -fno-stack-protector -static -nostdlib $COVERAGE_FLAGS"
done

mkdir -p mayhem/bin
$CC -O1 -o mayhem/bin/launch mayhem/launch.c   # pass-through used by test.sh (see launch.c)

# 2) Fuzz builds. The tools' own stdlib.c/system.s implement a mini libc over raw syscalls, which can't
#    carry the sanitizers or the AFL runtime, so the fuzz builds link the same sources against the real
#    libc instead (stdlib.c/system.s left out; assert_shim.c supplies the one non-libc symbol). cc.h
#    declares the libc functions itself, so no libc headers are involved in the project sources.
mkdir -p mayhem/bin
$CXX $SANITIZER_FLAGS $DEBUG_FLAGS -c mayhem/lsan_off.cc -o mayhem/bin/lsan_off.o
$CC $SANITIZER_FLAGS $DEBUG_FLAGS -c mayhem/assert_shim.c -o mayhem/bin/assert_shim.o
for d in cc as ld; do
  srcs=$(sed -n 's/^SRC=//p' "$d/Makefile" | tr ' ' '\n' | grep -v '^stdlib.c$' | sed "s|^|$d/|")
  AFL_CC=clang afl-clang-fast $SANITIZER_FLAGS $DEBUG_FLAGS -O1 -std=gnu11 -fno-builtin -w \
      $srcs mayhem/bin/assert_shim.o mayhem/bin/lsan_off.o -o "mayhem/bin/$d"
done
