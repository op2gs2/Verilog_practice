// 10. 불완전한 대입과 래치 추론 — 테스트벤치
// 조합 블록의 일부 경로에서 출력값이 정해지지 않으면 이전 값을 기억할 래치가 생길 수 있다. 블록 첫머리에 기본값을 주면 이를 예방할 수 있다.
// 예상 결과 — 활성 상태에서 두 출력에 1을 전달한 뒤 비활성화한다. 래치는 1을 유지하고 기본값을 준 조합 출력은 0이 된다.

`timescale 1ns/1ps
module testbench;
    reg en, data_in;
    wire latch_q, comb_q;
    // 의도적으로 래치를 만드는 모듈이다.
    accidental_latch dut_bad (.en(en), .data_in(data_in), .q(latch_q));
    // 기본값을 둔 조합 회로다.
    safe_comb dut_good (.en(en), .data_in(data_in), .q(comb_q));
    initial begin
        // 먼저 두 출력에 1을 전달한다.
        en=1; data_in=1; #1;
        $display("en=1 in=1 | latch=%b comb=%b", latch_q, comb_q);
        // 비활성화한 뒤 이전 값이 남는지 비교한다.
        en=0; data_in=0; #1;
        $display("en=0 in=0 | latch=%b comb=%b", latch_q, comb_q);
        $finish;
    end
endmodule
