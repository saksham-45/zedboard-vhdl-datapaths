#!/usr/bin/env bash
# Assemble A3-Saksham-Srivastava.zip (ZIP format, top folder A3-Saksham-Srivastava/).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BITS="${BITS:-/Users/saksham/CDA4253_A1/vivado-on-silicon-mac/A3}"
DEST="${DEST:-$ROOT/A3-Saksham-Srivastava}"
ZIP="${ZIP:-$ROOT/A3-Saksham-Srivastava.zip}"

need() {
  local f="$1"
  [ -f "$f" ] || { echo "missing $f"; exit 1; }
  [ "$(stat -f%z "$f")" -gt 50000 ] || { echo "too small $f"; exit 1; }
}

need "$BITS/fa4b_structural.bit"
need "$BITS/fa4b_dataflow.bit"
need "$BITS/bcd_2_bin.bit"

rm -rf "$DEST"
mkdir -p "$DEST/problem1" "$DEST/problem2" "$DEST/problem3"

cp "$ROOT/problem1/fa1b.vhd" "$DEST/problem1/"
cp "$ROOT/problem1/fa1b_testbench.vhd" "$DEST/problem1/"

cp "$ROOT/problem2/fa1b.vhd" "$DEST/problem2/"
cp "$ROOT/problem2/fa4b.vhd" "$DEST/problem2/"
cp "$ROOT/problem2/fa4b_structural_testbench.vhd" "$DEST/problem2/"
cp "$ROOT/problem2/fa4b_dataflow_testbench.vhd" "$DEST/problem2/"
cp "$ROOT/problem2/fa4b_structural.xdc" "$DEST/problem2/"
cp "$ROOT/problem2/fa4b_dataflow.xdc" "$DEST/problem2/"
cp "$BITS/fa4b_structural.bit" "$DEST/problem2/"
cp "$BITS/fa4b_dataflow.bit" "$DEST/problem2/"

cp "$ROOT/problem3/bcd_2_bin.vhd" "$DEST/problem3/"
cp "$ROOT/problem3/bcd_2_bin_testbench.vhd" "$DEST/problem3/"
cp "$ROOT/problem3/bcd_2_bin.xdc" "$DEST/problem3/"
cp "$ROOT/problem3/README.txt" "$DEST/problem3/"
cp "$BITS/bcd_2_bin.bit" "$DEST/problem3/"

rm -f "$ZIP"
# ZIP format, top-level folder A3-Saksham-Srivastava/
( cd "$ROOT" && zip -r -X "A3-Saksham-Srivastava.zip" "A3-Saksham-Srivastava" )
echo "WROTE $ZIP"
unzip -l "$ZIP"
