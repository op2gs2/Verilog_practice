`timescale 1ns/1ps
// D 플립플롭 (Verilog-2001)
// 같은 상승 에지에서 두 개의 독립적인 1비트 레지스터를 비교한다.
// 입력은 에지 전후에 안정적이라고 가정한다. 두 레지스터 모두 리셋이 없다.
// 시뮬레이션에서는 각 레지스터가 처음 값을 저장하기 전까지 X로 표시된다.
module ch04_capture (
    input  wire clk, d, en,
    output reg sampled, held
);
    always @(posedge clk) begin
        sampled <= d;
        // 클럭 에지로 동작하는 블록에서 else를 생략하면 기존 값을 유지한다.
        // en이 0이어도 클럭은 계속 동작한다.
        if (en)
            held <= d;
    end
endmodule
