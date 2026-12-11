## How it works

This project connects an APB UART peripheral to the Tiny Tapeout pins through
an SPI-to-APB bridge. The top module is `tt_um_hust_apb_uart`. The system clock
is 25 MHz (40 ns). UART transmit and receive have separate data paths; APB
register accesses configure the peripheral and read its status.

The implementation uses SKY130A with the high-density standard-cell library.
The physical flow applies checked buffer/logic resizing and clock-tree ECOs,
then reroutes and extracts parasitics before STA across nine RC/PVT corners.
See `flow/README.md` in the repository for the reproducible build procedure.

### Pin mapping

| Pin | Function |
| --- | --- |
| ui_in[0] | UART RX |
| ui_in[1] | CTS_N |
| ui_in[2] | SPI_CS_N |
| ui_in[3] | SPI_SCLK |
| ui_in[4] | SPI_MOSI |
| uo_out[0] | UART TX |
| uo_out[1] | RTS_N |
| uo_out[2] | SPI_MISO |
| uo_out[3] | TX_DONE |
| uo_out[4] | RX_DONE |
| uo_out[5] | PARITY_ERR |
| uo_out[6] | IRQ |

The remaining dedicated pins are unused. `clk`, active-low `rst_n`, and `ena`
use the standard Tiny Tapeout interface.

## How to test

Use the existing cocotb tests in `test/test.py`. They exercise register accesses
and SPI error handling, UART transmission in 8N1 format, and UART reception in
8N1 format through the external pins. The testbench connects the power ports
when gate-level simulation is selected.

For a complete local RTL-to-GDS build, physical checks, and gate-level test,
activate the configured Python environment, set `PDK_ROOT`, and run
`bash flow/run.sh` from the repository root. The script creates a fresh run
directory, tests its final powered netlist, and saves JSON verification reports.

The gate-level tests use functional cell models with unit delay. Post-routing
timing is checked separately by STA. Passing these tests describes the cases
implemented in the current test suite.

For hardware experiments, provide the system clock and reset, connect an SPI
host to the SPI pins, and connect a UART peer to TX/RX. Use the SPI transactions
in `test/test.py` as the reference for programming and reading the peripheral.
Keep unused inputs at defined logic levels.

## External hardware

An SPI host and UART peer are needed to exercise the external interfaces.
Clock, reset, power, and project selection are supplied by the Tiny Tapeout
carrier setup. Use interfaces compatible with that carrier's electrical levels.
