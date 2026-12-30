// 07. parameter와 localparam — 설계
// 인스턴스별로 parameter를 재정의할 수 있다. localparam은 모듈 내부에서 정해지며 외부에서 직접 재정의할 수 없다.

module width_configurable #(
    // WIDTH의 기본값은 8이다.
    parameter WIDTH = 8
)(
    // 양쪽 포트가 같은 폭을 사용한다.
    input  wire [WIDTH-1:0] data_in,
    output wire [WIDTH-1:0] data_out,
    output wire [WIDTH-1:0] max_value
);
    // WIDTH에 맞춰 MAX_COUNT를 계산한다.
    localparam [WIDTH-1:0] MAX_COUNT = {WIDTH{1'b1}};
    assign data_out  = data_in;
    // 모든 비트가 1인 값을 출력한다.
    assign max_value = MAX_COUNT;
endmodule
