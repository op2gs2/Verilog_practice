`timescale 1ns/1ps
module ch07_pipeline(input clk, rst, valid, input [7:0] x,
                     output wire valid_out, output reg [15:0] y);
    reg [7:0] x0, quotient, plus_one;
    reg [3:0] v;
    always @(posedge clk) begin
        x0 <= x;                    // 에지 0에서 입력을 받는다.
        quotient <= x0 / 8'd3;      // 에지 1에서 정수 몫을 저장한다.
        plus_one <= quotient + 8'd1; // 에지 2에서 최대 86을 저장한다.
        y <= {8'b0,plus_one} * 16'd5; // 에지 3에서 최대 430을 출력한다.
        // 유효 비트가 0이면 해당 데이터는 무시한다.
        if (rst) v <= 0;
        else v <= {v[2:0],valid};
    end
    assign valid_out = v[3];
endmodule
