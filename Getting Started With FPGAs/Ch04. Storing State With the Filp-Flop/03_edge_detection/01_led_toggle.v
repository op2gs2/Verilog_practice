`timescale 1ns/1ps
// LED 상태 반전 (Verilog-2001)
// sw는 동기화와 디바운싱을 마친 신호다. 1이면 버튼을 누른 상태다.
// 두 레지스터 모두 시스템 클럭을 사용한다. sw는 데이터 입력이다.
module ch04_led_toggle (
    input  wire clk, reset, sw,
    output reg led
);
    reg prev_sw;
    wire released;
    // 클럭 상승 에지에서 이 조합논리의 결과를 읽는다.
    assign released = prev_sw & ~sw;

    always @(posedge clk) begin
        if (reset) begin
            prev_sw <= 1'b0;
            led <= 1'b0;
        end else begin
            prev_sw <= sw;
            // 버튼을 놓은 시점에 prev_sw에는 직전 샘플이 남아 있다.
            // sw를 계속 0으로 유지해도 LED가 다시 반전되지는 않는다.
            if (released)
                led <= ~led;
        end
    end
endmodule
