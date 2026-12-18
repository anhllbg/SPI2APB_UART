# Sơ đồ kiến trúc và dữ liệu — APB–UART

Mở [APB_UART_FUNCTIONAL_DATAFLOW.drawio](APB_UART_FUNCTIONAL_DATAFLOW.drawio), gồm **12 trang: `00 System Context` và11 trang module**. Các trang module giữ nguyên toàn bộ ID gốc (`functional_tt_um_hust_apb_uart` … `functional_sync_2ff`), đã xác nhận mở và chỉnh sửa trực tiếp trong Draw.io (diagrams.net / VS Code Draw.io Integration). Thư mục `modules/` chứa 11 file đồng bộ theo từng trang; `previews/` chứa ảnh xuất SVG/PNG từ engine Draw.io thực tế (`hediet.vscode-drawio-1.24.0`); `PREVIEW_ALL.png` là ảnh tổng hợp.

Bản cập nhật waveform gồm **40 giản đồ từ mô phỏng RTL cho 11 module**, nhúng SVG trực tiếp vào file chính và tô màu14 state thật. [Xem waveform và mã WaveDrom](waveforms/index.html) · [Cách tái tạo và phạm vi kiểm tra](waveforms/README.md). Đã giữ nguyên các chỉnh sửa căn160 đầu I/O mới nhất, nhận bàn giao và ghép11 chỉnh tuyến bằng cell ID. Không thay kiến trúc bằng generator cũ.

## Quy ước trình bày (Presentation Redraw — Style-Gate Addendum)

- **Ngôn ngữ & mật độ trong hình:** toàn bộ tên khối/vùng/tín hiệu trong hình dùng tiếng Anh ngắn gọn (tên chức năng hoặc ký hiệu phần cứng chuẩn như `Accumulator`, `Baud Counter`, `Meta FF`, `Output FF`, `MUX`, `+`, `-1`, `==`, `!=`, `AND`, `OR`, `XOR`, `NOT`), **không** đưa bảng cập nhật thanh ghi, đoạn giải thích, số dòng code hay chú thích Việt hóa vào bên trong hình.
- **Bố cục các trang module: 36 vùng trên11 trang —25 vùng kiến trúc/trạng thái và11 vùng Waveforms; trang00 là một hình tổng quan riêng:**
  - **8 module không có FSM (`01`, `02`, `03`, `05`, `06`, `09`, `10`, `11`):** có **2 vùng kiến trúc gọn** — `System Context` (khung nét đứt `#2563EB`) và `Architecture` (khung nét đứt `#0D9488`). Có thêm vùng Waveforms riêng; không bịa FSM hoặc bảng trạng thái.
  - **3 module có FSM mã hóa thực (`04 spi2apb`, `07 uart_tx`, `08 uart_rx`):** có **3 vùng kiến trúc/trạng thái** — `System Context`, `Architecture` (tách rõ khung nét đứt `DATAPATH` và `CONTROL FSM` với tín hiệu điều khiển/trạng thái trực giao), và `State Diagram` (khung nét đứt `#D97706`, oval chỉ ghi tên trạng thái).
- Chỉ tô màu các khối trong sơ đồ tổng thể nhiều instance trên trang 00, 01 và 03. Các sơ đồ chi tiết và wrapper một instance dùng khối nền trắng, viền đen.
- Hình tổng thể trang 01 và 03 giữ màu dây theo nhóm tín hiệu. Sơ đồ chi tiết giữ dây đen, chữ Arial và vạch chéo kèm độ rộng bit. Các FSM giữ 14 trạng thái màu pastel, cung tự lặp và màu trạng thái riêng. Waveform dùng chữ Arial thường màu xanh và chỉ tô từng ô tín hiệu quan trọng.

Tên khối trong vùng Architecture dùng Arial đậm, tên tín hiệu và số bit dùng Arial thường. Cỡ chữ được điều chỉnh theo tỉ lệ của từng hình trong PowerPoint. Số bit dùng cùng cỡ trong mỗi hình, tương đương khoảng 5,5 pt trên slide 4:3. Các nhãn ở chân hẹp được căn riêng để tránh chạm dây. Trang 01 và 02 hiển thị tên module một lần và lưu tên instance trong thuộc tính rtlInstance. Hai bộ đồng bộ của trang 03 dùng u_rx_sync và u_cts_sync để phân biệt.

## Đặc tả RTL tóm tắt ngoài hình (đủ 11 module)

Toàn bộ định nghĩa tín hiệu điều khiển dẫn xuất, bảng mã trạng thái, thứ tự ưu tiên cập nhật và ghi chú khác biệt phiên bản được lưu tại đây và trong `VERIFICATION.json` thay vì đặt trong hình:

### Nhóm 6 module Non-FSM (Agent A vẽ, Agent B rà soát độc lập + tinh chỉnh 03/05)

1. **`01 tt_um_hust_apb_uart` (`rtl/tt_um_hust_apb_uart.v`):**
   - 2 instance thực: `bridge : spi2apb` và `core : apb_uart_core` nối trực tiếp đủ 9 tín hiệu APB (`psel`, `penable`, `pwrite`, `paddr[11:0]`, `pstrb[3:0]`, `pwdata[31:0]`, `prdata[31:0]`, `pready`, `pslverr`).
   - Ánh xạ chân: `ui_in[0]=rx`, `ui_in[1]=cts_n`, `ui_in[2]=spi_cs_n`, `ui_in[3]=spi_sclk`, `ui_in[4]=spi_mosi`; `uo_out[0]=tx`, `uo_out[1]=rts_n`, `uo_out[2]=spi_miso`, `uo_out[3]=tx_done`, `uo_out[4]=rx_done`, `uo_out[5]=parity_err`, `uo_out[6]=irq`, `uo_out[7]=1'b0`; `uio_out=8'd0`, `uio_oe=8'd0`, `unused_inputs = &{1'b0, ui_in[7:5], uio_in, ena}`.
