// 16. 시프트와 부호 — 테스트벤치
// 오른쪽 논리 시프트는 0을 채운다. 산술 오른쪽 시프트는 왼쪽 피연산자가 signed일 때 부호 비트를 채운다.
// 예상 결과 — 00001111 << 2는 00111100이다. 11111000을 두 자리 오른쪽으로 밀면 >>는 00111110, signed 값의 >>>는 11111110(−2)이다.

`timescale 1ns/1ps
module testbench;
    reg [7:0] unsigned_data;
    reg signed [7:0] signed_data;
    wire [7:0] shifted_left, logical_right;
    wire signed [7:0] arithmetic_right;
    shift_example dut (
        .unsigned_data(unsigned_data),.signed_data(signed_data),
        .shifted_left(shifted_left),.logical_right(logical_right),
        .arithmetic_right(arithmetic_right)
    );
    initial begin
        unsigned_data=8'b0000_1111;
        // −8의 8비트 2의 보수는 11111000이다.
        signed_data=-8'sd8; #1;
        // 왼쪽 시프트를 확인한다.
        $display("00001111 << 2 = %b",shifted_left);
        // 논리 시프트 결과의 상위 비트를 본다.
        $display("-8 >> 2      = %b (zero fill)",logical_right);
        // 산술 시프트 결과와 십진수 값을 비교한다.
        $display("-8 >>> 2     = %b (%0d)",arithmetic_right,arithmetic_right);
        $finish;
    end
endmodule
