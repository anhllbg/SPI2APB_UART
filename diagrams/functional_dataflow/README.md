# Sơ đồ kiến trúc và dữ liệu — APB–UART

Mở [APB_UART_FUNCTIONAL_DATAFLOW.drawio](APB_UART_FUNCTIONAL_DATAFLOW.drawio), gồm **11 trang module** giữ nguyên toàn bộ ID gốc (`functional_tt_um_hust_apb_uart` … `functional_sync_2ff`), đã xác nhận mở và chỉnh sửa trực tiếp trong Draw.io (diagrams.net / VS Code Draw.io Integration). Thư mục `modules/` chứa 11 file đồng bộ theo từng trang; `previews/` chứa ảnh xuất SVG/PNG từ engine Draw.io thực tế (`hediet.vscode-drawio-1.24.0`); `PREVIEW_ALL.png` là ảnh tổng hợp.

Bản14-12-2026 bổ sung **24 waveform đo từ mô phỏng RTL cho11 module**, nhúng SVG trực tiếp vào file chính và tô màu14 state thật. [Xem waveform và mã WaveDrom](waveforms/index.html) · [Cách tái tạo và phạm vi kiểm tra](waveforms/README.md). Đã giữ nguyên các chỉnh sửa căn160 đầu I/O mới nhất, nhận bàn giao và ghép11 chỉnh tuyến bằng cell ID. Không thay kiến trúc bằng generator cũ.

## Quy ước trình bày (Presentation Redraw — Style-Gate Addendum)

- **Ngôn ngữ & mật độ trong hình:** toàn bộ tên khối/vùng/tín hiệu trong hình dùng tiếng Anh ngắn gọn (tên chức năng hoặc ký hiệu phần cứng chuẩn như `Accumulator`, `Baud Counter`, `Meta FF`, `Output FF`, `MUX`, `+`, `-1`, `==`, `!=`, `AND`, `OR`, `XOR`, `NOT`), **không** đưa bảng cập nhật thanh ghi, đoạn giải thích, số dòng code hay chú thích Việt hóa vào bên trong hình.
- **Bố cục: 36 vùng trên11 trang —25 vùng kiến trúc/trạng thái và11 vùng Waveforms:**
  - **8 module không có FSM (`01`, `02`, `03`, `05`, `06`, `09`, `10`, `11`):** có **2 vùng kiến trúc gọn** — `1. System Context` (khung nét đứt `#2563EB`) và `2. Architecture` (khung nét đứt `#0D9488`). Có thêm vùng Waveforms riêng; không bịa FSM hoặc bảng trạng thái.
  - **3 module có FSM mã hóa thực (`04 spi2apb`, `07 uart_tx`, `08 uart_rx`):** có **3 vùng kiến trúc/trạng thái** — `1. System Context`, `2. Architecture` (tách rõ khung nét đứt `DATAPATH` và `CONTROL FSM` với tín hiệu điều khiển/trạng thái trực giao), và `3. State Diagram` (khung nét đứt `#D97706`, oval chỉ ghi tên trạng thái).
