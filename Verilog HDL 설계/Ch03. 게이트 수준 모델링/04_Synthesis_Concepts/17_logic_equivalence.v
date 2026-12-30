// 17. 분배법칙과 논리적 동등성
// (a AND b) OR (a AND c)는 a AND (b OR c)와 같다. 세 입력의 이진 조합 8개를 대입해 두 구조의 출력을 비교한다.
// 논리 함수가 같아도 합성 결과의 면적이나 경로 지연은 달라질 수 있다.

`timescale 1ns/1ps

module logic_equivalence (
    input wire a,b,c,
    output wire y_unfactored,
    output wire y_factored,
    output wire equivalent
);
    wire w1,w2;
    and u1(w1,a,b);
    and u2(w2,a,c);
    or  u3(y_unfactored,w1,w2);
    assign y_factored = a & (b | c);
    assign equivalent = (y_unfactored === y_factored);
    // ===는 x와 z까지 구별해 0이나 1을 낸다. 여기서는 시뮬레이션 비교용이다.
endmodule

module tb_logic_equivalence;
    reg a,b,c;
    wire y0,y1,equal;
    logic_equivalence dut(a,b,c,y0,y1,equal);
    integer i;
    initial begin
        for (i=0; i<8; i=i+1) begin
            {a,b,c}=i;
            #1 $display("abc=%b%b%b y_original=%b y_factored=%b same=%b",
                        a,b,c,y0,y1,equal);
        end
        $finish;
    end
endmodule
