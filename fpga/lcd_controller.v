`timescale 1ns/1ps
module lcd_controller (
    input wire clk, reset_n,
    input wire [127:0] rx_line, tx_line,
    output wire lcd_on, lcd_rw,
    output reg lcd_en, lcd_rs,
    output reg [7:0] lcd_data
);
    localparam [1:0] LOAD = 0, RAISE_EN = 1, LOWER_EN = 2;
    localparam [5:0] ROW_RX = 8, ROW_TX = 25, LAST = 41;
    reg [4:0] divider;
    reg [15:0] wait_us;
    reg [1:0] phase;
    reg [5:0] step;
    reg [127:0] row_data, saved_tx;

    // Cấp nguồn LCD và giữ RW thấp để chỉ ghi trên bus dữ liệu 8 bit.
    assign lcd_on = 1'b1;
    assign lcd_rw = 1'b0;

    // Chia 25 chu kỳ clk thành một nhịp 1 us, không tạo miền clock mới.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            divider <= 0;
        else if (divider == 24)
            divider <= 0;
        else
            divider <= divider + 1'b1;
    end

    // Chờ LCD ổn định 50 ms sau reset. Đặt RS và DATA trước khi nâng EN.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            lcd_en <= 0;
            lcd_rs <= 0;
            lcd_data <= 0;
            phase <= LOAD;
            step <= 0;
            wait_us <= 16'd50000;
            row_data <= 0;
            saved_tx <= 0;
        end else if (divider == 24) begin
            if (wait_us != 0)
                wait_us <= wait_us - 1'b1;
            else begin
                case (phase)
                    LOAD: begin
                        lcd_rs <= 0;
                        phase <= RAISE_EN;
                        case (step)
                            // Chọn bus 8 bit, hai dòng, xóa một lần và tắt con trỏ.
                            0, 1, 2: lcd_data <= 8'h30;
                            3: lcd_data <= 8'h38;
                            4: lcd_data <= 8'h08;
                            5: lcd_data <= 8'h01;
                            6: lcd_data <= 8'h06;
                            7: lcd_data <= 8'h0C;

                            // Chốt cả hai dòng cùng lúc để dữ liệu mới không làm thay đổi nửa dòng.
                            ROW_RX: begin
                                lcd_data <= 8'h80;
                                row_data <= rx_line;
                                saved_tx <= tx_line;
                            end
                            ROW_TX: begin
                                lcd_data <= 8'hC0;
                                row_data <= saved_tx;
                            end
                            default: begin
                                lcd_rs <= 1;
                                lcd_data <= row_data[127:120];
                                row_data <= {row_data[119:0], 8'h20};
                            end
                        endcase
                    end
                    RAISE_EN: begin
                        lcd_en <= 1;
                        phase <= LOWER_EN;
                    end

                    // Hạ EN sau 1 us để LCD chốt byte. Chờ lâu hơn cho lệnh khởi tạo và xóa.
                    LOWER_EN: begin
                        lcd_en <= 0;
                        phase <= LOAD;
                        case (step)
                            0: wait_us <= 16'd5000;
                            1, 2: wait_us <= 16'd200;
                            5: wait_us <= 16'd3000;
                            default: wait_us <= 16'd60;
                        endcase
                        if (step == LAST) step <= ROW_RX;
                        else step <= step + 1'b1;
                    end
                    default: phase <= LOAD;
                endcase
            end
        end
    end
endmodule