2. **`02 apb_uart` (`rtl/apb_uart.v`):**
   - 1 instance thực: `core : apb_uart_core`; `unused_status = &{1'b0, tx_done, rx_done, parity_err}`.
3. **`03 apb_uart_core` (`rtl/apb_uart_core.v`):**
   - Đúng 8 instance thực: `u_apb_regs`, `u_baud_timing`, `u_uart_tx`, `u_uart_rx`, `u_rx_sync`, `u_cts_sync`, `u_irq_ctrl`, `u_rts_ctrl`; `cfg[6]` trích trực tiếp vào `u_rts_ctrl.rx_dis`; `pclk`/`presetn` cấp 8 instance, `soft_reset` cấp 4 instance (`u_baud_timing`, `u_uart_tx`, `u_uart_rx`, `u_irq_ctrl`).
   - Trên trang 03, các nhãn mũi tên dùng chung nguồn trong vùng Architecture. `cfg[6]` nối `rx_dis` của RTS. Năm tín hiệu từ RX về khối thanh ghi nằm trên năm hàng thẳng.
4. **`05 apb_regs` (`rtl/apb_regs.v`):**
   - Bản đồ thanh ghi: `TXDATA=0x000`, `RXDATA=0x004`, `CFG=0x008`, `CTRL=0x00C`, `STAT=0x010`, `BAUD=0x014` (reset `16'h900d`), `IER=0x018`.
   - Điều khiển dẫn xuất: `pready=1'b1`; `access = presetn && !reset_hold && psel && penable`; `soft_reset = access && pwrite && paddr==CTRL && pstrb[1] && pwdata[8]`; `start_cmd = pstrb[0] && pwdata[0]`; `baud_next = {pstrb[1]?pwdata[15:8]:baud[15:8], pstrb[0]?pwdata[7:0]:baud[7:0]}`; `write_ok = access && pwrite && !error`; `read_rx = access && !pwrite && paddr==RXDATA`; `write_baud = write_ok && paddr==BAUD && (|pstrb[1:0])`; `write_cfg = write_ok && paddr==CFG && pstrb[0]`; `start_tx = write_ok && paddr==CTRL && start_cmd`; `pslverr = access && error`.
   - Kiểm tra lỗi E1–E5 (`rtl/apb_regs.v:40-52`): `TXDATA` xét `pwrite && pstrb[0] && !tx_done`; `RXDATA/STAT` xét `pwrite`; `CTRL` xét `pwrite && !soft_reset && start_cmd && !tx_done`; `CFG` xét `pwrite && pstrb[0] && (!tx_done || rx_busy)`; `BAUD` xét `pwrite && (|pstrb[1:0]) && (!tx_done || rx_busy || baud_next[11:0]==12'd0)`; `IER` = 0; địa chỉ khác = 1.
   - Ưu tiên cập nhật: `reset_hold <= soft_reset` (async rst 0). Các thanh ghi còn lại: `!presetn` (async) > `soft_reset` (sync) > `write_ok` (`Config & TX Regs` dùng `pwdata[7:0]` và `baud_next`) / `read_rx` / `rx_complete` (đồng cạnh `read_rx && rx_complete` tiêu thụ byte cũ và nạp byte mới không overrun; `rx_complete && rx_done && !read_rx` chỉ bật `overrun<=1'b1`).
5. **`06 baud_timing` (`rtl/baud_timing.v`):**
   - `Fractional Accumulator` đưa bit nhớ `baud_sum[4]` tới `Baud Limit Generator`. `Baud Counter & Comparator` so sánh với ngưỡng 12 bit và hồi tiếp `tick` về bộ tích lũy. Cả hai khối tuần tự dùng `pclk` và `presetn`.
   - `baud_sum[4:0] = {1'b0, baud_acc} + {1'b0, baud[15:12]}`; `baud_limit[11:0] = baud_sum[4] ? baud[11:0] : (baud[11:0]-12'd1)`; `tick = (baud_count == baud_limit)` (enable tổ hợp). Ưu tiên: `!presetn` > `(soft_reset || write_baud)` > `tick` (`count<=0, acc<=baud_sum[3:0]`) > `count<=count+1`.
6. **`11 sync_2ff` (`rtl/sync_2ff.v`):**
   - 2 FF (`meta`, `dout`) dùng chung `pclk`, async active-low **SET=1** (`!presetn -> 1'b1`), trễ 2 chu kỳ `pclk`.

### Nhóm 5 module (Agent B vẽ: 3 FSM thật + 2 Non-FSM)

