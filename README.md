# SPI–APB–UART trên SKY130 và FPGA DE2-115

Thiết kế **APB–UART tích hợp cầu SPI (`tt_um_hust_apb_uart`)** hỗ trợ truyền nhận song công (full-duplex), cấu hình khung linh hoạt (24 định dạng), bộ chia baud phân số, điều khiển luồng phần cứng CTS/RTS và ngắt IRQ. Môi trường kiểm chứng có thể truy cập trực tiếp bus APB 32 bit (`apb_uart`), trong khi trên Tiny Tapeout và demo FPGA DE2-115, host bên ngoài giao tiếp qua cầu SPI–APB (`spi2apb`).

Bản thiết kế vật lý chốt cuối là **STA_16, phương án T08**, triển khai trên **SKY130A HD** tại xung nhịp **25 MHz (40 ns)** và kiểm tra sau đi dây trên đủ **9 góc PVT/RC**.

[Kiến trúc và thanh ghi](docs/architecture.md) · [Sơ đồ Draw.io & Waveform](diagrams/functional_dataflow/README.md) · [Testplan](docs/verification/testplan.md) · [Kết quả kiểm chứng & Coverage](docs/verification/results.md) · [Lịch sử tối ưu](docs/development.md) · [Demo FPGA](fpga/README.md)

## Kết quả thiết kế vật lý (STA_16 · T08)

| Thông số | Kết quả | Điều kiện |
|---|---:|---|
| Xung nhịp thiết kế | 25 MHz | Chu kỳ 40 ns |
| Tốc độ UART cao nhất đã kiểm tra | 921.600 baud | Mô phỏng RTL, testcase B01 |
| Tần số ước tính theo setup | 42,85 MHz | SS, RC danh định |
| Setup slack nhỏ nhất | +16,6294 ns | SS, RC max |
| Hold slack nhỏ nhất | +0,0563 ns | FF, RC min |
| Công suất ước tính tại SS / FF / TT | 0,242428 / 0,356065 / 0,303886 mW | RC danh định, 25 MHz |
| Công suất lớn nhất trong 9 góc | 0,360342 mW | FF, RC max |
| Diện tích standard cell sau đi dây | 11.238,3 µm² | Theo báo cáo STA_16 |
| Diện tích die | 17.954,7 µm² | Tile Tiny Tapeout 1×1 (161 × 111,52 µm) |
| Kiểm tra vật lý & DRV | 0 lỗi | DRC (Magic & KLayout) = 0, LVS = 0, Antenna = 0, Slew/Cap/Fanout = 0 |

[Chi tiết 9 góc PVT/RC](docs/physical-design.md) · [Số liệu gốc](results/post_layout/metrics.json) · [Kiểm tra sản xuất](results/post_layout/manufacturability.rpt) · [Layout GDSII](layout/gds/tt_um_hust_apb_uart.gds)

## Phạm vi kiểm chứng & Code Coverage

