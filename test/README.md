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

```sh
source ~/venvs/tt-uart/bin/activate
cd /mnt/c/Users/tuana/ttsky-verilog-template/test
make -B
python -m cocotb_tools.check_results results.xml
```

## Functional gate-level simulation

Set PDK_ROOT to the installed SKY130 PDK root and copy the powered netlist from
the intended physical run to `test/gate_level_netlist.v`. For the local baseline:

```sh
export PDK_ROOT="$HOME/.ciel"
cp ../runs/uart_20261203_225217/final/pnl/tt_um_hust_apb_uart.pnl.v gate_level_netlist.v
make -B GATES=yes
python -m cocotb_tools.check_results results.xml
```

On GitHub, the `gl_test` action obtains the powered netlist from that workflow's
GDS artifact automatically. Download `test-results` or `gatelevel_test_results`
for `tb.fst` and `results.xml`. View the FST waveform with GTKWave or Surfer.
