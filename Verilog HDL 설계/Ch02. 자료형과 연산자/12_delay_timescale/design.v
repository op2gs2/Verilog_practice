// 12. 시뮬레이션 시간과 지연 — 설계
// `timescale 1ns/1ps에서 #10은 현재 절차의 진행을 10 ns 늦춘다. 같은 순차 블록의 대기 시간은 누적된다.

`timescale 1ns/1ps
// 출력이 입력을 따라간다.
module passthrough (
    input wire a,
    output wire y
);
    // 명시적인 전파 지연은 없다.
    assign y = a;
endmodule
