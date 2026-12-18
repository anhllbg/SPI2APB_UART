# Kết quả mô phỏng RTL & Code Coverage (Questa 2025.2)

- **Ngày chạy:** 18/12/2026
- **Commit base:** `63fb59f` (`src/` canonical — 11 module RTL, không sửa đổi)
- **Công cụ:** Questa Altera Starter FPGA Edition-64 `vsim` / `vlog` / `vcover` 2025.2 (May 31 2025)
- **Testbench:** `tb/tb_spec.v` (gồm `T01–T15` + `B01`, `+BONUS +SEED=12345`, 10 seed ngẫu nhiên `12345–12354`)
- **Kết quả kiểm thử:** **`TB_SUCCESS` — `582,801` checks, `0` errors**, `426` assumption checks (`0` errors), `15` pending notes (0 lỗi biên dịch, 0 cảnh báo).

## Lệnh tái lập

```powershell
vlib work
vlog -work work +cover=bcesft src/sync_2ff.v src/apb_regs.v src/baud_timing.v src/uart_tx.v src/uart_rx.v src/irq_ctrl.v src/rts_ctrl.v src/apb_uart_core.v src/apb_uart.v src/spi2apb.v src/tt_um_hust_apb_uart.v
vlog -work work +incdir+tb tb/tb_spec.v
vsim -c -work work -coverage -voptargs="+cover=bcesft" +BONUS +SEED=12345 tb_spec -do "coverage save -onexit cov.ucdb; run -all; quit -f"
vcover report -summary -code bcesft -du=apb_regs -du=apb_uart -du=apb_uart_core -du=baud_timing -du=irq_ctrl -du=rts_ctrl -du=spi2apb -du=sync_2ff -du=tt_um_hust_apb_uart -du=uart_rx -du=uart_tx cov.ucdb -output coverage_rtl_summary.txt
vcover report -details -code bcesft -du=apb_regs -du=apb_uart -du=apb_uart_core -du=baud_timing -du=irq_ctrl -du=rts_ctrl -du=spi2apb -du=sync_2ff -du=tt_um_hust_apb_uart -du=uart_rx -du=uart_tx cov.ucdb -output coverage_rtl_details.txt
```

## Tổng hợp Code Coverage (chỉ tính 11 module RTL trong `src/`)

**Total Coverage By Design Unit (filtered view): `95.15%`**

| Hạng mục | Bins | Hits | Misses | Tỷ lệ | Ghi chú các mục chưa chạm |
| --- | ---: | ---: | ---: | ---: | --- |
| **Statements** | 226 | 224 | 2 | **99.12%** | 2 nhánh phòng thủ `default:` (trạng thái bất hợp lệ) ở `uart_tx` và `uart_rx` |
| **Branches** | 131 | 129 | 2 | **98.47%** | 2 nhánh `default:` ở `uart_tx` và `uart_rx` |
| **Conditions** | 48 | 48 | 0 | **100.00%** | Đạt tuyệt đối |
| **Expressions** | 87 | 86 | 1 | **98.85%** | 1 nhánh ở `apb_regs` |
| **FSM States** | 14 | 14 | 0 | **100.00%** | Đủ 3 state `spi2apb` + 6 state `uart_tx` + 5 state `uart_rx` |
| **FSM Transitions** | 25 | 23 | 2 | **92.00%** | 2 chuyển trạng thái chờ/override của `spi2apb` (trong tích hợp `pready` luôn = 1) |
| **Toggles** | 1146 | 890 | 256 | **77.66%** | Các chân cố định/không dùng (`uio_out=0`, `uio_oe=0`, `uo_out[7]=0`, `pready=1`, bit cao `prdata`/`paddr`) |

## Danh sách file trong thư mục này
- `tb_spec_T01-T15_B01_seed12345.log`: Log chạy đầy đủ 16 nhóm test (`T01–T15 + B01`)
- `compile_rtl.log`, `compile_tb.log`: Log biên dịch `src/` và `tb/` (0 errors, 0 warnings)
- `coverage_rtl_summary.txt`: Báo cáo tổng hợp code coverage riêng 11 module RTL
- `coverage_rtl_details.txt`: Báo cáo chi tiết từng dòng/nhánh/FSM/toggle của 11 module RTL
- [Tải báo cáo HTML tương tác](coverage_html.zip). Giải nén toàn bộ tệp rồi mở `coverage_html/index.html` trong trình duyệt.
