`timescale 1ns/1ps
// 두 경로 모두 조합논리다. 입력 변화는 클록 에지 없이도 출력에 반영된다.
module ch06_mux(input [3:0] data, input [1:0] sel, output y);
    // sel 값으로 네 입력선 중 하나를 선택한다.
    assign y = data[sel];
endmodule

module ch06_demux(input d, input [1:0] sel, output [3:0] y);
    // 4비트 마스크를 이동한다. 선택하지 않은 출력은 0을 유지한다.
    assign y = d ? (4'b0001 << sel) : 4'b0000;
endmodule
