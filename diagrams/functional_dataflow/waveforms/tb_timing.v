`timescale 1ns/1ps
module tb;
  reg clk=0;
  always #5 clk=~clk;
  reg rst=1;
  task step(input integer n); repeat(n) begin @(negedge clk); #1; end endtask
  // Packed text arguments keep the same markers in Verilog-2005.
  task mark(input [8*64-1:0] s); $display("MARK %0s %0t",s,$time); endtask
  task check(input reg ok,input [8*128-1:0] what);
    if(ok!==1'b1) $fatal(1,"CHECK FAILED: %0s",what);
  endtask

  reg din=1;
  sync_2ff u_sync(.pclk(clk),.presetn(rst),.din(din),.dout());
  reg b_soft=0,b_write=0; reg [15:0] baud=16'h8003;
  baud_timing u_baud(.pclk(clk),.presetn(rst),.soft_reset(b_soft),.write_baud(b_write),.baud(baud),.tick());
  reg tx_soft=0,tx_tick=0,start_tx=0,cts=1;
  reg [7:0] txdata=8'ha5; reg [6:0] txcfg=7'h1f;
  uart_tx u_tx(clk,rst,tx_soft,tx_tick,start_tx,cts,txdata,txcfg,,);
  reg rx_soft=0,rx_tick=0,rx=1,write_cfg=0,write_baud=0;
  reg [6:0] rxcfg=7'h1f;
  uart_rx u_rx(.pclk(clk),.presetn(rst),.soft_reset(rx_soft),.tick(rx_tick),.rx_sync(rx),
    .write_cfg(write_cfg),.write_baud(write_baud),.cfg(rxcfg),.rx_busy(),.rx_complete(),
    .rx_shift(),.rx_parity_bad(),.rx_frame_bad());
  reg i_soft=0; reg [2:0] ier=0;
  reg tx_done=0,rx_done=0,parity_err=0,frame_err=0,overrun=0;
  irq_ctrl u_irq(clk,rst,i_soft,ier,tx_done,rx_done,parity_err,frame_err,overrun,);
  reg reset_hold=0,rx_dis=0,rts_rx_done=0;
  rts_ctrl u_rts(clk,rst,reset_hold,rx_dis,rts_rx_done,);

  reg r_sel=0,r_enable=0,r_write=0; reg [11:0] r_addr=0;
  reg [3:0] r_strb=0; reg [31:0] r_data=0;
  reg r_tx_done=1,r_rx_busy=0,r_complete=0;reg [7:0] r_shift=0;
  reg r_parity=0,r_frame=0;
  apb_regs u_regs(.pclk(clk),.presetn(rst),.psel(r_sel),.penable(r_enable),.pwrite(r_write),
    .paddr(r_addr),.pstrb(r_strb),.pwdata(r_data),.pready(),.pslverr(),.prdata(),
    .tx_done(r_tx_done),.rx_busy(r_rx_busy),.rx_complete(r_complete),.rx_shift(r_shift),
    .rx_parity_bad(r_parity),.rx_frame_bad(r_frame),.tx_data(),.cfg(),.baud(),.ier(),
    .rx_done(),.parity_err(),.frame_err(),.overrun(),.soft_reset(),.start_tx(),.write_cfg(),.write_baud(),.reset_hold());
  task reg_write(input [11:0] addr,input [31:0] data,input [3:0] strb);
    begin
      r_addr=addr;r_data=data;r_strb=strb;r_write=1;r_sel=1;r_enable=0;step(1);
      r_enable=1;step(1);r_sel=0;r_enable=0;r_write=0;step(1);
    end
  endtask

  reg c_sel=0,c_enable=0,c_write=0;reg [11:0] c_addr=0;
  reg [3:0] c_strb=0;reg [31:0] c_data=0;reg c_rx=1,c_cts=1;
  apb_uart_core u_core(.pclk(clk),.presetn(rst),.psel(c_sel),.penable(c_enable),.pwrite(c_write),
    .paddr(c_addr),.pstrb(c_strb),.pwdata(c_data),.pready(),.pslverr(),.prdata(),
    .rx(c_rx),.cts_n(c_cts),.tx(),.rts_n(),.irq(),.tx_done(),.rx_done(),.parity_err());
  apb_uart u_wrap(.pclk(clk),.presetn(rst),.psel(c_sel),.penable(c_enable),.pwrite(c_write),
    .paddr(c_addr),.pstrb(c_strb),.pwdata(c_data),.pready(),.pslverr(),.prdata(),
    .rx(c_rx),.cts_n(c_cts),.tx(),.rts_n(),.irq());
  task core_write(input [11:0] addr,input [31:0] data);
    begin
      c_addr=addr;c_data=data;c_strb=4'hf;c_write=1;c_sel=1;c_enable=0;step(1);
      c_enable=1;step(1);c_sel=0;c_enable=0;c_write=0;step(1);
    end
  endtask
  reg cs=1,sclk=0,mosi=0;reg ready=1,slverr=0;reg [31:0] prdata=32'h0000900d;
  spi2apb u_spi(.pclk(clk),.presetn(rst),.spi_cs_n(cs),.spi_sclk(sclk),.spi_mosi(mosi),
    .spi_miso(),.psel(),.penable(),.pwrite(),.paddr(),.pstrb(),.pwdata(),.prdata(prdata),.pready(ready),.pslverr(slverr));
  reg tt_rx=1; reg [31:0] readback; reg [1:0] status;
  wire [7:0] ui={3'b0,mosi,sclk,cs,1'b0,tt_rx};
  tt_um_hust_apb_uart u_tt(.ui_in(ui),.uo_out(),.uio_in(8'b0),.uio_out(),.uio_oe(),.ena(1'b1),.clk(clk),.rst_n(rst));
  task spi_frame(input [7:0] cmd,input [31:0] data,input [8*32-1:0] label);
    reg [55:0] request; integer i;
    begin
      mark(label); request={cmd,8'h00,data,8'h00};cs=0;sclk=0;step(4);
      for(i=55;i>=0;i=i-1) begin
        mosi=request[i];step(4);
        if(i==48) mark({label,"_cmd7"});
        if(i==8) mark({label,"_data47"});
        if(i==2) mark({label,"_status54"});
        if(i<=39 && i>=8) readback[i-8]=u_tt.uo_out[2];
        if(i<=1) status[i]=u_spi.spi_miso;
        sclk=1;step(4);sclk=0;
        if(i==48 && !cmd[7] && !cmd[6:4]) begin
          step(2); ready=1;step(2);
        end
      end
      step(4);check(status=={u_spi.cmd_error,u_spi.apb_error},"SPI status bits 54 and 55");
      check(u_spi.bit_count==56,"SPI 56-bit saturation");
      sclk=1;step(4);sclk=0;step(4);
      check(u_spi.bit_count==56,"SPI ignores extra bits");
      cs=1;step(5);check(u_spi.spi_miso==0,"synchronized CS masks MISO");
    end
  endtask

  task core_rx_frame(input reg bad_parity, bad_first, bad_last);
    integer j;
    begin
      c_rx=0;step(16);
      for(j=0;j<8;j=j+1) begin c_rx=(8'ha5>>j)&1;step(16);end
      c_rx=bad_parity;step(16);c_rx=!bad_first;step(16);c_rx=!bad_last;step(16);
      c_rx=1;step(5);
      check(u_core.rx_done && u_core.u_apb_regs.rx_data==8'ha5,"RXDATA stored A5");
      check(u_core.parity_err==bad_parity && u_core.frame_err==(bad_first||bad_last),"RX error flags at final STOP");
      c_addr=4;c_write=0;c_strb=0;c_sel=1;c_enable=0;step(1);c_enable=1;
      #1;check(u_core.prdata==32'ha5,"APB reads A5");step(1);c_sel=0;c_enable=0;step(3);
      check(!u_core.rx_done && !u_core.frame_err && !u_core.parity_err && !u_core.rts_n,"read clears flags");
    end
  endtask
  integer bitno;
  initial begin
    $timeformat(-9,0,"",1);
    $dumpfile("timing.vcd");$dumpvars(0,tb);
    mark("reset");#1;rst=0;#1;
    check(u_sync.dout==1 && u_tx.tx==1 && u_baud.baud_count==0,"asynchronous reset before first pclk");
    step(3);rst=1;step(3);
    check(u_sync.dout==1 && u_rts.rts_n==0,"reset/recovery defaults");
    mark("sync");din=0;step(3);check(u_sync.dout==0,"2FF propagation");din=1;step(3);
    mark("rts");rts_rx_done=1;step(2);rts_rx_done=0;rx_dis=1;step(2);rx_dis=0;reset_hold=1;step(2);reset_hold=0;step(2);
    mark("irq");tx_done=1;step(2);ier=1;step(2);check(u_irq.irq==1,"IRQ mask enabled");i_soft=1;step(1);check(u_irq.irq==0,"IRQ soft reset priority");i_soft=0;ier=4;tx_done=0;frame_err=1;step(2);frame_err=0;step(2);
    mark("baud");b_write=1;step(1);b_write=0;step(14);b_soft=1;step(1);check(u_baud.baud_count==0 && u_baud.baud_acc==0,"baud reset");b_soft=0;step(3);
    mark("regs_write");reg_write(12'h008,32'h03,4'h1);check(u_regs.cfg==3,"CFG write");
    mark("regs_receive");r_shift=8'h3c;r_complete=1;step(1);r_complete=0;step(1);
    r_shift=8'h55;r_complete=1;step(1);check(u_regs.rx_data==8'h3c && u_regs.overrun,"overrun holds old byte");r_complete=0;step(1);
    r_sel=1;r_enable=0;r_write=0;r_addr=4;step(1);
    r_enable=1;r_complete=1;r_shift=8'ha5;step(1);
    check(u_regs.rx_data==8'ha5 && u_regs.rx_done && !u_regs.overrun,"read/receive simultaneous replaces byte");
    r_complete=0;r_enable=0;r_sel=0;step(2);
    mark("regs_soft");reg_write(12'h00c,32'h100,4'h2);check(u_regs.cfg==0 && u_regs.rx_done==0,"register soft reset");
    mark("core_config");core_write(12'h014,1);core_write(12'h008,3);core_write(0,32'ha5);
    mark("core_start");core_write(12'h00c,1);step(3);c_cts=0;step(5);
    check(u_core.u_uart_tx.tx_state==2 && u_wrap.core.u_uart_tx.tx_state==2,"core/wrapper CTS and TX launch");
    mark("tx_launch");start_tx=1;step(1);start_tx=0;step(2);tx_tick=1;step(2);cts=0;step(1);
    check(u_tx.tx_state==2 && u_tx.tx==0,"TX start");mark("tx_frame");step(14);mark("tx_boundary");step(4);step(174);
    check(u_tx.tx_done && u_tx.tx,"TX parity and two stops complete");mark("tx_end");step(3);
    mark("rx_false");rx_tick=1;rx=0;step(2);rx=1;step(10);check(u_rx.rx_state==0,"RX false start rejected");
    mark("rx_frame");rx=0;step(16);
    for(bitno=0;bitno<8;bitno=bitno+1) begin rx=(8'ha5>>bitno)&1;step(16);end
    rx=0;step(16);rx=1;step(32);
    check(u_rx.rx_shift==8'ha5 && !u_rx.rx_parity_bad && !u_rx.rx_frame_bad && u_rx.rx_state==0,"RX even parity/two stops");
    mark("rx_end");step(3);
    mark("rx_abort");rx=0;step(2);rx_tick=0;write_cfg=1;step(1);check(u_rx.rx_state==0,"RX abort independent of tick");write_cfg=0;rx=1;step(3);
    ready=0;slverr=1;spi_frame(8'h05,0,"spi_read");slverr=0;
    spi_frame(8'h82,3,"spi_write");check(u_spi.pwdata==3 && u_tt.core.cfg==3,"SPI write -> APB CFG on Tiny Tapeout");
    spi_frame(8'h10,0,"spi_error");
    check(u_tt.uio_out==0 && u_tt.uio_oe==0 && u_tt.uo_out[7]==0,"Tiny Tapeout fixed outputs");
    mark("last_cs");
    check(status==2'b10,"bad command reports bit 54");
    spi_frame(8'h85,1,"set_baud");
    spi_frame(8'h80,32'h53,"payload");
    check(u_tt.core.tx_data==8'h53,"TXDATA=53");
    spi_frame(8'h83,1,"send");
    step(150);check(u_tt.core.tx_done,"integrated TX finished");
    mark("incoming");tt_rx=0;step(16);
    for(bitno=0;bitno<8;bitno=bitno+1) begin tt_rx=(8'h53>>bitno)&1;step(16);end
    tt_rx=1;step(24);check(u_tt.core.rx_done && u_tt.core.u_apb_regs.rx_data==8'h53,"top RXDATA");
    spi_frame(8'h01,0,"read_ok");
    check(readback==32'h53 && !u_tt.core.rx_done,"RXDATA read through MISO and clear");
    core_write(8,32'h1f);core_write(24,6);
    mark("good_rx");core_rx_frame(0,0,0);
    mark("bad_rx");core_rx_frame(1,1,0);
    mark("last_rx");core_rx_frame(0,0,1);
    rx_tick=1;rx=1;step(3);mark("start_reject");rx=0;step(2);rx=1;step(9);
    check(u_rx.rx_state==0,"false start");
    rx=0;step(2);rx_tick=0;write_baud=1;step(1);
    check(u_rx.rx_state==0,"BAUD abort without tick");write_baud=0;rx=1;step(3);
    mark("baud_one");baud=1;b_write=1;step(1);b_write=0;repeat(5) begin step(1);check(u_baud.tick,"every cycle tick");end
    mark("bad_write");r_tx_done=0;reg_write(0,32'h55,1);r_tx_done=1;reg_write(20,0,3);
    check(u_regs.tx_data==0 && u_regs.baud[11:0]!=0,"illegal writes blocked");
    mark("tx_break");txdata=8'h52;start_tx=1;step(1);start_tx=0;step(15);cts=1;step(4);
    check(u_tx.tx_state==3,"CTS rise does not abort active TX");tx_soft=1;step(1);
    check(u_tx.tx_done && u_tx.tx,"soft reset returns TX to idle");tx_soft=0;step(4);
    mark("irq_both");ier=0;rx_done=1;step(2);ier=2;step(2);ier=6;frame_err=1;step(2);
    rx_done=0;step(1);check(u_irq.irq,"remaining IRQ source");i_soft=1;step(1);
    check(!u_irq.irq,"IRQ soft reset");i_soft=0;frame_err=0;step(3);
    mark("done");$display("TIMING_SCENARIOS_PASS");$finish;
  end
  initial begin #1000000;$fatal(1,"timing test timeout");end
endmodule
