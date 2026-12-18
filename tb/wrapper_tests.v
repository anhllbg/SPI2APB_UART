// Truyền MSB trước ở mode 0 và lấy MISO tại cạnh lên. count cho phép nhả CS sớm.
task automatic transfer(input reg [7:0] cmd,input reg [31:0] data,input integer count,
    output reg [55:0] response,input reg [7:0] dummy);
    reg [55:0] bits_out;integer j;
    begin
        bits_out={cmd,dummy,data,8'd0};response=0;
        // Giữ CS cao và CS thấp trước SCLK ít nhất 4 pclk theo điều kiện driver tạm.
        ui[2]=1;ui[3]=0;#160;ui[2]=0;#160;
        for(j=0;j<count;j = j + 1)begin
            ui[4]=(j<56)?bits_out[55-j]:0;
            #(half_spi);ui[3]=1;response={response[54:0],uo[2]};
            #(half_spi);ui[3]=0;
        end
        #160;ui[2]=1;ui[4]=0;#160;
    end
endtask
task automatic spi_write(input integer idx,data,input integer status);
    reg [55:0] response;
    begin
        transfer(128+idx,data,56,response, 0);
        check("write reserved/data",response[55:32],0);
        check("write response",response[31:0],status);
    end
endtask
task automatic spi_read(input integer idx,output reg [31:0] data,input integer status);
    reg [55:0] response;
    begin
        transfer(idx,0,56,response, 0);check("read prefix",response[55:40],0);
        data=response[39:8];check("read status",response[7:0],status);
    end
endtask
task automatic wrapper_reset;
    begin
        ui=8'h05;wrst=0;#160;wrst=1;#200;
    end
endtask
task automatic wrapper_case(input integer code);
    integer j,k,cut,ph;reg[55:0] response;reg[31:0] data;
    begin
        half_spi=500;wrapper_reset;spi_write(2,code==SPI_ERRORS?31:3, 0);
        case(code)
        // Đọc cả bảy thanh ghi qua SPI để kiểm tra giải mã địa chỉ và thứ tự byte.
        SPI_REGISTERS:begin
            for(j=0;j<7;j = j + 1)begin
                spi_read(j,data, 0);
                case(j) 0,1,3,6:check("reset/read",data,0);
                    2:check("CFG",data,3);4:check("STAT",data,1);5:check("BAUD",data,'h900d);
                endcase
            end
            spi_write(5,'h900d, 0);spi_write(6,2, 0);spi_read(6,data, 0);check("IER",data,2);
            spi_write(0,53, 0);spi_read(0,data, 0);check("TXDATA",data,53);
            fork spi_write(3,1, 0);monitor_tx(8,0,1,53,217,1);join
            send_frame(8,0,1,81,8680,0,3,1);spi_read(1,data, 0);check("RXDATA",data,81);
            check("read clears done",uo[4],0);spi_write(3,256, 0);spi_read(2,data, 0);check("reset cfg",data,0);
        end
        // Đổi bit dự phòng của lệnh rồi tạo lỗi APB để phân biệt hai bit trạng thái.
        SPI_ERRORS:begin
            send_frame(8,2,2,19,8680,0,3,1);
            for(j=1;j<=7;j = j + 1)begin transfer((j<<4)|1,0,56,response, 0);
                check("cmd error",response[1],1);check("no read-clear",uo[4],1);
                spi_read(2,data, 0);check("recovery cfg",data,31);
            end
            for(j=7;j<16;j = j + 1)begin spi_read(j,data,1);check("E1 read",data,0);spi_write(j,0,1);end
            spi_write(1,0,1);spi_write(4,0,1);spi_read(1,data, 0);check("retained",data,19);
            ui[1]=1;spi_write(3,1, 0);spi_write(0,7,1);spi_write(3,1,1);spi_write(2,0,1);
            ui[1]=0;#130000;
            fork send_frame(8,2,2,28,8680,0,3,1);spi_write(2,0,1);join
            spi_read(1,data, 0);check("RX during E4",data,28);
            spi_write(5,0,1);spi_read(5,data, 0);check("baud preserved",data,'h900d);
        end
        // Nhả CS trước/sau mốc đọc, ghi để kiểm tra tác dụng APB khi huỷ SPI.
        SPI_ABORT:begin
            spi_write(0,17, 0);
            for(j=0;j<7;j = j + 1)begin
                case(j)0:cut=1;1:cut=7;2:cut=8;3:cut=15;4:cut=16;5:cut=31;6:cut=47;endcase
                transfer(128,34,cut,response, 0);spi_read(0,data, 0);check("early abort",data,17);
            end
            send_frame(8,0,1,71,8680,0,3,1);transfer(1,0,7,response, 0);
            check("before edge 8",uo[4],1);spi_read(1,data, 0);check("old data",data,71);
            send_frame(8,0,1,72,8680,0,3,1);transfer(1,0,9,response, 0);check("after read",uo[4],0);
            transfer(128,34,49,response, 0);spi_read(0,data, 0);check("committed write",data,34);
            cs_boundary_sweep;
        end
        // Đổi pha, tốc độ và chạy SCLK khi CS cao để kiểm tra bỏ chọn.
        SPI_TIMING:begin
            for(j=0;j<3;j = j + 1)for(ph=0;ph<4;ph = ph + 1)begin
                case(j)0:half_spi=2000;1:half_spi=500;2:half_spi=200;endcase
                @(posedge clk);#((ph%2?36:4)+40*(ph/2));
                spi_write(0,31+j+ph, 0);spi_read(0,data, 0);check("speed/phase",data,31+j+ph);
            end
            send_frame(8,0,1,44,8680,0,3,1);
            for(k=0;k<56;k = k + 1)begin ui[4]=k[0];#200;ui[3]=1;#200;ui[3]=0;check("deselected MISO",uo[2],0);end
            spi_read(1,data, 0);check("deselected preserved byte",data,44);
            spi_read(0,data, 0);check("deselected preserved TX",data,36);
            miso_deselect;
        end
        // Tạo sự kiện CTS, RX và lỗi parity để xác định chân uo tương ứng.
        WRAPPER_PINS:begin
            check("OE",oe,0);check("reserved",uo[7],0);
            spi_write(2,31, 0);spi_write(6,4, 0);ui[7:5]=7;
            spi_write(0,51, 0);ui[1]=1;spi_write(3,1, 0);
            check("CTS blocks TX",{uo[3],uo[0]},1);
            fork monitor_tx(8,2,2,51,217,1);begin #100;ui[1]=0;end join
            send_frame(8,2,2,85,8680,1,3,1);
            check("RTS parity IRQ",{uo[1],uo[5],uo[6]},7);
            spi_read(4,data, 0);check("done mirrored",data[1:0],{uo[4],uo[3]});
            ui[7:5]=0;spi_read(1,data, 0);check("cleared parity/IRQ",{uo[5],uo[6]},0);
            check("OE active",oe,0);
        end
        // Reset giữa ba phần của khung SPI và thử lại hai chiều truyền dữ liệu.
        WRAPPER_DATA:begin
            for(j=0;j<4;j = j + 1)begin
                if(j>0)begin
                    case(j)1:cut=3;2:cut=28;3:cut=51;endcase
                    fork : reset_spi
                        transfer(128,123,56,response, 0);
                        begin #(cut*1000);wrst=0;#200;disable reset_spi;end
                    join
                    wrapper_reset;spi_read(4,data, 0);check("first post-reset",data,1);
                end
                spi_write(2,3, 0);spi_write(6,2, 0);spi_write(0,83, 0);
                fork spi_write(3,1, 0);monitor_tx(8,0,1,83,217,1);join
                send_frame(8,0,1,166,8680,0,3,1);check("RX full/IRQ",{uo[4],uo[1],uo[6]},7);
                spi_read(1,data, 0);check("end to end",data,166);check("RX cleared",{uo[4],uo[1],uo[6]},0);
            end
            transfer(2,0,60,response, 0);
            assume_check("D11 extra bits no new command",response,56'h00000000003000);
            spi_read(2,data,0);assume_check("D11 config preserved",data,3);
            transfer(2,0,56,response,255);
            assume_check("D11 B1 ignored",response,56'h00000000000300);
            transfer(2,'hffffffff,56,response,0);
            assume_check("D11 read MOSI ignored",response,56'h00000000000300);
            pending_note("D10 official CS setup/high/hold minimums await confirmation");
            pending_note("D11 extra bits and nonzero dummy checked as RTL/ASSUMPTION");
        end
        endcase
    end
endtask
// Nhả CS lúc MISO thật sự bằng 1 để bộc lộ độ trễ theo CS đã đồng bộ.
task automatic miso_deselect;
    reg [55:0] bits_out;
    integer j,phase;
    reg raw_miso;
    begin
        half_spi=200;spi_write(0,255,0);
        for(phase=4;phase<=36;phase=phase+32)begin
            bits_out=0;ui[2]=1;ui[3]=0;#160;ui[2]=0;#160;
            // Bit 40 của đáp ứng RX/TXDATA 0xFF là bit 1 đầu tiên.
            for(j=0;j<=40;j=j+1)begin
                ui[4]=bits_out[55-j];#200;ui[3]=1;#200;ui[3]=0;
            end
            check("D12 MISO high before deselect",uo[2],1);
            @(negedge clk);#(phase);ui[2]=1;#1;raw_miso=uo[2];
            $display("PENDING %s D12 raw-CS SPEC expected=0 actual=%b phase=%0d",id,raw_miso,phase);
            pending_items=pending_items+1;
            repeat(2)@(posedge clk);#1;
            assume_check("D12 MISO after 2FF",uo[2],0);
            #160;
        end
    end
endtask


// Đưa CS sát cạnh SCLK 8 hoặc 48 tại hai pha pclk rồi ghi kết quả biên riêng.
// Giữ PENDING vì thời gian setup/hold chính thức chưa được quy định.
task automatic cs_boundary_sweep;
    integer target,phase,offset,j;
    reg [55:0] command;
    reg [31:0] value;
    begin
        half_spi=500;
        for(target=8;target<=48;target=target+40)
        for(phase=4;phase<=36;phase=phase+32)
        for(offset=-1;offset<=1;offset=offset+2)begin
            wrapper_reset;spi_write(2,3,0);
            if(target==8)begin
                send_frame(8,0,1,73,8680,0,3,1);
                command={8'h01,8'h00,32'd0,8'h00};
            end else begin
                spi_write(0,17,0);
                command={8'h80,8'h00,32'd34,8'h00};
            end
            @(negedge clk);#(phase);ui[2]=0;#160;
            for(j=0;j<target-1;j=j+1)begin
                ui[4]=command[55-j];#500;ui[3]=1;#500;ui[3]=0;
            end
            ui[4]=command[56-target];
            if(offset<0)begin #499;ui[2]=1;#1;ui[3]=1;end
            else begin #500;ui[3]=1;#1;ui[2]=1;end
            #200;ui[3]=0;#200;
            if(target==8)spi_read(4,value,0);
            else spi_read(0,value,0);
            pending_items=pending_items+1;
            $display("PENDING T14 D10 edge=%0d phase=%0d raw_CS_offset_ns=%0d observed=%h",
                target,phase,offset,value);
        end
    end
endtask


