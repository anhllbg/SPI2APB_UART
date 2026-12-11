# Đối chiếu sơ đồ, RTL và specs APB–UART

Ngày rà soát: 11/12/2026. Phạm vi: sơ đồ kiến trúc của 11 module, không sửa RTL. Nguồn yêu cầu: `C:/Engineering/TKS_EDABK/Bao_cao/Huong_dan/HD-APB-UART-tuong-tac.html`, đặc tả 1.1 ngày 01/11/2026. Nguồn triển khai: `C:/Engineering/TKS_EDABK/SPI2APB_UART/rtl`. Hash nguồn và kết quả kiểm tra thực tế nằm trong `VERIFICATION.json` cùng thư mục sơ đồ.

Không có Git repository tại cây nguồn đang chọn. Trạng thái được định danh bằng SHA256 của 11 file RTL. Phương pháp bố cục dùng hướng dẫn architecture/connector của repo `diagram-design`, kết hợp quy ước hình phần cứng trong bản Viterbi `path_storage_microarchitecture_rut_gon.drawio`. Yêu cầu của người dùng về khối đen trắng, góc vuông và khung màu nét đứt được ưu tiên.

## Những điểm đã sửa trên hình

| Phần | Chỉnh sửa và lý do |
|---|---|
| Đường dữ liệu RX | Bổ sung các phụ thuộc `tick`, `rx_prev`, `write_cfg`, `write_baud` liên quan phát hiện start, khởi tạo và hủy start. Bản cũ gom chức năng nên thiếu các đường vào này khi tách thành D/Q. |
| Trạng thái RX | Nối rõ `rx_phase` và `tick` vào `rx_sample`; `rx_complete` phản hồi vào logic kế tiếp; `rx_stop_bad` và `rx_sync` vào giải mã frame error. |
| TX | Gom logic FSM/mux/XOR và tách ngân hàng 13 bit trạng thái thực. Dùng các net RTL và biểu thức D kế tiếp thay cho đường điều khiển mang tên diễn giải chưa có phương trình cụ thể. |
| SPI | Nối đầy đủ trạng thái lệnh/dữ liệu, phản hồi 32 bit và `response_index` 5 bit. Tách logic giải mã APB/MISO khỏi thanh ghi, chỉ dùng pclk làm clock. |
| APB registers | Tách decode, logic cập nhật, hai ngân hàng FF và read mux. Đối chiếu các đường `baud_next`, byte strobe, phản hồi cấu hình và cờ RX qua câu lệnh hiện tại. |
| IRQ | Reset mềm được xử lý trong logic tính D của irq; FF chỉ nhận D, pclk, presetn. Không biểu diễn soft_reset như một FF dữ liệu thứ hai. |
| Bố cục | Căn hàng D/Q cùng thứ tự, gom phần tổ hợp → FF → decode, dùng chung nhánh clock/reset, tránh chồng đoạn dây và đặt nhãn bit ngoài tiêu đề. |

## Đối chiếu theo module

| Module | Đặc tả / chức năng | Kết quả đọc RTL và cách biểu diễn |
|---|---|---|
| `apb_uart` | Mục 2: 16 cổng, APB4, UART, CTS/RTS, IRQ | Giữ đủ tên/hướng/rộng; paddr 12, pstrb 4, pwdata/prdata 32. Wrapper chứa `apb_uart_core`. Ba cờ nội bộ không xuất ở cổng wrapper. |
| `apb_uart_core` | Mục 3: một clock, tick làm enable, RX/CTS đồng bộ | Đủ 8 instance thật: 2 sync_2ff, apb_regs, baud_timing, uart_tx, uart_rx, irq_ctrl, rts_ctrl. Khối chọn cfg[6] là phép chọn bit, không phải instance mới trong RTL. |
| `tt_um_hust_apb_uart` | Mục 2 và 9: pinout Tiny Tapeout, SPI bridge | Top instantiate bridge và core trực tiếp. ui[0:4] lần lượt RX, CTS, CS, SCLK, MOSI. uo[0:6] lần lượt TX, RTS, MISO, TX_DONE, RX_DONE, PARITY_ERR, IRQ. uo[7], uio_out, uio_oe bằng 0; các đầu vào dự phòng không dùng. |
| `apb_regs` | Mục 4, 8, 12: thanh ghi, E1–E5, reset mềm | 47 bit trạng thái: TXDATA 8, RXDATA 8, CFG 7, BAUD 16, IER 3, bốn cờ RX 4, reset_hold 1. `error` là biến tổ hợp, không phải FF. pready luôn 1. |
| `baud_timing` | Mục 5: BAUD phân số, tick 16× | 16 bit trạng thái: count 12 + acc 4. baud_sum 5 bit; baud_limit 12 bit; tick là enable tổ hợp từ phép so sánh. Không thêm miền clock. |
| `uart_tx` | Mục 6: LSB trước, 5–8 bit, parity, 1/2 stop, chờ CTS | 13 bit trạng thái: state 3, idx 3, phase 4, parity 1, second_stop 1, tx 1. tx_done giải mã state==IDLE. tx chỉ cập nhật tại pclk. |
| `uart_rx` | Mục 7: đồng bộ, xác nhận start, lấy mẫu, kiểm tra đủ stop | 23 bit trạng thái. rx_sample=`tick && rx_phase==7`: pha bắt đầu từ 0, giá trị 7 ứng với tick lấy mẫu thứ 8. rx_complete ở mẫu stop cuối và phản hồi FSM. rx_frame_bad=`rx_stop_bad || !rx_sync`. |
| `irq_ctrl` | Mục 12: ngắt mức, phản ánh thay đổi trong ≤2 pclk | 1 FF irq; D là OR của các nguồn có mặt nạ IER, soft reset xóa. Không dùng xung irq một chu kỳ hay irq tổ hợp trực tiếp ra chân. |
| `rts_ctrl` | Mục 2, 3, 12: điều khiển sẵn sàng nhận | 1 FF reset_pending. rts_n=`!presetn || reset_pending || reset_hold || rx_dis || rx_done`. Xem ghi chú nguồn phiên bản bên dưới. |
| `sync_2ff` | Mục 3, 7: đồng bộ đầu vào | 2 FF meta/dout mắc nối tiếp, cùng pclk và presetn, reset đều 1. Sơ đồ không dùng din làm clock. |
| `spi2apb` | Mục 9: mode 0, MSB trước, khung 56 bit | 103 bit trạng thái: 7 FF đồng bộ/lịch sử SCLK + 96 bit lệnh/dữ liệu/FSM. APB đọc kích hoạt khi bit_count cũ=7, ghi khi =47. MISO dùng trạng thái hiện tại và response_index. |

