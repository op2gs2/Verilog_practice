`timescale 1ns/1ps
// 조합논리와 래치 (Verilog-2001)
// 세 가지 AND 구현 중 마지막 구현만 연산 결과를 저장한다.
module ch04_logic (
    input  wire clk, a, b,
    output wire direct_y,
    output reg procedural_y, registered_y
);
    assign direct_y = a & b;

    // 모든 경로에서 값을 할당한다. reg는 절차적 할당에 사용하지만
    // 여기서는 이전 값을 기억할 필요가 없어 저장소가 생기지 않는다.
    always @(*) begin
        procedural_y = a & b;
    end

    // 같은 AND 연산 결과를 상승 에지에서 레지스터에 저장한다.
    always @(posedge clk) begin
        registered_y <= a & b;
    end
endmodule

// 래치 추론 경고를 확인하기 위해 의도적으로 작성한 반례다.
// en이 1인 동안 q는 d를 따라가고 0인 동안에는 마지막 값을 유지한다.
module ch04_latch_example (
    input  wire en, d,
    output reg q
);
    always @(*) begin
        if (en)
            q = d;
    end
    // 비활성 상태에서 출력이 0이어야 한다면 모든 조건에 값을 할당한다.
    // 예를 들어 블록 안에 q = en ? d : 1'b0; 을 사용한다.
endmodule
