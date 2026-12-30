`timescale 1ns/1ps
// 리셋 방식 비교 (Verilog-2001)
// 모두 1에서 리셋된다. 두 상승 에지 사이에만 발생하는 리셋 펄스를 관찰한다.
module ch04_resets (
    input  wire clk, reset, d,
    output reg sync_q, async_q
);
    always @(posedge clk) begin
        if (reset)
            sync_q <= 1'b0;
        else
            sync_q <= d;
    end

    // 클럭이 멈춰 있어도 reset이 상승하면 async_q가 0으로 초기화된다.
    // 실제 회로에서는 비동기 리셋 해제 시 복구 및 제거 시간 조건을 만족해야 한다.
    always @(posedge clk or posedge reset) begin
        if (reset)
            async_q <= 1'b0;
        else
            async_q <= d;
    end
endmodule
