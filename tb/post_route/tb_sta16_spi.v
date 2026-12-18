 `timescale 1ns/1ps
module tb_sta16_spi;
 reg clk, rst_n, cs_n, sclk, mosi;
 wire [7:0] y, io, oe;
 integer errors;
 // Đưa RX, CTS và ba tín hiệu SPI vào đúng chân của wrapper STA_16.
 tt_um_hust_apb_uart dut(.clk(clk),.rst_n(rst_n),.ena(1'b1),
 .ui_in({3'b0,mosi,sclk,cs_n,2'b11}),.uo_out(y),.uio_in(8'b0),.uio_out(io),.uio_oe(oe));
 always #20 clk=~clk;
 // Truyền 56 bit ở 2,5 MHz và lấy mẫu MISO tại cạnh lên để kiểm tra dữ liệu đọc và cờ lỗi.
 task spi;
 input [7:0] cmd;
 input [31:0] data, expected;
 reg [55:0] req, resp;
 integer i;
 begin
  req={cmd,8'h00,data,8'h00};
  cs_n=0;
  for(i=55;i>=0;i=i-1) begin
   mosi=req[i]; #200; sclk=1; resp[i]=y[2]; #200; sclk=0;
  end
  #160; cs_n=1; #400;
  $display("SPI cmd=%h data=%h status=%b",cmd,resp[39:8],resp[1:0]);
  if(resp[1:0]!==2'b00 || (!cmd[7] && resp[39:8]!==expected)) errors=errors+1;
 end
 endtask
 initial begin
  // Giữ reset 5 chu kỳ và kiểm tra TX, RTS_N, IRQ trong và sau reset.
  clk=0; rst_n=0; cs_n=1; sclk=0; mosi=0; errors=0;
  repeat(5) begin @(negedge clk); if({y[0],y[1],y[6]}!==3'b110) errors=errors+1; end
  rst_n=1; repeat(5) @(negedge clk);
  if({y[0],y[1],y[6]}!==3'b100) errors=errors+1;
  $display("RESET errors=%0d",errors);
  // Đọc BAUD mặc định rồi ghi và đọc lại CFG qua SPI.
  spi(8'h05,0,32'h900D);
  spi(8'h82,3,0);
  spi(8'h02,0,3);
  $display("STA16_SPI errors=%0d",errors);
  $finish;
 end
endmodule
