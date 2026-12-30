// 게이트 수준의 2대1 멀티플렉서
// 기본 게이트는 출력 단자를 먼저 쓴다. 선택 신호 a가 1이면 b, 0이면 c가 출력에 연결된다.

`timescale 1ns/1ps

module gate_level_model (
    input wire a,
    input wire b,
    input wire c,
    output wire y
);
    // 내부 배선으로 게이트를 연결한다.
    wire not_a;
    wire term_b;
    wire term_c;

    // 선택 신호를 반전한다.
    not u_not(not_a, a);
    // a가 1이면 b가 통과한다.
    and u_and0(term_b, a, b);
    // a가 0이면 c가 통과한다.
    and u_and1(term_c, not_a, c);
    // 두 경로를 OR로 합친다.
    or  u_or(y, term_b, term_c);
endmodule
