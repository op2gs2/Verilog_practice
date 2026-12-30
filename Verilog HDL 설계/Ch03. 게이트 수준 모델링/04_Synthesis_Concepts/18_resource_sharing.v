// 18. 연산 자원 공유
// 두 AND를 병렬로 두면 결과 둘을 동시에 얻는다. 입력 쌍을 먼저 선택하면 한 AND로 선택한 결과만 얻는다.
// sel=0이면 첫 번째 결과, sel=1이면 두 번째 결과와 비교한다. 두 결과가 동시에 필요하다면 이 구조로 바로 대체할 수 없다. 선택 회로의 비용과 지연도 고려한다.

`timescale 1ns/1ps

module duplicated_and (
    input wire a,b,c,d,
    output wire y1,y2
);
    and g1(y1,a,b);
    and g2(y2,c,d);
endmodule

module shared_and (
    input wire a,b,c,d,sel,
    output wire y
);
    wire in_left, in_right;
    assign in_left  = sel ? c : a;
    assign in_right = sel ? d : b;
    and u_shared(y,in_left,in_right);
endmodule

module tb_resource_sharing;
    reg a,b,c,d,sel;
    wire y1,y2,y_shared;
    duplicated_and dut_dual(a,b,c,d,y1,y2);
    shared_and dut_shared(a,b,c,d,sel,y_shared);
    initial begin
        a=1; b=0; c=1; d=1; sel=0;
        #1 $display("dual=%b%b selected=%b (a&b)",y1,y2,y_shared);
        #4 sel=1;
        #1 $display("dual=%b%b selected=%b (c&d)",y1,y2,y_shared);
        #1 $finish;
    end
endmodule