7. **`04 spi2apb` (`rtl/spi2apb.v` — True FSM, 3 vùng kiến trúc/trạng thái + Waveforms):**
   - **1 miền xung nhịp duy nhất `pclk`:** mọi FF (kể cả đồng bộ SPI 7 FF: `cs_meta/cs_sync` reset=1, `sclk_meta/sclk_sync/sclk_prev` và `mosi_meta/mosi_sync` reset=0) đều chạy theo `posedge pclk`; `spi_sclk` là ngõ vào dữ liệu, tạo `sclk_rise = sclk_sync && !sclk_prev` và `sclk_fall = !sclk_sync && sclk_prev`.
   - **FSM APB duy nhất (`bus_state[1:0]`):** `APB_IDLE=2'd0`, `APB_SETUP=2'd1`, `APB_ACCESS=2'd2`; `psel = (bus_state != APB_IDLE)`, `penable = (bus_state == APB_ACCESS)`, `pstrb = pwrite ? 4'hF : 4'h0`.
   - **Định nghĩa điều khiển/mốc khung 56 bit:** `bit_count[5:0]` bão hòa tại `6'd56`; `command_bits[7:0]` dịch khi `bit_count < 8` (`command_bits[7]` vào `unused_command_bit`); tại `bit_count == 7` dùng giá trị trước cạnh `command_bits[6:0]` chốt `pwrite <= command_bits[6]`, `paddr <= {6'd0, command_bits[2:0], mosi_sync, 2'b00}`, `cmd_error <= |command_bits[5:3]`, `rd_valid = !command_bits[6] && !(|command_bits[5:3])`; `pwdata[31:0]` dịch khi `16 <= bit_count < 48 && pwrite`; `response_index[4:0] = 5'd31 - bit_count[4:0] + 5'd16`; `miso_bit` chốt tại `sclk_fall` (`16..47: !cmd_error && !pwrite && response[response_index]`, `54: cmd_error`, `55: apb_error`, khác: `0`); `spi_miso = !cs_sync && miso_bit`.
   - **Ưu tiên ghi đè sau `case(bus_state)`:** `rd_launch = !cs_sync && sclk_rise && bit_count==7 && rd_valid`; `wr_launch = !cs_sync && sclk_rise && bit_count==47 && pwrite && !cmd_error`; `apb_launch = rd_launch || wr_launch` ghi đè `bus_state <= APB_SETUP` từ mọi trạng thái (kể cả `default 2'd3` chỉ về `APB_IDLE` khi `!apb_launch`); khi `cs_sync=1`, xóa `bit_count`, `cmd_error`, `apb_error`, `response`, `miso_bit` (ghi đè cập nhật `APB_ACCESS` cùng cạnh nhưng không xóa `bus_state`/`pwrite`/`paddr`/`pwdata`/`command_bits`).
8. **`07 uart_tx` (`rtl/uart_tx.v` — True FSM, 3 vùng kiến trúc/trạng thái + Waveforms):**
   - `Bit Selection & Counting` chọn bit cho cả `Parity Generation` và `TX Output & Timing`. `TX Control FSM` nhận `is_last` và `phase_15`. Nhánh `cfg[4]` lấy từ `cfg[5:2]`. Đường chọn `tx_sel` rộng 3 bit.
   - **Mã trạng thái (`tx_state[2:0]`):** `IDLE=0`, `WAIT_CTS=1`, `START=2`, `DATA=3`, `PARITY=4`, `STOP=5`; `tx_done = (tx_state == IDLE)` (tổ hợp).
   - **Không thêm chu kỳ / không thêm thanh ghi `data_q`/`cfg_q`:** `last_bit[2:0] = 3'd4 + {1'b0, cfg[1:0]}`; `cfg[6]` nối `unused_cfg`; `tx` là 1 FF (async SET=1 và `soft_reset -> 1`) chọn trực tiếp qua `TX MUX` (`0` ở `WAIT_CTS->START`, `tx_data[0]` ở `START->DATA`, `tx_data[tx_idx+1]` trong `DATA`, `tx_parity` ở `DATA->PARITY`, `1` ở `STOP/reset`, giữ `tx` khi chưa tới `tick && tx_phase==15`).
   - **Ưu tiên & phục hồi default:** `!presetn` (async) > `soft_reset` (sync) > `IDLE/WAIT_CTS/tick`. Trong `START/DATA/PARITY/STOP`, `tx_phase[3:0]` tăng mỗi `tick` (16 tick/bit); nhánh `default (6,7) -> IDLE` **chỉ chạy khi `tick && tx_phase==4'd15`**.
9. **`08 uart_rx` (`rtl/uart_rx.v` — True FSM, 3 vùng kiến trúc/trạng thái + Waveforms):**
   - **Architecture** gồm bốn nhóm chức năng trong cùng module. `Start & Sampling` phát hiện cạnh xuống và tạo xung lấy mẫu. `Data Capture` đếm bit, xác định bit cuối và ghi dữ liệu theo chỉ số. `Parity & Stop Check` kiểm tra parity và các bit dừng. `RX Control FSM` điều khiển các thao tác này và tạo `rx_busy`, `rx_complete`. Ba đường `pclk`, `presetn`, `soft_reset` phía dưới cấp cho cả bốn nhóm. Các nhóm dùng chung một cạnh `pclk` và không thêm tầng thanh ghi.
   - **Mã trạng thái (`rx_state[2:0]`):** `IDLE=0`, `START=2`, `DATA=3`, `PARITY=4`, `STOP=5` (không dùng mã `1`); `rx_busy = (rx_state!=IDLE && rx_state!=START)`; `rx_sample = tick && (rx_phase==4'd7)` (lấy mẫu đơn); `rx_complete = rx_sample && (rx_state==STOP) && (!cfg[2] || rx_second_stop)`; `rx_frame_bad = rx_stop_bad || !rx_sync` (tổ hợp chốt cùng cạnh `rx_complete` vào `apb_regs`); `cfg[5]` nối `unused_cfg`.
   - **Ưu tiên & phục hồi default:** `!presetn` (async, `rx_prev<=1`, còn lại `0`) > `soft_reset` (sync) > `abrt = write_cfg || write_baud` (ngay tại `pclk`, không chờ `tick`: `rx_state<=IDLE`, `rx_prev<=rx_sync`) > `tick` (`rx_prev<=rx_sync`; false start tại `START & rx_sample & rx_sync -> IDLE`; `DATA` ghi chỉ mục `rx_shift[rx_idx] <= rx_sync`; `default (1,6,7) -> IDLE` **chỉ chạy khi `!abrt && rx_sample`**).