- **Bảng màu & kiểu chữ:** khối nền trắng `#FFFFFF`, nét/dây/chữ đen `#111111`; khung phân vùng nét đứt có màu;14 state thật có nền pastel và waveform có màu sự kiện thống nhất; các mũi tên tự lặp trên state dùng cung cong; font Arial nhất quán (`>=14px`), dây trực giao gắn terminal thật, vạch chéo kèm độ rộng bit, ký hiệu tam giác clock và vòng đảo reset/preset (`R` / `S`) chuẩn phần cứng.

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
4. **`05 apb_regs` (`rtl/apb_regs.v`):**
   - Bản đồ thanh ghi: `TXDATA=0x000`, `RXDATA=0x004`, `CFG=0x008`, `CTRL=0x00C`, `STAT=0x010`, `BAUD=0x014` (reset `16'h900d`), `IER=0x018`.
   - Điều khiển dẫn xuất: `pready=1'b1`; `access = presetn && !reset_hold && psel && penable`; `soft_reset = access && pwrite && paddr==CTRL && pstrb[1] && pwdata[8]`; `start_cmd = pstrb[0] && pwdata[0]`; `baud_next = {pstrb[1]?pwdata[15:8]:baud[15:8], pstrb[0]?pwdata[7:0]:baud[7:0]}`; `write_ok = access && pwrite && !error`; `read_rx = access && !pwrite && paddr==RXDATA`; `write_baud = write_ok && paddr==BAUD && (|pstrb[1:0])`; `write_cfg = write_ok && paddr==CFG && pstrb[0]`; `start_tx = write_ok && paddr==CTRL && start_cmd`; `pslverr = access && error`.
   - Kiểm tra lỗi E1–E5 (`rtl/apb_regs.v:40-52`): `TXDATA` xét `pwrite && pstrb[0] && !tx_done`; `RXDATA/STAT` xét `pwrite`; `CTRL` xét `pwrite && !soft_reset && start_cmd && !tx_done`; `CFG` xét `pwrite && pstrb[0] && (!tx_done || rx_busy)`; `BAUD` xét `pwrite && (|pstrb[1:0]) && (!tx_done || rx_busy || baud_next[11:0]==12'd0)`; `IER` = 0; địa chỉ khác = 1.
   - Ưu tiên cập nhật: `reset_hold <= soft_reset` (async rst 0). Các thanh ghi còn lại: `!presetn` (async) > `soft_reset` (sync) > `write_ok` (`Config & TX Regs` dùng `pwdata[7:0]` và `baud_next`) / `read_rx` / `rx_complete` (đồng cạnh `read_rx && rx_complete` tiêu thụ byte cũ và nạp byte mới không overrun; `rx_complete && rx_done && !read_rx` chỉ bật `overrun<=1'b1`).
5. **`06 baud_timing` (`rtl/baud_timing.v`):**
   - Cập nhật 14-12-2026: `pclk` và `presetn` nối bằng dây liên tục từ ngõ vào tới cả `Accumulator` và `Baud Counter`; hai chân reset ghi rõ `presetn` và giữ vòng tròn tích cực thấp; chấm đen là nhánh nối, vòng nhảy dây là giao không nối. Giữ nguyên đủ 37 terminal và các đường dữ liệu/điều khiển. [Ảnh hình 6](previews/06_baud_timing.png). Trong đợt sửa riêng hình6 trước đây, hình3 và9 trang còn lại được giữ nguyên; đợt WaveDrom/căn I/O hiện tại áp dụng cho11 trang.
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
   - **Mã trạng thái (`tx_state[2:0]`):** `IDLE=0`, `WAIT_CTS=1`, `START=2`, `DATA=3`, `PARITY=4`, `STOP=5`; `tx_done = (tx_state == IDLE)` (tổ hợp).
   - **Không thêm chu kỳ / không thêm thanh ghi `data_q`/`cfg_q`:** `last_bit[2:0] = 3'd4 + {1'b0, cfg[1:0]}`; `cfg[6]` nối `unused_cfg`; `tx` là 1 FF (async SET=1 và `soft_reset -> 1`) chọn trực tiếp qua `TX MUX` (`0` ở `WAIT_CTS->START`, `tx_data[0]` ở `START->DATA`, `tx_data[tx_idx+1]` trong `DATA`, `tx_parity` ở `DATA->PARITY`, `1` ở `STOP/reset`, giữ `tx` khi chưa tới `tick && tx_phase==15`).
   - **Ưu tiên & phục hồi default:** `!presetn` (async) > `soft_reset` (sync) > `IDLE/WAIT_CTS/tick`. Trong `START/DATA/PARITY/STOP`, `tx_phase[3:0]` tăng mỗi `tick` (16 tick/bit); nhánh `default (6,7) -> IDLE` **chỉ chạy khi `tick && tx_phase==4'd15`**.
