# Demo APB–UART trên DE2-115 và ESP32

ESP32 điều khiển FPGA qua SPI và dùng UART2 để thử cả hai chiều truyền. Kết nối USB của ESP32 dùng để nhập và xem dữ liệu trên máy tính. Chỉ cần hai board, dây nối, cáp USB dữ liệu và nguồn của DE2-115.

- **Quartus** — mở [DE2_SPI_UART.qpf](DE2_SPI_UART.qpf) và biên dịch để tạo `output_files/DE2_SPI_UART.sof` trước khi nạp qua JTAG.
- **Arduino IDE** — mở [esp32_apb_uart.ino](esp32_apb_uart/esp32_apb_uart.ino). Trình biên dịch tự đưa [demo.c](esp32_apb_uart/demo.c) và [demo.h](esp32_apb_uart/demo.h) trong cùng thư mục vào bản nạp.
- **Phạm vi kiểm tra** — đã biên dịch hai chương trình và mô phỏng top FPGA. Bảng kết quả bên dưới ghi số liệu biên dịch và mô phỏng. Các bước trên bo hướng dẫn cách tái hiện demo.

![Luồng dữ liệu qua SPI và UART](../docs/images/demo.png)

[Sơ đồ có thể chỉnh sửa](../docs/images/demo.drawio)

## 1. Đấu bảy dây

