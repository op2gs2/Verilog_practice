// 14. 비트 연산과 논리 연산 — 설계
// &는 같은 위치의 비트끼리 연산한다. &&는 각 피연산자 전체를 참과 거짓으로 해석해 한 비트를 반환한다. ~와 !도 같은 차이가 있다.

module logic_ops_example (
    input  wire [3:0] a,b,
    output wire [3:0] bit_and,bit_or,bit_xor,bit_not,
    output wire logical_and,logical_or,logical_not
);
    // 비트별 AND를 구한다.
    assign bit_and = a & b;
    // 비트별 OR를 구한다.
    assign bit_or  = a | b;
    // 비트별 XOR를 구한다.
    assign bit_xor = a ^ b;
    // 각 비트를 반전한다.
    assign bit_not = ~a;
    // 둘 다 참이면 1이다.
    assign logical_and = a && b;
    // 하나라도 참이면 1이다.
    assign logical_or  = a || b;
    // a가 0이면 1이다.
    assign logical_not = !a;
endmodule
