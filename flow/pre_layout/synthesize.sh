#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
export LC_ALL=C
pdk="${PDK_ROOT:-$HOME/.ciel}/sky130A"
export LIB="$pdk/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
rules="$pdk/libs.tech/openlane/sky130_fd_sc_hd"
mkdir -p build/synthesis
# Tạo danh sách cell bị loại trực tiếp từ phiên bản PDK cục bộ.
sed -E 's/#.*//;s/[[:space:]]+//g;/^$/d' "$rules/no_synth.cells" "$rules/drc_exclude.cells" |
  sort -u > build/synthesis/excluded.txt
# Dùng đường dẫn nguồn như hai lần tổng hợp ban đầu để giữ tên nội bộ của Yosys.
export OUT="$PWD/build/synthesis"
script="$PWD/flow/pre_layout/map.tcl"
mkdir -p "$OUT/rtl" "$OUT/run/apb/gates"
cp src/*.v "$OUT/rtl/"
for top in apb_uart tt_um_hust_apb_uart; do
  cd "$OUT"
  export RTL_DIR=rtl
  if [[ $top == apb_uart ]]; then
    cd run/apb/gates
    export RTL_DIR=../../../rtl
  fi
  TOP=$top yosys -q -l "$OUT/$top.log" -c "$script"
  grep 'Chip area' "$OUT/$top.stat.txt"
done