## Các phương trình / hành vi quan trọng đã kiểm tra khi đọc nguồn

- BAUD: `baud_sum={0,baud_acc}+{0,baud[15:12]}`; `baud_limit=baud_sum[4] ? baud[11:0] : baud[11:0]-1`; `tick=(baud_count==baud_limit)`. Ghi BAUD/reset mềm xóa count và acc; tick xóa count và cập nhật acc thấp 4 bit.
- Bản đồ thanh ghi byte: 0x000 TXDATA, 0x004 RXDATA, 0x008 CFG, 0x00C CTRL, 0x010 STAT, 0x014 BAUD, 0x018 IER. BAUD reset 0x900D; các thanh ghi lưu khác reset 0; tx_done sau reset là 1 từ giải mã trạng thái.
- CFG[1:0] chọn số data bit; [2] chọn 2 stop; [3] bật parity; [4] chọn chẵn/lẻ; [5] tx_dis; [6] rx_dis. Chỉ số data TX/RX 3 bit vì FSM riêng quản lý start/parity/stop; khác tên/độ rộng bit_idx gợi ý trong HTML không tự là sai đặc tả.
- RXDATA là một ô 8 bit. Đọc xóa bốn cờ; có khung mới khi đầy thì giữ byte/cờ cũ, đặt overrun. Đọc và hoàn tất RX cùng cạnh: đọc byte cũ, lưu byte mới, không tạo overrun mới. Reset mềm ưu tiên toàn bộ cập nhật đó.
- IRQ có công thức mặt nạ IER như mục 12 và được đăng ký. Soft reset đồng thời start có ưu tiên ở TX; reset_hold ngăn tác dụng APB trong chu kỳ hồi phục.
- SPI: các nhánh cập nhật đều nằm trong always posedge pclk. Điều kiện sườn SCLK dùng sclk_sync/sclk_prev; chỉ bit_count<56 mới đếm. psel/penable giải mã bus_state, pstrb là 0xF khi ghi và 0 khi đọc.

## Điểm chưa thể gắn nhãn “đạt toàn bộ specs”

1. **E3 / byte strobe:** bảng E3 của HTML không nói ngoại lệ strobe cho TXDATA; JavaScript trong HTML dùng strobe khác 0. RTL hiện tại dùng riêng pstrb[0]. Tài liệu `reviews/direct_fix_20261203/KET_QUA_SUA_RTL.md` ghi đây là sửa theo SI-04 của testbench thầy, gắn nhãn 1.2. Hình phải bám RTL hiện tại và giữ điểm này trong báo cáo; chưa có toàn văn 1.2 để tuyên bố đồng nhất tất cả yêu cầu.
2. **RTS sau nhả reset:** HTML nêu RTS=1 “sau reset” nhưng cũng nêu RX bật/đệm trống thì RTS=0. RTL bổ sung reset_pending theo SI-09: FF được set trong reset và clear tại cạnh pclk đầu tiên. Sơ đồ có FF này, không dùng công thức cũ thiếu reset_pending.
3. **MISO và CS:** HTML viết MISO=0 khi spi_cs_n=1; RTL chặn theo cs_sync đã đồng bộ. Vì vậy tồn tại trễ đồng bộ sau khi CS ngoài lên 1. Hình thể hiện cs_sync đúng code; yêu cầu chặn ngay theo chân thô cần được thầy chốt nếu là tiêu chí bắt buộc. Không tự sửa RTL trong tác vụ vẽ hình.
4. **Các lựa chọn biên:** bỏ start khi tx_dis=1, đọc RXDATA rỗng trả byte lưu, hủy START khi ghi CFG/BAUD trước xác nhận, và CS phải giữ đủ lâu cho đồng bộ là các hành vi đọc từ RTL. Không biến chúng thành yêu cầu mới của thầy chỉ vì đã vẽ trên hình.

## Phạm vi kiểm chứng

Đã trích tên/hướng/rộng cổng, instance map, thanh ghi tuần tự và phụ thuộc dữ liệu/điều kiện trong các always/assign. Bộ phân tích chỉ hỗ trợ cú pháp hiện có và dừng khi gặp câu lệnh ngoài phạm vi; phụ thuộc điều khiển được giữ bảo thủ, không tối giản theo tổng hợp. Các nhánh giữ giá trị được đối chiếu thủ công và vẽ feedback Q→D logic. Đã kiểm tra hình học và đường đi graph source→sink; kiểm tra này không chứng minh phương trình chức năng hay thứ tự ưu tiên bằng mô phỏng.

Chưa chạy thêm regression, formal/LEC, synthesis hay STA trong tác vụ này. Các báo cáo PASS trước đây không được tính thành kết quả mới cho bản vẽ. Sơ đồ là kiến trúc RTL, không phải schematic sau synthesis.
