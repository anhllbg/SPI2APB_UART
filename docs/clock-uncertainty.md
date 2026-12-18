# Độ nhạy của slack theo ràng buộc SDC

Giữ nguyên layout, netlist và SPEF của sta_16. [Script chạy thử nghiệm](../flow/sensitivity/run.sh) sao chép [SDC gốc](../layout/sdc/tt_um_hust_apb_uart.sdc) vào `build/sensitivity/<scenario>/`. Kịch bản baseline giữ nguyên SDC. Hai kịch bản còn lại lần lượt bổ sung một lệnh thay đổi setup hoặc hold uncertainty. Đơn vị trong bảng là ns. ΔWS bằng WS thử nghiệm trừ WS gốc cùng corner.

| Corner | Uncertainty | Setup WS | Δ setup | Hold WS | Δ hold |
|---|---|---:|---:|---:|---:|
| ss_max | [Gốc 0,25](../results/sensitivity/baseline/ss_max/summary.txt) | 16.629532 | +0.000000 | 0.762463 | +0.000000 |
| ss_max | [Setup 1,00](../results/sensitivity/setup_uncertainty_1ns/ss_max/summary.txt) | 15.879533 | -0.749999 | 0.762463 | +0.000000 |
| ss_max | [Hold 0,00](../results/sensitivity/hold_uncertainty_0ns/ss_max/summary.txt) | 16.629532 | +0.000000 | 1.012463 | +0.250000 |
| ff_min | [Gốc 0,25](../results/sensitivity/baseline/ff_min/summary.txt) | 21.479253 | +0.000000 | 0.056290 | +0.000000 |
| ff_min | [Setup 1,00](../results/sensitivity/setup_uncertainty_1ns/ff_min/summary.txt) | 20.729254 | -0.749999 | 0.056290 | +0.000000 |
| ff_min | [Hold 0,00](../results/sensitivity/hold_uncertainty_0ns/ff_min/summary.txt) | 21.479253 | +0.000000 | 0.306290 | +0.250000 |
| ff_max | [Gốc 0,25](../results/sensitivity/baseline/ff_max/summary.txt) | 21.450968 | +0.000000 | 0.061038 | +0.000000 |
| ff_max | [Setup 1,00](../results/sensitivity/setup_uncertainty_1ns/ff_max/summary.txt) | 20.700969 | -0.749999 | 0.061038 | +0.000000 |
| ff_max | [Hold 0,00](../results/sensitivity/hold_uncertainty_0ns/ff_max/summary.txt) | 21.450968 | +0.000000 | 0.311038 | +0.250000 |

Tăng setup uncertainty từ 0,25 lên 1 ns làm giảm khoảng 0,75 ns setup slack. Giảm hold uncertainty từ 0,25 về 0 ns làm tăng khoảng 0,25 ns hold slack. Các thay đổi này chỉ dùng để khảo sát. Báo cáo chính lấy số liệu sau đi dây của TinyTapeout.
