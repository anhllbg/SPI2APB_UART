## How it works

A 56-bit SPI transaction selects an APB register in the UART. The design runs at 25 MHz. TX and RX operate independently with configurable frame length, parity and stop bits. CTS_N gates transmission, and RTS_N indicates receive readiness. The APB registers also expose interrupt masks and error flags.

## How to test

Hold RX, CTS_N and SPI_CS_N high while idle. Pulse rst_n low across several clock edges. Use SPI mode 0, MSB first, with CS_N low for the full frame. Send seven bytes `05 00 00 00 00 00 00`. The four data bytes of the response should be `00 00 90 0D` with a zero status byte. Write CFG with `82 00 00 00 00 03 00` for 8N1. Drive CTS_N low before starting transmission.

## External hardware

An SPI controller and a logic-level UART peer are needed for bidirectional testing. The board demo uses an ESP32 in both roles.
