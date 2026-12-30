// 4장에서 학습한 하강 에지 검출 원리를 다시 사용한다.
// 입력은 동기화와 디바운싱을 거쳤다고 가정한다.
// 누를 때 1이 되는 스위치이므로 1에서 0으로 바뀌면 버튼을 놓은 것이다.

module ch05_led_toggle (
    input clk,
    input reset,
    input switch_clean,
    output reg led
);
    reg previous_switch;

    always @(posedge clk) begin
        if (reset) begin
            previous_switch <= 1'b0;
            led <= 1'b0;
        end
        else begin
            // 현재 입력과 이전에 저장해 둔 입력을 비교한다.
            // 논블로킹 할당을 통해 두 레지스터가 같은 에지에서 갱신된다.
            previous_switch <= switch_clean;
            if (previous_switch && !switch_clean)
                led <= ~led;
        end
    end
endmodule
