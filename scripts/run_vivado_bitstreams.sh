#!/usr/bin/env bash
# Host-side launcher: copy A3 into the Vivado Docker bind mount and batch-build
# three Zedboard bitstreams (fa4b structural, fa4b dataflow, bcd_2_bin).
set -euo pipefail
A3_SRC="${A3_SRC:-/Users/saksham/CDA4253_A3}"
VIVADO_HOME="${VIVADO_HOME:-/Users/saksham/CDA4253_A1/vivado-on-silicon-mac}"
BIND_A3="$VIVADO_HOME/A3"

rsync -a \
  --exclude '.git' --exclude 'sim_out' --exclude 'build' \
  --exclude 'A3-Saksham-Srivastava' --exclude '*.zip' \
  --exclude 'hs_err*' --exclude '*.jou' --exclude 'build_*.log' \
  --exclude '*.bit' \
  "$A3_SRC/" "$BIND_A3/"

INNER='
set -euo pipefail
cd /home/user/A3
source /home/user/Desktop/Vivado/2023.2/settings64.sh
export DISPLAY=${DISPLAY:-:1}
VIVADO=$(command -v vivado)
echo "VIVADO=$VIVADO"
echo "DATE=$(date)"
echo "DISPLAY=$DISPLAY"

run_one() {
  local proj="$1"; shift
  echo "===== BUILD $proj ====="
  "$VIVADO" -mode batch -notrace \
    -log /home/user/A3/build_${proj}.log \
    -journal /home/user/A3/build_${proj}.jou \
    -source /home/user/A3/scripts/build_bitstream.tcl \
    -tclargs "$@"
  echo "===== DONE $proj ====="
}

mkdir -p /home/user/A3/build
# Skip a target if a non-empty .bit already exists (structural finished first).
if [ ! -s /home/user/A3/fa4b_structural.bit ]; then
  run_one fa4b_structural fa4b_structural fa4b structural \
    problem2/fa4b_structural.xdc problem2/fa1b.vhd problem2/fa4b.vhd
else
  echo "SKIP fa4b_structural (bit exists)"
fi
if [ ! -s /home/user/A3/fa4b_dataflow.bit ]; then
  run_one fa4b_dataflow fa4b_dataflow fa4b dataflow \
    problem2/fa4b_dataflow.xdc problem2/fa1b.vhd problem2/fa4b.vhd
else
  echo "SKIP fa4b_dataflow (bit exists)"
fi
if [ ! -s /home/user/A3/bcd_2_bin.bit ]; then
  run_one bcd_2_bin bcd_2_bin bcd_2_bin dataflow \
    problem3/bcd_2_bin.xdc problem3/bcd_2_bin.vhd
else
  echo "SKIP bcd_2_bin (bit exists)"
fi
echo "ALL BITSTREAM BUILDS FINISHED"
ls -l /home/user/A3/*.bit
'

if docker ps --format '{{.Names}}' | grep -qx vivado_container; then
  echo "Using existing vivado_container"
  docker exec -u user -e DISPLAY=:1 vivado_container bash -lc "$INNER"
else
  echo "Starting one-shot batch container (no VNC)"
  docker run --rm --name vivado_a3 \
    --mount type=bind,source="$VIVADO_HOME",target="/home/user" \
    --platform linux/amd64 \
    x64-linux \
    sudo -H -u user bash -lc "$INNER"
fi
