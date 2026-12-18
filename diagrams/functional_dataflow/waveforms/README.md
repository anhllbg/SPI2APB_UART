# APB–UART timing — WaveDrom

40 waveform cho đủ 11 module, lấy từ **mô phỏng RTL thực tế** bằng Icarus Verilog. Mã WaveDrom nằm trong [sources/](sources/), SVG/PNG trong [renders/](renders/). Mở [index.html](index.html) để xem ở kích thước gốc và truy cập mã từng hình. Mỗi trang trong file draw.io chính có một vùng Waveforms riêng; ảnh SVG được nhúng vào file nên không phụ thuộc đường dẫn ngoài.

Tên tín hiệu dùng Arial thường màu xanh, dữ liệu và đường tín hiệu dùng màu đen. Chỉ các ô đáng chú ý có màu nền. Vàng và cam phân biệt các pha hoặc các mốc điều khiển. Xanh nhạt đánh dấu dữ liệu, xung chốt hoặc phản hồi. Đỏ nhạt đánh dấu lỗi, thao tác hủy hoặc reset. Màu không biểu thị mức logic.

Các cửa sổ chi tiết lấy mẫu mỗi 5 ns với chu kỳ pclk 10 ns. VCD được đọc 2 ns sau mỗi cạnh clock để quan sát kết quả sau cập nhật thanh ghi. Khung TX đầy đủ lấy mẫu mỗi 160 ns, tương ứng 16 tick/bit khi tick = 1. Hình MISO lấy một mẫu mỗi 80 ns trong 32 bit phản hồi. Trục thời gian từng hình bắt đầu tại 0 ns. Địa chỉ và dữ liệu dùng hệ thập lục phân, bộ đếm và chỉ số dùng hệ thập phân. Hàng EVENT trong WaveJSON là dữ liệu mô tả, được ẩn khi xuất hình. Các giản đồ mô tả thời gian chức năng, không thể hiện độ trễ cổng hay kết quả đo setup và hold.

| Module | Nội dung |
|---|---|
| tt_um_hust_apb_uart | SPI → APB, lần lượt ghi CFG, TXDATA và CTRL, phát 0x53 theo 8N1 |
| apb_uart | APB start và CTS, phản ứng TX ở wrapper |
| apb_uart_core | start_tx, đồng bộ CTS và trạng thái TX con |
| spi2apb | command7, data47, APB wait/completion, status54/55, giới hạn 56, CS đồng bộ, đọc RXDATA 0x53 và trả 32 bit trên MISO |
| apb_regs | CFG write; overrun giữ byte cũ; đọc RXDATA đồng thời nhận byte mới; soft_reset/reset_hold, ghi TXDATA khi bận và BAUD có phần nguyên bằng 0 |
| baud_timing | BAUD=0x8003; khoảng tick phân số; write_baud, soft_reset và BAUD = 1 |
| uart_tx | WAIT_CTS; phase15; A5/8 data/even parity/2 stop, đổi CTS và reset giữa khung |
| uart_rx | False/valid START; phase7; DATA/PARITY; stop cuối; ghi CFG hoặc BAUD hủy START, chốt RXDATA, sai parity và lỗi từng bit dừng |
| irq_ctrl | IER mask, IRQ đăng ký, ưu tiên soft_reset, nhiều nguồn ngắt đồng thời |
| rts_ctrl | Active-low readiness, reset_pending, reset_hold/rx_dis/rx_done, đọc RXDATA cho phép gửi tiếp |
| sync_2ff | meta/dout qua hai cạnh pclk |

Hai phép thử tích hợp tại top dùng cùng dữ liệu 0x53. Phép phát ghi TXDATA rồi ghi CTRL. Phép nhận kích thích chân RX độc lập rồi đọc RXDATA qua SPI và kiểm tra cả 32 bit MISO. Hai phép thử không nối vòng TX với RX.

Cửa sổ SPI read cố ý đặt `pready=0` rồi cho hoàn tất với `pslverr=1` để thể hiện wait và lỗi APB; cửa sổ SPI write minh họa giao dịch bình thường. UART dùng `cfg=0x1F`, dữ liệu `0xA5`, `tick=1` cho các unit TX/RX; wrapper/core dùng cấu hình8N1 và baud nguyên1. Đây là các kích thích kiểm tra riêng từng khối, không phải cùng một phiên UART chạy xuyên toàn bộ11 instance.

## Tái tạo

Trong thư mục này, dùng Node20+, Python3, Icarus12 (native hoặc WSL trên Windows):

```sh
npm ci --ignore-scripts
python run.py
```

`run.py` chỉ dùng `../../../rtl/*.v`; không dùng bản `src/` hoặc RTL tham khảo. Nó biên dịch `tb_timing.sv`, chạy mô phỏng, xuất VCD vào `.build/` (không commit), tạo WaveJSON, render bằng WaveDrom3.11.1 và resvg2.6.2, rồi kiểm tra các phương trình/thời điểm độc lập trong `verify.py`. Phiên bản dependency khóa trong `package-lock.json`. Mỗi giá trị và thời điểm lấy mẫu được lưu trong [manifest.json](manifest.json); kết quả trong [VERIFICATION.json](VERIFICATION.json).

`python integrate_drawio.py` là bước **riêng**, chỉ cập nhật vùng WaveDrom do script sở hữu và giữ nguyên 14 state có sẵn. Nó giữ nguyên các cell kiến trúc, dây, vị trí và ID trang hiện có. Sau đó đồng bộ các trang trong modules/, xuất lại previews/ bằng Draw.io và chạy `python verify_drawio.py`. Không chạy các generator kiến trúc cũ.

Đây là các tình huống mô phỏng chức năng có chủ đích, không phải toàn bộ testplan, formal, synthesis, STA, mô phỏng metastability hoặc signoff mọi cấu hình UART. Không thêm FSM cho8 wrapper/module không có FSM riêng. Các điểm Spec1.1/RTL và việc thiếu toàn văn Spec1.2 tiếp tục được ghi trong README/VERIFICATION của bộ sơ đồ.

Nguồn cú pháp: [WaveDrom tutorial chính thức](https://wavedrom.com/tutorial.html). Các tín hiệu và giá trị đến từ RTL được ghi SHA256 trong manifest, không lấy từ ví dụ của tutorial.
