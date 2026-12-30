`timescale 1ns/1ps
// 수신 영역에서 두 번 샘플링한 뒤 상승 에지를 한 번 검출한다.
module ch07_sync(input dst_clk, dst_rst, async_in,
                 output reg level, output wire pulse);
    reg meta, previous;
    always @(posedge dst_clk) begin
        if (dst_rst) begin
            meta <= 0;
            level <= 0;
            previous <= 0;
        end else begin
            meta <= async_in; // 첫 단계 출력은 두 번째 단계에만 연결한다.
            level <= meta;
            previous <= level;
        end
    end
    assign pulse = level & ~previous;
endmodule
