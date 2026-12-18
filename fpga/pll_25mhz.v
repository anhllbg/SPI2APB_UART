`timescale 1ns/1ps
module pll_25mhz (
    input  wire clk_50,
    output wire clk_25,
    output wire locked
);
    wire [4:0] pll_clk;

    // Chia 50 MHz cho 2 bằng PLL để giữ đúng thời gian bit của UART ở 25 MHz.
    altpll #(
        .intended_device_family("Cyclone IV E"),
        .inclk0_input_frequency(20000),
        .operation_mode("NORMAL"),
        .compensate_clock("CLK0"),
        .clk0_divide_by(2),
        .clk0_multiply_by(1),
        .clk0_duty_cycle(50),
        .clk0_phase_shift("0"),
        .width_clock(5),
        .port_inclk0("PORT_USED"),
        .port_clk0("PORT_USED"),
        .port_locked("PORT_USED"),
        .port_areset("PORT_UNUSED"),
        .lpm_type("altpll")
    ) pll (
        .inclk({1'b0, clk_50}),
        .areset(1'b0),
        .pllena(1'b1),
        .pfdena(1'b1),
        .clkena(6'b111111),
        .extclkena(4'b1111),
        // Để trống cổng tùy chọn để ALTPLL dùng cấu hình cố định, không đổi pha.
        .fbin(), .clkswitch(), .configupdate(),
        .scanclk(), .scanaclr(), .scanclkena(),
        .scanread(), .scanwrite(), .scandata(),
        .phasecounterselect(), .phasestep(), .phaseupdown(),
        .fbmimicbidir(), .extclk(), .clkbad(), .enable0(), .enable1(),
        .activeclock(), .clkloss(), .scandataout(), .scandone(),
        .sclkout0(), .sclkout1(), .phasedone(), .vcooverrange(),
        .vcounderrange(), .fbout(), .fref(), .icdrclk(),
        .clk(pll_clk),
        .locked(locked)
    );
    assign clk_25 = pll_clk[0];
endmodule
