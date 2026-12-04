# Tối ưu PPA APB–UART: B1 → B2

Trạng thái: **DONE**, ngày 05/12/2026. B2 được build mới từ 11 file RTL, qua synthesis, placement, routing, extraction và kiểm tra vật lý; không dùng ODB cũ trong lần build chấp nhận cuối.

| Thông số | Baseline B1 | B2 tối ưu | Kết quả |
| --- | ---: | ---: | --- |
| Clock được kiểm chứng | 25 MHz / 40 ns | 25 MHz / 40 ns | Giữ nguyên |
| Diện tích cell, loại filler (µm²) | 13181.40 | 12309.30 | Giảm 6.62% |
| Công suất nom-TT, vectorless (mW) | 0.491591 | 0.310967 | Giảm 36.74% |
| Công suất lớn nhất trong 9 corner, vectorless (mW) | 0.576355 | 0.370610 | Giảm 35.70% |
| Công suất nom-TT theo cùng workload VCD (mW) | 0.473878 | 0.293512 | Giảm 38.06% |
| Setup worst slack (ns) | +18.655982 | +18.676091 | Đạt |
| Hold worst slack (ns) | +0.105369 | +0.109302 | Đạt |
| Macro footprint (µm²) | 17954.70 | 17954.70 | Tile TinyTapeout 1×1 cố định |

## Thay đổi được chọn

- Thu nhỏ 51 cell trên cây CTS: 49 cell thành `clkbuf_1`, hai nhánh `eco_clk_left/right` thành `clkbuf_2`.
- Giữ các cell sửa hold trên đường dữ liệu. Việc giảm drive dựa trên tải thực và timing sau extraction, không chỉ dựa vào tần số thấp.
- Thêm một `buf_4` tại `_0944_/Y` vì net dữ liệu này vượt slew sau khi routing thay đổi. Hai buffer sửa slew trước đó vẫn giữ tại `_0713_/Y` và `_0864_/Y`.
- Tích hợp `UART.PowerAreaSizing` sau `UART.ClockSplit`, trước global routing. Profile có kiểm tra master cũ, kết nối và placement; RTL và giao thức không đổi.

## Kiểm chứng sau layout trên cả 9 corner

STA dùng SPEF trích từ routing của B2, SKY130A HD, LibreLane 3.0.14, PDK `8afc8346a57fe1ab7934ba5a6056ea8b43078e71`, TT tools `53ac72e47ea11d042505263ca35e0a7683d12a86`.

SDC B1 và B2 giống hệt từng byte: `26a7ae2781cbbe0b3a64fdbd67176dd64588365478ffdd289f4f2ec102954a42`. Giữ slew 0,75 ns, cap 0,2 pF, fanout 10, clock transition 0,15 ns, uncertainty 0,25 ns, I/O delay 8 ns, tải 0,0334 pF và derate 0,95/1,05. Không thêm false path hay nới giới hạn.

Cột lỗi theo thứ tự: **slew / cap / fanout / setup / hold**. Công suất trong bảng là vectorless, cùng phương pháp với B1.

| Corner | B1 (mW) | B2 (mW) | Giảm | B2 setup slack (ns) | B2 hold slack (ns) | Lỗi |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| max_ff_n40C_1v95 | 0.576355 | 0.370610 | 35.70% | 22.195633 | 0.109302 | 0 / 0 / 0 / 0 / 0 |
| max_ss_100C_1v60 | 0.400560 | 0.251586 | 37.19% | 18.676091 | 0.978458 | 0 / 0 / 0 / 0 / 0 |
| max_tt_025C_1v80 | 0.496206 | 0.315257 | 36.47% | 21.249758 | 0.340170 | 0 / 0 / 0 / 0 / 0 |
| min_ff_n40C_1v95 | 0.565744 | 0.360085 | 36.35% | 22.253117 | 0.112294 | 0 / 0 / 0 / 0 / 0 |
| min_ss_100C_1v60 | 0.393422 | 0.245026 | 37.72% | 18.847243 | 0.965847 | 0 / 0 / 0 / 0 / 0 |
| min_tt_025C_1v80 | 0.487034 | 0.306748 | 37.02% | 21.339265 | 0.345087 | 0 / 0 / 0 / 0 / 0 |
| nom_ff_n40C_1v95 | 0.571015 | 0.365296 | 36.03% | 22.223156 | 0.111093 | 0 / 0 / 0 / 0 / 0 |
| nom_ss_100C_1v60 | 0.396963 | 0.248282 | 37.45% | 18.757693 | 0.972150 | 0 / 0 / 0 / 0 / 0 |
| nom_tt_025C_1v80 | 0.491591 | 0.310967 | 36.74% | 21.292130 | 0.342972 | 0 / 0 / 0 / 0 / 0 |

