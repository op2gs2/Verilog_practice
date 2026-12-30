// 01. 기본 논리 게이트와 4상태 논리
// and, nand, or, nor, xor, xnor는 출력 다음에 입력을 나열한다. buf와 not은 마지막 단자가 입력이고 그 앞이 출력이다.
// 게이트는 모듈 안에서 인스턴스화한다. initial과 always에서는 게이트에 연결한 입력을 바꿀 수 있다.
// assign으로 z를 직접 전달할 수 있지만 buf와 not에 z가 들어가면 출력은 x다.

`timescale 1ns/1ps

module basic_logic_gates (
    input  wire a,
    input  wire b,
    output wire y_and,
    output wire y_nand,
    output wire y_or,
    output wire y_nor,
    output wire y_xor,
    output wire y_xnor,
    output wire y_buf,
    output wire y_not
);
    and  g_and  (y_and,  a, b);
    nand g_nand (y_nand, a, b);
    or   g_or   (y_or,   a, b);
    nor  g_nor  (y_nor,  a, b);
    xor  g_xor  (y_xor,  a, b);
    xnor g_xnor (y_xnor, a, b);
    buf  g_buf  (y_buf,  a);
    not  g_not  (y_not,  a);
endmodule

module tb_basic_logic_gates;
    reg a, b;
    wire y_and, y_nand, y_or, y_nor;
    wire y_xor, y_xnor, y_buf, y_not;

    basic_logic_gates dut (
        .a(a), .b(b),
        .y_and(y_and), .y_nand(y_nand),
        .y_or(y_or), .y_nor(y_nor),
        .y_xor(y_xor), .y_xnor(y_xnor),
        .y_buf(y_buf), .y_not(y_not)
    );

    initial begin
        $display("time a b AND NAND OR NOR XOR XNOR BUF NOT");
        $monitor("%0.3f ns %b %b  %b    %b    %b   %b   %b    %b    %b   %b",
                 $realtime, a, b, y_and, y_nand, y_or, y_nor,
                 y_xor, y_xnor, y_buf, y_not);
        a = 0; b = 0;
        #10 b = 1;
        #10 a = 1; b = 0;
        #10 b = 1;
        #10 a = 1'bx;
        #10 a = 1'bz; // buf와 not은 고임피던스 입력을 미지 값으로 처리한다.
        #10 $finish;
    end
endmodule
