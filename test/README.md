# APB-UART Tiny Tapeout integration tests

The cocotb tests drive only the public Tiny Tapeout ports of
`tt_um_hust_apb_uart`. The RTL and functional gate-level runs use the same tests.

Checks: reset/register defaults, SPI register reads/writes, selected command/APB
errors, IRQ masking, TX 8N1 for 00/A5/FF, and RX 8N1 for 3C/00/FF including
RXDATA read-to-clear and RTS/IRQ behavior. Clock: 25 MHz; SPI: 2.5 MHz; UART
serial tests use BAUD=0x000D (13 clocks/tick, 16 ticks/bit).

This is a focused integration check, not the full specification testplan or
SDF timing simulation. The template GL workflow uses FUNCTIONAL cell models
and UNIT_DELAY; it does not annotate extracted SDF.

## RTL simulation (Ubuntu/WSL)

From the repository root, activate your configured Python virtual environment
(with cocotb and Icarus Verilog available) and run from `test/`:

```sh
source ~/venvs/tt-uart/bin/activate
cd test
make -B
python -m cocotb_tools.check_results results.xml
```

## Functional gate-level simulation

Set `PDK_ROOT` to the installed SKY130 PDK root and copy the powered netlist
from the intended physical run (`<run-name>`) to `test/gate_level_netlist.v`:

```sh
export PDK_ROOT="$HOME/.ciel"
cd test
cp ../runs/<run-name>/final/pnl/tt_um_hust_apb_uart.pnl.v gate_level_netlist.v
make -B GATES=yes
python -m cocotb_tools.check_results results.xml
```

Post-routing timing is checked separately by STA across the 9 RC/PVT corners
in the physical flow (`flow/README.md`); functional gate-level simulation here
does not replace STA or full specification signoff.

On GitHub, the `gl_test` action obtains the powered netlist from that workflow's
GDS artifact automatically. Download `test-results` or `gatelevel_test_results`
for `tb.fst` and `results.xml`. View the FST waveform with GTKWave or Surfer.
