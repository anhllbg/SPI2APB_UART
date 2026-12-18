`timescale 1ns/1ps
module de2_spi_uart (
    input  wire CLOCK_50,
    input  wire KEY0_N,
    input  wire UART_RX,
    output wire UART_TX,
    input  wire SPI_SCLK,
    input  wire SPI_MOSI,
    output wire SPI_MISO,
    input  wire SPI_CS_N,
    output wire [8:0] LEDG,
    output wire LCD_ON, LCD_RW, LCD_EN, LCD_RS,
    output wire [7:0] LCD_DATA
);
    wire clk_25, pll_locked;
    wire [7:0] ui_in, uo_out;
    wire [7:0] unused_io, unused_oe;
    reg [2:0] reset_pipe;
    wire release_ok = KEY0_N && pll_locked;
    wire reset_n = reset_pipe[2];

    // Tạo clk_25 từ CLOCK_50 và theo dõi tín hiệu khóa PLL.
    pll_25mhz u_pll (.clk_50(CLOCK_50), .clk_25(clk_25), .locked(pll_locked));

    // Xóa reset_pipe ngay khi nhấn KEY0 hoặc mất khóa PLL.
    // Nhả reset_n theo clk_25 sau ba cạnh lên để các khối cùng khởi động.
    always @(posedge clk_25 or negedge release_ok) begin
        if (!release_ok)
            reset_pipe <= 3'b000;
        else
            reset_pipe <= {reset_pipe[1:0], 1'b1};
    end

    // Nối chân JP5 vào giao diện Tiny Tapeout. Giữ CTS_N = 0 để cho phép phát.
    assign ui_in = {3'b000, SPI_MOSI, SPI_SCLK, SPI_CS_N, 1'b0, UART_RX};
    tt_um_hust_apb_uart u_tt (
        .clk(clk_25), .rst_n(reset_n), .ena(1'b1),
        .ui_in(ui_in), .uo_out(uo_out),
        .uio_in(8'd0), .uio_out(unused_io), .uio_oe(unused_oe)
    );
    assign UART_TX = uo_out[0];
    assign SPI_MISO = uo_out[2];

    // Theo dõi hai đường UART độc lập mà không can thiệp vào cầu SPI hoặc thanh ghi APB.
    wire [127:0] rx_line, tx_line;
    lcd_display u_display (
        .clk(clk_25), .reset_n(reset_n), .uart_rx_pin(UART_RX), .uart_tx_pin(UART_TX),
        .rx_line(rx_line), .tx_line(tx_line)
    );

    // Ghi RX ở dòng trên, TX ở dòng dưới của LCD có sẵn trên DE2-115.
    lcd_controller u_lcd (
        .clk(clk_25), .reset_n(reset_n), .rx_line(rx_line), .tx_line(tx_line),
        .lcd_on(LCD_ON), .lcd_rw(LCD_RW), .lcd_en(LCD_EN),
        .lcd_rs(LCD_RS), .lcd_data(LCD_DATA)
    );

    // Giữ đèn RX, TX và IRQ sáng khoảng 150 ms để nhìn thấy xung ngắn.
    wire tx_done = uo_out[3];
    wire rx_done = uo_out[4];
    wire irq = uo_out[6];
    reg [21:0] rx_light, tx_light, irq_light;
    reg [24:0] heartbeat;
    reg parity_seen;
    localparam [21:0] LIGHT_TIME = 22'd3750000;
    always @(posedge clk_25 or negedge reset_n) begin
        if (!reset_n) begin
            heartbeat <= 25'd0;
            rx_light <= 22'd0;
            tx_light <= 22'd0;
            irq_light <= 22'd0;
            parity_seen <= 1'b0;
        end else begin
            heartbeat <= heartbeat + 1'b1;
            if (rx_done) rx_light <= LIGHT_TIME;
            else if (rx_light != 0) rx_light <= rx_light - 1'b1;
            if (!tx_done) tx_light <= LIGHT_TIME;
            else if (tx_light != 0) tx_light <= tx_light - 1'b1;
            if (irq) irq_light <= LIGHT_TIME;
            else if (irq_light != 0) irq_light <= irq_light - 1'b1;
            if (uo_out[5]) parity_seen <= 1'b1;
        end
    end

    // Hiển thị trạng thái ra LEDG, không đưa các bộ đếm LED vào đường dữ liệu.
    assign LEDG[0] = pll_locked;
    assign LEDG[1] = reset_n;
    assign LEDG[2] = tx_done;
    assign LEDG[3] = ~uo_out[1];  // RTS_N thấp khi sẵn sàng nhận.
    assign LEDG[4] = (rx_light != 0);
    assign LEDG[5] = (tx_light != 0);
    assign LEDG[6] = (irq_light != 0);
    assign LEDG[7] = parity_seen;
    assign LEDG[8] = heartbeat[24];
endmodule
