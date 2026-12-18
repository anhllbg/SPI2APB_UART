#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
export TOP=tt_um_hust_apb_uart
export NETLIST="build/synthesis/$TOP.v"
export SDC=flow/pre_layout/wrapper.sdc
for point in tt_025C_1v80 ss_100C_1v60 ff_n40C_1v95; do
  export CORNER="${point%%_*}"
  export OUT="build/pre_layout/$CORNER"
  export LIB="${PDK_ROOT:-$HOME/.ciel}/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__$point.lib"
  mkdir -p "$OUT"
  sta -no_splash -exit flow/pre_layout/analyze.tcl | tee "$OUT/sta.log"
  cat "$OUT/summary.txt"
done
