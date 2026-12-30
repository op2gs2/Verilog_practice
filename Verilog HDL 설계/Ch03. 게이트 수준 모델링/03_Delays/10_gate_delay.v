// 10. 게이트 전파 지연
// and 뒤의 #3과 #7은 입력으로 계산한 결과가 출력에 반영되기까지의 시뮬레이션 지연이다. 단위는 ns다.
// 같은 입력을 지연이 다른 세 경로에 넣고 전환 시각을 비교한다.

`timescale 1ns/1ps

module gate_delay_example (
    input  wire a,b,
    output wire y_zero, y_three, y_seven
);
    and    u0 (y_zero, a, b);    // 명시적 지연이 없다.
    and #3 u1 (y_three, a, b);  // 3 ns 뒤에 반영한다.
    and #7 u2 (y_seven, a, b);  // 7 ns 뒤에 반영한다.
endmodule

module tb_gate_delay_example;
    reg a,b;
    wire z,d3,d7;
    gate_delay_example dut(a,b,z,d3,d7);
    initial begin
        $monitor("t=%0.3f ns a=%b b=%b direct=%b d3=%b d7=%b",
                 $realtime,a,b,z,d3,d7);
        a=0; b=1;  // 출력을 0으로 안정시킨다.
        #20 a=1;   // 각각 20, 23, 27 ns에 상승한다.
        #20 a=0;   // 각각 40, 43, 47 ns에 하강한다.
        #20 $finish;
    end
endmodule
