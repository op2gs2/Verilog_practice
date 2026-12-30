`timescale 1ns/1ps
// 두 출력의 차이는 입력이 클록 에지 사이에서 바뀔 때 드러난다.
module ch07_logic(input clk, rst, a, b, output wire comb, output reg stored);
    assign comb = a & b;
    always @(posedge clk)
        if (rst) stored <= 0;
        else stored <= comb; // 상승 에지에서만 결과를 저장한다.
endmodule
