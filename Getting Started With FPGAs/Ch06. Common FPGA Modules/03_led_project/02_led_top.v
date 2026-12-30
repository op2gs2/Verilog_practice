`timescale 1ns/1ps
// 두 종류의 타이머 중 하나를 선택해 동일한 출력 인터페이스에 연결한다.
// 회로 구성 시 파라미터로 타이머를 정하고 동작 중에는 sel로 LED를 선택한다.
module ch06_led #(parameter USE_LFSR = 0, LIMIT = 4194303, N = 22)
    (input clk, rst, input [1:0] sel, output [3:0] leds);
    wire blink;
    generate
        if (USE_LFSR) begin : feedback_timer
            wire done;
            reg level;
            ch06_lfsr #(.N(N)) timer(.clk(clk), .rst(rst), .state(), .done(done));
            always @(posedge clk) begin
                if (rst) level <= 0;
                else if (done) level <= ~level;
            end
            assign blink = level;
        end else begin : binary_timer
            ch06_counter #(.LIMIT(LIMIT)) timer(
                .clk(clk), .rst(rst), .enable(1'b1), .level(blink));
        end
    endgenerate
    // LED는 1에서 켜지며 스위치 신호는 이미 안정화되었다고 가정한다.
    ch06_demux route(.d(blink), .sel(sel), .y(leds));
endmodule
