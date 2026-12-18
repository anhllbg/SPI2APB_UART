`timescale 1ns/1ps

module tb_de2_spi_uart;
    reg CLOCK_50, KEY0_N, UART_RX;
    reg SPI_CS_N, SPI_SCLK, SPI_MOSI;
    wire UART_TX, SPI_MISO;
    wire [8:0] LEDG;
    wire LCD_ON, LCD_RW, LCD_EN, LCD_RS;
    wire [7:0] LCD_DATA;
    reg [127:0] line1, line2;
    reg [63:0] init_bytes;
    integer lcd_step, frames;
    time rise_time, write_time, data_time;
    integer errors;
    realtime t_edge;
    reg [31:0] spi_data;
    reg [7:0] echoed_byte;
    localparam real UART_BIT = 1.0e9 / 115200.0;

    // Nối các chân thật của top FPGA để kiểm tra cả PLL, cầu SPI và UART.
    de2_spi_uart dut (
        .CLOCK_50(CLOCK_50), .KEY0_N(KEY0_N),
        .UART_RX(UART_RX), .UART_TX(UART_TX),
        .SPI_CS_N(SPI_CS_N), .SPI_SCLK(SPI_SCLK),
        .SPI_MOSI(SPI_MOSI), .SPI_MISO(SPI_MISO), .LEDG(LEDG),
        .LCD_ON(LCD_ON), .LCD_RW(LCD_RW), .LCD_EN(LCD_EN),
        .LCD_RS(LCD_RS), .LCD_DATA(LCD_DATA)
    );

    // Đảo CLOCK_50 mỗi 10 ns để cấp xung 50 MHz như trên DE2-115.
    always #10 CLOCK_50 = ~CLOCK_50;

    // Đo độ rộng EN và thời điểm dữ liệu ổn định ngay trên các chân LCD.
    always @(LCD_DATA or LCD_RS) data_time = $time;
    always @(posedge LCD_EN) begin
        rise_time = $time;
        if ($time - data_time < 900) begin
            errors = errors + 1;
            $display("ERROR LCD setup");
        end
    end

    // Mô phỏng LCD chốt dữ liệu tại cạnh xuống EN, kiểm tra lệnh và hai địa chỉ dòng.
    always @(negedge LCD_EN or negedge KEY0_N) begin
        if (!KEY0_N) begin
            lcd_step = 0;
            frames = 0;
            init_bytes = 64'h303030380801060C;
            write_time = $time;
            line1 = 0;
            line2 = 0;
        end else if (dut.reset_n === 1'b1) begin
            if (LCD_ON !== 1 || LCD_RW !== 0 || $time - rise_time < 900 ||
                data_time > rise_time || $time - write_time < 60000 ||
                (lcd_step == 0 && $time - write_time < 50000000) ||
                (lcd_step == 1 && $time - write_time < 5000000) ||
                (lcd_step == 2 && $time - write_time < 200000) ||
                (lcd_step == 6 && $time - write_time < 3000000)) begin
                errors = errors + 1;
                $display("ERROR LCD timing/control at step %0d", lcd_step);
            end
            write_time = $time;
            if (lcd_step < 8) begin
                if ({LCD_RS,LCD_DATA} !== {1'b0,init_bytes[63:56]}) begin
                    errors = errors + 1;
                    $display("ERROR LCD init byte %h", LCD_DATA);
                end
                init_bytes = init_bytes << 8;
            end else if (lcd_step == 8 || lcd_step == 25) begin
                if (LCD_RS !== 0 || LCD_DATA !== (lcd_step == 8 ? 8'h80 : 8'hC0)) begin
                    errors = errors + 1;
                    $display("ERROR LCD row address");
                end
            end else begin
                if (LCD_RS !== 1) begin
                    errors = errors + 1;
                    $display("ERROR LCD data expected");
                end
                if (lcd_step < 25) line1 = {line1[119:0], LCD_DATA};
                else line2 = {line2[119:0], LCD_DATA};
            end
            if (lcd_step == 41) begin
                lcd_step = 8;
                frames = frames + 1;
            end else lcd_step = lcd_step + 1;
        end
    end

    // Chờ trọn một lần làm mới sau khung đang ghi rồi so sánh cả 32 ký tự.
    task check_lcd;
        input [127:0] expected_rx, expected_tx;
        integer target;
        begin
            target = frames + 2;
            wait (frames >= target);
            $display("LCD |%s| |%s|", line1, line2);
            if (line1 !== expected_rx || line2 !== expected_tx) begin
                errors = errors + 1;
                $display("ERROR LCD expected |%s| |%s|", expected_rx, expected_tx);
            end
        end
    endtask

    // Giữ CS thấp trong 56 bit, đổi MOSI ở cạnh xuống và lấy mẫu MISO ở cạnh lên.
    // Một chu kỳ SCLK dài 500 ns, tương ứng SPI Mode 0 ở 2 MHz.
    task spi_frame;
        input [7:0] cmd;
        input [31:0] wdata;
        input [31:0] expected_data;
        input [7:0] expected_status;
        reg [55:0] request, response;
        integer i;
        begin
            request = {cmd, 8'h00, wdata, 8'h00};
            SPI_CS_N = 0;
            #500;
            for (i = 55; i >= 0; i = i - 1) begin
                SPI_MOSI = request[i];
                #250;
                SPI_SCLK = 1;
                response[i] = SPI_MISO;
                #250;
                SPI_SCLK = 0;
            end
            #500;
            SPI_CS_N = 1;
            SPI_MOSI = 0;
            #1000;
            spi_data = response[39:8];
            if (response !== {16'h0000, expected_data, expected_status}) begin
                errors = errors + 1;
                $display("ERROR SPI cmd=%h wdata=%h MISO=%h expected=%h",
                         cmd, wdata, response, {16'h0000, expected_data, expected_status});
            end
        end
    endtask

    // Chờ reset_n lên sau khi nhả KEY0_N, rồi đo chu kỳ 25 MHz ở đầu ra PLL.
    task release_key;
        begin
            KEY0_N = 1;
            wait (dut.reset_n === 1'b1);
            repeat (5) @(posedge dut.clk_25);
            t_edge = $realtime;
            @(posedge dut.clk_25);
            if (($realtime - t_edge < 39.99) || ($realtime - t_edge > 40.01)) begin
                errors = errors + 1;
                $display("ERROR clk_25 period=%0.3f ns", $realtime - t_edge);
            end
            if (UART_TX !== 1'b1 || SPI_MISO !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR idle UART_TX=%b SPI_MISO=%b", UART_TX, SPI_MISO);
            end
        end
    endtask

    // Đọc CFG, BAUD, IER và STAT qua SPI để kiểm tra trạng thái mặc định.
    task check_defaults;
        begin
            spi_frame(8'h02, 0, 0, 0);
            spi_frame(8'h05, 0, 32'h900D, 0);
            spi_frame(8'h06, 0, 0, 0);
            spi_frame(8'h04, 0, 1, 0);
        end
    endtask

    // Mô phỏng UART của ESP32 phát một ký tự 8N1, bit thấp trước.
    task send_uart;
        input [7:0] data;
        integer i;
        begin
            UART_RX = 0;
            #(UART_BIT);
            for (i = 0; i < 8; i = i + 1) begin
                UART_RX = data[i];
                #(UART_BIT);
            end
            UART_RX = 1;
            #(UART_BIT);
        end
    endtask

    // Lấy mẫu UART_TX giữa từng bit để kiểm tra start, dữ liệu và stop.
    task check_echo;
        input [7:0] expected;
        integer i;
        reg [7:0] received;
        begin
            @(negedge UART_TX);
            #(UART_BIT / 2.0);
            if (UART_TX !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR start bit");
            end
            for (i = 0; i < 8; i = i + 1) begin
                #(UART_BIT);
                received[i] = UART_TX;
            end
            #(UART_BIT);
            if (received !== expected || UART_TX !== 1'b1) begin
                errors = errors + 1;
                $display("ERROR echo data=%h stop=%b", received, UART_TX);
            end
            #(UART_BIT);
        end
    endtask

    // Gửi một byte qua RX và dùng đúng dữ liệu đọc từ RXDATA để phát lại qua TX.
    task check_exchange;
        input [7:0] data;
        begin
            send_uart(data);
            spi_frame(8'h04, 0, 3, 0);
            // Kiểm tra LED báo RX và IRQ, RTS_N phải lên 1 khi bộ đệm đầy.
            if (LEDG[6] !== 1'b1 || LEDG[4:0] !== 5'b10111 || LEDG[7] !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR LEDG after RX %b", LEDG);
            end
            spi_frame(8'h01, 0, {24'd0, data}, 0);
            echoed_byte = spi_data[7:0];
            spi_frame(8'h04, 0, 1, 0);

            // Kích start_tx và theo dõi UART_TX từ trước khi khung SPI kết thúc.
            spi_frame(8'h80, {24'd0, echoed_byte}, 0, 0);
            fork
                spi_frame(8'h83, 1, 0, 0);
                check_echo(data);
            join
            spi_frame(8'h04, 0, 1, 0);
            // Khi TX xong, ba đèn RX, TX và IRQ vẫn sáng nhờ bộ đếm.
            if (LEDG[7:0] !== 8'b01111111) begin
                errors = errors + 1;
                $display("ERROR LEDG after TX %b", LEDG);
            end
            $display("UART data=%02h RXDATA=%02h LEDG[7:0]=%b", data, echoed_byte, LEDG[7:0]);
        end
    endtask

    initial begin
        errors = 0;
        CLOCK_50 = 0;
        KEY0_N = 0;
        SPI_CS_N = 1;
        SPI_SCLK = 0;
        SPI_MOSI = 0;
        UART_RX = 1;
        #1000;
        release_key;
        check_defaults;

        // Đổi cấu hình rồi ghi CTRL.soft_rst để xác nhận thanh ghi về giá trị reset.
        spi_frame(8'h82, 3, 0, 0);
        spi_frame(8'h85, 32'hC0A2, 0, 0);
        spi_frame(8'h86, 6, 0, 0);
        spi_frame(8'h05, 0, 32'hC0A2, 0);
        spi_frame(8'h83, 32'h0100, 0, 0);
        check_defaults;

        // Gửi lệnh sai và đọc địa chỉ 0x01C để phân biệt cmd_err với pslverr.
        spi_frame(8'h10, 0, 0, 2);
        spi_frame(8'h07, 0, 0, 1);

        // Ghi và đọc lại BAUD, CFG, IER cho 115200 baud, 8N1 và ngắt RX/lỗi.
        spi_frame(8'h85, 32'h900D, 0, 0);
        spi_frame(8'h82, 3, 0, 0);
        spi_frame(8'h86, 6, 0, 0);
        spi_frame(8'h05, 0, 32'h900D, 0);
        spi_frame(8'h02, 0, 3, 0);
        spi_frame(8'h06, 0, 6, 0);

        // Chạy bốn mẫu tự kiểm tra của ESP32 và một ký tự 'A' từ máy tính.
        check_exchange(8'h55);
        check_exchange(8'hA5);
        check_exchange(8'h00);
        check_exchange(8'hFF);
        check_lcd("RX: 0xFF        ", "TX: 0xFF        ");
        check_exchange(8'h41);
        check_lcd("RX: A   0x41    ", "TX: A   0x41    ");

        // Nhận B rồi phát C để phát hiện trường hợp sao chép dòng RX sang TX.
        send_uart("B");
        spi_frame(8'h01, 0, 32'h42, 0);
        spi_frame(8'h80, 32'h43, 0, 0);
        fork
            spi_frame(8'h83, 1, 0, 0);
            check_echo("C");
        join
        check_lcd("RX: AB          ", "TX: AC          ");

        // Bắt đầu chuỗi mới sau byte nhị phân, sau đó thử cuộn quá 12 cột.
        check_exchange(8'h00);
        check_exchange("H");
        check_exchange("E");
        check_exchange("L");
        check_exchange("L");
        check_exchange("O");
        check_exchange(" ");
        check_exchange("H");
        check_exchange("U");
        check_exchange("S");
        check_exchange("T");
        check_lcd("RX: HELLO HUST  ", "TX: HELLO HUST  ");
        check_exchange("1");
        check_exchange("2");
        check_exchange("3");
        check_lcd("RX: ELLO HUST123", "TX: ELLO HUST123");

        // Nhấn KEY0_N khi cấu hình đang khác mặc định để kiểm tra reset phần cứng.
        KEY0_N = 0;
        #1000;
        if (dut.reset_n !== 1'b0 || UART_TX !== 1'b1) begin
            errors = errors + 1;
            $display("ERROR KEY0_N reset");
        end
        release_key;
        check_defaults;

        if (errors == 0)
            $display("PASS tb_de2_spi_uart: PLL, reset, SPI, UART 115200 8N1, LCD 16x2");
        else
            $display("FAIL tb_de2_spi_uart errors=%0d", errors);
        $finish;
    end

    // Cho phép LCD chờ cấp nguồn 50 ms và ghi đủ các khung trước khi hết thời gian.
    initial begin
        #120000000;
        errors = errors + 1;
        $display("FAIL tb_de2_spi_uart timeout");
        $finish;
    end
endmodule
