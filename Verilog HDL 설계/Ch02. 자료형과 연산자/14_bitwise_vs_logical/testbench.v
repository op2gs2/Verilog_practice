// 14. 비트 연산과 논리 연산 — 테스트벤치
// &는 같은 위치의 비트끼리 연산한다. &&는 각 피연산자 전체를 참과 거짓으로 해석해 한 비트를 반환한다. ~와 !도 같은 차이가 있다.
// 예상 결과 — 0101과 0011의 비트 AND는 0001이다. 두 값 모두 0이 아니므로 논리 AND는 1이다. a를 0으로 바꾸면 !a는 1이다.

`timescale 1ns/1ps
module testbench;
    reg [3:0] a,b;
    wire [3:0] bit_and,bit_or,bit_xor,bit_not;
    wire logical_and,logical_or,logical_not;
    logic_ops_example dut (
        .a(a),.b(b),.bit_and(bit_and),.bit_or(bit_or),
        .bit_xor(bit_xor),.bit_not(bit_not),
        .logical_and(logical_and),.logical_or(logical_or),
        .logical_not(logical_not)
    );
    initial begin
        // 두 종류의 연산에 같은 입력을 사용한다.
        a=4'b0101; b=4'b0011; #1;
        // 벡터 결과를 확인한다.
        $display("a&b=%b, a|b=%b, a^b=%b, ~a=%b",bit_and,bit_or,bit_xor,bit_not);
        // 한 비트짜리 논리 결과와 비교한다.
        $display("a&&b=%b, a||b=%b, !a=%b",logical_and,logical_or,logical_not);
        // a를 거짓으로 바꾼다.
        a=0; #1;
        // 논리 AND와 NOT의 변화를 확인한다.
        $display("a=0 -> a&&b=%b, !a=%b",logical_and,logical_not);
        $finish;
    end
endmodule
