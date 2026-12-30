// K입력 단일 출력 LUT의 동작 모델이다.
// 주소 K비트로 진리표의 2^K개 비트 중 하나를 선택한다. 주소 0은 INIT[0]을 선택한다.
// INIT는 인스턴스 생성 시 정해지는 매개변수다. K는 작은 양수로 지정한다. 실제 LUT 크기는 FPGA에 따라 다르다.
module ch03_generic_lut #(
    parameter K = 3,
    parameter [(2**K)-1:0] INIT = 8'hEA
)(
    input  wire [K-1:0] addr,
    output wire y
);
    assign y = INIT[addr];
endmodule

// Y = (A AND B) OR C를 구현한다. 주소 {a,b,c}의 최상위 비트는 a이다.
// 주소 000 001 010 011 100 101 110 111
// 출력   0   1   0   1   0   1   1   1
// 상수는 7번부터 0번까지 역순으로 적으므로 INIT = 8'hEA이다.
module ch03_lut_truth_table (
    input wire a, b, c,
    output wire y_lut, y_expression
);
    ch03_generic_lut #(.K(3), .INIT(8'hEA)) lut_inst (
        .addr({a,b,c}), .y(y_lut)
    );
    assign y_expression = (a & b) | c;
endmodule
