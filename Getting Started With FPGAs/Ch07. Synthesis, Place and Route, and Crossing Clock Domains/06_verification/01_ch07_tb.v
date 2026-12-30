`timescale 1ns/1ps
module ch07_tb;
    reg clk, slow, rst, valid, event_in;
    reg [7:0] x;
    reg [3:0] flags;
    wire comb, stored, v1, v3, wide, raw_level, raw_pulse, level, pulse, wr, rd;
    wire [3:0] shifted;
    wire [15:0] y1, y3;
    integer i, errors, hits, width_count, checked;
    reg [15:0] expected [0:3];
    reg [3:0] good, shift_ref;
    ch07_logic a(clk,rst,x[0],x[1],comb,stored);
    ch07_shift b(clk,rst,x[0],shifted);
    ch07_single c(clk,rst,valid,x,v1,y1);
    ch07_pipeline d(clk,rst,valid,x,v3,y3);
    ch07_stretch e(clk,rst,event_in,wide);
    ch07_sync f(slow,rst,event_in,raw_level,raw_pulse);
    ch07_sync g(slow,rst,wide,level,pulse);
    ch07_fifo_guard h(flags[3],flags[2],flags[1],flags[0],wr,rd);

    always #5 clk = ~clk;
    always #20 slow = ~slow;
    // 수신 에지 이후 레지스터 갱신이 끝난 시점에 검사한다.
    always @(posedge slow) begin
        #1;
        if (!rst) begin
            if (raw_level !== 0 || raw_pulse !== 0) errors = errors+1;
            if (pulse === 1) hits = hits+1;
        end
    end

    initial begin
        clk=0; slow=0; rst=1; valid=0; event_in=0; x=0; flags=0;
        errors=0; hits=0; width_count=0; checked=0; good=0; shift_ref=0;
        // 수신 에지는 20, 60 ns에 있다. 원래 펄스는 30~40 ns에만 높다.
        #30;
        rst=0;
        for (i=0; i<262; i=i+1) begin
            event_in=(i==0);
            flags=i[3:0];
            // 128 앞에 빈 주기를 하나 삽입해 유효 신호의 정렬도 검사한다.
            valid=(i<257 && i!=128);
            x=(i>128) ? i[7:0]-8'd1 : i[7:0];
            #1;
            if (comb !== (&x[1:0])) errors=errors+1;
            if (wr !== (flags[3:2]==2'b10) || rd !== (flags[1:0]==2'b10))
                errors=errors+1;
            @(posedge clk);
            shift_ref={shift_ref[2:0],x[0]};
            good={good[2:0],valid};
            expected[3]=expected[2];
            expected[2]=expected[1];
            expected[1]=expected[0];
            expected[0]=({8'b0,x}/16'd3+16'd1)*16'd5;
            #1;
            if (stored !== comb || shifted !== shift_ref) errors=errors+1;
            if (wide === 1) width_count=width_count+1;
            if (wide !== (i<8)) errors=errors+1;
            if (v1 !== good[1] || v3 !== good[3]) errors=errors+1;
            if (good[1] && y1 !== expected[1]) errors=errors+1;
            if (good[3]) begin
                checked=checked+1;
                if (y3 !== expected[3]) errors=errors+1;
            end
            @(negedge clk);
        end
        if (hits!=1 || width_count!=8 || checked!=256) errors=errors+1;
        $display("검사 입력 %0d개, 확장 길이 %0d주기, 수신 %0d회, 오류 %0d건",
                 checked,width_count,hits,errors);
        if (errors!=0) $stop;
        $finish;
    end
endmodule
