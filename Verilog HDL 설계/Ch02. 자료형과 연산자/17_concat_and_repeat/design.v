// 17. 결합과 반복 — 설계
// {a,b}는 왼쪽에 a, 오른쪽에 b를 놓는다. {N{a}}는 a를 상수 N번 반복한다.

module concat_example #(
    // 0으로 채울 폭을 정한다.
    parameter WIDTH = 8
)(
    input  wire [3:0] a,b,
    output wire [7:0] concatenated,
    output wire [7:0] repeated,
    output wire [WIDTH-1:0] zeros
);
    // 상위에 a, 하위에 b를 놓는다.
    assign concatenated = {a,b};
    // 4비트 패턴 a를 두 번 복제한다.
    assign repeated = {2{a}};
    // 폭에 맞춰 0을 반복한다.
    assign zeros = {WIDTH{1'b0}};
endmodule
