# Tái lập các bước kiểm chứng và triển khai

Chạy các lệnh từ thư mục gốc trên Linux hoặc WSL. Nên dùng đường dẫn không chứa khoảng trắng. Thư mục [results](../results/) giữ số liệu tham chiếu. Các lệnh cục bộ ghi kết quả mới vào `build/` và `test/sim_build/`.

## 1. Công cụ

| Mục đích | Công cụ của lần chạy tham chiếu |
|---|---|
| Hồi quy Verilog | Questa Intel Starter 2024.3 |
| Kiểm tra công khai và mô phỏng mức cổng | QuestaSim 10.7c |
| Thử nhanh từ Makefile | Icarus Verilog, GNU Make, Bash |
| Tích hợp wrapper | Python 3.11 và [cocotb](../test/requirements.txt) |
| Tổng hợp và STA | Yosys 0.71+140, OpenSTA 2.7.0 |
| Chứng minh tương đương | EQY, SBY, Bitwuzla |
| Triển khai ASIC | Tiny Tapeout, LibreLane 3.0.14, SKY130A, thư viện sky130_fd_sc_hd |
| Demo | Quartus II 13.0 SP1, Arduino-ESP32 3.3.7 |

`PDK_ROOT` trỏ tới thư mục cha của `sky130A`. Bản STA_16 dùng [phiên bản PDK này](../results/post_layout/pdk.json). Nếu cài OSS CAD Suite và PDK theo cấu trúc dưới đây, thiết lập môi trường như sau.

```bash
export PATH="$HOME/oss-cad-suite/bin:/usr/local/bin:$PATH"
export PDK_ROOT="$HOME/.ciel"
command -v iverilog vvp yosys sta eqy sby bitwuzla
ls "$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/lib"
```

## 2. Mô phỏng RTL

```bash
make smoke
make rtl CASE=T03
make rtl CASE=T13 SEED=12345
make full
```

`make smoke` chỉ chạy T01 để kiểm tra môi trường. Trong testbench, đối số `+SMOKE` hoặc `+QUICK` có nghĩa khác, giảm T13 từ 10 seed xuống 3. `make full` chạy thêm B01 và không bật quét pha mở rộng. Khi cần khảo sát riêng, chạy `make rtl CASE=T07 ARGS=+PHASE_SWEEP`. Mỗi lần chạy Icarus ghi đè `build/rtl.log`. Dùng mã test gồm đủ ba ký tự.

Để chạy toàn bộ trên Questa, mở Transcript tại thư mục gốc rồi dùng các lệnh sau.

```tcl
vlib work
eval vlog +incdir+tb [lsort [glob src/*.v]] tb/tb_spec.v
vsim -t 1ps work.tb_spec +SEED=12345 +BONUS
run -all
```

Khi kiểm tra tích hợp, [tb.v](../test/tb.v) tạo giao dịch, [test.py](../test/test.py) chờ kết quả và kiểm tra timeout. Nếu môi trường chưa có cocotb, cài các gói trong `test/requirements.txt` vào môi trường Python dùng cho mô phỏng.

```bash
make wrapper
make wrapper GATES=yes
```

Lệnh thứ hai dùng netlist có chân nguồn ở `layout/pnl` và mô hình chức năng của PDK. Nếu có `test/gate_level_netlist.v` từ lần chạy Tiny Tapeout, file này được ưu tiên. Có thể truyền đường dẫn tuyệt đối qua `GATE_NETLIST`. Phép thử này không gắn SDF.

## 3. Tổng hợp và chứng minh tương đương

```bash
make synth
make lec
```

[Script tổng hợp](pre_layout/synthesize.sh) đọc danh sách cell bị loại từ PDK, sau đó [Yosys](pre_layout/map.tcl) tổng hợp phẳng, ánh xạ flip-flop và logic tổ hợp, nối hằng và xuất netlist. Tên đường dẫn đầu vào ban đầu được tạo lại trong thư mục làm việc để giữ cách Yosys đặt tên nội bộ.

| Top | Diện tích cell trước layout | Kết quả |
|---|---:|---|
| `apb_uart` | 7.309,5104 µm² | [Netlist APB](../results/synthesis/apb/apb_uart.v) và [thống kê](../results/synthesis/apb/apb_uart.stat.txt) |
| `tt_um_hust_apb_uart` | 9.585,4432 µm² | [Netlist wrapper](../results/synthesis/wrapper/tt_um_hust_apb_uart.v) và [thống kê](../results/synthesis/wrapper/tt_um_hust_apb_uart.stat.txt) |

Wrapper có 731 cell thư viện và 10 đối tượng `$scopeinfo` dùng để lưu thông tin phạm vi. Yosys liệt kê tổng cộng 741 đối tượng. Khi tính số cell vật lý, nhóm loại 10 đối tượng này.

[Script EQY](../formal/run.sh) dùng chính netlist APB tham chiếu từ lần mô phỏng sau tổng hợp. Sau khi sửa RTL, lệnh này đối chiếu thiết kế mới với bản đã lưu. Nếu muốn kiểm tra netlist mới, cần trỏ phép đối chiếu sang netlist vừa tạo và kiểm tra lại mã hóa FSM TX trong [mô hình quan sát](../formal/observe.v).

## 4. Kiểm tra ràng buộc thời gian

[SDC trước layout](pre_layout/wrapper.sdc) lấy từ bước floorplan của thiết kế. Clock lý tưởng có chu kỳ 40 ns, thời gian chuyển mức 0,15 ns, uncertainty 0,25 ns. Input và output delay đều bằng 8 ns. Giới hạn chuyển mức là 0,75 ns, điện dung 0,20 pF, fanout 10. Từng cell có thể có giới hạn chặt hơn trong Liberty.

