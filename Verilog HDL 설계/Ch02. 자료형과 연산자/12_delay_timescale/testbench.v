// 12. 시뮬레이션 시간과 지연 — 테스트벤치
// `timescale 1ns/1ps에서 #10은 현재 절차의 진행을 10 ns 늦춘다. 같은 순차 블록의 대기 시간은 누적된다.
// 예상 결과 — 관찰 시각과 y는 각각 1 ns에서 0, 12 ns에서 1, 18 ns에서 0이다.

`timescale 1ns/1ps
module testbench;
    reg a;
    wire y;
    passthrough dut (.a(a), .y(y));
    initial begin
        // 입력을 0으로 시작한다.
        a=0;
        // 1 ns 기다린다.
        #1;
        // $time으로 첫 시각을 읽는다.
        $display("time=%0d ns, y=%b", $time, y);
        // 10 ns 더 기다려 11 ns에 도달한다.
        #10;
        // 입력을 1로 바꾼다.
        a=1;
        // 1 ns 뒤에 확인한다.
        #1;
        // 12 ns의 결과를 출력한다.
        $display("time=%0d ns, y=%b", $time, y);
        // 5 ns를 더 기다린다.
        #5;
        // 입력을 다시 0으로 만든다.
        a=0;
        // 1 ns 더 기다린다.
        #1;
        // 18 ns의 결과를 출력한다.
        $display("time=%0d ns, y=%b", $time, y);
        $finish;
    end
endmodule