10. **`09 irq_ctrl` (`rtl/irq_ctrl.v` — Non-FSM, 2 vùng kiến trúc + Waveforms):**
    - `Error Detection` gộp ba lỗi RX thành `err_any`. `Interrupt Mask Logic` áp dụng `ier[2:0]` trước `IRQ Register`.
    - 1 FF `irq` (độ trễ đăng ký 1 chu kỳ `pclk`): `!presetn` (async) > `soft_reset` (sync) -> `1'b0`; bình thường `irq <= (ier[0] && tx_done) || (ier[1] && rx_done) || (ier[2] && (parity_err || frame_err || overrun))`.
11. **`10 rts_ctrl` (`rtl/rts_ctrl.v` — Non-FSM, 2 vùng kiến trúc + Waveforms):**
    - 1 FF `reset_pending` (async active-low **SET=1** khi `!presetn`, xóa về `1'b0` ở `posedge pclk` đầu tiên theo SI-09) kết hợp cổng OR 5 ngõ vào tổ hợp: `rts_n = !presetn || reset_pending || reset_hold || rx_dis || rx_done` (tích cực thấp = sẵn sàng nhận).

## Điều khiển dẫn xuất và quy ước ngoài hình

Các biểu thức dùng giá trị RTL trước cạnh `pclk`. Reset/preset bất đồng bộ có ưu tiên cao nhất; `soft_reset` đồng bộ ghi đè cập nhật thông thường. Tam giác chỉ `pclk`, vòng tròn chỉ reset/preset tích cực thấp; `SR` là reset đồng bộ về giá trị mặc định, `SET` đồng bộ về1. `BAUD` của `Config & TX Regs` trở về `0x900d`. Khối tổ hợp không thêm thanh ghi hoặc chu kỳ. Hình 6 dùng dây clock/reset nối trực tiếp từ rail phía dưới tới từng chân. Các trang khác giữ quy ước stub clock/reset cùng tên net và scope liên kết với rail phía dưới. Chỉ các bus trình bày ghi rõ trong bảng dưới được gộp trường.

### `04_spi2apb`

- `sclk_rise`: `sclk_sync && !sclk_prev (1b combinational edge detect in pclk domain)`.
- `sclk_fall`: `!sclk_sync && sclk_prev (1b combinational edge detect in pclk domain)`.
- `cnt_en`: `!cs_sync && sclk_rise (1b; internal saturating 6b counter increments only if bit_count<56; cmd_en and wr_win include this enable)`.
- `cmd_en`: `!cs_sync && sclk_rise && (bit_count < 6'd8) (1b; shifts command_bits[7:0], decodes pwrite/paddr/cmd_error on bit_count==7 using pre-edge command_bits[6:0])`.
- `wr_win`: `!cs_sync && sclk_rise && (bit_count >= 6'd16) && (bit_count < 6'd48) (1b; old bit_count before edge)`.
- `pw_en`: `wr_win && pwrite (1b; shifts pwdata[31:0])`.
- `bc_7_47`: `{bit_count == 6'd47, bit_count == 6'd7} (2b presentation bundle of milestone comparators)`.
- `miso_sel`: `2b presentation select: 00 when16<=bit_count<48 selects resp_read_bit; 01 whenbit_count==54 selects cmd_error; 10 whenbit_count==55 selects apb_error; 11 otherwise selects0`.
- `rd_valid`: `!command_bits[6] && !(|command_bits[5:3]) (1b combinational at bit_count==7)`.
- `rd_launch`: `!cs_sync && sclk_rise && (bit_count == 6'd7) && rd_valid (1b)`.
- `wr_launch`: `!cs_sync && sclk_rise && (bit_count == 6'd47) && pwrite && !cmd_error (1b)`.
- `apb_launch`: `rd_launch || wr_launch (1b; post-case override forces bus_state <= APB_SETUP from any state)`.
- `apb_done`: `(bus_state == APB_ACCESS) && pready (1b; loads apb_error <= pslverr and response <= pwrite ? 32'd0 : prdata unless cs_sync==1)`.
- `resp_read_bit`: `!cmd_error && !pwrite && response[response_index] (1b; response_index[4:0] = 5'd31 - bit_count[4:0] + 5'd16)`.
- `err_clr`: `cs_sync (1b; clears ONLY cmd_error inside Command Shift & Decode — does NOT clear command_bits, pwrite, or paddr)`.
- `miso_en`: `sclk_fall (1b; cs_sync synchronous CLR has priority; sclk_rise and sclk_fall are mutually exclusive combinational expressions)`.
- `response_index`: `(5'd31 - bit_count[4:0] + 5'd16) modulo32 (5b combinational index, no FF)`.
- `response`: `!presetn ->0; else cs_sync ->0; else apb_done -> pwrite ? 32'd0 : prdata; else hold (32b). apb_error follows same priority with pslverr data.`.
- `evaluation_rule`: `Expressions use pre-edge RTL values. !presetn asynchronous reset/preset has highest priority; synchronous soft_reset overrides ordinary enables where present. No combinational block adds storage or latency.`.

