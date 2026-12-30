// 전가산기와 계층 설계
// 반가산기 두 개와 OR 게이트를 연결한다. .포트명(신호명) 형식으로 상위 신호를 하위 모듈 포트에 연결한다.

`timescale 1ns/1ps

module full_adder_structural (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    // 첫 번째 반가산기의 중간 합이다.
    wire sum_ab;
    // 두 입력을 더할 때의 올림이다.
    wire carry_ab;
    // cin을 더할 때의 올림이다.
    wire carry_cin;

    // 첫 번째 인스턴스가 a와 b를 더한다.
    half_adder u_ha0 (
        .a(a),
        .b(b),
        .sum(sum_ab),
        .carry(carry_ab)
    );

    // 두 번째 인스턴스가 sum_ab와 cin을 더한다.
    half_adder u_ha1 (
        .a(sum_ab),
        .b(cin),
        .sum(sum),
        .carry(carry_cin)
    );

    // 두 올림 중 하나라도 1이면 최종 올림은 1이다.
    assign cout = carry_ab | carry_cin;
endmodule
