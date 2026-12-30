// 인에이블이 있는 D 플립플롭
// 조합 블록과 달리 에지에서 동작한다. 비동기 리셋은 클록과 무관하게 출력을 지운다.

`timescale 1ns/1ps

module dff_with_enable (
    input  wire clk,
    input  wire rst_n,
    input  wire en,
    input  wire d,
    output reg  q
);
    // 클록 상승 또는 리셋 하강 에지에서 실행한다.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            // 리셋이 인에이블보다 우선한다.
            q <= 1'b0;
        // en이 0이면 대입이 없어 플립플롭이 q를 유지한다.
        else if (en)
            // 논블로킹 대입으로 q의 갱신을 예약한다.
            q <= d;

    end
endmodule
