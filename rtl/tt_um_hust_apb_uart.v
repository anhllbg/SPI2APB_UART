// Top Tiny Tapeout. Host SPI truy cập thanh ghi UART qua bus APB nội bộ.
// clk cấp cho cả cầu lẫn UART. rst_n là reset cứng tích cực mức thấp.
// ui_in[4:0] lần lượt từ cao xuống thấp: MOSI, SCLK, CS_N, CTS_N, RX.
// uo_out[6:0] lần lượt: IRQ, PARITY_ERR, RX_DONE, TX_DONE, MISO, RTS_N, TX.
module tt_um_hust_apb_uart (
    input wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input wire [7:0] uio_in,
    output wire [7:0] uio_out, uio_oe,
    input wire ena, clk, rst_n
);
    // Dây APB nối master spi2apb với slave apb_uart_core.
    wire psel, penable, pwrite, pready, pslverr;
    wire [11:0] paddr;
    wire [3:0] pstrb;
    wire [31:0] prdata, pwdata;
    // Gom ui_in[7:5], uio_in và ena vào unused_inputs; các chân này không tham gia chế độ UART hiện tại.
    wire unused_inputs = &{1'b0, ui_in[7:5], uio_in, ena};
    // Đặt các đầu ra dự phòng về 0 và tắt driver toàn bộ chân UIO.
    assign uio_out = 8'd0;
    assign uio_oe = 8'd0;
    assign uo_out[7] = 1'b0;

    // Chân SPI được gom ở bridge. Phản hồi APB đi ngược về host qua MISO.
    spi2apb bridge (
        clk, rst_n, ui_in[2], ui_in[3], ui_in[4], uo_out[2],
        psel, penable, pwrite, paddr, pstrb, pwdata, prdata, pready, pslverr
    );
    // Core điều khiển TX/RX và đưa các cờ trạng thái ra chân chuyên dụng.
    apb_uart_core core (
        clk, rst_n, psel, penable, pwrite, paddr, pstrb, pwdata,
        pready, pslverr, prdata, ui_in[0], ui_in[1], uo_out[0], uo_out[1],
        uo_out[6], uo_out[3], uo_out[4], uo_out[5]
    );
endmodule
