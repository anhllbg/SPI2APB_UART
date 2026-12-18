# Đường setup có slack nhỏ nhất trước layout

Phân tích trước P&R: SS/100°C/1,60 V, chu kỳ 40 ns. Clock lý tưởng, chưa có SPEF. Nguồn: [setup.rpt](../results/pre_layout/ss/setup.rpt), [netlist](../results/synthesis/wrapper/tt_um_hust_apb_uart.v), [rts_ctrl.v](../src/rts_ctrl.v).

| Nội dung | Kết quả |
|---|---|
| Điểm đầu | `rst_n` |
| Điểm cuối | `uo_out[1]`, đầu ra RTS |
| Khối RTL | `core.u_rts_ctrl`, module `rts_ctrl` |
| Số tầng tổ hợp | 2: `_1064_` → `_1065_` |
| Cell có trễ lớn nhất | `_1064_`, `sky130_fd_sc_hd__or4b_2`, D_N → X: 1,9504 ns |
| Tầng tiếp theo | `_1065_`, `sky130_fd_sc_hd__or2_2`, B → X: 0,9024 ns |
| Arrival | 13,7679 ns |
| Required | 31,7500 ns |
| Slack | +17,9821 ns — MET |

Arrival = input delay 8 + trễ nguồn lái 2,9151 + hai cell 1,9504 + 0,9024 ns. Trễ nguồn lái 2,9151 ns lớn hơn từng cell nhưng không phải một tầng cell trong netlist. Required = 40 − 0,25 − 8 ns.

RTL tạo RTS bằng `!presetn || reset_pending || reset_hold || rx_dis || rx_done`. Wrapper nối `rst_n` vào reset core và `rts_n` ra `uo_out[1]`. Hai cell dưới đây lấy trực tiếp từ netlist của STA_16, thực hiện biểu thức này. FF reset_pending không nằm trên đường input → output đang xét.

```verilog
sky130_fd_sc_hd__or4b_2 _1064_ (
    .A(\core.u_rts_ctrl.rx_dis ),
    .B(\core.u_apb_regs.reset_hold ),
    .C(\core.u_rts_ctrl.reset_pending ),
    .D_N(rst_n),
    .X(_0554_)
  );
sky130_fd_sc_hd__or2_2 _1065_ (
    .A(\core.u_apb_regs.rx_done ),
    .B(_0554_),
    .X(\core.rts_n )
  );
```

Đường này thuộc nhóm clk. không nhầm với đường recovery thuộc nhóm asynchronous.

```text
Startpoint: rst_n (input port clocked by clk)
Endpoint: uo_out[1] (output port clocked by clk)
Path Group: clk
Path Type: max

Fanout       Cap      Slew     Delay      Time   Description
-------------------------------------------------------------------------------------
                    0.1500    0.0000    0.0000   clock clk (rise edge)
                              0.0000    0.0000   clock network delay (ideal)
                              8.0000    8.0000 ^ input external delay
   172    0.5576    3.9335    2.9151   10.9151 ^ rst_n (in)
                    3.9335    0.0000   10.9151 ^ _1064_/D_N (sky130_fd_sc_hd__or4b_2)
     1    0.0013    0.1950    1.9504   12.8655 v _1064_/X (sky130_fd_sc_hd__or4b_2)
                    0.1950    0.0000   12.8655 v _1065_/B (sky130_fd_sc_hd__or2_2)
     1    0.0334    0.2536    0.9024   13.7679 v _1065_/X (sky130_fd_sc_hd__or2_2)
                    0.2536    0.0000   13.7679 v uo_out[1] (out)
                                       13.7679   data arrival time

                    0.1500   40.0000   40.0000   clock clk (rise edge)
                              0.0000   40.0000   clock network delay (ideal)
                             -0.2500   39.7500   clock uncertainty
                              0.0000   39.7500   clock reconvergence pessimism
                             -8.0000   31.7500   output external delay
                                       31.7500   data required time
-------------------------------------------------------------------------------------
                                       31.7500   data required time
                                      -13.7679   data arrival time
-------------------------------------------------------------------------------------
                                       17.9821   slack (MET)
```
