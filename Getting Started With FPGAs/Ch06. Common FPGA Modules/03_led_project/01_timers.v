`timescale 1ns/1ps
// LIMIT은 양수다. 0부터 LIMIT-1까지 센 뒤 출력을 반전한다.
// 25 MHz에서 5,000,000클록은 0.2초다. 두 번 반전하면 한 주기가 완성된다.
module ch06_counter #(parameter LIMIT = 5000000)
    (input clk, rst, enable, output reg level);
    localparam BITS = (LIMIT > 1) ? $clog2(LIMIT) : 1;
    reg [BITS-1:0] count;
    always @(posedge clk) begin
        if (rst) begin
            count <= 0;
            level <= 0;
        end else if (enable) begin
            if (count == LIMIT-1) begin
                count <= 0;
                level <= ~level;
            end else count <= count + 1'b1;
        end
        // enable이 0이면 두 레지스터 모두 현재 값을 유지한다.
    end
endmodule

// 짧은 동작 예제에는 N=3, 교재의 LED 예제에는 N=22를 사용한다.
// 다른 N에서는 이 두 피드백 위치로 최대 주기를 보장할 수 없다.
module ch06_lfsr #(parameter N = 3)
    (input clk, rst, output reg [N-1:0] state, output done);
    wire feedback;
    assign feedback = state[N-1] ^~ state[N-2];
    // 0으로 돌아가기 직전 상태에서 한 클록 동안 펄스를 출력한다.
    // 이렇게 하면 리셋을 해제하자마자 LED가 반전되는 것을 방지할 수 있다.
    assign done = (state == {1'b1, {(N-1){1'b0}}});
    always @(posedge clk) begin
        // 모든 비트가 1이면 계속 1이 입력되므로 다음 상승 에지에 0으로 복구한다.
        if (rst || (&state)) state <= 0;
        else state <= {state[N-2:0], feedback};
    end
endmodule
