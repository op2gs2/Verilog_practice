// 09. wire와 reg로 기술한 조합 논리 — 설계
// assign은 넷을 계속 구동한다. always @(*) 안에서는 변수에 절차적으로 대입한다. 모든 경로에서 값을 정하면 reg로도 조합 논리를 기술할 수 있다.

module and_two_ways (
    input wire a, b,
    output wire y_continuous,
    // 절차문에서 대입하는 출력은 reg로 선언한다.
    output reg  y_procedural
);
    // 두 입력의 AND로 넷을 구동한다.
    assign y_continuous = a & b;

    // 읽는 신호가 바뀌면 블록을 다시 실행한다.
    always @(*) begin
        // 조합 논리에서는 주로 블로킹 대입을 쓴다.
        y_procedural = a & b;
    end
endmodule
