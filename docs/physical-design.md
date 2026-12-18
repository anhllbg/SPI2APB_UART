# STA_16 sau bố trí và đi dây

[GitHub Actions](https://github.com/quan5705/apb-uart-tinytapeout/actions/runs/48927422537) · [6740b92](https://github.com/quan5705/apb-uart-tinytapeout/commit/6740b925ebf005582e7bc75959c16d696bcd29d6) · [Số liệu gốc](../results/post_layout/metrics.json)

Giữ nguyên 11 file RTL của sta_15 T07, clock 40 ns (25 MHz), uncertainty 0,25 ns, SDC cuối và clkbuf_1. Xem [cấu hình](../src/config.json) và [các thử nghiệm](sta16-experiments.md). Điều kiện đạt sau đi dây là setup ≥ 0 và hold ≥ 0,05 ns ở cả 9 corner.

| Chỉ số | sta_15 T07 | sta_16 | Chênh lệch |
|---|---:|---:|---:|
| Setup WS (ns) | 16.617426 | 16.629390 | +0.011964 |
| Hold WS (ns) | 0.026835 | 0.056290 | +0.029455 |
| Diện tích standard cell (µm²) | 11263.3 | 11238.3 | -25.0 |
| Công suất ước tính (mW) | 0.387197 | 0.360342 | -0.026855 |
| Diện tích die (µm²) | 17954.7 | 17954.7 | +0.0 |
| Số buffer sửa timing | 77 | 89 | +12 |

Công suất lấy từ power__total theo mô hình hoạt động của flow, chưa có VCD/SAIF riêng.

| Corner | Setup WS (ns) | Hold WS (ns) | Slew | Cap | Fanout | Công suất (mW) |
|---|---:|---:|---:|---:|---:|---:|
| min_ff_n40C_1v95 | 21.479196 | 0.056290 | 0 | 0 | 0 | 0.352069 |
| min_tt_025C_1v80 | 20.275561 | 0.231827 | 0 | 0 | 0 | 0.300632 |
| min_ss_100C_1v60 | 16.700958 | 0.749215 | 0 | 0 | 0 | 0.239922 |
| nom_ff_n40C_1v95 | 21.464113 | 0.058199 | 0 | 0 | 0 | 0.356065 |
| nom_tt_025C_1v80 | 20.254146 | 0.235009 | 0 | 0 | 0 | 0.303886 |
| nom_ss_100C_1v60 | 16.662753 | 0.754044 | 0 | 0 | 0 | 0.242428 |
| max_ff_n40C_1v95 | 21.450913 | 0.061038 | 0 | 0 | 0 | 0.360342 |
| max_tt_025C_1v80 | 20.235147 | 0.239604 | 0 | 0 | 0 | 0.307370 |
| max_ss_100C_1v60 | 16.629390 | 0.762463 | 0 | 0 | 0 | 0.245107 |

Setup nhỏ nhất ở max_ss_100C_1v60. Hold nhỏ nhất ở min_ff_n40C_1v95. Tần số ước tính tại SS, RC danh định là 42.850 MHz theo công thức 1000/(40 − WS).

Cả 9 corner đạt setup và hold, TNS đều bằng 0. Không có vi phạm slew, điện dung, fanout, DRC cuối tuyến, Magic DRC, KLayout DRC, LVS, antenna, lưới nguồn hay chồng lấn. Lint có 0 lỗi và 0 cảnh báo. Các job GDS, precheck, gl_test và viewer đều đạt.

Flow có cảnh báo công cụ. Có 46 net thiếu thông tin ký sinh trước lọc và 0 sau lọc. 
