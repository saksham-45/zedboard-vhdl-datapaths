#!/usr/bin/env bash
# Drive the shipped VHDL testbenches with GHDL or nvc.
# Pass if Simulation Completed and no assertion Error.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$ROOT/sim_out}"
mkdir -p "$OUT"
export GHDL_PREFIX="${GHDL_PREFIX:-}"

have() { command -v "$1" >/dev/null 2>&1; }

run_one() {
  local name="$1"; shift
  local log="$OUT/${name}.log"
  echo "=== $name ===" | tee "$log"
  if have ghdl; then
    local work="$OUT/work_$name"
    rm -rf "$work"; mkdir -p "$work"
    ghdl -a --std=08 --workdir="$work" "$@"
    local top
    top="$(basename "${@: -1}" .vhd)"
    ghdl -e --std=08 --workdir="$work" -o "$work/$top" "$top"
    set +e
    ghdl -r --std=08 --workdir="$work" "$top" --ieee-asserts=disable-at-0 \
      >"$log.raw" 2>&1
    local rc=$?
    set -e
    cat "$log.raw" | tee -a "$log"
    # Chu benches end with assert false severity failure (expected non-zero)
  elif have nvc; then
    local work="$OUT/nvc_$name"
    rm -rf "$work"; mkdir -p "$work"
    nvc --std=2008 --work="$work/work" -a "$@"
    local top
    top="$(basename "${@: -1}" .vhd)"
    nvc --std=2008 --work="$work/work" -e "$top"
    set +e
    nvc --std=2008 --work="$work/work" -r "$top" >"$log.raw" 2>&1
    local rc=$?
    set -e
    cat "$log.raw" | tee -a "$log"
  else
    echo "ERROR: neither ghdl nor nvc is on PATH" | tee -a "$log"
    return 1
  fi
  if grep -qE '\*\* Error:|SOME CHECKS FAILED' "$log.raw"; then
    echo "FAIL: $name reported an assertion error" | tee -a "$log"
    return 1
  fi
  if ! grep -q "Simulation Completed" "$log.raw"; then
    echo "FAIL: $name did not reach Simulation Completed" | tee -a "$log"
    return 1
  fi
  echo "OK $name" | tee -a "$log"
}

fail=0
run_one sim_fa1b \
  "$ROOT/problem1/fa1b.vhd" \
  "$ROOT/problem1/fa1b_testbench.vhd" || fail=1

run_one sim_fa4b_structural \
  "$ROOT/problem2/fa1b.vhd" \
  "$ROOT/problem2/fa4b.vhd" \
  "$ROOT/problem2/fa4b_structural_testbench.vhd" || fail=1

run_one sim_fa4b_dataflow \
  "$ROOT/problem2/fa1b.vhd" \
  "$ROOT/problem2/fa4b.vhd" \
  "$ROOT/problem2/fa4b_dataflow_testbench.vhd" || fail=1

run_one sim_bcd_2_bin \
  "$ROOT/problem3/bcd_2_bin.vhd" \
  "$ROOT/problem3/bcd_2_bin_testbench.vhd" || fail=1

if [ "$fail" -ne 0 ]; then
  echo "SIMULATION FAILED"
  exit 1
fi
echo "ALL SIMULATIONS PASSED"
exit 0
