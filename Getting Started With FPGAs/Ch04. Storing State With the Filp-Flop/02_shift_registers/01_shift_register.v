`timescale 1ns/1ps
// 시프트 레지스터 (Verilog-2001)
// 벡터의 왼쪽부터 4단, 3단, 2단, 1단 순서로 읽는다.
module ch04_shift (
    input  wire clk, reset, d,
    output reg [3:0] stages
);
    always @(posedge clk) begin
        if (reset)
            stages <= 4'b0000;
        else
            // 네 개의 비차단 할당으로 각 단을 동시에 갱신하는 것과 같다.
            // 기존 3번 비트는 빠져나가고 새 데이터는 0번 비트에 들어온다.
            // 초기값이 0이면 1을 한 번 넣고 계속 0을 넣을 때 0001, 0010, 0100, 1000이 된다.
            stages <= {stages[2:0], d};
    end
endmodule
