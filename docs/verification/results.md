# Kết quả kiểm chứng

[Phạm vi và tiêu chí kết thúc](testplan.md) · [Cách thực hiện từng testcase](cases.md) · [Báo cáo Code Coverage](../../results/verification/coverage/README.md)

## Testbench của nhóm

[Top tb_spec](../../tb/tb_spec.v) tạo clock, điều khiển DUT và ghi kết quả. Khi biên dịch, đưa thư mục `tb` vào đường dẫn include. Chỉ biên dịch `tb_spec.v` cùng RTL vì bốn file còn lại chứa các task đặt bên trong top.

| File | Nội dung |
|---|---|
| [core_tests.v](../../tb/core_tests.v) | Reset, thanh ghi, lỗi APB, cấu hình, các tình huống điều khiển |
| [matrix_tests.v](../../tb/matrix_tests.v) | Quét cấu hình khung, baud, dữ liệu, pha, phát và thu đồng thời |
| [receive_tests.v](../../tb/receive_tests.v) | Các tình huống nhận, lỗi, trạng thái và chuỗi thao tác |
| [wrapper_tests.v](../../tb/wrapper_tests.v) | Gửi khung SPI, thử lỗi và kiểm tra tích hợp wrapper |

Lần chạy đầy đủ trên Questa Intel Starter 2024.3 dùng seed 12345. T13 sử dụng 10 seed liên tiếp từ 12345 đến 12354. Cả 15 testcase chính và B01 đều đạt, có 582.801 phép so và 0 lỗi. B01 kiểm tra 230.400, 460.800 và 921.600 baud. Quét pha mở rộng T07 không bật trong lần này.

[Bảng kết quả theo mã](../../results/verification/rtl_regression.csv) và [trích log theo từng phần](../../results/verification/rtl_regression.log) tách các loại kết quả sau.

- **CORE/SPEC** bao gồm kỳ vọng đã xác định, trong đó có thời điểm nhả RTS_N và điều kiện báo lỗi TXDATA theo PSTRB[0].
- **RTL/ASSUMPTION** gồm 426 phép so theo giả thiết về hành vi của thiết kế. Các phép so này đã nằm trong tổng số.
- **PENDING** có 15 lượt ghi nhận, gồm T01 một lượt, T10 hai lượt, T14 mười lượt và T15 hai lượt. Các điểm liên quan đến reset mềm, nhận start, nhiễu, biên CS, MISO và khung SPI ngoài chuẩn. Một vấn đề có thể xuất hiện ở nhiều pha.
- **UNMEASURED** gồm thời điểm cập nhật nội bộ qua APB ở T02, cạnh đổi tx_done ở T05 và cạnh đổi cờ nhận ở T12. Việc đọc trạng thái sau đó không xác định được chính xác cạnh thay đổi.

`TB_SUCCESS` chỉ xác nhận các phép so đã thực hiện. Khi cần phân tích một lỗi, lưu lại mã test, seed, cấu hình, tín hiệu quan sát và thời điểm xuất hiện.

## Code Coverage mức RTL (Questa 2025.2)

Nhóm chạy lại toàn bộ `tb/tb_spec.v` (`T01–T15` và `B01`, `+BONUS +SEED=12345`) trên 11 module RTL chính trong `src/` bằng **Questa Altera Starter FPGA Edition-64 2025.2** có bật `+cover=bcesft`. Lần chạy đạt `TB_SUCCESS` với **582.801 phép so, 0 lỗi, 0 cảnh báo biên dịch** ([log đầy đủ](../../results/verification/coverage/tb_spec_T01-T15_B01_seed12345.log)).

Khi lọc riêng 11 Design Unit RTL trong `src/` (loại trừ mã testbench), tổng độ phủ **Total Coverage By Design Unit đạt `95,15%`** ([tóm tắt](../../results/verification/coverage/coverage_rtl_summary.txt) · [chi tiết](../../results/verification/coverage/coverage_rtl_details.txt) · [HTML tương tác (ZIP)](../../results/verification/coverage/coverage_html.zip)):

| Hạng mục | Bins | Hits | Misses | Tỷ lệ | Ghi chú |
|---|---:|---:|---:|---:|---|
| Statements | 226 | 224 | 2 | **99,12%** | 2 nhánh phòng thủ `default:` trạng thái bất hợp lệ ở `uart_tx` và `uart_rx` |
| Branches | 131 | 129 | 2 | **98,47%** | 2 nhánh `default:` ở `uart_tx` và `uart_rx` |
| Conditions | 48 | 48 | 0 | **100,00%** | Đạt tuyệt đối |
| Expressions | 87 | 86 | 1 | **98,85%** | 1 nhánh biểu thức trong `apb_regs` |
| FSM States | 14 | 14 | 0 | **100,00%** | Đủ 3 state `spi2apb`, 6 state `uart_tx`, 5 state `uart_rx` |
| FSM Transitions | 25 | 23 | 2 | **92,00%** | 2 chuyển trạng thái chờ/override của `spi2apb` (`apb_regs` luôn kéo `pready = 1`) |
| Toggles | 1.146 | 890 | 256 | **77,66%** | Các bit nối cứng/không dùng (`uio_out=0`, `uio_oe=0`, `uo_out[7]=0`, `pready=1`, bit cao `prdata`/`paddr`) |

