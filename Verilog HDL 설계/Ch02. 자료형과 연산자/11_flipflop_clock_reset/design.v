// 11. 플립플롭과 비동기 리셋 — 설계
// posedge clk에서 d를 저장한다. negedge rst_n은 클록을 기다리지 않고 출력을 초기화한다. 순차 RTL에는 보통 논블로킹 대입을 쓴다.

module one_bit_dff (
    input wire clk,
    // 접미사 _n은 보통 낮은 레벨에서 활성임을 뜻한다.
    input wire rst_n,
    input wire d,
    // 두 에지 사이에 q를 유지한다.
    output reg q
);
    // 클록 상승과 리셋 하강을 감지한다.
    always @(posedge clk or negedge rst_n) begin
        // 리셋이 0이면 q를 지운다.
        if (!rst_n)
            q <= 1'b0;
        else
            // 상승 에지에서 d를 읽어 갱신을 예약한다.
            q <= d;
    end
endmodule
