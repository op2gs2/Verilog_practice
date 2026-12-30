// 10. 불완전한 대입과 래치 추론 — 설계
// 조합 블록의 일부 경로에서 출력값이 정해지지 않으면 이전 값을 기억할 래치가 생길 수 있다. 블록 첫머리에 기본값을 주면 이를 예방할 수 있다.

module accidental_latch (
    input  wire en, data_in,
    output reg  q
);
    always @(*) begin
        // else가 없어 비활성일 때 이전 값을 유지한다.
        if (en)
            q = data_in;
    end
endmodule

// 이 구현에서는 모든 경로에서 출력이 정해진다.
module safe_comb (
    input  wire en, data_in,
    output reg  q
);
    always @(*) begin
        // 기본값이 있으므로 기억할 필요가 없다.
        q = 1'b0;
        // en이 0이면 기본값이 남는다.
        if (en)
            q = data_in;
    end
endmodule
