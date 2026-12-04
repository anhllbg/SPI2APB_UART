#!/usr/bin/env bash
set -euo pipefail
repo="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo"
: "${PDK_ROOT:?Set PDK_ROOT to the installed SKY130 PDK root}"
python_bin="${UART_PYTHON:-python}"
tag="${1:-uart_eco_$(date +%Y%m%d_%H%M%S)}"
if [[ ! "$tag" =~ ^[A-Za-z0-9_.-]+$ ]]; then
    printf 'Invalid run tag\n' >&2
    exit 1
fi
run="$repo/runs/$tag"
if [[ -e "$run" ]]; then
    printf 'Run already exists: %s\n' "$run" >&2
    exit 1
fi
[[ "$(git -C tt rev-parse HEAD)" == "53ac72e47ea11d042505263ca35e0a7683d12a86" ]]
[[ "$("$python_bin" -m librelane --bare-version)" == "3.0.14" ]]
docker build -f flow/Dockerfile -t uart-librelane:3.0.14 flow
export LIBRELANE_IMAGE_OVERRIDE=uart-librelane:3.0.14
"$python_bin" tt/tt_tool.py --pdk sky130A --create-user-config
mkdir "$run"
"$python_bin" -m librelane --pdk-root "$PDK_ROOT" --docker-no-tty --dockerized \
    --pdk-root "$PDK_ROOT" --pdk sky130A --run-tag "$tag" \
    --force-run-dir "$run" src/config_merged.json 2>&1 | tee "$run.flow.log"
"$python_bin" flow/check_results.py "$run"
gl="$run/gl_test"
mkdir "$gl"
cp test/Makefile test/tb.v test/test.py "$gl/"
cp "$run/final/pnl/tt_um_hust_apb_uart.pnl.v" "$gl/gate_level_netlist.v"
sha256sum "$gl/Makefile" "$gl/tb.v" "$gl/test.py" "$gl/gate_level_netlist.v" \
    > "$gl/inputs.sha256"
git rev-parse HEAD > "$gl/repo_commit.txt"
git status --short > "$gl/repo_status.txt"
(
    cd "$gl"
    export PWD="$gl"
    make SIM=icarus GATES=yes SRC_DIR="$repo/src" PDK_ROOT="$PDK_ROOT" 2>&1 | tee gl_test.log
)
"$python_bin" flow/check_results.py "$run" --gl-results "$gl/results.xml"
printf 'UART_ECO_VERIFIED_RUN=%s\n' "$run"
