// Cầu SPI mode 0 sang APB. Mọi thanh ghi dùng pclk, SCLK được lấy mẫu.
// Khung SPI 56 bit, truyền MSB trước: lệnh 8, đệm 8, dữ liệu 32, trạng thái 8.
// Lệnh [7]=1 để ghi, [6:4] dự trữ bằng 0, [3:0] là địa chỉ word APB.
module spi2apb (
    input wire pclk, presetn, spi_cs_n, spi_sclk, spi_mosi,
    output wire spi_miso,
    output wire psel, penable,
    output reg pwrite,
    output reg [11:0] paddr,
    output wire [3:0] pstrb,
    output reg [31:0] pwdata,
    input wire [31:0] prdata,
    input wire pready, pslverr
);
    localparam [1:0] APB_IDLE=0, APB_SETUP=1, APB_ACCESS=2;
    reg cs_meta, cs_sync, sclk_meta, sclk_sync, sclk_prev, mosi_meta, mosi_sync;
    // Số bit đã lấy mẫu trong khung. Tại cạnh lên SCLK, giá trị hiện tại
    // của bit_count là chỉ số của bit sắp nhận, bắt đầu từ 0.
    reg [5:0] bit_count;
    reg [7:0] command_bits;
    // Ghi nhận command_bits[7] không cần đọc; bit R/W đã được chốt từ command_bits[6] khi bit_count=7.
    wire unused_command_bit = &{1'b0, command_bits[7]};
    reg cmd_error, apb_error, miso_bit;
    reg [31:0] response;
    reg [1:0] bus_state;
    // Chỉ số 5 bit tự cuộn modulo 32: bit_count 16..47 chọn response[31:0].
    wire [4:0] response_index = 5'd31 - bit_count[4:0] + 5'd16;

    // MISO về 0 khi CS đã đồng bộ ở mức cao. Độ trễ phụ thuộc bộ đồng bộ.
    // APB ghi dùng đủ 4 byte, APB đọc đưa strobe về 0.
    assign spi_miso = !cs_sync && miso_bit;
    assign psel = bus_state != APB_IDLE;
    assign penable = bus_state == APB_ACCESS;
    assign pstrb = pwrite ? 4'hf : 4'h0;

    // Hai FF cho từng chân SPI vào miền pclk. So sánh sclk_sync với sclk_prev
    // để phát hiện cạnh lên/xuống. Host cần giữ các mức đủ lâu để pclk bắt được.
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            cs_meta <= 1'b1;
            cs_sync <= 1'b1;
            sclk_meta <= 1'b0;
            sclk_sync <= 1'b0;
            sclk_prev <= 1'b0;
            mosi_meta <= 1'b0;
            mosi_sync <= 1'b0;
        end else begin
            cs_meta <= spi_cs_n;
            cs_sync <= cs_meta;
            sclk_meta <= spi_sclk;
            sclk_sync <= sclk_meta;
            sclk_prev <= sclk_sync;
            mosi_meta <= spi_mosi;
            mosi_sync <= mosi_meta;
        end
    end

    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            bit_count <= 6'd0;
            command_bits <= 8'd0;
            cmd_error <= 1'b0;
            apb_error <= 1'b0;
            miso_bit <= 1'b0;
            response <= 32'd0;
            bus_state <= APB_IDLE;
            pwrite <= 1'b0;
            paddr <= 12'd0;
            pwdata <= 32'd0;
        end else begin
            // FSM APB phát SETUP trước ACCESS, giữ ACCESS tới khi PREADY = 1.
            // Khi hoàn tất, chốt PSLVERR và dữ liệu đọc để trả về qua MISO.
            case (bus_state)
                APB_SETUP: bus_state <= APB_ACCESS;
                APB_ACCESS: if (pready) begin
                    bus_state <= APB_IDLE;
                    apb_error <= pslverr;
                    response <= pwrite ? 32'd0 : prdata;
                end
                default: bus_state <= APB_IDLE;
            endcase

            // Nhả CS dọn trạng thái khung SPI. FSM APB ở trên vẫn có thể
            // hoàn tất giao dịch đã khởi động.
            if (cs_sync) begin
                bit_count <= 6'd0;
                cmd_error <= 1'b0;
                apb_error <= 1'b0;
                response <= 32'd0;
                miso_bit <= 1'b0;
            end else if (sclk_sync && !sclk_prev && bit_count < 6'd56) begin
                bit_count <= bit_count + 6'd1;
                if (bit_count < 6'd8) command_bits <= {command_bits[6:0],mosi_sync};
                // Cạnh nhận bit thứ 8 kết thúc byte lệnh. paddr là địa chỉ
                // byte nên nối thêm 2 bit 0 phía thấp. Đọc APB ngay lúc này
                // để có dữ liệu trả trong pha dữ liệu sau 8 bit đệm.
                if (bit_count == 6'd7) begin
                    pwrite <= command_bits[6];
                    paddr <= {6'd0,command_bits[2:0],mosi_sync,2'b00};
                    cmd_error <= |command_bits[5:3];
                    if (!command_bits[6] && !(|command_bits[5:3]))
                        bus_state <= APB_SETUP;
                end
                // Với lệnh ghi, dịch 32 bit dữ liệu vào PWDATA. Sau bit cuối,
                // FSM vào SETUP để pha ACCESS dùng đủ cả 32 bit đã chốt.
                if (bit_count >= 6'd16 && bit_count < 6'd48 && pwrite)
                    pwdata <= {pwdata[30:0],mosi_sync};
                if (bit_count == 6'd47 && pwrite && !cmd_error)
                    bus_state <= APB_SETUP;
            end else if (!sclk_sync && sclk_prev) begin
                // Cập nhật MISO ở cạnh xuống SCLK đã đồng bộ để host đọc ở
                // cạnh lên kế tiếp. Byte trạng thái trả lỗi lệnh ở bit 1 và
                // lỗi APB ở bit 0. MISO trả 0 ngoài các bit phản hồi.
                if (bit_count >= 6'd16 && bit_count < 6'd48)
                    miso_bit <= !cmd_error && !pwrite && response[response_index];
                else if (bit_count == 6'd54) miso_bit <= cmd_error;
                else if (bit_count == 6'd55) miso_bit <= apb_error;
                else miso_bit <= 1'b0;
            end
        end
    end
endmodule
