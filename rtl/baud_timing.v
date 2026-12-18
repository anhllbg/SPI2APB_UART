// baud_timing: single-clock APB-UART specification 1.1.
// Tạo tick 16× tốc độ bit UART để TX và RX canh thời điểm xử lý.
// tick chỉ cho phép cập nhật trên pclk. Tất cả thanh ghi vẫn dùng pclk.
module baud_timing (
    input wire pclk, presetn, soft_reset, write_baud,
    input wire [15:0] baud,
    output wire tick
);
    // Gọi I = BAUD[11:0] và F = BAUD[15:12]. Khoảng cách trung bình
    // giữa hai tick là I + F/16 chu kỳ pclk. apb_regs bảo đảm I >= 1.
    reg [11:0] baud_count;
    reg [3:0] baud_acc;
    // Cộng F vào bộ tích lũy 4 bit. Nếu có carry, khoảng hiện tại dài
    // I+1 chu kỳ thay vì I, vì bộ đếm chạy từ 0 đến baud_limit.
    wire [4:0] baud_sum = {1'b0,baud_acc} + {1'b0,baud[15:12]};
    wire [11:0] baud_limit = baud_sum[4] ? baud[11:0] : baud[11:0]-12'd1;
    assign tick = baud_count == baud_limit;
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            baud_count <= 12'd0;
            baud_acc <= 4'd0;
        end else if (soft_reset || write_baud) begin
            // Khởi động lại pha bộ chia khi reset mềm hoặc ghi BAUD hợp lệ.
            baud_count <= 12'd0;
            baud_acc <= 4'd0;
        end else if (tick) begin
            // Mỗi tick kết thúc khoảng đếm và giữ phần dư cho khoảng kế tiếp.
            baud_count <= 12'd0;
            baud_acc <= baud_sum[3:0];
        end else begin
            baud_count <= baud_count + 12'd1;
        end
    end


endmodule