**Tắt nguồn cả hai board trước khi nối dây hoặc đổi jumper.** Dùng đầu GPIO 40 chân **JP5**. Xác định dấu chân 1 trên bo. Chân lẻ và chẵn nằm ở hai hàng khác nhau. JP6 nối **7–8** để đặt GPIO ở **3,3 V**. JP7 nối **5–6** để đặt bank của KEY0 ở **2,5 V**. Xem [sơ đồ Terasic, hình 4-15 và bảng 4-11, 4-12](https://www.ecb.torontomu.ca/~courses/coe608/labs/DE2_115_User_Manual.pdf#page=47) và [bảng cấu hình JP7](https://www.ecb.torontomu.ca/~courses/coe608/labs/DE2_115_User_Manual.pdf#page=42).

| JP5 trên DE2-115 | Chân FPGA | Tín hiệu phía FPGA | Chiều truyền | Chân ESP32 |
|---|---|---|---|---|
| 1 · GPIO[0] | AB22 | UART_TX | FPGA → ESP32 | RX2 · GPIO16 |
| 2 · GPIO[1] | AC15 | UART_RX | ESP32 → FPGA | TX2 · GPIO17 |
| 3 · GPIO[2] | AB21 | SPI_SCLK | ESP32 → FPGA | D18 · GPIO18 |
| 4 · GPIO[3] | Y17 | SPI_MOSI | ESP32 → FPGA | D23 · GPIO23 |
| 5 · GPIO[4] | AC21 | SPI_MISO | FPGA → ESP32 | D19 · GPIO19 |
| 6 · GPIO[5] | Y16 | SPI_CS_N | ESP32 → FPGA | D27 · GPIO27 |
| 12 | GND | GND | Chung mốc điện áp | GND |

**Chỉ nối sáu tín hiệu và GND.** Chân 11 cạnh chân 12 là **+5 V**. Không nối các chân nguồn giữa hai board. Dùng đường GPIO 3,3 V thay cho cổng RS-232 của DE2-115. Cấp nguồn riêng cho DE2-115 và cấp nguồn ESP32 qua USB. Tránh để một board phát tín hiệu vào board đang mất nguồn. Dùng dây ngắn và dành riêng bus SPI cho FPGA vì MISO về 0 khi không chọn chip.

Bản nạp dành cho **Terasic DE2-115, EP4CE115F29C7**. Nếu bo thực tế là bản clone hoặc có mã FPGA khác, cần đối chiếu sơ đồ chân trước khi nạp. Phía ESP32 dùng bo 30 chân có RX2/TX2. Hai chân GPIO16 và GPIO17 phải dùng được cho UART2.

## 2. Nạp và chạy thử

1. Cấp nguồn, đặt công tắc RUN/PROG của DE2-115 ở **RUN**, nối USB-Blaster với máy tính. Trong Quartus chọn **Tools → Programmer → Hardware Setup → USB-Blaster** và chọn **JTAG**.
2. Chọn **Add File** và mở **output_files/DE2_SPI_UART.sof**. Kiểm tra thiết bị EP4CE115, đánh dấu **Program/Configure**, nhấn **Start**. Khi đạt 100%, LEDG0 và LEDG1 sáng, LEDG8 nhấp nháy. Bản nạp JTAG này mất khi ngắt nguồn FPGA.
3. Trong Arduino IDE mở [esp32_apb_uart.ino](esp32_apb_uart/esp32_apb_uart.ino). Chọn **ESP32 Dev Module**, đúng cổng COM của ESP32 rồi nhấn **Upload**. Đã biên dịch với gói **esp32 by Espressif Systems 3.3.7**. Không cần thư viện ngoài.
4. Mở **Serial Monitor**, chọn **115200 baud** và **No line ending**. Nhấn **EN** trên ESP32 nếu đã bỏ lỡ dòng khởi động. Kết quả mong đợi sau khi cả hai board sẵn sàng là

~~~text
PASS SPI + UART2: 55 A5 00 FF. Nhap chuoi ngan, chon No line ending.
~~~

5. Gửi chữ **A**, chờ hơn một giây rồi gửi **HELLO HUST** trong một lần. Quan sát LCD trên FPGA và Serial Monitor. LEDG4, LEDG5 và LEDG6 sáng ngắn. ESP32 chỉ in byte nó thực nhận lại ở RX2.
6. Nhấn rồi nhả **KEY0** trên DE2-115. ESP32 kiểm tra CFG khi rảnh mỗi 250 ms, tự cấu hình lại và lặp phép thử. Nếu chưa kết nối được, ESP32 báo lỗi rồi thử lại sau một giây. Có thể nhấn **EN** để khởi động lại ESP32.

### Đọc LCD 16×2 trên DE2-115

LCD có sẵn trên board nên vẫn dùng bảy dây ở mục 1. Nếu ESP32 đã chạy đúng chương trình demo, chỉ cần nạp lại file SOF mới cho FPGA. Sau khi ESP32 thử bốn byte 55, A5, 00, FF, hai dòng sẽ hiện **0xFF**, tức byte cuối của phép thử. Kết quả PASS của cả phép thử nằm trên Serial Monitor.

| Nội dung gửi | Dòng 1 · FPGA nhận | Dòng 2 · FPGA phát |
|---|---|---|
| Một ký tự A | `RX: A   0x41` | `TX: A   0x41` |
| HELLO HUST | `RX: HELLO HUST` | `TX: HELLO HUST` |
| HELLO HUST123 | `RX: ELLO HUST123` | `TX: ELLO HUST123` |

- [lcd_display.v](lcd_display.v) lấy mẫu độc lập hai đường UART ở 115200 baud, 8N1. Dòng RX phản ánh dữ liệu trên chân vào của FPGA. Dòng TX phản ánh dữ liệu FPGA thực phát ra. Việc xác nhận lõi đã nhận và lưu đúng dữ liệu do ESP32 thực hiện qua STAT và RXDATA.
- Mỗi dòng giữ 12 ký tự ASCII gần nhất sau nhãn. Sau một giây im lặng trên đường tương ứng, ký tự tiếp theo sẽ bắt đầu chuỗi mới. Trong lúc chờ, LCD giữ nguyên nội dung. Byte ngoài khoảng 0x20–0x7E hiện riêng dưới dạng hex. Chọn **No line ending** để tránh hiện 0x0D hoặc 0x0A ở cuối chuỗi.
- [lcd_controller.v](lcd_controller.v) chờ 50 ms sau khi nhả reset rồi khởi tạo [HD44780 ở chế độ 8 bit](https://cdn.sparkfun.com/assets/9/5/f/7/b/HD44780.pdf#page=45). LCD_ON giữ ở 1 và LCD_RW giữ ở 0. Chân LCD_BLON được để trống theo [tài liệu Terasic, mục 4.6, bảng 4-6](https://www.ecb.torontomu.ca/~courses/coe608/labs/DE2_115_User_Manual.pdf#page=40). LCD tiêu chuẩn trên board này không có đèn nền.

## 3. Một ký tự đi qua thiết kế như thế nào?

1. Máy tính gửi ký tự qua USB. ESP32 phát byte đó từ **TX2** vào **UART_RX** của FPGA.
2. ESP32 đọc **STAT** qua SPI, kiểm tra lỗi trước khi đọc **RXDATA** vì thao tác đọc này xóa các cờ nhận. ESP32 đối chiếu dữ liệu với byte ban đầu.
3. Khi **TX_DONE = 1**, ESP32 ghi chính byte đọc được vào **TXDATA**, sau đó ghi **CTRL.start_tx = 1** qua SPI.
4. FPGA phát byte từ **UART_TX** về **RX2**. ESP32 so sánh lần nữa rồi in lên Serial Monitor. Mỗi lần chỉ xử lý một byte, phù hợp với bộ đệm của UART. Nên nhập chuỗi ngắn để trình diễn.

[Top DE2-115](de2_spi_uart.v) dùng [PLL](pll_25mhz.v) chia CLOCK_50 từ 50 MHz xuống 25 MHz. Sau khi PLL khóa và KEY0 được nhả, mạch chờ ba cạnh lên trước khi nhả reset. Top gọi trực tiếp [tt_um_hust_apb_uart](../src/tt_um_hust_apb_uart.v) với ena = 1 và cts_n = 0. Cầu SPI–APB, thanh ghi, bộ phát và bộ thu đều thuộc RTL gốc. Các tín hiệu báo trạng thái chỉ dùng để điều khiển LED.

| Hạng mục | Cấu hình của chương trình |
|---|---|
| SPI | Master trên ESP32, Mode 0, 2 MHz, MSB trước. CS_N thấp liên tục trong 56 bit. |
| Khung 7 byte | Lệnh, 00, D31…24, D23…16, D15…8, D7…0, 00. MISO trả dữ liệu ở byte 3–6 và hai bit lỗi ở byte cuối. |
| Lệnh | Bit 7 bằng 1 khi ghi. Bit 6…4 bằng 0. Bit 3…0 bằng địa chỉ APB chia 4. |
| Khởi động | Ghi CTRL = 0x100 để reset mềm. Kiểm tra trạng thái mặc định rồi ghi và đọc lại BAUD = 0x900D, CFG = 0x03, IER = 0x06. |
| UART | 115200 baud, 8 bit dữ liệu, không parity, 1 bit stop. Bật ngắt nhận và lỗi để quan sát LEDG6. ESP32 thăm dò STAT. |
| Chờ phản hồi | Tối đa 20 ms khi thăm dò STAT và khoảng 50 ms cho RX2. |

Tệp C sử dụng [SPI Master](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/spi_master.html) và [UART](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/uart.html) của ESP-IDF. Tệp Arduino chỉ xử lý Serial Monitor và gọi các hàm C.

## 4. Quan sát và xử lý lỗi

| LED xanh | Ý nghĩa khi sáng |
|---|---|
| LEDG0, LEDG1 | PLL đã khóa, lõi đã nhả reset. |
| LEDG2, LEDG3 | TX rảnh, RX sẵn sàng nhận. Cả hai thường sáng khi chờ dữ liệu. |
| LEDG4, LEDG5, LEDG6 | RX vừa nhận, TX vừa phát, IRQ vừa được kích hoạt. Mỗi đèn được giữ sáng khoảng 150 ms. |
| LEDG7 | Đã ghi nhận lỗi parity kể từ reset phần cứng. Bình thường tắt ở cấu hình 8N1. |
| LEDG8 | Nhấp nháy khi clock 25 MHz hoạt động và đã nhả reset. |

| Hiện tượng | Kiểm tra trước |
|---|---|
| LCD trống | Kiểm tra file SOF mới, LEDG0/1 và thử nhấn rồi nhả KEY0. Soi màn hình dưới ánh sáng ngoài. Sau khởi tạo phải có nhãn RX và TX dù ESP32 chưa gửi dữ liệu. |
| Dòng RX đổi nhưng TX giữ nguyên | Kiểm tra thông báo trên Serial Monitor, SPI và trạng thái TX. Dữ liệu đến chân RX chưa đủ để chứng minh ESP32 đã đọc và phát lại thành công. |
| Màn hình không hiện gì | Cổng COM, cáp USB dữ liệu, baud 115200. Nhấn EN. |
| SPI sai dữ liệu hoặc đọc BAUD bằng 0 | File SOF đã nạp, LEDG0/1, GND chung, chiều JP5, bốn dây SPI ở chân 3–6. |
| Lỗi FPGA chưa nhận | Kiểm tra TX2 tới JP5 chân 2 và GND. |
| Lỗi ESP32 chưa nhận | Kiểm tra JP5 chân 1 tới RX2 và GND. |
| Frame error hoặc dữ liệu sai | Kiểm tra mức điện áp, chiều TX/RX và dây nối. Không nối tắt TX2–RX2. |
| Thông báo mất kết nối sau KEY0 | Chờ ESP32 cấu hình lại. Nếu lặp liên tục, kiểm tra reset và bốn dây SPI. |

## 5. Biên dịch và kiểm tra lại

Giữ hai thư mục **fpga** và **src** cạnh nhau. [QSF](DE2_SPI_UART.qsf) tham chiếu trực tiếp 11 tệp Verilog gốc bằng đường dẫn tương đối. Không thêm testbench vào danh sách tổng hợp.

- **Quartus II 13.0 SP1 Web Edition** có hỗ trợ Cyclone IV E. Mở QPF và chọn **Processing → Start Compilation**. Nếu Quartus cũ gặp lỗi đường dẫn OneDrive, mở PowerShell tại thư mục project và chạy lệnh dưới đây. [Script](build_fpga.ps1) biên dịch bản sao trong thư mục tạm, sau đó lưu SOF vào output_files và báo cáo mới vào build_reports. Đặt QUARTUS_ROOTDIR trỏ tới thư mục cài Quartus trước khi chạy.

~~~powershell
.\build_fpga.ps1 -QuartusBin "$env:QUARTUS_ROOTDIR\bin64"
~~~

- **QuestaSim** — mở Transcript tại thư mục **sim**, chạy lệnh dưới đây. Nếu đổi vị trí Quartus, đặt biến QUARTUS_ROOTDIR trỏ đến thư mục quartus có eda/sim_lib.

~~~tcl
do run.do
~~~

| Kiểm tra đã thực hiện | Kết quả |
|---|---|
| [Đối chiếu RTL](reports/rtl.sha256) | Mã SHA-256 của 11 tệp gốc và bản dùng để biên dịch khớp trước và sau khi tạo project. |
| [Quartus](reports/quartus.log) · [Tài nguyên](reports/DE2_SPI_UART.fit.summary) | 0 lỗi, 11 cảnh báo. Dùng 1.447/114.480 logic element, 790 thanh ghi và 1/4 PLL. [Danh sách chân sau khi fit](reports/DE2_SPI_UART.pin). |
| [TimeQuest](reports/DE2_SPI_UART.sta.summary) | Setup slack nhỏ nhất 10,368 ns tính cả ràng buộc đầu ra, setup nhỏ nhất trong miền 25 MHz là 28,734 ns. Hold nhỏ nhất 0,181 ns. |
| [QuestaSim 10.7c](reports/questa.log) | PASS, 0 lỗi, 0 cảnh báo. Kiểm tra PLL, reset, SPI/APB, LED, UART hai chiều, trình tự khởi tạo và bus LCD. Kiểm tra mã 0xFF, ký tự A, RX = AB khác TX = AC, chuỗi HELLO HUST và cuộn sau 12 ký tự. |
| [Arduino-ESP32](reports/esp32.log) | Biên dịch thành công cho ESP32 Dev Module. Chương trình dùng 302.082 byte và biến toàn cục dùng 23.008 byte RAM. |

Ba cảnh báo Quartus về đầu ra cố định gồm một cảnh báo chung và hai cảnh báo cho LCD_ON = 1, LCD_RW = 0. Sáu cảnh báo liên quan đến tín hiệu unused trong RTL gốc. Một cảnh báo về tính năng LogicLock của bản Web Edition. Một cảnh báo yêu cầu đối chiếu chuẩn điện áp của CLOCK_50 và bốn ngõ vào 3,3 V. Kiểm tra jumper ở mục 1 trước khi cấp điện.

[SDC](DE2_SPI_UART.sdc) tách các đầu vào bất đồng bộ đã có mạch đồng bộ, loại đường hiển thị LED khỏi kiểm tra timing và giới hạn trễ ra MISO, TX, LCD_DATA, LCD_EN và LCD_RS trong FPGA ở 20 ns. Kết quả TimeQuest chỉ áp dụng cho các ràng buộc này. [Testbench](sim/tb_de2_spi_uart.v) tạo tín hiệu SPI và UART thay cho ESP32. Mục 2 hướng dẫn kiểm tra kết nối và chương trình trên phần cứng.


## Project đo riêng lõi APB

[Project TimeQuest](core_timing/apb_uart_25.qpf) lấy apb_uart làm top và dùng ràng buộc riêng cho giao diện APB trực tiếp. Khi chạy demo LCD với ESP32, dùng [project DE2-115](DE2_SPI_UART.qpf) có top de2_spi_uart. Các log trong reports là trích đoạn của lần chạy gốc.
