`timescale 1ns/1ps
module lcd_display (
    input  wire clk, reset_n,
    input  wire uart_rx_pin, uart_tx_pin,
    output wire [127:0] rx_line, tx_line
);
    wire tick, rx_sync;
    wire [95:0] rx_text, tx_text;

    // Tạo nhịp lấy mẫu 16 lần mỗi bit cho cả hai đường UART ở 115200 baud.
    baud_timing u_sample (
        .pclk(clk), .presetn(reset_n), .baud(16'h900D),
        .soft_reset(1'b0), .write_baud(1'b0), .tick(tick)
    );

    // Đồng bộ RX từ ESP32. TX do FPGA phát nên đã cùng miền clock 25 MHz.
    sync_2ff u_sync (.pclk(clk), .presetn(reset_n), .din(uart_rx_pin), .dout(rx_sync));

    // Giải mã riêng từng đường để thấy được cả trường hợp RX và TX khác nhau.
    lcd_uart_line u_rx (
        .clk(clk), .reset_n(reset_n), .tick(tick), .serial_in(rx_sync), .text(rx_text)
    );
    lcd_uart_line u_tx (
        .clk(clk), .reset_n(reset_n), .tick(tick), .serial_in(uart_tx_pin), .text(tx_text)
    );
    assign rx_line = {"RX: ", rx_text};
    assign tx_line = {"TX: ", tx_text};
endmodule

module lcd_uart_line (
    input  wire clk, reset_n, tick, serial_in,
    output wire [95:0] text
);
    wire complete, frame_bad;
    wire [7:0] data;
    reg [95:0] history;
    reg [3:0] count;
    reg [24:0] idle;
    localparam [24:0] ONE_SECOND = 25'd25000000;

    // Dùng lại bộ thu UART 8N1 của dự án, chỉ lấy byte khi bit stop hợp lệ.
    uart_rx u_monitor (
        .pclk(clk), .presetn(reset_n), .soft_reset(1'b0),
        .tick(tick), .rx_sync(serial_in), .write_cfg(1'b0), .write_baud(1'b0),
        .cfg(7'd3), .rx_busy(), .rx_complete(complete), .rx_shift(data),
        .rx_parity_bad(), .rx_frame_bad(frame_bad)
    );

    // Đổi một nhóm 4 bit thành ký tự 0..9 hoặc A..F để hiển thị mã hex.
    function [7:0] hex_char;
        input [3:0] nibble;
        begin
            if (nibble < 10) hex_char = 8'h30 + {4'd0, nibble};
            else hex_char = 8'h37 + {4'd0, nibble};
        end
    endfunction

    // Đếm thời gian im lặng. Sau 1 giây, byte tiếp theo mở chuỗi mới.
    // Nội dung cũ vẫn hiển thị đến khi có dữ liệu thay thế.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            idle <= 0;
        else if (complete && !frame_bad)
            idle <= 0;
        else if (idle < ONE_SECOND)
            idle <= idle + 1'b1;
    end

    // Lưu tối đa 12 ký tự ASCII. Byte ngoài vùng in được hiển thị riêng dưới dạng hex.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            count <= 0;
            history <= {12{8'h20}};
        end else if (complete && !frame_bad) begin
            if (data < 8'h20 || data > 8'h7E) begin
                history <= {"0x", hex_char(data[7:4]), hex_char(data[3:0]), "        "};
                count <= 0;
            end else if (count == 0 || idle == ONE_SECOND) begin
                history <= {data, "           "};
                count <= 1;
            end else if (count < 12) begin
                history[95 - 8 * count -: 8] <= data;
                count <= count + 1'b1;
            end else begin
                history <= {history[87:0], data};
            end
        end
    end

    // Khi chỉ có một ký tự, thêm mã hex vào phần trống bên phải.
    assign text = (count == 1) ?
        {history[95:88], "   0x", hex_char(history[95:92]), hex_char(history[91:88]), "    "} :
        history;
endmodule