### `07_uart_tx`

- `idx_en`: `(tx_state == DATA) && tick && (tx_phase == 4'd15) && (tx_idx != last_bit) (1b)`.
- `idx_clr`: `(tx_state == WAIT_CTS) && !cts_sync && tick (1b; also cleared by !presetn or soft_reset)`.
- `phase_en`: `(tx_state != IDLE) && (tx_state != WAIT_CTS) && tick && !phase_15 (1b; includes unused encodings6,7 until their gated default recovery)`.
- `phase_clr`: `((tx_state == WAIT_CTS) && !cts_sync && tick) || ((tx_state != IDLE) && (tx_state != WAIT_CTS) && tick && phase_15) (1b; modulo16 wrap, includes encodings6,7)`.
- `bit_sel_src`: `(tx_state == DATA) (1b; 0 selects 3'd0 for START->DATA tx_data[0], 1 selects tx_idx + 3'd1 for DATA next bit)`.
- `tx_bit_next`: `tx_data[bit_sel_src ? (tx_idx + 3'd1) : 3'd0] (1b combinational 8:1 MUX output)`.
- `is_last`: `(tx_idx == last_bit) where last_bit[2:0] = 3'd4 + {1'b0, cfg[1:0]} (1b)`.
- `par_sel`: `(tx_state == WAIT_CTS) (1b; 1 loads !cfg[4] on WAIT_CTS->START, 0 loads tx_parity ^ tx_bit_next)`.
- `par_en`: `((tx_state == WAIT_CTS) && !cts_sync && tick) || ((tx_state == START) && tick && phase_15) || ((tx_state == DATA) && tick && phase_15 && !is_last) (1b)`.
- `phase_15`: `(tx_phase == 4'd15) (1b)`.
- `tx_sel`: `3b: 000=0 when WAIT_CTS && !cts_sync && tick; 001=tx_bit_next when tick && phase_15 && (START || (DATA && !is_last)); 010=tx_parity when DATA && tick && phase_15 && is_last && cfg[3]; 011=1 when tick && phase_15 && ((DATA && is_last && !cfg[3]) || PARITY); 100=tx hold otherwise. Async presetn and synchronous soft_reset SET override this selection.`.
- `par_seed`: `!cfg[4] (1b combinational source expression, not a register or literal constant)`.
- `tx_second_stop`: `1b storage inside TX Control FSM; reset/soft_reset ->0; WAIT_CTS && !cts_sync && tick ->0; STOP && tick && phase_15 && cfg[2] && !tx_second_stop ->1; hold otherwise`.
- `evaluation_rule`: `Expressions use pre-edge RTL values. !presetn asynchronous reset/preset has highest priority; synchronous soft_reset overrides ordinary enables where present. No combinational block adds storage or latency.`.

### `08_uart_rx`

- `start_fall`: `rx_prev && !rx_sync && !cfg[6] (1b combinational start-bit detect)`.
- `prev_en`: `write_cfg || write_baud || tick (1b; Prev FF has async presetn->1 (S) and sync soft_reset->1 (SET))`.
- `phase_en`: `!abrt && (rx_state != IDLE) && tick (1b; 4b counter wraps mod-16, cleared on frame_clr)`.
- `frame_clr`: `!abrt && (rx_state == IDLE) && tick && start_fall (1b; clears rx_phase, rx_idx, rx_shift, rx_parity_bad, rx_stop_bad on START entry)`.
- `rx_sample`: `tick && (rx_phase == 4'd7) (1b single-point mid-bit sample)`.
- `idx_en`: `!abrt && (rx_state == DATA) && rx_sample && !is_last (1b)`.
- `is_last`: `(rx_idx == last_bit) where last_bit[2:0] = 3'd4 + {1'b0, cfg[1:0]} (1b)`.
- `par_sel`: `(rx_state == IDLE) (1b; 1 loads !cfg[4] on frame_clr, 0 loads rx_parity ^ rx_sync)`.
- `par_en`: `frame_clr || data_cap (1b)`.
- `data_cap`: `!abrt && (rx_state == DATA) && rx_sample (1b; indexed write rx_shift[rx_idx] <= rx_sync)`.
- `par_chk`: `!abrt && (rx_state == PARITY) && rx_sample (1b; latches rx_parity_bad <= (rx_sync != rx_parity))`.
- `stop_chk`: `!abrt && (rx_state == STOP) && rx_sample (1b; accumulates rx_stop_bad <= rx_stop_bad || !rx_sync)`.
- `abrt`: `write_cfg || write_baud (1b; synchronous abort has priority over tick and clears only rx_state to IDLE while rx_prev captures rx_sync)`.
- `par_seed`: `!cfg[4] (1b combinational source expression, not a register or literal constant)`.
- `rx_second_stop`: `1b storage inside RX Control FSM; reset/soft_reset/frame_clr ->0; !abrt && STOP && rx_sample && !rx_complete ->1; hold otherwise`.
- `evaluation_rule`: `Expressions use pre-edge RTL values. !presetn asynchronous reset/preset has highest priority; synchronous soft_reset overrides ordinary enables where present. No combinational block adds storage or latency.`.

### `09_irq_ctrl`

- `err_any`: `parity_err || frame_err || overrun (1b combinational 3-input OR)`.
- `irq_comb`: `(ier[0] && tx_done) || (ier[1] && rx_done) || (ier[2] && err_any) (1b combinational; gated to 1'b0 on soft_reset before 1-cycle IRQ FF)`.
- `evaluation_rule`: `Expressions use pre-edge RTL values. !presetn asynchronous reset/preset has highest priority; synchronous soft_reset overrides ordinary enables where present. No combinational block adds storage or latency.`.

