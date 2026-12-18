// Synchronize one asynchronous input. Both stages use pclk.
// Đồng bộ một tín hiệu 1 bit từ chân ngoài vào pclk. FF meta lấy mẫu
// đầu tiên, FF dout lấy lại ở cạnh sau để giảm nguy cơ metastability.
module sync_2ff (
    input wire pclk, presetn, din,
    output reg dout
);
    // Hai tầng reset về 1, tương ứng RX ở idle và CTS_N chưa cho phép phát.
    reg meta;
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            meta <= 1'b1;
            dout <= 1'b1;
        end else begin
            meta <= din;
            dout <= meta;
        end
    end
endmodule
