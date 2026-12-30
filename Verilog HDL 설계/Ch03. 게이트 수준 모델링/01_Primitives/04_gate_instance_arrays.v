// 04. 게이트 인스턴스 배열
// [3:0]을 인스턴스 이름에 붙이면 게이트 네 개를 나란히 만든다. 벡터는 비트별로 연결되며 스칼라 en은 모든 게이트에 공통으로 연결된다.
// 1010과 1100의 AND는 1000이다. en=0일 때 마스크 출력은 0000이다.

`timescale 1ns/1ps

module gate_instance_arrays (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       en,
    output wire [3:0] y_and,
    output wire [3:0] y_mask,
    output wire [3:0] y_invert,
    output wire [3:0] y_assign
);
    and g_and[3:0] (y_and, a, b);
    and g_mask[3:0] (y_mask, a, en);
    not g_inv[3:0] (y_invert, a);

    // 벡터 연속 할당과 g_and 배열의 결과를 비교한다.
    assign y_assign = a & b;
endmodule

module tb_gate_instance_arrays;
    reg [3:0] a, b;
    reg en;
    wire [3:0] y_and, y_mask, y_invert, y_assign;
    gate_instance_arrays dut(a,b,en,y_and,y_mask,y_invert,y_assign);
    initial begin
        a=4'b1010; b=4'b1100; en=1;
        #1 $display("a=%b b=%b and=%b mask=%b not=%b assign=%b",
                    a,b,y_and,y_mask,y_invert,y_assign);
        #4 en=0;
        #1 $display("en=%b mask=%b (expected 0000)",en,y_mask);
        #4 $finish;
    end
endmodule
