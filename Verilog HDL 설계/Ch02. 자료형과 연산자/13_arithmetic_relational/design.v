// 13. 산술·관계·동등 연산 — 설계
// 8비트 두 수의 합에는 최대 9비트, 곱에는 최대 16비트가 필요하다. 나눗셈과 나머지는 제수가 0일 때 이 예제에서 0을 반환하도록 정했다.

module arithmetic_example (
    input  wire [7:0] a, b,
    // 올림을 보존하도록 9비트를 쓴다.
    output wire [8:0] sum9,
    output wire [7:0] subtract,
    // 부호 없는 8비트 곱셈의 결과 폭은 최대 16비트다.
    output wire [15:0] product,
    output wire [7:0] quotient,
    output wire [7:0] remainder,
    output wire greater,
    output wire equals
);
    // 두 피연산자 앞에 0을 붙인다.
    assign sum9     = {1'b0,a} + {1'b0,b};
    // 8비트 차는 256을 법으로 순환한다.
    assign subtract = a - b;
    assign product  = a * b;
    // 0으로 나누지 않도록 먼저 확인한다.
    assign quotient = (b != 0) ? (a / b) : 8'd0;
    // 정수 나눗셈의 나머지를 구한다.
    assign remainder= (b != 0) ? (a % b) : 8'd0;
    // a가 더 크면 1이다.
    assign greater  = (a > b);
    // 미지 비트 때문에 판단할 수 없으면 x다.
    assign equals   = (a == b);
endmodule
