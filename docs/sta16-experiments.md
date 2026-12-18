# Tám phương án tối ưu ở STA_16

**Chọn T08** với PL/GRT 0,05/0,05 ns, 16 buffer clock trung gian giảm từ clkbuf_8 xuống clkbuf_2 và Power Recovery giữ ở 10%. Diện tích cell giảm 0,22% và công suất ước tính giảm 6,94% so với STA_15. [Kết quả sau đi dây](physical-design.md).

T01–T08 trong bảng này là mã phương án layout, độc lập với mã testcase UART. Các thử nghiệm cùng xuất phát từ STA_15 T07. Giữ nguyên RTL, SDC và tần số 25 MHz. Hai cột PL và GRT là dự phòng hold khi sửa timing. Drive là mức lái của 16 buffer trung gian trong clock.tcl. Recovery là tỷ lệ đường được xem xét để giảm công suất.

| Lần | PL/GRT (ns) | Drive | Cụm | Recovery | Cell (µm²) | Power (mW) | Setup (ns) | Hold (ns) | Kết quả |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| STA_15 T07 | 0.025/0.01 | 8 | 8 | 10% | 11263.3 | 0.387197 | 16.617426 | 0.026835 | Mốc |
| [T01](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48926764164) | 0.05/0.01 | 8 | 8 | 10% | 11378.4 | 0.389574 | 16.604317 | 0.055892 | Đạt |
| [T02](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48926778153) | 0.025/0.05 | 8 | 8 | 10% | 11313.4 | 0.388508 | 16.617872 | 0.035909 | Hold dưới 0,05 ns |
| [T03](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48926791724) | 0.05/0.05 | 8 | 8 | 10% | 11378.4 | 0.389574 | 16.604317 | 0.055892 | Viewer hết thời gian |
| [T04](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48926804653) | 0.05/0.05 | 4 | 8 | 10% | 11288.3 | 0.369026 | 16.635522 | 0.056316 | Lỗi tải gói |
| [T05](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48926818479) | 0.05/0.05 | 8 | 8 | 15% | 11374.7 | 0.389803 | 16.612962 | 0.055837 | Đạt |
| [T06](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48926832463) | 0.05/0.05 | 8 | 8 | 20% | 11374.7 | 0.389803 | 16.612962 | 0.055837 | Đạt |
| [T07](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48927407533) | 0.05/0.01 | 4 | 8 | 15% | 11284.6 | 0.369167 | 16.630992 | 0.057064 | Đạt |
| [T08](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48927422537) | 0.05/0.05 | 2 | 8 | 10% | 11238.3 | 0.360342 | 16.629390 | 0.056290 | Đạt |

## Kết luận

T08 có diện tích và công suất thấp nhất trong các lần thử đạt yêu cầu. Hold nhỏ nhất tại min_ff_n40C_1v95 đạt 56,29 ps, cao hơn ngưỡng 50 ps khoảng 6,29 ps. So với STA_15, số buffer sửa timing tăng từ 77 lên 89. Công suất nhóm clock tại max FF giảm từ 0,159970 xuống 0,131049 mW. Diện tích die giữ nguyên.

T02 có hold dương nhưng chưa đạt 50 ps. T03 hết thời gian triển khai viewer. T04 gặp HTTP 403 từ kho gói Microsoft trên Ubuntu trước khi chạy workflow test. T08 đã qua cả test, docs, GDS, mô phỏng mức cổng, precheck và viewer.

Trong E8, setup SS/max của OpenSTA cục bộ cao hơn số liệu chính thức 0,000142 ns. Hold FF/min khớp đến 8 chữ số thập phân. Dùng metrics.json sau đi dây cho kết luận chính.
