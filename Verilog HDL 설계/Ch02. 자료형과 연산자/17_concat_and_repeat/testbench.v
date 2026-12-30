// 17. 결합과 반복 — 테스트벤치
// {a,b}는 왼쪽에 a, 오른쪽에 b를 놓는다. {N{a}}는 a를 상수 N번 반복한다.
// 예상 결과 — a=0101, b=0011이면 결합은 01010011, a를 두 번 반복하면 01010101, 0을 여덟 번 반복하면 00000000이다.

`timescale 1ns/1ps
module testbench;
    reg [3:0] a,b;
    wire [7:0] concatenated,repeated,zeros;
    concat_example #(.WIDTH(8)) dut (
        .a(a),.b(b),.concatenated(concatenated),
        .repeated(repeated),.zeros(zeros)
    );
    initial begin
        // 순서를 구별하도록 다른 패턴을 넣는다.
        a=4'b0101; b=4'b0011; #1;
        // 결합 순서를 확인한다.
        $display("{a,b}   = %b",concatenated);
        // 반복한 패턴을 확인한다.
        $display("{2{a}}  = %b",repeated);
        // 0 벡터의 폭을 확인한다.
        $display("zeros   = %b",zeros);
        $finish;
    end
endmodule
