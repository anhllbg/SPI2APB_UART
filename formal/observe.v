// Giữ presetn ở mức 0 trong chu kỳ đầu, sau đó để đầu vào tự do.
module check_uart (
 input wire pclk, presetn, psel, penable, pwrite,
 input wire [11:0] paddr, input wire [3:0] pstrb, input wire [31:0] pwdata,
 output wire pready, pslverr, output wire [31:0] prdata,
 input wire rx, cts_n, output wire tx, rts_n, irq, output wire [5:0] state_code, output wire valid_code
);
 reg started = 1'b0;
 always @(posedge pclk) started <= 1'b1;
 // Đối chiếu trạng thái TX theo bảng ánh xạ FSM từ log Yosys G4.
`ifdef GOLD_RTL
 wire [2:0] binary_state;
 assign state_code = {binary_state==3, binary_state==5, binary_state==1,
                      binary_state==2, binary_state==4, binary_state==0};
 assign valid_code = 1'b1;
`else
 wire [5:0] mapped_state;
 assign state_code = mapped_state;
 // Kiểm tra one-hot như một kết quả cần chứng minh, không ép trạng thái.
 assign valid_code = (mapped_state != 0) && ((mapped_state & (mapped_state-6'd1)) == 0);
`endif
 apb_uart dut (
`ifdef GOLD_RTL
 .observed_state(binary_state),
`else
 .observed_state(mapped_state),
`endif
 .pclk(pclk),.presetn(started && presetn),.psel(psel),.penable(penable),
 .pwrite(pwrite),.paddr(paddr),.pstrb(pstrb),.pwdata(pwdata),.pready(pready),
 .pslverr(pslverr),.prdata(prdata),.rx(rx),.cts_n(cts_n),.tx(tx),.rts_n(rts_n),.irq(irq));
endmodule
