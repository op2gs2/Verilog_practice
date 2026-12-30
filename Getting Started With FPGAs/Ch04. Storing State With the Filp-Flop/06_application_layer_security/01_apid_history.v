`timescale 1ns/1ps
// 이전 APID 저장 (Verilog-2001)
// 학습용 예제다. 정상 트래픽에서도 같은 ID가 연속해서 나타날 수 있다.
// 유효한 에지마다 패킷 하나를 받고 유효하지 않은 주기에는 이력을 유지한다.
// alert는 패킷을 받은 에지 직후부터 한 주기 동안 비교 결과를 나타낸다.
module ch04_apid (
    input  wire clk, reset, packet_valid,
    input  wire [10:0] apid,
    output reg alert
);
    reg [10:0] previous;
    reg have_previous;

    always @(posedge clk) begin
        if (reset) begin
            previous <= 11'd0;
            have_previous <= 1'b0;
            alert <= 1'b0;
        end else begin
            // 새 ID를 저장하기 전에 이전 ID와 비교한다.
            // 이력 플래그를 사용하면 첫 ID가 0이어도 초기값과 일치해 경보가 발생하지 않는다.
            alert <= packet_valid && have_previous && (apid == previous);
            if (packet_valid) begin
                previous <= apid;
                have_previous <= 1'b1;
            end
            // 연속으로 일치하면 여러 주기에 걸쳐 alert가 1을 유지할 수 있다.
        end
    end
endmodule
