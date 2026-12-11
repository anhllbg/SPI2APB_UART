# Kiến trúc chức năng RTL — draw.io

Mở `RTL_FUNCTIONAL_ARCHITECTURE.drawio` bằng Draw.io Integration trong VS Code. Có 11 trang, mỗi trang ứng với một module RTL.

Khối nền trắng, viền/chữ/dây màu đen. Khung màu nét đứt phân vùng chức năng. Mỗi dây đều có vạch chéo và số bit, kể cả dây 1 bit. Chấm đen là điểm rẽ nhánh cùng net; cầu vượt là hai net giao nhau không nối. Dây gắn vào cổng thật của khối nên cập nhật khi di chuyển khối.

Trang core và wrapper mô tả các instance thực. Các trang leaf phân rã chức năng của always/assign, không khẳng định các phân vùng đó là module con đã được instantiate. Các nhãn điều kiện bằng tiếng Việt là đường điều khiển ở mức chức năng. Đồng bộ hai tầng được thể hiện ở mức chức năng lấy mẫu/ổn định.

RXDATA là một ô dữ liệu, không phải FIFO. Top TinyTapeout instantiate `spi2apb` và `apb_uart_core` trực tiếp; `apb_uart` được vẽ riêng đúng RTL. `uio_out`, `uio_oe` và bit `uo_out[7]` được nối hằng 0; các đầu vào không dùng được thể hiện riêng.

`previews/` chứa SVG/PNG kiểm tra trực quan; bản chỉnh sửa chính là `.drawio`. `VERIFICATION.json` ghi hash 11 file nguồn và kiểm tra I/O, độ rộng, liên kết, dây xuyên khối và hình học. Không sửa RTL.