9. **`08 uart_rx` (`rtl/uart_rx.v` — True FSM, 3 vùng kiến trúc/trạng thái + Waveforms):**
   - **Mã trạng thái (`rx_state[2:0]`):** `IDLE=0`, `START=2`, `DATA=3`, `PARITY=4`, `STOP=5` (không dùng mã `1`); `rx_busy = (rx_state!=IDLE && rx_state!=START)`; `rx_sample = tick && (rx_phase==4'd7)` (lấy mẫu đơn); `rx_complete = rx_sample && (rx_state==STOP) && (!cfg[2] || rx_second_stop)`; `rx_frame_bad = rx_stop_bad || !rx_sync` (tổ hợp chốt cùng cạnh `rx_complete` vào `apb_regs`); `cfg[5]` nối `unused_cfg`.
   - **Ưu tiên & phục hồi default:** `!presetn` (async, `rx_prev<=1`, còn lại `0`) > `soft_reset` (sync) > `abrt = write_cfg || write_baud` (ngay tại `pclk`, không chờ `tick`: `rx_state<=IDLE`, `rx_prev<=rx_sync`) > `tick` (`rx_prev<=rx_sync`; false start tại `START & rx_sample & rx_sync -> IDLE`; `DATA` ghi chỉ mục `rx_shift[rx_idx] <= rx_sync`; `default (1,6,7) -> IDLE` **chỉ chạy khi `!abrt && rx_sample`**).
10. **`09 irq_ctrl` (`rtl/irq_ctrl.v` — Non-FSM, 2 vùng kiến trúc + Waveforms):**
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

Trong State Diagram, `pha`, `idx`, `par`, `2stop`, `last` rút gọn lần lượt các net `tx_phase`/`rx_phase`, `tx_idx`/`rx_idx`, `tx_parity`/`rx_parity`, `tx_second_stop`/`rx_second_stop`, `last_bit`; `d` là `tx_data`, `shift` là `rx_shift`, `par_bad` là `rx_parity_bad`, `stop_bad` là `rx_stop_bad`. Đây là nhãn trình bày theo từng vùng, không phải thanh ghi hoặc net RTL mới. State giữ nguyên khi chưa có guard chuyển trạng thái, kể cả trong các tick chưa đến mẫu/biên bit.

## Hồ sơ lịch sử đợt vẽ lại13-12-2026

- **Trạng thái:** `DONE` — 11 trang /25 vùng đã vẽ lại, đồng bộ và kiểm tra cuối đạt (13/12/2026).
- **SHA256 file chính:** `abcb8269095abd20e7acb9912e318faf5302b8a31f271c2b7cf7eae3d96a2a37`.
- Hai worker Orca/Antigravity Gemini4NeonHigh đã cùng vẽ và review chéo. Sau khi B hết quota, người dùng cho Codex hoàn tất sửa và kiểm tra; không có lần re-review cuối của Antigravity được tuyên bố.
- Đã mở11 tab và xuất11 cặp SVG/PNG bằng Draw.io thật; xem25 vùng riêng và các crop1:1. Kiểm tra hình/source không thay thế mô phỏng RTL, formal, synthesis hay STA.
- RTL11 file giữ nguyên hash. Khác biệt Specs1.1/RTL giữ theo nguồn: E3 TXDATA xét `pstrb[0]`, RTS có `reset_pending`, MISO chặn theo `cs_sync`, RX lấy mẫu đơn phase7; chưa có toàn văn Specs1.2. Không tuyên bố đạt mọi specs.

- Kiểm tra cuối:11/11 module đồng bộ;25/25 vùng xem riêng;0 lỗi net/geometry/glyph-wire/đè đoạn khác net;11/11 graph Draw.io bật chỉnh sửa. Thử dịch khối20 đơn vị làm nhãn tín hiệu đi theo đúng20 đơn vị, sau đó trả model XML về nguyên trạng.512 tổ hợp phase TX khớp nhánh cập nhật nguồn; đây là kiểm tra biểu thức sơ đồ, không phải mô phỏng RTL.

## Kiểm tra bản WaveDrom14-12-2026

**DONE:**11 trang /36 vùng,24 waveform đo từ Icarus và14 state có màu; SVG/PNG và module copies đã đồng bộ. Hash file chính: `aaa6fe449932c4e97bd1e3c55ba3e932026d59571db7c8113d9ff2a3aa1beb8f`. Các phương trình baud/RX/MISO/IRQ, ưu tiên FSM SPI và khoảng TX16 tick đã được kiểm tra từ VCD. Rà soát I/O độc lập xác nhận đủ160 đầu tín hiệu, đúng nguồn/đích/rộng và không còn lỗi hành lang clock/reset đã phát hiện.11 file RTL không thay đổi; giới hạn specs và phạm vi mô phỏng có chủ đích vẫn giữ nguyên.
