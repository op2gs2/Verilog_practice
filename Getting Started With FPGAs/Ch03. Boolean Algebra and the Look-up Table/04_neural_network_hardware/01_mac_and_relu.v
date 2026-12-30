// 부호 있는 정수의 곱셈 누산과 ReLU 예제다. 입력, 가중치, 초기 상태와 연산 규칙이 같으면 결과도 같다.
// 양자화는 수치 표현을 바꾸며 그 자체로 무작위성을 요구하지 않는다.
module ch03_mac (
    input wire clk, rst, clear, valid,
    input wire signed [7:0] x, w,
    output reg signed [31:0] acc
);
    wire signed [15:0] product;
    wire signed [31:0] product_extended;
    assign product = x * w;
    assign product_extended = {{16{product[15]}}, product};
    // 동기 리셋과 초기화가 valid보다 우선한다. 오버플로가 발생하면 상위 비트가 잘리며 포화 처리는 하지 않는다.
    always @(posedge clk) begin
        if (rst || clear)
            acc <= 32'sd0;
        else if (valid)
            acc <= acc + product_extended;
    end
    // 합성 대상과 설정에 따라 DSP 또는 일반 논리 자원을 사용한다.
endmodule

module ch03_relu (
    input wire signed [31:0] x,
    output wire signed [31:0] y
);
    // ReLU(x) = max(0,x)를 부호 비트와 선택 회로로 구현한다.
    assign y = x[31] ? 32'sd0 : x;
endmodule
