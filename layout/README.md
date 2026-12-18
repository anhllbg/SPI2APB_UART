# Layout cuối của SPI–APB–UART

Mở [file GDSII](gds/tt_um_hust_apb_uart.gds) trong KLayout và chọn top `tt_um_hust_apb_uart`. Khung 1×1 của dự án có kích thước 161 × 111,52 µm. Đây là layout khối của nhóm trong hệ thống Tiny Tapeout.

![Bố trí và đi dây](render/tt_um_hust_apb_uart.png)

| Thư mục | Dùng để |
|---|---|
| [gds](gds/) | Xem hình học của các lớp và cấu trúc cell |
| [def](def/) và [lef](lef/) | Tra vị trí cell, đường dây, biên và chân của khối |
| [nl](nl/) | Đọc netlist sau layout cho OpenSTA và mô phỏng có SDF |
| [pnl](pnl/) | Mô phỏng netlist có chân nguồn VPWR và VGND |
| [sdc](sdc/) | Đọc ràng buộc thời gian sau đi dây |
| [spef](spef/) | Nạp ký sinh dây theo RC min, nom hoặc max |
| [sdf](sdf/) | Gắn trễ cho mô phỏng ở từng tổ hợp PVT và RC |
| [lib](lib/) | Mô hình thời gian của chính khối đã triển khai ở chín tổ hợp |

Khi chạy lại STA trên netlist, dùng thư viện standard cell SKY130 HD của PDK. Thư mục `lib` ở đây chỉ chứa mô hình của khối UART do luồng thực hiện tạo ra.

[Thống kê chín góc](../results/post_layout/corners.csv) · [Phân tích STA](../docs/physical-design.md) · [Thông số tile](../results/post_layout/tile_config.json)