| Đối tượng | Phương pháp | Kết quả |
|---|---|---|
| Lõi và wrapper mức RTL | Testbench Verilog (`tb/tb_spec.v`, seed `12345`) | [T01–T15 & B01 đạt](results/verification/rtl_regression.csv), **582.801** phép so, **0 lỗi** |
| **Code Coverage mức RTL** | **Questa 2025.2 (`+cover=bcesft` trên 11 module `src/`)** | **95,15% tổng** ([Statements 99,12% · Branches 98,47% · Conditions 100% · FSM States 100%](results/verification/coverage/README.md)) |
| Lõi APB trực tiếp | 20 test công khai trên RTL và netlist Yosys | [20/20 ở mỗi mức](results/verification/public_rtl_vs_netlist.csv), 565.688 phép so, 0 lỗi |
| Tương đương RTL ↔ Netlist | Formal EQY (quy nạp sau reset) | [Tương đương trên 37 bit ngõ ra](results/verification/eqy.log) |
| Wrapper sau đi dây (Post-Route) | Mô phỏng SPI có back-annotate SDF tại TT/nom, SS/max, FF/min | [3/3 góc đạt 0 lỗi](docs/verification/results.md#sdf) |
| Kiểm thử tích hợp wrapper | cocotb + Icarus Verilog (`test/test.py`) | Kiểm tra SPI/lỗi, UART TX 8N1 & RX 8N1 trên chân ngoài |

**Lưu ý phạm vi:** Log kiểm thử ghi nhận 15 điểm `PENDING` và 3 mốc `UNMEASURED` (xem [chi tiết giới hạn](docs/verification/results.md)). Bộ 20 test công khai truy cập APB trực tiếp nên chỉ áp dụng ở mức RTL/netlist của `apb_uart`, không áp dụng trực tiếp trên wrapper SPI sau layout.

## Cấu trúc thư mục & nguyên tắc một cây build duy nhất

| Thư mục | Nội dung |
|---|---|
| [`src/`](src/) | **Cây RTL build chính (canonical)**: đúng 11 file Verilog dự án + `config.json` (STA_16 T08) |
| [`rtl/`](rtl/) | Bản RTL tham chiếu có chú thích tiếng Việt để đọc song song với sơ đồ (`src/` là cây dùng cho build/sim/layout) |
| [`tb/`](tb/) | Testbench tự kiểm tra `tb_spec.v` (T01–T15, B01) và test SPI sau đi dây `tb/post_route/tb_sta16_spi.v` |
| [`test/`](test/) | Test tích hợp wrapper dùng cocotb (`test.py`, `tb.v`, `Makefile`) hỗ trợ cả RTL và `GATES=yes` |
| [`formal/`](formal/) | Cấu hình EQY (`G6.eqy`), mô hình quan sát (`observe.v`) và script chạy LEC |
| [`flow/`](flow/) | Script LibreLane 3.0.14 (STA_16 T08), tổng hợp/STA trước layout và khảo sát độ nhạy SDC |
| [`layout/`](layout/) | GDSII, ảnh layout, DEF, LEF, 9× LIB, 9× SDF, 3× SPEF, netlist (`.nl.v`, `.pnl.v`) và `.sdc` |
| [`results/`](results/) | Toàn bộ báo cáo 9 góc sau layout, trước layout, tổng hợp, EQY, SDF, log TB và **Code Coverage** (`results/verification/coverage/`) |
| [`fpga/`](fpga/) | Project Quartus DE2-115, LCD 16×2, testbench board và firmware ESP32 demo |
| [`diagrams/`](diagrams/) | Sơ đồ kiến trúc/dataflow Draw.io (`APB_UART_FUNCTIONAL_DATAFLOW.drawio`), ảnh preview và bộ waveform WaveDrom |
| [`docs/`](docs/) | Đặc tả kiến trúc, thiết kế vật lý, đường găng, lịch sử STA_01–STA_16, testplan và kết quả kiểm chứng |

## Chạy nhanh từ thư mục gốc

Trên Linux/WSL (Icarus Verilog + GNU Make):

```bash
make smoke          # Chạy nhanh T01 (reset)
make full           # Chạy đầy đủ T01–T15 và B01 (seed 12345)
make wrapper        # Chạy test tích hợp cocotb (test/test.py)
make wrapper GATES=yes  # Chạy cocotb trên netlist sau layout (layout/pnl/)
make synth          # Tổng hợp lõi và wrapper (Yosys + SKY130A)
make sta            # STA trước layout ở TT, SS, FF (OpenSTA)
make lec            # Kiểm tra tương đương logic EQY
make sensitivity    # Khảo sát 3 cấu hình SDC trên netlist sau đi dây
```

Hoặc chạy lại mô phỏng + Code Coverage bằng **Questa** trên Windows/Linux theo lệnh trong [results/verification/coverage/README.md](results/verification/coverage/README.md).

Các workflow GitHub Actions gồm [`test.yaml`](.github/workflows/test.yaml) (cocotb RTL), [`rtl.yaml`](.github/workflows/rtl.yaml) (chạy thủ công `workflow_dispatch`) và [`layout.yaml`](.github/workflows/layout.yaml) (chạy thủ công `workflow_dispatch`).

## Layout sau đi dây

[![Layout SPI–APB–UART sau đi dây](layout/render/tt_um_hust_apb_uart.png)](layout/gds/tt_um_hust_apb_uart.gds)

[Thông tin chân Tiny Tapeout](info.yaml) · [Tài liệu Tiny Tapeout](docs/info.md) · [Mã kiểm tra SHA-256](SHA256SUMS)
