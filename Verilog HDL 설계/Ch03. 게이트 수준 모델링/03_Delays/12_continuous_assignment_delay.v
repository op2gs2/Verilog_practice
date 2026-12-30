// 12. 연속 할당 지연과 넷 지연
// and #5는 게이트, wire #5 뒤에 이름만 쓰는 선언은 넷, assign #5는 연속 할당에 지연을 둔다.
// wire #5 y = a & b 형태는 선언과 연속 할당을 합친 표현으로 지연은 할당에 적용된다. 단일 전환의 시각이 같더라도 여러 드라이버의 이벤트 처리 방식은 다를 수 있다.

`timescale 1ns/1ps

module continuous_assignment_delay_example (
    input wire a,b,
    output wire gate_delay_y, net_delay_y, assign_delay_y, decl_assign_y
);
    wire #5 delayed_net;

    and #5 g0 (gate_delay_y,a,b);
    and g1 (delayed_net,a,b);
    assign net_delay_y = delayed_net;
    assign #5 assign_delay_y = a & b;

    // 넷 선언과 동시에 지연이 있는 연속 할당을 기술한다.
    wire #5 declaration_wire = a & b;
    assign decl_assign_y = declaration_wire;
endmodule

module tb_continuous_assignment_delay_example;
    reg a,b;
    wire yg,yn,ya,yd;
    continuous_assignment_delay_example dut(a,b,yg,yn,ya,yd);
    initial begin
        $monitor("t=%0.3f ns a=%b gate=%b net=%b assign=%b decl=%b",
                 $realtime,a,yg,yn,ya,yd);
        a=0; b=1;
        #20 a=1;
        #20 a=0;
        #20 $finish;
    end
endmodule
