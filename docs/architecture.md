# Kiến trúc SPI–APB–UART

Lõi [apb_uart_core](../src/apb_uart_core.v) chứa các thanh ghi và hai đường truyền nhận độc lập. Cả hai top sử dụng cùng lõi và một miền clock 25 MHz.

| Top | Giao diện bên ngoài | Mục đích |
|---|---|---|
| [apb_uart](../src/apb_uart.v) | PADDR 12 bit, dữ liệu APB 32 bit, PSTRB 4 bit và các chân UART | Kiểm tra từng địa chỉ, byte, lỗi truy cập và đối chiếu RTL với netlist |
| [tt_um_hust_apb_uart](../src/tt_um_hust_apb_uart.v) | SPI, UART và các chân trạng thái | Tổng hợp toàn khối, layout Tiny Tapeout và tích hợp FPGA |

```mermaid
flowchart LR
    SPI["SPI master"] <--> B["spi2apb"]
    B <-->|APB| R["apb_regs"]
    R -->|TXDATA| TX["uart_tx"]
    TX --> T["TX"]
    I["RX"] --> S["sync_2ff"]
    S --> RX["uart_rx"]
    RX -->|RXDATA| R
    R -->|BAUD| BT["baud_timing"]
    BT --> TX
    BT --> RX
    CTS["CTS_N"] --> CS["sync_2ff"]
    CS --> TX
    R --> RT["rts_ctrl"]
    RT --> RTS["RTS_N"]
    R --> IC["irq_ctrl"]
    IC --> IRQ["IRQ"]
```

Sơ đồ thể hiện các đường chính trên wrapper. Khi dùng top APB trực tiếp, thiết bị chủ truy cập `apb_regs` qua các chân APB. Các đường clock, reset và một số tín hiệu trạng thái nội bộ được lược bớt.

## Một giao dịch SPI

[Cầu SPI–APB](../src/spi2apb.v) nhận khung 56 bit, mode 0, bit cao trước. Giữ CS_N thấp trong toàn bộ bảy byte. Mỗi giao dịch có một lệnh, một byte đệm, bốn byte dữ liệu và một byte trạng thái.

| Byte | Nội dung |
|---|---|
| 0 | Bit 7 bằng 1 khi ghi, 0 khi đọc. Các bit 6–4 bằng 0. Bốn bit thấp là chỉ số thanh ghi. |
| 1 | Byte đệm bằng 0 dành thời gian cho lệnh đọc APB. |
| 2–5 | Ghi dữ liệu qua MOSI hoặc nhận dữ liệu qua MISO theo thứ tự byte cao trước. |
| 6 | Trạng thái MISO có bit 1 báo lỗi lệnh và bit 0 báo lỗi APB. |

Ví dụ, gửi `05 00 00 00 00 00 00` để đọc BAUD sau reset. Bốn byte dữ liệu phản hồi là `00 00 90 0D`. Gửi `82 00 00 00 00 03 00` để cấu hình 8N1. Một lệnh đọc bắt đầu truy cập APB sau khi nhận byte lệnh. Lệnh ghi phải chờ đủ 32 bit dữ liệu.

Cầu tạo địa chỉ bằng chỉ số nhân 4, đặt cả bốn bit PSTRB khi ghi. Do đó bộ kiểm tra địa chỉ lệch hàng và ghi từng byte cần dùng top APB trực tiếp.

## Bản đồ thanh ghi

[apb_regs.v](../src/apb_regs.v) giải mã địa chỉ và điều khiển tác dụng phụ khi đọc, ghi. Địa chỉ tính bằng byte.

