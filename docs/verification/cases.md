# Giải thích từng testcase APB-UART

Tài liệu hướng dẫn thực hiện **15 testcase chính (T01–T15)** và **1 testcase tuỳ chọn (B01)** theo [testplan](testplan.md). T01–T13 và B01 kiểm tra trực tiếp lõi qua APB/UART; T14–T15 kiểm tra qua các chân wrapper. Các byte ghi là ví dụ minh hoạ, trừ giá trị mặc định và giá trị bộ chia được chỉ định.

Đặc tả APB-UART 1.1 · Xác nhận 13 điểm

RTS sau nhả reset cứng ở T01 dùng quy tắc trong checker.sv; E3 ở T03 dùng quy tắc trong reg_model.sv của bộ public. Hai quy tắc này được chấm PASS/FAIL trực tiếp, không thuộc RTL/ASSUMPTION hoặc PENDING.

## Tra nhanh

| Nhóm | Testcase |
| --- | --- |
| Reset, APB và bộ chia baud | [T01](#t01) · [T02](#t02) · [T03](#t03) · [T04](#t04) |
| Bộ phát | [T05](#t05) · [T06](#t06) |
| Bộ thu và điều khiển luồng | [T07](#t07) · [T08](#t08) · [T09](#t09) · [T10](#t10) · [T11](#t11) |
| Ngắt và tương tác chức năng | [T12](#t12) · [T13](#t13) |
| Wrapper SPI | [T14](#t14) · [T15](#t15) |
| Phần cộng điểm | [B01](#b01) |

## Quy ước khi thực hiện

- **Mức kết luận.** CORE/SPEC kiểm tra yêu cầu rõ trong đặc tả và hai quy tắc T01/T03 nêu trên. RTL/ASSUMPTION kiểm tra lựa chọn của RTL theo tài liệu xác nhận. Các giả thiết này cần được xác nhận riêng. PENDING là điểm còn xung đột hoặc thiếu quy định. UNMEASURED là mốc chưa quan sát đủ để chấm PASS/FAIL. Một phép so RTL đạt không xoá điểm PENDING.
- **Clock và reset.** pclk=25 MHz, một chu kỳ dài 40 ns. Sau reset: CFG=0 (5N1, TX/RX bật), BAUD=0x900D, IER=0, STAT=0x01. TXDATA, RXDATA và CTRL đọc bằng 0.
- **Khung UART.** Có 24 dạng: 5–8 bit dữ liệu × không/chẵn/lẻ parity × 1/2 stop. Ví dụ 8E2 là 8 bit dữ liệu, parity chẵn và hai stop. Dữ liệu UART truyền bit thấp trước. Bảy baud chuẩn là 2400, 4800, 9600, 19200, 38400, 57600, 115200.
- **Dữ liệu thử.** Với N bit dữ liệu, bốn mẫu cơ bản là 0, (2^N−1), 0x55 và 0xAA, chỉ lấy N bit thấp. Mẫu một bit 1/0 lần lượt đặt một bit bằng 1 trên nền 0, hoặc bằng 0 trên nền 1, tại từng vị trí từ 0 đến N−1. Tập D_N của B01 gồm các mẫu trên và bốn mẫu ngẫu nhiên, bỏ mẫu trùng và lưu seed.
- **Cờ RX.** rx_done báo có ký tự chưa đọc; parity_err, frame_err, overrun lần lượt báo sai parity, sai stop và đệm đầy khi có ký tự mới. Đọc STAT chỉ xem cờ. Đọc RXDATA trả byte rồi xoá cả bốn cờ, không xoá byte đang lưu. Vì vậy luôn đọc STAT trước RXDATA khi cần kiểm tra lỗi.
- **Thời điểm APB.** Setup: psel=1, penable=0. Access: psel=penable=1. C0 là cạnh lên kết thúc access; C1/C2 là hai cạnh kế tiếp. Lấy PRDATA/PSLVERR trước C0, kiểm tra trạng thái mới sau cập nhật nonblocking tại C0. start chỉ lệnh start_tx, soft_rst chỉ lệnh reset mềm; pstrb chọn byte ghi.
- **Thời gian và pha RX.** C=16×div_int+div_frac là số pclk trong một bit; Tbit=C×40 ns. Với e là độ lệch baud nguồn so với UART, thời gian bit nguồn bằng Tbit/(1+e). e=+2% nghĩa là nguồn phát nhanh hơn. T07/T08/T10 dùng 14 pha cơ bản theo mục 3 của testplan. Ở 115200 baud, k=0, 1, 6, 12, 13, 14, 216; đầu start/xung đặt tại (k+0,1) hoặc (k+0,9) pclk sau cạnh ghi BAUD cuối. Mỗi lượt dùng cùng trình tự khởi tạo để tái tạo pha.
- **Khung SPI.** Mode 0: SCLK nghỉ ở 0, lấy mẫu cạnh lên; CS tích cực thấp; bit và byte cao trước. B0 là lệnh, B1 là byte đệm, B2–B5 là dữ liệu 32 bit, B6 là trạng thái (bit 1: cmd_err, bit 0: pslverr). Giao dịch chuẩn đủ 56 bit, byte đệm bằng 0. Giữ CS cao giữa khung, CS thấp trước SCLK đầu và sau cạnh lên thứ 56 ít nhất 4 pclk (160 ns). Đây là khoảng thời gian testbench chọn, chưa phải giới hạn tối thiểu chính thức.

## 1. Reset, APB và bộ chia baud

<a id="t01"></a>

### T01 · Reset cứng và mềm

`RESET` · Mục 2, 4, 8, 12. **Cấu hình:** 8E2, 115200 và 2400 baud; sau reset là 5N1.

**Mục đích.** Kiểm tra reset xoá trạng thái cũ, huỷ khung dở và cho phép UART hoạt động lại. Reset giữa khung giúp phát hiện trạng thái TX/RX còn sót mà reset lúc rảnh không bộc lộ.

**Cách thực hiện và lý do từng bước**

1. Cấu hình 8E2 để có đủ start, dữ liệu, parity và hai stop. Nạp dữ liệu khác 0, bật IER; thêm lượt RX giữ byte lỗi và BAUD ở 2400. Đọc STAT xác nhận trạng thái trước reset, tránh kiểm tra một trạng thái vốn đã bằng mặc định.
2. Với reset cứng, kéo presetn xuống 0 giữa hai cạnh pclk. Lặp khi rảnh, TX chờ CTS và tại từng phần khung TX/RX. Quan sát chân trước cạnh lên kế tiếp để kiểm tra tác dụng bất đồng bộ. Đưa rx về 1 trong reset để đuôi khung cũ không tạo start mới. Nhả presetn ở cạnh xuống, kiểm tra RTS=1 trước cạnh lên đầu tiên. Tại cạnh lên đó, lấy mẫu tx=1, RTS=1, irq=0 trước cập nhật thanh ghi; sau cập nhật, kiểm tra RTS=0 khi RX bật và đệm trống. Hai mẫu trước/sau cập nhật phân biệt RTS hạ đúng cạnh với hạ sớm ngay khi nhả reset.
3. Với reset mềm, kích hoạt soft_rst ở cùng các trạng thái. Thử soft_rst cùng start, kể cả TX bận, để kiểm tra ưu tiên reset và việc không giữ lệnh phát cũ.
4. Sau reset, đọc STAT trước RXDATA, rồi đọc đủ bảy thanh ghi. Lần đọc RXDATA có thể xoá cờ còn sót, nên không dùng nó trước khi kiểm tra STAT.
5. Thử giao dịch APB có cạnh kết thúc ở C1 và C2 sau soft_rst. Sau đó phát/nhận ký tự mới ở cấu hình mặc định để kiểm tra phục hồi, không chỉ kiểm tra giá trị thanh ghi.

**Tiêu chí đạt.** Trong reset cứng, trước cạnh pclk kế tiếp phải có tx=rts_n=pready=1, irq=pslverr=0. Sau nhả presetn, RTS giữ 1 tới mẫu tại cạnh lên đầu tiên; tại mẫu đó tx=1, irq=0. Sau cập nhật của cùng cạnh, RTS=0 khi RX bật, đệm trống. Reset mềm không báo lỗi, hoàn tất trong tối đa hai pclk và thắng start. Thanh ghi về mặc định; khung dở không để lại cờ; ký tự mới được xử lý đúng.

**Theo xác nhận điểm 1 — RTL/ASSUMPTION, chỉ reset mềm.** Với soft_rst, RTS=1 sau C0, xuống 0 sau C1; C1 bỏ tác dụng APB, C2 có thể chốt giao dịch mới. Mốc RTS và cách đếm chu kỳ reset mềm vẫn PENDING. Không dùng hành vi RTS xuống 0 ngay khi nhả reset cứng làm kỳ vọng đạt.

<a id="t02"></a>

### T02 · Giao tiếp APB và thanh ghi

`APB_REGISTER` · Mục 4, 8, 12. **Cấu hình:** 8N1, 115200 baud; đủ 16 mẫu pstrb, cts_n=0 khi thử phát.

**Mục đích.** Kiểm tra bus thực hiện thao tác đúng pha, đúng byte và đúng một lần. Phân biệt việc đọc xem trạng thái với việc đọc có tác dụng xoá cờ.

**Cách thực hiện và lý do từng bước**

1. Đổi địa chỉ, dữ liệu và điều khiển khi psel=0, rồi thử giao dịch có pha setup trước access. Kiểm tra thanh ghi, tx và cờ RX để phát hiện thao tác xảy ra sớm.
2. Ghi/đọc TXDATA, CFG, BAUD, IER bằng toàn 0, toàn 1 và một bit 1/0 lần lượt ở từng vị trí, kết hợp 16 mẫu pstrb. Tính trước giá trị mới từ byte được chọn và mặt nạ bit hợp lệ; BAUD có div_int=0 xử lý theo T04.
3. Thử chọn/bỏ byte chứa start và soft_rst. Đếm khung phát và kiểm tra giá trị reset để biết lệnh có được nhận đúng một lần hay không.
4. Cho RX có ký tự chờ, đọc STAT hai lần rồi RXDATA. Đọc CTRL riêng để kiểm tra việc đọc thanh ghi lệnh không tự kích lệnh.
5. Chạy các giao dịch liên tiếp không chèn chu kỳ rảnh và một giao dịch hợp lệ ngay sau lỗi. Bước này kiểm tra điều khiển bus không giữ tác dụng hoặc phản hồi của lần trước.

**Tiêu chí đạt.** pready=1. Bus không gây tác dụng khi psel=0 hoặc ở setup; giao dịch hợp lệ có tác dụng tại cạnh cuối access. Chỉ bit hợp lệ trong byte được chọn mới đổi; bit dự phòng và CTRL đọc bằng 0. start dùng byte 0, soft_rst dùng byte 1. STAT phản ánh đúng tx_dis/rx_dis và giữ cờ; RXDATA trả byte rồi xoá bốn cờ. Mỗi start hợp lệ phát một khung. Mốc không phân giải được qua cổng phải ghi UNMEASURED.

<a id="t03"></a>

### T03 · Lỗi truy cập APB

`APB_ERROR` · Mục 8, 11. **Cấu hình:** 8N1/8E2, 115200 baud; địa chỉ 12 bit.

**Mục đích.** Kiểm tra giải mã địa chỉ, quyền ghi và bảo vệ dữ liệu khi bận. Lệnh bị từ chối phải báo lỗi mà không làm hỏng hoạt động hợp lệ đang diễn ra.

**Cách thực hiện và lý do từng bước**

1. Với từng địa chỉ 0x000–0xFFF, thử đọc, ghi pstrb=1111 và ghi pstrb=0000. Tạo điều kiện phù hợp cho các địa chỉ hợp lệ; ghi CTRL có soft_rst phải được xử lý như reset. Việc quét đủ 12 bit phát hiện địa chỉ bị giải mã thiếu bit cao hoặc bỏ qua căn chỉnh.
2. Khi RX có ký tự chờ, ghi RXDATA/STAT bằng 0, toàn 1 và mẫu ngẫu nhiên. Đọc STAT trước RXDATA để kiểm tra ghi sai không xoá dữ liệu/cờ.
3. Tạo riêng TX chờ CTS, TX đang phát, chỉ RX nhận và cả hai bận. Khi TX bận, ghi TXDATA với đủ 16 mẫu pstrb. Mỗi lần ghi, so PSLVERR với pstrb[0] rồi đọc lại TXDATA để kiểm tra byte cũ được giữ. Lặp ở ba trạng thái TX bận (chờ CTS, đang phát, vừa phát vừa nhận), tổng 48 lượt ghi. Yêu cầu start lần nữa để kiểm tra lệnh bị từ chối. Khi chỉ RX bận, nạp TXDATA rồi start để kiểm tra hai hướng vẫn độc lập.
4. Khi một hướng bận, ghi CFG/BAUD bằng giá trị cũ và mới, cả byte có hiệu lực và byte dự phòng. Đọc STAT và ghi IER để kiểm tra các truy cập được phép vẫn hoạt động. Sau mỗi lỗi, thử giao dịch hợp lệ và đối chiếu khung đang chạy.

**Tiêu chí đạt.** Chỉ bảy địa chỉ 0x00–0x18 bước 4 hợp lệ; địa chỉ khác gây E1, đọc trả 0. Ghi RXDATA/STAT gây E2 kể cả pstrb=0. TX bận báo E3 khi ghi TXDATA hoặc yêu cầu start có pstrb[0]=1. Với pstrb[0]=0, không gây E3 và TXDATA giữ nguyên; ví dụ 0010 không lỗi, 0001 báo lỗi. Khi TX bận, mọi lần ghi TXDATA đều phải giữ byte cũ. Khi TX/RX bận, ghi CFG byte 0 hoặc BAUD byte 0/1 gây E4; chỉ byte dự phòng hoặc không chọn byte không gây E4. Lỗi không tự đổi dữ liệu/cờ, không làm hỏng khung; STAT/IER vẫn truy cập được. pslverr chỉ lên ở access lỗi.

**Căn cứ E3.** Dùng điều kiện pstrb[0] của mô hình bộ public làm tiêu chí chấm, kể cả với pstrb=0000. Chỉ ghi các byte cao của TXDATA không làm thay đổi dữ liệu và không báo E3. RTL áp dụng điều kiện này trong apb_regs.v.

<a id="t04"></a>

### T04 · Bộ chia baud và đổi cấu hình

`BAUD_RECONFIG` · Mục 1, 4, 5, 8. **Cấu hình:** 8N1 khi đo; đổi giữa 5N1/8E2, 2400/115200 baud.

**Mục đích.** Kiểm tra BAUD hợp lệ, phép ghi từng byte và thời gian bit thực. Đọc lại BAUD đúng chưa đủ chứng minh bộ chia phát xung đúng.

**Cách thực hiện và lý do từng bước**

1. Khi rảnh, ghi toàn bộ hoặc từng byte để div_int thành 0, đồng thời thử thay div_frac. Tính giá trị dự kiến sau khi ghép byte mới với byte giữ lại; nếu không hợp lệ, kiểm tra cả BAUD cũ còn nguyên.
2. Thử byte thấp bằng 0 khi bốn bit cao của div_int khác 0. Ca này phân biệt kiểm tra toàn div_int với kiểm tra nhầm riêng byte thấp.
3. Phát 0x55 ở bảy baud chuẩn. Với 8N1, các bit dữ liệu đổi mức liên tiếp, thuận tiện đo từng Tbit. Lặp với div_int=1, 2, 13, 651, 4095 và div_frac=0–15, tổng 80 cặp.
4. Đổi khung/baud khi rảnh, xen một lần ghi BAUD lỗi rồi phát/nhận. Đối chiếu với cấu hình hợp lệ gần nhất để kiểm tra lần ghi lỗi không làm thay đổi bộ chia.

**Tiêu chí đạt.** div_int sau ghép byte bằng 0 gây E5, toàn bộ BAUD giữ nguyên; khác 0 thì được chấp nhận. Mỗi bit dài C=16×div_int+div_frac pclk. Baud thực bằng 25.000.000/C; sai số so với mỗi baud chuẩn không vượt 1%. Khung mới dùng cấu hình được chấp nhận gần nhất.

## 2. Bộ phát

<a id="t05"></a>

### T05 · Phát UART và tắt TX

`TX_DATA_DISABLE` · Mục 4, 6, 11. **Cấu hình:** 24 dạng × 7 baud; đo tx_done ở 8 bit, mọi parity/stop, 115200 baud.

**Mục đích.** Kiểm tra nội dung và thời gian khung TX, dữ liệu chờ phát, cờ hoàn tất và hành vi khi tắt bộ phát.

**Cách thực hiện và lý do từng bước**

1. Cho CTS thấp, nạp bốn mẫu cơ bản ở từng cấu hình rồi start. Dùng bộ giải mã độc lập lấy mẫu trên tx và đo độ dài bit. Chạy thêm mẫu một bit 1/0 trên 24 dạng tại 115200 baud để kiểm tra từng vị trí dữ liệu.
2. Nạp A rồi B trước start; sau phát xong start lại không nạp mới. Với N<8, thử hai byte chỉ khác bit cao và đọc lại TXDATA. Bước này kiểm tra thanh ghi lưu đủ byte nhưng khung chỉ dùng N bit thấp.
3. Theo dõi tx_done sau start và quanh cuối stop cuối. Có thể lặp cùng khung, dịch lần đọc STAT từng pclk; chỉ chấm thời hạn khi phép quan sát đủ độ phân giải.
4. Khi TX rảnh, tắt TX rồi start với CTS cao và thấp. Bật lại, chờ đủ lâu để phát hiện khung tự phát; sau đó start mới để kiểm tra TX hoạt động lại.

**Tiêu chí đạt.** Ghi TXDATA chỉ lưu byte. Mỗi start hợp lệ phát một khung dùng byte nạp cuối: start=0, dữ liệu bit thấp trước, parity tính trên N bit, đủ stop=1 rồi nghỉ=1. Các bit ngoài N vẫn đọc được nhưng không ảnh hưởng khung. tx_done hạ ở chu kỳ ngay sau cạnh nhận start; chỉ lên sau khi đủ stop cuối và không muộn quá hai pclk. Mốc chưa đo đủ phải ghi UNMEASURED.

**Theo xác nhận điểm 3 — RTL/ASSUMPTION.** TX rảnh và bị tắt: start không lỗi, tx_done=1, tx=1; bật lại không tự phát, cần start mới.

**Số mẫu.** Mỗi hướng TX có 672 khung cơ bản và 312 khung một bit 1/0, ngoài các tình huống nạp lại, tắt/bật và đo cờ.

<a id="t06"></a>

### T06 · Điều khiển CTS

`CTS_CONTROL` · Mục 3, 11. **Cấu hình:** 8E2, 115200 baud.

**Mục đích.** Kiểm tra CTS chỉ ngăn bắt đầu khung, không cắt khung đang phát, và UART không có hàng đợi nhiều ký tự TX.

**Cách thực hiện và lý do từng bước**

1. Giữ cts_n=1, nạp A và start; chờ ít nhất ba thời gian khung. Theo dõi tx/tx_done để phân biệt chờ CTS với bỏ lệnh.
2. Trong lúc chờ, thử nạp B và start thêm, đều chọn byte 0. Sau đó hạ CTS ở các pha khác nhau của pclk để kiểm tra tín hiệu ngoài được đồng bộ và chỉ A được phát.
3. Lặp việc nâng CTS ở start, dữ liệu, parity, stop thứ nhất và thứ hai. Giải mã cả khung để kiểm tra không dừng hoặc kéo dài bit giữa chừng.
4. Khi CTS vẫn cao sau khung, start ký tự kế tiếp rồi hạ CTS. Kiểm tra quy tắc chờ được áp dụng lại cho mỗi khung mới.

**Tiêu chí đạt.** Chờ CTS có tx=1, tx_done=0; nạp/start bổ sung có chọn byte 0 bị E3. CTS thấp sau đồng bộ cho phát đúng một A. CTS cao giữa khung không thay đổi dữ liệu hoặc thời gian kết thúc; lệnh phát kế tiếp vẫn phải chờ nếu CTS còn cao.

## 3. Bộ thu và điều khiển luồng

<a id="t07"></a>

### T07 · Nhận UART và sai lệch baud

`RX_DATA_TOLERANCE` · Mục 4, 6, 7. **Cấu hình:** 24 dạng × 7 baud; e=0 và ±2%.

**Mục đích.** Kiểm tra RX giải mã đúng dữ liệu, xoá bit thừa và chịu sai lệch tốc độ giữa hai thiết bị ở các pha bắt đầu khác nhau.

**Cách thực hiện và lý do từng bước**

1. Dùng nguồn UART độc lập gửi bốn mẫu cơ bản ở baud thực của DUT. Với mỗi khung, đọc STAT trước, RXDATA sau rồi STAT lần nữa để kiểm tra cả nhận đúng lẫn xoá cờ. Thêm mẫu một bit 1/0 ở 115200 baud.
2. Nhận 0xFF ở 8 bit rồi đổi lần lượt sang 5/6/7 bit và nhận 0x01. Ca này phát hiện các bit cao từ byte cũ không được xoá.
3. Giữ nguyên BAUD của DUT, đặt nguồn ngoài ở e=−2% rồi +2%. Tại mỗi cấu hình, gửi bốn mẫu ở đủ 14 pha cơ bản. Khởi tạo giống nhau cho từng lượt và đọc byte trước khi ký tự sau đến, tránh nhầm lỗi dung sai với overrun.
4. Nếu thực hiện kiểm tra mở rộng, dùng 434 pha ở 8N1/8N2/8E2/8O2, 115200 baud, hai độ lệch và bốn mẫu. Ghi kết quả riêng theo mục 3 của testplan.

**Tiêu chí đạt.** Trước đọc: rx_done=1, ba cờ lỗi=0. RXDATA đúng N bit, bit cao bằng 0. Sau đọc: cả bốn cờ RX=0. Các tiêu chí này áp dụng cả e=0 và ±2%; không được có ký tự giả hoặc ghi sai dữ liệu khi đổi độ dài từ.

**Số mẫu.** Danh định: 672 khung cơ bản và 312 khung một bit 1/0, thêm lượt đổi độ dài. Lệch baud: 18.816 khung. Quét pha mở rộng tuỳ chọn: 13.888 khung, trong đó 448 khung có thể dùng lại nếu cùng điều kiện tạo pha và dữ liệu.

<a id="t08"></a>

### T08 · Nhận các khung liên tiếp

`RX_BACK_TO_BACK` · Mục 7. **Cấu hình:** 8N1/8N2/8E2/8O2, 115200 baud.

**Mục đích.** Kiểm tra RX trở lại trạng thái sẵn sàng đủ sớm để nhận start kế tiếp, nhất là sau khung hai stop.

**Cách thực hiện và lý do từng bước**

1. Nguồn ngoài nhanh hơn baud thực 2%, gửi ít nhất 32 ký tự có thứ tự biết trước. Không chèn khoảng nghỉ ngoài stop; start sau bắt đầu ngay khi stop cuối kết thúc.
2. Đọc từng byte sau rx_done và trước khi nhận xong byte kế tiếp. Lưu thời điểm đọc để chứng minh đệm được giải phóng kịp; đây không phải phép thử cố ý làm đầy đệm.
3. Lặp trên bốn dạng khung và 14 pha bắt đầu. So số ký tự, giá trị và thứ tự để phát hiện mất start, mất ký tự hoặc ghép sai hai khung.

**Tiêu chí đạt.** Nhận đủ, đúng thứ tự, không parity_err/frame_err/overrun. Tổng 56 chuỗi, ít nhất 1.792 ký tự.

<a id="t09"></a>

### T09 · Lỗi RX, đệm đầy và đọc sát lúc nhận xong

`RX_BUFFER_ERROR` · Mục 4, 6, 7, 8, 11, 12. **Cấu hình:** thử lỗi trên 24 dạng; đệm và đọc sát cạnh ở 8N1/8E2; 115200 baud.

**Mục đích.** Kiểm tra cờ lỗi đi cùng byte được lưu, đệm không bị ghi đè khi đầy, và thứ tự xử lý khi đọc trùng lúc nhận xong.

**Cách thực hiện và lý do từng bước**

1. Với đệm trống, gửi khung đúng, sai riêng parity, sai riêng stop rồi sai cả hai. Với một stop thử 1/0; hai stop thử 11/01/10/00 theo thứ tự truyền. Khi không parity, thử cả hai parity_type nhưng không chèn bit parity. Các lượt này phân biệt từng nguồn lỗi, gồm lỗi riêng stop thứ hai.
2. Mỗi lượt đọc STAT trước RXDATA, kiểm tra byte và cờ rồi đưa rx về nghỉ, gửi khung đúng. Bước này xác nhận lỗi được xoá và RX phục hồi, không chỉ đặt được cờ lỗi.
3. Gửi A, B, C khác nhau mà chưa đọc A, cố ý bỏ qua RTS. Thử A lỗi/B tốt, A tốt/B lỗi và nhiều lỗi cùng lúc. Quan sát cờ trước khi B hoàn tất để phát hiện lỗi B làm đổi cờ của A quá sớm. Đọc STAT hai lần, RXDATA rồi STAT; đọc trống sau reset và sau khi đã lấy A.
4. Tái tạo mốc chốt B bằng cùng cấu hình, pha và trình tự ghi BAUD. Căn cạnh kết thúc access đọc RXDATA tại −2, −1, 0, +1, +2 pclk quanh mốc đó, cho đệm trống và đầy. Lấy PRDATA trước cạnh đọc, kiểm tra byte/cờ còn lại sau cạnh. Không dùng cuối stop ngoài chân làm mốc chốt nếu chưa xác định quan hệ giữa hai mốc.
5. Thêm hai lượt B sai parity ở đúng cạnh đọc: đệm trống còn byte cũ A; đệm đầy có A lỗi và overrun cũ. Hai lượt này kiểm tra cờ mới thắng thao tác xoá và overrun cũ không bị giữ lại.

**Tiêu chí đạt.** Chỉ sai parity đặt parity_err; chỉ sai stop đặt frame_err, kể cả stop thứ hai. Sai cả hai đặt cả hai; tắt parity không sinh parity_err. Đệm trống không có overrun. Đọc STAT giữ cờ; đọc RXDATA xoá bốn cờ. Khung tốt sau xử lý lỗi nhận đúng; reset có ưu tiên hơn nhận.

**Theo xác nhận điểm 6–7, 9 — RTL/ASSUMPTION.** Đệm trống lưu cả khung lỗi và đặt rx_done. Khi A chưa đọc, B/C bị bỏ, giữ A và lỗi A, đặt overrun; B bắt đầu nhận không tự đổi cờ A. Đọc trống không lỗi, trả byte đang lưu (0 sau reset).

Với đệm đầy: đọc trước chốt B lấy A rồi B được lưu; B hoàn tất trước đọc thì bị bỏ, đọc lấy A và xoá overrun. Với đệm trống: đọc trước chốt B trả byte lưu cũ, B được lưu sau đó; đọc sau chốt lấy B và làm trống đệm. **Trùng cạnh:** APB trả byte cũ, sau cạnh lưu B, rx_done=1, lỗi theo B, overrun=0. Quy tắc trùng cạnh còn chờ duyệt thành SPEC. Mốc chưa xác định đủ ghi UNMEASURED.

**Số mẫu đọc sát cạnh.** 2 dạng × 2 trạng thái × 5 thời điểm = 20 tình huống, thêm hai lượt B lỗi; các lượt chèn lỗi và đệm đầy thực hiện riêng như trên.

<a id="t10"></a>

### T10 · Start giả và trạng thái nhận

`RX_START_BUSY` · Mục 3, 7, 11. **Cấu hình:** 8N1/8E2, 115200 baud.

**Mục đích.** Kiểm tra xung thấp ngắn không thành ký tự, mốc rx_busy phù hợp quá trình nhận và việc đổi cấu hình trong giai đoạn START chưa xác nhận.

**Cách thực hiện và lý do từng bước**

1. Giữ rx=1 hơn một khung, kiểm tra không có ký tự hoặc lỗi tự sinh. Trước mỗi xung, nhận rồi đọc 0x5A; ghi lại BAUD làm mốc pha. Byte 0x5A còn lưu nhưng cờ đã sạch, giúp phát hiện xung giả ghi đè dữ liệu.
2. Ở mỗi pha cơ bản, kéo rx thấp trong 10%, 25%, 39% Tbit rồi trả cao. Chờ hơn một khung, đọc STAT trước RXDATA. Sau mỗi lượt gửi khung đúng để kiểm tra RX không bị kẹt.
3. Gửi khung hợp lệ, theo dõi rx_busy và thời điểm lấy mẫu stop cuối. Dùng mô hình timing độc lập có tính đồng bộ đầu vào và tick; sau cạnh mẫu cuối kiểm tra trạng thái, rồi đọc byte. Không nới thời hạn thành cuối stop ngoài chân.
4. Khi TX rảnh, ghi CFG byte 0 hoặc BAUD byte 0/1 trước xác nhận start, gồm cùng giá trị và giá trị mới hợp lệ. Thử thêm byte dự phòng và BAUD bị E5. Sau ca huỷ, giữ rx cao rồi tạo start mới để kiểm tra phục hồi.

**Tiêu chí đạt.** Xung ngắn không đặt cờ hoặc đổi byte 0x5A; khung tốt sau đó nhận đúng. Nếu rx đã đồng bộ cao tại mẫu xác nhận tick 8 thì bỏ start giả. Với đệm trống, tại cạnh lấy mẫu stop cuối phải chốt RXDATA/cờ, đặt rx_done và về IDLE ngay sau cập nhật của cạnh đó. rx_busy=0 khi rảnh và trong START chưa xác nhận, bằng 1 khi nhận dữ liệu/parity/stop, về 0 khi hoàn tất.

**Theo xác nhận điểm 13 — RTL/ASSUMPTION.** Ghi CFG/BAUD có hiệu lực trước xác nhận start huỷ START, kể cả ghi cùng giá trị. Chỉ ghi byte dự phòng hoặc BAUD bị E5 không huỷ. Sau huỷ khi rx thấp, cần trở về cao rồi có sườn xuống mới để nhận tiếp. Quy tắc huỷ và phạm vi chống nhiễu ngoài các xung đã chọn vẫn PENDING (điểm 8, 13).

**Số mẫu xung.** 2 dạng × 14 pha × 3 độ rộng = 84 xung; thêm các lượt kiểm tra trạng thái, mẫu stop cuối và ghi cấu hình. Mốc không đo đủ ghi UNMEASURED.

<a id="t11"></a>

### T11 · RTS và bật/tắt RX

`RTS_RX_DISABLE` · Mục 3, 4, 11. **Cấu hình:** 8N1, 115200 baud.

**Mục đích.** Kiểm tra RTS phản ánh chỗ trống của đệm và việc tắt RX không làm mất byte/cờ chưa đọc.

**Cách thực hiện và lý do từng bước**

1. Theo dõi RTS khi đệm trống, đang nhận, đầy và sau đọc RXDATA. Phân biệt đang nhận khung với đang giữ byte: đệm trống vẫn có thể nhận trong lúc rx_busy=1.
2. Dùng nguồn chỉ bắt đầu khung khi RTS thấp, đọc kịp từng byte. Sau đó cố ý gửi thêm khi đầy để kiểm tra overrun và giữ byte cũ.
3. Khi TX/RX rảnh, tắt RX với đệm trống rồi với đệm đầy, gồm byte có lỗi và overrun. Ghi lại byte/cờ trước khi tắt; gửi thêm khung trong lúc tắt rồi bật lại, so byte/cờ. Đọc byte cũ trước khi thử nhận khung mới nếu đệm vẫn đầy.

**Tiêu chí đạt.** RX bật và đệm trống: rts_n=0, kể cả khi đang nhận. Đệm đầy hoặc RX tắt: rts_n=1. RX tắt có STAT.rx_dis=1 và không nhận mới. Nguồn tuân thủ RTS, được đọc kịp thì không mất ký tự; cố gửi khi đầy gây overrun và giữ byte cũ.

**Theo xác nhận điểm 4 — RTL/ASSUMPTION.** Tắt/bật RX giữ byte và cả bốn cờ. Nếu vẫn có rx_done sau bật lại, RTS tiếp tục cao đến khi đọc hoặc reset. Chỉ ghi CFG khi tx_done=1, rx_busy=0 để ca thử không bị E4.

## 4. Ngắt và tương tác chức năng

<a id="t12"></a>

### T12 · Ngắt UART

`IRQ_LEVEL_MASK` · Mục 4, 12. **Cấu hình:** 8N1/8E2, 115200 baud.

**Mục đích.** Kiểm tra IRQ là kết quả của các nguồn đang có cờ và được IER cho phép; xoá một nguồn không làm mất ngắt của nguồn còn lại.

**Cách thực hiện và lý do từng bước**

1. Lần lượt tạo tx_done, rx_done, parity_err, frame_err, overrun. Giữ các nguồn khác không được cho phép để phân biệt nguyên nhân IRQ; err_ie dùng chung cho ba lỗi RX.
2. Khi cờ ổn định, bật/tắt từng bit IER. Đo từ cạnh kết thúc ghi để có mốc rõ kiểm tra độ trễ mà không phụ thuộc lần đọc STAT.
3. Thử start và phát xong, đọc STAT rồi RXDATA. Kiểm tra đọc STAT không xoá nguồn; đọc RXDATA xoá nguồn RX/lỗi.
4. Bật nhiều nguồn cùng lúc rồi xoá hoặc tắt từng nguồn theo hai thứ tự. Nếu TX vẫn có cờ và được bật ngắt, đọc RXDATA không được làm IRQ hạ.

**Tiêu chí đạt.** Trong tối đa hai pclk kể từ khi cờ hoặc IER đổi, IRQ cao nếu còn ít nhất một nguồn được phép, thấp nếu không còn nguồn. Ghi IER không tự đổi cờ. Nếu chỉ biết cờ từ lần đọc STAT muộn, chỉ chấm mức IRQ và ghi UNMEASURED cho độ trễ từ cạnh đổi cờ.

<a id="t13"></a>

### T13 · Song công và chuỗi thao tác hỗn hợp

`FULL_DUPLEX_RANDOM` · Mục 4, 8, 11, 12. **Cấu hình:** song công trên 24 dạng ở 2400/115200 baud; ngẫu nhiên chọn trong 24 dạng × 7 baud.

**Mục đích.** Kiểm tra TX/RX độc lập khi cùng hoạt động và các thao tác bus, CTS, IRQ, reset không làm sai dữ liệu hoặc thứ tự xử lý.

**Cách thực hiện và lý do từng bước**

1. Phát và nhận hai chuỗi khác nhau, lưu trước dữ liệu mong đợi theo từng hướng. Lấy đầu start trên tx làm mốc, cho nguồn RX bắt đầu cùng lúc, muộn 1/3 và 2/3 Tbit ở ba lượt để thay đổi tương quan thời gian hai hướng.
2. Trong lúc bận, đọc STAT, đổi IER, thử TXDATA/start và CFG/BAUD. Đối chiếu lỗi theo trạng thái tại cạnh access, đồng thời giải mã tx và đọc RX kịp thời.
3. Khi cả hai rảnh, đổi khung/baud rồi truyền tiếp để kiểm tra khoá cấu hình được gỡ đúng và cấu hình mới được dùng.
4. Chạy chuỗi ngẫu nhiên có seed lưu lại, trộn TX/RX, CTS, IRQ, reset và truy cập APB sai. Duy trì mô hình dữ liệu/cờ dự kiến sau từng thao tác; reset phải loại các khung đã huỷ khỏi danh sách mong đợi. Không kết luận đúng chỉ vì mô phỏng kết thúc mà không treo.

**Tiêu chí đạt.** Dữ liệu, thứ tự và thời gian bit đúng ở cả hai hướng. Truy cập hợp lệ thành công, E3/E4 đúng điều kiện theo T03, khung đang chạy không bị hỏng. Cờ/IRQ và dữ liệu sau reset khớp mô hình; lần sai lưu seed, thao tác và thời điểm để tái hiện.

**Số mẫu.** 144 lượt song công. Chạy thường xuyên: ít nhất 3 seed × 100 ký tự; lần kiểm tra cuối: ít nhất 10 seed × 100 ký tự. Không bắt buộc toàn bộ 168 cấu hình xuất hiện trong từng seed; ghi các cấu hình thực chạy.

## 5. Wrapper SPI

<a id="t14"></a>

### T14 · Truy cập SPI và lỗi giao dịch

`SPI_ACCESS_ERROR` · Mục 8, 9. **Cấu hình:** SPI 0,25/1/2,5 MHz, duty 50%; lỗi và huỷ khung ở 1 MHz. UART 8N1/8E2, 115200 baud.

**Mục đích.** Kiểm tra wrapper đổi đúng một khung SPI thành đúng một giao dịch APB, trả đúng dữ liệu/lỗi và phục hồi sau huỷ khung hoặc bỏ chọn.

**Cách thực hiện và lý do từng bước**

1. **Đọc/ghi.** Đọc chỉ số 0–6, ghi/đọc TXDATA, CFG, BAUD, IER. Thử start, soft_rst và đọc RXDATA có ký tự. Dùng dữ liệu có các byte khác nhau để phát hiện đảo byte. Ví dụ ghi BAUD mặc định có MOSI: 85 00 00 00 90 0D 00 (hex). Kiểm tra tác dụng một lần bằng đếm khung TX, giá trị reset và cờ RX sau đọc.
2. **Lỗi.** Với chỉ số hợp lệ, đặt cmd[6:4]=1–7. Sau đó cmd[6:4]=0, thử chỉ số 7–15 theo cả đọc/ghi. Tạo E2 bằng ghi RXDATA/STAT, E3 bằng start lúc TX bận, E4 bằng ghi CFG/BAUD lúc bận, E5 bằng div_int=0 khi rảnh. Riêng E4 chỉ RX bận, căn lúc APB thực hiện sau cạnh SCLK 48 vào trong khung RX; không chỉ căn đầu khung SPI. Sau mỗi lỗi gửi lệnh hợp lệ để kiểm tra trạng thái lỗi không bị giữ.
3. **Huỷ ghi sớm.** Nạp TXDATA=0x11, bắt đầu ghi 0x22 rồi nhả CS sau 1/7/8/15/16/31/47 cạnh lên SCLK. Mỗi lượt đọc lại bằng khung mới để kiểm tra giá trị cũ còn nguyên.
4. **Huỷ quanh tác dụng APB.** Với RX có A chờ, huỷ đọc sau cạnh 7, giữ SCLK nghỉ rồi kiểm tra A và rx_done còn nguyên. Tạo lại A; ở lượt khác chờ APB đọc sau cạnh 8 xong rồi nhả CS trước hết khung: cờ đã xoá không được phục hồi. Tương tự, sau cạnh 48 chờ APB ghi xong rồi nhả CS: giá trị ghi phải còn.
5. **Tốc độ/pha và bỏ chọn.** Ở ba tốc độ, dịch đầu giao dịch 0,1/0,9 pclk và thêm trễ nguyên chu kỳ. Gửi nhiều khung, nhả CS giữa khung. Khi CS cao ổn định, đổi MOSI/SCLK; sau đó kiểm tra thanh ghi và ký tự RX đang chờ không bị tác động.
6. **Biên CS và MISO.** Quét CS trước/sau cạnh 8 và 48 khoảng 1 ns tại hai pha pclk; ghi độ lệch chân ngoài và tác dụng APB quan sát được. Trong lượt riêng, nhả CS lúc MISO thật sự bằng 1; đo ngay khi CS ngoài cao và sau cạnh pclk lấy mẫu CS thứ hai. Dùng bit dữ liệu bằng 1 để phép thử không đạt giả do MISO vốn bằng 0.

**Tiêu chí đạt.** Chỉ số 0–6 ánh xạ địa chỉ bằng chỉ số×4. Hai byte MISO đầu bằng 0; bốn byte tiếp là dữ liệu đọc hoặc 0 khi ghi; trạng thái thành công bằng 0. APB đọc được khởi động sau cạnh SCLK 8, dữ liệu sẵn trước B2; ghi sau cạnh 48. Mỗi lệnh có tác dụng đúng một lần.

Sai cmd đặt cmd_err và không truy cập APB. E1–E5 đặt pslverr, cmd_err=0; E1 đọc trả 0. Lệnh lỗi không tự thay đổi dữ liệu/cờ, nhưng cờ vẫn có thể đổi do khung UART hợp lệ đang chạy. Huỷ trước khi khởi động APB không gây tác dụng; APB đã khởi động vẫn hoàn tất. CS cao ổn định có MISO=0 và không nhận lệnh; khung tiếp theo xử lý từ đầu.

**Theo xác nhận điểm 10, 12 — RTL/ASSUMPTION và PENDING.** Nếu logic cùng thấy CS cao và cạnh SCLK thì CS thắng; không suy ra thứ tự đó chỉ từ cạnh trùng tại chân ngoài. MISO phải về 0 sau cạnh lấy mẫu CS thứ hai theo RTL. Ghi riêng kết quả so với yêu cầu MISO=0 theo CS ngoài; nếu còn 1 thì ghi sai khác, không đổi kỳ vọng SPEC để chấm đạt. Timing CS ở biên 8/48 và độ trễ MISO tiếp tục PENDING.

<a id="t15"></a>

### T15 · Tích hợp wrapper

`WRAPPER_INTEGRATION` · Mục 2, 9, 10. **Cấu hình:** SPI 1 MHz; UART 8N1/8E2, 115200 baud; không dùng DFT.

**Mục đích.** Kiểm tra đường dữ liệu SPI–UART hoạt động qua đúng các chân wrapper và reset khôi phục được cả giao tiếp SPI lẫn lõi.

**Cách thực hiện và lý do từng bước**

1. Cấp clk/rst_n, đọc mặc định qua SPI. Kích từng chức năng để đối chiếu chân: ui_in[0…4] là rx, cts_n, CS, SCLK, MOSI; uo_out[0…6] là tx, rts_n, MISO, tx_done, rx_done, parity_err, irq. Tạo RX đúng khi IER=0 rồi bật ngắt RX để phân biệt rx_done với irq.
2. Ghi 0x53 qua SPI rồi start, giải mã trên tx. Gửi byte khác như 0xA6 vào rx, đọc STAT rồi RXDATA qua SPI. Theo dõi cờ, RTS, IRQ trước/sau đọc để kiểm tra toàn bộ đường đi của dữ liệu.
3. Đổi các đầu vào dự phòng trong khi truyền; kiểm tra uio_oe=0 và các đầu ra dự phòng giữ mức quy định. Bước này phát hiện nối nhầm hoặc ảnh hưởng ngoài chức năng chính.
4. Reset wrapper ở ba lượt riêng trong byte lệnh, phần dữ liệu và byte trạng thái. Đưa CS về nghỉ, nhả reset, đọc mặc định rồi cấu hình và thử lại hai chiều. Khung dở không được nối tiếp vào giao dịch đầu sau reset.
5. Khảo sát truyền hơn 56 bit, B1 khác 0, MOSI khác 0 trong phần dữ liệu/đệm của lệnh đọc và khoảng CS cao ngắn hơn điều kiện driver. Kiểm tra tác dụng đã chốt, số lần APB và khả năng chạy khung mới; ghi độ rộng CS thực thử.

**Tiêu chí đạt.** Mỗi tín hiệu ra đúng chân; dữ liệu ghi qua SPI phát đúng trên tx, dữ liệu vào rx đọc đúng qua SPI. Cờ/RTS/IRQ theo T09/T11/T12; đầu vào dự phòng không ảnh hưởng UART. Reset huỷ khung dở, đưa lõi về mặc định, khung đầu sau reset được xử lý từ đầu.

**Theo xác nhận điểm 11 — RTL/ASSUMPTION.** Bỏ bit sau 56, không tạo APB thứ hai và giữ tác dụng đã chốt. B1 khác 0 và MOSI vùng dữ liệu/đệm của lệnh đọc bị bỏ qua, không tạo cmd_err hoặc biến thành lần ghi. Không diễn giải MISO phần bit dư như một trạng thái mới. Hành vi ngoài khung chuẩn còn chờ duyệt thành SPEC; giới hạn CS ngắn vẫn PENDING.

## 6. Phần cộng điểm

<a id="b01"></a>

### B01 · Baud cao và dung sai mở rộng

`BONUS_HIGH_BAUD` · Mục 1, 5, 7. **Cấu hình:** 24 dạng ở 230400/460800/921600 baud, cả TX và RX; tuỳ chọn.

**Mục đích.** Kiểm tra dữ liệu và thời gian bit ở baud cao, khi số pclk trong mỗi bit giảm; xác định phạm vi dung sai mở rộng thực sự đã thử.

**Cách thực hiện và lý do từng bước**

1. Lần lượt nạp BAUD=0xD006, 0x6003, 0xB001. Theo công thức T04, thời gian bit tương ứng 109, 54, 27 pclk. Đo trên tx thay vì chỉ đọc lại BAUD.
2. Ở mỗi baud, phát và nhận đủ D_N theo 24 dạng khung. TX được giải mã độc lập; RX dùng nguồn ngoài, đọc STAT/RXDATA và đối chiếu cờ. Tổng 144 cấu hình tính theo hướng, mỗi cấu hình có nhiều mẫu.
3. Nếu làm dung sai mở rộng, giữ cấu hình DUT, đặt nguồn ngoài e=−3%/+3% hoặc xa hơn theo Tbit/(1+e). Lưu cấu hình, dữ liệu, pha, e và kết quả để xác định phạm vi đạt, không suy rộng sang các điểm chưa chạy.

**Tiêu chí đạt.** Trong phạm vi đã chạy, dữ liệu, parity, stop và thời gian bit đúng; không mất hoặc lặp ký tự. Báo riêng số mẫu và kết quả dung sai mở rộng. Phần bắt buộc ±2% vẫn đánh giá tại T07.

## 7. Ghi kết quả và kết thúc

Chạy đủ tình huống và số mẫu bắt buộc ở mục 3 của testplan; lần kiểm tra cuối T13 dùng ít nhất 10 seed. Ghi riêng B01 và quét pha mở rộng T07. Mỗi lượt phải kết thúc trong thời gian giám sát có tính khoảng chờ CTS.

Lưu phiên bản RTL/testbench, mã testcase, cấu hình, mẫu, pha, seed và số mẫu thực chạy. Khi sai, ghi thời điểm, giá trị mong đợi và thực tế. Chỉ chấm PASS khi kỳ vọng rõ và quan sát đủ; báo riêng CORE/SPEC, RTL/ASSUMPTION, PENDING và UNMEASURED. TB_SUCCESS chỉ xác nhận các phép so đã chạy đạt, không thay thế việc xử lý các yêu cầu còn chờ.
