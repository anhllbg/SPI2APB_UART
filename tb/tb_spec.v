
`timescale 1ns/1ps
module tb_spec;
    localparam TXDATA=0, RXDATA=4, CFG=8, CTRL=12, STAT=16, BAUD=20, IER=24;
    // Đặt tên từng phần kiểm tra để ghép thành T01–T15, giữ mã ngoài độc lập.
    localparam RESET_HARD=1, RESET_SOFT=2, APB_PHASE=3, APB_STROBE=4;
    localparam APB_ADDRESS=5, APB_BUSY=6, BAUD_RECONFIG=7, BAUD_TIMING=8;
    localparam TX_MATRIX=9, TX_CTS=10, TX_DISABLE=11, RX_MATRIX=12;
    localparam RX_TOLERANCE=13, RX_STREAM=14, RX_ERRORS=15, RX_BUFFER=16;
    localparam RX_START=17, RX_FLOW=18, IRQ_SOURCES=19, DUPLEX=20;
    localparam RX_RACE=21, RANDOM_SEQUENCE=22, HIGH_BAUD=28;
    localparam SPI_REGISTERS=101, SPI_ERRORS=102, SPI_ABORT=103, SPI_TIMING=104;
    localparam WRAPPER_PINS=105, WRAPPER_DATA=106;
    reg clk=0, rst=0, sel=0, enable=0, wr=0, rx=1, cts=0;
    reg [11:0] addr=0;
    reg [31:0] wd=0;
    reg [3:0] strobe=0;
    wire [31:0] rd;
    wire ready, err, tx, rts, irq;
    reg wrst=0;
    reg [7:0] ui=8'h05;
    wire [7:0] uo, uio_out, oe;
    integer errors=0, checks=0, samples=0, first_error, first_check;
    integer assumptions=0, assumption_errors=0, pending_items=0, first_assumption, first_pending;
    reg [8*20-1:0] check_group="CORE/SPEC";
    integer seed=12345, rng, half_spi=500;
    reg quick, bonus, phase_sweep;
    reg [23:0] id, selected;
    reg [8*160-1:0] stimulus;
    integer rates[0:9];
    always #20 clk=~clk;
    apb_uart core(.pclk(clk),.presetn(rst),.psel(sel),.penable(enable),.pwrite(wr),
        .paddr(addr),.pstrb(strobe),.pwdata(wd),.prdata(rd),.pready(ready),
        .pslverr(err),.rx(rx),.cts_n(cts),.tx(tx),.rts_n(rts),.irq(irq));
    tt_um_hust_apb_uart wrapper(.clk(clk),.rst_n(wrst),.ena(1'b1),.ui_in(ui),
        .uo_out(uo),.uio_in(8'b0),.uio_out(uio_out),.uio_oe(oe));

    // So cả X/Z với giá trị mong đợi và lưu thời điểm để tra dạng sóng.
    task automatic check(input [8*96-1:0] label_text,input reg [31:0] actual, expected);
        begin
            checks = checks + 1;
            if(check_group=="RTL/ASSUMPTION") assumptions=assumptions+1;
            if(actual !== expected) begin
                errors = errors + 1;
                if(check_group=="RTL/ASSUMPTION") assumption_errors=assumption_errors+1;
                if(errors-first_error<=20)
                    $display("FAIL %s %0s t=%0t expected=%h actual=%h group=%0s %0s",id,label_text,$time,expected,actual,check_group,stimulus);
            end
        end
    endtask
    // So lựa chọn RTL bằng nhóm riêng để không nhầm với quy định đã được thầy duyệt.
    task automatic assume_check(input [8*96-1:0] label_text,input [31:0] actual,expected);
        begin
            check_group="RTL/ASSUMPTION";
            check(label_text,actual,expected);
            check_group="CORE/SPEC";
        end
    endtask
    task automatic pending_note(input [8*160-1:0] reason);
        begin
            pending_items=pending_items+1;
            $display("PENDING %s %0s",id,reason);
        end
    endtask
    task automatic assume_reg(input integer a,value,mask);
        reg [31:0] actual;
        begin
            read_apb(a,actual,0);
            assume_check("register",actual & mask,value & mask);
        end
    endtask
    task automatic reset_core;
        begin
            rst=0; rx=1; cts=0; sel=0; enable=0;
            repeat(3) @(negedge clk);
            rst=1;
            repeat(4) @(negedge clk);
        end
    endtask
    // Đặt yêu cầu ở setup, lấy prdata/pslverr trong access trước cạnh chốt.
    task automatic bus(input reg writing,input integer a,input reg [31:0] value,
        input reg [3:0] lanes,output reg [31:0] result,output reg bad);
        begin
            @(negedge clk);
            sel=1; enable=0; wr=writing; addr=a; wd=value; strobe=lanes;
            #1; check("setup ready/error",{ready,err},2);
            @(negedge clk); enable=1;
            #1; result=rd; bad=err; check("access ready",ready,1);
            @(posedge clk); #1; sel=0; enable=0;
        end
    endtask
    task automatic write_apb(input integer a,value,input reg [3:0] lanes,input reg bad_expected);
        reg [8*96-1:0] detail;
        reg [31:0] ignored; reg bad;
        begin
            bus(1,a,value,lanes,ignored,bad);
            $sformat(detail, "write addr=%h data=%h lanes=%h",a,value,lanes);
            check(detail,bad,bad_expected);
        end
    endtask
    task automatic read_apb(input integer a,output reg [31:0] result,input reg bad_expected);
        reg [8*96-1:0] detail;
        reg bad;
        begin
            bus(0,a,0,0,result,bad);
            $sformat(detail, "read addr=%h",a);
            check(detail,bad,bad_expected);
        end
    endtask
    task automatic expect_reg(input integer a,value,mask);
        reg [8*96-1:0] detail;
        reg [31:0] actual;
        begin
            read_apb(a,actual, 0);
            $sformat(detail, "reg %h mask=%h",a,mask);
            check(detail,actual & mask,value & mask);
        end
    endtask
    // Cập nhật seed một lần mỗi mẫu để có thể phát lại đúng chuỗi kích thích.
    function automatic integer next_random(input integer bound);
        begin
            rng = 1664525*rng + 1013904223;
            next_random = (rng[30:0] >> 8) % bound;
        end
    endfunction
    function automatic integer cycles(input integer rate);
        begin
            cycles=(25000000+rate/2)/rate;
        end
    endfunction
    function automatic integer baud_word(input integer c);
        begin
            baud_word=((c%16)<<12)+(c/16);
        end
    endfunction
    function automatic integer format_word(input integer n,p,s);
        begin
            format_word=(n-5)+4*(s-1)+8*(p!=0)+16*(p==2);
        end
    endfunction
    task automatic configure(input integer n,p,s,c);
        begin
            write_apb(CFG,format_word(n,p,s), 15, 0);
            write_apb(BAUD,baud_word(c), 15, 0);
        end
    endtask
    // Lái từng bit trên rx hoặc ui[0] bằng thời gian của nguồn UART độc lập.
    task automatic drive_bit(input reg wrapper_pin,level,input realtime duration);
        begin
            if(wrapper_pin) ui[0]=level; else rx=level;
            #(duration);
        end
    endtask
    task automatic send_frame(input integer n,p,s,data,input realtime bt,
        input reg wrong_parity,input integer stops,input reg wrapper_pin);
        integer j; reg parity;
        begin
            parity=(p==1);
            drive_bit(wrapper_pin,0,bt);
            for(j=0;j<n;j = j + 1) begin
                drive_bit(wrapper_pin,data[j],bt);
                parity=parity^data[j];
            end
            if(p!=0) drive_bit(wrapper_pin,parity^wrong_parity,bt);
            for(j=0;j<s;j = j + 1) drive_bit(wrapper_pin,stops[j],bt);
            if(wrapper_pin) ui[0]=1; else rx=1;
        end
    endtask
    // Bắt cạnh start có giới hạn chờ, lấy mẫu giữa từng bit TX để giải mã khung.
    task automatic monitor_tx(input integer n,p,s,data,c,input reg wrap);
        reg [8*96-1:0] detail;
        integer j; reg parity,started; realtime bt;
        begin
            bt=40.0*c; parity=(p==1); started=0;
            fork : wait_start
                begin if(wrap) @(negedge uo[0]); else @(negedge tx); started=1;  disable wait_start; end
                begin #(bt*3+1000+(wrap?112*half_spi:0));  disable wait_start; end
            join
            check("TX start detected",started,1);
            if(!started) disable monitor_tx;
            #(bt/2); check("start bit",wrap?uo[0]:tx,0);
            for(j=0;j<n;j = j + 1) begin
                #(bt);
                $sformat(detail, "TX data=%h bit=%0d",data,j);
                check(detail,wrap?uo[0]:tx,data[j]);
                parity=parity^data[j];
            end
            if(p!=0) begin #(bt); check("parity",wrap?uo[0]:tx,parity); end
            repeat(s) begin #(bt); check("stop",wrap?uo[0]:tx,1); end
            #(bt/2+1);
        end
    endtask
    task automatic fire_frame(input integer n,p,s,data,c);
        begin
            fork
                write_apb(CTRL,1, 15, 0);
                monitor_tx(n,p,s,data,c, 0);
            join
        end
    endtask
    task automatic consume(input integer data);
        begin
            expect_reg(STAT,2,'hc6);
            expect_reg(RXDATA,data, 32'hffffffff);
            expect_reg(STAT,0,'hc6);
        end
    endtask
    task automatic defaults;
        begin
            expect_reg(STAT,1, 32'hffffffff); expect_reg(RXDATA,0, 32'hffffffff); expect_reg(TXDATA,0, 32'hffffffff);
            expect_reg(BAUD,'h900d, 32'hffffffff); expect_reg(CFG,0, 32'hffffffff); expect_reg(CTRL,0, 32'hffffffff); expect_reg(IER,0, 32'hffffffff);
        end
    endtask
    `include "core_tests.v"
    `include "matrix_tests.v"
    `include "receive_tests.v"
    `include "wrapper_tests.v"

    // Reset trước từng phần; in số mẫu kèm đơn vị để không cộng lẫn khung và tình huống.
    task automatic run_part(input integer part_code,input [8*32-1:0] part_name,
                            input [8*40-1:0] unit_name);
        integer before_checks,before_errors;
        begin
            reset_core; samples=0; stimulus="";
            before_checks=checks;before_errors=errors;
            $display("PART_BEGIN %s %0s",id,part_name);
            case(part_code)
                RESET_HARD,RESET_SOFT:reset_cases(part_code);
                APB_PHASE,APB_STROBE,APB_ADDRESS,APB_BUSY,BAUD_RECONFIG:apb_cases(part_code);
                BAUD_TIMING:timing_cases;
                TX_MATRIX,RX_MATRIX,RX_TOLERANCE,RX_STREAM,DUPLEX,HIGH_BAUD:matrix(part_code);
                TX_CTS,TX_DISABLE:control_tx(part_code);
                RX_ERRORS,RX_BUFFER,RX_START,RX_FLOW,IRQ_SOURCES:receive_cases(part_code);
                RX_RACE:read_race;
                RANDOM_SEQUENCE:random_sequence;
                SPI_REGISTERS,SPI_ERRORS,SPI_ABORT,SPI_TIMING,WRAPPER_PINS,WRAPPER_DATA:wrapper_case(part_code);
                default:check("unknown part",0,1);
            endcase
            $display("PART_RESULT %s %0s checked=%0d errors=%0d samples=%0d unit=%0s",
                     id,part_name,checks-before_checks,errors-before_errors,samples,unit_name);
        end
    endtask

    // Chọn T01–T15 hoặc B01, chạy các phần tương ứng và tổng hợp phép so.
    task automatic run_case(input [23:0] name);
        begin
            if(selected!=0 && selected!=name) disable run_case;
            id=name;stimulus="";first_error=errors;first_check=checks;
            first_assumption=assumptions;first_pending=pending_items;rng=seed;
            $display("BEGIN %s seed=%0d quick=%0d phase_sweep=%0d",id,seed,quick,phase_sweep);
            case(name)
                "T01":begin
                    run_part(RESET_HARD,"RESET_HARD","recovery_pairs");
                    run_part(RESET_SOFT,"RESET_SOFT","recovery_pairs");
                end
                "T02":begin
                    run_part(APB_PHASE,"APB_PHASE","checks_only");
                    run_part(APB_STROBE,"APB_STROBE","checks_only");
                end
                "T03":begin
                    run_part(APB_ADDRESS,"APB_ADDRESS","checks_only");
                    run_part(APB_BUSY,"APB_BUSY","checks_only");
                end
                "T04":begin
                    run_part(BAUD_RECONFIG,"BAUD_RECONFIG","checks_only");
                    run_part(BAUD_TIMING,"BAUD_TIMING","measurements");
                end
                "T05":begin
                    run_part(TX_MATRIX,"TX_MATRIX","frames");
                    run_part(TX_DISABLE,"TX_DISABLE","checks_only");
                end
                "T06":begin
                    run_part(TX_CTS,"TX_CTS","checks_only");
                end
                "T07":begin
                    run_part(RX_MATRIX,"RX_MATRIX","frames");
                    run_part(RX_TOLERANCE,"RX_TOLERANCE","frames");
                end
                "T08":begin
                    run_part(RX_STREAM,"RX_STREAM","characters");
                end
                "T09":begin
                    run_part(RX_ERRORS,"RX_ERRORS","checks_only");
                    run_part(RX_BUFFER,"RX_BUFFER","checks_only");
                    run_part(RX_RACE,"RX_RACE","scenarios");
                end
                "T10":begin
                    run_part(RX_START,"RX_START","pulses");
                end
                "T11":begin
                    run_part(RX_FLOW,"RX_FLOW","checks_only");
                end
                "T12":begin
                    run_part(IRQ_SOURCES,"IRQ_SOURCES","checks_only");
                end
                "T13":begin
                    run_part(DUPLEX,"DUPLEX","duplex_runs");
                    run_part(RANDOM_SEQUENCE,"RANDOM_SEQUENCE","operations");
                end
                "T14":begin
                    run_part(SPI_REGISTERS,"SPI_REGISTERS","checks_only");
                    run_part(SPI_ERRORS,"SPI_ERRORS","checks_only");
                    run_part(SPI_ABORT,"SPI_ABORT","checks_only");
                    run_part(SPI_TIMING,"SPI_TIMING","checks_only");
                end
                "T15":begin
                    run_part(WRAPPER_PINS,"WRAPPER_PINS","checks_only");
                    run_part(WRAPPER_DATA,"WRAPPER_DATA","checks_only");
                end
                "B01":run_part(HIGH_BAUD,"HIGH_BAUD","data_patterns_and_measurements");
                default:check("unknown testcase",0,1);
            endcase
            $display("RESULT %s checked=%0d errors=%0d assumption_checks=%0d pending=%0d",
                     id,checks-first_check,errors-first_error,assumptions-first_assumption,pending_items-first_pending);
        end
    endtask
    // Giới hạn thời gian mô phỏng để phát hiện luồng chờ cạnh bị kẹt.
    initial begin : watchdog
        integer last_count;
        forever begin
            last_count=checks;
            #50000000;
            if(last_count==checks) begin
                $display("TB_FAILED");
                $display("Khong co tien trien trong 50 ms: %s",id);
                $finish;
            end
        end
    end
    initial begin : run_suite
        integer k;
        reg [23:0] case_name;
        rates[0] = 2400;
        rates[1] = 4800;
        rates[2] = 9600;
        rates[3] = 19200;
        rates[4] = 38400;
        rates[5] = 57600;
        rates[6] = 115200;
        rates[7] = 230400;
        rates[8] = 460800;
        rates[9] = 921600;
        if(!$value$plusargs("CASE=%s",selected)) selected="";

        if (!$value$plusargs("SEED=%d",seed)) seed=12345;
        // QUICK (hoặc SMOKE) dùng 3 seed; mặc định dùng 10 seed, các ma trận giữ đầy đủ.
        quick=$test$plusargs("QUICK") || $test$plusargs("SMOKE");
        bonus=$test$plusargs("BONUS");phase_sweep=$test$plusargs("PHASE_SWEEP");
        for(k=1;k<=15;k=k+1)begin
            if(k<10)$sformat(case_name,"T0%0d",k);
            else $sformat(case_name,"T%0d",k);
            run_case(case_name);
        end
        if(bonus || selected=="B01") run_case("B01");
        if(checks==0 || errors!=0) begin
                $display("TB_FAILED");
                $display("checks=%0d errors=%0d",checks,errors);
                $finish;
            end
        $display("TB_SUCCESS checked=%0d assumption_checks=%0d assumption_errors=%0d pending=%0d",checks,assumptions,assumption_errors,pending_items);
        $display("SCOPE CORE/SPEC and RTL/ASSUMPTION checks completed; review PENDING and UNMEASURED before spec acceptance.");
        $finish;
    end
endmodule