Trong trường dữ liệu fullGuardAction của mỗi chuyển trạng thái, `pha`, `idx`, `par`, `2stop`, `last` rút gọn lần lượt các net `tx_phase`/`rx_phase`, `tx_idx`/`rx_idx`, `tx_parity`/`rx_parity`, `tx_second_stop`/`rx_second_stop`, `last_bit`; `d` là `tx_data`, `shift` là `rx_shift`, `par_bad` là `rx_parity_bad`, `stop_bad` là `rx_stop_bad`. Đây là nhãn trình bày theo từng vùng, không phải thanh ghi hoặc net RTL mới. State giữ nguyên khi chưa có guard chuyển trạng thái, kể cả trong các tick chưa đến mẫu/biên bit.

## Hồ sơ lịch sử đợt vẽ lại13-12-2026

- **Trạng thái:** `DONE` — 11 trang /25 vùng đã vẽ lại, đồng bộ và kiểm tra cuối đạt (13/12/2026).
- **SHA256 file chính:** `abcb8269095abd20e7acb9912e318faf5302b8a31f271c2b7cf7eae3d96a2a37`.
- Hai worker Orca/Antigravity Gemini4NeonHigh đã cùng vẽ và review chéo. Sau khi B hết quota, người dùng cho Codex hoàn tất sửa và kiểm tra; không có lần re-review cuối của Antigravity được tuyên bố.
- Đã mở11 tab và xuất11 cặp SVG/PNG bằng Draw.io thật; xem25 vùng riêng và các crop1:1. Kiểm tra hình/source không thay thế mô phỏng RTL, formal, synthesis hay STA.
- RTL11 file giữ nguyên hash. Khác biệt Specs1.1/RTL giữ theo nguồn: E3 TXDATA xét `pstrb[0]`, RTS có `reset_pending`, MISO chặn theo `cs_sync`, RX lấy mẫu đơn phase7; chưa có toàn văn Specs1.2. Không tuyên bố đạt mọi specs.

- Kiểm tra cuối:11/11 module đồng bộ;25/25 vùng xem riêng;0 lỗi net/geometry/glyph-wire/đè đoạn khác net;11/11 graph Draw.io bật chỉnh sửa. Thử dịch khối20 đơn vị làm nhãn tín hiệu đi theo đúng20 đơn vị, sau đó trả model XML về nguyên trạng.512 tổ hợp phase TX khớp nhánh cập nhật nguồn; đây là kiểm tra biểu thức sơ đồ, không phải mô phỏng RTL.

## Kiểm tra bản WaveDrom14-12-2026

**Mốc 14-12-2026:** 11 trang /36 vùng,24 waveform đo từ Icarus và14 state có màu; SVG/PNG và module copies đã đồng bộ. Hash file chính: `aaa6fe449932c4e97bd1e3c55ba3e932026d59571db7c8113d9ff2a3aa1beb8f`. Các phương trình baud/RX/MISO/IRQ, ưu tiên FSM SPI và khoảng TX16 tick đã được kiểm tra từ VCD. Rà soát I/O độc lập xác nhận đủ160 đầu tín hiệu, đúng nguồn/đích/rộng và không còn lỗi hành lang clock/reset đã phát hiện.11 file RTL không thay đổi; giới hạn specs và phạm vi mô phỏng có chủ đích vẫn giữ nguyên.

## Chỉnh đường tín hiệu thẳng14-12-2026

Theo mẫu người dùng chỉnh ở trang02, đã căn đầu I/O/chân khối và bỏ các khúc vòng không cần thiết trên cả11 trang: **93 đường chuyển thành đường ngang thẳng**. Chỉ giữ đoạn gấp khúc khi cần tránh khối/chữ, giữ khoảng cách nhãn hoặc đi vào chân clock/reset phía dưới. Tên, số bit, nguồn/đích, nhánh nối và metadata net giữ nguyên; không đổi vị trí/kích thước khối, FSM,12 cung tự lặp hay24 waveform. Nhãn Q của Stop Err FF được dịch nhẹ để tránh đường rx_sync.

Đã kiểm tra XML/geometry, bảo toàn kết nối và hash11 RTL;11 module copies và ảnh preview hiện có đã đồng bộ từ Draw.io thật. Đã xem riêng11 vùng Architecture cùng2 vùng System Context có thay đổi. Kết quả và lệnh kiểm tra trong mục `straight_signal_routing` của VERIFICATION.json. Hash đầu ra của lượt này: `24798f2af61be29b749af3aa61035a76b2a854a328ad509acd379ea03cfcd021`. Lần này chỉ kiểm tra hình và nguồn, không chạy lại mô phỏng/formal/synthesis/STA; các điểm specs chưa chốt giữ nguyên.


## Rà soát đường dữ liệu và clock/reset 14-12-2026

Đã rà cả 11 trang, gồm `pclk`/`presetn` và `clk`/`rst_n` của wrapper. Cả 44 đầu clock/reset bên ngoài đi thẳng: nguồn đơn đặt dưới chân tương ứng, nguồn dùng chung đi ngang vào rail phân phối riêng. Hai đầu `soft_reset` dùng chung cũng nối thẳng vào rail; tách 9 đường dữ liệu/điều khiển chạy quá sát và đưa thêm 4 đầu vào RX thành đường ngang thẳng. Các đoạn đổi hướng cần thiết giữ góc vuông, đầu mũi tên tiếp cận đúng mặt chân khối. Chỉnh riêng vị trí số bit clock của IRQ để tránh tên chân.

