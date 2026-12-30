`timescale 1ns/1ps
// 클록 하나를 공유하는 단순 듀얼 포트 RAM이다. DEPTH는 2 이상이다.
// 유효한 주소만 입력하고 같은 주소를 동시에 읽고 쓰지 않는다.
module ch06_ram #(parameter WIDTH = 16, DEPTH = 256)
    (input clk, rst, wr, rd,
     input [$clog2(DEPTH)-1:0] wa, ra,
     input [WIDTH-1:0] din,
     output reg [WIDTH-1:0] dout, output reg valid);
    // 각 워드는 WIDTH비트이며 총 DEPTH개다. mem[3]은 한 워드, mem[3][2]는 한 비트다.
    reg [WIDTH-1:0] mem [0:DEPTH-1];
    always @(posedge clk) begin
        if (!rst && wr) mem[wa] <= din;
        // 읽기 요청이 없어도 데이터는 갱신된다. valid가 0이면 이 값을 무시한다.
        // 리셋은 요청을 취소하며 메모리에 저장된 값은 유지한다.
        dout <= mem[ra];
        valid <= !rst && rd;
    end
endmodule