## 5. Phân tích trước layout

```bash
make sta
```

Lệnh trên tự tổng hợp lại rồi gọi OpenSTA cho wrapper. Xem `summary.txt`, `setup.rpt`, `hold.rpt`, `checks.rpt` và `check_setup.rpt` trong từng thư mục. Script hoàn thành chỉ cho biết đã tạo được báo cáo. Cần đọc slack và số vi phạm để kết luận.

| Góc | Setup WS (ns) | Hold WS (ns) | Slew | Điện dung | Fanout |
|---|---:|---:|---:|---:|---:|
| [TT](../results/pre_layout/tt/) | 20,6910 | 0,0958 | 190 | 1 | 16 |
| [SS](../results/pre_layout/ss/) | 17,9821 | 0,4235 | 239 | 2 | 16 |
| [FF](../results/pre_layout/ff/) | 21,7833 | −0,0207 | 190 | 1 | 16 |

## 6. Truy vết đường găng

- Đường [setup tại SS](../docs/critical-path.md) bắt đầu ở rst_n và kết thúc tại uo_out[1], tức RTS_N. Dữ liệu đến sau 13,7679 ns, hạn yêu cầu là 31,7500 ns. Slack còn 17,9821 ns.
- Đường [hold tại FF](../results/pre_layout/ff/hold.rpt) từ `_1273_/Q` đến `_1274_/D` nối hai flip-flop đồng bộ CTS_N, không có cổng tổ hợp ở giữa. Dữ liệu đến sau 0,2345 ns, sớm hơn yêu cầu 0,2552 ns đúng 0,0207 ns.
- [Báo cáo điện tại SS](../results/pre_layout/ss/checks.rpt) ghi nhận tải rst_n là 0,5768 pF so với giới hạn 0,2000 pF. Tải tại `_0760_/Y` là 0,0393 pF so với giới hạn 0,0311 pF.

## 7. Bố trí, đi dây và đánh giá

[Pipeline gốc của nhóm](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48927422537) dùng Tiny Tapeout để chạy LibreLane trên GitHub Actions. Nhóm điều chỉnh [config.json](../src/config.json) và các script bên dưới. Công cụ tự thực hiện floorplan, placement, tổng hợp cây clock, routing và trích ký sinh.

| File | Tác dụng trong phương án STA_16 |
|---|---|
| [clock.tcl](librelane/clock.tcl) | Phân nhóm tải clock theo vị trí và đổi 16 buffer trung gian sang clkbuf_2. |
| [slew.tcl](librelane/slew.tcl) | Ước lượng RC sau định tuyến toàn cục, tìm cổng có sườn chậm và tăng mức lái. |
| [target.tcl](librelane/target.tcl) | Xác nhận kiểu cell và kết nối trước khi tăng mức lái hai cổng NOR và thêm ba buffer. |
| [power.tcl](librelane/power.tcl) | Giữ các cell nhạy với timing và xem xét 10% đường để giảm công suất. |
| [Dockerfile](librelane/Dockerfile) và [patch_image.py](librelane/patch_image.py) | Gắn các script vào đúng bước bên trong image LibreLane 3.0.14. |

Các tên nội bộ `sta08`, `STA12`, `STA13` trong mã là mốc xuất hiện của từng biện pháp. Tập script tại đây thuộc lần chạy STA_16. Nếu netlist thay đổi, cần kiểm tra lại các instance trong `target.tcl` và `clock.tcl`. Script dừng khi kết nối mục tiêu không còn khớp.

**GitHub Actions trong kho này.** Hai workflow chỉ chạy khi người dùng chọn Run workflow. [RTL](../.github/workflows/rtl.yaml) chạy các test chọn lọc. [Layout](../.github/workflows/layout.yaml) chuẩn bị công cụ, tạo cấu hình và lưu kết quả harden vào artifact `uart-layout`. Hai workflow được chỉnh đường dẫn và rút gọn từ luồng của dự án. Các job xuất trang web, đóng gói nộp bài và kiểm tra của lần chạy lịch sử không tự chạy ở đây.

[Chín tổ hợp](../docs/physical-design.md) dùng SS ở 100 °C, 1,60 V, TT ở 25 °C, 1,80 V và FF ở −40 °C, 1,95 V. Mỗi góc được kiểm tra với ba bộ ký sinh min, nom và max. Công suất [trước bố trí](../results/pre_layout/librelane_power/) là ước tính của LibreLane ở RC danh định. STA trước layout trong bảng mục 5 sử dụng netlist Yosys cục bộ. Hai luồng có thể ánh xạ cell khác nhau.

Theo quy ước của dự án, tần số ước tính tại SS/nom bằng `1000 / (40 − 16,662753) ≈ 42,85 MHz`. Nếu lấy slack nhỏ nhất SS/max, kết quả là 42,79 MHz. Clock chính thức vẫn là 25 MHz. Để xác nhận một tần số hoạt động mới cần đặt lại ràng buộc và chạy kiểm tra tại tần số đó.

## 8. Khảo sát ràng buộc sau layout

```bash
make sensitivity
```

[Script](sensitivity/run.sh) giữ nguyên netlist sau đi dây và SPEF của từng góc. Với mỗi góc SS/max, FF/min và FF/max, OpenSTA chạy cấu hình gốc, tăng riêng setup uncertainty lên 1 ns, rồi giảm riêng hold uncertainty xuống 0 ns. Cả ba cấu hình đều có slack dương.

[Bảng độ nhạy](../docs/clock-uncertainty.md) ghi số đo cục bộ. Chênh lệch setup SS/max giữa OpenSTA cục bộ và báo cáo gốc xấp xỉ 0,000142 ns. Số liệu quyết định của STA_16 lấy từ [metrics.json](../results/post_layout/metrics.json).
