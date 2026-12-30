// 19. 정적 1 해저드와 글리치
// 해저드는 경로 지연 차이로 순간적인 오류가 생길 가능성이고 글리치는 실제로 나타나는 짧은 펄스다. b=c=1이면 이상적인 출력은 a에 관계없이 1이다.
// a가 20 ns에 하강하면 직접 경로는 21 ns에 꺼지고 반전 경로는 25 ns에 켜진다. OR 지연을 거쳐 22~26 ns에 출력이 잠시 0이 된다.
// 합의항 b AND c를 추가하면 이 전환을 보완할 수 있다. 합성 후 회로와 실제 타이밍은 별도로 확인해야 한다.

`timescale 1ns/1ps

module glitch_hazard_preview (
    input  wire a,b,c,
    output wire y_delayed,
    output wire y_ideal
);
    wire na,term_a,term_b;
    not #4 u_inv (na,a);                // 인버터가 4 ns 지연을 만든다.
    and #1 u_and0 (term_a,a,b);        // 직접 경로는 AND만 거친다.
    and #1 u_and1 (term_b,na,c);       // 반전 경로는 인버터와 AND를 거친다.
    or  #1 u_or   (y_delayed,term_a,term_b);

    // 비교 기준으로 무지연 논리식을 사용한다.
    assign y_ideal = (a & b) | (~a & c);
endmodule

module tb_glitch_hazard_preview;
    reg a,b,c;
    wire delayed,ideal;
    glitch_hazard_preview dut(a,b,c,delayed,ideal);
    initial begin
        $monitor("t=%0.3f ns a=%b delayed=%b ideal=%b",$realtime,a,delayed,ideal);
        a=1; b=1; c=1;
        #20 a=0;  // 이상적인 출력은 1을 유지하지만 지연 경로에는 짧은 저레벨 펄스가 생긴다.
        #20 $finish;
    end
endmodule
