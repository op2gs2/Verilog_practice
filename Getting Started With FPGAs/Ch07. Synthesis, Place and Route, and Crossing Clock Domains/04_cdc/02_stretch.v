`timescale 1ns/1ps
// 송신 클록이 100 MHz이면 8주기는 80 ns다.
// 유지 중 추가 입력이 오면 시간이 연장되며 두 사건이 합쳐질 수 있다.
module ch07_stretch(input clk, rst, event_in, output reg stretched);
    reg [2:0] remaining;
    always @(posedge clk) begin
        if (rst) begin
            stretched <= 0;
            remaining <= 0;
        end else if (event_in) begin
            stretched <= 1;
            remaining <= 7; // 현재 한 주기와 추가 일곱 주기
        end else if (remaining != 0) begin
            remaining <= remaining - 1'b1;
            stretched <= 1;
        end else stretched <= 0;
    end
endmodule