## Bộ công khai và mô phỏng sau tổng hợp

Với `apb_uart`, nhóm chạy 20 test công khai trên RTL rồi chạy lại trên [netlist APB của Yosys](../../results/synthesis/apb/apb_uart.v) bằng QuestaSim 10.7c. Cả hai lượt dùng seed 1. Mỗi mức đạt 20/20 với 565.688 phép so và 0 lỗi. [Bảng đối chiếu](../../results/verification/public_rtl_vs_netlist.csv) ghi từng mã và số phép so ở hai mức.

Mô phỏng sau tổng hợp dùng mô hình chức năng SKY130 HD, không gắn SDF. Hai cell tạo hằng chỉ dùng một ngõ ra mỗi cell. Bốn cảnh báo vopt-2685/2718 trong lần biên dịch liên quan đến ngõ ra còn để hở.

Bộ 108 test ẩn chưa chạy được do giới hạn hỗ trợ mã bảo vệ và giấy phép mô phỏng. Kho này chỉ lưu kết quả kiểm tra do nhóm chạy. Không phân phối mã test, mô hình tham chiếu hay tệp mã hóa của học phần.

## Kiểm tra tương đương logic

[EQY](../../formal/G6.eqy) so sánh RTL với đúng netlist APB phía trên. [Mô hình quan sát](../../formal/observe.v) giữ reset tích cực trong chu kỳ đầu và cấp cùng đầu vào cho hai phía. Nhóm quan sát 32 bit PRDATA và năm tín hiệu PREADY, PSLVERR, TX, RTS_N, IRQ.

Bộ tổng hợp mã hóa lại trạng thái TX từ ba bit sang sáu bit one-hot. Mô hình chuyển mã RTL sang cùng biểu diễn và kiểm tra tính hợp lệ của mã trạng thái. Bước cơ sở kiểm tra các bước 0–3. Bước quy nạp chứng minh quan hệ được duy trì khi tiến thêm một chu kỳ. Độ sâu cấu hình là 4.

[Kết quả EQY](../../results/verification/eqy.log) và [log quy nạp](../../results/verification/k_induction.log) đều đạt. Kết luận áp dụng theo chu kỳ pclk sau reset, trong mô hình đã đặt. Cầu SPI, trễ vật lý và các thay đổi giữa hai cạnh clock nằm ngoài phạm vi này.

<a id="sdf"></a>
## Mô phỏng sau đi dây với SDF

Layout có top `tt_um_hust_apb_uart`. Test công khai yêu cầu top `apb_uart` và truy cập APB trực tiếp. Lần thử nạp P1.1 ở cả ba góc dừng trước khi phát kích thích. Do đó chưa xác nhận 60 tổ hợp của 20 test và ba góc. Đổi tên top cũng không tạo được các thao tác ghi từng byte hay địa chỉ lệch hàng qua SPI.

Nhóm chạy [test SPI riêng](../../tb/post_route/tb_sta16_spi.v) trên [netlist sau đi dây](../../layout/nl/tt_um_hust_apb_uart.nl.v). Với clock 25 MHz và SPI 2,5 MHz, test kiểm tra TX, RTS_N, IRQ trong và sau reset, đọc BAUD bằng 0x900D, ghi CFG bằng 3, đọc lại CFG và kiểm tra hai bit lỗi trả về.

| Góc | Chế độ nạp vào `/tb_sta16_spi/dut` | Lỗi | Cảnh báo | Trích log |
|---|---|---:|---:|---|
| TT/nom | `-sdftyp` | 0 | 75 | [TT](../../results/verification/spi_nom_tt.log) |
| SS/max | `-sdfmax` | 0 | 75 | [SS](../../results/verification/spi_max_ss.log) |
| FF/min | `-sdfmin` | 0 | 70 | [FF](../../results/verification/spi_min_ff.log) |

Mỗi lượt có 68 cảnh báo về ngõ ra cell để hở. Số cảnh báo SDF-3438 khi gắn trễ liên kết vào cell nguồn lần lượt là 7, 7 và 1. Lượt FF còn có một cảnh báo dọn thư mục làm việc.

Lần chạy gốc dùng thư viện mô phỏng tạm có khai báo wire tường minh và bỏ qua mô hình lpflow_bleeder_1 sau khi xác nhận cell này không có trong netlist. Người chạy lại cần chuẩn bị mô hình timing tương thích. Các [file SDF](../../layout/sdf/) được lưu theo đúng tên góc. Lệnh `make wrapper GATES=yes` chỉ chạy test chức năng không gắn SDF.