Đã xem riêng 22 vùng kiến trúc trên ảnh Draw.io thật và 5 crop chi tiết ở độ phân giải gốc. Kiểm tra không phát hiện dây khác net trùng đoạn, dây xuyên khối, nhãn bị dây đè hoặc đoạn song song dài trên 16 px cách nhau dưới 8 px. Nhánh chung cùng net và giao vuông góc có ký hiệu cầu vẫn được giữ. Tên, số bit, nguồn/đích, logic, 12 cung tự lặp FSM, 24 waveform và hash 11 RTL được bảo toàn. Một số khung tổng thể tăng 20–40 px; các vùng phía dưới dịch cùng lượng, không đổi nội dung.

11 module copies và ảnh xem trước hiện có đã đồng bộ; 11 tab Draw.io mở/chỉnh sửa được. Bằng chứng và lệnh thực chạy nằm trong `power_and_channel_routing` của VERIFICATION.json. SHA256 đầu ra lượt rà đường dây: `60babf9f3f9c7af415515e2aa8981d5673e912711d3d07d0a5d1e8899cbf26fa`. Lượt này chỉ kiểm tra sơ đồ và nguồn, không chạy lại mô phỏng/formal/synthesis/STA, không tạo file slide và không commit/push.


## Tên net tại chân và giản lược SPI 14-12-2026

Ghi nhận trước lần bố trí lại sáu hình kiến trúc. Đã kiểm tra **167 chân dùng tín hiệu chung hoặc clock/reset** trên11 trang: nhãn cạnh chân ghi đúng net trong vùng (`pclk`, `presetn`, `soft_reset`, hoặc `clk`/`rst_n` của wrapper), thay các nhãn `R`/`S`/`SR`/`SET` trước đây. Hai đích rail reset của wrapper ghi đầy đủ `bridge.presetn` và `core.presetn`. Nhãn là thành phần con của khối, đi theo khối khi kéo; dùng Arial14–16px, không có nền trắng che ký tự bên cạnh. Tên net giống nhau chỉ nối trong cùng page/region.

Hình 04 giữ đủ 15 cổng RTL và chia thành bốn khối chức năng.

| Khối | Chức năng |
| --- | --- |
| SPI Input Synchronizer | Đồng bộ CS, SCLK và MOSI trong miền `pclk`, phát hiện cạnh SCLK. |
| Command & Data Receiver | Đếm bit, giải mã lệnh, địa chỉ, strobe, thu `pwdata` tại các mốc 16–47 và tạo `rd_launch`, `wr_launch`. |
| Response & MISO Serializer | Chốt phản hồi APB và lỗi, chọn bit qua `response_index[4:0]`, điều khiển MISO theo `cs_sync`. |
| APB Master FSM | Điều khiển `psel`, `penable` và hoàn tất giao dịch bằng `apb_done`. |

Đây là gộp biểu diễn ở mức kiến trúc, không thêm thanh ghi hoặc chu kỳ pipeline. `rd_launch` và `wr_launch` là tên trình bày cho biểu thức tổ hợp đã có trong nhánh RTL, không phải net đăng ký mới. `rd_launch` dùng command_bits[6] và command_bits[5:3] trước cạnh clock, không dùng pwrite/cmd_error vừa được cập nhật cùng cạnh.

Đã xem riêng22 vùng kiến trúc bằng Draw.io thật; kiểm tra XML/net/width/geometry,11 module copies và11 hash RTL đạt. Chỉ kiểm tra sơ đồ/nguồn trong lượt này, không chạy mới simulation/formal/synthesis/STA. Bằng chứng trong `named_pins_and_spi_simplification` của VERIFICATION.json. Hash đầu ra lượt nhãn chân: `90f64a900d3ff5c264201fe5cc32e27054c5423908d2d17d14db6ea8cfb29263`. Không tạo file slide, không commit/push trong lượt chỉnh này.


## Căn rail chung và khoảng cách đường dây 14-12-2026

Sơ đồ Architecture chỉ vẽ các nhánh có kết nối trong khối. Trang 02 lược ba đầu ra của core không nối ra cổng của `apb_uart` (`tx_done`, `rx_done`, `parity_err`). Trang 05 lược `pwdata[31:16]` và `pstrb[3:2]`, trang 07 lược `cfg[6]`, trang 08 lược `cfg[5]`. Bảng I/O giữ nguyên độ rộng của từng bus theo RTL.

Toàn bộ28 rail phân phối chung của các trang01/03/04/05/07/08 đã thành các hàng ngang thẳng, song song, cùng đầu/cuối trong từng vùng và cách nhau64px; nhánh vào terminal vẫn thẳng đứng và giữ đúng tên đích. Các trang dùng cây clock/reset nối trực tiếp giữ trục ngang và nhánh terminal vuông góc. Đã nới các hành lang sát khối: các đoạn chạy song song có phần chồng chiều dài trên16px cách khung khối ít nhất16px. Khoảng cách giữa hai đoạn song song thuộc net khác nhau ít nhất8px trong phạm vi kiểm tra. Đường đi vào chính terminal của khối vẫn nối liền bình thường.

