// 16. 시프트와 부호 — 설계
// 오른쪽 논리 시프트는 0을 채운다. 산술 오른쪽 시프트는 왼쪽 피연산자가 signed일 때 부호 비트를 채운다.

module shift_example (
    input  wire [7:0] unsigned_data,
    // 부호 확장을 위해 signed로 선언한다.
    input  wire signed [7:0] signed_data,
    output wire [7:0] shifted_left,
    output wire [7:0] logical_right,
    output wire signed [7:0] arithmetic_right
);
    // 왼쪽 두 자리를 밀고 오른쪽에 0을 채운다.
    assign shifted_left   = unsigned_data << 2;
    // 상위 두 자리를 0으로 채운다.
    assign logical_right  = signed_data >> 2;
    // 상위 두 자리를 부호 비트로 채운다.
    assign arithmetic_right = signed_data >>> 2;
endmodule
