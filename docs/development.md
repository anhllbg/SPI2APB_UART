# Quá trình thực hiện dự án

## Từ đặc tả đến mô hình RTL

Nhóm xác định hai phạm vi kiểm chứng ngay từ giao diện. Lõi có cổng APB trực tiếp để kiểm tra từng byte và từng địa chỉ. Wrapper dùng giao tiếp SPI để đưa cùng lõi lên Tiny Tapeout và FPGA.

1. Phân tích yêu cầu reset, truy cập APB, định dạng UART, sai lệch baud, ngắt và điều khiển luồng. Đối chiếu các trường hợp biên với mô hình thanh ghi và điều kiện kiểm tra của học phần.
2. Tách thiết kế thành [các module chức năng](architecture.md). RTL sử dụng một clock, bộ chia baud tạo tick. RX và CTS_N đi qua hai tầng đồng bộ. Cầu SPI tạo hai pha setup và access trên APB.
3. Viết [testplan](verification/testplan.md) và [mô tả từng phép thử](verification/cases.md). Gom phạm vi thành T01–T13 cho lõi, T14–T15 cho wrapper và B01 cho baud cao. Tách riêng phép so theo giả thiết và các mốc chưa kiểm chứng.
4. Viết testbench Verilog tự kiểm tra và chạy hồi quy. Đối chiếu với bộ công khai, sửa điều kiện ghi TXDATA và thời điểm nhả RTS_N. Xem [kết quả và giới hạn](verification/results.md).
5. Tổng hợp top APB và top Tiny Tapeout riêng. Chạy mô phỏng mức cổng và EQY trên top APB. Phân tích đường setup và hold, triển khai vật lý và trích ký sinh trên top Tiny Tapeout.
6. Tích hợp wrapper lên DE2-115, tạo clock 25 MHz bằng PLL, xác nhận dữ liệu bằng ESP32, bổ sung LED và LCD 16×2. [Hướng dẫn demo](../fpga/README.md) mô tả kết nối và tiêu chí quan sát.

## Diễn biến từ STA_01 đến STA_16

Mỗi hàng là phương án được giữ lại của một vòng sau đi dây. Hai cột thời gian là slack nhỏ nhất, tính bằng ns. Cột DRV ghi lần lượt số vi phạm chuyển mức, điện dung và fanout theo báo cáo tổng hợp, không cộng dồn các góc.

| Lần | Thao tác và kết quả chính | Setup | Hold | DRV | Cảnh báo lint |
|---|---|---:|---:|---:|---:|
| 01 | Lập mốc ban đầu. Timing đạt nhưng còn 93 điểm chuyển mức và một fanout vượt giới hạn. | 17,823942 | 0,108750 | 93 / 0 / 1 | 7 |
| 02 | Thử cấu hình sửa tải và cây clock trong luồng Tiny Tapeout. | 18,631156 | 0,108828 | 70 / 0 / 1 | 7 |
| 03 | Chia tải clock thành nhánh và tăng khả năng lái của các cổng có sườn chậm. | 18,625148 | 0,108190 | 65 / 0 / 0 | 7 |
| 04 | Thử loại hai cell yếu bằng cấu hình chuẩn. Một vi phạm fanout xuất hiện lại. | 16,819608 | 0,108556 | 47 / 0 / 1 | 7 |
| 05 | Khôi phục phân nhánh clock. Chọn cổng cần sửa dựa trên RC sau định tuyến toàn cục. | 17,035255 | 0,108458 | 29 / 0 / 0 | 7 |
| 06 | Xác nhận kết nối và sửa ba cổng còn vi phạm. Để công cụ cập nhật ký sinh đúng thứ tự. | 17,007152 | 0,108840 | 0 / 0 / 0 | 7 |
| 07 | Xử lý 7 cảnh báo về bit và tín hiệu không sử dụng trong 6 file RTL. Các tên cell sau tổng hợp thay đổi. | 16,915412 | 0,102654 | 75 / 0 / 0 | 0 |
| 08 | Dò cổng lái theo kết nối ở nhiều góc. Dùng ngưỡng chọn trước 0,60 ns để sửa slew. | 17,366683 | 0,102661 | 0 / 0 / 0 | 0 |
| 09 | Thử giảm công suất trên 20% đường. Bảo vệ các cổng đã sửa trước khi giảm mức lái. | 17,366695 | 0,102660 | 0 / 0 / 0 | 0 |
| 10 | Cập nhật ba file RTL và bỏ lần ước lượng RC bổ sung gây lỗi trạng thái ký sinh. | 15,137341 | 0,105021 | 26 / 0 / 0 | 0 |
| 11 | Tạm tắt bước giảm công suất, tăng mức lái hai cổng NOR và chèn hai buffer. | 15,681876 | 0,105194 | 6 / 0 / 0 | 0 |
| 12 | Chèn thêm buffer tại net `_0285_`. Toàn bộ kiểm tra DRV và lint đạt trên RTL mới. | 15,630493 | 0,104709 | 0 / 0 / 0 | 0 |
| 13 | Chọn T06. Thay cấu hình buffer của cây clock để giảm diện tích và công suất. | 16,550189 | 0,092548 | 0 / 0 / 0 | 0 |
| 14 | Tăng dự phòng hold ở placement và global routing lên 0,15 và 0,10 ns. | 15,500032 | 0,164888 | 0 / 0 / 0 | 0 |
| 15 | Chọn T07. Thử hạ dự phòng để giảm diện tích, hold còn 26,835 ps. | 16,617426 | 0,026835 | 0 / 0 / 0 | 0 |
| 16 | Chọn T08. Dự phòng hold 0,05 ns ở cả hai bước. Giảm mức lái 16 buffer trung gian. | 16,629390 | 0,056290 | 0 / 0 / 0 | 0 |

