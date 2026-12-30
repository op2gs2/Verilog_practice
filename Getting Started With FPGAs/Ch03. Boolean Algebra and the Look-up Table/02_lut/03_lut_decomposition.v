// Y = AB + CD + E는 다섯 입력 모두에 의존하므로 4입력 LUT 하나에 담을 수 없다.
// 첫 번째 LUT에서 X = AB + CD를 구하고 두 번째 LUT에서 Y = X + E를 구한다.
// 01_generic_lut.v가 필요하다.
module ch03_lut_decomposition (
    input wire a, b, c, d, e,
    output wire y_lut, y_reference
);
    wire x;
    // 주소 {a,b,c,d}가 3, 7, 11, 12, 13, 14, 15일 때 출력은 1이다.
    ch03_generic_lut #(.K(4), .INIT(16'hF888)) lut_first (
        .addr({a,b,c,d}), .y(x)
    );
    // OR의 진리표는 00→0, 01→1, 10→1, 11→1이다.
    ch03_generic_lut #(.K(2), .INIT(4'hE)) lut_second (
        .addr({x,e}), .y(y_lut)
    );
    assign y_reference = (a & b) | (c & d) | e;
    // 6입력 LUT에는 전체 함수를 하나로 담을 수 있다. 합성 도구가 계층을 통합하고 다시 매핑할 수 있어 인스턴스 수와 물리 LUT 수는 다를 수 있다.
endmodule
