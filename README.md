# SPI2APB_UART

Repository **private** hợp nhất cho thiết kế **APB–UART có cầu SPI (`tt_um_hust_apb_uart`)** hướng tới Tiny Tapeout (SKY130A), gồm mã nguồn RTL/build, kiểm thử tích hợp cocotb, flow vật lý LibreLane + ECO và bộ sơ đồ kiến trúc/dataflow.

## Nguồn lịch sử hợp nhất

Nhánh `main` của repository này hợp nhất không mất lịch sử từ hai nguồn:
- Nhập ban đầu private (`SPI2APB_UART`): commit `c14f8136f11e3e313ecbe8df27ccc1f8ee91119b`.
- Nguồn Tiny Tapeout thượng nguồn (`tinytapeout/main`, `https://github.com/anhllbg/apb-uart-tinytapeout.git`): commit `5c5f0f54daf9dbe28ed9cf5e3a26c7c07ac744e8` (67 commit).

## Cấu trúc mã nguồn và nguyên tắc một cây build duy nhất

- [`src/`](src/): **cây triển khai chính (canonical)** dùng cho build Tiny Tapeout, mô phỏng RTL/GL và flow vật lý, được khai báo trong [`info.yaml`](info.yaml) và [`test/Makefile`](test/Makefile) (top module `tt_um_hust_apb_uart`, gồm đúng 11 file Verilog dự án; `src/project.v` là file mẫu thừa từ template, không nằm trong danh sách build).
- [`rtl/`](rtl/): **bản chụp RTL tham chiếu cho đợt rà soát sơ đồ**, giữ nguyên không chỉnh sửa. Toàn bộ 11/11 file trong `rtl/` có nội dung UTF-8 sau chuẩn hóa dòng mới (CRLF/LF và BOM) khớp tuyệt đối với 11 file dự án trong `src/` và khớp [`flow/rtl_hashes.json`](flow/rtl_hashes.json) (chỉ khác SHA256 thô do ký tự xuống dòng). Không trộn lẫn `src/` và `rtl/` trong cùng một danh sách build.

## Tài liệu, kiểm thử và flow vật lý

- [Tài liệu dự án và bảng chân Tiny Tapeout](docs/info.md)
- [Kiểm thử tích hợp RTL / functional gate-level bằng cocotb](test/README.md) (`test/Makefile`, `test/test.py`, `test/tb.v`)
- [Hướng dẫn build layout LibreLane 3.0.14 + ECO và STA 9 corner](flow/README.md) (`flow/run.sh`, `flow/check_results.py`, `flow/tests/`)
- Báo cáo PPA/STA lịch sử nhập từ nhánh Tiny Tapeout: [`flow/PPA_RESULTS.md`](flow/PPA_RESULTS.md), [`flow/PROGRESS.md`](flow/PROGRESS.md). Các số liệu này là **bằng chứng bản chụp lịch sử** của lần chạy trước, không phải kết quả tổng hợp, layout hay STA mới của đợt hợp nhất Git này.

## Sơ đồ kiến trúc, dataflow và đối chiếu

- [Sơ đồ draw.io chính](diagrams/functional_dataflow/APB_UART_FUNCTIONAL_DATAFLOW.drawio): 11 trang module, mở và chỉnh sửa trực tiếp bằng Draw.io Integration trong VS Code hoặc diagrams.net.
- [Ảnh xem trước](diagrams/functional_dataflow/previews/) và [hướng dẫn sơ đồ](diagrams/functional_dataflow/README.md).
- [24 waveform WaveDrom đo từ RTL](diagrams/functional_dataflow/waveforms/index.html), [mã nguồn và lệnh tái tạo](diagrams/functional_dataflow/waveforms/README.md); FSM dùng màu pastel thống nhất.
- [Đối chiếu specs và RTL](diagrams/architecture_viterbi/DOI_CHIEU_SPECS_VA_RTL.md).

`tt_um_hust_apb_uart` tích hợp `spi2apb` và `apb_uart_core`. Các bản trong `diagrams/architecture_viterbi/` và `diagrams/RTL_FUNCTIONAL_ARCHITECTURE.drawio` là tài liệu tham khảo lịch sử; file trong `diagrams/functional_dataflow/` ở trên là sơ đồ chính.

Đã vẽ lại **11 trang /36 vùng** theo dạng trình bày phần cứng: tên khối tiếng Anh, tách `DATAPATH`/`CONTROL FSM` ở3 module có FSM, giữ11 ID trang và RTL. Hai worker Orca Antigravity Gemini4NeonHigh cùng thực hiện và review chéo; Codex hoàn tất phần sửa/kiểm tra còn lại sau khi Antigravity hết quota, theo yêu cầu người dùng. [Hồ sơ kiểm tra](diagrams/functional_dataflow/VERIFICATION.json) lưu hash, kiểm tra net/geometry, ảnh kiến trúc/trạng thái và waveform và khả năng mở/chỉnh sửa Draw.io.

Kiểm tra sơ đồ không thay thế mô phỏng, formal, synthesis hoặc STA. Chưa có toàn văn Specs 1.2; các điểm E3 `pstrb[0]`, RTS `reset_pending`, MISO theo `cs_sync` và RX lấy mẫu đơn vẫn được ghi rõ theo RTL hiện hành.

## Cấu hình GitHub Actions cho repository private

Để các lần commit cập nhật sơ đồ/tài liệu không tự động kích hoạt flow vật lý nặng hoặc xuất bản GitHub Pages:
- [`.github/workflows/test.yaml`](.github/workflows/test.yaml): giữ nguyên chạy tự động khi `push` và thủ công qua `workflow_dispatch` (mô phỏng chức năng RTL với Icarus Verilog + cocotb).
- [`.github/workflows/gds.yaml`](.github/workflows/gds.yaml) (GDS + precheck + GL test + Pages viewer), [`.github/workflows/docs.yaml`](.github/workflows/docs.yaml) và [`.github/workflows/fpga.yaml`](.github/workflows/fpga.yaml): chỉ kích hoạt thủ công qua **`workflow_dispatch`** (đã bỏ trigger `push`), giữ nguyên toàn bộ cấu hình job, phiên bản công cụ và ràng buộc.