## Hai lần thay đổi RTL cần chú ý

Ở STA_07, nhóm xử lý các tín hiệu chưa dùng trong wrapper, bộ thanh ghi, cầu SPI, bộ phát, bộ thu và top APB. Kết quả ánh xạ thay đổi nên các tên cổng của lần trước không còn đủ tin cậy. Từ đó nhóm kiểm tra tên cell, kiểu cell và net thực tế trước khi tối ưu.

Ở STA_10, ba file thay đổi hành vi giao tiếp.

- [apb_regs.v](../src/apb_regs.v) kiểm tra `pstrb[0]` khi ghi TXDATA lúc TX bận. Nếu chỉ ghi các byte cao, dữ liệu không đổi và không phát sinh lỗi TXDATA bận.
- [rts_ctrl.v](../src/rts_ctrl.v) thêm `reset_pending` để giữ RTS_N cao qua lần lấy mẫu đầu sau reset cứng.
- [apb_uart_core.v](../src/apb_uart_core.v) nối clock vào khối RTS.

Từ STA_10 đến STA_16, nhóm giữ nguyên chức năng RTL. Các thay đổi sau đó tập trung vào cách triển khai vật lý. Khi sửa RTL, cần tổng hợp lại trước khi áp dụng những thao tác phụ thuộc tên instance.

## Lựa chọn phương án cuối

| Phương án | Diện tích cell (µm²) | Công suất lớn nhất (mW) | Hold nhỏ nhất (ps) |
|---|---:|---:|---:|
| STA_12 | 13.436,6 | 0,574926 | 104,709 |
| STA_13 T06 | 12.289,3 | 0,403011 | 92,548 |
| STA_14 | 12.949,9 | 0,409748 | 164,888 |
| STA_15 T07 | 11.263,3 | 0,387197 | 26,835 |
| **STA_16 T08** | **11.238,3** | **0,360342** | **56,290** |

Ở STA_13, nhóm thay `CTS_ROOT_BUFFER` từ `clkbuf_16` thành `clkbuf_1`. Trong lần chạy này, thay đổi cũng tác động đến buffer lá. Tần số thiết kế vẫn là 25 MHz.

STA_14 có dự phòng hold lớn hơn nhưng cần nhiều diện tích hơn. STA_15 giảm diện tích và công suất nhưng không đạt mục tiêu mới là hold tối thiểu 50 ps. Ở STA_16, nhóm so sánh [tám phương án](sta16-experiments.md). T08 giảm mức lái của 16 buffer trung gian từ `clkbuf_8` xuống `clkbuf_2` và giữ tỷ lệ xem xét giảm công suất ở 10%.

So với STA_15, công suất ước tính giảm 6,94%, diện tích standard cell giảm 0,22% và hold tăng 29,455 ps. Diện tích die cố định theo khung 1×1 của Tiny Tapeout.

## Hồ sơ bàn giao

Các số liệu lịch sử tóm tắt những lần thử của nhóm. Kho này giữ một bộ RTL, các báo cáo chi tiết và layout của phương án cuối. Các mốc T01–T08 trong bảng tối ưu vật lý là mã phương án, độc lập với mã testcase chức năng.

[Quy trình và công cụ](../flow/README.md) · [Đường găng](critical-path.md) · [Chín tổ hợp PVT và RC](physical-design.md) · [Độ nhạy của SDC](clock-uncertainty.md)
