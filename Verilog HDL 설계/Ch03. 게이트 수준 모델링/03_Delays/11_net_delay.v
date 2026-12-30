// 11. 넷 선언 지연
// wire #2로 선언한 넷은 구동 결과를 2 ns 늦게 반영한다. 게이트와 넷 양쪽에 지연이 있으면 충분히 떨어진 전환에서 두 지연이 더해진다.

`timescale 1ns/1ps

module net_delay_example (
    input  wire a,b,
    output wire y_direct,y_net,y_both
);
    wire #2 delayed_net;      // 넷 자체의 지연은 2 ns다.
    wire #2 gate_and_net;     // 3 ns의 게이트 지연에 넷 지연 2 ns가 더해진다.

    and u_direct (y_direct,a,b);
    and u_net (delayed_net,a,b);
    and #3 u_both (gate_and_net,a,b);

    assign y_net = delayed_net;
    assign y_both = gate_and_net;
endmodule

module tb_net_delay_example;
    reg a,b;
    wire yd,yn,yb;
    net_delay_example dut(a,b,yd,yn,yb);
    initial begin
        $monitor("t=%0.3f ns input=%b direct=%b net2=%b gate3_net2=%b",
                 $realtime,a,yd,yn,yb);
        a=0; b=1;
        #20 a=1;  // 넷만 거치면 22 ns, 둘 다 거치면 25 ns에 상승한다.
        #20 a=0;  // 각각 42 ns와 45 ns에 하강한다.
        #20 $finish;
    end
endmodule