| Địa chỉ | Thanh ghi | Chỉ số SPI | Chức năng |
|---|---|---:|---|
| `0x00` | TXDATA | 0 | Ghi byte cần phát vào bit 7–0. Khi TX bận, thao tác ghi chọn byte thấp báo lỗi. |
| `0x04` | RXDATA | 1 | Đọc byte đã thu và giải phóng đệm. Ghi vào thanh ghi này báo lỗi. |
| `0x08` | CFG | 2 | Chọn độ dài dữ liệu, số bit stop, parity và bật/tắt các đường TX, RX. |
| `0x0C` | CTRL | 3 | Bit 0 yêu cầu phát, bit 8 reset mềm. Reset mềm có ưu tiên cao hơn. |
| `0x10` | STAT | 4 | Đọc cờ TX, RX và lỗi. Ghi vào thanh ghi này báo lỗi. |
| `0x14` | BAUD | 5 | Chứa phần nguyên 12 bit thấp và phần lẻ 4 bit cao của bộ chia. |
| `0x18` | IER | 6 | Bit 0 cho phép ngắt TX, bit 1 ngắt RX và bit 2 ngắt lỗi nhận. |

- **CFG** dùng bit 1–0 để chọn 5–8 bit dữ liệu, bit 2 chọn một hoặc hai stop, bit 3 bật parity, bit 4 chọn lẻ khi bằng 0 và chẵn khi bằng 1. Bit 5 tắt TX và bit 6 tắt RX khi đặt bằng 1. Mặc định 5N1.
- **STAT** từ bit 0 đến 7 lần lượt là `tx_done`, `rx_done`, `parity_err`, `rx_busy`, `tx_dis`, `rx_dis`, `frame_err` và `overrun`. Đọc STAT để lưu thông tin lỗi trước khi đọc RXDATA.
- **BAUD** mặc định `0x900D`. [Bộ chia](../src/baud_timing.v) phát tick cho UART với 16 tick mỗi bit. Tốc độ trung bình bằng `f_clk / (16 × div_int + div_frac)`. Với 25 MHz, `div_int = 13` và `div_frac = 9` cho khoảng 115.207 baud, ứng với mức danh định 115.200.

## Phát, nhận và ngắt

1. Khi TX rảnh, ghi TXDATA rồi đặt `start_tx`. [Bộ phát](../src/uart_tx.v) chờ CTS_N cho phép trước khi bắt đầu khung. Các bit dữ liệu UART đi từ bit thấp đến bit cao.
2. [Mạch đồng bộ hai tầng](../src/sync_2ff.v) đưa RX và CTS_N vào miền clock nội bộ. [Bộ thu](../src/uart_rx.v) kiểm tra start, lấy mẫu gần giữa bit, kiểm tra parity và stop trước khi báo hoàn tất.
3. Đọc RXDATA xóa bốn cờ nhận của byte cũ. Nếu việc đọc trùng lúc hoàn thành byte mới, bên đọc lấy byte cũ và bộ đệm giữ byte mới. Nếu byte cũ chưa được đọc, đệm giữ byte cũ và đặt overrun khi nhận thêm byte.
4. [RTS_N](../src/rts_ctrl.v) ở mức cao trong reset, khi RX tắt hoặc khi đệm đầy. Cờ `reset_pending` giữ RTS_N cao qua lần lấy mẫu đầu tiên sau nhả reset. [IRQ](../src/irq_ctrl.v) là ngắt theo mức có thanh ghi, kết hợp cờ trạng thái và mặt nạ IER.

## Chân Tiny Tapeout

| Nhóm | Ánh xạ |
|---|---|
| `ui_in[0..4]` | RX, CTS_N, SPI_CS_N, SPI_SCLK, SPI_MOSI |
| `uo_out[0..6]` | TX, RTS_N, SPI_MISO, TX_DONE, RX_DONE, PARITY_ERR, IRQ |
| Chân còn lại | `uo_out[7]` và `uio_out` bằng 0, `uio_oe` bằng 0. RTL không dùng `ui_in[7:5]`, `uio_in` hay `ena` để điều khiển chức năng. |

Xem [thông tin chân](../info.yaml) và [cách kết nối DE2-115 với ESP32](../fpga/README.md).