Đã kiểm tra XML/net/width/geometry trên11 trang và xem lại ảnh kiến trúc chức năng của cả11 trang, kèm các crop1:1 ở05/07/08. Không còn lỗi được phát hiện trong phạm vi này. Giữ nguyên page ID, cell ID, tên/rộng net, nguồn/đích, FSM,24 waveform và11 hash RTL. Chỉ dịch các vùng phía dưới khi cần thêm chỗ cho rail. Đã đồng bộ11 module và22 ảnh xem trước từ Draw.io thật; kiểm tra mở/chỉnh sửa đạt. Bằng chứng mới trong `parallel_shared_rails_and_block_clearance` của VERIFICATION.json. Đây là kiểm tra sơ đồ/nguồn, không phải simulation/formal/synthesis/STA mới.

Hash file chính sau lượt này: `e14cc9475b448b82a8a659cd808ffcd1b963b9762173319dd9cc633dc7f1587f`. Không tạo slide hoặc bản draw.io thay thế; không commit/push trong lượt chỉnh này.


## Hình minh họa vị trí APB-UART trong SoC

Ảnh16:9 đã sửa để thể hiện đầy đủ SPI: [PNG2400×1350](previews/APB_UART_SOC_CONTEXT.png) · [SVG vector](previews/APB_UART_SOC_CONTEXT.svg).

Luồng đúng của dự án là **Host SoC / SPI Controller → spi2apb → APB4 → apb_uart_core → UART Device**. Khung `tt_um_hust_apb_uart` có đúng hai instance `bridge: spi2apb` và `core: apb_uart_core`. Bốn dây SPI và bốn dây UART trong ảnh đều ghi tên RTL, độ rộng1bit và đúng hướng. `clk`/`rst_n` nối chung vào `pclk`/`presetn` của cả hai instance. SPI SCLK được lấy mẫu bằng `pclk`, không phải clock của các FF RTL.

APB4 được gộp thành một kết nối trình bày: `pwdata`/`prdata`32bit, `paddr`12bit, `pstrb`4bit; mỗi tín hiệu `psel`, `penable`, `pwrite`, `pready`, `pslverr` là1bit. `uo_out[6:3]` là bus vật lý4bit gồm irq/parity_err/rx_done/tx_done; không vẽ IRQ trở về CPU qua SPI. CPU và SPI Controller trong khung Host SoC, cùng UART Device, là ngữ cảnh minh họa. Không giả định CPU, SRAM hoặc cầu APB chung có trong RTL dự án. Các chân không dùng và các ngõ ra buộc hằng được lược khỏi hình ngữ cảnh;11 trang module trong file draw.io chính được giữ nguyên.


## Trang00 System Context chỉnh sửa trực tiếp

Hình SPI–APB–UART đã được dựng thành các đối tượng Draw.io gốc và thêm ở đầu **file chính**, trang `00 System Context` (ID `system_context_spi_apb_uart`, khổ2400×1350). Khối, khung, tên, vạch bus, số bit và19 connector đều chỉnh sửa được; dây gắn vào terminal của khối. Thử dịch khối `bridge`30px trong engine Draw.io xác nhận nhãn chân, terminal và đầu dây cùng đi theo đúng30px; thử đổi nhãn thành công, sau đó hoàn tác toàn bộ phép thử. Không chèn một ảnh SVG/PNG làm đối tượng thay cho hình editable.

11 trang module và ID cũ được giữ nguyên từng byte XML so với bản trên đĩa trước lần thêm trang00;11 file module hiện có được đồng bộ từ chính các trang đó. Đã xuất lại12 cặp ảnh SVG/PNG và PREVIEW_ALL.png từ Draw.io thật, kiểm tra mở được cả12 trang; giữ nguyên24 waveform,14 state màu và11 hash RTL. Bộ kiểm tra waveforms nhận diện trang ngữ cảnh riêng và vẫn kiểm tra đầy đủ11 trang module. Bằng chứng trong `native_system_context_page` của VERIFICATION.json. Phạm vi lần này là thêm hình native và kiểm tra bảo toàn/chỉnh sửa; không chạy mới simulation/formal/synthesis/STA.

## Cách đọc sơ đồ kiến trúc và FSM

- Ký hiệu × chỉ đầu dây không dùng ở các trang 02, 05, 07 và 08. Các biểu thức unused_* vẫn giữ nguyên trong RTL.
- Trang 05 tổ chức `apb_regs` thành bốn khối chức năng gồm APB Access & Control, Configuration & TX Register Bank, RX Buffer & Status Flags và Read MUX. Hai đường `pclk` và `presetn` nối tới ba khối có thanh ghi. Các nhãn mũi tên trỏ tới tín hiệu cùng tên trong vùng Architecture. Sơ đồ giữ đủ 14 cổng vào và 16 cổng ra. Đường `baud_next[11:0]` đưa giá trị dự kiến về khối kiểm tra lỗi trước khi ghi BAUD.
- FSM trang 04, 07 và 08 dùng cung tròn cho các vòng tự lặp. Nhánh nét đứt mô tả phục hồi từ mã trạng thái không hợp lệ hoặc hủy khung. Trường fullGuardAction trong XML giữ điều kiện và thao tác dữ liệu đầy đủ. Nếu không thỏa điều kiện chuyển, trạng thái được giữ nguyên.
- is_last so sánh chỉ số bit hiện tại với last_bit. TX dùng bit_end = tick && tx_phase == 15 và more_stop = cfg[2] && !tx_second_stop. RX dùng start_fall = !cfg[6] && rx_prev && !rx_sync và rx_sample = tick && rx_phase == 7. Reset cứng hoặc mềm đưa RX về IDLE trước khi xét abort = write_cfg || write_baud. Khi abort có hiệu lực, RX về IDLE và chép rx_sync vào rx_prev kể cả khi không có tick.
