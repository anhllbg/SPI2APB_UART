// uart_tx: single-clock APB-UART specification 1.1.
// Phát một khung UART: start 0, 5–8 bit dữ liệu LSB trước,
// parity tùy cấu hình, rồi 1 hoặc 2 stop bit mức 1. Mỗi bit dài 16 tick.
module uart_tx (
    input wire pclk, presetn, soft_reset, tick, start_tx, cts_sync,
    input wire [7:0] tx_data,
    input wire [6:0] cfg,
    output reg tx,
    output wire tx_done
);
    localparam [2:0] IDLE=0, WAIT_CTS=1, START=2, DATA=3, PARITY=4, STOP=5;
    reg [2:0] tx_state, tx_idx;
    reg [3:0] tx_phase;
    reg tx_parity, tx_second_stop;
    // Ghi nhận cfg[6] (rx_dis) không dùng trong TX; cfg[5] (tx_dis) điều khiển việc tắt TX.
    wire unused_cfg = &{1'b0, cfg[6]};
    // Chỉ số bit cuối lần lượt là 4..7. tx_done là mức báo TX rảnh.
    // Từ lúc vào WAIT_CTS tới hết stop cuối, tx_done ở mức 0.
    wire [2:0] last_bit = 3'd4 + {1'b0,cfg[1:0]};
    assign tx_done = tx_state == IDLE;
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            tx <= 1'b1;
            tx_state <= IDLE;
            tx_phase <= 4'd0;
            tx_idx <= 3'd0;
            tx_parity <= 1'b0;
            tx_second_stop <= 1'b0;
        end else if (soft_reset) begin
            // Reset mềm đưa TX về idle mức 1 và hủy khung đang phát.
            tx <= 1'b1;
            tx_state <= IDLE;
            tx_phase <= 4'd0;
            tx_idx <= 3'd0;
            tx_parity <= 1'b0;
            tx_second_stop <= 1'b0;
        end else if (tx_state == IDLE) begin
            // Nhận START_TX ngay tại cạnh pclk nếu TX được bật.
            if (start_tx && !cfg[5])
                tx_state <= WAIT_CTS;
        end else if (tx_state == WAIT_CTS) begin
            // Bắt đầu phát tại tick có CTS_N = 0. Các bit còn lại của khung
            // chạy theo tick sau khi đã rời WAIT_CTS.
            if (!cts_sync && tick) begin
                tx <= 1'b0;
                tx_state <= START;
                tx_phase <= 4'd0;
                tx_idx <= 3'd0;
                // Khởi tạo 0 cho even và 1 cho odd. XOR từng bit dữ liệu
                // cho ra bit parity cần phát sau bit dữ liệu cuối.
                tx_parity <= !cfg[4];
                tx_second_stop <= 1'b0;
            end
        end else if (tick) begin
            // Bộ đếm 4 bit tự quay về 0 ở tick thứ 16, đúng ranh giới
            // chuyển từ bit đang phát sang bit kế tiếp.
            tx_phase <= tx_phase + 4'd1;
            if (tx_phase == 4'd15) begin
                case (tx_state)
                    // Start đã giữ đủ 16 tick, đặt bit dữ liệu thấp nhất lên TX.
                    START: begin
                        tx <= tx_data[0];
                        tx_parity <= tx_parity ^ tx_data[0];
                        tx_state <= DATA;
                    end
                    DATA: begin
                        // Hết DATA thì phát parity nếu bật, hoặc vào STOP ngay.
                        if (tx_idx == last_bit) begin
                            tx <= cfg[3] ? tx_parity : 1'b1;
                            tx_state <= cfg[3] ? PARITY : STOP;
                        end else begin
                            tx_idx <= tx_idx + 3'd1;
                            tx <= tx_data[tx_idx + 3'd1];
                            tx_parity <= tx_parity ^ tx_data[tx_idx + 3'd1];
                        end
                    end
                    PARITY: begin
                        tx <= 1'b1;
                        tx_state <= STOP;
                    end
                    // Nếu cấu hình 2 stop bit, giữ TX ở 1 thêm một khoảng 16 tick.
                    STOP: begin
                        if (cfg[2] && !tx_second_stop)
                            tx_second_stop <= 1'b1;
                        else tx_state <= IDLE;
                    end
                    default: tx_state <= IDLE;
                endcase
            end
        end
    end


endmodule
