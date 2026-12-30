`timescale 1ns/1ps
module ch07_single(input clk, rst, valid, input [7:0] x,
                   output reg valid_out, output reg [15:0] y);
    reg [7:0] x0;
    reg v0;
    // 입력 저장 후 다음 에지까지 세 연산을 모두 끝내야 한다.
    // valid_out은 출력 유효 표시이며 수신 준비 신호가 아니다.
    always @(posedge clk) begin
        x0 <= x;
        y <= (({8'b0,x0} / 16'd3) + 16'd1) * 16'd5;
        if (rst) begin
            v0 <= 0;
            valid_out <= 0;
        end else begin
            v0 <= valid;
            valid_out <= v0;
        end
    end
endmodule
