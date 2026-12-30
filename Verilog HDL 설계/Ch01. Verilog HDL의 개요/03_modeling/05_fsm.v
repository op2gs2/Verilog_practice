// 연속 이상 이벤트를 검출하는 유한 상태 기계
// 유효한 이벤트 중 두 번째 연속 이상부터 경보를 낸다. 무효 입력은 무시하고 정상 이벤트가 들어오면 연속 기록을 지운다.
// S_IDLE은 직전 유효 이벤트가 이상이 아니었던 상태, S_SEEN_BAD는 이상이었던 상태다.

`timescale 1ns/1ps

module two_bad_event_detector (
    input  wire clk,
    input  wire rst_n,
    input  wire event_valid,
    input  wire event_bad,
    output reg  alert
);
    // 두 상태에 내부 상수 이름을 붙인다.
    localparam S_IDLE     = 1'b0;
    localparam S_SEEN_BAD = 1'b1;

    // 현재 상태를 저장한다.
    reg state;
    // 조합 논리로 다음 상태를 구한다.
    reg next_state;

    // 현재 상태와 입력을 바탕으로 전이를 결정한다.
    always @(*) begin
        // 기본값을 주어 래치를 방지하고 무효 입력에서는 상태를 유지한다.
        next_state = state;
        if (event_valid) begin
            if (event_bad)
                next_state = S_SEEN_BAD;
            else
                next_state = S_IDLE;
        end
    end

    // 상태와 경보 출력을 함께 저장한다.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S_IDLE;
            alert <= 1'b0;
        end
        else begin
            // 이 에지에서 다음 상태를 반영한다.
            state <= next_state;

            // 논블로킹 대입이므로 조건식은 갱신 전 상태를 읽는다.
            alert <= event_valid && event_bad && (state == S_SEEN_BAD);
        end
    end
endmodule
