// 14. 시간 단위와 시간 정밀도
// 백틱으로 시작하는 `timescale 1ns/1ps에서 #1은 1 ns, #0.5는 500 ps, #0.001은 1 ps다. 지연은 1 ps 단위로 반올림된다.
// 지시어 자체는 시간을 진행시키지 않는다. $time은 정수 단위로, $realtime은 소수부를 포함해 시간을 나타낸다. 누적 시각은 1, 1.5, 1.501 ns다.

`timescale 1ns/1ps

module tb_timescale_precision;
    reg a;
    initial begin
        a=0;
        $display("Initial: t=%0.3f ns, a=%b",$realtime,a);
        #1 a=1;
        $display("After #1: t=%0.3f ns, a=%b",$realtime,a);
        #0.5 a=0;
        $display("After #0.5: t=%0.3f ns, a=%b",$realtime,a);
        #0.001 a=1;
        $display("After #0.001: t=%0.3f ns, a=%b",$realtime,a);
        #1 $finish;
    end
endmodule
