// apb_regs: single-clock APB-UART specification 1.1.
// APB4 slave và đệm UART. paddr là địa chỉ byte, dữ liệu bus rộng 32 bit.
// Giao dịch được xử lý ở cạnh lên pclk trong pha ACCESS (PSEL && PENABLE).
module apb_regs (
    input wire pclk, presetn, psel, penable, pwrite,
    input wire [11:0] paddr,
    input wire [3:0] pstrb,
    input wire [31:0] pwdata,
    output wire pready, pslverr,
    output reg [31:0] prdata,
    input wire tx_done, rx_busy, rx_complete,
    input wire [7:0] rx_shift,
    input wire rx_parity_bad, rx_frame_bad,
    output reg [7:0] tx_data,
    output reg [6:0] cfg,
    output reg [15:0] baud,
    output reg [2:0] ier,
    output reg rx_done, parity_err, frame_err, overrun,
    output wire soft_reset, start_tx, write_cfg, write_baud,
    output reg reset_hold
);
    // Bản đồ thanh ghi (offset byte, mỗi địa chỉ cách nhau 4 byte).
    // 0x00 TXDATA [7:0] giữ byte phát. 0x04 RXDATA [7:0] giữ byte nhận, đọc để tiêu thụ.
    // 0x08 CFG [1:0] chọn 5–8 bit dữ liệu, [2] chọn 2 stop, [3] bật parity,
    // [4] chọn even (1) hoặc odd (0), [5] tắt TX và [6] tắt RX.
    // 0x0C CTRL phát lệnh START_TX ở bit 0 và SOFT_RESET ở bit 8. Đọc trả 0.
    // 0x10 STAT chỉ đọc. 0x14 BAUD [15:12] là phần lẻ, [11:0] là phần nguyên.
    // 0x18 IER [2:0] lần lượt bật nhóm lỗi RX, RX_DONE và TX_DONE từ cao xuống thấp.
    localparam [11:0] TXDATA=12'h000, RXDATA=12'h004, CFG=12'h008,
                      CTRL=12'h00c, STAT=12'h010, BAUD=12'h014, IER=12'h018;
    // Đệm RX một byte. rx_done báo ô này đang chứa dữ liệu chưa đọc.
    reg [7:0] rx_data;
    // Gom pwdata[31:16] vào unused_pwdata; mọi trường thanh ghi ghi được đều nằm trong 16 bit thấp.
    wire unused_pwdata = &{1'b0, pwdata[31:16]};
    wire unused_pstrb = &{1'b0, pstrb[3:2]};
    // PREADY luôn ở mức 1. reset_hold chặn dữ liệu, lỗi và tác dụng phụ APB
    // trong một chu kỳ pclk hồi phục sau khi nhận lệnh reset mềm.
    wire access = presetn && !reset_hold && psel && penable;
    // Mỗi lệnh CTRL chỉ có hiệu lực nếu byte chứa bit lệnh được chọn bởi PSTRB.
    // Nếu gửi cả hai lệnh, reset mềm được chấp nhận ngay cả khi TX đang bận
    // và nhánh reset trong uart_tx sẽ ưu tiên hơn start_tx.
    assign soft_reset = access && pwrite && paddr == CTRL && pstrb[1] && pwdata[8];
    wire start_cmd = pstrb[0] && pwdata[0];
    // Gộp byte mới với byte giữ lại trước khi kiểm tra bộ chia của giá trị BAUD mới.
    wire [15:0] baud_next = {pstrb[1] ? pwdata[15:8] : baud[15:8],
                             pstrb[0] ? pwdata[7:0] : baud[7:0]};
    reg error;
    // write_ok cho phép cập nhật thanh ghi. write_cfg/write_baud báo cho
    // các khối dùng cấu hình rằng phần mềm vừa ghi vào byte có hiệu lực.
    wire write_ok = access && pwrite && !error;
    wire read_rx = access && !pwrite && paddr == RXDATA;
    assign write_baud = write_ok && paddr == BAUD && (|pstrb[1:0]);
    assign write_cfg = write_ok && paddr == CFG && pstrb[0];

    assign pready = 1'b1;
    assign pslverr = access && error;
    assign start_tx = write_ok && paddr == CTRL && start_cmd;
    // Ghi RXDATA/STAT luôn báo lỗi. Địa chỉ lạ báo lỗi khi đọc lẫn ghi.
    // Với byte có strobe, TXDATA/START kiểm tra TX bận, CFG/BAUD kiểm tra
    // cả TX và RX. BAUD còn yêu cầu phần nguyên của giá trị mới khác 0.
    always @* begin
        error = 1'b0;
        case (paddr)
            TXDATA: error = pwrite && pstrb[0] && !tx_done;
            RXDATA, STAT: error = pwrite;
            CTRL: error = pwrite && !soft_reset && start_cmd && !tx_done;
            CFG: error = pwrite && pstrb[0] && (!tx_done || rx_busy);
            BAUD: error = pwrite && (|pstrb[1:0]) &&
                          (!tx_done || rx_busy || baud_next[11:0] == 12'd0);
            IER: error = 1'b0;
            default: error = 1'b1;
        endcase
    end

    // Multiplexer đọc APB. Byte RXDATA trả về là dữ liệu đang lưu tại thời điểm đọc.
    // STAT từ bit 7 về 0: overrun, frame_err, rx_dis, tx_dis, rx_busy,
    // parity_err, rx_done, tx_done. Các bit cao của PRDATA điền 0.
    always @* begin
        prdata = 32'd0;
        if (access && !pwrite) begin
            case (paddr)
                TXDATA: prdata = {24'd0,tx_data};
                RXDATA: prdata = {24'd0,rx_data};
                CFG: prdata = {25'd0,cfg};
                STAT: prdata = {24'd0,overrun,frame_err,cfg[6:5],
                                rx_busy,parity_err,rx_done,tx_done};
                BAUD: prdata = {16'd0,baud};
                IER: prdata = {29'd0,ier};
                default: prdata = 32'd0;
            endcase
        end
    end

    // Ghi CTRL.SOFT_RESET tạo tác dụng tại cạnh hiện tại và giữ reset_hold
    // thêm một chu kỳ. presetn là reset cứng bất đồng bộ, tích cực mức thấp.
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) reset_hold <= 1'b0;
        else reset_hold <= soft_reset;
    end

    // Reset cứng và reset mềm nạp cùng giá trị khởi tạo cho các thanh ghi.
    // BAUD mặc định 0x900D tương ứng bộ chia tick 13 + 9/16.
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            tx_data <= 8'd0;
            rx_data <= 8'd0;
            cfg <= 7'd0;
            baud <= 16'h900d;
            ier <= 3'd0;
            rx_done <= 1'b0;
            parity_err <= 1'b0;
            frame_err <= 1'b0;
            overrun <= 1'b0;
        end else if (soft_reset) begin
            tx_data <= 8'd0;
            rx_data <= 8'd0;
            cfg <= 7'd0;
            baud <= 16'h900d;
            ier <= 3'd0;
            rx_done <= 1'b0;
            parity_err <= 1'b0;
            frame_err <= 1'b0;
            overrun <= 1'b0;
        end else begin
            if (write_cfg) cfg <= pwdata[6:0];
            if (write_baud) baud <= baud_next;
            if (write_ok && pstrb[0] && paddr == TXDATA) tx_data <= pwdata[7:0];
            if (write_ok && pstrb[0] && paddr == IER) ier <= pwdata[2:0];

            // Đọc RXDATA xóa cờ dữ liệu và cả ba cờ lỗi RX.
            // Byte lưu được giữ lại cho tới khi có byte mới hoặc reset.
            if (read_rx) begin
                rx_done <= 1'b0;
                parity_err <= 1'b0;
                frame_err <= 1'b0;
                overrun <= 1'b0;
            end
            // Đệm đầy thì giữ byte/cờ lỗi cũ và đặt overrun. Nếu cùng cạnh
            // có lệnh đọc, APB lấy byte cũ và RX thay bằng byte mới cùng cờ của nó.
            if (rx_complete) begin
                if (rx_done && !read_rx) begin
                    overrun <= 1'b1;
                end else begin
                    rx_data <= rx_shift;
                    rx_done <= 1'b1;
                    parity_err <= rx_parity_bad;
                    frame_err <= rx_frame_bad;
                end
            end
        end
    end


endmodule
