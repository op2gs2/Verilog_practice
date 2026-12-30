// 11. 플립플롭과 비동기 리셋 — 테스트벤치
// posedge clk에서 d를 저장한다. negedge rst_n은 클록을 기다리지 않고 출력을 초기화한다. 순차 RTL에는 보통 논블로킹 대입을 쓴다.
// 예상 결과 — 리셋 직후와 첫 상승 에지 전에는 0이다. d=1을 저장한 뒤 하강 에지에서 d를 0으로 바꿔도 1을 유지한다. 다음 상승 에지에서 0이 된다.

`timescale 1ns/1ps
module testbench;
    reg clk, rst_n, d;
    wire q;
    // 입력과 출력을 연결한다.
    one_bit_dff dut (.clk(clk), .rst_n(rst_n), .d(d), .q(q));
    initial begin
        // 먼저 리셋한다.
        clk=0; rst_n=0; d=0; #1;
        $display("reset active -> q=%b", q);
        // 클록 상승 없이 리셋을 풀고 d를 바꾼다.
        rst_n=1; d=1; #1;
        $display("before clock -> q=%b", q);
        // 상승 에지에서 1을 저장한다.
        clk=1; #1;
        $display("after rising edge -> q=%b", q);
        // 하강 에지에서 데이터를 바꿔도 q는 그대로다.
        clk=0; d=0; #1;
        $display("d changed, clock low -> q=%b", q);
        // 다음 상승 에지에서 0을 저장한다.
        clk=1; #1;
        $display("next rising edge -> q=%b", q);
        $finish;
    end
endmodule
