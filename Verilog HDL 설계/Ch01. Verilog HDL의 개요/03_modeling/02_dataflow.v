// 데이터 흐름 모델링
// 연속 할당은 우변 신호가 바뀔 때마다 식을 다시 평가한다. 게이트 연결을 직접 나열하지 않고 출력의 논리식을 기술한다.

`timescale 1ns/1ps

module dataflow_model (
    input wire a,
    input wire b,
    input wire c,
    output wire y
);
    // 앞의 멀티플렉서를 하나의 연속 할당으로 표현한다.
    assign y = (a & b) | (~a & c);
endmodule
