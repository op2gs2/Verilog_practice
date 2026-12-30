// 18. 조건 연산자와 멀티플렉서 — 설계
// select ? a : b는 선택 신호가 1이면 a, 0이면 b를 고른다. 1비트 선택 신호가 x나 z이면 두 후보의 같은 비트는 유지하고 다른 비트는 x가 된다.

module mux_example (
    input  wire select,
    input  wire [7:0] a,b,
    output wire [7:0] y
);
    // 선택 신호에 따라 두 입력 중 하나를 출력한다.
    assign y = select ? a : b;
endmodule
