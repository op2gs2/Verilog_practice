// 반가산기
// 한 자리 이진수 두 개를 더한다. 두 입력이 모두 1이면 결과는 이진수 10이므로 합 비트는 0, 올림은 1이다.

`timescale 1ns/1ps

module half_adder (
    input  wire a,
    input  wire b,
    output wire sum,
    output wire carry
);
    // 입력 올림이 없는 합 비트는 XOR로 구한다.
    assign sum   = a ^ b;
    // 두 입력이 모두 1일 때만 AND가 올림을 만든다.
    assign carry = a & b;
endmodule
