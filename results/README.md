# Tra cứu kết quả

| Câu hỏi | Mở tệp |
|---|---|
| Test nào đạt, còn chờ xác nhận điều gì? | [Bảng của nhóm](verification/rtl_regression.csv), [trích log](verification/rtl_regression.log), [phạm vi kiểm chứng](../docs/verification/results.md) |
| Mỗi test công khai đã kiểm tra bao nhiêu lần? | [Đối chiếu RTL và netlist](verification/public_rtl_vs_netlist.csv) |
| EQY đã chứng minh được điều gì? | [Kết quả](verification/eqy.log) và [các bước quy nạp](verification/k_induction.log) |
| Có bao nhiêu cell sau tổng hợp? | [Lõi APB](synthesis/apb/apb_uart.stat.txt) và [wrapper](synthesis/wrapper/tt_um_hust_apb_uart.stat.txt) |
| Trước layout có những vi phạm nào? | [TT](pre_layout/tt/), [SS](pre_layout/ss/), [FF](pre_layout/ff/) |
| Sau layout còn vi phạm ở góc nào? | [CSV chín góc](post_layout/corners.csv), [metrics](post_layout/metrics.json) và [kiểm tra STA_16](post_layout/verification.json) |
| DRC, LVS và antenna đạt chưa? | [Kết quả kiểm tra vật lý](post_layout/manufacturability.rpt) |
| Tác động của thay đổi SDC? | [Số đo từng cấu hình](sensitivity/) và [bảng so sánh](../docs/clock-uncertainty.md) |
| Demo trên FPGA dùng bao nhiêu tài nguyên? | [Tài nguyên, TimeQuest và log mô phỏng](../fpga/reports/) |

Trong [post_layout](post_layout/), mỗi thư mục mang tên RC, PVT, nhiệt độ và điện áp. Ví dụ [max_ss_100C_1v60](post_layout/max_ss_100C_1v60/) là RC lớn nhất, cell chậm, 100 °C và 1,60 V. File `setup.rpt` và `hold.rpt` tương ứng với `max.rpt` và `min.rpt` trong báo cáo gốc. Cột công suất của CSV lấy từ dòng Total của từng `power.rpt` và đổi từ W sang mW.

[metrics.json](post_layout/metrics.json) phân biệt `design__die__area`, `design__core__area` và `design__instance__area__stdcell`. Khi so sánh diện tích toàn bộ khối dùng diện tích die. Khi so sánh kích thước cell sau tối ưu dùng diện tích standard cell.

Các tệp log mô phỏng được trích từ kết quả của nhóm, bỏ đường dẫn máy và thông tin khởi động. Các bảng, báo cáo và netlist tham chiếu không bị ghi đè khi chạy lệnh ở thư mục gốc.

## Kiểm tra bản đóng gói

| Phép thử đã chạy lại | Kết quả |
|---|---|
| Icarus Verilog, T01 / T14 / T15 | 4.076 / 367 / 147 phép so, không có lỗi |
| Wrapper qua cocotb, RTL và mô hình cổng chức năng | Reset và đọc BAUD đều đạt ở hai mức |
| Yosys, hai top | Hai netlist trùng khớp từng byte với netlist tham chiếu tương ứng |
| OpenSTA | Ba bảng tóm tắt trước layout và chín bảng khảo sát SDC khớp với dữ liệu lưu |
| EQY | Chứng minh tương đương thành công trên netlist APB tham chiếu |

Kết quả hồi quy đầy đủ, 20 test công khai, GLS có SDF, bố trí và đi dây, kiểm tra FPGA lấy từ những lần chạy đã lưu. Hai workflow trong kho này chưa được chạy trên GitHub từ bản đóng gói này.

Để đối chiếu mã nguồn, netlist, cấu hình và dữ liệu timing chính, chạy `sha256sum -c SHA256SUMS` từ thư mục gốc bằng Bash. Danh sách này được tạo khi đóng gói, không bao gồm các tài liệu Markdown.
