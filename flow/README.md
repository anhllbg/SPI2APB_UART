# Chạy flow APB–UART có ECO

Flow này build mới từ 11 file RTL trong `info.yaml`. Không lấy ODB hoặc netlist từ run cũ.

## Môi trường đã khóa

- LibreLane 3.0.14; image gốc được khóa bằng digest trong `Dockerfile`.
- tt-support-tools: `53ac72e47ea11d042505263ca35e0a7683d12a86`.
- SKY130A, thư viện `sky130_fd_sc_hd`; baseline dùng PDK `8afc8346a57fe1ab7934ba5a6056ea8b43078e71`.
- Clock 40 ns (25 MHz), max transition 0.75 ns, max capacitance 0.2 pF, max fanout 10.
- 9 corner: min/nom/max RC kết hợp TT/SS/FF trong `src/config.json`.

## Chạy trên Ubuntu/WSL

Tại thư mục gốc repo, kích hoạt môi trường Python có LibreLane 3.0.14,
các dependency của `tt/requirements.txt`, Icarus và cocotb. Docker phải đang chạy.

```bash
source ~/venvs/tt-uart/bin/activate
export PDK_ROOT="$HOME/.ciel"
bash flow/run.sh
```

Có thể truyền tên run riêng: `bash flow/run.sh uart_eco_check_01`.
Script từ chối ghi đè run đã tồn tại. Kết quả nằm trong `runs/<tên-run>/`:

- `final/`: GDS, LEF, netlist, ODB, SDC, SPEF và metrics.
- `verified_physical.json`: kết quả kiểm tra vật lý/STA.
- `gl_test/`: bộ test, đúng netlist cuối, log, XML, waveform và hash đầu vào.
- `verified_with_gl.json`: kết quả sau kiểm tra vật lý và GL.

## Chuỗi ECO

Sau `OpenROAD.ResizerTimingPostCTS`, flow chạy lần lượt:

1. `UART.BufferResize`: 15 buffer `buf_1` thành `buf_2`.
2. `UART.LogicResize`: `_0877_` thành `a311oi_4`, `_0706_` thành `nor2_4`.
3. `UART.ClockSplit`: thêm hai `clkbuf_8`; root có 2 tải, mỗi nhánh có 8 tải.
4. `UART.PowerAreaSizing`: giảm drive của 51 cell CTS theo `eco/power_area_profile.tcl`,
   giữ nguyên kết nối và kiểm tra placement. Các buffer sửa hold trên đường dữ liệu được giữ nguyên.
   Global/detailed routing và trích ký sinh chạy sau sizing; STA kiểm tra lại cả 9 corner.
   Cấu hình được chọn dùng 49 `clkbuf_1` và hai `clkbuf_2` trên cây CTS.

Mỗi bước đọc ODB/SDC của bước trước, kiểm tra cell/kết nối, legalize placement
và xuất các view tương ứng. Sau detailed routing, `Odb.InsertECOBuffers`
chèn `buf_4` tại `_0713_/Y`, `_0864_/Y` và `_0944_/Y`, rồi detailed routing chạy lại.
Buffer thứ ba sửa slew của net dữ liệu sát giới hạn sau khi routing thay đổi do sizing.
Các kiểm tra cuối sử dụng ký sinh được trích lại sau routing.

`librelane_plugin_uart.py` và Tcl được đóng gói vào image dẫn xuất ngay trong repo.
Workflow GitHub build image đó trước khi gọi action TinyTapeout chuẩn, thông qua
`LIBRELANE_IMAGE_OVERRIDE`; các job precheck, GL và viewer vẫn dùng chuẩn TinyTapeout.

## Khi thay RTL

Các target ECO phụ thuộc snapshot netlist đã phân tích. `rtl_hashes.json` kiểm tra
nội dung 11 file nguồn sau khi chuẩn hóa CRLF/LF. Thay đổi nội dung hoặc danh sách
nguồn sẽ dừng flow để yêu cầu phân tích lại target; không chỉ cập nhật hash để bỏ qua.

## Tiêu chí đạt

`check_results.py` yêu cầu đủ báo cáo của 9 corner, đúng các giới hạn nêu trên,
mọi checker corner bật `*`, không thiếu số liệu, và:

- Slew/capacitance/fanout/setup/hold violations bằng 0; slack hữu hạn và không âm.
- Magic DRC, KLayout DRC, LVS và routing antenna bằng 0.
- Có các view cuối và ba test hiện có đều PASS, không ERROR/FAIL/SKIP.

```bash
python flow/check_results.py runs/<tên-run> --gl-results runs/<tên-run>/gl_test/results.xml
python -m unittest discover -s flow/tests -v
```

GL dùng `FUNCTIONAL` và `UNIT_DELAY=#1`, không annotate SDF. Nó xác nhận các tình
huống trong ba test hiện có; STA là kiểm tra timing riêng trên 9 corner.
Các kết quả này không thay thế toàn bộ yêu cầu signoff chế tạo của shuttle/foundry.
