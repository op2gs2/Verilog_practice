// 절차문을 이용한 조합 논리
// 모든 실행 경로에서 출력에 값을 대입한다. 0과 1에서는 앞의 두 MUX와 같지만 선택 신호가 x나 z면 if는 else를 실행한다.

`timescale 1ns/1ps

module behavioral_comb_model (
    input  wire a,
    input  wire b,
    input  wire c,
    output reg  y
);
    // 블록이 읽는 신호를 자동으로 감지한다.
    always @(*) begin
        // 선택 신호가 1이면 b를 선택한다.
        if (a == 1'b1)
            // 블로킹 대입으로 변수를 즉시 갱신한다.
            y = b;
        // else에서도 값을 대입하므로 래치가 필요 없다.
        else
            y = c;
    end
endmodule
