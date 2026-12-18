#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
# Đối chiếu RTL với chính netlist dùng trong mô phỏng sau tổng hợp.
mkdir -p build/formal/rtl
cp src/*.v build/formal/rtl/
cp results/synthesis/apb/apb_uart.v build/formal/apb_uart_g4.v
cp "${PDK_ROOT:-$HOME/.ciel}/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib" build/formal/sky130.lib
cp formal/G6.eqy formal/observe.v build/formal/
cd build/formal
eqy -f G6.eqy 2>&1 | tee eqy.log
test -f G6/PASS
