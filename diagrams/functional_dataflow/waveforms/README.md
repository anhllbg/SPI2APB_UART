# APB–UART timing — WaveDrom

24 waveform cho đủ 11 module, lấy từ **mô phỏng RTL thực tế** bằng Icarus Verilog. Mã WaveDrom nằm trong [sources/](sources/), SVG/PNG trong [renders/](renders/). Mở [index.html](index.html) để xem ở kích thước gốc và truy cập mã từng hình. Mỗi trang trong file draw.io chính có một vùng Waveforms riêng; ảnh SVG được nhúng vào file nên không phụ thuộc đường dẫn ngoài.

Màu dùng thống nhất giữa waveform và FSM: xanh dương = IDLE; vàng = WAIT_CTS/APB_SETUP; tím = START/lấy mẫu; xanh lá = DATA/APB_ACCESS/ghi nhận; hồng = PARITY; cam = STOP; đỏ = reset, hủy hoặc lỗi. Màu không biểu diễn logic0/1. Tên trạng thái và các điều kiện chuyển vẫn là căn cứ chính.

Các cửa sổ chi tiết dùng **5ns/div**, `pclk=10ns`. Giá trị được đọc từ VCD tại2ns sau mỗi cạnh clock, sau NBA và logic tổ hợp đã ổn định. Đây là sơ đồ thời gian chức năng ở độ phân giải lấy mẫu, không phải độ trễ cổng hoặc số đo setup/hold. Riêng khung TX đầy đủ dùng **160ns/div =16 tick/bit**, `tick=1`; có hình chi tiết phase15 riêng. Các bus dữ liệu/địa chỉ/CFG/BAUD dùng hex; counter/index/phase dùng thập phân. Độ rộng nằm ngay tên lane. EVENT là lane chú giải trình bày, không phải net RTL.

| Module | Nội dung |
|---|---|
| tt_um_hust_apb_uart | Chân SPI → APB → ghi CFG; các ngõ ra cố định |
| apb_uart | APB start và CTS, phản ứng TX ở wrapper |
| apb_uart_core | start_tx, đồng bộ CTS và trạng thái TX con |
| spi2apb | command7, data47, APB wait/completion, status54/55, giới hạn56, CS đồng bộ |
| apb_regs | CFG write; overrun giữ byte cũ; đọc RXDATA đồng thời nhận byte mới; soft_reset/reset_hold |
| baud_timing | BAUD=0x8003; khoảng tick phân số; write_baud và soft_reset |
| uart_tx | WAIT_CTS; phase15; A5/8 data/even parity/2 stop |
| uart_rx | False/valid START; phase7; DATA/PARITY; stop cuối; write_cfg hủy dù tick=0 |
| irq_ctrl | IER mask, IRQ đăng ký, ưu tiên soft_reset |
| rts_ctrl | Active-low readiness, reset_pending, reset_hold/rx_dis/rx_done |
| sync_2ff | meta/dout qua hai cạnh pclk |

Cửa sổ SPI read cố ý đặt `pready=0` rồi cho hoàn tất với `pslverr=1` để thể hiện wait và lỗi APB; cửa sổ SPI write minh họa giao dịch bình thường. UART dùng `cfg=0x1F`, dữ liệu `0xA5`, `tick=1` cho các unit TX/RX; wrapper/core dùng cấu hình8N1 và baud nguyên1. Đây là các kích thích kiểm tra riêng từng khối, không phải cùng một phiên UART chạy xuyên toàn bộ11 instance.

## Tái tạo

Trong thư mục này, dùng Node20+, Python3, Icarus12 (native hoặc WSL trên Windows):

```sh
npm ci --ignore-scripts
python run.py
```

`run.py` chỉ dùng `../../../rtl/*.v`; không dùng bản `src/` hoặc RTL tham khảo. Nó biên dịch `tb_timing.sv`, chạy mô phỏng, xuất VCD vào `.build/` (không commit), tạo WaveJSON, render bằng WaveDrom3.11.1 và resvg2.6.2, rồi kiểm tra các phương trình/thời điểm độc lập trong `verify.py`. Phiên bản dependency khóa trong `package-lock.json`. Mỗi giá trị và thời điểm lấy mẫu được lưu trong [manifest.json](manifest.json); kết quả trong [VERIFICATION.json](VERIFICATION.json).

`python integrate_drawio.py` là bước **riêng**, chỉ cập nhật vùng WaveDrom do script sở hữu và màu14 state có sẵn. Nó giữ nguyên các cell kiến trúc, dây, vị trí và ID trang hiện có. Sau đó phải xuất lại previews/modules bằng Draw.io thực tế. Không chạy các generator kiến trúc cũ.

Đây là các tình huống mô phỏng chức năng có chủ đích, không phải toàn bộ testplan, formal, synthesis, STA, mô phỏng metastability hoặc signoff mọi cấu hình UART. Không thêm FSM cho8 wrapper/module không có FSM riêng. Các điểm Spec1.1/RTL và việc thiếu toàn văn Spec1.2 tiếp tục được ghi trong README/VERIFICATION của bộ sơ đồ.

Nguồn cú pháp: [WaveDrom tutorial chính thức](https://wavedrom.com/tutorial.html). Các tín hiệu và giá trị đến từ RTL được ghi SHA256 trong manifest, không lấy từ ví dụ của tutorial.
