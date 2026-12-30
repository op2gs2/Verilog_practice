`timescale 1ns/1ps
// 바이트 레지스터 (Verilog-2001)
// 8개 비트가 클럭, 리셋, 인에이블을 공유한다.
module ch04_byte_register (
    input  wire clk, reset, en,
    input  wire [7:0] d,
    output reg [7:0] q
);
    always @(posedge clk) begin
        // en이 0이어도 리셋이 우선한다.
        if (reset)
            q <= 8'h00;
        else if (en)
            q <= d;
        // 할당이 없으면 직전에 저장한 한 바이트를 유지한다.
    end
endmodule
