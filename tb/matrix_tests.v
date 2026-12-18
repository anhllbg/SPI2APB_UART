// Tính độ lệch start kể từ cạnh chốt BAUD. bus trả về sau cạnh này 1 ns.
function automatic integer phase_k(input integer idx,c);
    integer di;
    begin
        di=c/16;
        case(idx)
            0:phase_k=0; 1:phase_k=1; 2:phase_k=c/32;
            3:phase_k=di-1; 4:phase_k=di; 5:phase_k=(c+15)/16;
            default:phase_k=c-1;
        endcase
    end
endfunction
task automatic set_phase(input integer n,p,s,c,k,delta);
    begin
        reset_core; configure(n,p,s,c);
        #(40.0*k+delta-1);
    end
endtask

// Quét định dạng, tốc độ, pha và dữ liệu bằng cùng bộ giải mã UART độc lập.
task automatic matrix(input integer code);
    integer b,n,p,s,c,k,j,f,e,d,ph,delta,limit,byteval,mask,offset,raw;
    integer value_count;
    integer values[0:23]; reg seen[0:255]; reg extended_set;
    realtime bt;
    begin
        for(b=0;b<10;b = b + 1)begin : each_baud
            if((code==HIGH_BAUD)!=(b>=7))disable each_baud;
            if(code==DUPLEX && b!=0 && b!=6)disable each_baud;
            if(code==RX_STREAM && b!=6)disable each_baud;
            c=cycles(rates[b]);bt=40.0*c;
            for(n=5;n<=8;n = n + 1)for(p=0;p<3;p = p + 1)for(s=1;s<=2;s = s + 1)begin : each_format
                extended_set=(b==6 && n==8 && (p==0 || s==2));
                if(code==RX_STREAM && !extended_set)disable each_format;
                mask=(1<<n)-1;
                configure(n,p,s,c);
                case(code)
                TX_MATRIX,RX_MATRIX,HIGH_BAUD: begin
                    values[0]=0;values[1]=mask;values[2]=85;values[3]=170;
                    for(j=0;j<n;j = j + 1)begin values[4+j]=1<<j;values[4+n+j]=~(1<<j);end
                    for(j=0;j<4;j = j + 1) values[4+2*n+j]=$random(rng);
                    for(j=0;j<256;j = j + 1)seen[j]=0;
                    // Dùng bốn mẫu ở mọi baud; thêm từng bit tại 115200, D_N riêng cho B01.
                    if(code==HIGH_BAUD) value_count=8+2*n;
                    else if(b==6) value_count=4+2*n;
                    else value_count=4;
                    for(j=0;j<value_count;j = j + 1)begin : each_value
                        byteval=values[j]&mask;
                        if(code==HIGH_BAUD && seen[byteval])disable each_value;
                        $sformat(stimulus, "baud=%0d n=%0d parity=%0d stop=%0d data=%h",rates[b],n,p,s,byteval);
                        seen[byteval]=1;
                        if(code!=RX_MATRIX)begin write_apb(TXDATA,byteval, 15, 0);fire_frame(n,p,s,byteval,c);end
                        if(code!=TX_MATRIX)begin send_frame(n,p,s,byteval,bt, 0, 3, 0);consume(byteval);end
                        samples = samples + 1;
                    end
                    if(code==HIGH_BAUD)begin
                        // Đo cạnh TX ở từng baud cao. Tuỳ chọn EXT3 thử RX tại hai biên ±3%.
                        measure(c);configure(n,p,s,c);
                        if($test$plusargs("EXT3"))for(e=-3;e<=3;e = e + 6)begin
                            send_frame(n,p,s,21,bt/(1.0+e/100.0), 0, 3, 0);#(bt);consume(21);
                            $display("BONUS e=%0d N=%0d parity=%0d stop=%0d rate=%0d",e,n,p,s,rates[b]);
                        end
                    end
                    if(code==TX_MATRIX)begin
                        // Đợi sau khi nạp hai byte để phát hiện TX tự phát trước start.
                        write_apb(TXDATA,1, 15, 0);write_apb(TXDATA,2, 15, 0);
                        fork : idle_guard
                            begin @(negedge tx);check("unexpected TX before start",0,1); disable idle_guard; end
                            begin #(2*bt); disable idle_guard; end
                        join
                        fire_frame(n,p,s,2,c);
                        fire_frame(n,p,s,2,c);
                        if(n<8)for(k=0;k<2;k = k + 1)begin
                            raw=k?(5|(~mask & 255)):5;
                            write_apb(TXDATA,raw, 15, 0);expect_reg(TXDATA,raw, 32'hffffffff);fire_frame(n,p,s,5,c);
                        end
                    end
                end
                13:begin
                    // Chọn 14 pha cơ bản; PHASE_SWEEP mở rộng bốn dạng lên đủ 434 pha.
                    limit=(phase_sweep && extended_set)?c:7;
                    for(ph=0;ph<limit;ph = ph + 1)begin : each_phase
                        k=(phase_sweep && extended_set)?ph:phase_k(ph,c);
                        for(delta=4;delta<=36;delta = delta + 32)for(e=-2;e<=2;e = e + 4)
                        for(d=0;d<4;d = d + 1)begin
                            case(d) 0:byteval=0;1:byteval=mask;2:byteval=85&mask;3:byteval=170&mask;endcase
                            $sformat(stimulus, "baud=%0d n=%0d parity=%0d stop=%0d e=%0d k=%0d delay_ns=%0d data=%h",rates[b],n,p,s,e,k,delta,byteval);
                            set_phase(n,p,s,c,k,delta);
                            send_frame(n,p,s,byteval,bt/(1.0+e/100.0), 0, 3, 0);
                            #(bt); consume(byteval);samples = samples + 1;
                        end
                    end
                end
                14:begin
                    for(ph=0;ph<7;ph = ph + 1)for(delta=4;delta<=36;delta = delta + 32)begin : each_offset
                        set_phase(n,p,s,c,phase_k(ph,c),delta);
                        // Gửi chuỗi liên tục và đọc RXDATA song song trước lần chốt kế tiếp.
                        fork
                            begin : send_stream
                                integer u;
                                for(u=0;u<32;u = u + 1)send_frame(n,p,s,u,bt/1.02, 0, 3, 0);
                            end
                            begin : read_stream
                                integer u;
                                reg[31:0] status;
                                for(u=0;u<32;u = u + 1)begin
                                    wait(rts===1);read_apb(STAT,status, 0);check("stream flags",status&'hc6,2);
                                    expect_reg(RXDATA,u, 32'hffffffff); samples = samples + 1;
                                    $display("T08 READ t=%0t data=%0d phase=%0d+%0dns",$time,u,phase_k(ph,c),delta);
                                end
                            end
                        join
                        check("stream complete",samples%32,0);
                    end
                end
                20:begin
                    for(offset=0;offset<3;offset = offset + 1)begin
                        for(j=0;j<2;j = j + 1)begin
                            write_apb(TXDATA,5+j, 15, 0);
                            fork
                                fire_frame(n,p,s,5+j,c);
                                begin
                                    @(negedge tx);#(bt*offset/3);
                                    send_frame(n,p,s,18+j,bt, 0, 3, 0);consume(18+j);
                                end
                                begin
                                    #(bt*2);expect_reg(STAT,8,9);write_apb(IER,1, 15, 0);
                                    write_apb(TXDATA,12,1,1);write_apb(CTRL,1,1,1);
                                    write_apb(CFG,0,1,1);write_apb(BAUD,1,1,1);
                                    check("TX busy IRQ",irq,0);
                                end
                            join
                            repeat(3) @(posedge clk);check("TX done IRQ",irq,1);
                        end
                        samples = samples + 1;
                    end
                    configure(5,0,1,217);write_apb(TXDATA,29, 15, 0);
                    fire_frame(5,0,1,29,217);send_frame(5,0,1,25,8680, 0, 3, 0);consume(25);
                end
                endcase
            end
        end
        begin
            if(code==TX_MATRIX || code==RX_MATRIX)check("nominal data frames",samples,984);
            if(code==RX_TOLERANCE)check("distinct tolerance frames",samples,phase_sweep?32256:18816);
            if(code==RX_STREAM)check("back-to-back bytes",samples,1792);
            if(code==DUPLEX)check("duplex offsets",samples,144);
        end
        if(code==RX_MATRIX)for(n=5;n<8;n = n + 1)begin
            configure(8,0,1,217);send_frame(8,0,1,255,8680, 0, 3, 0);consume(255);
            configure(n,0,1,217);send_frame(n,0,1,1,8680, 0, 3, 0);consume(1);
        end
    end
endtask

// Thay CTS trước và giữa khung, đọc STAT quanh stop cuối để đo tx_done.
task automatic control_tx(input integer code);
    integer i,p,s,off,length;
    reg [31:0] status;reg bad;
    begin
        if(code==TX_CTS)begin
            for(i=0;i<12;i = i + 1)begin
                configure(8,2,2,217);cts=1;repeat(4)@(posedge clk);
                write_apb(TXDATA,85, 15, 0);write_apb(CTRL,1, 15, 0);
                #(8680*36);expect_reg(STAT,0,1);check("CTS idle",tx,1);
                write_apb(TXDATA,0,1,1);write_apb(CTRL,1,1,1);
                fork monitor_tx(8,2,2,85,217, 0);
                    begin #(100+i);cts=0;@(negedge tx);#(8680.0*(i+0.5));cts=1;end
                join
                expect_reg(STAT,1,1);
                // Hạ CTS sau khi đã xong để phát hiện byte bị xếp hàng từ lệnh E3.
                cts=0;
                fork : extra_frame
                    begin @(negedge tx);check("unexpected queued TX",0,1); disable extra_frame; end
                    begin #110000; disable extra_frame; end
                join
            end
        end else begin
            for(p=0;p<3;p = p + 1)for(s=1;s<=2;s = s + 1)begin
                configure(8,p,s,217);length=9+(p!=0)+s;
                for(off=-1;off<=2;off = off + 1)begin
                    fork
                        begin write_apb(CTRL,1, 15, 0);expect_reg(STAT,0,1);end
                        begin
                            @(negedge tx);
                            // Đặt setup hai chu kỳ trước mốc đọc, lấy prdata sát cuối access.
                            #(length*8680+off*40-40);
                            @(negedge clk);sel=1;enable=0;wr=0;addr=STAT;
                            @(negedge clk);enable=1;
                            #19;status=rd;
                            if(off==-1)check("before stop end",status[0],0);
                            @(posedge clk);#1;sel=0;enable=0;
                            if(off==2) check("at latest allowed cycle",status[0],1);
                        end
                    join
                    #(200);
                end
                write_apb(CFG,format_word(8,p,s)|32, 15, 0);
                for(i=0;i<2;i = i + 1)begin cts=i;repeat(4)@(negedge clk);
                    bus(1,CTRL,1,1,status,bad);#20000;check("disabled TX",tx,1);
                    expect_reg(STAT,16,16);
                    assume_check("D3 disabled start error",bad,0);
                    assume_reg(STAT,1,1);
                end
                cts=0;write_apb(CFG,format_word(8,p,s), 15, 0);
                // Chờ một khung sau khi bật TX để kiểm tra lệnh start cũ đã bị bỏ.
                fork : no_retained_start
                    begin @(negedge tx);assume_check("D3 retained start",1,0);disable no_retained_start;end
                    begin #(8680*14);disable no_retained_start;end
                join
                assume_reg(STAT,1,1);
                write_apb(TXDATA,21,15,0);fire_frame(8,p,s,21,217);
            end
            $display("UNMEASURED T05 first cycle tx_done through core APB");
        end
    end
endtask
