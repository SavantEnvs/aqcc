#!/usr/bin/env bash
#
# mayhem/test.sh — RUN this repo's OWN functional test suite (already built by mayhem/build.sh).
# exit 0 = pass. EDIT per repo. PATCH-grade oracle: after an agent patches the source, the grader
# rebuilds (build.sh) then runs this. DELETE this file if the repo has no meaningful tests.
#
# IMPORTANT:
#  * Must assert BEHAVIOR/OUTPUT, not just exit status. The oracle has to check asserted values /
#    golden-output diffs / known-answer results — so a PATCH that "fixes" a bug by making the program
#    exit(0) (or any no-op) FAILS here. Running inputs and checking only "exit 0 / didn't crash" is
#    NOT a functional test (it's trivially reward-hackable) — use the project's real assertion suite.
#  * Do NOT build here — mayhem/build.sh already compiled the test suite (with the project's normal
#    flags). This script only RUNS the pre-built tests and reports counts. If the test runner is
#    missing, that's a build.sh bug — fail loudly rather than silently rebuilding.
#  * REQUIRED OUTPUT — a CTRF (https://ctrf.io) summary so Mayhem/the PATCH grader reads the counts:
#      - writes a CTRF JSON report to ${CTRF_REPORT:-$SRC/ctrf-report.json}, and
#      - prints a one-line `CTRF {...}` marker to stdout (same JSON, compact).
#    Only `results.summary` (with tests/passed/failed/pending/skipped/other) is required.
#    Use the emit_ctrf helper below; it computes tests = passed+failed+skipped and sets the exit
#    code (0 iff failed==0). Map your framework's output to passed/failed/skipped.
set -uo pipefail
[ -n "${SOURCE_DATE_EPOCH:-}" ] || unset SOURCE_DATE_EPOCH
: "${MAYHEM_JOBS:=$(nproc)}"   # build parallelism; env-overridable, falls back to nproc (use -j"$MAYHEM_JOBS")
cd "$SRC"

# emit_ctrf <tool> <passed> <failed> [skipped] [pending] [other]
# Writes a CTRF report (file + stdout `CTRF {...}` marker) and returns non-zero iff failed>0.
emit_ctrf() {
  local tool="$1" passed="$2" failed="$3" skipped="${4:-0}" pending="${5:-0}" other="${6:-0}"
  local tests=$(( passed + failed + skipped + pending + other ))
  cat > "${CTRF_REPORT:-$SRC/ctrf-report.json}" <<JSON
{
  "results": {
    "tool": { "name": "$tool" },
    "summary": {
      "tests": $tests,
      "passed": $passed,
      "failed": $failed,
      "pending": $pending,
      "skipped": $skipped,
      "other": $other
    }
  }
}
JSON
  printf 'CTRF {"results":{"tool":{"name":"%s"},"summary":{"tests":%d,"passed":%d,"failed":%d,"pending":%d,"skipped":%d,"other":%d}}}\n' \
    "$tool" "$tests" "$passed" "$failed" "$pending" "$skipped" "$other"
  [ "$failed" -eq 0 ]
}

# EDIT: RUN the test runner that mayhem/build.sh produced, then map its output to counts.
#   ctest:        (cd build-tests && ctest) ; parse "<P> tests passed, <F> failed out of <T>"
#   gtest binary: ./build-tests/<prog> ; parse "[==========] N ... ran." / "[  PASSED  ] P" / "[ SKIPPED ] S"
#   make/minunit: ./out/<runner> ; parse its pass/fail/total
# Do NOT compile here — if the runner is absent, fail (build.sh should have produced it).

L="$SRC/mayhem/bin/launch"
AQCC_CC="$SRC/cc/cc" ; AQCC_AS="$SRC/as/as" ; AQCC_LD="$SRC/ld/ld"
export AQCC_CC AQCC_AS AQCC_LD
for t in "$AQCC_CC" "$AQCC_AS" "$AQCC_LD" "$L"; do
  [ -x "$t" ] || { echo "missing $t: mayhem/build.sh should have built it" >&2; emit_ctrf aqcc 0 1 0; exit 1; }
done

passed=0 ; failed=0
ok()   { passed=$((passed + 1)); echo "PASS $1"; }
bad()  { failed=$((failed + 1)); echo "FAIL $1"; }
# check <name> <expected-exit> <command...>: run the command, assert its exit status equals the expected value
check() { local name="$1" want="$2"; shift 2; "$@" >/dev/null 2>&1; local rc=$?; [ "$rc" -eq "$want" ] && ok "$name" || bad "$name (exit $rc, want $want)"; }

T=$(mktemp -d) ; trap 'rm -rf "$T"' EXIT
D="$SRC/mayhem/cc/testsuite"

# upstream's built-in self tests (each tool's execute_test())
check "cc test" 0 "$L" "$AQCC_CC" test
check "as test" 0 "$L" "$AQCC_AS" test
check "ld test" 0 "$L" "$AQCC_LD" test

# known-answer: compile+assemble+link C programs with the toolchain, run them, assert the exit status
cat "$SRC/test/system.s" > "$T/start.s"
"$L" "$AQCC_AS" "$T/start.s" "$T/start.o" || bad "assemble start.s"
build_run() { # <c file> <expected exit status>
  local c="$1" want="$2" n; n=$(basename "$c" .c)
  "$L" "$AQCC_CC" "$c" "$T/$n.s" && "$L" "$AQCC_AS" "$T/$n.s" "$T/$n.o" && "$L" "$AQCC_LD" "$T/start.o" "$T/$n.o" "$T/$n.exe" || { bad "build $n"; return; }
  chmod +x "$T/$n.exe"
  check "run $n" "$want" "$T/$n.exe"
}
build_run "$D/ret42.c" 42
build_run "$D/loop.c" 1
# an upstream test pair: fib/test001.. linked from two C files and two asm files; main returns 1 when all hold
"$L" "$AQCC_AS" "$SRC/test/test_link.s" "$T/l1.o" && "$L" "$AQCC_AS" "$SRC/test/test_link2.s" "$T/l2.o" \
  && "$L" "$AQCC_CC" "$SRC/test/test_link.c" "$T/tl1.s" && "$L" "$AQCC_AS" "$T/tl1.s" "$T/tl1.o" \
  && "$L" "$AQCC_CC" "$SRC/test/test_link2.c" "$T/tl2.s" && "$L" "$AQCC_AS" "$T/tl2.s" "$T/tl2.o" \
  && "$L" "$AQCC_LD" "$T/start.o" "$T/tl1.o" "$T/tl2.o" "$T/l1.o" "$T/l2.o" "$T/link.exe" && chmod +x "$T/link.exe" \
  && check "run link" 1 "$T/link.exe" || bad "link pair"
# diagnostics: a missing _start is reported by ld with exit status 1; garbage C is rejected by cc
check "ld undefined _start" 1 "$L" "$AQCC_LD" "$T/ret42.o" "$T/x.exe"
printf 'int main( { return' > "$T/bad.c"
check "cc rejects bad C" 1 "$L" "$AQCC_CC" "$T/bad.c" "$T/bad.s"

emit_ctrf aqcc "$passed" "$failed" 0
