`timescale 1ns/1ps
// 레지스터 값 교환 (Verilog-2001)
// 동기 리셋으로 두 레지스터를 서로 다른 값으로 초기화한다.
module ch04_swap (
    input  wire clk, reset,
    output reg a, b
);
    always @(posedge clk) begin
        if (reset) begin
            a <= 1'b0;
            b <= 1'b1;
        end else begin
            a <= b;
            // 앞에서 예약한 a의 갱신은 아직 반영되지 않아 이전 a를 읽는다.
            b <= a;
        end
    end
endmodule
