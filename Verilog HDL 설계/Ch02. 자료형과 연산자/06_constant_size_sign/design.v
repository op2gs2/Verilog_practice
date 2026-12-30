// 06. 상수의 폭과 부호 확장 — 설계
// 부호 없는 값의 폭을 늘리면 앞에 0을 채운다. 부호 있는 식을 확장할 때는 부호 비트를 복제한다. 폭을 줄이면 상위 비트가 사라진다.

module constant_width_example (
    output wire [3:0] four_bit,
    output wire [7:0] eight_bit,
    output wire [3:0] truncated,
    output wire signed [7:0] sign_extended
);
    // 4비트 2의 보수에서 1010은 −6이다.
    wire signed [3:0] negative_six;
    // 원래 4비트를 모두 유지한다.
    assign four_bit = 4'b1010;
    // 부호가 없으므로 상위 네 자리에 0을 채운다.
    assign eight_bit = 4'b1010;
    // 하위 네 자리 0000만 남는다.
    assign truncated = 8'b1111_0000;

    // 같은 패턴을 부호 있는 값으로 해석한다.
    assign negative_six = 4'b1010;
    // 부호 비트 1을 복제해 −6을 유지한다.
    assign sign_extended = negative_six;
endmodule
