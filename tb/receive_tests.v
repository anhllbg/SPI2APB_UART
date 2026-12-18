// Gửi khung lỗi rồi đọc STAT trước RXDATA để kiểm tra từng cờ mà không xoá sớm.
task automatic receive_cases(input integer code);
    integer n,p,s,k,v,i;
    reg [31:0] observed;
    begin
        if(code==RX_BUFFER)begin
            assume_reg(RXDATA,0,255);expect_reg(STAT,0,'hc6);
        end
        if(code==RX_START)begin
            configure(8,2,2,217);rx=1;#(8680*14);expect_reg(STAT,0,'hce);
            expect_reg(RXDATA,0,255);
        end
        if(code==RX_START)begin
            exact_rx_sample(0,1);exact_rx_sample(0,2);
            exact_rx_sample(2,2);exact_rx_sample(1,2);
            start_reconfiguration;
            pending_note("D8 noise scope outside tested baud, phase and pulse patterns remains undefined");
        end
        case(code)
        RX_ERRORS:for(n=5;n<=8;n = n + 1)for(p=0;p<3;p = p + 1)for(s=1;s<=2;s = s + 1)begin
            configure(n,p,s,217);
            for(k=0;k<(1<<s);k = k + 1)begin
                send_frame(n,p,s,19,8680,0,k, 0);
                expect_reg(STAT,(k==(1<<s)-1)?0:64,'hc4);
                assume_reg(STAT,2,2);
                read_apb(RXDATA,observed, 0);
                assume_check("D6 errored frame stored",observed,19);
                #8680;
            end
            if(p!=0)begin
                send_frame(n,p,s,19,8680,1, 3, 0);expect_reg(STAT,4,'hc4);
                assume_reg(STAT,2,2);assume_reg(RXDATA,19,255);
                send_frame(n,p,s,19,8680,1,0,0);
                expect_reg(STAT,68,'hc4);assume_reg(STAT,2,2);
                assume_reg(RXDATA,19,255);#8680;
            end else write_apb(CFG,format_word(n,p,s)|16, 15, 0);
            send_frame(n,p,s,19,8680, 0, 3, 0);consume(19);
        end
        // Gửi A, B, C trước khi đọc để kiểm tra đệm giữ A và đặt overrun.
        RX_BUFFER:for(p=0;p<=2;p = p + 2)begin
            s=p?2:1;configure(8,p,s,217);
            send_frame(8,p,s,17,8680, 0, 3, 0);send_frame(8,p,s,34,8680, 0, 3, 0);send_frame(8,p,s,51,8680, 0, 3, 0);
            expect_reg(STAT,'h82,'hc6);expect_reg(STAT,'h82,'hc6);
            expect_reg(RXDATA,17, 32'hffffffff);expect_reg(STAT,0,'hc6);
            read_apb(RXDATA,observed, 0);expect_reg(STAT,0,'hc6);
            assume_check("D7 empty read retains old byte",observed,17);
            if(p==2)begin
                for(k=1;k<=3;k = k + 1)begin
                    send_frame(8,p,s,33,8680,k[0],k[1]?0:3, 0);
                    expect_reg(STAT,(k[0]?4:0)|(k[1]?64:0),'hc4);
                    read_apb(RXDATA,observed, 0);expect_reg(STAT,0,'hc6);
                    #8680; // Giữ rx cao một bit sau stop lỗi để tách hai lần thử.
                end
                send_frame(8,p,s,17,8680, 0, 3, 0);send_frame(8,p,s,34,8680,1,0, 0);
                expect_reg(STAT,'h82,'h82);read_apb(STAT,observed, 0);
                assume_check("D6 dropped error keeps old flags",observed & 'hc6,'h82);
                expect_reg(RXDATA,17, 32'hffffffff);expect_reg(STAT,0,'hc6);
                // Lưu một ký tự lỗi A rồi gửi B sạch để kiểm tra lỗi vẫn thuộc A.
                send_frame(8,p,s,49,8680,1,3,0);
                assume_reg(STAT,6,'hc6);assume_reg(RXDATA,49,255);
                send_frame(8,p,s,49,8680,1,3,0);
                send_frame(8,p,s,50,8680,0,3,0);
                assume_reg(STAT,'h86,'hc6);assume_reg(RXDATA,49,255);
            end
        end
        // Tạo xung thấp ngắn tại từng pha rồi gửi khung đúng để kiểm tra phục hồi.
        RX_START:for(p=0;p<=2;p = p + 2)for(i=0;i<7;i = i + 1)for(v=4;v<=36;v = v + 32)
            for(k=0;k<3;k = k + 1)begin
                s=p?2:1;
                reset_core;configure(8,p,s,217);
                send_frame(8,p,s,90,8680,0,3,0);consume(90);
                write_apb(BAUD,'h900d,15,0);#(40.0*phase_k(i,217)+v-1);
                rx=0;#(86.8*((k==0)?10:(k==1)?25:39));rx=1;
                #(8680*14);expect_reg(STAT,0,'hce);
                assume_reg(RXDATA,90,255);
                // RTS lên khi ký tự chiếm đệm. Dùng mốc này để kiểm giới hạn bên ngoài.
                fork
                    send_frame(8,p,s,53,8680, 0, 3, 0);
                    begin #20000;expect_reg(STAT,8,8);end
                    begin
                        // Chờ tới giữa stop cuối + 1 bit, cộng trễ đồng bộ và một tick phát hiện.
                        #((9.5+(p!=0)+s)*8680.0 + 80 + 560);
                        check("RX ready by external deadline",rts,1);
                    end
                join
                expect_reg(STAT,0,8);consume(53);samples=samples+1;
            end
        // Theo dõi rts khi đệm trống, đầy và RX tắt để kiểm tra điều khiển luồng.
        RX_FLOW:begin
            disabled_error_buffer;
            configure(8,0,1,217);check("ready when empty",rts,0);
            for(k=0;k<2;k = k + 1)begin
                fork send_frame(8,0,1,67,8680, 0, 3, 0);begin #18000;check("RTS while receiving",rts,0);end join
                check("full",rts,1);send_frame(8,0,1,4,8680, 0, 3, 0);
                expect_reg(STAT,128,128);expect_reg(RXDATA,67, 32'hffffffff);check("free",rts,0);
                if(k==1)send_frame(8,0,1,90,8680, 0, 3, 0);
                write_apb(CFG,67, 15, 0);expect_reg(STAT,32,32);check("disabled RTS",rts,1);
                read_apb(STAT,observed, 0);if(k==0)check("empty disabled",observed[1],0);
                send_frame(8,0,1,240,8680, 0, 3, 0);
                if(k==0)expect_reg(STAT,0,2);
                else begin
                    assume_reg(STAT,2,2);
                    write_apb(CFG,3,15,0);assume_check("D4 full after enable",rts,1);
                    assume_reg(RXDATA,90,255);
                end
                write_apb(CFG,3, 15, 0);send_frame(8,0,1,41,8680, 0, 3, 0);consume(41);
            end
        end
        // Đổi IER khi cờ đang bật rồi xoá từng nguồn để kiểm tra IRQ mức.
        IRQ_SOURCES:begin
            configure(8,2,2,217);
            for(k=0;k<5;k = k + 1)begin
                write_apb(IER,0, 15, 0);
                if(k!=0)send_frame(8,2,2,85,8680,k==2,k==3?0:3, 0);
                if(k==4)send_frame(8,2,2,86,8680, 0, 3, 0);
                check("masked IRQ",irq,0);
                write_apb(IER,k==0?1:k==1?2:4, 15, 0);repeat(2)@(posedge clk);#1;check("enabled IRQ",irq,1);
                read_apb(STAT,observed, 0);check("STAT preserves IRQ",irq,1);
                write_apb(IER,0, 15, 0);repeat(2)@(posedge clk);#1;check("mask removes IRQ",irq,0);
                read_apb(RXDATA,observed, 0);
            end
            for(k=0;k<2;k = k + 1)begin
                send_frame(8,2,2,22,8680, 0, 3, 0);write_apb(IER,3, 15, 0);
                if(k==0)begin expect_reg(RXDATA,22, 32'hffffffff);check("TX holds IRQ",irq,1);write_apb(IER,0, 15, 0);end
                else begin write_apb(IER,2, 15, 0);check("RX holds IRQ",irq,1);expect_reg(RXDATA,22, 32'hffffffff);end
                repeat(2)@(negedge clk);check("no source",irq,0);
            end
            write_apb(IER,1, 15, 0);write_apb(CTRL,1, 15, 0);repeat(2)@(negedge clk);check("busy IRQ",irq,0);
            #(8680*14);check("done IRQ",irq,1);
            $display("UNMEASURED T12 exact RX flag edge via polling");
        end
        endcase
    end
endtask

// Dùng cạnh RTS lên lúc đệm trống để hiệu chuẩn thời điểm chốt, rồi lặp cùng pha BAUD.
task automatic read_race;
    integer p,s,full,offset;
    realtime origin,delay_commit;
    reg [31:0] value,status;
    begin
        for(p=0;p<=2;p = p + 2)begin
            s=p?2:1;reset_core;configure(8,p,s,217);origin=$realtime;
            fork send_frame(8,p,s,34,8680, 0, 3, 0);
                begin @(posedge rts);delay_commit=$realtime-origin;end
            join
            for(full=0;full<=1;full = full + 1)for(offset=-2;offset<=2;offset = offset + 1)begin
                reset_core;configure(8,p,s,217);
                if(full)send_frame(8,p,s,17,8680, 0, 3, 0);
                write_apb(BAUD,'h900d, 15, 0);
                fork send_frame(8,p,s,34,8680, 0, 3, 0);
                    begin
                        #(delay_commit+40.0*offset-61);
                        @(negedge clk);sel=1;enable=0;wr=0;addr=RXDATA;
                        @(negedge clk);enable=1;#19;value=rd;check("race bus error",err,0);
                        @(posedge clk);#1;sel=0;enable=0;
                    end
                join
                read_apb(STAT,status, 0);
                if(offset==0)begin
                    assume_check("D9 read old byte before C0",value,full?17:0);
                    assume_check("D9 new byte pending",status & 'hc6,2);
                    assume_reg(RXDATA,34,255);expect_reg(STAT,0,'hc6);
                end
                else if(offset<0)begin
                    if(full)check("old A",value,17);consume(34);
                end else begin check("after commit",value,full?17:34);expect_reg(STAT,0,'hc6);end
                samples = samples + 1;
            end
        end
        check("read-race basic cases",samples,20);
        simultaneous_error_byte;
        samples=samples+2;
    end
endtask

// Chọn khung, dữ liệu và thao tác theo seed; đối chiếu ngay sau từng thao tác.
task automatic random_sequence;
    integer k,j,n,p,s,c,datum,action;
    begin
        for(k=0;k<(quick?3:10);k = k + 1)begin
            rng=seed+k;$display("RANDOM seed=%0d",rng);
            for(j=0;j<100;j = j + 1)begin
                n=5+next_random(4);p=next_random(3);s=1+next_random(2);
                c=cycles(rates[next_random(7)]);datum=next_random(1<<n);action=next_random(6);
                $sformat(stimulus, "seed=%0d step=%0d n=%0d p=%0d stop=%0d cycles=%0d data=%h action=%0d",seed+k,j,n,p,s,c,datum,action);
                configure(n,p,s,c);
                case(action)
                    0:begin write_apb('hfff,1,15,1);send_frame(n,p,s,datum,c*40.0, 0, 3, 0);consume(datum);end
                    1:begin write_apb(IER,2, 15, 0);send_frame(n,p,s,datum,c*40.0, 0, 3, 0);check("random IRQ",irq,1);consume(datum);end
                    2:begin cts=1;write_apb(TXDATA,datum, 15, 0);write_apb(CTRL,1, 15, 0);
                        fork monitor_tx(n,p,s,datum,c, 0);begin #(40*c);cts=0;end join end
                    3:begin write_apb(TXDATA,datum, 15, 0);fire_frame(n,p,s,datum,c);end
                    4:begin write_apb(TXDATA,datum, 15, 0);write_apb(CTRL,1, 15, 0);#(80*c);write_apb(CTRL,256, 15, 0);defaults;end
                    5:begin send_frame(n,p,s,datum,c*40.0, 0, 3, 0);consume(datum);end
                endcase
                samples = samples + 1;
            end
        end
    end
endtask

// Tính tick từ BAUD=0x900D và đồng bộ rx bằng mô hình riêng để kiểm cạnh stop cuối.
// Dùng RTS của lõi khi đệm trống để quan sát rx_done ngay sau cạnh chốt.
task automatic exact_rx_sample(input integer parity_kind,stop_count);
    integer cnt,acc,total,ticks,finish_tick;
    reg finished;
    reg meta,sync_rx,previous,active,tick_now;
    begin
        reset_core;configure(8,parity_kind,stop_count,217);
        cnt=0;acc=0;ticks=0;active=0;finished=0;meta=1;sync_rx=1;previous=1;
        finish_tick=8+16*(8+(parity_kind!=0)+stop_count);
        fork : reference_stop
            begin
                #4;send_frame(8,parity_kind,stop_count,83,8680,0,3,0);
                #8680;
                check("D5 model reached final stop",finished,1);
                consume(83);disable reference_stop;
            end
            begin
                forever begin
                    @(posedge clk);
                    total=acc+9;
                    tick_now=(cnt==(total>=16?13:12));
                    if(tick_now)begin
                        cnt=0;acc=total%16;
                        if(!active && previous && !sync_rx)begin active=1;ticks=0;end
                        else if(active)begin
                            ticks=ticks+1;
                            if(ticks==8 && sync_rx)begin active=0;check("D5 valid start",0,1);end
                            if(ticks==finish_tick)begin
                                active=0;finished=1;
                                #1;check("D5 rx_done at final stop sample",rts,1);
                            end
                        end
                        previous=sync_rx;
                    end else cnt=cnt+1;
                    sync_rx=meta;meta=rx;
                end
            end
        join
    end
endtask

// Ghi CFG/BAUD lúc START chưa xác nhận để kiểm việc huỷ start của bản RTL này.
task automatic start_reconfiguration;
    integer which;
    reg [31:0] status;
    begin
        for(which=0;which<5;which=which+1)begin
            reset_core;configure(8,0,1,217);
            rx=0;#2000;
            assume_reg(STAT,0,8);
            case(which)
                0:write_apb(CFG,3,1,0);
                1:write_apb(BAUD,'h900d,3,0);
                2:write_apb(CFG,0,2,0);
                3:write_apb(BAUD,0,12,0);
                4:write_apb(BAUD,0,3,1);
            endcase
            // Giữ start thấp tới hết bit, rồi phát tám bit 1 và stop.
            #6680;
            rx=1;#(9*8680);
            if(which<2)assume_reg(STAT,0,'hce);
            else consume(255);
            send_frame(8,0,1,37,8680,0,3,0);consume(37);
        end
        pending_note("D13 cancelling START on valid config write is RTL policy");
    end
endtask


// Giữ A có lỗi và overrun qua hai lần đổi rx_dis để kiểm cả byte và bốn cờ.
task automatic disabled_error_buffer;
    reg [31:0] value;
    begin
        reset_core;configure(8,2,2,217);
        send_frame(8,2,2,65,8680,1,0,0);#8680;
        send_frame(8,2,2,66,8680,0,3,0);
        assume_reg(STAT,'hc6,'hc6);
        write_apb(CFG,31|64,15,0);assume_reg(STAT,'he6,'he6);
        send_frame(8,2,2,67,8680,0,3,0);
        assume_reg(STAT,'he6,'he6);
        write_apb(CFG,31,15,0);assume_reg(STAT,'hc6,'he6);
        assume_check("D4 buffer full after re-enable",rts,1);
        assume_reg(RXDATA,65,255);expect_reg(STAT,0,'hc6);
        send_frame(8,2,2,68,8680,0,3,0);consume(68);
    end
endtask


// Đọc A cùng lúc B lỗi hoàn tất để kiểm cờ B thắng xoá và overrun cũ được xoá.
task automatic simultaneous_error_byte;
    integer full;
    realtime origin,commit_delay;
    reg [31:0] value,status;
    begin
        reset_core;configure(8,2,2,217);origin=$realtime;
        fork
            send_frame(8,2,2,34,8680,0,3,0);
            begin @(posedge rts);commit_delay=$realtime-origin;end
        join
        for(full=0;full<=1;full=full+1)begin
            reset_core;configure(8,2,2,217);
            send_frame(8,2,2,17,8680,1,3,0);
            if(full)send_frame(8,2,2,18,8680,0,3,0);
            else read_apb(RXDATA,value,0);
            write_apb(BAUD,'h900d,15,0);
            fork
                send_frame(8,2,2,34,8680,1,3,0);
                begin
                    #(commit_delay-61);
                    @(negedge clk);sel=1;enable=0;wr=0;addr=RXDATA;
                    @(negedge clk);enable=1;#19;value=rd;
                    check("D9 simultaneous read bus error",err,0);
                    @(posedge clk);#1;sel=0;enable=0;
                end
            join
            assume_check("D9 errored new frame reads old",value,17);
            assume_reg(STAT,6,'hc6);
            assume_reg(RXDATA,34,255);expect_reg(STAT,0,'hc6);
        end
    end
endtask



