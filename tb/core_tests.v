// Kích reset tại từng phần của khung 8E2 rồi thử lại cả hai hướng ở 5N1.
task automatic reset_cases(input integer code);
    integer part,side,c;
    begin
        for(side=0;side<2;side = side + 1) for(part=-2;part<12;part = part + 1) begin
            reset_core;
            c=(part==-2)?cycles(2400):217;
            configure(8,2,2,c); write_apb(IER,7, 15, 0); write_apb(TXDATA,'ha5, 15, 0);
            if(part==-2) begin
                send_frame(8,2,2,'h31,40.0*c, 0, 3, 0);
                send_frame(8,2,2,'h62,40.0*c, 0, 3, 0);
                expect_reg(STAT,'h82,'h82);
            end
            if(part==-1) begin cts=1; repeat(4) @(posedge clk); write_apb(CTRL,1, 15, 0); end
            fork : source
                begin
                    if(part>=0 && side==1) send_frame(8,2,2,'h55,8680, 0, 3, 0);
                    else if(part>=0) write_apb(CTRL,1, 15, 0);
                end
                begin
                    if(part>=0) begin
                        if(side==0) begin
                            fork : timeout_tx
                                begin @(negedge tx); disable timeout_tx; end
                                begin #20000; check("reset test missing start",0,1);  disable timeout_tx; end
                            join
                        end
                        #(8680.0*(part+0.4));
                    end
                    if(code==RESET_HARD) begin
                        @(negedge clk); #3; rst=0; #1;
                        check("async outputs",{tx,rts,ready,irq,err},28);
                        repeat(2) @(negedge clk); rst=1;
                        // Nhả rst giữa hai cạnh lên; RTS phải giữ 1 tới mẫu trước cập nhật cạnh đầu.
                        #1; check("hard-reset RTS before first edge",rts,1);
                        @(posedge clk);
                        check("hard-reset outputs at first edge",{tx,rts,irq},6);
                        // Lấy mẫu sau NBA của cạnh đầu; RX bật và đệm trống thì RTS về 0.
                        #1; check("hard-reset RTS after first update",rts,0);
                    end else begin
                        write_apb(CTRL,(side==0)?'h101:'h100, 15, 0);
                        check("soft reset TX",tx,1);
                        assume_check("D1 RTS C0",rts,1);
                        @(posedge clk); #1; assume_check("D1 RTS C1",rts,0);
                    end
                    disable source;
                end
            join
            rx=1; cts=0;
            // Đọc STAT trước RXDATA để phát hiện cờ còn sót sau reset.
            if(code==RESET_SOFT) @(posedge clk);
            defaults;
            write_apb(TXDATA,7, 15, 0); fire_frame(5,0,1,7,217);
            send_frame(5,0,1,9,8680, 0, 3, 0); consume(9); samples = samples + 1;
        end
        if(code==RESET_SOFT)
            pending_note("D1 soft-reset RTS timing and C0 clock origin await official confirmation");
    end
endtask

// Quét địa chỉ, byte ghi và trạng thái bận để kiểm E1 đến E5.
task automatic apb_cases(input integer code);
    integer a,j,k,l,pattern,old,merged,mask,regmask,slot;
    reg [31:0] val; reg bad;
    begin
        configure(8,0,1,217);
        case(code)
        // Đọc/ghi liên tiếp và đổi bus khi sel=0 để dò tác dụng phụ APB.
        APB_PHASE: begin
            write_apb(TXDATA,17, 15, 0); write_apb(TXDATA,34, 15, 0); expect_reg(TXDATA,34, 32'hffffffff);
            send_frame(8,0,1,'ha5,8680, 0, 3, 0); expect_reg(STAT,2,2);
            addr=RXDATA; enable=1; wr=0; repeat(3) @(negedge clk);
            addr=CTRL; wr=1; wd='h101; strobe=15; repeat(3) @(negedge clk);
            enable=0; expect_reg(CTRL,0, 32'hffffffff); expect_reg(STAT,2,2);
            consume('ha5); fire_frame(8,0,1,34,217);
            write_apb('hfff,1,15,1); expect_reg(TXDATA,34, 32'hffffffff);
            $display("UNMEASURED T02 exact internal commit edge through APB");
        end
        // Ghép các byte được chọn với giá trị cũ để tạo dữ liệu đọc lại mong đợi.
        APB_STROBE: begin
            for(slot=0;slot<4;slot = slot + 1) begin
                case(slot)
                    0: begin a=TXDATA;regmask=255;end
                    1: begin a=CFG;regmask=127;end
                    2: begin a=BAUD;regmask=65535;end
                    3: begin a=IER;regmask=7;end
                endcase
                for(k=0;k<66;k = k + 1) for(l=0;l<16;l = l + 1) begin
                    if(k==0) pattern=0; else if(k==1) pattern=-1;
                    else if(k<34) pattern=1<<(k-2); else pattern=~(1<<(k-34));
                    old=(a==BAUD)?'h900d:('h55 & regmask);
                    write_apb(a,old, 15, 0); mask=0;
                    for(j=0;j<4;j = j + 1) if(l[j]) mask=mask|(255<<(8*j));
                    merged=((pattern & mask)|(old & ~mask)) & regmask;
                    bad=(a==BAUD && (merged & 4095)==0);
                    write_apb(a,pattern,l,bad); expect_reg(a,bad?old:merged, 32'hffffffff);
                    if(a==CFG) expect_reg(STAT,(merged>>1),'h30);
                end
            end
            configure(8,0,1,217);write_apb(TXDATA,3, 15, 0);
            write_apb(CTRL,1,2, 0);expect_reg(STAT,1,1);
            write_apb(CTRL,256,1, 0);expect_reg(CFG,3, 32'hffffffff);
            fire_frame(8,0,1,3,217);write_apb(CTRL,256,2, 0);defaults;
        end
        // Quét 12 bit địa chỉ, sau đó thử ghi RXDATA/STAT khi còn ký tự chờ.
        APB_ADDRESS: begin
            for(a=0;a<4096;a = a + 1) begin
                bad=(a>24 || a%4!=0);
                read_apb(a,val,bad);if(bad) check("E1 read",val,0);
                for(l=0;l<=15;l = l + 15)
                    write_apb(a,(a==BAUD)?'h900d:0,l,bad || a==RXDATA || a==STAT);
            end
            configure(8,0,1,217);send_frame(8,0,1,91,8680, 0, 3, 0);
            for(k=0;k<3;k = k + 1) begin
                pattern=(k==0)?0:(k==1)?-1:$random(rng);
                write_apb(STAT,pattern,15,1);write_apb(RXDATA,pattern,15,1);
            end
            consume(91);
        end
        // Tạo bốn trạng thái bận để phân biệt điều kiện E3 của TX và E4 của CFG/BAUD.
        APB_BUSY: begin
            configure(8,2,2,217);
            for(k=0;k<4;k = k + 1) begin
                // Giữ CTS hoặc bắt đầu khung RX/TX để thử các lệnh ngay giữa khung.
                cts=(k==0);repeat(4) @(negedge clk);write_apb(TXDATA,'h55, 15, 0);
                fork
                    begin if(k>=2) send_frame(8,2,2,'h77,8680, 0, 3, 0); end
                    begin
                        if(k==1 || k==3) monitor_tx(8,2,2,'h55,217, 0);
                    end
                    begin
                        if(k!=2) write_apb(CTRL,1, 15, 0);
                        #16000;
                        if(k==2) begin
                            expect_reg(STAT,9,9);write_apb(CFG,31,1,1);write_apb(BAUD,1,1,1);
                            write_apb(TXDATA,23, 15, 0);
                            fire_frame(8,2,2,23,217);
                        end else begin
                            // Quét 16 PSTRB khi TX bận; chỉ báo E3 khi chọn byte 0, TXDATA luôn giữ nguyên.
                            for(l=0;l<16;l = l + 1) begin
                                write_apb(TXDATA,23,l,l[0]);
                                expect_reg(TXDATA,85,32'hffffffff);
                            end
                            write_apb(CTRL,1,1,1);
                        end
                        if(k!=2) begin
                            write_apb(CFG,31,1,1); write_apb(CFG,0,1,1);
                            write_apb(BAUD,'h900d,2,1);write_apb(BAUD,1,1,1);
                            write_apb(CFG,0,8, 0);write_apb(BAUD,0,0, 0);
                            write_apb(IER,3, 15, 0);expect_reg(CFG,31, 32'hffffffff);expect_reg(BAUD,'h900d, 32'hffffffff);
                        end
                        if(k==0) fork monitor_tx(8,2,2,'h55,217, 0); begin #80;cts=0;end join
                    end
                join
                if(k>=2)consume('h77);
            end
        end
        // Ghi từng byte BAUD để kiểm tra div_int sau khi ghép và tốc độ khung kế tiếp.
        BAUD_RECONFIG: begin
            write_apb(BAUD,'hf000,15,1);write_apb(BAUD,0,1,1);expect_reg(BAUD,'h900d, 32'hffffffff);
            write_apb(BAUD,'h0101, 15, 0);write_apb(BAUD,0,1, 0);expect_reg(BAUD,256, 32'hffffffff);
            write_apb(BAUD,0,2,1);expect_reg(BAUD,256, 32'hffffffff);
            write_apb(BAUD,1, 15, 0);expect_reg(BAUD,1, 32'hffffffff);write_apb(BAUD,'hf001, 15, 0);expect_reg(BAUD,'hf001, 32'hffffffff);
            for(k=0;k<2;k = k + 1)begin
                j=k?217:cycles(2400);configure(k?8:5,k?2:0,k?2:1,j);
                write_apb(BAUD,0,15,1);write_apb(TXDATA,17, 15, 0);
                fire_frame(k?8:5,k?2:0,k?2:1,17,j);
                send_frame(k?8:5,k?2:0,k?2:1,17,40.0*j, 0, 3, 0);consume(17);
            end
        end
        endcase
    end
endtask

// Đo chín khoảng đổi mức đầu của 0x55 để so số chu kỳ của từng bit.
task automatic measure(input integer c);
    realtime prev_edge; integer j;
    begin
        configure(8,0,1,c);write_apb(TXDATA,'h55, 15, 0);
        fork : edge_measure
            begin
                @(negedge tx); prev_edge=$realtime;
                for(j=0;j<9;j = j + 1) begin
                    @(tx);check("bit time ns",$rtoi($realtime-prev_edge),40*c);
                    prev_edge=$realtime;
                end
                #(40.0*c+100);disable edge_measure;
            end
            write_apb(CTRL,1, 15, 0);
            begin #(40.0*c*13+1000);check("TX edges timeout",0,1);end
        join
        samples = samples + 1;
    end
endtask
task automatic timing_cases;
    integer j,f,i; real delta;
    begin
        for(j=0;j<7;j = j + 1)begin
            measure(cycles(rates[j]));
            delta=25000000.0/cycles(rates[j])/rates[j]-1;
            check("baud within 1 percent",delta>=-0.01 && delta<=0.01,1);
        end
        for(j=0;j<5;j = j + 1)begin
            case(j) 0:i=1;1:i=2;2:i=13;3:i=651;4:i=4095;endcase
            for(f=0;f<16;f = f + 1) measure(i*16+f);
        end
    end
endtask
