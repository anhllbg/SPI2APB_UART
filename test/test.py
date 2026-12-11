# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

"""External-pin integration checks shared by RTL and functional GL simulation.

SPI mode 0, MSB first: command[7]=write, command[6:4]=reserved,
command[3:0]=word address; then 8 dummy, 32 data and 8 status bits.
These checks cover 8N1 UART and selected register/error behavior, not the
complete UART specification or timing simulation with annotated SDF.
"""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import FallingEdge, Timer

CLK_NS = 40
SPI_HALF_NS = 200
BAUD_INTEGER = 13
BIT_NS = CLK_NS * 16 * BAUD_INTEGER
TXDATA, RXDATA, CFG, CTRL, STAT, BAUD, IER = range(0, 0x1C, 4)


class Pins:
    def __init__(self, dut):
        self.dut = dut
        self.inputs = 0x05  # RX idle=1, CTS_N=0, SPI_CS_N=1, SCLK=0.

    def set_input(self, bit, value):
        self.inputs = (self.inputs & ~(1 << bit)) | (int(value) << bit)
        self.dut.ui_in.value = self.inputs

    def output(self, bit):
        return (int(self.dut.uo_out.value) >> bit) & 1

    async def reset(self):
        self.dut.clk.value = 0
        self.dut.rst_n.value = 0
        self.dut.ena.value = 1
        self.dut.ui_in.value = self.inputs
        self.dut.uio_in.value = 0
        cocotb.start_soon(Clock(self.dut.clk, CLK_NS, unit="ns").start())
        await Timer(12 * CLK_NS, unit="ns")
        # Drive/reset and sample away from the DUT's rising clock/NBA updates.
        await FallingEdge(self.dut.clk)
        await Timer(2, unit="ns")
        assert int(self.dut.uo_out.value) == 0x0B, "reset TX/RTS_N/TX_DONE"
        self.dut.rst_n.value = 1
        await Timer(12 * CLK_NS, unit="ns")
        assert int(self.dut.uo_out.value) == 0x09, "idle outputs after reset"
        assert int(self.dut.uio_out.value) == 0
        assert int(self.dut.uio_oe.value) == 0

    async def spi(self, command, data=0):
        request = (command << 48) | ((data & 0xFFFFFFFF) << 8)
        response = 0
        self.set_input(3, 0)
        self.set_input(2, 0)
        await Timer(2 * SPI_HALF_NS, unit="ns")
        for bit in range(55, -1, -1):
            self.set_input(4, (request >> bit) & 1)
            await Timer(SPI_HALF_NS, unit="ns")
            self.set_input(3, 1)
            await Timer(SPI_HALF_NS // 2, unit="ns")
            response = (response << 1) | self.output(2)
            await Timer(SPI_HALF_NS // 2, unit="ns")
            self.set_input(3, 0)
        await Timer(2 * SPI_HALF_NS, unit="ns")
        self.set_input(2, 1)
        self.set_input(4, 0)
        await Timer(2 * SPI_HALF_NS, unit="ns")
        assert self.output(2) == 0, "MISO idle after CS_N deassertion"
        return response

    async def read(self, address):
        response = await self.spi(address >> 2)
        assert response & 0xFF == 0, f"SPI read status at {address:#x}"
        assert response >> 40 == 0, "SPI header/dummy response must be zero"
        return (response >> 8) & 0xFFFFFFFF

    async def write(self, address, data):
        response = await self.spi(0x80 | (address >> 2), data)
        assert response == 0, f"SPI write response at {address:#x}: {response:#x}"

    async def receive_tx(self, expected):
        # Poll public TX pin; no RTL hierarchy is used in gate-level checks.
        for _ in range(5000):
            if self.output(0) == 0:
                break
            await Timer(CLK_NS, unit="ns")
        else:
            raise AssertionError("UART TX did not start within 200 us")
        await Timer(BIT_NS // 2, unit="ns")
        assert self.output(0) == 0, "UART TX start bit"
        for bit in range(8):
            await Timer(BIT_NS, unit="ns")
            assert self.output(0) == ((expected >> bit) & 1), (
                f"UART TX byte {expected:#04x}, bit {bit}"
            )
        await Timer(BIT_NS, unit="ns")
        assert self.output(0) == 1, "UART TX stop bit"
        await Timer(BIT_NS, unit="ns")
        assert self.output(3) == 1, "TX_DONE after stop bit"

    async def send_rx(self, data):
        self.set_input(0, 0)
        await Timer(BIT_NS, unit="ns")
        for bit in range(8):
            self.set_input(0, (data >> bit) & 1)
            await Timer(BIT_NS, unit="ns")
        self.set_input(0, 1)
        await Timer(2 * BIT_NS, unit="ns")


@cocotb.test(timeout_time=2000, timeout_unit="us")
async def registers_and_spi_errors(dut):
    pins = Pins(dut)
    await pins.reset()
    for address, expected in [(TXDATA, 0), (RXDATA, 0), (CFG, 0),
                              (CTRL, 0), (STAT, 1), (BAUD, 0x900D), (IER, 0)]:
        assert await pins.read(address) == expected, f"reset register {address:#x}"
    await pins.write(CFG, 3)
    await pins.write(BAUD, BAUD_INTEGER)
    await pins.write(IER, 1)
    assert await pins.read(CFG) == 3
    assert await pins.read(BAUD) == BAUD_INTEGER
    assert await pins.read(IER) == 1
    assert pins.output(6) == 1, "TX-ready IRQ when enabled"
    await pins.write(IER, 0)
    assert pins.output(6) == 0, "IRQ masking"
    assert await pins.spi(0x10) == 2, "reserved command error"
    assert await pins.spi(0x07) == 1, "unmapped APB address error"
    assert await pins.spi(0x81, 0x55) == 1, "write to RXDATA must error"
    assert await pins.spi(0x85, 0) == 1, "zero baud integer must error"
    assert await pins.read(BAUD) == BAUD_INTEGER, "invalid write preserves BAUD"


@cocotb.test(timeout_time=2000, timeout_unit="us")
async def uart_tx_8n1(dut):
    pins = Pins(dut)
    await pins.reset()
    await pins.write(CFG, 3)
    await pins.write(BAUD, BAUD_INTEGER)
    for data in [0x00, 0xA5, 0xFF]:
        await pins.write(TXDATA, data)
        monitor = cocotb.start_soon(pins.receive_tx(data))
        await pins.write(CTRL, 1)
        await monitor
        assert await pins.read(STAT) == 1, "TX idle status after frame"


@cocotb.test(timeout_time=2000, timeout_unit="us")
async def uart_rx_8n1(dut):
    pins = Pins(dut)
    await pins.reset()
    await pins.write(CFG, 3)
    await pins.write(BAUD, BAUD_INTEGER)
    await pins.write(IER, 2)
    for data in [0x3C, 0x00, 0xFF]:
        await pins.send_rx(data)
        assert pins.output(4) == 1, "RX_DONE after frame"
        assert pins.output(1) == 1, "RTS_N blocks another pending byte"
        assert pins.output(5) == 0, "no parity error for 8N1"
        assert pins.output(6) == 1, "RX-ready IRQ"
        assert await pins.read(STAT) == 3, "TX_DONE and RX_DONE status"
        assert await pins.read(RXDATA) == data, "received UART byte"
        assert pins.output(4) == 0, "RXDATA read clears RX_DONE"
        assert pins.output(1) == 0, "RXDATA read releases RTS_N"
        assert pins.output(6) == 0, "RXDATA read clears RX IRQ"
