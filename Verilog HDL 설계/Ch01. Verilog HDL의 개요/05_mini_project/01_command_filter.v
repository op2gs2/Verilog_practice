// 8비트 명령 필터
// 상승 에지에서 valid_in과 opcode_in을 읽는다. 유효하면 차단 코드와 비교하고 무효이면 모든 플래그를 지운다.
// 판정은 레지스터에 저장된다. 이 연습은 CCSDS 프레임 해석이나 실제 IDPS 전체 기능을 구현하지 않는다.

`timescale 1ns/1ps

module command_filter #(
    // 인스턴스별로 차단 명령을 바꿀 수 있다.
    parameter [7:0] BLOCKED_OPCODE = 8'hA5
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       valid_in,
    input  wire [7:0] opcode_in,
    output reg        valid_out,
    output reg        pass_out,
    output reg        alert_out
);
    // 클록에 맞춰 판정을 저장하며 리셋 시 모두 지운다.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_out <= 1'b0;
            pass_out  <= 1'b0;
            alert_out <= 1'b0;
        end
        else begin
            // 이번 명령의 유효 여부를 출력한다.
            valid_out <= valid_in;
            if (valid_in) begin
                // 유효하고 차단 대상이 아닌 경우에만 통과시킨다.
                pass_out  <= (opcode_in != BLOCKED_OPCODE);
                // 유효한 차단 명령에서만 경보를 낸다.
                alert_out <= (opcode_in == BLOCKED_OPCODE);
            end
            else begin
                pass_out  <= 1'b0;
                alert_out <= 1'b0;
            end
        end
    end
endmodule