Magic DRC = 0; KLayout DRC = 0; LVS = 0; routing antenna = 0. Bộ test gate-level hiện có **3/3 PASS** trên đúng netlist powered cuối của B2. Quality gate kiểm tra riêng từng corner và từ chối số liệu thiếu, slack âm hoặc giá trị không hữu hạn.

## Phạm vi công suất và chức năng

Các giá trị công suất là **ước tính bằng OpenSTA**, không phải số đo chip. So sánh chính dùng default/vectorless activity giống B1; không so chéo phương pháp.

Phân rã công suất nom-TT, vectorless:

| Thành phần | B1 | B2 | Đơn vị |
| --- | ---: | ---: | --- |
| Internal | 0.388457 | 0.226656 | mW |
| Switching | 0.103125 | 0.084302 | mW |
| Leakage | 8.417198 | 8.655842 | nW |
| Nhóm Clock, tổng | 0.286090 | 0.106440 | mW |

Nhóm Clock là một phần của tổng công suất, không cộng thêm vào ba thành phần trên. Lợi ích chính đến từ công suất động; leakage TT tăng nhẹ nhưng rất nhỏ so với mức giảm tổng. Công suất tổng giảm ở từng corner trong cả 9 corner.

So sánh bổ sung dùng cùng ba test external-pin ở 25 MHz, seed `20261205`, VCD riêng từ netlist B1/B2; OpenSTA báo `unannotated = 0` ở cả hai. Đây là coverage activity theo cách đếm pin của OpenSTA, không phải chứng minh mọi trạng thái chức năng đã được bao phủ. Các test gồm thanh ghi/lỗi SPI, UART TX 8N1 và RX 8N1. Mô phỏng dùng FUNCTIONAL và UNIT_DELAY=#1, không annotate SDF; glitch power chính xác theo timing và workload hệ thống thực chưa được đánh giá.

B2 giảm diện tích **cell không filler**; diện tích tile 1×1 vẫn cố định. Chưa đặc trưng Fmax hoặc tối ưu toàn cục. Đây là phương án tốt nhất trong tập thử nghiệm đã kiểm tra, với timing đạt ở 25 MHz. Không thay thế signoff chế tạo riêng của shuttle/foundry.

## Thử nghiệm và khả năng tái lập

- Sàng lọc trên RC của B1: root8, cap8, cap4, cap2, cap1 và mixed. Cap1 đồng loạt bị loại do slew clock.
- Cap2 và mixed sau routing đều bị loại: net `_0944_` có 10 pin vi phạm slew. Mixed + buffer cục bộ được kiểm tra lại rồi tích hợp.
- Lần chấp nhận cuối: `uart_ppa_B2_20261205`; build từ RTL mới hoàn toàn, sau đó GL và phân tích activity lại. Các run thử từ checkpoint chỉ được dùng để chọn ứng viên.
- So sánh chi tiết: `runs/ppa_20261205/comparison_B1_B2.json`; log thử nghiệm: `runs/ppa_20261205/physical/`; bản đóng gói B2: `runs/ppa_20261205/B2_optimized.zip`.
- B1 gốc: `runs/uart_eco_integrated_20261204_1610`; hai archive B0/B1 giữ nguyên và đã kiểm tra lại SHA-256.
- Chạy lại: kích hoạt venv, đặt `PDK_ROOT` đúng bản trên rồi chạy `bash flow/run.sh <tên-run-mới>`. Flow build image từ thư mục `flow`, không lấy netlist/ODB từ các run thử.

Báo cáo này ghi nhận run B2 cục bộ, phát triển từ base commit `7588d0a0987fff446330a9d84d42952d493a4f80`. Snapshot đã kiểm tra được lưu cùng hash trong archive B2. Nguồn và cấu hình tái lập B2 nằm trong `flow/` và `src/config.json`; workflow `gds` build lại khi push. Commit và kết quả chạy trên GitHub được đối chiếu riêng trong [Actions](https://github.com/anhllbg/apb-uart-tinytapeout/actions).
