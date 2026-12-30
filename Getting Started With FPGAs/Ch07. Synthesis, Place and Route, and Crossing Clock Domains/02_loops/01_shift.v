`timescale 1ns/1ps
module ch07_shift(input clk, rst, din, output reg [3:0] q);
    integer i;
    always @(posedge clk) begin
        if (rst) q <= 0;
        else begin
            q[0] <= din;
            // 각 대입은 에지 직전의 값을 읽으므로 한 번에 한 칸씩 이동한다.
            for (i=0; i<3; i=i+1)
                q[i+1] <= q[i];
        end
    end
endmodule
