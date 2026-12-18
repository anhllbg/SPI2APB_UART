#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
export E8_TOP=tt_um_hust_apb_uart
export E8_NETLIST="$PWD/layout/nl/tt_um_hust_apb_uart.nl.v"
for scenario in baseline setup_uncertainty_1ns hold_uncertainty_0ns; do
  mkdir -p "build/sensitivity/$scenario"
  export E8_SDC="$PWD/build/sensitivity/$scenario/$E8_TOP.sdc"
  {
    cat "layout/sdc/$E8_TOP.sdc"
    case "$scenario" in
      setup_uncertainty_1ns) printf '\nset_clock_uncertainty -setup 1.0 [get_clocks clk]\n' ;;
      hold_uncertainty_0ns) printf '\nset_clock_uncertainty -hold 0.0 [get_clocks clk]\n' ;;
    esac
  } > "$E8_SDC"
  for corner in ${E8_CORNERS:-ss_max ff_min ff_max}; do
    if [ "$corner" = ss_max ]; then
      export E8_LIB="${PDK_ROOT:-$HOME/.ciel}/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ss_100C_1v60.lib"
      export E8_SPEF="$PWD/layout/spef/max/tt_um_hust_apb_uart.max.spef"
    elif [ "$corner" = ff_min ]; then
      export E8_LIB="${PDK_ROOT:-$HOME/.ciel}/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ff_n40C_1v95.lib"
      export E8_SPEF="$PWD/layout/spef/min/tt_um_hust_apb_uart.min.spef"
    elif [ "$corner" = ff_max ]; then
      export E8_LIB="${PDK_ROOT:-$HOME/.ciel}/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ff_n40C_1v95.lib"
      export E8_SPEF="$PWD/layout/spef/max/tt_um_hust_apb_uart.max.spef"
    else
      echo "Unknown corner $corner" >&2
      exit 1
    fi
    export E8_OUT="$PWD/build/sensitivity/$scenario/$corner"
    mkdir -p "$E8_OUT"
    sta -no_splash -exit flow/sensitivity/run_sta.tcl > "$E8_OUT/run.log" 2>&1
    if grep -nE '^[[:space:]]*Error:' "$E8_OUT/run.log"; then exit 1; fi
    cat "$E8_OUT/summary.txt"
  done
done
