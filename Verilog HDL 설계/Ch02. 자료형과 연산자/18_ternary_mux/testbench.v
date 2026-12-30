// 18. 조건 연산자와 멀티플렉서 — 테스트벤치
// select ? a : b는 선택 신호가 1이면 a, 0이면 b를 고른다. 1비트 선택 신호가 x나 z이면 두 후보의 같은 비트는 유지하고 다른 비트는 x가 된다.
// 예상 결과 — select=0이면 8'h55, select=1이면 8'haa다.

`timescale 1ns/1ps
module testbench;
    reg select;
    reg [7:0] a,b;
    wire [7:0] y;
    mux_example dut (.select(select),.a(a),.b(b),.y(y));
    initial begin
        // 두 바이트를 쉽게 구별하도록 정한다.
        a=8'hAA; b=8'h55;
        // 0으로 b를 선택한다.
        select=0; #1;
        // 55가 나오는지 확인한다.
        $display("select=0 -> y=%h (b=55)",y);
        // 1로 a를 선택한다.
        select=1; #1;
        // AA가 나오는지 확인한다.
        $display("select=1 -> y=%h (a=AA)",y);
        $finish;
    end
endmodule
