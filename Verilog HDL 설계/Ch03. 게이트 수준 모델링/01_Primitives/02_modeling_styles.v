// 02. 구조적 모델링과 데이터 흐름·절차적 모델링
// 같은 논리식 (a AND b) OR c를 게이트 연결, 연속 할당, 절차문으로 비교한다. 세 조합 출력은 입력 변화에 반응한다.
// 레지스터 출력은 리셋과 클록 에지의 영향을 받는다. 입력을 바꾼 직후와 상승 에지 직후를 비교한다.

`timescale 1ns/1ps

module modeling_styles (
    input  wire clk,
    input  wire rst_n,
    input  wire a,
    input  wire b,
    input  wire c,
    output wire structural_out,
    output wire dataflow_out,
    output reg  procedural_out,
    output reg  registered_out
);
    wire w_and;

    // 구조적으로 AND와 OR 게이트를 연결한다.
    and g0 (w_and, a, b);
    or  g1 (structural_out, w_and, c);

    // 데이터 흐름 방식으로 같은 조합 논리를 기술한다.
    assign dataflow_out = (a & b) | c;

    // 절차문에서도 매번 값을 정하면 조합 회로가 된다.
    always @(*) begin
        procedural_out = (a & b) | c;
    end

    // 순차 회로의 출력은 상승 에지 또는 비동기 리셋에서 갱신된다.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            registered_out <= 1'b0;
        else
            registered_out <= dataflow_out;
    end
endmodule

module tb_modeling_styles;
    reg clk, rst_n, a, b, c;
    wire structural_out, dataflow_out, procedural_out, registered_out;
    modeling_styles dut (
        .clk(clk), .rst_n(rst_n), .a(a), .b(b), .c(c),
        .structural_out(structural_out),
        .dataflow_out(dataflow_out),
        .procedural_out(procedural_out),
        .registered_out(registered_out)
    );
    initial begin
        clk = 0; rst_n = 0;
        a = 0; b = 0; c = 0;
        #2 rst_n = 1;
        #3 a = 1; b = 1;
        #5 clk = 1;   // 레지스터가 조합 논리 결과를 저장한다.
        #5 clk = 0; a = 0;
        #5 clk = 1;
        #5 $finish;
    end
    initial $monitor("t=%0.3f ns comb_struct=%b comb_data=%b comb_proc=%b reg=%b",
                     $realtime, structural_out, dataflow_out,
                     procedural_out, registered_out);
endmodule
